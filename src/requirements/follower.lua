local VarRequirement = require("src/requirements/var")

local CONFIG_NAME = "FOLLOWER_OBJ"

---@class FollowerRequirement: VarRequirement
---@field objId integer
---@field reverse boolean?
local FollowerRequirement = setmetatable({}, VarRequirement)
FollowerRequirement.__index = FollowerRequirement

---@generic T
---@param self T
---@param text string
---@param objId integer
---@return T
function FollowerRequirement:new(text, objId)
  local f = VarRequirement.new(self, CONFIG_NAME, objId, "==", "VarPlayer", text)
  f.objId = objId

  return f
end

---Shorthand of making a follower requirement that is true for any
---object (also none) that is currently our follower, except the given one.
---@param text string?
---@param objId integer
---@return FollowerRequirement
function FollowerRequirement:except(text, objId)
  local f = VarRequirement.new(self, CONFIG_NAME, objId, "~=", "VarPlayer", text)
  f.objId = objId

  return f
end

function FollowerRequirement:none()
  local f = VarRequirement.new(self, CONFIG_NAME, -1, "==", "VarPlayer", "No follower or pet summoned")
  f.objId = nil

  return f
end

return FollowerRequirement
