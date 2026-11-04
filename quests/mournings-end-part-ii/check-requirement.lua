-- Passes when its function returns true.
local Requirement = require("src/requirements/requirement")

---@class CheckRequirement: Requirement
---@field test fun(): boolean
local CheckRequirement = setmetatable({}, Requirement)
CheckRequirement.__index = CheckRequirement

---@generic T
---@param self T
---@param text string
---@param test fun(): boolean
---@return T
function CheckRequirement:new(text, test)
  local r = Requirement.new(self, text)
  r.test = test
  return r
end

function CheckRequirement:_check() return self.test() end

return CheckRequirement
