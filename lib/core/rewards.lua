-- Quest reward value types (display-only metadata).
---@class Rewards
---@field rewardType RewardType,
---@field getDisplayText fun(self: Rewards?): string
local Rewards = {}

---@alias RewardType
---| "QUEST_POINT"
---| "EXPERIENCE"
---| "ITEM"
---| "UNLOCK"

---@param kind RewardType
---@param text string
---@return Rewards
local function reward(kind, text)
  return { rewardType = kind, getDisplayText = function() return text end }
end

---@param n integer
---@return Rewards
function Rewards.questPoints(n)
  return reward("QUEST_POINT", n .. " Quest Point" .. (n == 1 and "" or "s"))
end

function Rewards.experience(skillName, xp)
  return reward("EXPERIENCE", xp .. " " .. skillName .. " XP")
end

function Rewards.item(name, quantity) return reward("ITEM", (quantity or 1) .. " x " .. name) end

function Rewards.unlock(text) return reward("UNLOCK", text) end

return Rewards
