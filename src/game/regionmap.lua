-- RegionMap: maps authored source-world coords into the current region ("instance").
-- Client only answers region -> source (copied-unit bottom-left: 8x8 zone or 64x64 ms);
-- scan bounds once per load, build both directions. Copies can repeat and be quarter-turn
-- rotated (client reports the unrotated source base; rotation inferred from neighbours).

local ZONE = 8
local MAPSQUARE = 64
local LEVELS = 4

---@class RegionSourceEntry
---@field srcLevel integer
---@field srcX integer
---@field srcZ integer
---@field unitX integer region-space bottom-left X of the copied unit this zone belongs to
---@field unitZ integer region-space bottom-left Z of the copied unit this zone belongs to
---@field rot integer? quarter-turns clockwise applied to the copied content (zone copies only)

---@class RegionMap
---@field epoch integer bumped whenever the cached mapping is invalidated
local RegionMap = { epoch = 0 }

---@type { byRegionZone: table<integer, RegionSourceEntry>, srcZones: table<integer, CoordGrid[]>, srcMapSquares: table<integer, CoordGrid[]>, built: table<integer, boolean> }?
local cache = nil
local sig = nil
-- zones that stayed unmapped even after a miss-triggered rescan; cleared on bounds change
local missed = {}

local function pack(level, x, z) return ((level or 0) << 28) | (x << 14) | z end

local function coordOf(level, x, z) return CoordGrid.new(pack(level, x, z)) end

function RegionMap.isRegion() return World.IsAvailable() and World.IsRegion() end

---@return { x: integer, z: integer, w: integer, h: integer }? bounds of the loaded world, in tiles
function RegionMap.tileBounds()
  if not World.IsAvailable() then return nil end
  local b = World.GetMapSquareBounds()
  if not b then return nil end

  local w, h = (b.w or b.width or 0), (b.h or b.height or 0)
  if w <= 0 or h <= 0 then return nil end
  -- the live client returns the rect as floats; floor so downstream string keys stay integral
  return {
    x = math.floor((b.x or 0) * MAPSQUARE),
    z = math.floor((b.y or 0) * MAPSQUARE),
    w = math.floor(w * MAPSQUARE),
    h = math.floor(h * MAPSQUARE),
  }
end

---South-west tile of the loaded world; the anchor for region-relative coordinates.
---@param level integer?
---@return CoordGrid?
function RegionMap.southWest(level)
  local b = RegionMap.tileBounds()
  if b == nil then return nil end
  return coordOf(level or 0, b.x, b.z)
end

local function currentSig()
  if not RegionMap.isRegion() then return "world" end
  local b = RegionMap.tileBounds()
  if b == nil then return "region:?" end
  return string.format("region:%d,%d,%d,%d", b.x, b.z, b.w, b.h)
end

---Per-tick change check (no bounds-changed event exists).
function RegionMap.tick()
  local s = currentSig()
  if s ~= sig then
    sig = s
    cache = nil
    missed = {}
    RegionMap.epoch = RegionMap.epoch + 1
  end
end

---Force a rescan on next use without waiting for a bounds change.
function RegionMap.invalidate()
  cache = nil
  RegionMap.epoch = RegionMap.epoch + 1
end

local function ensureCache()
  if cache == nil then cache = { byRegionZone = {}, srcZones = {}, srcMapSquares = {}, built = {} } end
  return cache
end

---Source-local tile offset -> region-local, for k clockwise quarter-turns.
local function rotOffset(k, dx, dz)
  k = k % 4
  if k == 0 then return dx, dz end
  if k == 1 then return dz, ZONE - 1 - dx end
  if k == 2 then return ZONE - 1 - dx, ZONE - 1 - dz end
  return ZONE - 1 - dz, dx
end

local DIRS = { { 1, 0 }, { 0, 1 }, { -1, 0 }, { 0, -1 } }

---Region direction d -> source direction rotCCW^k(d).
local function rotDirCCW(k, dx, dz)
  for _ = 1, k % 4 do
    dx, dz = -dz, dx
  end
  return dx, dz
end

---Per-zone source bottom-left of an entry (mapsquare entries store the unit base).
local function zoneSourceBase(e, rzx, rzz) return e.srcX + (rzx - e.unitX), e.srcZ + (rzz - e.unitZ) end

