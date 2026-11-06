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
local Reward = setmetatable({}, Requirement)
Reward.__index = Reward

---@alias RewardType
---| "QUEST_POINT"
---| "EXPERIENCE"
---| "ITEM"
---| "UNLOCK"

---Generic new reward
---@param text string
---@param kind RewardType?
---@return Reward
function Reward:new(text, kind)
  local r = Requirement.new(self, text)
  r.rewardType = kind or "UNLOCK"

  return r
end

---@param n integer
---@return Reward
function Reward:questPoints(n)
  local r = self:new(formatStr("{} Quest Point{}", n, n > 1 and "s" or ""), "QUEST_POINT")

  r.amount = n
  r.icon = id.Sprite.STONEMENUSIDEICONS_2
  return r
end

---@param skill SkillType
---@param xp integer
---@param lamp boolean? Whether the XP is received in a lamp or not
---@return Reward
function Reward:experience(skill, xp, lamp)
  local r = self:new(xp .. (lamp and " XP Lamp" or " XP"), "EXPERIENCE")
  r.skillType = skill
  r.xp = xp
  return r
end

---@param name string
---@param quantity integer?
---@param itemId integer? game item id, for wiki links and icons
---@return Reward
function Reward:item(name, quantity, itemId)
  quantity = quantity or 1
  local qtyStr = quantity > 1 and (quantity .. " x ") or ""
  local r = self:new(qtyStr .. name, "ITEM")
  r.name = name
  r.quantity = quantity or 1
  r.itemId = itemId

  return r
end

return Reward
