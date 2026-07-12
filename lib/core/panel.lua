-- PanelDetails: a labelled section of the sidebar grouping related steps.
local Panel = {}
Panel.__index = Panel

function Panel.new(header, steps, requirements, recommended)
    return setmetatable({
        header = header,
        steps = steps or {},
        requirements = requirements or {},
        recommended = recommended or {},
    }, Panel)
end

return Panel
