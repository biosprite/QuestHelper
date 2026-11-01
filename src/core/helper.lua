local Section = require("src/section")
local Types = require("src/types")

---@class Helper
---@field name string
---@field topStep Step? The active root step. This step can have children (leafs), e.g. with conditional steps
---@field steps Step[]
---@field private _allReqs Requirement[]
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

---Static helper function to get some basic info to display in
---the UI without having to fully load and parse the helper
---@param _ any
---@return HelperInfo
function Helper.getHelperInfo(_)
  return {
    name = "Unknown",
    alphabeticName = "Unknown",
    state = Types.HelperState.UNKNOWN,
  }
end

function Helper:_consolidateAllReqs()
  local result = {}
  local len = 0
  for _, t in ipairs({
    self:getGeneralRequirements(),
    self:getSkillRequirements(),
    self:getRequiredItems(),
    self:getRecommendedItems(),
    self:getRewards(),
    self:getWatchedRequirements(),
  }) do
    table.move(t, 1, #t, len + 1, result)
    len = len + #t
  end

  self._allReqs = result
end

---@return boolean
function Helper:start() return true end
function Helper:stop() end
function Helper:tick() end

function Helper:getAlphabeticName() return self.name end

function Helper:getPercentComplete() return 0 end

---@return HelperState
function Helper:getState() return Types.HelperState.UNKNOWN end

---@return Requirement[]
function Helper:getGeneralRequirements() return {} end
---@return QuestRequirement[]
function Helper:getQuestRequirements() return {} end
---@return SkillRequirement[]
function Helper:getSkillRequirements() return {} end
---@return ItemRequirement[]
function Helper:getRequiredItems() return {} end
---@return ItemRequirement[]
function Helper:getRecommendedItems() return {} end
---@return Requirement[]
function Helper:getCombatRequirements() return {} end
---@return Reward[]
function Helper:getRewards() return {} end
---@return Requirement[]
function Helper:getWatchedRequirements() return {} end

---@return Requirement[]
function Helper:getAllRequirements()
  if not self._allReqs then self:_consolidateAllReqs() end
  return self._allReqs
end

---@return boolean
function Helper:isComplete() return false end
---@return string?
function Helper:getCompletionNote() return nil end
---@return string?
function Helper:getWarning() return nil end
---@return boolean
function Helper:isStarted() return false end

---@return string?
function Helper:getReplayAction() return nil end
function Helper:startReplay() end

function Helper:getCurrentLeaf()
  if not self.topStep then return nil end
  local a = self.topStep:getActiveStep()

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
    keys[#keys + 1] = k
  end

  table.sort(keys)

  for _, k in ipairs(keys) do
    ordered[#ordered + 1] = self.steps[k]
  end

  return { Section:new("Walkthrough", ordered, {}, {}) }
end

return Helper
