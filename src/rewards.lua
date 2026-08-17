-- Quest reward value types: display text plus structured fields (skill/xp/item id/amount)
-- so tooling can render real rows and link items by id.
---@class Reward
---@field rewardType RewardType
---@field name string?
---@field quantity integer?
---@field itemId integer?
---@field skill string?
---@field xp integer?
---@field amount integer?
---@field getDisplayText fun(self: Reward?): string
local Reward = {}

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
  local r = fields or {}
  r.rewardType = kind
  r.getDisplayText = function() return text end
  return r
end

---@param n integer
---@return Reward
function Reward.questPoints(n)
  return reward("QUEST_POINT", n .. " Quest Point" .. (n == 1 and "" or "s"), { amount = n })
end

---@param skillName string
---@param xp integer
---@return Reward
function Reward.experience(skillName, xp)
  return reward("EXPERIENCE", xp .. " " .. skillName .. " XP", { skill = skillName, xp = xp })
end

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
