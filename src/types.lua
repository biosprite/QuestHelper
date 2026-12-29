---@class Types
local Types = {}

---Named similar to requirements so we can share colours
---@enum HelperState
Types.HelperState = {
  NOT_STARTED = "unmet",
  IN_PROGRESS = "inprogress",
  COMPLETED = "met",
  UNKNOWN = "unknown",
}

---@class HelperInfo
---@field name string
---@field alphabeticName string
---@field state HelperState
---@field members boolean
---@field miniquest boolean
---@field seasonal boolean?
---@field hidden boolean?
---@field canStart boolean

return Types
