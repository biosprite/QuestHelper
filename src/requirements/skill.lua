-- Skill level requirement.
local Requirement = require("src/requirements/requirement")

---A row
---@class SkillRequirement: Requirement
---@field skillType SkillType
---@field level integer
---@field boostable boolean
local SkillRequirement = setmetatable({}, Requirement)
SkillRequirement.__index = SkillRequirement

---@generic T
---@param self T
---@param skillType SkillType
---@param level integer
---@param boostable boolean?
---@param text string?
---@return T
function SkillRequirement:new(skillType, level, boostable, text)
  local s = Requirement.new(self, text or tostring(level))
  s.skillType = skillType
  s.level = level
  s.boostable = boostable or false

  return s
end

function SkillRequirement:_check()
  if not Player.IsAvailable() then return false end
  local current = self.boostable and Player.GetLevelGameplay(self.skillType) or Player.GetLevelUncapped(self.skillType)
  return current ~= nil and current >= self.level
end

function SkillRequirement:indeterminate() return not Player.IsAvailable() end

---@enum SKILLS
local SKILLS = {
  "Attack",
  "Defence",
  "Strength",
  "Constitution",
  "Ranged",
  "Prayer",
  "Magic",
  "Cooking",
  "Woodcutting",
  "Fletching",
  "Fishing",
  "Firemaking",
  "Crafting",
  "Smithing",
  "Mining",
  "Herblore",
  "Agility",
  "Thieving",
  "Slayer",
  "Farming",
  "Runecrafting",
  "Hunter",
  "Construction",
  "Summoning",
  "Dungeoneering",
  "Divination",
  "Invention",
  "Archaeology",
  "Necromancy",
}

local NAME_OF = {}
for _, name in ipairs(SKILLS) do
  local skill = SkillType[name:upper()]
  if skill then NAME_OF[skill] = name end
end

---@param st SkillType
---@return string
local function skillName(st)
  return NAME_OF[st] or tostring(st)
end

function SkillRequirement:getDisplayText()
  if self.text and self.text ~= "" then return self.text end
  return formatStr("Level {} {}", tostring(self.level), skillName(self.skillType))
end

return SkillRequirement
