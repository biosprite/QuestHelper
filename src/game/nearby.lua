-- What is around the player, one search shared by everyone who asks
--   for _, spot in ipairs(Nearby.locs(id.Loc.DOOR)) do ... spot.x, spot.z ... end
local Coords = require("src/coords")
local Here = require("src/game/here")
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")
local Util = require("src/util")

---Something as last seen, safe to keep, read only
---@class Spot
---@field id integer
---@field uid integer? npcs only
---@field x integer
---@field z integer
---@field level integer
---@field tile CoordGrid

---@class NearbyOptions
---@field range integer? square range in tiles
---@field from CoordGrid? where the range is measured from, the player by default
---@field parent boolean? locs by their parent id
---@field hidden boolean? hidden locs too
---@field exact boolean? npcs by their own id, not their parent's

local Nearby = {}

-- frames between searches, up to twice that when busy
local LOOK_FRAMES = 5
local SEARCHES_PER_FRAME = 4
-- ids searched in the same frame, longer lists take turns
local IDS_TOGETHER = 8
local NONE = {}

-- the list's method for each kind
local METHODS = {
  loc = "ByConfigID",
  locParent = "ByParentConfigID",
  locHidden = "ByConfigID",
  locHiddenParent = "ByParentConfigID",
  npc = "ByParentConfigID",
  npcExact = "ByConfigID",
  npcNamed = "ByName",
  pile = "ByConfigID",
}

-- answers per id, and per list of ids
local kept, joined = {}, {}
for kind in pairs(METHODS) do
  kept[kind], joined[kind] = {}, setmetatable({}, { __mode = "k" })
end

-- frame each live id was last missing
local missing, missingEpoch = {}, nil
for kind in pairs(METHODS) do
  missing[kind] = {}
end

local frame, searches = nil, 0

-- what the last search read
local ids, uids, xs, zs, levels = {}, {}, {}, {}, {}

---@param spots Spot[]
---@param n integer
---@return boolean
local function same(spots, n)
  if #spots ~= n then return false end
  for i, s in ipairs(spots) do
    if s.x ~= xs[i] or s.z ~= zs[i] or s.level ~= levels[i] or s.id ~= ids[i] or s.uid ~= uids[i] then return false end
  end
  return true
end

---@param kind string
---@return table
local function listOf(kind)
  if kind == "pile" then return ObjStackList end
  return kind:find("^npc") and NPCList or LocList
end

---Valid, and visible for plain locs
---@param kind string
---@param e table
---@return boolean
local function counts(kind, e) return e.isValid ~= false and not ((kind == "loc" or kind == "locParent") and e.isHidden) end

---Searches again, keeping the list when nothing moved
---@param kind string
---@param key integer|string
---@param last Spot[]
---@return Spot[]
local function search(kind, key, last)
  local pile, npc = kind == "pile", kind:find("^npc") ~= nil

  local n = 0
  for _, e in ipairs(listOf(kind)[METHODS[kind]](key) or NONE) do
    if counts(kind, e) then
      n = n + 1
      local c = e.coordGrid
      xs[n], zs[n], levels[n] = c.x, c.z, c.level
      ids[n], uids[n] = not pile and e.configID or key, npc and e.uid or nil
    end
  end
  if same(last, n) then return last end

  local spots = {}
  for i = 1, n do
    local x, z, level = xs[i], zs[i], levels[i]
    spots[i] = { id = ids[i], uid = uids[i], x = x, z = z, level = level, tile = Coords.worldPoint(x, z, level) }
  end
  return spots
end

---@return integer
local function thisFrame()
  local now = Requirement.tick()
  if frame ~= now then
    frame, searches = now, 0
  end
  return now
end

---@param kind string
---@param key integer|string
---@return boolean
local function ranOut(kind, key)
  local entry, now = kept[kind][key], thisFrame()
  if not entry or entry.epoch ~= RegionMap.epoch then return true end
  return now - entry.at >= (searches < SEARCHES_PER_FRAME and LOOK_FRAMES or LOOK_FRAMES * 2)
end

---@param kind string
---@param key integer|string
---@param again boolean
---@return Spot[]
local function spotsOf(kind, key, again)
  local entry, now = kept[kind][key], thisFrame()
  local fresh = entry and entry.at == now and entry.epoch == RegionMap.epoch
  if entry and (fresh or not again) then return entry.spots end

  entry = entry or { spots = NONE }
  searches = searches + 1
  entry.spots, entry.at, entry.epoch = search(kind, key, entry.spots), now, RegionMap.epoch
  kept[kind][key] = entry
  return entry.spots
end

