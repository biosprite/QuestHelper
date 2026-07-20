-- Section: a labelled section of the sidebar grouping related steps.

---@class Section
---@field header string
---@field steps Step[]
---@field requirements Requirement[]?
---@field recommended Requirement[]?
local Section = {}
Section.__index = Section

---@param header string
---@param steps Step[]
---@param requirements Requirement[]?
---@param recommended Requirement[]?
---@return Section
function Section:new(header, steps, requirements, recommended)
  return setmetatable({
    header = header or "?",
    steps = steps or {},
    requirements = requirements or {},
    recommended = recommended or {},
  }, { __index = self })
end

return Section
