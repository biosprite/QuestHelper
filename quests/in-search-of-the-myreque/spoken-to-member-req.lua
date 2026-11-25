local VarRequirement = require("src/requirements/var")

---@class ISOMSpokenToMemberReq: VarRequirement
---@field wanted integer
local SpokenToMemberReq = setmetatable({}, VarRequirement)
SpokenToMemberReq.__index = SpokenToMemberReq

---@param name string
---@param mask integer
---@return ISOMSpokenToMemberReq
function SpokenToMemberReq:new(name, mask)
  return VarRequirement.new(self, "THSFM_SPOKEN_ALLMYREQUE", mask, "&", "VarPlayer", "Spoken to " .. name)
end

---@return boolean
function SpokenToMemberReq:_check() return type(self.value) == "number" and (self.value & self.wanted) ~= 0 end

return SpokenToMemberReq
