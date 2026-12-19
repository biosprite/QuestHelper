-- NpcStep: highlight an NPC to talk to / interact with.
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local Distance = require("src/game/distance")
local Nearby = require("src/game/nearby")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")
local Util = require("src/util")

local EXACT = { exact = true }
local LIVE = {} ---@type NPCEntity[]
-- smaller box changes are animation, in fine units
local STEADY = 32

---An npc as last seen, never the entity
---@class SeenNpc
---@field frame integer the last one it was there
---@field x number
---@field y number
---@field z number
---@field grid CoordGrid
---@field at CoordFine
---@field height number? the arrow's
---@field top number? its box's top above its feet, nil without a box
---@field tile {c: FinePoint, id: string, w: number, l: number, sig: string?}

---@class FoundNpc
---@field npc NPCEntity
---@field seen SeenNpc
---@field d integer tiles away

---@class NpcStep: DetailedStep
---@field npcIds integer[]
---@field maxRoamRange integer
---@field mustBeFocusedOnPlayer boolean
---@field npcName string?
---@field coords CoordGrid[]?
---@field coord (CoordGrid | RegionRelativePoint)?
---@field allowMultipleHighlights boolean
---@field varRequirements table<integer, VarRequirement>
---@field private _snapToGrid boolean
---@field private _removeRoofIDs table<integer, {key: string, x: integer, z: integer, level: integer, seen: boolean}>
---@field private _warned boolean?
---@field private _exact boolean? Whether to match the configID or by parent config ID
---@field private _found FoundNpc[] refilled by _findEntities
---@field private _npcTiles table[] the tiles of those in render distance, refilled each frame
---@field private _seen table<integer, SeenNpc> by uid
---@field private _frame integer
local NpcStep = setmetatable({}, { __index = DetailedStep })
NpcStep.__index = NpcStep

---This uses the parent NPC config ID.
---@see NpcStep.exact to match by the exact config ID.
---
---@generic T: NpcStep
---@param self T
---@param helper Helper
---@param text string
---@param npcIds integer|integer[]|nil
---@param coord StepCoord?
---@param ... Requirement[]?
---@return T
function NpcStep:new(helper, text, npcIds, coord, ...)
  local s = DetailedStep.new(self, helper, text, coord, ...)
  s._entityDestination = true
  s.npcIds = type(npcIds) == "table" and npcIds or { npcIds }
  s.allowMultipleHighlights = true
  s.maxRoamRange = 48
  s.mustBeFocusedOnPlayer = false
  s.npcName = nil
  s.varRequirements = {}

  s._removeRoofIDs = {}
  s._snapToGrid = false
  s._found, s._npcTiles = {}, {}
  s._seen, s._frame = {}, 0

  return s
end

function NpcStep:exact(helper, text, npcIds, coord, ...)
  local s = self:new(helper, text, npcIds, coord, ...)
  s._exact = true

  return s
end

---@generic T: NpcStep
---@param self T
---@param name string
---@return T
function NpcStep:setNpcName(name)
  if name and name ~= "" then self.npcName = name end
  return self
end

---@generic T: NpcStep
---@param self T
---@param v boolean?
---@return T
function NpcStep:snapToGrid(v)
  self._snapToGrid = v ~= false
  return self
end

