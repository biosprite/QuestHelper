local ItemRequirement = require("src/requirements/item")

---@class MissingItemRequirement: ItemRequirement
local MissingItemRequirement = setmetatable({}, ItemRequirement)
MissingItemRequirement.__index = MissingItemRequirement

---@return boolean
function MissingItemRequirement:_check()
  local carried = self:totalCount(true)
  return carried ~= nil and carried == 0 and self:bankCount() == 0
end

return MissingItemRequirement
