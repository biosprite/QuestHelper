local MazeOneData = {}
local C = CoordGrid.new

---Normalize either a single source or a list of sources with a shared level.
---@param template table?
---@return table[]
function MazeOneData.templateSources(template)
  local source = template and template.source
  if not source then return {} end
  if source.x ~= nil then return { source } end

  local sources = {}
  for _, entry in ipairs(source) do
    sources[#sources + 1] = { x = entry.x, z = entry.z, level = entry.level or source.level }
  end
  return sources
end

MazeOneData.templates = {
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
}

MazeOneData.rooms = {
  A01 = {
    section = 0,
    template = "T01",
    orientation = 0,

    returnLanding = {
      minX = 7,
      maxX = 8,
      minZ = 14,
      maxZ = 15,
    },

    route = {
      C(0, 61, 104, 40, 41),
      C(0, 61, 104, 40, 47),
    },
  },

  A02 = {
    section = 0,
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

  A03 = {
    section = 0,
    template = "T03",
    orientation = 3,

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
      C(0, 59, 103, 32, 39),
      C(0, 59, 103, 34, 39),
      C(0, 59, 103, 34, 45),
      C(0, 59, 103, 45, 45),
      C(0, 59, 103, 45, 40),
      C(0, 59, 103, 47, 40),
    },
  },

  A04 = {
    section = 0,
    template = "T04",
    steppingStone = "N",
    orientation = 2,

    entranceLanding = {
      { minX = 6, maxX = 9, minZ = 49, maxZ = 50 },
    },

    returnLanding = {
      { minX = 7, maxX = 8, minZ = 62, maxZ = 62 },
      { minX = 7, maxX = 7, minZ = 50, maxZ = 50 },
    },

    route = {
      C(0, 59, 103, 8, 46),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 8, 35),
      C(0, 59, 103, 8, 33),
      C(0, 59, 103, 8, 32),
    },
  },

  A05 = {
    section = 0,
    template = "T05",
    orientation = 0,

    entranceLanding = {
      minX = 7,
      maxX = 8,
      minZ = 65,
      maxZ = 66,
    },

    returnLanding = {
      minX = 7,
      maxX = 8,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 55, 16),
      C(0, 59, 103, 55, 31),
    },
  },

  A06 = {
    section = 0,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 6,
      maxX = 8,
      minZ = 81,
      maxZ = 82,
    },

    returnLanding = {
      minX = 6,
      maxX = 9,
      minZ = 93,
      maxZ = 94,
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

  A07 = {
    section = 0,
    template = "T06",
    orientation = 1,

    entranceLanding = {
      minX = 6,
      maxX = 9,
      minZ = 96,
      maxZ = 97,
    },

    returnLanding = {
      minX = 14,
      maxX = 15,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 61, 104, 15, 40),
      C(0, 61, 104, 8, 40),
      C(0, 61, 104, 8, 47),
    },
  },

  B07 = {
    section = 0,
    template = "T04",
    steppingStone = "S",
    orientation = 1,

    entranceLanding = {
      { minX = 17, maxX = 17, minZ = 103, maxZ = 104 },
      { minX = 29, maxX = 29, minZ = 103, maxZ = 103 },
    },

    returnLanding = {
      minX = 29,
      maxX = 30,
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

  C07 = {
    section = 0,
    template = "T03",
    orientation = 1,

    entranceLanding = {
      minX = 33,
      maxX = 34,
      minZ = 103,
      maxZ = 104,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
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

  C06 = {
    section = 0,
    template = "T07",
    orientation = 3,

    entranceLanding = {
      minX = 38,
      maxX = 41,
      minZ = 93,
      maxZ = 94,
    },

    returnLanding = {
      minX = 33,
      maxX = 34,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 47, 56),
      C(0, 59, 103, 46, 56),
      C(0, 59, 103, 46, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  B06 = {
    section = 0,
    template = "T08",
    orientation = 1,

    entranceLanding = {
      minX = 29,
      maxX = 30,
      minZ = 86,
      maxZ = 89,
    },

    returnLanding = {
      minX = 22,
      maxX = 24,
      minZ = 81,
      maxZ = 82,
    },

    route = {
      C(0, 59, 103, 23, 30),
      C(0, 59, 103, 17, 30),
      C(0, 59, 103, 17, 17),
      C(0, 59, 103, 30, 17),
      C(0, 59, 103, 30, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  B05 = {
    section = 0,
    template = "T09",
    orientation = 3,

    entranceLanding = {
      minX = 23,
      maxX = 25,
      minZ = 77,
      maxZ = 78,
    },

    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 71,
      maxZ = 72,
    },

    returnLandingAfterPuzzle = {
      minX = 22,
      maxX = 25,
      minZ = 65,
      maxZ = 66,
    },

    route = {
      C(0, 59, 103, 47, 8),
      C(0, 59, 103, 45, 8),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 40, 2),
      C(0, 59, 103, 40, 0),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 40, 0),
      C(0, 59, 103, 40, 2),
      C(0, 59, 103, 34, 2),
      C(0, 59, 103, 34, 7),
      C(0, 59, 103, 32, 7),
    },
  },

  C05 = {
    section = 0,
    positionOnly = true,
    template = "T10",
    orientation = 1,

    entranceLanding = {
      minX = 32,
      maxX = 34,
      minZ = 70,
      maxZ = 74,
    },

    routeAfterPuzzle = {
      C(0, 61, 104, 23, 51),
      C(0, 61, 104, 23, 48),
    },
  },

  B04 = {
    section = 0,
    template = "T08",
    orientation = 0,

    entranceLanding = {
      minX = 22,
      maxX = 25,
      minZ = 61,
      maxZ = 62,
    },

    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 54,
      maxZ = 56,
    },

    route = {
      C(0, 59, 103, 24, 31),
      C(0, 59, 103, 24, 30),
      C(0, 59, 103, 18, 30),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 29, 24),
      C(0, 59, 103, 31, 24),
    },
  },

  C04 = {
    section = 0,
    template = "T11",
    orientation = 1,

    entranceLanding = {
      minX = 33,
      maxX = 34,
      minZ = 54,
      maxZ = 57,
    },

    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 54,
      maxZ = 57,
    },

    route = {
      C(0, 59, 103, 55, 32),
      C(0, 59, 103, 55, 34),
      C(0, 59, 103, 61, 34),
      C(0, 59, 103, 61, 45),
      C(0, 59, 103, 56, 45),
      C(0, 59, 103, 56, 47),
    },
  },

  D04 = {
    section = 0,
    template = "T12",
    orientation = 3,

    entranceLanding = {
      minX = 49,
      maxX = 50,
      minZ = 54,
      maxZ = 57,
    },

    returnLanding = {
      minX = 54,
      maxX = 57,
      minZ = 61,
      maxZ = 62,
    },

    route = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  D05 = {
    section = 0,
    template = "T02",
    orientation = 2,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 65,
      maxZ = 66,
    },

    returnLanding = {
      minX = 55,
      maxX = 57,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 8, 15),
      C(0, 59, 103, 8, 14),
      C(0, 59, 103, 11, 14),
      C(0, 59, 103, 11, 10),
      C(0, 59, 103, 5, 10),
      C(0, 59, 103, 5, 2),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 8, 0),
    },
  },

  D06 = {
    section = 0,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 54,
      maxX = 56,
      minZ = 81,
      maxZ = 82,
    },

    returnLanding = {
      minX = 54,
      maxX = 57,
      minZ = 93,
      maxZ = 94,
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

  D07 = {
    section = 0,
    template = "T02",
    orientation = 2,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 97,
      maxZ = 98,
    },

    returnLanding = {
      minX = 55,
      maxX = 57,
      minZ = 109,
      maxZ = 110,
    },

    route = {
      C(0, 59, 103, 7, 15),
      C(0, 59, 103, 7, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 10),
      C(0, 59, 103, 5, 10),
      C(0, 59, 103, 5, 2),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },
  },

  D08 = {
    section = 0,
    template = "T04",
    steppingStone = "S",
    orientation = 0,

    entranceLanding = {
      { minX = 55, maxX = 56, minZ = 113, maxZ = 113 },
      { minX = 56, maxX = 56, minZ = 125, maxZ = 125 },
    },

    returnLanding = {
      minX = 54,
      maxX = 57,
      minZ = 125,
      maxZ = 126,
    },

    route = {
      C(0, 59, 103, 8, 32),
      C(0, 59, 103, 8, 35),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 8, 46),
    },
  },

  D09 = {
    section = 1,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 55,
      maxX = 56,
      minZ = 0,
      maxZ = 1,
    },

    returnLanding = {
      minX = 58,
      maxX = 61,
      minZ = 9,
      maxZ = 10,
    },

    route = {
      C(0, 59, 103, 7, 0),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 14),
      C(0, 59, 103, 8, 14),
      C(0, 59, 103, 8, 15),
    },
  },

  D10 = {
    section = 1,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 54,
      maxX = 56,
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
      C(0, 59, 103, 23, 62),
      C(0, 59, 103, 30, 62),
      C(0, 59, 103, 30, 56),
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
      C(0, 59, 103, 8, 14),
      C(0, 59, 103, 11, 14),
      C(0, 59, 103, 11, 10),
      C(0, 59, 103, 6, 10),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },
  },

  B11 = {
    section = 1,
    template = "T09",
    orientation = 2,

    entranceLanding = {
      minX = 29,
      maxX = 30,
      minZ = 38,
      maxZ = 41,
    },

    returnLanding = {
      minX = 17,
      maxX = 18,
      minZ = 39,
      maxZ = 41,
    },

    returnLandingAfterPuzzle = {
      minX = 17,
      maxX = 18,
      minZ = 39,
      maxZ = 41,
    },

    route = {
      C(0, 59, 103, 32, 7),
      C(0, 59, 103, 34, 7),
      C(0, 59, 103, 34, 2),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 45, 7),
      C(0, 59, 103, 47, 7),
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 47, 7),
      C(0, 59, 103, 45, 7),
      C(0, 59, 103, 45, 1),
      C(0, 59, 103, 40, 1),
      C(0, 59, 103, 40, 0),
    },
  },

  A11 = {
    section = 1,
    template = "T08",
    orientation = 0,

    entranceLanding = {
      minX = 13,
      maxX = 14,
      minZ = 38,
      maxZ = 40,
    },

    returnLanding = {
      minX = 6,
      maxX = 9,
      minZ = 45,
      maxZ = 46,
    },

    returnLandingAfterPuzzle = {
      minX = 6,
      maxX = 9,
      minZ = 45,
      maxZ = 46,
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

    routeAfterPuzzle = {
      C(0, 59, 103, 24, 31),
      C(0, 59, 103, 24, 30),
      C(0, 59, 103, 17, 30),
      C(0, 59, 103, 17, 17),
      C(0, 59, 103, 30, 17),
      C(0, 59, 103, 30, 24),
      C(0, 59, 103, 31, 24),
    },
  },

  A12 = {
    section = 1,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 6,
      maxX = 8,
      minZ = 49,
      maxZ = 50,
    },

    returnLanding = {
      minX = 6,
      maxX = 9,
      minZ = 61,
      maxZ = 62,
    },

    returnLandingAfterPuzzle = {
      minX = 6,
      maxX = 9,
      minZ = 61,
      maxZ = 62,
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
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 8, 0),
    },
  },

  A13 = {
    section = 1,
    positionOnly = true,
    template = "T10",
    orientation = 0,

    entranceLanding = {
      minX = 7,
      maxX = 8,
      minZ = 64,
      maxZ = 65,
    },

    routeAfterPuzzle = {
      C(0, 61, 104, 23, 50),
      C(0, 61, 104, 23, 48),
    },
  },

  B12 = {
    section = 1,
    template = "T11",
    orientation = 2,

    entranceLanding = {
      minX = 22,
      maxX = 25,
      minZ = 49,
      maxZ = 50,
    },

    returnLanding = {
      minX = 22,
      maxX = 25,
      minZ = 61,
      maxZ = 62,
    },

    route = {
      C(0, 59, 103, 56, 47),
      C(0, 59, 103, 56, 46),
      C(0, 59, 103, 61, 46),
      C(0, 59, 103, 61, 34),
      C(0, 59, 103, 56, 34),
      C(0, 59, 103, 56, 32),
    },
  },

  B13 = {
    section = 1,
    template = "T05",
    orientation = 0,

    entranceLanding = {
      minX = 23,
      maxX = 24,
      minZ = 65,
      maxZ = 66,
    },

    returnLanding = {
      minX = 23,
      maxX = 24,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 55, 16),
      C(0, 59, 103, 55, 31),
    },
  },

  B14 = {
    section = 1,
    template = "T09",
    orientation = 1,

    entranceLanding = {
      minX = 22,
      maxX = 24,
      minZ = 81,
      maxZ = 82,
    },

    returnLanding = {
      minX = 22,
      maxX = 25,
      minZ = 93,
      maxZ = 94,
    },

    route = {
      C(0, 59, 103, 47, 7),
      C(0, 59, 103, 45, 7),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 34, 2),
      C(0, 59, 103, 34, 7),
      C(0, 59, 103, 32, 7),
    },
  },

  B15 = {
    section = 1,
    template = "T12",
    orientation = 1,

    entranceLanding = {
      minX = 22,
      maxX = 25,
      minZ = 97,
      maxZ = 98,
    },

    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 59, 103, 31, 55),
      C(0, 59, 103, 29, 55),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  C15 = {
    section = 1,
    template = "T06",
    orientation = 0,

    entranceLanding = {
      minX = 32,
      maxX = 33,
      minZ = 102,
      maxZ = 105,
    },

    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 61, 104, 0, 39),
      C(0, 61, 104, 15, 39),
    },
  },

  D15 = {
    section = 1,
    template = "T09",
    orientation = 2,

    entranceLanding = {
      minX = 49,
      maxX = 50,
      minZ = 103,
      maxZ = 105,
    },

    returnLanding = {
      minX = 61,
      maxX = 62,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 59, 103, 47, 8),
      C(0, 59, 103, 45, 8),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 34, 2),
      C(0, 59, 103, 34, 7),
      C(0, 59, 103, 32, 7),
    },
  },

  E15 = {
    section = 1,
    template = "T03",
    orientation = 0,

    entranceLanding = {
      minX = 65,
      maxX = 66,
      minZ = 102,
      maxZ = 105,
    },

    returnLanding = {
      minX = 77,
      maxX = 78,
      minZ = 102,
      maxZ = 105,
    },

    route = {
      C(0, 59, 103, 32, 40),
      C(0, 59, 103, 33, 40),
      C(0, 59, 103, 33, 45),
      C(0, 59, 103, 45, 45),
      C(0, 59, 103, 45, 40),
      C(0, 59, 103, 47, 40),
    },
  },

  F15 = {
    section = 1,
    template = "T08",
    orientation = 2,

    entranceLanding = {
      minX = 81,
      maxX = 82,
      minZ = 103,
      maxZ = 105,
    },
    returnLanding = {
      minX = 86,
      maxX = 89,
      minZ = 97,
      maxZ = 98,
    },

    route = {
      C(0, 59, 103, 31, 23),
      C(0, 59, 103, 30, 23),
      C(0, 59, 103, 30, 17),
      C(0, 59, 103, 17, 17),
      C(0, 59, 103, 17, 30),
      C(0, 59, 103, 23, 30),
      C(0, 59, 103, 23, 31),
    },
  },

  F14 = {
    section = 1,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 93,
      maxZ = 94,
    },
    returnLanding = {
      minX = 86,
      maxX = 88,
      minZ = 81,
      maxZ = 82,
    },

    route = {
      C(0, 59, 103, 8, 15),
      C(0, 59, 103, 8, 14),
      C(0, 59, 103, 11, 14),
      C(0, 59, 103, 11, 10),
      C(0, 59, 103, 6, 10),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },
  },

  F13 = {
    section = 1,
    template = "T09",
    orientation = 2,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 77,
      maxZ = 78,
    },
    returnLanding = {
      minX = 81,
      maxX = 82,
      minZ = 71,
      maxZ = 73,
    },

    route = {
      C(0, 59, 103, 40, 0),
      C(0, 59, 103, 40, 1),
      C(0, 59, 103, 46, 1),
      C(0, 59, 103, 46, 7),
      C(0, 59, 103, 47, 7),
    },
  },

  E13 = {
    section = 1,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 77,
      maxX = 78,
      minZ = 70,
      maxZ = 73,
    },
    returnLanding = {
      minX = 65,
      maxX = 66,
      minZ = 71,
      maxZ = 73,
    },

    route = {
      C(0, 59, 103, 7, 15),
      C(0, 59, 103, 7, 14),
      C(0, 59, 103, 11, 14),
      C(0, 59, 103, 11, 10),
      C(0, 59, 103, 6, 10),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },
  },

  D13 = {
    section = 1,
    template = "T11",
    orientation = 1,

    entranceLanding = {
      minX = 61,
      maxX = 62,
      minZ = 70,
      maxZ = 73,
    },
    returnLanding = {
      minX = 49,
      maxX = 50,
      minZ = 70,
      maxZ = 73,
    },

    route = {
      C(0, 59, 103, 55, 47),
      C(0, 59, 103, 55, 46),
      C(0, 59, 103, 49, 46),
      C(0, 59, 103, 49, 33),
      C(0, 59, 103, 55, 33),
      C(0, 59, 103, 55, 32),
    },
  },

  C13 = {
    section = 1,
    template = "T08",
    orientation = 1,

    entranceLanding = {
      minX = 45,
      maxX = 46,
      minZ = 70,
      maxZ = 73,
    },
    returnLanding = {
      minX = 38,
      maxX = 40,
      minZ = 65,
      maxZ = 66,
    },

    route = {
      C(0, 59, 103, 23, 31),
      C(0, 59, 103, 23, 30),
      C(0, 59, 103, 17, 30),
      C(0, 59, 103, 17, 17),
      C(0, 59, 103, 30, 17),
      C(0, 59, 103, 30, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  C12 = {
    section = 1,
    template = "T12",
    orientation = 0,

    entranceLanding = {
      minX = 38,
      maxX = 41,
      minZ = 61,
      maxZ = 62,
    },
    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 54,
      maxZ = 57,
    },

    route = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 55),
      C(0, 59, 103, 31, 55),
    },
  },

  D12 = {
    section = 1,
    template = "T04",
    steppingStone = "S",
    orientation = 1,

    entranceLanding = {
      {
        minX = 49,
        maxX = 49,
        minZ = 55,
        maxZ = 56,
      },
      {
        minX = 61,
        maxX = 61,
        minZ = 55,
        maxZ = 55,
      },
    },

    returnLanding = {
      minX = 61,
      maxX = 62,
      minZ = 54,
      maxZ = 57,
    },

    route = {
      C(0, 59, 103, 8, 33),
      C(0, 59, 103, 8, 35),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 8, 47),
    },
  },

  E12 = {
    section = 1,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 65,
      maxX = 66,
      minZ = 55,
      maxZ = 57,
    },
    returnLanding = {
      minX = 77,
      maxX = 78,
      minZ = 54,
      maxZ = 57,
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

  F12 = {
    section = 1,
    template = "T11",
    orientation = 1,

    entranceLanding = {
      minX = 81,
      maxX = 82,
      minZ = 54,
      maxZ = 57,
    },
    returnLanding = {
      minX = 93,
      maxX = 94,
      minZ = 54,
      maxZ = 57,
    },

    route = {
      C(0, 59, 103, 56, 32),
      C(0, 59, 103, 56, 33),
      C(0, 59, 103, 61, 33),
      C(0, 59, 103, 61, 45),
      C(0, 59, 103, 56, 45),
      C(0, 59, 103, 56, 47),
    },
  },

  G12 = {
    section = 1,
    template = "T08",
    orientation = 2,

    entranceLanding = {
      minX = 97,
      maxX = 98,
      minZ = 55,
      maxZ = 57,
    },
    returnLanding = {
      minX = 102,
      maxX = 105,
      minZ = 49,
      maxZ = 50,
    },

    route = {
      C(0, 59, 103, 31, 24),
      C(0, 59, 103, 29, 24),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 18, 30),
      C(0, 59, 103, 24, 30),
      C(0, 59, 103, 24, 31),
    },
  },

  G11 = {
    section = 1,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 102,
      maxX = 105,
      minZ = 45,
      maxZ = 46,
    },
    returnLanding = {
      minX = 102,
      maxX = 104,
      minZ = 33,
      maxZ = 34,
    },

    route = {
      C(0, 59, 103, 7, 15),
      C(0, 59, 103, 7, 14),
      C(0, 59, 103, 11, 14),
      C(0, 59, 103, 11, 10),
      C(0, 59, 103, 6, 10),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 8, 0),
    },
  },

  G10 = {
    section = 1,
    template = "T04",
    steppingStone = "N",
    orientation = 0,

    entranceLanding = {
      minX = 102,
      maxX = 105,
      minZ = 29,
      maxZ = 30,
    },
    returnLanding = {
      {
        minX = 104,
        maxX = 104,
        minZ = 29,
        maxZ = 29,
      },
      {
        minX = 103,
        maxX = 104,
        minZ = 17,
        maxZ = 17,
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

  G09 = {
    section = 1,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 103,
      maxX = 105,
      minZ = 13,
      maxZ = 14,
    },
    returnLanding = {
      minX = 97,
      maxX = 98,
      minZ = 6,
      maxZ = 9,
    },

    route = {
      C(0, 59, 103, 31, 23),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 24, 29),
      C(0, 59, 103, 24, 31),
    },
  },

  F09 = {
    section = 1,
    template = "T12",
    orientation = 0,

    entranceLanding = {
      minX = 93,
      maxX = 94,
      minZ = 6,
      maxZ = 9,
    },
    returnLanding = {
      minX = 86,
      maxX = 89,
      minZ = 13,
      maxZ = 14,
    },

    route = {
      C(0, 59, 103, 31, 56),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  F10 = {
    section = 1,
    template = "T03",
    orientation = 1,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 17,
      maxZ = 18,
    },
    returnLanding = {
      minX = 80,
      maxX = 81,
      minZ = 23,
      maxZ = 24,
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

  E10 = {
    section = 1,
    template = "T07",
    orientation = 1,

    entranceLanding = {
      minX = 77,
      maxX = 78,
      minZ = 22,
      maxZ = 25,
    },
    returnLanding = {
      minX = 70,
      maxX = 73,
      minZ = 17,
      maxZ = 18,
    },

    route = {
      C(0, 59, 103, 40, 63),
      C(0, 59, 103, 40, 62),
      C(0, 59, 103, 45, 62),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 47, 56),
    },
  },

  E09 = {
    section = 1,
    template = "T05",
    orientation = 2,

    entranceLanding = {
      minX = 71,
      maxX = 72,
      minZ = 13,
      maxZ = 14,
    },
    returnLanding = {
      minX = 71,
      maxX = 72,
      minZ = 1,
      maxZ = 2,
    },

    route = {
      C(0, 59, 103, 55, 16),
      C(0, 59, 103, 55, 31),
    },
  },

  E08 = {
    section = 0,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 71,
      maxX = 72,
      minZ = 126,
      maxZ = 127,
    },
    returnLanding = {
      minX = 70,
      maxX = 72,
      minZ = 113,
      maxZ = 114,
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
  },

  E07 = {
    section = 0,
    template = "T11",
    orientation = 0,

    entranceLanding = {
      minX = 70,
      maxX = 73,
      minZ = 109,
      maxZ = 110,
    },
    returnLanding = {
      minX = 70,
      maxX = 73,
      minZ = 97,
      maxZ = 98,
    },

    route = {
      C(0, 59, 103, 55, 47),
      C(0, 59, 103, 55, 46),
      C(0, 59, 103, 50, 46),
      C(0, 59, 103, 50, 34),
      C(0, 59, 103, 55, 34),
      C(0, 59, 103, 55, 32),
    },
  },

  E06 = {
    section = 0,
    template = "T12",
    orientation = 0,

    entranceLanding = {
      minX = 70,
      maxX = 73,
      minZ = 93,
      maxZ = 94,
    },
    returnLanding = {
      minX = 77,
      maxX = 78,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 62),
      C(0, 59, 103, 29, 62),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  F06 = {
    section = 0,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 81,
      maxX = 82,
      minZ = 87,
      maxZ = 89,
    },
    returnLanding = {
      minX = 93,
      maxX = 94,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 7, 0),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 7, 13),
      C(0, 59, 103, 7, 15),
    },
  },

  G06 = {
    section = 0,
    template = "T04",
    steppingStone = "N",
    orientation = 3,

    entranceLanding = {
      minX = 97,
      maxX = 98,
      minZ = 86,
      maxZ = 89,
    },
    returnLanding = { { minX = 110, maxX = 110, minZ = 87, maxZ = 88 }, { minX = 98, maxX = 98, minZ = 88, maxZ = 88 } },

    route = {
      C(0, 59, 103, 8, 47),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 8, 32),
    },
  },

  H06 = {
    section = 0,
    template = "T09",
    orientation = 0,

    entranceLanding = {
      minX = 113,
      maxX = 114,
      minZ = 86,
      maxZ = 89,
    },
    returnLanding = {
      minX = 125,
      maxX = 126,
      minZ = 86,
      maxZ = 88,
    },

    route = {
      C(0, 59, 103, 32, 8),
      C(0, 59, 103, 33, 8),
      C(0, 59, 103, 33, 2),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 45, 7),
      C(0, 59, 103, 47, 7),
    },
  },

  I06 = {
    section = 3,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 0,
      maxX = 2,
      minZ = 87,
      maxZ = 88,
    },
    returnLanding = {
      minX = 13,
      maxX = 14,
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

  J06 = {
    section = 3,
    template = "T12",
    orientation = 2,

    entranceLanding = {
      minX = 17,
      maxX = 18,
      minZ = 86,
      maxZ = 89,
    },
    returnLanding = {
      minX = 22,
      maxX = 25,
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

  J05 = {
    section = 3,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 22,
      maxX = 25,
      minZ = 77,
      maxZ = 78,
    },
    returnLanding = {
      minX = 22,
      maxX = 24,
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
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },
  },

  J04 = {
    section = 3,
    template = "T05",
    orientation = 0,

    entranceLanding = {
      minX = 23,
      maxX = 24,
      minZ = 61,
      maxZ = 62,
    },
    returnLanding = {
      minX = 23,
      maxX = 24,
      minZ = 49,
      maxZ = 50,
    },

    route = {
      C(0, 59, 103, 55, 31),
      C(0, 59, 103, 55, 16),
    },
  },

  J03 = {
    section = 3,
    template = "T02",
    orientation = 0,

    entranceLanding = { minX = 22, maxX = 25, minZ = 45, maxZ = 46 },
    returnLanding = { minX = 22, maxX = 24, minZ = 33, maxZ = 34 },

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
  },

  J02 = {
    section = 3,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 23,
      maxX = 25,
      minZ = 29,
      maxZ = 30,
    },
    returnLanding = {
      minX = 17,
      maxX = 18,
      minZ = 22,
      maxZ = 25,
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

  I02 = {
    section = 3,
    template = "T05",
    orientation = 1,

    entranceLanding = {
      minX = 13,
      maxX = 14,
      minZ = 23,
      maxZ = 24,
    },
    returnLanding = {
      minX = 0,
      maxX = 1,
      minZ = 23,
      maxZ = 24,
    },

    route = {
      C(0, 59, 103, 55, 31),
      C(0, 59, 103, 55, 16),
    },
  },

  H02 = {
    section = 0,
    template = "T05",
    orientation = 3,

    entranceLanding = {
      minX = 125,
      maxX = 127,
      minZ = 23,
      maxZ = 24,
    },
    returnLanding = {
      minX = 112,
      maxX = 113,
      minZ = 23,
      maxZ = 24,
    },

    route = {
      C(0, 59, 103, 55, 16),
      C(0, 59, 103, 55, 31),
    },
  },

  G02 = {
    section = 0,
    template = "T03",
    orientation = 3,

    entranceLanding = {
      minX = 110,
      maxX = 111,
      minZ = 23,
      maxZ = 24,
    },
    returnLanding = {
      minX = 102,
      maxX = 105,
      minZ = 17,
      maxZ = 18,
    },

    route = {
      C(0, 59, 103, 39, 32),
      C(0, 59, 103, 39, 37),
      C(0, 59, 103, 41, 37),
      C(0, 59, 103, 41, 41),
      C(0, 59, 103, 45, 41),
      C(0, 59, 103, 45, 45),
      C(0, 59, 103, 34, 45),
      C(0, 59, 103, 34, 40),
      C(0, 59, 103, 32, 40),
    },
  },

  G01 = {
    section = 0,
    template = "T09",
    orientation = 2,

    entranceLanding = {
      minX = 102,
      maxX = 105,
      minZ = 13,
      maxZ = 14,
    },
    returnLanding = {
      minX = 109,
      maxX = 110,
      minZ = 6,
      maxZ = 9,
    },

    route = {
      C(0, 59, 103, 40, 0),
      C(0, 59, 103, 40, 2),
      C(0, 59, 103, 34, 2),
      C(0, 59, 103, 34, 7),
      C(0, 59, 103, 32, 7),
    },
  },

  H01 = {
    section = 0,
    template = "T11",
    orientation = 1,

    entranceLanding = {
      minX = 113,
      maxX = 114,
      minZ = 6,
      maxZ = 9,
    },
    returnLanding = {
      minX = 127,
      maxX = 127,
      minZ = 7,
      maxZ = 8,
    },

    route = {
      C(0, 59, 103, 55, 32),
      C(0, 59, 103, 55, 34),
      C(0, 59, 103, 50, 34),
      C(0, 59, 103, 50, 45),
      C(0, 59, 103, 55, 45),
      C(0, 59, 103, 55, 47),
    },
  },

  I01 = {
    section = 3,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 0,
      maxX = 0,
      minZ = 7,
      maxZ = 8,
    },
    returnLanding = {
      minX = 13,
      maxX = 14,
      minZ = 6,
      maxZ = 9,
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

  J01 = {
    section = 3,
    template = "T05",
    orientation = 1,

    entranceLanding = {
      minX = 17,
      maxX = 18,
      minZ = 7,
      maxZ = 8,
    },
    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 7,
      maxZ = 8,
    },

    route = {
      C(0, 59, 103, 56, 16),
      C(0, 59, 103, 56, 31),
    },
  },

  K01 = {
    section = 3,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 33,
      maxX = 34,
      minZ = 6,
      maxZ = 9,
    },
    returnLanding = {
      minX = 39,
      maxX = 41,
      minZ = 13,
      maxZ = 14,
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

  K02 = {
    section = 3,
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

  K03 = {
    section = 3,
    template = "T08",
    orientation = 1,

    entranceLanding = {
      minX = 38,
      maxX = 40,
      minZ = 33,
      maxZ = 34,
    },
    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 38,
      maxZ = 41,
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

  L03 = {
    section = 3,
    template = "T04",
    steppingStone = "S",
    orientation = 1,

    entranceLanding = {
      {
        minX = 49,
        maxX = 49,
        minZ = 39,
        maxZ = 40,
      },
      {
        minX = 61,
        maxX = 61,
        minZ = 39,
        maxZ = 39,
      },
    },
    returnLanding = {
      minX = 61,
      maxX = 62,
      minZ = 38,
      maxZ = 41,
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

  M03 = {
    section = 3,
    template = "T09",
    orientation = 0,

    entranceLanding = {
      minX = 65,
      maxX = 66,
      minZ = 38,
      maxZ = 41,
    },
    returnLanding = {
      minX = 77,
      maxX = 78,
      minZ = 38,
      maxZ = 40,
    },

    route = {
      C(0, 59, 103, 32, 7),
      C(0, 59, 103, 33, 7),
      C(0, 59, 103, 33, 1),
      C(0, 59, 103, 46, 1),
      C(0, 59, 103, 46, 7),
      C(0, 59, 103, 47, 7),
    },
  },

  N03 = {
    section = 3,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 81,
      maxX = 82,
      minZ = 38,
      maxZ = 41,
    },
    returnLanding = {
      minX = 87,
      maxX = 89,
      minZ = 45,
      maxZ = 46,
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

  N04 = {
    section = 3,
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
      C(0, 59, 103, 7, 15),
      C(0, 59, 103, 7, 13),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 7, 0),
    },
  },

  N05 = {
    section = 3,
    template = "T05",
    orientation = 2,

    entranceLanding = {
      minX = 87,
      maxX = 88,
      minZ = 65,
      maxZ = 66,
    },
    returnLanding = {
      minX = 87,
      maxX = 88,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 55, 31),
      C(0, 59, 103, 55, 16),
    },
  },

  N06 = {
    section = 3,
    template = "T03",
    orientation = 1,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 81,
      maxZ = 82,
    },

    returnLanding = {
      minX = 86,
      maxX = 89,
      minZ = 93,
      maxZ = 94,
    },

    route = {
      C(0, 59, 103, 47, 40),
      C(0, 59, 103, 45, 40),
      C(0, 59, 103, 45, 45),
      C(0, 59, 103, 34, 45),
      C(0, 59, 103, 34, 40),
      C(0, 59, 103, 32, 40),
    },

    entranceLandingAfterPuzzle = {
      minX = 86,
      maxX = 89,
      minZ = 93,
      maxZ = 94,
    },
    returnLandingAfterPuzzle = {
      minX = 80,
      maxX = 81,
      minZ = 87,
      maxZ = 88,
    },
    routeAfterPuzzle = {
      C(0, 59, 103, 32, 40),
      C(0, 59, 103, 34, 40),
      C(0, 59, 103, 34, 45),
      C(0, 59, 103, 45, 45),
      C(0, 59, 103, 45, 42),
      C(0, 59, 103, 41, 42),
      C(0, 59, 103, 41, 38),
      C(0, 59, 103, 40, 38),
      C(0, 59, 103, 40, 32),
    },
  },

  N07 = {
    section = 3,
    template = "T09",
    orientation = 0,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 97,
      maxZ = 98,
    },

    returnLanding = {
      minX = 93,
      maxX = 94,
      minZ = 102,
      maxZ = 104,
    },

    route = {
      C(0, 59, 103, 40, 0),
      C(0, 59, 103, 40, 2),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 45, 7),
      C(0, 59, 103, 47, 7),
    },

    entranceLandingAfterPuzzle = {
      minX = 93,
      maxX = 94,
      minZ = 102,
      maxZ = 104,
    },
    returnLandingAfterPuzzle = {
      minX = 86,
      maxX = 89,
      minZ = 97,
      maxZ = 98,
    },
    routeAfterPuzzle = {
      C(0, 59, 103, 47, 7),
      C(0, 59, 103, 45, 7),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 40, 2),
      C(0, 59, 103, 40, 0),
    },
  },

  O07 = {
    section = 3,
    template = "T12",
    orientation = 2,

    entranceLanding = {
      minX = 97,
      maxX = 98,
      minZ = 102,
      maxZ = 105,
    },

    returnLanding = {
      minX = 102,
      maxX = 105,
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

    entranceLandingAfterPuzzle = {
      minX = 102,
      maxX = 105,
      minZ = 97,
      maxZ = 98,
    },
    returnLandingAfterPuzzle = {
      minX = 97,
      maxX = 98,
      minZ = 102,
      maxZ = 105,
    },
    routeAfterPuzzle = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  O06 = {
    section = 3,
    template = "T11",
    orientation = 2,

    entranceLanding = {
      minX = 102,
      maxX = 105,
      minZ = 93,
      maxZ = 94,
    },

    returnLanding = {
      minX = 102,
      maxX = 105,
      minZ = 81,
      maxZ = 82,
    },

    route = {
      C(0, 59, 103, 56, 32),
      C(0, 59, 103, 56, 34),
      C(0, 59, 103, 50, 34),
      C(0, 59, 103, 50, 45),
      C(0, 59, 103, 55, 45),
      C(0, 59, 103, 55, 47),
    },

    -- Return journey after the O05 puzzle; fill in the landing bounds and route.
    entranceLandingAfterPuzzle = {
      minX = 102,
      maxX = 105,
      minZ = 81,
      maxZ = 82,
    },
    returnLandingAfterPuzzle = {
      minX = 102,
      maxX = 105,
      minZ = 93,
      maxZ = 94,
    },
    routeAfterPuzzle = {
      C(0, 59, 103, 55, 47),
      C(0, 59, 103, 55, 45),
      C(0, 59, 103, 50, 45),
      C(0, 59, 103, 50, 34),
      C(0, 59, 103, 55, 34),
      C(0, 59, 103, 55, 32),
    },
  },

  O05 = {
    section = 3,
    positionOnly = true,
    template = "T10",
    orientation = 2,

    entranceLanding = {
      minX = 102,
      maxX = 105,
      minZ = 77,
      maxZ = 78,
    },

    routeAfterPuzzle = {
      C(0, 61, 104, 23, 50),
      C(0, 61, 104, 23, 48),
    },
  },

  M06 = {
    section = 3,
    template = "T05",
    orientation = 1,

    entranceLanding = {
      minX = 76,
      maxX = 77,
      minZ = 87,
      maxZ = 88,
    },

    returnLanding = {
      minX = 65,
      maxX = 66,
      minZ = 87,
      maxZ = 88,
    },

    route = { C(0, 59, 103, 56, 31), C(0, 59, 103, 56, 16) },
  },

  L06 = {
    section = 3,
    template = "T08",
    orientation = 1,

    entranceLanding = {
      minX = 61,
      maxX = 62,
      minZ = 86,
      maxZ = 89,
    },

    returnLanding = {
      minX = 54,
      maxX = 56,
      minZ = 81,
      maxZ = 82,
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

  L05 = {
    section = 3,
    template = "T07",
    orientation = 3,

    entranceLanding = {
      minX = 54,
      maxX = 57,
      minZ = 77,
      maxZ = 78,
    },

    returnLanding = {
      minX = 49,
      maxX = 50,
      minZ = 70,
      maxZ = 73,
    },

    route = {
      C(0, 59, 103, 47, 56),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  K05 = {
    section = 3,
    template = "T09",
    orientation = 3,

    entranceLanding = {
      minX = 45,
      maxX = 46,
      minZ = 70,
      maxZ = 73,
    },

    returnLanding = {
      minX = 39,
      maxX = 42,
      minZ = 77,
      maxZ = 78,
    },

    route = {
      C(0, 59, 103, 40, 0),
      C(0, 59, 103, 40, 2),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 45, 7),
      C(0, 59, 103, 47, 7),
    },
  },

  K06 = {
    section = 3,
    template = "T04",
    steppingStone = "S",
    orientation = 0,

    entranceLanding = {
      { minX = 39, maxX = 40, minZ = 81, maxZ = 81 },
      {
        minX = 40,
        maxX = 40,
        minZ = 93,
        maxZ = 93,
      },
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 93,
      maxZ = 94,
    },

    route = {
      C(0, 59, 103, 8, 33),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 8, 47),
    },
  },

  K07 = {
    section = 3,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 38,
      maxX = 40,
      minZ = 97,
      maxZ = 98,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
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

  K08 = {
    section = 3,
    template = "T08",
    orientation = 2,

    entranceLanding = {
      minX = 38,
      maxX = 41,
      minZ = 113,
      maxZ = 114,
    },

    returnLanding = {
      minX = 33,
      maxX = 34,
      minZ = 119,
      maxZ = 121,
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

  J08 = {
    section = 3,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 29,
      maxX = 30,
      minZ = 118,
      maxZ = 121,
    },

    returnLanding = {
      minX = 17,
      maxX = 18,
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
  },

  I08 = {
    section = 3,
    template = "T11",
    orientation = 1,

    entranceLanding = {
      minX = 13,
      maxX = 14,
      minZ = 118,
      maxZ = 121,
    },

    returnLanding = {
      minX = 1,
      maxX = 2,
      minZ = 118,
      maxZ = 121,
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

  H08 = {
    section = 0,
    template = "T03",
    orientation = 3,

    entranceLanding = {
      minX = 125,
      maxX = 127,
      minZ = 119,
      maxZ = 120,
    },

    returnLanding = { minX = 118, maxX = 121, minZ = 125, maxZ = 126 },

    route = {
      C(0, 59, 103, 39, 32),
      C(0, 59, 103, 39, 37),
      C(0, 59, 103, 41, 37),
      C(0, 59, 103, 41, 41),
      C(0, 59, 103, 45, 41),
      C(0, 59, 103, 45, 40),
      C(0, 59, 103, 47, 40),
    },
  },

  H09 = {
    section = 1,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 118,
      maxX = 120,
      minZ = 0,
      maxZ = 2,
    },

    returnLanding = {
      minX = 118,
      maxX = 121,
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
  },

  H10 = {
    section = 1,
    template = "T08",
    orientation = 1,

    entranceLanding = {
      minX = 118,
      maxX = 120,
      minZ = 17,
      maxZ = 18,
    },

    returnLanding = {
      minX = 125,
      maxX = 126,
      minZ = 22,
      maxZ = 25,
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

  I10 = {
    section = 2,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 0,
      maxX = 2,
      minZ = 23,
      maxZ = 25,
    },

    returnLanding = {
      minX = 13,
      maxX = 14,
      minZ = 22,
      maxZ = 25,
    },

    route = {
      C(0, 59, 103, 8, 0),
      C(0, 59, 103, 8, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 7, 13),
      C(0, 59, 103, 7, 15),
    },
  },

  J10 = {
    section = 2,
    template = "T04",
    steppingStone = "N",
    orientation = 3,

    entranceLanding = {
      minX = 17,
      maxX = 18,
      minZ = 22,
      maxZ = 25,
    },

    returnLanding = {
      minX = 30,
      maxX = 31,
      minZ = 23,
      maxZ = 24,
    },

    route = {
      C(0, 59, 103, 8, 47),
      C(0, 59, 103, 8, 43),
      C(0, 59, 103, 6, 41),
      C(0, 59, 103, 6, 39),
      C(0, 59, 103, 8, 37),
      C(0, 59, 103, 8, 33),
    },
  },

  K10 = {
    section = 2,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 33,
      maxX = 34,
      minZ = 22,
      maxZ = 25,
    },

    returnLanding = {
      minX = 39,
      maxX = 41,
      minZ = 29,
      maxZ = 30,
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

  K11 = {
    section = 2,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 38,
      maxX = 40,
      minZ = 33,
      maxZ = 34,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 45,
      maxZ = 46,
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

  K12 = {
    section = 2,
    template = "T08",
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
      minZ = 55,
      maxZ = 57,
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

  J12 = {
    section = 2,
    template = "T07",
    orientation = 1,

    entranceLanding = {
      minX = 29,
      maxX = 30,
      minZ = 54,
      maxZ = 57,
    },

    returnLanding = {
      minX = 22,
      maxX = 25,
      minZ = 49,
      maxZ = 50,
    },

    route = {
      C(0, 59, 103, 39, 63),
      C(0, 59, 103, 39, 61),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 47, 56),
    },
  },

  J11 = {
    section = 2,
    template = "T12",
    orientation = 3,

    entranceLanding = {
      minX = 22,
      maxX = 25,
      minZ = 45,
      maxZ = 46,
    },

    returnLanding = {
      minX = 17,
      maxX = 18,
      minZ = 38,
      maxZ = 41,
    },

    route = {
      C(0, 59, 103, 31, 55),
      C(0, 59, 103, 29, 55),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  I11 = {
    section = 2,
    template = "T08",
    orientation = 0,

    entranceLanding = {
      minX = 13,
      maxX = 14,
      minZ = 38,
      maxZ = 40,
    },

    returnLanding = {
      minX = 6,
      maxX = 9,
      minZ = 45,
      maxZ = 46,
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

  I12 = {
    section = 2,
    template = "T06",
    orientation = 0,

    entranceLanding = {
      minX = 6,
      maxX = 9,
      minZ = 48,
      maxZ = 50,
    },

    returnLanding = {
      minX = 6,
      maxX = 9,
      minZ = 61,
      maxZ = 62,
    },

    route = {
      C(0, 61, 104, 7, 32),
      C(0, 61, 104, 7, 47),
    },
  },

  I13 = {
    section = 2,
    template = "T08",
    orientation = 1,

    entranceLanding = {
      minX = 6,
      maxX = 8,
      minZ = 65,
      maxZ = 66,
    },

    returnLanding = {
      minX = 13,
      maxX = 14,
      minZ = 70,
      maxZ = 73,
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

  J13 = {
    section = 2,
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 17,
      maxX = 18,
      minZ = 71,
      maxZ = 73,
    },

    returnLanding = {
      minX = 29,
      maxX = 30,
      minZ = 70,
      maxZ = 73,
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

  K13 = {
    section = 2,
    template = "T05",
    orientation = 3,

    entranceLanding = {
      minX = 33,
      maxX = 34,
      minZ = 71,
      maxZ = 72,
    },

    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 71,
      maxZ = 72,
    },

    route = {
      C(0, 59, 103, 55, 31),
      C(0, 59, 103, 55, 16),
    },
  },

  L13 = {
    section = 2,
    template = "T11",
    orientation = 3,

    entranceLanding = {
      minX = 49,
      maxX = 50,
      minZ = 70,
      maxZ = 73,
    },

    returnLanding = {
      minX = 61,
      maxX = 62,
      minZ = 70,
      maxZ = 73,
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

  M13 = {
    section = 2,
    template = "T07",
    orientation = 2,

    entranceLanding = {
      minX = 65,
      maxX = 66,
      minZ = 70,
      maxZ = 73,
    },

    returnLanding = {
      minX = 70,
      maxX = 73,
      minZ = 65,
      maxZ = 66,
    },

    route = {
      C(0, 59, 103, 47, 56),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  M12 = {
    section = 2,
    template = "T03",
    orientation = 1,

    entranceLanding = {
      minX = 70,
      maxX = 73,
      minZ = 61,
      maxZ = 62,
    },

    returnLanding = {
      minX = 70,
      maxX = 73,
      minZ = 49,
      maxZ = 50,
    },

    route = {
      C(0, 59, 103, 32, 39),
      C(0, 59, 103, 34, 39),
      C(0, 59, 103, 34, 45),
      C(0, 59, 103, 45, 45),
      C(0, 59, 103, 45, 39),
      C(0, 59, 103, 47, 39),
    },
  },

  M11 = {
    section = 2,
    template = "T09",
    orientation = 3,

    entranceLanding = {
      minX = 71,
      maxX = 73,
      minZ = 45,
      maxZ = 46,
    },

    returnLanding = {
      minX = 77,
      maxX = 78,
      minZ = 38,
      maxZ = 41,
    },

    route = {
      C(0, 59, 103, 47, 8),
      C(0, 59, 103, 45, 8),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 39, 2),
      C(0, 59, 103, 39, 0),
    },
  },

  N11 = {
    section = 2,
    template = "T03",
    orientation = 2,

    entranceLanding = {
      minX = 81,
      maxX = 82,
      minZ = 38,
      maxZ = 41,
    },

    returnLanding = {
      minX = 87,
      maxX = 88,
      minZ = 45,
      maxZ = 46,
    },

    route = {
      C(0, 59, 103, 47, 40),
      C(0, 59, 103, 45, 40),
      C(0, 59, 103, 45, 41),
      C(0, 59, 103, 42, 41),
      C(0, 59, 103, 42, 38),
      C(0, 59, 103, 40, 38),
      C(0, 59, 103, 40, 32),
    },
  },

  N12 = {
    section = 2,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 86,
      maxX = 88,
      minZ = 49,
      maxZ = 50,
    },

    returnLanding = {
      minX = 86,
      maxX = 89,
      minZ = 61,
      maxZ = 62,
    },

    route = {
      C(0, 59, 103, 7, 0),
      C(0, 59, 103, 7, 2),
      C(0, 59, 103, 6, 2),
      C(0, 59, 103, 6, 9),
      C(0, 59, 103, 11, 9),
      C(0, 59, 103, 11, 13),
      C(0, 59, 103, 7, 13),
      C(0, 59, 103, 7, 15),
    },
  },

  N13 = {
    section = 2,
    template = "T09",
    orientation = 3,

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
      C(0, 59, 103, 32, 8),
      C(0, 59, 103, 34, 8),
      C(0, 59, 103, 34, 2),
      C(0, 59, 103, 39, 2),
      C(0, 59, 103, 39, 0),
    },

    entranceLandingAfterPuzzle = {
      minX = 93,
      maxX = 94,
      minZ = 70,
      maxZ = 73,
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 39, 0),
      C(0, 59, 103, 39, 2),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 45, 7),
      C(0, 59, 103, 47, 7),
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

    entranceLandingAfterPuzzle = {
      minX = 103,
      maxX = 105,
      minZ = 77,
      maxZ = 78,
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 31, 23),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 23, 31),
    },
  },

  O14 = {
    section = 2,
    template = "T12",
    orientation = 1,

    entranceLanding = {
      minX = 102,
      maxX = 105,
      minZ = 81,
      maxZ = 82,
    },

    returnLanding = {
      minX = 109,
      maxX = 110,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 31, 56),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },

    entranceLandingAfterPuzzle = {
      minX = 109,
      maxX = 110,
      minZ = 86,
      maxZ = 89,
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 23, 63),
      C(0, 59, 103, 23, 61),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 31, 56),
    },
  },

  P14 = {
    section = 2,
    template = "T08",
    orientation = 2,

    entranceLanding = {
      minX = 113,
      maxX = 114,
      minZ = 87,
      maxZ = 89,
    },

    returnLanding = {
      minX = 118,
      maxX = 121,
      minZ = 81,
      maxZ = 82,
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

    entranceLandingAfterPuzzle = {
      minX = 118,
      maxX = 121,
      minZ = 81,
      maxZ = 82,
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 23, 31),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  P13 = {
    section = 2,
    template = "T02",
    orientation = 0,

    entranceLanding = {
      minX = 118,
      maxX = 121,
      minZ = 77,
      maxZ = 78,
    },

    returnLanding = {
      minX = 118,
      maxX = 120,
      minZ = 65,
      maxZ = 66,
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

    entranceLandingAfterPuzzle = {
      minX = 118,
      maxX = 120,
      minZ = 65,
      maxZ = 66,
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

  P12 = {
    section = 2,
    template = "T08",
    orientation = 3,

    entranceLanding = {
      minX = 119,
      maxX = 121,
      minZ = 61,
      maxZ = 62,
    },

    returnLanding = {
      minX = 113,
      maxX = 114,
      minZ = 54,
      maxZ = 57,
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

    entranceLandingAfterPuzzle = {
      minX = 113,
      maxX = 114,
      minZ = 54,
      maxZ = 57,
    },

    routeAfterPuzzle = {
      C(0, 59, 103, 23, 31),
      C(0, 59, 103, 23, 29),
      C(0, 59, 103, 18, 29),
      C(0, 59, 103, 18, 18),
      C(0, 59, 103, 29, 18),
      C(0, 59, 103, 29, 23),
      C(0, 59, 103, 31, 23),
    },
  },

  O12 = {
    section = 2,
    positionOnly = true,
    template = "T10",
    orientation = 3,

    entranceLanding = {
      minX = 109,
      maxX = 110,
      minZ = 54,
      maxZ = 57,
    },

    routeAfterPuzzle = {
      C(0, 61, 104, 23, 50),
      C(0, 61, 104, 23, 48),
    },
  },

  N14 = {
    section = 2,
    template = "T07",
    orientation = 2,

    entranceLanding = {
      minX = 86,
      maxX = 89,
      minZ = 81,
      maxZ = 82,
    },

    returnLanding = {
      minX = 81,
      maxX = 82,
      minZ = 86,
      maxZ = 89,
    },

    route = {
      C(0, 59, 103, 39, 63),
      C(0, 59, 103, 39, 61),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 45, 56),
      C(0, 59, 103, 47, 56),
    },
  },

  M14 = {
    section = 2,
    template = "T02",
    orientation = 3,

    entranceLanding = {
      minX = 77,
      maxX = 78,
      minZ = 86,
      maxZ = 88,
    },

    returnLanding = {
      minX = 65,
      maxX = 66,
      minZ = 86,
      maxZ = 89,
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

  L14 = {
    section = 2,
    template = "T11",
    orientation = 1,

    entranceLanding = {
      minX = 61,
      maxX = 62,
      minZ = 86,
      maxZ = 89,
    },

    returnLanding = {
      minX = 49,
      maxX = 50,
      minZ = 86,
      maxZ = 89,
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

  K14 = {
    section = 2,
    template = "T08",
    orientation = 0,

    entranceLanding = {
      minX = 45,
      maxX = 46,
      minZ = 86,
      maxZ = 88,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 93,
      maxZ = 94,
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

  K15 = {
    section = 2,
    template = "T11",
    orientation = 0,

    entranceLanding = {
      minX = 38,
      maxX = 41,
      minZ = 97,
      maxZ = 98,
    },

    returnLanding = {
      minX = 38,
      maxX = 41,
      minZ = 109,
      maxZ = 110,
    },

    route = {
      C(0, 59, 103, 55, 32),
      C(0, 59, 103, 55, 34),
      C(0, 59, 103, 50, 34),
      C(0, 59, 103, 50, 45),
      C(0, 59, 103, 55, 45),
      C(0, 59, 103, 55, 47),
    },
  },

  K16 = {
    section = 2,
    template = "T12",
    orientation = 1,

    entranceLanding = {
      minX = 38,
      maxX = 41,
      minZ = 113,
      maxZ = 114,
    },

    returnLanding = {
      minX = 45,
      maxX = 46,
      minZ = 118,
      maxZ = 121,
    },

    route = {
      C(0, 59, 103, 31, 55),
      C(0, 59, 103, 29, 55),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  L16 = {
    section = 2,
    template = "T11",
    orientation = 1,

    entranceLanding = {
      minX = 49,
      maxX = 50,
      minZ = 118,
      maxZ = 121,
    },

    returnLanding = {
      minX = 61,
      maxX = 62,
      minZ = 118,
      maxZ = 121,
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

  M16 = {
    section = 2,
    template = "T12",
    orientation = 2,

    entranceLanding = {
      minX = 65,
      maxX = 66,
      minZ = 118,
      maxZ = 121,
    },

    returnLanding = {
      minX = 70,
      maxX = 73,
      minZ = 113,
      maxZ = 114,
    },

    route = {
      C(0, 59, 103, 31, 56),
      C(0, 59, 103, 29, 56),
      C(0, 59, 103, 29, 61),
      C(0, 59, 103, 24, 61),
      C(0, 59, 103, 24, 63),
    },
  },

  M15 = {
    section = 2,
    template = "T07",
    orientation = 0,

    entranceLanding = {
      minX = 70,
      maxX = 73,
      minZ = 109,
      maxZ = 110,
    },

    returnLanding = {
      minX = 77,
      maxX = 78,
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
    template = "T02",
    orientation = 1,

    entranceLanding = {
      minX = 81,
      maxX = 82,
      minZ = 103,
      maxZ = 105,
    },

    returnLanding = {
      minX = 93,
      maxX = 94,
      minZ = 102,
      maxZ = 105,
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

  O15 = {
    section = 2,
    template = "T09",
    orientation = 2,

    entranceLanding = {
      minX = 97,
      maxX = 98,
      minZ = 103,
      maxZ = 105,
    },

    returnLanding = {
      minX = 102,
      maxX = 105,
      minZ = 109,
      maxZ = 110,
    },

    route = {
      C(0, 59, 103, 47, 8),
      C(0, 59, 103, 45, 8),
      C(0, 59, 103, 45, 2),
      C(0, 59, 103, 40, 2),
      C(0, 59, 103, 40, 0),
    },
  },

  O16 = {
    section = 2,
    template = "T07",
    orientation = 1,

    entranceLanding = {
      minX = 102,
      maxX = 105,
      minZ = 113,
      maxZ = 114,
    },

    returnLanding = {
      minX = 109,
      maxX = 110,
      minZ = 118,
      maxZ = 121,
    },

    route = {
      C(0, 59, 103, 47, 55),
      C(0, 59, 103, 45, 55),
      C(0, 59, 103, 45, 61),
      C(0, 59, 103, 40, 61),
      C(0, 59, 103, 40, 63),
    },
  },

  P16 = {
    section = 2,
    template = "T13",
    orientation = 0,

    entranceLanding = {
      minX = 113,
      maxX = 114,
      minZ = 118,
      maxZ = 121,
    },

    route = {
      C(0, 61, 104, 0, 55),
      C(0, 61, 104, 7, 55),
      C(0, 61, 104, 7, 60),
    },
  },
}

return MazeOneData
