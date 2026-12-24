local Coords = require("src/coords")

local wp = Coords.worldPoint

return {
  RockyLedge = {
    LocId = id.Loc.ROCKY_LEDGE,
    At = wp(2377, 4717, 0),
  },
  RockyLedge1 = {
    LocId = id.Loc.ROCKY_LEDGE1,
    At = wp(2377, 4728, 0),
  },
  RockyLedge2 = {
    LocId = id.Loc.ROCKY_LEDGE2,
    At = wp(2382, 4729, 0),
  },
  ClimbRock1 = {
    LocId = id.Loc.VIYCAVES_CLIMBROCK1,
    At = wp(2387, 4728, 0),
  },
  ClimbRock2 = {
    LocId = id.Loc.VIYCAVES_CLIMBROCK2,
    At = wp(2390, 4724, 0),
  },
  ClimbRock3 = {
    LocId = id.Loc.VIYCAVES_CLIMBROCK3,
    At = wp(2390, 4718, 0),
  },
}
