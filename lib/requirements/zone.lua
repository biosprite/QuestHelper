-- Zone presence requirement.
local Class = loadfile("lib/class")
local Requirement = loadfile("lib/requirements/requirement")

local ZoneRequirement = Class(Requirement)

function ZoneRequirement:init(...)
    local zones, checkNotIn, text = {}, false, nil
    for i = 1, select("#", ...) do
        local a = select(i, ...)
        if type(a) == "table" and type(a.contains) == "function" then
            zones[#zones + 1] = a
        elseif type(a) == "boolean" then
            checkNotIn = a
        elseif type(a) == "string" then
            text = a
        end
    end
    ZoneRequirement.super.init(self, text or "")
    self.zones = zones
    self.zone = zones[1]
    self.checkNotIn = checkNotIn
end

function ZoneRequirement:playerCoord()
    if not Player.IsAvailable() then return nil end
    local entity = Player.GetEntity()
    return entity and entity.coordGrid or nil
end

function ZoneRequirement:check()
    local coord = self:playerCoord()

    if coord == nil then return false end
    local inside = false
    for _, z in ipairs(self.zones) do
        if z:contains(coord) then inside = true; break end
    end
    if self.checkNotIn then return not inside end
    return inside
end

return ZoneRequirement
