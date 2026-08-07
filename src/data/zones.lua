local Coords = require("src/coords")
local Zone = Coords.Zone

local C = CoordGrid.new

return {
  level0 = Zone:new(C(0, 0, 0, 0, 0), C(0, 99, 199, 63, 63)), -- the entire non-instanced level 0, useful to check if we're in the overworld
  shantayPass = Zone:new(C(0, 51, 48, 49, 43), C(0, 51, 48, 33, 60)),
}
