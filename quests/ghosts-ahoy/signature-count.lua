local VarCountRequirement = require("src/requirements/varcount")

---@class SignatureCount: VarCountRequirement
local SignatureCount = setmetatable({}, { __index = VarCountRequirement })
SignatureCount.__index = SignatureCount

---@return integer
function SignatureCount:count() return math.max(0, VarCountRequirement.count(self) - 1) end

return SignatureCount
