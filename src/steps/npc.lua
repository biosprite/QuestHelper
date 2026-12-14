-- NpcStep: highlight an NPC to talk to / interact with.
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local Distance = require("src/game/distance")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")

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

---Finds all entities with the specified npcIds, sorted ascending by distance
---@return {npc: NPCEntity, d :integer}[]
---@private
function NpcStep:_findEntities()
  local out = {}
  local range = self.maxRoamRange or 48
  local origin

  if Player.IsAvailable() then
    origin = Player.GetEntity().coordGrid
  else
    origin = self:resolvedCoord()
  end

  local func = NPCList.ByParentConfigID
  if self._exact then func = NPCList.ByConfigID end

  for _, cfgId in ipairs(self.npcIds) do
    local varReq = self.varRequirements[cfgId]
    if varReq then
      varReq:isDirty() -- kind of a hacky way; we should prob improve dirtiness checking
      if varReq:check() ~= false then goto nextNpc end
    end

    local found = func(cfgId) or {}
    for _, npc in ipairs(found) do
      local d = origin and Distance.chebyshev(npc.coordGrid, origin) or 0
      if d <= range and (not origin or npc.coordGrid.level == origin.level) and self:_onCoords(npc.coordGrid) then
        out[#out + 1] = { npc = npc, d = d }
      end
    end

    ::nextNpc::
  end

  table.sort(out, function(a, b) return a.d < b.d end)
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
  if found[1] then return found[1].npc.coordGrid end
  return self:resolvedCoord()
end

---Remove the roof for an NPC entity on the given coord
---@param id integer
---@param coord CoordGrid
---@private
function NpcStep:_addRoofRemoval(id, coord)
  local player = Player.IsAvailable() and Player.GetEntity() or nil
  if not player or coord.level < player.coordGrid.level then return end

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
  local tilesToMark = {}

  for _, e in ipairs(found) do
    local c, l, w, at, height
    if not e.npc.isValid then goto continue end
    at = CoordFine.new(e.npc.coordGrid.level, e.npc.position)
    height = self:arrowHeight(at, e.npc.aabb and e.npc.aabb.maxY, 256)
    self:_offerGuidanceTarget(e.npc.coordGrid, at, e.npc.uid, height)
    self._entityMarked = true
    if not self._hideArrow then overlay:markTarget(at, { npcUID = e.npc.uid, arrowHeight = height }) end
    if not e.npc.aabb then goto continue end

    w = math.max(e.npc.aabb.width, Shapes.TILE_SIZE)
    l = math.max(e.npc.aabb.length, Shapes.TILE_SIZE)
    if self._snapToGrid then
      c = e.npc.coordGrid:ToCoordFine(false)
      local h = World.GetGroundHeight(c.level, c.x, c.z, HeightOffsetType.GROUND_DECOR)
      c.position = c.position + Vector3.new(0, h, 0)
    else
      c = CoordFine.new(e.npc.coordGrid.level, e.npc.position)
      c.position = c.position - Vector3.new(w / 2, 0, l / 2)
    end

    if self:_inRenderDistance(e.npc.coordGrid) then tilesToMark[#tilesToMark + 1] = { c = c, id = tostring(e.npc.uid), w = w, l = l } end

    ::continue::
    if Settings.get("removeRoof") then self:_addRoofRemoval(e.npc.uid, e.npc.coordGrid) end

    if self._rightClick then overlay:drawIconMarker(e.npc.coordGrid, id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT, height) end

    if not self.allowMultipleHighlights then break end
  end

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
