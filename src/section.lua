-- PanelDetails: a labelled section of the sidebar grouping related steps.

---@class Section
local Section = {}
Section.__index = Section

function Section.new(header, steps, requirements, recommended)
  return setmetatable({
    header = header,
    steps = steps or {},
    requirements = requirements or {},
    recommended = recommended or {},
  }, Section)
end

return Section
