-- Passes while the loaded maze section matches a layout fingerprint.
local MazeRoute = require("quests-new/sliskes-endgame/mazeroute")
local Requirement = require("src/requirements/requirement")

---@class SectionRequirement: Requirement
---@field fp table<string, string>
local SectionRequirement = setmetatable({}, { __index = Requirement })
SectionRequirement.__index = SectionRequirement

---@generic T
---@param self T
---@param fp table<string, string>
---@param text string?
---@return T
function SectionRequirement:new(fp, text)
  local r = Requirement.new(self, text or "")
  r.fp = fp
  return r
end

function SectionRequirement:_check() return MazeRoute.sectionMatches(self.fp) end

return SectionRequirement
