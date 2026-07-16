return {
  id = "imp_catcher",
  title = "Imp Catcher",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "IMP" },
  itemsRequired = {
    { id = "BLACK_BEAD", name = "Black bead" },
    { id = "WHITE_BEAD", name = "White bead" },
    { id = "RED_BEAD", name = "Red bead" },
    { id = "YELLOW_BEAD", name = "Yellow bead" },
  },
  enemies = {
    { name = "Imps (level 2) if you plan on collecting the beads yourself" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "875 Magic XP", "1 x An Amulet of Accuracy" },
  },
  sections = {
    {
      requirements = {
        { id = "BLACK_BEAD", name = "Black bead" },
        { id = "WHITE_BEAD", name = "White bead" },
        { id = "RED_BEAD", name = "Red bead" },
        { id = "YELLOW_BEAD", name = "Yellow bead" },
      },
      steps = { "collectBeads", "moveToTower", "turnInQuest" },
      name = "Bring Mizgog his beads",
    },
  },
  stepDefs = {
    climbUpF1 = {
      id = "climbUpF1",
      dialog = { "Up" },
      highlights = {
        { coords = { 3103, 3159, 1 }, kind = "object", name = "FAI_WIZTOWER_SPIRALSTAIRS_MIDDLE" },
      },
      requires = {
        { id = "BLACK_BEAD", name = "Black bead" },
        { id = "WHITE_BEAD", name = "White bead" },
        { id = "RED_BEAD", name = "Red bead" },
        { id = "YELLOW_BEAD", name = "Yellow bead" },
      },
      text = "Head to the Wizards' Tower and climb up the staircase with the required beads.",
    },
    collectBeads = {
      id = "collectBeads",
      requires = {
        { id = "BLACK_BEAD", name = "Black bead" },
        { id = "WHITE_BEAD", name = "White bead" },
        { id = "RED_BEAD", name = "Red bead" },
        { id = "YELLOW_BEAD", name = "Yellow bead" },
      },
      text = "Collect a bead from each imp at the Water, Fire, Earth and Air ruins around the world.",
    },
    moveToTower = {
      id = "moveToTower",
      highlights = {
        { coords = { 3103, 3159, 0 }, kind = "object", name = "FAI_WIZTOWER_SPIRALSTAIRS" },
      },
      requires = {
        { id = "BLACK_BEAD", name = "Black bead" },
        { id = "WHITE_BEAD", name = "White bead" },
        { id = "RED_BEAD", name = "Red bead" },
        { id = "YELLOW_BEAD", name = "Yellow bead" },
      },
      substeps = {
        { id = "climbUpF1" },
      },
      text = "Head to the Wizards' Tower and climb up the staircase with the required beads.",
    },
    turnInQuest = {
      id = "turnInQuest",
      dialog = { "Give me a quest please.", "Yes." },
      highlights = {
        { coords = { 3103, 3163, 2 }, kind = "tile" },
      },
      requires = {
        { id = "BLACK_BEAD", name = "Black bead" },
        { id = "WHITE_BEAD", name = "White bead" },
        { id = "RED_BEAD", name = "Red bead" },
        { id = "YELLOW_BEAD", name = "Yellow bead" },
      },
      text = "Talk to Wizard Mizgog with the required beads to finish the quest.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "turnInQuest",
          when = {
            {
              all = {
                { has = "BLACK_BEAD" },
                { has = "WHITE_BEAD" },
                { has = "RED_BEAD" },
                { has = "YELLOW_BEAD" },
                { box = { 3089, 3146, 3126, 3176, 2 } },
              },
            },
          },
        },
        {
          id = "climbUpF1",
          when = {
            {
              all = {
                { has = "BLACK_BEAD" },
                { has = "WHITE_BEAD" },
                { has = "RED_BEAD" },
                { has = "YELLOW_BEAD" },
                { box = { 3089, 3146, 3126, 3176, 1 } },
              },
            },
          },
        },
        {
          id = "moveToTower",
          when = {
            {
              all = {
                { has = "BLACK_BEAD" },
                { has = "WHITE_BEAD" },
                { has = "RED_BEAD" },
                { has = "YELLOW_BEAD" },
              },
            },
          },
        },
        { id = "collectBeads", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "turnInQuest",
          when = {
            {
              all = {
                { has = "BLACK_BEAD" },
                { has = "WHITE_BEAD" },
                { has = "RED_BEAD" },
                { has = "YELLOW_BEAD" },
                { box = { 3089, 3146, 3126, 3176, 2 } },
              },
            },
          },
        },
        {
          id = "climbUpF1",
          when = {
            {
              all = {
                { has = "BLACK_BEAD" },
                { has = "WHITE_BEAD" },
                { has = "RED_BEAD" },
                { has = "YELLOW_BEAD" },
                { box = { 3089, 3146, 3126, 3176, 1 } },
              },
            },
          },
        },
        {
          id = "moveToTower",
          when = {
            {
              all = {
                { has = "BLACK_BEAD" },
                { has = "WHITE_BEAD" },
                { has = "RED_BEAD" },
                { has = "YELLOW_BEAD" },
              },
            },
          },
        },
        { id = "collectBeads", when = {} },
      },
      trackerValue = 1,
    },
  },
  spec = "1.0",
}
