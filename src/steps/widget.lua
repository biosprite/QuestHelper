local Settings = require("src/core/settings")
local Step = require("src/steps/step")

---@class WidgetStep: Step
---@field type "static" | "dynamic"
---@field staticIds integer[] the static case
---@field dynamicPairs DynamicEntry[] In the dynamic case
---@field private _components table<string, Rectangle> Currently drawn components
local WidgetStep = setmetatable({}, Step)
WidgetStep.__index = WidgetStep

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
  local sig = compSig(component)
  local c = self._components[sig]

  if c then
    c.colour = colour
    c:SetSize(component.width, component.height)
    c:SetPos(component.x, component.y)
    return
  end

  c = ui.Rectangle.new(parent)
  if not c then
    log("[WidgetStep] could not create Rectangle")
    self:clear()
    return
  end

  c:SetSize(component.width, component.height)
  c:SetPos(component.x, component.y)
  c.fill = true
  c.colour = colour
  self._components[sig] = c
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

---@protected
function WidgetStep:clear()
  for _, c in pairs(self._components) do
    c:Destroy()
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
    for _, entry in ipairs(self.dynamicPairs) do
      local comp = ui.Interfaces:GetComponent(entry.interfaceId, entry.staticId, entry.categoryId, entry.dynamicId)
      if not comp then
        self:missedOnce(
          formatStr("{}|{}|{}|{}", entry.interfaceId, entry.staticId, entry.categoryId, entry.dynamicId),
          formatStr(
            "[WidgetStep] dynamic component {} {} {} {} not found",
            entry.interfaceId,
            entry.staticId,
            entry.categoryId,
            entry.dynamicId
          )
        )
        goto continue
      end

      -- ui.Rectangle.new wants a ComponentCollection and a leaf is not one, so a box here needs the
      -- slot's parent collection, which GetComponent does not hand back. ShopStep takes it off the
      -- walk instead.
      ::continue::
    end
  end
end

function WidgetStep:shutDown()
  Step.shutDown(self)
  self:clear()
end

return WidgetStep
