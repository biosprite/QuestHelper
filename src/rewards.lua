local Requirement = require("src/requirements/requirement")

---A reward is technically not a requirement, but it behaves the same way in the UI. For consistency's sake, it is a requirement under the hood.
---@class Reward: Requirement
---@field rewardType RewardType
---@field name string?
---@field quantity integer?
---@field itemId integer?
---@field icon integer?
---@field skillType SkillType?
---@field xp integer?
---@field amount integer?
---@field getDisplayText fun(self: Reward?): string
local Reward = setmetatable({}, Requirement)
Reward.__index = Reward

---@alias RewardType
---| "QUEST_POINT"
---| "EXPERIENCE"
---| "ITEM"
---| "UNLOCK"

---@param kind RewardType
---@param text string
---@param fields table?
---@return Reward
local function reward(kind, text, fields)
  local r = setmetatable(fields or {}, Reward)
  r.rewardType = kind
  r.getDisplayText = function() return text end
  return r
end

---@param n integer
---@return Reward
function Reward.questPoints(n)
  return reward("QUEST_POINT", formatStr("{} Quest Point{}", n, n > 1 and "s" or ""), { amount = n, icon = id.Sprite.STONEMENUSIDEICONS_2 })
end

---@param skill SkillType
---@param xp integer
---@return Reward
function Reward.experience(skill, xp) return reward("EXPERIENCE", xp .. " XP", { skillType = skill, xp = xp }) end

---@param name string
---@param quantity integer?
---@param itemId integer? game item id, for wiki links and icons
---@return Reward
function Reward.item(name, quantity, itemId)
  return reward("ITEM", (quantity or 1) .. " x " .. name, { name = name, quantity = quantity or 1, itemId = itemId })
end

---@param text string
---@return Reward
function Reward.unlock(text) return reward("UNLOCK", text, { name = text }) end

return Reward
