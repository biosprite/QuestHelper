local Requirement = require("src/requirements/requirement")
local snowman = require("quests-new/violet-is-blue/snowman")

---Met while any of the three snowmen is part built. 0 is untouched and 4 is finished, so only 1 to 3
---is a snowman waiting on something.
---@class SnowmanUnderway: Requirement
local SnowmanUnderway = setmetatable({}, { __index = Requirement })
SnowmanUnderway.__index = SnowmanUnderway

function SnowmanUnderway:_check()
  for _, name in ipairs(snowman.STATE_VARS) do
    local v = var.VarPlayer[name]
    if v ~= nil and type(v.value) == "number" and v.value >= 1 and v.value <= 3 then return true end
  end
  return false
end

function SnowmanUnderway:indeterminate() return false end

return SnowmanUnderway
