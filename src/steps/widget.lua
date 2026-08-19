local Step = require("src/steps/step")

---@class StaticPair
---@field id integer
---@field parentID integer

---@class WidgetStep: Step
---@field type "static" | "dynamic"
---@field staticPairs StaticPair[] In the static case
---@field dynamicPairs DynamicEntry[] In the dynamic case
---@field private _components table<string, Rectangle> Currently drawn components
local WidgetStep = setmetatable({}, Step)
WidgetStep.__index = WidgetStep

---@generic T
---@param self T
---@param text string?
---@param ids StaticPair|StaticPair[]|DynamicEntry|DynamicEntry[]
---@param componentType ("static" | "dynamic")?
---@return T
function WidgetStep:new(helper, text, ids, componentType)
  local s = Step.new(self, helper, text or "")
  componentType = componentType or "static"

  ids = type(ids[1]) == "table" and ids or { ids }

  if componentType == "static" then
    s.staticPairs = ids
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
  if c.dynamicID then -- dynamic case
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

---@private
function WidgetStep:clear()
  for _, c in pairs(self._components) do
    c:Destroy()
  end

  self._components = {}
end

---@protected
function WidgetStep:_renderContent()
  local col = Vector4.new(0, 1, 1, 0.5)

  if self.staticPairs then -- static case
    for _, c in ipairs(self.staticPairs) do
      local comp = ui.Interfaces:GetComponent(c.id)
      if not comp then
        log(formatStr("[WidgetStep] component id {} not found", c))
        goto continue
      end

      local parent = ui.Interfaces:GetComponent(c.parentID) --[[@as ui.ComponentCollection]]
      if not parent then
        log(formatStr("[WidgetStep] parent id {} not found", c))
        goto continue
      end

      self:markComponent(comp, parent, col)
      ::continue::
    end
  else -- dynamic case
    for _, entry in ipairs(self.dynamicPairs) do
      local comp = ui.Interfaces:GetComponent(entry.interfaceId, entry.staticId, entry.categoryId, entry.dynamicId)
      if not comp then
        log(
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

      --TODO: not working yet, will have to wait on finding the parent component api feature
      ::continue::
    end
  end
end

function WidgetStep:shutDown()
  Step.shutDown(self)
  self:clear()
end

return WidgetStep