---@generic T: NpcStep
---@param self T
---@param ... integer
---@return T
function NpcStep:addAlternateNpcs(...)
  for _, id in ipairs({ ... }) do
    self.npcIds[#self.npcIds + 1] = id
  end
  return self
end

---@generic T: NpcStep
---@param self T
---@param v boolean?
---@return T
function NpcStep:setAllowMultipleHighlights(v)
  self.allowMultipleHighlights = v ~= false
  return self
end

---@generic T: NpcStep
---@param self T
---@param v integer
---@return T
function NpcStep:setMaxRoamRange(v)
  self.maxRoamRange = v
  return self
end

---@generic T: NpcStep
---@param self T
---@param v boolean?
---@return T
function NpcStep:setRightClick(v)
  self._rightClick = v ~= false
  return self
end

---This function allows you to map NPC IDs to VarRequirements
---NPCs will only be highlighted if the mapped VarRequirement is NOT fulfilled
---@generic T: NpcStep
---@param self T
---@param mapping table<integer, VarRequirement>?
---@return T
function NpcStep:setVarRequirements(mapping)
  self.varRequirements = mapping or {}
  return self
end

---@param coords CoordGrid|CoordGrid[]
---@return NpcStep
function NpcStep:addCoords(coords)
  self.coords = coords[1] and coords or { coords }
  return self
end

---@param coord CoordGrid
---@return boolean
function NpcStep:_onCoords(coord)
  if not self.coords then return true end
  for _, target in ipairs(self.coords) do
    local resolved = Coords.resolve(target)
    if resolved and resolved.level == coord.level and resolved.x == coord.x and resolved.z == coord.z then return true end
  end
  return false
end

---@param v boolean?
---@return NpcStep
function NpcStep:setMustBeFocusedOnPlayer(v)
  self.mustBeFocusedOnPlayer = v ~= false
  if self.mustBeFocusedOnPlayer then self.allowMultipleHighlights = true end
  return self
end

---@param a FoundNpc
---@param b FoundNpc
---@return boolean
local function nearer(a, b) return a.d < b.d end

---Ignores changes that are only animation
---@param last number?
---@param now number
---@return number
local function steady(last, now) return last and math.abs(now - last) < STEADY and last or now end

---@param uid integer
---@param grid CoordGrid
---@param x number
---@param y number
---@param z number
---@return SeenNpc
local function newSeen(uid, grid, x, y, z)
  local level = grid.level
  return {
    frame = 0,
    x = x,
    y = y,
    z = z,
    grid = Coords.worldPoint(grid.x, grid.z, level),
    at = CoordFine.new(level, x, y, z),
    tile = { c = { level = level, x = x, y = y, z = z }, id = tostring(uid), w = Shapes.TILE_SIZE, l = Shapes.TILE_SIZE },
  }
end

---Position every frame, the rest when looking
---@param npc NPCEntity
---@return SeenNpc
---@private
function NpcStep:_see(npc)
  local uid, pos = npc.uid, npc.position
  local x, y, z = pos.x, pos.y, pos.z
  local seen = self._seen[uid]
  -- a few of the npcs each frame
  local looking = not seen or not self._lookEvery or (self._frame + uid) % self._lookEvery == 0

  if looking then
    local grid, box = npc.coordGrid, npc.aabb
    if not seen then
      seen = newSeen(uid, grid, x, y, z)
      self._seen[uid] = seen
    elseif grid.x ~= seen.grid.x or grid.z ~= seen.grid.z or grid.level ~= seen.grid.level then
      seen.grid = Coords.worldPoint(grid.x, grid.z, grid.level)
    end
    seen.top = box and steady(seen.top, box.maxY - y)
    if box then
      local tile = seen.tile
      tile.w, tile.l = steady(tile.w, math.max(box.width, Shapes.TILE_SIZE)), steady(tile.l, math.max(box.length, Shapes.TILE_SIZE))
    end
  end
  seen.frame = self._frame

  local moved = seen.x ~= x or seen.y ~= y or seen.z ~= z or seen.at.level ~= seen.grid.level
  if moved then
    seen.x, seen.y, seen.z = x, y, z
    seen.at = CoordFine.new(seen.grid.level, x, y, z)
  end
  if moved or looking then
    seen.height = self:arrowHeight(seen.at, seen.top and y + seen.top, 256)
    if seen.top then self:_placeTile(seen) end
  end
  return seen
end

---Puts an npc's tile under it
---@param seen SeenNpc
---@private
function NpcStep:_placeTile(seen)
  local tile = seen.tile
  local c = tile.c
  c.level = seen.grid.level
  if self._snapToGrid then
    local corner = seen.grid:ToCoordFine(false)
    local h = World.GetGroundHeight(corner.level, corner.x, corner.z, HeightOffsetType.GROUND_DECOR)
    c.x, c.y, c.z = corner.x, corner.y + h, corner.z
  else
    c.x, c.y, c.z = seen.x - tile.w / 2, seen.y, seen.z - tile.l / 2
  end
  tile.sig = Shapes.tileSignature(c, tile.w, tile.l)
end

---Lets go of npcs that are no longer there
---@private
function NpcStep:_forgetGone()
  for uid, seen in pairs(self._seen) do
    if seen.frame ~= self._frame then self._seen[uid] = nil end
  end
end

---Finds all entities with the specified npcIds, sorted ascending by distance
---@return FoundNpc[] # refilled by the next call
---@private
function NpcStep:_findEntities()
  local out, n = self._found, 0
  local range = self.maxRoamRange or 48
  local origin = self:_playerTile() or self:resolvedCoord()
  self._frame = self._frame + 1

  local opts = self._exact and EXACT or nil

  for _, cfgId in ipairs(self.npcIds) do
    local varReq = self.varRequirements[cfgId]
    if varReq then
      varReq:isDirty() -- kind of a hacky way; we should prob improve dirtiness checking
      if varReq:check() ~= false then goto nextNpc end
    end

    for _, npc in ipairs(Nearby.liveNpcs(cfgId, opts, LIVE)) do
      local seen = self:_see(npc)
      local grid = seen.grid
      local d = origin and Distance.chebyshev(grid, origin) or 0
      if d <= range and (not origin or grid.level == origin.level) and self:_onCoords(grid) then
        n = n + 1
        local entry = out[n] or {}
        entry.npc, entry.seen, entry.d = npc, seen, d
        out[n] = entry
      end
    end

    ::nextNpc::
  end

  Util.trim(out, n)
  if self._looking ~= false then self:_forgetGone() end
  table.sort(out, nearer)
  return out
end

---Find the closest entity
---@return NPCEntity?
---@private
function NpcStep:_findEntity()
  local found = self:_findEntities()
  return found[1] and found[1].npc or nil
end

---@return CoordGrid?
function NpcStep:minimapTarget()
  local found = self:_findEntities()
  if found[1] then return found[1].seen.grid end
  return self:resolvedCoord()
end

---Remove the roof for an NPC entity on the given coord
---@param id integer
---@param coord CoordGrid
---@private
function NpcStep:_addRoofRemoval(id, coord)
  local here = self:_playerTile()
  if not here or coord.level < here.level then return end

  local entry = self._removeRoofIDs[id]
  if not entry or entry.x ~= coord.x or entry.z ~= coord.z or entry.level ~= coord.level then
    local key = formatStr("{}:npc:{}", tostring(self), id)
    World.RemoveRoof.Add(key, coord)
    entry = { key = key, x = coord.x, z = coord.z, level = coord.level, seen = true }
    self._removeRoofIDs[id] = entry
  end
  entry.seen = true
end

---@private
---@param all boolean?
---@return nil
function NpcStep:_clearRoofRemovals(all)
  for id, entry in pairs(self._removeRoofIDs) do
    if all or not entry.seen then
      World.RemoveRoof.Remove(entry.key)
      self._removeRoofIDs[id] = nil
    else
      entry.seen = false
    end
  end
end

function NpcStep:startUp()
  DetailedStep.startUp(self)
  for _, v in pairs(self.varRequirements) do
    v:register()
  end
end

---@return nil
function NpcStep:shutDown()
  DetailedStep.shutDown(self)
  self:_clearRoofRemovals(true)
  -- lets go of the npcs
  Util.trim(self._found, 0)
  Util.trim(self._npcTiles, 0)
  Util.clear(self._seen)

  for _, v in pairs(self.varRequirements) do
    v:unregister()
  end
end

---@return nil
function NpcStep:clearRender()
  DetailedStep.clearRender(self)
  self:_clearRoofRemovals(true)
end

---@param overlay Overlay
---@protected
function NpcStep:_renderNpcs(overlay)
  local found = self:_findEntities()
  local tilesToMark, marked = self._npcTiles, 0

  for _, e in ipairs(found) do
    local npc, seen = e.npc, e.seen
    local grid, height, uid = seen.grid, nil, npc.uid
    if not npc.isValid then goto continue end
    height = seen.height
    self:_offerGuidanceTarget(grid, seen.at, uid, height)
    self._entityMarked = true
    if not self._hideArrow then self:_markTarget(overlay, seen.at, height, uid) end

    if seen.top and self:_inRenderDistance(grid) then
      marked = marked + 1
      tilesToMark[marked] = seen.tile
    end

    ::continue::
    if Settings.get("removeRoof") then self:_addRoofRemoval(uid, grid) end

    if self._rightClick then overlay:drawIconMarker(grid, id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT, height) end

    if not self.allowMultipleHighlights then break end
  end

  Util.trim(tilesToMark, marked)
  self:_renderDynamicTiles(overlay, tilesToMark, true, Settings.get("npcStyle"))
end

---@param overlay Overlay
---@protected
function NpcStep:_renderContent(overlay)
  -- First render NPCs to ensure we set self._entityMarked
  self:_renderNpcs(overlay)
  DetailedStep._renderContent(self, overlay)
  self:_clearRoofRemovals()
end

return NpcStep