---Infer rotation: neighbour in region direction d must hold src + rotCCW^k(d)*ZONE.
---Best-scoring k wins; ties/isolated -> 0.
---@param level integer
---@param zones integer[][] region zone bottom-lefts scanned as zone copies on this level
local function inferRotations(level, zones)
  local c = ensureCache()
  for _, zc in ipairs(zones) do
    local e = c.byRegionZone[pack(level, zc[1], zc[2])]
    local bestK, bestScore = 0, 0
    for k = 0, 3 do
      local score = 0
      for _, d in ipairs(DIRS) do
        local n = c.byRegionZone[pack(level, zc[1] + d[1] * ZONE, zc[2] + d[2] * ZONE)]
        if n ~= nil and n.srcLevel == e.srcLevel then
          local sdx, sdz = rotDirCCW(k, d[1], d[2])
          local nsx, nsz = zoneSourceBase(n, zc[1] + d[1] * ZONE, zc[2] + d[2] * ZONE)
          if nsx == e.srcX + sdx * ZONE and nsz == e.srcZ + sdz * ZONE then score = score + 1 end
        end
      end
      if score > bestScore then
        bestK, bestScore = k, score
      end
    end
    e.rot = bestK
  end
end

local function addSource(dict, srcKey, level, x, z)
  local list = dict[srcKey]
  if list == nil then
    list = {}
    dict[srcKey] = list
  end
  list[#list + 1] = coordOf(level, x, z)
end

---Scan one level: one client call per zone, once per load.
---@param level integer
local function buildLevel(level)
  local c = ensureCache()
  if c.built[level] then return end
  c.built[level] = true

  if not RegionMap.isRegion() then return end
  local b = RegionMap.tileBounds()
  if b == nil then return end

  local zonesW, zonesH = b.w // ZONE, b.h // ZONE
  local raw = {}
  for zi = 0, zonesW - 1 do
    raw[zi] = {}
    for zj = 0, zonesH - 1 do
      local s = World.GetRegionSourceForCoordGrid(coordOf(level, b.x + zi * ZONE, b.z + zj * ZONE))
      if s then raw[zi][zj] = s end
    end
  end

  -- ms copy = all zones of a region ms report one identical 64-aligned source; else per-zone
  local zoneCopies = {}
  local perMS = MAPSQUARE // ZONE
  for mi = 0, (b.w // MAPSQUARE) - 1 do
    for mj = 0, (b.h // MAPSQUARE) - 1 do
      local first, uniform = nil, true
      for i = 0, perMS - 1 do
        for j = 0, perMS - 1 do
          local s = raw[mi * perMS + i][mj * perMS + j]
          if s == nil then
            uniform = false
          elseif first == nil then
            first = s
          elseif s.x ~= first.x or s.z ~= first.z or s.level ~= first.level then
            uniform = false
          end
        end
      end

      local msX, msZ = b.x + mi * MAPSQUARE, b.z + mj * MAPSQUARE
      if uniform and first ~= nil and first.x % MAPSQUARE == 0 and first.z % MAPSQUARE == 0 then
        addSource(c.srcMapSquares, pack(first.level, first.x, first.z), level, msX, msZ)
        for i = 0, perMS - 1 do
          for j = 0, perMS - 1 do
            c.byRegionZone[pack(level, msX + i * ZONE, msZ + j * ZONE)] =
              { srcLevel = first.level, srcX = first.x, srcZ = first.z, unitX = msX, unitZ = msZ }
          end
        end
      else
        for i = 0, perMS - 1 do
          for j = 0, perMS - 1 do
            local s = raw[mi * perMS + i][mj * perMS + j]
            if s ~= nil then
              local rzx, rzz = msX + i * ZONE, msZ + j * ZONE
              addSource(c.srcZones, pack(s.level, s.x, s.z), level, rzx, rzz)
              c.byRegionZone[pack(level, rzx, rzz)] = { srcLevel = s.level, srcX = s.x, srcZ = s.z, unitX = rzx, unitZ = rzz }
              zoneCopies[#zoneCopies + 1] = { rzx, rzz }
            end
          end
        end
      end
    end
  end

  inferRotations(level, zoneCopies)
end

---All region positions showing a source tile; identity outside a region.
---@param coord CoordGrid source-space coordinate
---@return CoordGrid[]
function RegionMap.resolveAll(coord)
  if coord == nil then return {} end
  if not RegionMap.isRegion() then return { coord } end
  for level = 0, LEVELS - 1 do
    buildLevel(level)
  end
  local c = ensureCache()

  local out = {}
  local zx, zz = coord.x - coord.x % ZONE, coord.z - coord.z % ZONE
  for _, base in ipairs(c.srcZones[pack(coord.level, zx, zz)] or {}) do
    local e = c.byRegionZone[pack(base.level, base.x, base.z)]
    local rx, rz = rotOffset(e and e.rot or 0, coord.x - zx, coord.z - zz)
    out[#out + 1] = coordOf(base.level, base.x + rx, base.z + rz)
  end
  local mx, mz = coord.x - coord.x % MAPSQUARE, coord.z - coord.z % MAPSQUARE
  for _, base in ipairs(c.srcMapSquares[pack(coord.level, mx, mz)] or {}) do
    out[#out + 1] = coordOf(base.level, base.x + (coord.x - mx), base.z + (coord.z - mz))
  end
  return out
end

---@param list CoordGrid[]
---@return CoordGrid?
function RegionMap.pickNearest(list)
  if #list <= 1 then return list[1] end
  local px, pz = 0, 0

  if not Player.IsAvailable() then return nil end
  local p = Player.GetEntity()
  if not p or not p.coordGrid then return nil end

  local pc = p.coordGrid
  px, pz = pc.x, pc.z
  local best, bestD
  for _, c in ipairs(list) do
    local d = math.max(math.abs(c.x - px), math.abs(c.z - pz))
    if bestD == nil or d < bestD then
      best, bestD = c, d
    end
  end
  return best
end

---Best single region position (nearest to the player when copied more than once).
---@param coord CoordGrid source-space coordinate
---@return CoordGrid?
function RegionMap.resolve(coord) return RegionMap.pickNearest(RegionMap.resolveAll(coord)) end

---Zone copy metadata: per-zone source bottom-left + inferred rotation; nil when unmapped.
---@param level integer
---@param zx integer region zone bottom-left X
---@param zz integer region zone bottom-left Z
---@return { srcLevel: integer, srcX: integer, srcZ: integer, rot: integer }?
function RegionMap.zoneInfo(level, zx, zz)
  if not RegionMap.isRegion() then return nil end
  buildLevel(level)
  local e = ensureCache().byRegionZone[pack(level, zx, zz)]
  if e == nil then return nil end
  local sx, sz = zoneSourceBase(e, zx, zz)
  -- floored: consumers build string table keys from these
  return { srcLevel = math.floor(e.srcLevel), srcX = math.floor(sx), srcZ = math.floor(sz), rot = e.rot or 0 }
end

---Region -> source, tile precise; identity outside a region, nil when unmapped.
---@param coord CoordGrid? region-space coordinate
---@return CoordGrid?
function RegionMap.toSource(coord)
  if coord == nil then return nil end
  if not RegionMap.isRegion() then return coord end
  buildLevel(coord.level)
  local key = pack(coord.level, coord.x - coord.x % ZONE, coord.z - coord.z % ZONE)
  local e = ensureCache().byRegionZone[key]
  if e == nil and not missed[key] then
    -- new map squares can stream in without the bounds signature moving; rescan once per zone
    missed[key] = true
    cache = nil
    RegionMap.epoch = RegionMap.epoch + 1
    buildLevel(coord.level)
    e = ensureCache().byRegionZone[key]
  end
  if e == nil then return nil end
  local rot = e.rot or 0
  if rot == 0 then return coordOf(e.srcLevel, e.srcX + (coord.x - e.unitX), e.srcZ + (coord.z - e.unitZ)) end
  local sx, sz = rotOffset(4 - rot, coord.x - e.unitX, coord.z - e.unitZ)
  return coordOf(e.srcLevel, e.srcX + sx, e.srcZ + sz)
end

return RegionMap
