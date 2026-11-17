-- Skill level requirement.
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local enum = config.Enum.STAT_TO_STRING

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

---@param st SkillType
---@return string
local function skillName(st) return enum:GetOutputValue(st) end

function SkillRequirement:getDisplayText()
  if self.text and self.text ~= "" then return self.text end
  return formatStr("Level {} {}", tostring(self.level), skillName(self.skillType))
end

---"Mining 20"
---@return string
function SkillRequirement:getSkillAndLevel() return formatStr("{} {}", skillName(self.skillType), tostring(self.level)) end

---Any one of the skills
---@param ... SkillRequirement
---@return Composite
function SkillRequirement.either(...)
  local skills, names = { ... }, {}
  for i, skill in ipairs(skills) do
    names[i] = skill:getSkillAndLevel()
  end
  return Logic.OR(skills):setName(table.concat(names, " or "))
end

return SkillRequirement
