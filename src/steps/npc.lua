-- NpcStep: highlight an NPC to talk to / interact with.
local DetailedStep = require("src/steps/detailed")
local Coords = require("src/coords")
local Shapes = require("src/render/shapes")
local Settings = require("src/core/settings")

---@class NpcStep: DetailedStep
---@field npcIds integer[]
---@field maxRoamRange integer
---@field mustBeFocusedOnPlayer boolean
---@field npcName string?
---@field coords CoordGrid[]?
---@field coord (CoordGrid | RegionRelativePoint)?
---@field allowMultipleHighlights boolean
---@field private _snapToGrid boolean
---@field private _removeRoofIDs table<integer, boolean> Which NPCs have been tackled this frame for their roof removals
---@field private _warned boolean?
local NpcStep = setmetatable({}, { __index = DetailedStep })
NpcStep.__index = NpcStep

---@generic T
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

  s._removeRoofIDs = {}
  s._snapToGrid = false

  return s
end

---@param name string
---@return NpcStep
function NpcStep:setNpcName(name)
  if name and name ~= "" then self.npcName = name end
  return self
end

---@param v boolean?
function NpcStep:snapToGrid(v)
  self._snapToGrid = v ~= false
  return self
end

---@param ... integer
---@return NpcStep
function NpcStep:addAlternateNpcs(...)
  for _, id in ipairs({ ... }) do
    self.npcIds[#self.npcIds + 1] = id
  end
  return self
end

---@param v boolean?
---@return NpcStep
function NpcStep:setAllowMultipleHighlights(v)
  self.allowMultipleHighlights = v ~= false
  return self
end

---@param v integer
---@return NpcStep
function NpcStep:setMaxRoamRange(v)
  self.maxRoamRange = v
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
function NpcStep:findEntities()
  local out = {}
  local range = self.maxRoamRange or 48
  local origin
  if Player.IsAvailable() then
    origin = Player.GetEntity().coordGrid
  else
    origin = self:resolvedCoord()
  end

  for _, cfgId in ipairs(self.npcIds) do
    local found = NPCList.ByConfigID(cfgId) or {}
    for _, npc in ipairs(found) do
      local d = origin and math.max(math.abs(npc.coordGrid.x - origin.x), math.abs(npc.coordGrid.z - origin.z)) or 0
      if d <= range and (not origin or npc.coordGrid.level == origin.level) and self:_onCoords(npc.coordGrid) then
        out[#out + 1] = { npc = npc, d = d }
      end
    end
  end
  table.sort(out, function(a, b) return a.d < b.d end)
  return out
end

---Find the closest entity
---@return NPCEntity?
---@private
function NpcStep:findEntity()
  local found = self:findEntities()
  return found[1] and found[1].npc or nil
end

---Find the name of the NPC this step is targeting
---@return string?
---@private
function NpcStep:targetName()
  if self.npcName then return self.npcName end
  for _, cfgId in ipairs(self.npcIds) do
    local cfg = config.NPC.FromID(cfgId)
    if cfg and cfg.name and cfg.name ~= "" then return cfg.name end
  end
  return nil
end

---Finds all entities with the stored NPC name, sorted ascending by distance
---@return {npc: NPCEntity, d :integer}[]
---@private
function NpcStep:findByName()
  local name = self:targetName()
  if not name then return {} end
  local origin = self:resolvedCoord()
  local range = self.maxRoamRange or 48
  local out = {}
  local found = NPCList.ByName(name)

  if not found then return {} end

  for _, npc in ipairs(found) do
    local d = origin and math.max(math.abs(npc.coordGrid.x - origin.x), math.abs(npc.coordGrid.z - origin.z)) or 0
    if d <= range and (not origin or npc.coordGrid.level == origin.level) and self:_onCoords(npc.coordGrid) then
      out[#out + 1] = { npc = npc, d = d }
    end
  end

  table.sort(out, function(a, b) return a.d < b.d end)
  return out
end

---Try to find the set NPCs, regardless if they were set by name or ID
---@return "id" | "name" | "none"
---@return {npc: NPCEntity, d :integer}[]
---@protected
function NpcStep:_resolveHighlight()
  local byId = self:findEntities()
  if #byId > 0 then return "id", byId end
  local byName = self:findByName()
  if #byName > 0 then return "name", byName end
  return "none", {}
end

---@return CoordGrid?
function NpcStep:minimapTarget()
  local _, found = self:_resolveHighlight()
  if found[1] then return found[1].npc.coordGrid end
  return self:resolvedCoord()
end

---Remove the roof for an NPC entity on the given coord
---@param id integer
---@param coord CoordGrid
---@private
function NpcStep:_addRoofRemoval(id, coord)
  local done = self._removeRoofIDs[id]
  -- have to check for nil specifically: nil = not existent so we create a new one
  -- false = last frame we already had it
  -- true = shouldn't happen but it means we already handled this uid
  if done == nil then
    World.RemoveRoof.Add(tostring(id), coord)
    return
  end
  self._removeRoofIDs[id] = true
end

---@private
function NpcStep:_clearRoofRemovals()
  for id, set in pairs(self._removeRoofIDs) do
    if not set then
      World.RemoveRoof.Remove(tostring(id))
      self._removeRoofIDs[id] = nil
    else
      self._removeRoofIDs[id] = false
    end
  end
end

---@param overlay Overlay
---@protected
function NpcStep:_renderNpcs(overlay)
  local mode, found = self:_resolveHighlight()
  if not self._warned and mode == "name" then
    self._warned = true
    log("[NpcStep] npc found by name: " .. tostring(found[1].npc.parentConfigID))
  end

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

    tilesToMark[#tilesToMark + 1] = { c = c, id = tostring(e.npc.uid), w = w, l = l }

    ::continue::
    --TODO: configurable with remove roof
    self:_addRoofRemoval(e.npc.uid, e.npc.coordGrid)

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
