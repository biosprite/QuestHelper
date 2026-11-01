-- Boxes production window products, then Make.
local Settings = require("src/core/settings")
local WidgetHighlight = require("src/render/widgethighlight")

---@class MakeGrid
---@field list integer the container the slots are made in
---@field header integer? the section header that opens it, when it can be shut

---@class MakeWindow
---@field grids MakeGrid[] where the products are
---@field materials MakeGrid[]? where the bars are, in windows that pick one
---@field picked integer? the icon of the product that's picked, where it carries the item
---@field make integer
---@field choose integer[] boxed when nothing wanted is listed, the first one showing wins
---@field station string? the VarPlayer holding the station's categories, in Make-X
---@field entries integer? where the open dropdown lists those categories, in the same order

---@class MakeHighlight
---@field windows MakeWindow[]?
---@field private _boxes WidgetHighlight
---@field private _time number
local MakeHighlight = {}
MakeHighlight.__index = MakeHighlight

local CATEGORY = 225
local SLOT_MAX = 64
local PICKED = { [13989] = true, [15201] = true }

---Keeps the ids the client knows
---@param ... integer?
---@return integer[]
local function known(...)
  local out = {}
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    if type(v) == "number" then out[#out + 1] = v end
  end
  return out
end

---Builds smithing's accordion sections
---@param first integer
---@param last integer
---@return MakeGrid[]
local function sections(first, last)
  local C, out = id.Component, {}
  for n = first, last do
    local suffix = n == 0 and "" or "_" .. n
    out[#out + 1] = {
      list = C["MS_SMITHING_MAKEX__ACCORDION_CONTENT_LAYER" .. suffix],
      header = C["MS_SMITHING_MAKEX__ACCORDION_BUTTON_LAYER" .. suffix],
    }
  end
  return out
end

---Window component ids, read on first use
---@return MakeWindow[]
local function knownWindows()
  local C = id.Component
  return {
    {
      grids = { { list = C.MAKEX2012_CONTROLS__ITEMS_LIST } },
      picked = C.MAKEX2012__INFO_ICON,
      make = C.MAKEX2012__MAKE_BUTTON,
      choose = known(C.MAKEX2012_CONTROLS__STATIC_DROPDOWN, C.MAKEX2012_CONTROLS__DROPDOWN_LAYER_MASTER),
      station = "MAKEX2012_AVAILABLE_RECIPE_LISTS",
      entries = C.TOPLEVEL_V2__DROPDOWN_LIST,
    },
    {
      grids = sections(5, 9),
      materials = sections(0, 4),
      make = C.MS_SMITHING_MAKEX__INFO_MAKE_BUTTON,
      choose = known(C.MS_SMITHING_MAKEX__INGREDIENT_SELECTION_LAYER),
    },
  }
end

---@generic T
---@param self T
---@param opts {windows: MakeWindow[]?}?
---@return T
function MakeHighlight:new(opts)
  local m = setmetatable({}, self)
  m.windows = opts and opts.windows
  m._boxes = WidgetHighlight:new({ category = CATEGORY })
  m._time = 0
  return m
end

---Collects the step's required item ids
---@param step Step
---@return table<integer, boolean>
function MakeHighlight.materialsOf(step)
  local out = {}
  for _, r in ipairs(step.requirements or {}) do
    ---@cast r ItemRequirement
    for _, oid in ipairs(r.ids or {}) do
      out[oid] = true
    end
  end
  return out
end

---Gets a component by packed id
---@param packed integer?
---@return ui.Component?
local function get(packed)
  -- never hand the client a nil
  if type(packed) ~= "number" then return nil end
  return ui.Interfaces:GetComponent(packed)
end

---@param c ui.Component?
---@return boolean
local function showing(c) return c ~= nil and c.visibleGlobal and c.height > 0 end

---@param c ui.Component
---@return table
local function boxOver(c) return { parent = c.parent, x = c.x, y = c.y, w = c.width, h = c.height } end

---Finds the slots holding wanted items
---@param list ui.ComponentCollection
---@param wanted table<integer, boolean>
---@param pickedObj integer? the item the window's picked icon shows
---@return {slot: ui.Component, picked: boolean}[]
local function findSlots(list, wanted, pickedObj)
  local icons, kids = {}, {}
  list:IterateDynamicComponents(function(c)
    if c.categoryID == CATEGORY then return false end
    kids[#kids + 1] = c
    if c.type == ui.ComponentType.SPRITE then
      ---@cast c ui.Sprite
      if c.associatedObjectID > 0 and wanted[c.associatedObjectID] then icons[#icons + 1] = c end
    end
    return false
  end)

  local found = {}
  for _, icon in ipairs(icons) do
    local slot, picked = icon, icon.associatedObjectID == pickedObj
    for _, c in ipairs(kids) do
      local covers = c.x <= icon.x and c.y <= icon.y and c.x + c.width >= icon.x + icon.width and c.y + c.height >= icon.y + icon.height
      if c ~= icon and covers and c.width <= SLOT_MAX and c.height <= SLOT_MAX then
        if c.width * c.height > slot.width * slot.height then slot = c end
        if c.type == ui.ComponentType.SPRITE then
          ---@cast c ui.Sprite
          picked = picked or PICKED[c.spriteID] == true
        end
      end
    end
    found[#found + 1] = { slot = slot, picked = picked }
  end
  return found
end

---Boxes wanted slots, or shut section headers
---@param grids MakeGrid[]
---@param wanted table<integer, boolean>
---@param pickedObj integer?
---@param out table[]
---@return boolean listed a wanted item is there
---@return boolean picked a wanted item is picked
local function boxSlots(grids, wanted, pickedObj, out)
  local listed, picked = false, false
  for _, grid in ipairs(grids) do
    local list = get(grid.list) --[[@as ui.ComponentCollection?]]
    local slots = list and findSlots(list, wanted, pickedObj) or {}
    if #slots > 0 then
      ---@cast list ui.ComponentCollection
      listed = true
      if showing(list) then
        for _, s in ipairs(slots) do
          if s.picked then
            picked = true
          else
            out[#out + 1] = { parent = list, x = s.slot.x, y = s.slot.y, w = s.slot.width, h = s.slot.height }
          end
        end
      else
        -- section shut, box its header
        local header = get(grid.header)
        if showing(header) then
          ---@cast header ui.Component
          out[#out + 1] = boxOver(header)
        end
      end
    end
  end
  return listed, picked
end

---Finds the product's category position
---@param station string an enum VarPlayer: the station's categories
---@param products table<integer, boolean>
---@return integer|false|nil position false when nothing here makes it, nil with no station open
local function categoryOf(station, products)
  local value = var.VarPlayer[station].value
  -- an empty enum var reads as -1
  if type(value) == "number" then return nil end
  local lists = value --[[@as config.EnumType]]

  for _, pair in ipairs(lists.values) do
    local list = pair[2] --[[@as config.EnumType]]
    for _, item in ipairs(list.values) do
      local obj = item[2] --[[@as config.ObjType]]
      if products[obj.id] then return pair[1] end
    end
  end
  return false
end

---Boxes the open dropdown's option at a position
---@param window MakeWindow
---@param position integer
---@param out table[]
local function boxEntry(window, position, out)
  local list = get(window.entries) --[[@as ui.ComponentCollection?]]
  if not showing(list) then return end
  ---@cast list ui.ComponentCollection
  list:IterateDynamicComponents(function(c)
    if c.dynamicID == position and showing(c) then out[#out + 1] = { parent = list, x = c.x, y = c.y, w = c.width, h = c.height } end
    return false
  end)
end

---@param window MakeWindow
---@param out table[]
local function boxChoose(window, out)
  for _, choose in ipairs(window.choose) do
    local c = get(choose)
    if showing(c) then
      ---@cast c ui.Component
      out[#out + 1] = boxOver(c)
      return
    end
  end
end

---@param window MakeWindow
---@param products table<integer, boolean>
---@param materials table<integer, boolean>
---@param out table[]
function MakeHighlight:_targetsIn(window, products, materials, out)
  local make = get(window.make)
  if not showing(make) then return end
  ---@cast make ui.Component

  local icon = get(window.picked) --[[@as ui.Sprite?]]
  local pickedObj = icon and icon.associatedObjectID
  local listed, picked = boxSlots(window.grids, products, pickedObj, out)
  if picked or (pickedObj and pickedObj > 0 and products[pickedObj]) then
    out[#out + 1] = boxOver(make)
    return
  end
  if listed then return end

  -- not listed, box the bar it needs
  if window.materials and next(materials) then
    local barListed = boxSlots(window.materials, materials, nil, out)
    if barListed then return end
  end

  local position = window.station and categoryOf(window.station, products)
  -- wrong station, nothing here makes it
  if position == false then return end
  boxChoose(window, out)
  if position then boxEntry(window, position, out) end
end

---@param t table
---@return string
local function keyOf(t) return table.concat({ t.parent.interfaceID, t.parent.staticID, t.x, t.y, t.w, t.h }, ":") end

---Boxes the wanted products in whichever production window is open
---@param products table<integer, boolean>?
---@param materials table<integer, boolean>? the bars to pick when the product isn't listed
---@param dt number?
function MakeHighlight:highlight(products, materials, dt)
  if not products or not next(products) or not Settings.get("widgets") then return self:hideAll() end
  self.windows = self.windows or knownWindows()

  local targets = {}
  for _, window in ipairs(self.windows) do
    self:_targetsIn(window, products, materials or {}, targets)
  end

  local want = {}
  for _, t in ipairs(targets) do
    if t.parent then want[keyOf(t)] = t end
  end
  for key in pairs(self._boxes.byKey) do
    if not want[key] then self._boxes:remove(key) end
  end
  if not next(want) then return end

  self._time = self._time + (dt or 0.016)
  local pulse = Settings.get("pulse") and (0.5 + 0.5 * math.sin(self._time * 5)) or 0.5
  local colour = Settings.vector("widgetColour", 0.22 + 0.30 * pulse)
  for key, t in pairs(want) do
    local box = self._boxes:ensureHl(t, key)
    if box then
      box.colour = colour
      box.hidden = false
    end
  end
end

---@return nil
function MakeHighlight:hideAll() self._boxes:resetCache() end

return MakeHighlight
