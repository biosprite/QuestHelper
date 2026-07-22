---TBD: was thinking this could be a class of data-based helpers that can be sent
---and shared between players at runtime, probably using json
---does not use the QuestSpec cause it's not necessarily a quest

local Helper = require("src/core/helper")

---@class DataSpec: Helper
local DataSpec = setmetatable({}, Helper)
DataSpec.__index = DataSpec

return DataSpec
