-- Skill level requirement.
local Class = loadfile("lib/class")
local Requirement = loadfile("lib/requirements/requirement")

local SkillRequirement = Class(Requirement)

function SkillRequirement:init(skillType, level, canBeBoosted, text)
    SkillRequirement.super.init(self, text or "")
    self.skillType = skillType
    self.level = level
    self.canBeBoosted = canBeBoosted or false
end

function SkillRequirement:check()
    if not Player.IsAvailable() then return false end
    local current = self.canBeBoosted
        and Player.GetLevelGameplay(self.skillType)
        or Player.GetLevelUncapped(self.skillType)
    return current ~= nil and current >= self.level
end

local SKILLS = {
    "Attack", "Defence", "Strength", "Constitution", "Ranged", "Prayer", "Magic", "Cooking",
    "Woodcutting", "Fletching", "Fishing", "Firemaking", "Crafting", "Smithing", "Mining",
    "Herblore", "Agility", "Thieving", "Slayer", "Farming", "Runecrafting", "Hunter",
    "Construction", "Summoning", "Dungeoneering", "Divination", "Invention", "Archaeology",
    "Necromancy",
}
local NAME_OF
local function skillName(st)
    if NAME_OF == nil then
        NAME_OF = {}
        if SkillType then
            for _, n in ipairs(SKILLS) do local v = SkillType[n:upper()]; if v ~= nil then NAME_OF[v] = n end end
        end
    end
    return NAME_OF[st] or tostring(st)
end

function SkillRequirement:getDisplayText()
    if self.text and self.text ~= "" then return self.text end
    return string.format("Level %s %s", tostring(self.level), skillName(self.skillType))
end

return SkillRequirement
