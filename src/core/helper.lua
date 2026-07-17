local Section = require("src/section")

---@class Helper
---@field name string
---@field topStep Step? The active root step. This step can have children (leafs), e.g. with conditional steps
---@field steps Step[]
local Helper = {}
Helper.__index = Helper

---@generic T
---@param self T
---@param name any
---@return T
function Helper:new(name)
  local h = setmetatable({}, self)
  h.steps = {}
  h.name = name

  return h
end

---@return boolean
function Helper:start() return true end
function Helper:stop() end
function Helper:advance(_) end
function Helper:tick() end

---@return Requirement[]
function Helper:getGeneralRequirements() return {} end
---@return Requirement[]
function Helper:getSkillRequirements() return {} end
---@return ItemRequirement[]
function Helper:getRequiredItems() return {} end
---@return ItemRequirement[]
function Helper:getRecommendedItems() return {} end
---@return Requirement[]
function Helper:getCombatRequirements() return {} end
---@return Reward[]
function Helper:getRewards() return {} end
---@return boolean
function Helper:isComplete() return false end

function Helper:getCurrentLeaf()
  if not self.topStep then return nil end
  local a = self.topStep:getActiveStep()

  log(formatStr("active step: {}", a.text))
  return a
end

---@param overlay Overlay
function Helper:render(overlay)
  local leaf = self:getCurrentLeaf()
  if leaf then leaf:render(overlay) end
end

function Helper:getSections()
  local ordered = {}
  local keys = {}

  for k in pairs(self.steps) do
    table.insert(keys, k)
  end

  table.sort(keys)

  for _, k in ipairs(keys) do
    ordered[#ordered + 1] = self.steps[k]
  end

  return { Section:new("Walkthrough", ordered, {}, {}) }
end

return Helper
