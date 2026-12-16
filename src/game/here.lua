-- The player's tile and name, read once a tick
local Requirement = require("src/requirements/requirement")

local Here = {}

local tick, tile, name ---@type integer?, CoordGrid?, string?

local function read()
  local now = Requirement.tick()
  if tick == now and tile then return end
  local player = Player.IsAvailable() and Player.GetEntity() or nil
  tick, tile, name = now, player and player.coordGrid or nil, player and player.displayName or nil
end

---@return CoordGrid?
function Here.tile()
  read()
  return tile
end

---@return string?
function Here.name()
  read()
  return name
end

return Here
