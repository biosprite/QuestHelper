-- Ground heights under tiles that stay put
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

local Ground = {}

-- frames a height is kept
local KEEP_FRAMES = 50

---@type table<integer, { height: number, at: integer }>, integer?
local kept, epoch = {}, nil

---@param level integer
---@param x integer fine units
---@param z integer
---@return number?
function Ground.height(level, x, z)
  if epoch ~= RegionMap.epoch then
    kept, epoch = {}, RegionMap.epoch
  end
  local key, now = level << 50 | x << 25 | z, Requirement.tick()
  local last = kept[key]
  if last and now - last.at < KEEP_FRAMES then return last.height end

  local height, available = World.GetGroundHeight(level, x, z, HeightOffsetType.GROUND_DECOR)
  if not height or available == false then return height end
  if last then
    last.height, last.at = height, now
  else
    -- spreads the tiles' next reads
    kept[key] = { height = height, at = now - (x + z) // 512 % (KEEP_FRAMES // 2) }
  end
  return height
end

return Ground
