local Requirement = require("src/requirements/requirement")

local FIRST_SKILL, LAST_SKILL = 0, 28

---@class AllSkillsAtLeast: Requirement
---@field level integer
local AllSkillsAtLeast = setmetatable({}, { __index = Requirement })
AllSkillsAtLeast.__index = AllSkillsAtLeast

---@param level integer
---@return AllSkillsAtLeast
function AllSkillsAtLeast:new(level)
  local a = Requirement.new(self, level .. " in every skill")
  a.level = level
  return a
end

-- Determinate whenever the levels can be read, so the detail panel can colour the row met or
-- unmet rather than leaving it grey.
function AllSkillsAtLeast:indeterminate() return not Player.IsAvailable() end

function AllSkillsAtLeast:_check()
  if not Player.IsAvailable() then return false end
  for id = FIRST_SKILL, LAST_SKILL do
    local lvl = Player.GetLevelUncapped(id)
    if lvl == nil or lvl < self.level then return false end
  end
  return true
end

return AllSkillsAtLeast
