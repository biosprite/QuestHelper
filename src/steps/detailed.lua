-- DetailedQuestStep: a step with a world location to highlight.
local Coords = require("src/coords")
local Step = require("src/steps/step")

---@class DetailedStep: Step
---@field coord (CoordGrid | RegionRelativePoint)?
---@field tileMarkers (CoordGrid | RegionRelativePoint)[]?
---@field routes (CoordGrid | RegionRelativePoint)[][]?
---@field iconMarkers { coord: CoordGrid | RegionRelativePoint, sprite: integer }[]?
local DetailedStep = setmetatable({}, { __index = Step })
DetailedStep.__index = DetailedStep

local function isRequirement(x) return type(x) == "table" and (type(x.check) == "function" or type(x.getDisplayText) == "function") end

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

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param coord CoordGrid?
---@param ... Requirement[]?
---@return T
function DetailedStep:new(helper, text, coord, ...)
  local s = Step.new(self, helper, text)
  s.coord = coord
  appendRequirements(s.requirements, { ... })
  s.tileMarkers = {}
  s.routes = {}
  s.iconMarkers = {}
  s._highlightZones = {}
  return s
end

function DetailedStep:addRequirement(req)
  appendRequirements(self.requirements, { req })
  return self
end

function DetailedStep:addItemRequirements(reqs)
  appendRequirements(self.requirements, reqs)
  return self
end

---@param coord CoordGrid
---@return DetailedStep
function DetailedStep:addTileMarker(coord)
  self.tileMarkers[#self.tileMarkers + 1] = coord
  return self
end

---@param ... CoordGrid
---@return DetailedStep
function DetailedStep:addTileMarkers(...)
  for _, c in ipairs({ ... }) do
    self:addTileMarker(c)
  end
  return self
end

---A routing line drawn through the given tiles, in authoring order.
---@param ... CoordGrid
---@return DetailedStep
function DetailedStep:addRoute(...)
  self.routes[#self.routes + 1] = { ... }
  return self
end

---A tile marked with a sprite floating above it (e.g. id.Sprite.* icons).
---@param coord CoordGrid
---@param spriteId integer
---@return DetailedStep
function DetailedStep:addIconMarker(coord, spriteId)
  self.iconMarkers[#self.iconMarkers + 1] = { coord = coord, sprite = spriteId }
  return self
end

---Safe-to-stand tiles: outlined tile with a shield icon floating above, no arrow.
---@param ... CoordGrid
---@return DetailedStep
function DetailedStep:addSafeTiles(...)
  for _, c in ipairs({ ... }) do
    self.iconMarkers[#self.iconMarkers + 1] = { coord = c, sprite = id.Sprite.STATICONS_2 }
  end
  return self
end

function DetailedStep:setWorldPoint(coord)
  self.coord = coord
  return self
end

local function safe(fn)
  local ok, v = pcall(fn)
  if ok then return v end
end

---Resolve the authored coord into the current world (identity outside regions).
---@return CoordGrid?
function DetailedStep:resolvedCoord() return Coords.resolve(self.coord) end

---Where the minimap arrow should point; live entity positions override the authored coord.
---@return CoordGrid?
function DetailedStep:minimapTarget() return self:resolvedCoord() end

local GROUND_ITEM_RADIUS = 30
---@param coord CoordGrid? the step's resolved coord, in the current world's space
function DetailedStep:groundItemTile(coord)
  if not coord or self.locIds or self.npcIds then return nil end
  local lvl = coord.level or 0
  local best, bestD
  for _, r in ipairs(self.requirements) do
    if isRequirement(r) and type(r.ids) == "table" then
      for _, id in ipairs(r.ids) do
        if type(id) == "number" then
          local ok, found = pcall(ObjStackList.ByConfigID, id)
          if ok and type(found) == "table" then
            for _, e in ipairs(found) do
              local c = safe(function() return e.coordGrid end)
              if type(c) == "table" and type(c.x) == "number" and (c.level or 0) == lvl then
                local cz = c.z or c.y or 0
                local d = math.max(math.abs(c.x - coord.x), math.abs(cz - coord.z))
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
    log(
      string.format(
        "[grounditem] '%s' on ground at %d,%d,%d (authored %d,%d,%d)",
        tostring(self.text and self.text[1]),
        best.x,
        (best.z or best.y or 0),
        lvl,
        coord.x,
        coord.z,
        lvl
      )
    )
  end
  return best
end

---Tile markers, routes, icon markers and highlight zones — everything but the
---primary target. Subclasses that replace render() should still call this.
---@param overlay Overlay
function DetailedStep:renderExtras(overlay)
  for _, c in ipairs(self.tileMarkers) do
    overlay:markTarget(Coords.resolve(c))
  end
  for _, r in ipairs(self.routes) do
    local pts = {}
    for i, c in ipairs(r) do
      pts[i] = Coords.resolve(c) or false
    end
    overlay:drawRoute(pts)
  end
  for _, im in ipairs(self.iconMarkers) do
    overlay:drawIconMarker(Coords.resolve(im.coord), im.sprite)
  end
  for _, z in ipairs(self._highlightZones) do
    --TODO: make it work with instances
    overlay:markZone(z)
  end
end

function DetailedStep:render(overlay)
  local coord = self:resolvedCoord()
  if coord then overlay:markTarget(self:groundItemTile(coord) or coord) end
  self:renderExtras(overlay)
end

return DetailedStep
