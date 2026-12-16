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

---Searches again, keeping the list when nothing moved
---@param kind string
---@param key integer|string
---@param last Spot[]
---@return Spot[]
local function search(kind, key, last)
  local pile, npc = kind == "pile", kind:find("^npc") ~= nil
  local list = pile and ObjStackList or npc and NPCList or LocList
  local visibleOnly = kind == "loc" or kind == "locParent"

  local n = 0
  for _, e in ipairs(list[METHODS[kind]](key) or NONE) do
    if e.isValid ~= false and not (visibleOnly and e.isHidden) then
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

---Locs with these ids
---@param locIds integer|integer[]
---@param opts NearbyOptions?
---@return Spot[]
function Nearby.locs(locIds, opts)
  local kind = "loc" .. (opts and opts.hidden and "Hidden" or "") .. (opts and opts.parent and "Parent" or "")
  return within(spots(kind, locIds), opts)
end

---Npcs with these parent ids
---@param npcIds integer|integer[]
---@param opts NearbyOptions?
---@return Spot[]
function Nearby.npcs(npcIds, opts) return within(spots(opts and opts.exact and "npcExact" or "npc", npcIds), opts) end

---@param names string|string[]
---@param opts NearbyOptions?
---@return Spot[]
function Nearby.npcsNamed(names, opts) return within(spots("npcNamed", names), opts) end

---Items on the ground
---@param objIds integer|integer[]
---@param opts NearbyOptions?
---@return Spot[]
function Nearby.piles(objIds, opts) return within(spots("pile", objIds), opts) end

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
