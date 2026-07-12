-- Quest reward value types (display-only metadata).
local Rewards = {}

local function reward(kind, text)
    return { rewardType = kind, getDisplayText = function() return text end }
end

function Rewards.questPoints(n)
    return reward("QUEST_POINT", n .. " Quest Point" .. (n == 1 and "" or "s"))
end

function Rewards.experience(skillName, xp)
    return reward("EXPERIENCE", xp .. " " .. skillName .. " XP")
end

function Rewards.item(name, quantity)
    quantity = quantity or 1
    return reward("ITEM", quantity .. " x " .. name)
end

function Rewards.unlock(text)
    return reward("UNLOCK", text)
end

return Rewards
