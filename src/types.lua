---@class Types
local Types = {}

---@enum HelperState
Types.HelperState = {
  NOT_STARTED = "not_started",
  IN_PROGRESS = "in_progress",
  COMPLETED = "completed",
  UNKNOWN = "unknown",
}

---@class HelperInfo
---@field name string
---@field alphabeticName string
---@field state HelperState

return Types
