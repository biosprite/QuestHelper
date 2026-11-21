local Settings = require("src/core/settings")
local Step = require("src/steps/step")

---@class WidgetStep: Step
---@field type "static" | "dynamic"
---@field staticIds integer[] the static case
---@field dynamicPairs DynamicEntry[] In the dynamic case
---@field private _components table<string, Rectangle> Currently drawn components
---@field private _boxHomes table<integer, {interfaceID: integer, staticID: integer}> Where each dynamic entry's box hangs
---@field private _unfindable boolean?
---@field private _boxLayer integer? Where boxes go for root components, see setBoxLayer
local WidgetStep = setmetatable({}, Step)
WidgetStep.__index = WidgetStep

local BOX_CATEGORY = 222

---@generic T
---@param self T
---@param text string?
---@param ids integer|integer[]|DynamicEntry|DynamicEntry[]
---@param componentType ("static" | "dynamic")?
---@return T
function WidgetStep:new(helper, text, ids, componentType)
  local s = Step.new(self, helper, text or "")
  componentType = componentType or "static"

  -- wrap a lone entry
  ids = type(ids) == "table" and (ids[1] or not next(ids)) and ids or { ids }

  if componentType == "static" then
    s.staticIds = ids
  else
    s.dynamicPairs = ids
  end
  s._tick = 0
  s._width = 1
  s._components = {}
  s._boxHomes = {}

  return s
end

---@param c Component
---@return string
local function compSig(c)
  if c.dynamicID and c.dynamicID ~= -1 then -- dynamic case
    return formatStr("{}|{}|{}", c.interfaceID, c.categoryID, c.dynamicID)
  end

  return tostring(c.staticID)
end

---@param component Component
---@param parent ui.ComponentCollection
---@param colour Vector4
---@private
function WidgetStep:markComponent(component, parent, colour)
  local x, y = component.x, component.y
  -- root components box in the step's layer
  if parent.interfaceID ~= component.interfaceID then
    local layer = self._boxLayer and ui.Interfaces:GetComponent(self._boxLayer)
    if layer then
      parent = layer --[[@as ui.ComponentCollection]]
      x, y = component.xyGlobal.x - layer.xyGlobal.x, component.xyGlobal.y - layer.xyGlobal.y
    else
      local where = formatStr("{}:{}", component.interfaceID, component.staticID)
      self:missedOnce("root " .. where, formatStr("[WidgetStep] {} is at its interface's root, give the step a setBoxLayer", where))
    end
  end

  local sig = compSig(component)
  local c = self._components[sig]

  if c then
    c.colour = colour
    c:SetSize(component.width, component.height)
    c:SetPos(x, y)
    return
  end

  c = ui.Rectangle.new(parent)
  if not c then
    log("[WidgetStep] could not create Rectangle")
    self:clear()
    return
  end

  c:SetSize(component.width, component.height)
  c:SetPos(x, y)
  c.fill = true
  c.clickthrough = true
  c.colour = colour
  self._components[sig] = c
end

---Boxes root components in this layer
---@param layer integer|string packed id or id.Component name of a layer in the same interface
---@return self
function WidgetStep:setBoxLayer(layer)
  if type(layer) == "string" then
    local packed = id.Component[layer]
    if not packed then log(formatStr("[WidgetStep] no component named {}", layer)) end
    layer = packed
  end
  self._boxLayer = layer
  return self
end

---@param key string
---@param msg string
---@private
function WidgetStep:missedOnce(key, msg)
  self._missed = self._missed or {}
  if self._missed[key] then return end
  self._missed[key] = true
  log(msg)
end

---The entry's box, found by id
---@param index integer
---@return ui.Component?
---@private
function WidgetStep:_findBox(index)
  local home = self._boxHomes[index]
  if not home then return nil end
  return ui.Interfaces:GetComponent(home.interfaceID, home.staticID, BOX_CATEGORY, index - 1)
end

---@param index integer
---@private
function WidgetStep:_dropBox(index)
  local box = self:_findBox(index)
  if box then box:Destroy() end
  self._boxHomes[index] = nil
end

---@param index integer
---@param parent ui.ComponentCollection
---@return ui.Component?
---@private
function WidgetStep:_makeBox(index, parent)
  local box = ui.Rectangle.new(parent, BOX_CATEGORY, index - 1)
  if not box then
    self._boxHomes[index] = nil
    self:missedOnce("create", "[WidgetStep] could not create Rectangle")
    return nil
  end

  if not self:_findBox(index) then
    box:Destroy()
    self._boxHomes[index] = nil
    self._unfindable = true
    self:missedOnce("unfindable", "[WidgetStep] a box cannot be found again by id, so none are drawn")
    return nil
  end

  box.fill = true
  box.clickthrough = true
  box:MoveToFront()
  return box
end

---Box a dynamic component
---@param index integer
---@param comp ui.Component
---@param colour Vector4
---@private
function WidgetStep:_placeBox(index, comp, colour)
  if self._unfindable then return end
  local parent = comp.parent
  if not parent then
    self:missedOnce("parent", "[WidgetStep] dynamic component has no parent")
    return
  end
  ---@cast parent ui.ComponentCollection

  local home = self._boxHomes[index]
  if home and (home.interfaceID ~= parent.interfaceID or home.staticID ~= parent.staticID) then self:_dropBox(index) end
  self._boxHomes[index] = { interfaceID = parent.interfaceID, staticID = parent.staticID }

  local box = self:_findBox(index) or self:_makeBox(index, parent)
  if not box then return end

  if box.x ~= comp.x or box.y ~= comp.y then box:SetPos(comp.x, comp.y) end
  if box.width ~= comp.width or box.height ~= comp.height then box:SetSize(comp.width, comp.height) end
  box.colour = colour
end

---@protected
function WidgetStep:clear()
  for _, c in pairs(self._components) do
    c:Destroy()
  end
  for index in pairs(self._boxHomes) do
    self:_dropBox(index)
  end

  self._components = {}
end

---@protected
function WidgetStep:_renderContent()
  if not Settings.get("widgets") then
    self:clear()
    return
  end
  local col = Settings.vector("widgetColour", 0.5)

  if self.staticIds then -- static case
    for _, c in ipairs(self.staticIds) do
      local comp = ui.Interfaces:GetComponent(c)
      if not comp then
        -- misses on open interfaces only
        if ui.Interfaces:GetInterface(c >> 16) then self:missedOnce(tostring(c), formatStr("[WidgetStep] component id {} not found", c)) end
        goto continue
      end

      local parent = comp.parent
      if not parent then
        log("PARENT NOT FOUND")
        goto continue
      end
      ---@cast parent ui.ComponentCollection

      self:markComponent(comp, parent, col)
      ::continue::
    end
  else -- dynamic case
    for index, entry in ipairs(self.dynamicPairs) do
      local category = entry.categoryId or 0
      local comp = ui.Interfaces:GetComponent(entry.interfaceId, entry.staticId, category, entry.dynamicId)
      if not comp then
        self:_dropBox(index)
        self:missedOnce(
          formatStr("{}|{}|{}|{}", entry.interfaceId, entry.staticId, category, entry.dynamicId),
          formatStr("[WidgetStep] dynamic component {} {} {} {} not found", entry.interfaceId, entry.staticId, category, entry.dynamicId)
        )
        goto continue
      end

      self:_placeBox(index, comp, col)
      ::continue::
    end
  end
end

function WidgetStep:shutDown()
  Step.shutDown(self)
  self:clear()
end

return WidgetStep
