local Coords = require("src/coords")
local Zone = Coords.Zone

local C = CoordGrid.new

return {
  level0 = Zone:new(C(0, 0, 0, 0, 0), C(0, 99, 199, 63, 63)), -- the entire non-instanced level 0, useful to check if we're in the overworld
  level1 = Zone:new(C(1, 0, 0, 0, 0), C(1, 99, 199, 63, 63)), -- the entire non-instanced level 1
  level2 = Zone:new(C(2, 0, 0, 0, 0), C(2, 99, 199, 63, 63)), -- the entire non-instanced level 2

  shantayPass = Zone:new(C(0, 51, 48, 49, 43), C(0, 51, 48, 33, 60)),
  dwarvenMine = Zone:new(C(0, 46, 153, 10, 60), C(0, 47, 152, 51, 4)),
}
