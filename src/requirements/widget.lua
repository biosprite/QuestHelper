local IfaceWalk = require("src/render/ifacewalk")
local Requirement = require("src/requirements/requirement")

---Checking for a dynamic component needs at least the interfaceId, the dynamicID and the containing staticId.
---@class DynamicEntry
---@field interfaceId integer
---@field staticId integer
---@field categoryId integer? Defaults to 0
---@field dynamicId integer

---@class WidgetRequirement: Requirement
---@field componentType "static" | "dynamic" | "interface"
---@field combinedIds integer[]? In the static case
---@field dynamicPairs DynamicEntry[] In the dynamic case
---@field interfaceIds integer[]? In the interface case: every component of these, at any depth
---@field onlyVisible boolean True if the req is only met when the component is visible (opposite of 'drawn but hidden')
---@field latch boolean Whether the requirement stays met after it's seen once
---@field protected _seen boolean
local WidgetRequirement = setmetatable({}, Requirement)
WidgetRequirement.__index = WidgetRequirement

---@generic T
---@param self T
---@param componentType "static" | "dynamic" | "interface"
---@param ids integer | integer[] | table<integer, integer[]>
---@param onlyVisible boolean?
---@param latch boolean?
---@return T
function WidgetRequirement:new(componentType, ids, onlyVisible, latch)
  local w = Requirement.new(self, "widget")
  ids = type(ids) == "table" and ids or { ids }

  w.componentType = componentType or "static"
  if w.componentType == "static" then
    w.combinedIds = ids
  elseif w.componentType == "dynamic" then
    w.dynamicPairs = ids
  elseif w.componentType == "interface" then
    w.interfaceIds = ids
  else
    log("[widget-requirement] invalid type passed: " .. componentType)
  end

  w.onlyVisible = onlyVisible == nil or onlyVisible ~= false
  w.latch = latch == nil or latch ~= false
  w._seen = false

  return w
end

---@protected
---@return ui.Component[]
function WidgetRequirement:getComponents()
  local comps = {}

  -- Every component of an interface, for text that is somewhere in a box without a known component
  -- to name. An option box titles itself on a different component each time it is built.
  if self.componentType == "interface" then
    for _, iid in ipairs(self.interfaceIds) do
      IfaceWalk.walk(iid, function(comp) comps[#comps + 1] = comp end)
    end

    return comps
  end

  if self.componentType == "static" then
    for _, id in ipairs(self.combinedIds) do
      local c = ui.Interfaces:GetComponent(id)
      if c then comps[#comps + 1] = c end
    end

    return comps
  end

  -- dynamic
  for _, entry in ipairs(self.dynamicPairs) do
    local c = ui.Interfaces:GetComponent(entry.interfaceId or 0, entry.staticId or 0, entry.categoryId or 0, entry.dynamicId or 0)
    if c then comps[#comps + 1] = c end
  end

  return comps
end

function WidgetRequirement:reset()
  Requirement.reset(self)
  self._seen = false
end

function WidgetRequirement:_check()
  if self.latch and self._seen then return true end

  local comps = self:getComponents()

  if not self.onlyVisible then
    self._seen = #comps > 0
    return self._seen
  end

  for _, c in ipairs(comps) do
    if not c.hidden and c.visible and c.alpha ~= 0 and c.width > 0 and c.height > 0 then
      self._seen = true
      return true
    end
  end

  return false
end

return WidgetRequirement