---The spots of one id, or of several as one list
---@param kind string
---@param keys integer|string|(integer|string)[]
---@return Spot[]
local function spots(kind, keys)
  if type(keys) ~= "table" then return spotsOf(kind, keys, ranOut(kind, keys)) end

  local together = false
  if #keys <= IDS_TOGETHER then
    for _, key in ipairs(keys) do
      together = together or ranOut(kind, key)
    end
  end
  local whole = joined[kind][keys] or { parts = {} }
  joined[kind][keys] = whole
  local changed = whole.list == nil or #whole.parts ~= #keys
  for i, key in ipairs(keys) do
    local part = spotsOf(kind, key, together or ranOut(kind, key))
    if whole.parts[i] ~= part then
      whole.parts[i], changed = part, true
    end
  end
  if not changed then return whole.list end

  Util.trim(whole.parts, #keys)
  whole.list = {}
  for _, part in ipairs(whole.parts) do
    table.move(part, 1, #part, #whole.list + 1, whole.list)
  end
  return whole.list
end

---@param list Spot[]
---@param opts NearbyOptions?
---@return Spot[]
local function within(list, opts)
  if not (opts and opts.range) then return list end
  local from, out = opts.from or Here.tile(), {}
  for _, s in ipairs(list) do
    if from and math.abs(s.x - from.x) <= opts.range and math.abs(s.z - from.z) <= opts.range then out[#out + 1] = s end
  end
  return out
end

---Nobody with the id was there lately
---@param kind string
---@param key integer
---@return boolean
local function stillMissing(kind, key)
  local now = thisFrame()
  if missingEpoch ~= RegionMap.epoch then
    for k in pairs(METHODS) do
      Util.clear(missing[k])
    end
    missingEpoch = RegionMap.epoch
  end
  local at = missing[kind][key]
  if at and now - at < LOOK_FRAMES then return true end
  local entry = kept[kind][key]
  return entry ~= nil and #entry.spots == 0 and not ranOut(kind, key)
end

---Searches one id now, unless nobody was there
---@param kind string
---@param key integer
---@param into table
local function liveOf(kind, key, into)
  if stillMissing(kind, key) then return end

  local n = #into
  local found = n
  for _, e in ipairs(listOf(kind)[METHODS[kind]](key) or NONE) do
    if counts(kind, e) then
      found = found + 1
      into[found] = e
    end
  end
  if found > n then
    missing[kind][key] = nil
    return
  end
  -- first misses spread over frames
  local now = thisFrame()
  missing[kind][key] = missing[kind][key] and now or now - key % LOOK_FRAMES
end

---@param kind string
---@param keys integer|integer[]
---@param into table
---@return table
local function live(kind, keys, into)
  Util.trim(into, 0)
  if type(keys) ~= "table" then
    liveOf(kind, keys, into)
    return into
  end
  for _, key in ipairs(keys) do
    liveOf(kind, key, into)
  end
  return into
end

---@param opts NearbyOptions?
---@return string
local function locKind(opts) return "loc" .. (opts and opts.hidden and "Hidden" or "") .. (opts and opts.parent and "Parent" or "") end

---@param opts NearbyOptions?
---@return string
local function npcKind(opts) return opts and opts.exact and "npcExact" or "npc" end

---Locs with these ids
---@param locIds integer|integer[]
---@param opts NearbyOptions?
---@return Spot[]
function Nearby.locs(locIds, opts) return within(spots(locKind(opts), locIds), opts) end

---Npcs with these parent ids
---@param npcIds integer|integer[]
---@param opts NearbyOptions?
---@return Spot[]
function Nearby.npcs(npcIds, opts) return within(spots(npcKind(opts), npcIds), opts) end

---@param names string|string[]
---@param opts NearbyOptions?
---@return Spot[]
function Nearby.npcsNamed(names, opts) return within(spots("npcNamed", names), opts) end

---Items on the ground
---@param objIds integer|integer[]
---@param opts NearbyOptions?
---@return Spot[]
function Nearby.piles(objIds, opts) return within(spots("pile", objIds), opts) end

---Live locs to draw this frame
---@param locIds integer|integer[]
---@param opts NearbyOptions? parent and hidden, never range
---@param into LocEntity[] emptied and filled
---@return LocEntity[]
function Nearby.liveLocs(locIds, opts, into) return live(locKind(opts), locIds, into) end

---Live npcs to draw this frame
---@param npcIds integer|integer[]
---@param opts NearbyOptions? exact, never range
---@param into NPCEntity[] emptied and filled
---@return NPCEntity[]
function Nearby.liveNpcs(npcIds, opts, into) return live(npcKind(opts), npcIds, into) end

---Live piles to draw this frame
---@param objIds integer|integer[]
---@param into ObjStackEntity[] emptied and filled
---@return ObjStackEntity[]
function Nearby.livePiles(objIds, into) return live("pile", objIds, into) end

---Whether it stands on a tile, as a quest writes it
---@param spot Spot
---@param tile CoordGrid
---@return boolean
function Nearby.isAt(spot, tile)
  local at = Coords.resolve(tile) or tile
  return at.x == spot.x and at.z == spot.z and at.level == spot.level
end

---Its tile as a quest writes it, nil while loading
---@param spot Spot
---@return CoordGrid?
function Nearby.written(spot) return RegionMap.toSource(spot.tile) end

return Nearby
