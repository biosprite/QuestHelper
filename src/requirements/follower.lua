local Requirement = require("src/requirements/requirement")

---@class FollowerRequirement: Requirement
---@field objId integer
---@field reverse boolean?
local FollowerRequirement = setmetatable({}, Requirement)
FollowerRequirement.__index = FollowerRequirement

---@generic T
---@param self T
---@param text string
---@param objId integer?
---@return T
function FollowerRequirement:new(text, objId)
  local f = Requirement.new(self, text or "")
  f.objId = objId

  return f
end

---Shorthand of making a follower requirement that is true for any
---object (also none) that is currently our follower, except the given one.
---@param text string?
---@param objId integer
---@return FollowerRequirement
function FollowerRequirement:except(text, objId)
  local f = Requirement.new(self, text or "")
  f.objId = objId
  f.reverse = true

  return f
end

function FollowerRequirement:none()
  local f = Requirement.new(self, "No follower")
  f.objId = nil

  return f
end

function FollowerRequirement:check()
  local v = var.VarPlayer.FOLLOWER_OBJ
  if not v then return false end

  local result = false

  local objId = v.value and v.value.id
  if not self.objId and objId == -1 then
    result = true
  else
    result = objId == self.objId
  end

  if self.reverse then return not result end
  return result
end

function FollowerRequirement:indeterminate() return not var.VarPlayer.FOLLOWER_OBJ end

return FollowerRequirement
