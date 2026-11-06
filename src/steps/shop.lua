-- ShopStep: box the slot holding an item in an open shop.

local DetailedStep = require("src/steps/detailed")
local Settings = require("src/core/settings")

---@class ShopStep: DetailedStep
---@field objIds integer[]
---@field shopId integer
---@field stockComponents integer[]
---@field private _wanted table<integer, boolean>
---@field private _statics table<integer, integer>
---@field private _count integer
---@field private _time number
---@field private _sinceWalk integer?
---@field private _warned table<string, boolean>
---@field private _unfindable boolean?
local ShopStep = setmetatable({}, DetailedStep)
ShopStep.__index = ShopStep

local SHOP_MAIN = id.Interface.SHOP_MAIN
local STOCK_COMPONENTS = {
  id.Component.SHOP_MAIN__FREE_ICON & 0xFFFF,
  id.Component.SHOP_MAIN__LIST_ICON & 0xFFFF,
}
local BOX_CATEGORY = 223
local PULSE_RATE = 5
local ALPHA_LOW = 0.22
local ALPHA_SWING = 0.30
local FRAME = 0.016
local WALK_EVERY = 6

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param objIds integer | integer[]
---@param coord CoordGrid?
---@param ... Requirement[]
---@return T
function ShopStep:new(helper, text, objIds, coord, ...)
  local s = DetailedStep.new(self, helper, text or "", coord, ...)
  objIds = type(objIds) == "table" and objIds or { objIds }

  s.objIds = objIds
  s.shopId = SHOP_MAIN
  s.stockComponents = STOCK_COMPONENTS
  s._wanted = {}
  s._statics = {}
  s._count = 0
  s._time = 0
  s._warned = {}
  for _, i in ipairs(objIds) do
    s._wanted[i] = true
  end

  return s
end

---For a shop that is not the usual one.
---@param ifaceId integer
---@param stockComponents integer[]?
---@return ShopStep self
function ShopStep:setShop(ifaceId, stockComponents)
  self:shutDown()
  self.shopId = ifaceId
  self.stockComponents = stockComponents or STOCK_COMPONENTS
  return self
end

---@param msg string
---@private
function ShopStep:_warnOnce(msg)
  if self._warned[msg] then return end
  self._warned[msg] = true
  log(msg)
end

---The box for slot `index`, looked up by id every time. No handle is kept between calls: a restock
---or display-mode switch rebuilds the slot container and frees the box, and touching a freed
---component crashes the client past pcall.
---@param index integer
---@return ui.Component?
---@private
function ShopStep:_find(index)
  local static = self._statics[index]
  if static == nil then return nil end
  return ui.Interfaces:GetComponent(self.shopId, static, BOX_CATEGORY, index - 1)
end

---@param index integer
---@private
function ShopStep:_destroy(index)
  local box = self:_find(index)
  if box ~= nil then box:Destroy() end
  self._statics[index] = nil
end

---Box `index` over a slot, hung off the slot's parent. A slot is a leaf and cannot parent.
---@param index integer
---@param comp any
---@param parent any
---@private
function ShopStep:_place(index, comp, parent)
  local static = parent.staticID
  if self._statics[index] ~= static then
    self:_destroy(index)
    self._statics[index] = static
  end

  local box = self:_find(index)
  if box == nil then
    box = ui.Rectangle.new(parent, BOX_CATEGORY, index - 1)
    if box == nil then
      self._statics[index] = nil
      self:_warnOnce("[ShopStep] the shop slots will not parent a box")
      return
    end
    if self:_find(index) == nil then
      box:Destroy()
      self._statics[index] = nil
      self._unfindable = true
      self:_warnOnce("[ShopStep] a box cannot be found again by id, so none are drawn")
      return
    end
    box.fill = true
    box:MoveToFront()
  end

  if box.x ~= comp.x or box.y ~= comp.y then box:SetPos(comp.x, comp.y) end
  if box.width ~= comp.width or box.height ~= comp.height then box:SetSize(comp.width, comp.height) end
end

---@return nil
function ShopStep:_resync()
  if self._unfindable then return end
  local found, seen = {}, {}

  for _, stockComponent in ipairs(self.stockComponents) do
    local parent = ui.Interfaces:GetComponent(self.shopId, stockComponent) --[[@as ui.Component | ui.ComponentCollection | nil]]
    if parent == nil or not parent.IterateDynamicComponents then
      for i = 1, self._count do
        self:_destroy(i)
      end
      self._statics, self._count = {}, 0
      goto nextcomp
    end

    ---@cast parent ui.ComponentCollection

    -- Native stock slots report visible=false even while the shop is displayed.

    ---@param comp ui.Component | ui.Sprite
    local function cb(comp)
      if not comp.associatedObjectID then return end
      ---@cast comp ui.Sprite

      if comp.categoryID == BOX_CATEGORY or not self._wanted[comp.associatedObjectID] then return false end
      if comp.associatedObjectQuantity == 0 then return false end

      if not seen[comp.associatedObjectID] then
        seen[comp.associatedObjectID] = true
        found[#found + 1] = { comp = comp, parent = parent }
      end
      return false
    end

    parent:IterateDynamicComponents(cb)

    ::nextcomp::
  end

  for i, f in ipairs(found) do
    self:_place(i, f.comp, f.parent)
  end
  for i = #found + 1, self._count do
    self:_destroy(i)
  end
  self._count = #found
end

---Cyan, set every frame on each box found by id.
---@private
function ShopStep:_pulse()
  if self._count == 0 then return end
  self._time = self._time + FRAME
  local phase = Settings.get("pulse") and (0.5 + 0.5 * math.sin(self._time * PULSE_RATE)) or 0.5
  local alpha = ALPHA_LOW + ALPHA_SWING * phase
  for i = 1, self._count do
    local box = self:_find(i)
    if box ~= nil then box.colour = Settings.vector("widgetColour", alpha) end
  end
end

---@param overlay Overlay
---@protected
function ShopStep:_renderContent(overlay)
  if not Settings.get("widgets") then
    for i = 1, self._count do
      self:_destroy(i)
    end
    self._statics, self._count, self._sinceWalk = {}, 0, nil
    DetailedStep._renderContent(self, overlay)
    return
  end
  self._sinceWalk = (self._sinceWalk or WALK_EVERY) + 1
  if self._sinceWalk >= WALK_EVERY then
    self._sinceWalk = 0
    self:_resync()
  end
  self:_pulse()

  DetailedStep._renderContent(self, overlay)
end

---@return nil
function ShopStep:shutDown()
  DetailedStep.shutDown(self)
  for i = 1, self._count do
    self:_destroy(i)
  end
  self._statics, self._count, self._sinceWalk = {}, 0, nil
end

return ShopStep
