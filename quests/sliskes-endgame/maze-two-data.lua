local MazeTwoData = {}
local C = CoordGrid.new

---Normalize either a single source or a list of sources with a shared level.
---@param template table?
---@return table[]
function MazeTwoData.templateSources(template)
  local source = template and template.source
  if not source then return {} end
  if source.x ~= nil then return { source } end

  local sources = {}
  for _, entry in ipairs(source) do
    sources[#sources + 1] = { x = entry.x, z = entry.z, level = entry.level or source.level }
  end
  return sources
end

MazeTwoData.templates = {
  T01 = {
    description = "Starting room",
    source = {
      x = 3936,
      z = 6688,
      level = 0,
    },
  },

  T02 = {
    description = "Winding two entrances, double E",
    source = {
      x = 3776,
      z = 6592,
      level = 0,
    },
  },

  T03 = {
    description = "Backwards C Staff",
    source = {
      x = 3808,
      z = 6624,
      level = 0,
    },
  },

  T04 = {
    description = "Stepping stones room",
    steppingStones = {
      N = { x = 8, z = 11, exitZ = 2, loc = id.Loc.QUEST_ENDGAME_STEPSTONE_NORTH },
      S = { x = 8, z = 3, exitZ = 12, loc = id.Loc.QUEST_ENDGAME_STEPSTONE_SOUTH },
    },
    source = {
      x = 3776,
      z = 6624,
      level = 0,
    },
  },

  T05 = {
    description = "Bridge room",
    source = {
      x = 3824,
      z = 6608,
      level = 0,
    },
  },

  T06 = {
    description = "First Interaction Room",
    source = {
      x = 3904,
      z = 6688,
      level = 0,
    },
  },

  T07 = {
    description = "Floating rock in center of room",
    source = {
      x = 3808,
      z = 6640,
      level = 0,
    },
  },

  T08 = {
    description = "G with loop on top",
    source = {
      x = 3792,
      z = 6608,
      level = 0,
    },
  },

  T09 = {
    description = "T U",
    source = {
      x = 3808,
      z = 6592,
      level = 0,
    },
  },

  T10 = {
    description = "Puzzle room geometry",
    source = {
      { x = 3920, z = 6704 },
      { x = 3904, z = 6688 },
      level = 0,
    },
  },

  T11 = {
    description = "Cavern with cage",
    source = {
      x = 3824,
      z = 6624,
      level = 0,
    },
  },

  T12 = {
    description = "Pool with dead end",
    source = {
      x = 3792,
      z = 6640,
      level = 0,
    },
  },

  T13 = {
    description = "Maze end portal room",
    source = {
      x = 3904,
      z = 6704,
      level = 0,
    },
  },

  T14 = {
    description = "Cages NW IN",
    source = {
      x = 3792,
      z = 6624,
      level = 0,
    },
  },

  T15 = {
    description = "Double L",
    source = {
      x = 3792,
      z = 6592,
      level = 0,
    },
  },

  T16 = {
    description = "Final maze room",
    source = {
      x = 3936,
      z = 6704,
      level = 0,
    },
  },
}

MazeTwoData.rooms = {
  A01 = {
    section = 0,
    template = "T01",
    orientation = 0,

    returnLanding = {
      minX = 16,
      maxX = 17,
      minZ = 6,
      maxZ = 10,
    },

    route = {
      C(0, 61, 104, 40, 35),
      C(0, 61, 104, 40, 40),
      C(0, 61, 104, 47, 40),
    },
  },

  B01 = {
    section = 0,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 17,
      maxX = 18,
      minZ = 7,
      maxZ = 9,
    },

    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 6,
      maxZ = 9,
    },

    route = {
      C(0, 59, 103, 7, 0),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  C01 = {
    section = 0,
    template = "T12",
    orientation = 3,

    entranceLanding = {
      minX = 33,
      maxX = 34,
      minZ = 6,
      maxZ = 9,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 13,
      maxZ = 14,
    },

    route = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  C02 = {
    section = 0,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 38,
      maxX = 40,
      minZ = 17,
      maxZ = 18,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 29,
      maxZ = 30,
    },

    route = {
      C(0, 59, 103, 7, 0),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  C03 = {
    section = 0,
    template = "T05",
    orientation = 0,

    entranceLanding = {
      minX = 39,
      maxX = 40,
      minZ = 33,
      maxZ = 34,
    },

    returnLanding = {
      minX = 39,
      maxX = 40,
      minZ = 45,
      maxZ = 46,
    },

    route = {
      C(0, 59, 103, 56, 16),
      C(0, 59, 103, 56, 31),
    },
  },

  C04 = {
    section = 0,
    template = "T12",
    orientation = 2,

    entranceLanding = {
      minX = 38,
      maxX = 41,
      minZ = 49,
      maxZ = 50,
    },

    returnLanding = {
      minX = 33,
      maxX = 34,
      minZ = 54,
      maxZ = 57,
    },

    route = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  B04 = {
    section = 0,
    template = "T08",
    orientation = 0,

    entranceLanding = {
      minX = 29,
      maxX = 30,
      minZ = 54,
      maxZ = 56,
    },

    returnLanding = {
      minX = 22,
      maxX = 25,
      minZ = 61,
      maxZ = 62,
    },

    route = {
      C(0, 59, 103, 31, 23),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 23, 31),
    },
  },

  B05 = {
    section = 0,
    template = "T10",
    orientation = 2,

    entranceLanding = {
      minX = 22,
      maxX = 25,
      minZ = 65,
      maxZ = 66,
    },

    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 70,
      maxZ = 73,
    },

    route = {
      C(0, 61, 104, 7, 47),
      C(0, 61, 104, 7, 40),
      C(0, 61, 104, 0, 40),
    },
  },

  C05 = {
    section = 0,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 33,
      maxX = 34,
      minZ = 70,
      maxZ = 73,
    },

    returnLanding = {
      minX = 39,
      maxX = 41,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 23, 31),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  C06 = {
    section = 0,
    template = "T14",
    orientation = 1,

    entranceLanding = {
      minX = 38,
      maxX = 41,
      minZ = 81,
      maxZ = 82,
    },

    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 31, 40),
      C(0, 59, 103, 29, 40),
      C(0, 59, 103, 29, 45),
      C(0, 59, 103, 24, 45),
      C(0, 59, 103, 24, 47),
    },
  },

  D06 = {
    section = 0,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 49,
      maxX = 50,
      minZ = 87,
      maxZ = 89,
    },

    returnLanding = {
      minX = 61,
      maxX = 62,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 8, 0),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  E06 = {
    section = 0,
    template = "T15",
    orientation = 3,

    entranceLanding = {
      minX = 65,
      maxX = 66,
      minZ = 87,
      maxZ = 89,
    },

    returnLanding = {
      minX = 77,
      maxX = 78,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 23, 15),
      C(0, 59, 103, 23, 13),
      C(0, 59, 103, 25, 13),
      C(0, 59, 103, 25, 6),
      C(0, 59, 103, 21, 6),
      C(0, 59, 103, 21, 7),
      C(0, 59, 103, 18, 7),
      C(0, 59, 103, 18, 2),
      C(0, 59, 103, 23, 2),
      C(0, 59, 103, 23, 0),
    },
  },

  F06 = {
    section = 0,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 81,
      maxX = 82,
      minZ = 86,
      maxZ = 89,
    },

    returnLanding = {
      minX = 87,
      maxX = 89,
      minZ = 93,
      maxZ = 94,
    },

    route = {
      C(0, 59, 103, 23, 31),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  F07 = {
    section = 0,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 86,
      maxX = 88,
      minZ = 97,
      maxZ = 98,
    },

    returnLanding = {
      minX = 86,
      maxX = 89,
      minZ = 109,
      maxZ = 110,
    },

    route = {
      C(0, 59, 103, 8, 0),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  F08 = {
    section = 0,
    template = "T05",
    orientation = 2,

    entranceLanding = {
      minX = 87,
      maxX = 88,
      minZ = 113,
      maxZ = 114,
    },

    returnLanding = {
      minX = 87,
      maxX = 88,
      minZ = 125,
      maxZ = 126,
    },

    route = {
      C(0, 59, 103, 55, 31),
      C(0, 59, 103, 55, 16),
    },
  },

  F09 = {
    section = 1,
    template = "T12",
    orientation = 2,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 0,
      maxZ = 2,
    },

    returnLanding = {
      minX = 81,
      maxX = 82,
      minZ = 6,
      maxZ = 9,
    },

    route = {
      C(0, 59, 103, 24, 63),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  E09 = {
    section = 1,
    template = "T09",
    orientation = 0,

    entranceLanding = {
      minX = 77,
      maxX = 78,
      minZ = 6,
      maxZ = 8,
    },

    returnLanding = {
      minX = 65,
      maxX = 66,
      minZ = 6,
      maxZ = 9,
    },

    returnLandingAfterPuzzle = {
      minX = 70,
      maxX = 73,
      minZ = 0,
      maxZ = 2,
    },

    route = {
      C(0, 59, 103, 47, 7),
      C(0, 59, 103, 45, 7),
      C(0, 59, 103, 45, 1),
      C(0, 59, 103, 39, 1),
      C(0, 59, 103, 39, 0),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 39, 0),
      C(0, 59, 103, 39, 2),
      C(0, 59, 103, 34, 2),
      C(0, 59, 103, 34, 7),
      C(0, 59, 103, 32, 7),
    },
  },

  E08 = {
    section = 0,
    template = "T07",
    orientation = 3,

    entranceLanding = {
      minX = 70,
      maxX = 73,
      minZ = 125,
      maxZ = 127,
    },

    returnLanding = {
      minX = 65,
      maxX = 66,
      minZ = 118,
      maxZ = 121,
    },

    returnLandingAfterPuzzle = {
      minX = 65,
      maxX = 66,
      minZ = 118,
      maxZ = 121,
    },

    route = {
      C(0, 59, 103, 47, 56),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 39, 63),
      C(0, 59, 103, 39, 61),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 47, 56),
    },
  },

  D08 = {
    section = 0,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 61,
      maxX = 62,
      minZ = 118,
      maxZ = 121,
    },

    returnLanding = {
      minX = 49,
      maxX = 50,
      minZ = 119,
      maxZ = 121,
    },

    returnLandingAfterPuzzle = {
      minX = 49,
      maxX = 50,
      minZ = 119,
      maxZ = 121,
    },

    route = {
      C(0, 59, 103, 7, 15),
      C(0, 59, 103, 7, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 7, 0),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  C08 = {
    section = 0,
    template = "T12",
    orientation = 0,

    entranceLanding = {
      minX = 45,
      maxX = 46,
      minZ = 118,
      maxZ = 121,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 125,
      maxZ = 126,
    },

    returnLandingAfterPuzzle = {
      minX = 38,
      maxX = 41,
      minZ = 125,
      maxZ = 127,
    },

    route = {
      C(0, 59, 103, 31, 56),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  C09 = {
    section = 1,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 38,
      maxX = 40,
      minZ = 0,
      maxZ = 2,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 13,
      maxZ = 14,
    },

    returnLandingAfterPuzzle = {
      minX = 38,
      maxX = 41,
      minZ = 13,
      maxZ = 14,
    },

    route = {
      C(0, 59, 103, 7, 0),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 7, 15),
      C(0, 59, 103, 7, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 1),
      C(0, 59, 103, 7, 1),
      C(0, 59, 103, 7, 0),
    },
  },

  C10 = {
    section = 1,
    positionOnly = true,
    template = "T10",
    orientation = 0,

    routeAfterPuzzle = {
      C(0, 61, 104, 23, 50),
      C(0, 61, 104, 23, 48),
    },
  },

  D09 = {
    section = 1,
    template = "T07",
    orientation = 0,

    entranceLanding = {
      minX = 61,
      maxX = 62,
      minZ = 6,
      maxZ = 9,
    },
    returnLanding = {
      minX = 54,
      maxX = 57,
      minZ = 13,
      maxZ = 14,
    },

    route = {
      C(0, 59, 103, 47, 55),
      C(0, 59, 103, 45, 55),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  D10 = {
    section = 1,
    template = "T11",
    orientation = 0,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 17,
      maxZ = 18,
    },
    returnLanding = {
      minX = 54,
      maxX = 57,
      minZ = 29,
      maxZ = 30,
    },

    route = {
      C(0, 59, 103, 56, 32),
      C(0, 59, 103, 56, 34),
      C(0, 59, 103, 61, 34),
      C(0, 59, 103, 61, 45),
      C(0, 59, 103, 56, 45),
      C(0, 59, 103, 56, 47),
    },
  },

  D11 = {
    section = 1,
    template = "T12",
    orientation = 2,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 33,
      maxZ = 34,
    },
    returnLanding = {
      minX = 49,
      maxX = 50,
      minZ = 38,
      maxZ = 41,
    },

    route = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  C11 = {
    section = 1,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 45,
      maxX = 46,
      minZ = 38,
      maxZ = 41,
    },
    returnLanding = {
      minX = 33,
      maxX = 34,
      minZ = 39,
      maxZ = 41,
    },

    route = {
      C(0, 59, 103, 8, 15),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 8, 0),
    },
  },

  B11 = {
    section = 1,
    template = "T12",
    orientation = 1,

    entranceLanding = {
      minX = 29,
      maxX = 30,
      minZ = 38,
      maxZ = 41,
    },
    returnLanding = {
      minX = 22,
      maxX = 25,
      minZ = 33,
      maxZ = 34,
    },

    route = {
      C(0, 59, 103, 24, 63),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 55),
      C(0, 59, 103, 31, 55),
    },
  },

  B10 = {
    section = 1,
    template = "T04",
    steppingStone = "S",
    orientation = 2,

    entranceLanding = {
      { minX = 23, maxX = 24, minZ = 29, maxZ = 30 },
      {
        minX = 23,
        maxX = 23,
        minZ = 18,
        maxZ = 18,
      },
    },
    returnLanding = {
      minX = 22,
      maxX = 25,
      minZ = 17,
      maxZ = 18,
    },

    route = {
      C(0, 59, 103, 8, 32),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 8, 47),
    },
  },

  B09 = {
    section = 1,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 23,
      maxX = 25,
      minZ = 13,
      maxZ = 14,
    },
    returnLanding = {
      minX = 17,
      maxX = 18,
      minZ = 6,
      maxZ = 9,
    },

    route = {
      C(0, 59, 103, 31, 24),
      C(0, 59, 103, 29, 24),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 23, 31),
    },
  },

  A09 = {
    section = 1,
    template = "T07",
    orientation = 0,

    entranceLanding = {
      minX = 13,
      maxX = 14,
      minZ = 6,
      maxZ = 9,
    },
    returnLanding = {
      minX = 6,
      maxX = 9,
      minZ = 13,
      maxZ = 14,
    },

    route = {
      C(0, 59, 103, 47, 55),
      C(0, 59, 103, 45, 55),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  A10 = {
    section = 1,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 6,
      maxX = 8,
      minZ = 17,
      maxZ = 18,
    },
    returnLanding = {
      minX = 6,
      maxX = 9,
      minZ = 29,
      maxZ = 30,
    },

    route = {
      C(0, 59, 103, 8, 0),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  A11 = {
    section = 1,
    template = "T11",
    orientation = 2,

    entranceLanding = {
      minX = 6,
      maxX = 9,
      minZ = 33,
      maxZ = 34,
    },
    returnLanding = {
      minX = 6,
      maxX = 9,
      minZ = 45,
      maxZ = 46,
    },

    route = {
      C(0, 59, 103, 55, 47),
      C(0, 59, 103, 55, 45),
      C(0, 59, 103, 50, 45),
      C(0, 59, 103, 50, 34),
      C(0, 59, 103, 55, 34),
      C(0, 59, 103, 55, 32),
    },
  },

  A12 = {
    section = 1,
    template = "T02",
    orientation = 2,

    entranceLanding = {
      minX = 6,
      maxX = 9,
      minZ = 49,
      maxZ = 50,
    },
    returnLanding = {
      minX = 7,
      maxX = 9,
      minZ = 61,
      maxZ = 62,
    },

    route = {
      C(0, 59, 103, 7, 15),
      C(0, 59, 103, 7, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 8, 0),
    },
  },

  A13 = {
    section = 1,
    template = "T02",
    orientation = 2,

    entranceLanding = {
      minX = 6,
      maxX = 9,
      minZ = 65,
      maxZ = 66,
    },
    returnLanding = {
      minX = 7,
      maxX = 9,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 8, 15),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 8, 0),
    },
  },

  A14 = {
    section = 1,
    template = "T05",
    orientation = 0,

    entranceLanding = {
      minX = 7,
      maxX = 8,
      minZ = 82,
      maxZ = 83,
    },
    returnLanding = {
      minX = 7,
      maxX = 8,
      minZ = 93,
      maxZ = 94,
    },

    route = {
      C(0, 59, 103, 55, 16),
      C(0, 59, 103, 55, 31),
    },
  },

  A15 = {
    section = 1,
    template = "T08",
    orientation = 1,

    entranceLanding = {
      minX = 6,
      maxX = 8,
      minZ = 97,
      maxZ = 98,
    },
    returnLanding = {
      minX = 13,
      maxX = 14,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 59, 103, 31, 23),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 23, 31),
    },
  },

  B15 = {
    section = 1,
    template = "T14",
    orientation = 1,

    entranceLanding = {
      minX = 17,
      maxX = 18,
      minZ = 102,
      maxZ = 105,
    },
    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 59, 103, 23, 32),
      C(0, 59, 103, 23, 34),
      C(0, 59, 103, 22, 34),
      C(0, 59, 103, 22, 42),
      C(0, 59, 103, 18, 42),
      C(0, 59, 103, 18, 45),
      C(0, 59, 103, 24, 45),
      C(0, 59, 103, 24, 47),
    },
  },

  C15 = {
    section = 1,
    template = "T04",
    steppingStone = "S",
    orientation = 1,

    entranceLanding = {
      {
        minX = 33,
        maxX = 34,
        minZ = 103,
        maxZ = 104,
      },
      {
        minX = 45,
        maxX = 45,
        minZ = 103,
        maxZ = 103,
      },
    },
    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 59, 103, 8, 32),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 8, 47),
    },
  },

  D15 = {
    section = 1,
    template = "T08",
    orientation = 2,

    entranceLanding = {
      minX = 49,
      maxX = 50,
      minZ = 103,
      maxZ = 105,
    },
    returnLanding = {
      minX = 54,
      maxX = 57,
      minZ = 97,
      maxZ = 98,
    },

    route = {
      C(0, 59, 103, 31, 24),
      C(0, 59, 103, 29, 24),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 23, 31),
    },
  },

  D14 = {
    section = 1,
    template = "T12",
    orientation = 0,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 93,
      maxZ = 94,
    },
    returnLanding = {
      minX = 61,
      maxX = 62,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 24, 63),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  E14 = {
    section = 1,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 65,
      maxX = 66,
      minZ = 86,
      maxZ = 89,
    },
    returnLanding = {
      minX = 71,
      maxX = 73,
      minZ = 93,
      maxZ = 94,
    },

    route = {
      C(0, 59, 103, 24, 31),
      C(0, 59, 103, 24, 29),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  E15 = {
    section = 1,
    template = "T07",
    orientation = 1,

    entranceLanding = {
      minX = 70,
      maxX = 73,
      minZ = 97,
      maxZ = 98,
    },
    returnLanding = {
      minX = 77,
      maxX = 78,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 59, 103, 47, 56),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  F15 = {
    section = 1,
    template = "T03",
    orientation = 1,

    entranceLanding = {
      minX = 81,
      maxX = 82,
      minZ = 103,
      maxZ = 104,
    },
    returnLanding = {
      minX = 86,
      maxX = 89,
      minZ = 97,
      maxZ = 98,
    },

    route = {
      C(0, 59, 103, 40, 32),
      C(0, 59, 103, 40, 37),
      C(0, 59, 103, 42, 37),
      C(0, 59, 103, 42, 41),
      C(0, 59, 103, 45, 41),
      C(0, 59, 103, 45, 39),
      C(0, 59, 103, 47, 39),
    },
  },

  F14 = {
    section = 1,
    template = "T11",
    orientation = 0,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 93,
      maxZ = 94,
    },
    returnLanding = {
      minX = 86,
      maxX = 89,
      minZ = 81,
      maxZ = 82,
    },

    route = {
      C(0, 59, 103, 55, 47),
      C(0, 59, 103, 55, 45),
      C(0, 59, 103, 50, 45),
      C(0, 59, 103, 50, 34),
      C(0, 59, 103, 55, 34),
      C(0, 59, 103, 55, 32),
    },
  },

  F13 = {
    section = 1,
    template = "T15",
    orientation = 0,

    entranceLanding = {
      minX = 87,
      maxX = 89,
      minZ = 77,
      maxZ = 78,
    },
    returnLanding = {
      minX = 93,
      maxX = 94,
      minZ = 70,
      maxZ = 73,
    },

    route = {
      C(0, 59, 103, 23, 15),
      C(0, 59, 103, 23, 13),
      C(0, 59, 103, 29, 13),
      C(0, 59, 103, 29, 8),
      C(0, 59, 103, 31, 8),
    },
  },

  G13 = {
    section = 1,
    template = "T12",
    orientation = 3,

    entranceLanding = {
      minX = 97,
      maxX = 98,
      minZ = 70,
      maxZ = 73,
    },
    returnLanding = {
      minX = 102,
      maxX = 105,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 24, 63),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  G14 = {
    section = 1,
    template = "T05",
    orientation = 0,

    entranceLanding = {
      minX = 103,
      maxX = 104,
      minZ = 82,
      maxZ = 83,
    },
    returnLanding = {
      minX = 103,
      maxX = 104,
      minZ = 93,
      maxZ = 94,
    },

    route = {
      C(0, 59, 103, 55, 16),
      C(0, 59, 103, 55, 31),
    },
  },

  G15 = {
    section = 1,
    template = "T07",
    orientation = 1,

    entranceLanding = {
      minX = 102,
      maxX = 105,
      minZ = 97,
      maxZ = 98,
    },
    returnLanding = {
      minX = 109,
      maxX = 110,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 59, 103, 47, 55),
      C(0, 59, 103, 45, 55),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  H15 = {
    section = 1,
    template = "T12",
    orientation = 2,

    entranceLanding = {
      minX = 113,
      maxX = 114,
      minZ = 102,
      maxZ = 105,
    },
    returnLanding = {
      minX = 118,
      maxX = 121,
      minZ = 97,
      maxZ = 98,
    },

    route = {
      C(0, 59, 103, 31, 56),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  H14 = {
    section = 1,
    template = "T02",
    orientation = 2,

    entranceLanding = {
      minX = 119,
      maxX = 121,
      minZ = 93,
      maxZ = 94,
    },
    returnLanding = {
      minX = 118,
      maxX = 121,
      minZ = 81,
      maxZ = 82,
    },

    route = {
      C(0, 59, 103, 8, 0),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  H13 = {
    section = 1,
    template = "T05",
    orientation = 0,

    entranceLanding = {
      minX = 119,
      maxX = 120,
      minZ = 77,
      maxZ = 78,
    },
    returnLanding = {
      minX = 119,
      maxX = 120,
      minZ = 66,
      maxZ = 67,
    },

    route = {
      C(0, 59, 103, 55, 31),
      C(0, 59, 103, 55, 16),
    },
  },

  H12 = {
    section = 1,
    template = "T03",
    orientation = 3,

    entranceLanding = {
      minX = 118,
      maxX = 121,
      minZ = 61,
      maxZ = 62,
    },
    returnLanding = {
      minX = 125,
      maxX = 127,
      minZ = 55,
      maxZ = 56,
    },

    route = {
      C(0, 59, 103, 47, 40),
      C(0, 59, 103, 45, 40),
      C(0, 59, 103, 45, 41),
      C(0, 59, 103, 42, 41),
      C(0, 59, 103, 42, 37),
      C(0, 59, 103, 40, 37),
      C(0, 59, 103, 40, 32),
    },
  },

  I12 = {
    section = 2,
    template = "T11",
    orientation = 1,

    entranceLanding = {
      minX = 0,
      maxX = 2,
      minZ = 54,
      maxZ = 57,
    },
    returnLanding = {
      minX = 13,
      maxX = 14,
      minZ = 54,
      maxZ = 57,
    },

    route = {
      C(0, 59, 103, 56, 32),
      C(0, 59, 103, 56, 34),
      C(0, 59, 103, 61, 34),
      C(0, 59, 103, 61, 45),
      C(0, 59, 103, 56, 45),
      C(0, 59, 103, 56, 47),
    },
  },

  J12 = {
    section = 2,
    template = "T06",
    orientation = 2,

    entranceLanding = {
      minX = 17,
      maxX = 18,
      minZ = 54,
      maxZ = 57,
    },
    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 54,
      maxZ = 57,
    },

    route = {
      C(0, 61, 104, 15, 40),
      C(0, 61, 104, 8, 40),
      C(0, 61, 104, 8, 47),
    },
  },

  J11 = {
    section = 2,
    template = "T05",
    orientation = 0,

    entranceLanding = {
      minX = 23,
      maxX = 24,
      minZ = 45,
      maxZ = 46,
    },
    returnLanding = {
      minX = 23,
      maxX = 24,
      minZ = 34,
      maxZ = 35,
    },

    route = {
      C(0, 59, 103, 55, 31),
      C(0, 59, 103, 55, 16),
    },
  },

  J10 = {
    section = 2,
    template = "T14",
    orientation = 0,

    entranceLanding = {
      minX = 22,
      maxX = 25,
      minZ = 29,
      maxZ = 30,
    },
    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 22,
      maxZ = 25,
    },

    returnLandingAfterPuzzle = {
      minX = 29,
      maxX = 30,
      minZ = 22,
      maxZ = 25,
    },

    route = {
      C(0, 59, 103, 23, 47),
      C(0, 59, 103, 23, 45),
      C(0, 59, 103, 29, 45),
      C(0, 59, 103, 29, 40),
      C(0, 59, 103, 31, 40),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 31, 40),
      C(0, 59, 103, 29, 40),
      C(0, 59, 103, 29, 34),
      C(0, 59, 103, 24, 34),
      C(0, 59, 103, 24, 32),
    },
  },

  K10 = {
    section = 2,
    template = "T07",
    orientation = 3,

    entranceLanding = {
      minX = 33,
      maxX = 34,
      minZ = 22,
      maxZ = 25,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 29,
      maxZ = 30,
    },

    returnLandingAfterPuzzle = {
      minX = 38,
      maxX = 41,
      minZ = 29,
      maxZ = 30,
    },

    route = {
      C(0, 59, 103, 40, 63),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 47, 56),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 47, 56),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  K11 = {
    section = 2,
    template = "T02",
    orientation = 2,

    entranceLanding = {
      minX = 38,
      maxX = 41,
      minZ = 33,
      maxZ = 34,
    },

    returnLanding = {
      minX = 39,
      maxX = 42,
      minZ = 45,
      maxZ = 46,
    },

    returnLandingAfterPuzzle = {
      minX = 39,
      maxX = 41,
      minZ = 45,
      maxZ = 46,
    },

    route = {
      C(0, 59, 103, 8, 15),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 8, 0),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  K12 = {
    section = 2,
    positionOnly = true,
    template = "T10",
    orientation = 0,

    entranceLanding = {
      minX = 38,
      maxX = 41,
      minZ = 49,
      maxZ = 50,
    },

    routeAfterPuzzle = {
      C(0, 61, 104, 23, 50),
      C(0, 61, 104, 23, 48),
    },
  },

  J09 = {
    section = 2,
    template = "T04",
    steppingStone = "N",
    orientation = 0,

    entranceLanding = {
      minX = 22,
      maxX = 25,
      minZ = 13,
      maxZ = 14,
    },
    returnLanding = {
      {
        minX = 23,
        maxX = 24,
        minZ = 1,
        maxZ = 1,
      },
      {
        minX = 24,
        maxX = 24,
        minZ = 13,
        maxZ = 13,
      },
    },

    route = {
      C(0, 59, 103, 8, 47),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 8, 32),
    },
  },

  J08 = {
    section = 3,
    template = "T07",
    orientation = 0,

    entranceLanding = {
      minX = 22,
      maxX = 25,
      minZ = 125,
      maxZ = 127,
    },
    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 118,
      maxZ = 121,
    },

    route = {
      C(0, 59, 103, 39, 63),
      C(0, 59, 103, 39, 61),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 47, 56),
    },
  },

  K08 = {
    section = 3,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 33,
      maxX = 34,
      minZ = 119,
      maxZ = 121,
    },
    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 118,
      maxZ = 121,
    },

    route = {
      C(0, 59, 103, 7, 0),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  L08 = {
    section = 3,
    template = "T12",
    orientation = 3,

    entranceLanding = {
      minX = 49,
      maxX = 50,
      minZ = 118,
      maxZ = 121,
    },
    returnLanding = {
      minX = 54,
      maxX = 57,
      minZ = 125,
      maxZ = 127,
    },

    route = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  L09 = {
    section = 2,
    template = "T05",
    orientation = 2,

    entranceLanding = {
      minX = 55,
      maxX = 56,
      minZ = 0,
      maxZ = 3,
    },
    returnLanding = {
      minX = 55,
      maxX = 56,
      minZ = 13,
      maxZ = 14,
    },

    route = {
      C(0, 59, 103, 56, 31),
      C(0, 59, 103, 56, 16),
    },
  },

  L10 = {
    section = 2,
    template = "T02",
    orientation = 2,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 17,
      maxZ = 18,
    },
    returnLanding = {
      minX = 55,
      maxX = 57,
      minZ = 29,
      maxZ = 30,
    },

    route = {
      C(0, 59, 103, 8, 15),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },
  },

  L11 = {
    section = 2,
    template = "T11",
    orientation = 2,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 33,
      maxZ = 34,
    },
    returnLanding = {
      minX = 54,
      maxX = 57,
      minZ = 45,
      maxZ = 46,
    },

    route = {
      C(0, 59, 103, 55, 47),
      C(0, 59, 103, 55, 45),
      C(0, 59, 103, 50, 45),
      C(0, 59, 103, 50, 34),
      C(0, 59, 103, 55, 34),
      C(0, 59, 103, 55, 32),
    },
  },

  L12 = {
    section = 2,
    template = "T11",
    orientation = 0,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 49,
      maxZ = 50,
    },
    returnLanding = {
      minX = 54,
      maxX = 57,
      minZ = 61,
      maxZ = 62,
    },

    route = {
      C(0, 59, 103, 56, 32),
      C(0, 59, 103, 56, 34),
      C(0, 59, 103, 61, 34),
      C(0, 59, 103, 61, 45),
      C(0, 59, 103, 56, 45),
      C(0, 59, 103, 56, 47),
    },
  },

  L13 = {
    section = 2,
    template = "T08",
    orientation = 2,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 65,
      maxZ = 66,
    },
    returnLanding = {
      minX = 49,
      maxX = 50,
      minZ = 71,
      maxZ = 73,
    },

    route = {
      C(0, 59, 103, 23, 31),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  K13 = {
    section = 2,
    template = "T07",
    orientation = 0,

    entranceLanding = {
      minX = 45,
      maxX = 46,
      minZ = 70,
      maxZ = 73,
    },
    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 47, 56),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  K14 = {
    section = 2,
    template = "T08",
    orientation = 1,

    entranceLanding = {
      minX = 38,
      maxX = 40,
      minZ = 81,
      maxZ = 82,
    },
    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 31, 24),
      C(0, 59, 103, 29, 24),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 24, 29),
      C(0, 59, 103, 24, 31),
    },
  },

  L14 = {
    section = 2,
    template = "T04",
    steppingStone = "S",
    orientation = 1,

    entranceLanding = {
      {
        minX = 48,
        maxX = 49,
        minZ = 87,
        maxZ = 88,
      },
      {
        minX = 61,
        maxX = 61,
        minZ = 87,
        maxZ = 87,
      },
    },
    returnLanding = {
      minX = 61,
      maxX = 62,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 8, 32),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 8, 47),
    },
  },

  M14 = {
    section = 2,
    template = "T12",
    orientation = 2,

    entranceLanding = {
      minX = 65,
      maxX = 66,
      minZ = 86,
      maxZ = 89,
    },
    returnLanding = {
      minX = 70,
      maxX = 73,
      minZ = 81,
      maxZ = 82,
    },

    route = {
      C(0, 59, 103, 31, 56),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  M13 = {
    section = 2,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 70,
      maxX = 73,
      minZ = 77,
      maxZ = 78,
    },
    returnLanding = {
      minX = 70,
      maxX = 72,
      minZ = 65,
      maxZ = 66,
    },

    route = {
      C(0, 59, 103, 7, 15),
      C(0, 59, 103, 7, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 8, 0),
    },
  },

  M12 = {
    section = 2,
    template = "T04",
    steppingStone = "N",
    orientation = 0,

    entranceLanding = {
      minX = 70,
      maxX = 73,
      minZ = 61,
      maxZ = 62,
    },
    returnLanding = {
      {
        minX = 72,
        maxX = 72,
        minZ = 61,
        maxZ = 61,
      },
      {
        minX = 71,
        maxX = 72,
        minZ = 48,
        maxZ = 49,
      },
    },

    route = {
      C(0, 59, 103, 8, 47),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 8, 32),
    },
  },

  M11 = {
    section = 2,
    template = "T08",
    orientation = 0,

    entranceLanding = {
      minX = 70,
      maxX = 73,
      minZ = 45,
      maxZ = 46,
    },
    returnLanding = {
      minX = 77,
      maxX = 78,
      minZ = 38,
      maxZ = 40,
    },

    route = {
      C(0, 59, 103, 24, 31),
      C(0, 59, 103, 24, 29),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  N11 = {
    section = 2,
    template = "T12",
    orientation = 3,

    entranceLanding = {
      minX = 81,
      maxX = 82,
      minZ = 38,
      maxZ = 41,
    },
    returnLanding = {
      minX = 86,
      maxX = 89,
      minZ = 45,
      maxZ = 46,
    },

    route = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  N12 = {
    section = 2,
    template = "T02",
    orientation = 2,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 49,
      maxZ = 50,
    },
    returnLanding = {
      minX = 87,
      maxX = 89,
      minZ = 61,
      maxZ = 62,
    },

    route = {
      C(0, 59, 103, 8, 15),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },
  },

  N13 = {
    section = 2,
    template = "T12",
    orientation = 1,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 65,
      maxZ = 66,
    },
    returnLanding = {
      minX = 93,
      maxX = 94,
      minZ = 70,
      maxZ = 73,
    },

    route = {
      C(0, 59, 103, 31, 56),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  O13 = {
    section = 2,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 97,
      maxX = 98,
      minZ = 70,
      maxZ = 73,
    },
    returnLanding = {
      minX = 103,
      maxX = 105,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 23, 31),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  O14 = {
    section = 2,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 102,
      maxX = 104,
      minZ = 81,
      maxZ = 82,
    },
    returnLanding = {
      minX = 102,
      maxX = 105,
      minZ = 93,
      maxZ = 94,
    },

    route = {
      C(0, 59, 103, 8, 0),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  O15 = {
    section = 2,
    template = "T07",
    orientation = 2,

    entranceLanding = {
      minX = 102,
      maxX = 105,
      minZ = 97,
      maxZ = 98,
    },
    returnLanding = {
      minX = 97,
      maxX = 98,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 59, 103, 39, 63),
      C(0, 59, 103, 39, 61),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 47, 56),
    },
  },

  N15 = {
    section = 2,
    template = "T12",
    orientation = 0,

    entranceLanding = {
      minX = 93,
      maxX = 94,
      minZ = 102,
      maxZ = 105,
    },
    returnLanding = {
      minX = 86,
      maxX = 89,
      minZ = 109,
      maxZ = 110,
    },

    route = {
      C(0, 59, 103, 31, 55),
      C(0, 59, 103, 29, 55),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  N16 = {
    section = 2,
    template = "T12",
    orientation = 1,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 113,
      maxZ = 114,
    },
    returnLanding = {
      minX = 93,
      maxX = 94,
      minZ = 118,
      maxZ = 121,
    },

    route = {
      C(0, 59, 103, 31, 56),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  O16 = {
    section = 2,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 97,
      maxX = 98,
      minZ = 119,
      maxZ = 121,
    },
    returnLanding = {
      minX = 109,
      maxX = 110,
      minZ = 118,
      maxZ = 121,
    },

    route = {
      C(0, 59, 103, 8, 0),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 8, 13),
      C(0, 59, 103, 8, 15),
    },
  },

  P16 = {
    section = 2,
    template = "T16",
    orientation = 0,

    entranceLanding = {
      minX = 112,
      maxX = 114,
      minZ = 118,
      maxZ = 122,
    },

    route = {
      C(0, 61, 104, 32, 55),
      C(0, 61, 104, 35, 55),
      C(0, 61, 104, 35, 52),
      C(0, 61, 104, 38, 52),
    },
  },
}

return MazeTwoData
