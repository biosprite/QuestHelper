-- NpcStep: highlight an NPC to talk to / interact with.
local DetailedStep = require("src/steps/detailed")

---@class NpcStep: DetailedStep
---@field npcIds integer[]
---@field maxRoamRange integer
---@field mustBeFocusedOnPlayer boolean
---@field npcName string?
---@field coord (CoordGrid | RegionRelativePoint)?
---@field allowMultipleHighlights boolean
local NpcStep = setmetatable({}, { __index = DetailedStep })
NpcStep.__index = NpcStep

---@param helper Helper
---@param text string
---@param npcIds integer|integer[]
---@param coord CoordGrid?
---@param ... Requirement[]?
---@return NpcStep
function NpcStep:new(helper, text, npcIds, coord, ...)
  local s = DetailedStep.new(self, helper, text, coord, ...)
  s.npcIds = type(npcIds) == "table" and npcIds or { npcIds }
  s.allowMultipleHighlights = true
  s.maxRoamRange = 48
  s.coord = coord
  s.mustBeFocusedOnPlayer = false
  s.npcName = nil

  return s
end

---@param name string
---@return NpcStep
function NpcStep:setNpcName(name)
  if name and name ~= "" then self.npcName = name end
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
  local origin = self:resolvedCoord()

  for _, cfgId in ipairs(self.npcIds) do
    local found = NPCList.ByConfigID(cfgId)
    for _, npc in ipairs(found) do
      local d = origin and math.max(math.abs(npc.coordGrid.x - origin.x), math.abs(npc.coordGrid.z - origin.z)) or 0
      if d <= range then out[#out + 1] = { npc = npc, d = d } end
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
    local ok, cfg = pcall(function() return config.NPC.FromID(cfgId) end)
    if ok and cfg and cfg.name and cfg.name ~= "" then return cfg.name end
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
    if d <= range then out[#out + 1] = { npc = npc, d = d } end
  end

  table.sort(out, function(a, b) return a.d < b.d end)
  return out
end

---Try to find the set NPCs, regardless if they were set by name or ID
---@return "id" | "name" | "none"
---@return {npc: NPCEntity, d :integer}[]
function NpcStep:resolveHighlight()
  local byId = self:findEntities()
  if #byId > 0 then return "id", byId end
  local byName = self:findByName()
  if #byName > 0 then return "name", byName end
  return "none", {}
end

---@return CoordGrid?
function NpcStep:minimapTarget()
  local _, found = self:resolveHighlight()
  if found[1] then return found[1].npc.coordGrid end
  return self:resolvedCoord()
end

---Render this step using the given overlay, drawing all necessary elements on screen
---@param overlay Overlay
function NpcStep:render(overlay)
  local mode, found = self:resolveHighlight()

  if mode == "none" then
    local coord = self:resolvedCoord()
    if coord then overlay:markTarget(coord) end
    return
  end

  local colour = (mode == "name") and overlay.WARN or nil
  if self.allowMultipleHighlights then
    for i, e in ipairs(found) do
      local c = CoordFine.new(e.npc.coordGrid.level, e.npc.position)
      if i == 1 then
        overlay:markTargetFine(c, colour)
      else
        overlay:markTile(c, colour, true)
      end
    end
  else
    local c = CoordFine.new(found[1].npc.coordGrid.level, found[1].npc.position)
    overlay:markTargetFine(c, colour)
  end

  for _, z in ipairs(self._highlightZones or {}) do
    --TODO: make it work with instances
    local skipWhenInside = true
    overlay:markZone(z, skipWhenInside)
  end
end

return NpcStep
