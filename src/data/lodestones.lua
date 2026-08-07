---@class Lodestone
---@field name string
---@field x integer
---@field z integer

---@class Lodestones
---@field list Lodestone[]
local Lodestones = {}


-- stylua: ignore
Lodestones.list = {
    { name = "Burthorpe",       x = 2899, z = 3545 },
    { name = "Lumbridge",       x = 3233, z = 3221 },
    { name = "Varrock",         x = 3214, z = 3376 },
    { name = "Falador",         x = 2967, z = 3403 },
    { name = "Draynor Village", x = 3105, z = 3298 },
    { name = "Port Sarim",      x = 3011, z = 3214 },
    { name = "Al Kharid",       x = 3297, z = 3184 },
    { name = "Edgeville",       x = 3067, z = 3506 },
    { name = "Catherby",        x = 2831, z = 3450 },
    { name = "Seers' Village",  x = 2689, z = 3482 },
    { name = "Ardougne",        x = 2634, z = 3349 },
    { name = "Yanille",         x = 2529, z = 3095 },
    { name = "Taverley",        x = 2878, z = 3443 },
    { name = "Wilderness",      x = 3143, z = 3635 },
    { name = "Bandit Camp",     x = 3214, z = 3054 },
    { name = "Canifis",         x = 3517, z = 3521 },
    { name = "Fremennik",       x = 2712, z = 3676 },
    { name = "Lunar Isle",      x = 2085, z = 3914 },
    { name = "Eagles' Peak",    x = 2366, z = 3480 },
    { name = "Oo'glog",         x = 2532, z = 2860 },
    { name = "Tirannwn",        x = 2254, z = 3149 },
    { name = "Prifddinas",      x = 2208, z = 3360 },
}

---@param coord CoordGrid
---@return Lodestone?
---@return number?
function Lodestones.nearestTo(coord)
  if type(coord) ~= "table" then return nil end
  local x, z = coord.x, coord.z or coord.level
  if type(x) ~= "number" or type(z) ~= "number" then return nil end
  if z >= 6400 then return nil end
  local best, bestD
  for _, l in ipairs(Lodestones.list) do
    local d = math.max(math.abs(x - l.x), math.abs(z - l.z))
    if bestD == nil or d < bestD then
      best, bestD = l, d
    end
  end
  return best, bestD
end

return Lodestones
