-- DetailedQuestStep: a step with a world location to highlight.
local Class = loadfile("lib/class")
local QuestStep = loadfile("lib/steps/queststep")

local DetailedQuestStep = Class(QuestStep)

local function isRequirement(x)
    return type(x) == "table"
        and (type(x.check) == "function" or type(x.getDisplayText) == "function")
end

local function appendRequirements(dst, list)
    for _, r in ipairs(list or {}) do
        if isRequirement(r) then
            dst[#dst + 1] = r
        elseif type(r) == "table" then
            for _, rr in ipairs(r) do
                if isRequirement(rr) then dst[#dst + 1] = rr end
            end
        end
    end
end

function DetailedQuestStep:init(helper, a, b, ...)
    local coord, text, reqs
    if type(a) == "string" then
        coord, text, reqs = nil, a, { b, ... }
    else
        coord, text, reqs = a, b, { ... }
    end
    DetailedQuestStep.super.init(self, helper, text)
    self.coord = coord
    appendRequirements(self.requirements, reqs)
    self.tileMarkers = {}
end

function DetailedQuestStep:addRequirement(req)
    appendRequirements(self.requirements, { req })
    return self
end

function DetailedQuestStep:addItemRequirements(reqs)
    appendRequirements(self.requirements, reqs)
    return self
end

function DetailedQuestStep:addTileMarker(coord)
    self.tileMarkers[#self.tileMarkers + 1] = coord
    return self
end

function DetailedQuestStep:addTileMarkers(...)
    for _, c in ipairs({ ... }) do self:addTileMarker(c) end
    return self
end

function DetailedQuestStep:setWorldPoint(coord)
    self.coord = coord
    return self
end

local function safe(fn) local ok, v = pcall(fn); if ok then return v end end

local GROUND_ITEM_RADIUS = 30
function DetailedQuestStep:groundItemTile()
    if self.coord == nil or self.locIds ~= nil or self.npcIds ~= nil then return nil end
    if type(ObjStackList) ~= "table" then return nil end
    local lvl = self.coord.level or 0
    local best, bestD
    for _, r in ipairs(self.requirements) do
        if isRequirement(r) and type(r.ids) == "table" then
            for _, id in ipairs(r.ids) do
                if type(id) == "number" then
                    local ok, found = pcall(ObjStackList.ByConfigID, id)
                    if ok and type(found) == "table" then
                        for _, e in ipairs(found) do
                            local c = safe(function() return e.coordGrid end)
                            if type(c) == "table" and type(c.x) == "number"
                                and (c.level or 0) == lvl then
                                local cz = c.z or c.y or 0
                                local d = math.max(math.abs(c.x - self.coord.x),
                                                   math.abs(cz - self.coord.z))
                                if d <= GROUND_ITEM_RADIUS and (bestD == nil or d < bestD) then
                                    best, bestD = c, d
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if best and log and self._groundLog ~= bestD then
        self._groundLog = bestD
        log(string.format("[grounditem] '%s' on ground at %d,%d,%d (authored %d,%d,%d)",
            tostring(self.text and self.text[1]), best.x, (best.z or best.y or 0), lvl,
            self.coord.x, self.coord.z, lvl))
    end
    return best
end

function DetailedQuestStep:render(overlay)
    if self.coord then
        overlay:markTarget(self:groundItemTile() or self.coord)
    end
    for _, c in ipairs(self.tileMarkers) do
        overlay:markTarget(c)
    end
end

return DetailedQuestStep
