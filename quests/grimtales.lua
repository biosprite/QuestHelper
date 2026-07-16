return {
  id = "grim_tales",
  title = "Grim Tales",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "GRIM_MAIN" },
  requirements = {
    quests = {
      { title = "Witchs House" },
    },
    skills = {
      { boostable = true, level = 45, skill = "Farming" },
      { boostable = true, level = 52, skill = "Herblore" },
      { boostable = true, level = 58, skill = "Thieving" },
      { boostable = true, level = 59, skill = "Agility" },
      { boostable = true, level = 71, skill = "Woodcutting" },
    },
  },
  itemsRequired = {
    { id = 2409, name = "Door key" },
    { id = 95, name = "Tarromin potion (unf)", quantity = 2 },
    { id = 5343, name = "Seed dibber" },
    { name = "Watering can with at least 1 use" },
    {
      name = "Any axe",
      oneOf = {
        { id = 1351, name = "Bronze hatchet" },
        { id = 1349, name = "Iron hatchet" },
        { id = 1353, name = "Steel hatchet" },
        { id = 1361, name = "Black hatchet" },
        { id = 1355, name = "Mithril hatchet" },
        { id = 1357, name = "Adamant hatchet" },
        { id = 1359, name = "Rune hatchet" },
        { id = 6739, name = "Dragon hatchet" },
        { id = 32645, name = "Crystal hatchet" },
        { id = 14108, name = "Sacred clay hatchet" },
        { id = 14100, name = "Volatile clay hatchet" },
        { id = 13661, name = "Inferno adze" },
      },
    },
    { id = -1, name = "Combat gear and food", quantity = -1 },
  },
  enemies = {
    { name = "Glod (level 138)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "10000 Farming XP",
      "15000 Herblore XP",
      "5000 Hitpoints XP",
      "60000 Woodcutting XP",
      "25000 Agility XP",
      "25000 Thieving XP",
      "1 x A Dwarven Helmet",
    },
  },
  sections = {
    { steps = { "talkToSylas" }, name = "Starting off" },
    {
      steps = { "talkToGrimgnash", "stealFeather", "returnFeatherToSylas" },
      name = "Griffin feather",
    },
    {
      requirements = {
        { id = 95, name = "Tarromin potion (unf)", quantity = 2 },
        { id = 2409, name = "Door key" },
        { name = "Food", quantity = -1 },
      },
      steps = {
        "climbWall",
        "talkToDrainPipe",
        "talkToDrainPipeAgain",
        "climbBeard",
        "talkToRupert",
        "climbDownBeard",
        "talkToMiazrqa",
        "enterWitchsHouse",
        "enterWitchBasement",
        "playPiano",
        "searchPiano",
        "makePotions",
        "leaveBasement",
        "drinkPotion",
        "climb1",
        "climb2",
        "climb3",
        "climb4",
        "climb5",
        "takePendant",
        "givePendant",
        "talkToRupertAfterAmulet",
      },
      name = "Rupert's helmet",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear and food", quantity = -1 },
        { name = "Food", quantity = -1 },
        { id = 5343, name = "Seed dibber" },
        { name = "Watering can with at least 1 use" },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        { id = 11204, name = "Shrink-me-quick" },
      },
      steps = {
        "giveHelmetToSylas",
        "plantBean",
        "waterBean",
        "climbBean",
        "killGlod",
        "pickUpGoldenGoblin",
        "giveGoldenGoblinToSylas",
        "usePotionOnBean",
        "chopBean",
        "talkToSylasFinish",
      },
      name = "Golden goblin",
    },
  },
  shared = {
    getHelmet = {
      rules = {
        {
          id = "giveHelmetToSylas",
          when = {
            { has = 11199 },
          },
        },
        {
          id = "talkToRupertAfterAmulet",
          when = {
            { eq = 1, varbit = "GRIM_DWARF_VIS" },
          },
        },
        {
          highlights = {
            { coords = { 2968, 3473, 0 }, kind = "npc", name = "GRIM_MIAZRQA" },
          },
          text = "Talk to Miazrqa.",
          when = {
            {
              all = {
                { eq = 25, varbit = "GRIM_DWARFQUEST" },
              },
            },
          },
        },
        {
          id = "givePendant",
          when = {
            {
              all = {
                { eq = 1, varbit = "GRIM_HAVE_PENDANT" },
              },
            },
          },
        },
        {
          id = "takePendant",
          when = {
            {
              all = {
                { box = { 2276, 5539, 2284, 5556, 3 } },
              },
            },
          },
        },
        {
          id = "climb5",
          when = {
            {
              all = {
                { box = { 2276, 5524, 2283, 5545, 2 } },
              },
            },
          },
        },
        {
          id = "climb4",
          when = {
            {
              all = {
                { box = { 2263, 5513, 2284, 5532, 3 } },
              },
            },
          },
        },
        {
          id = "climb3",
          when = {
            {
              all = {
                { box = { 2263, 5514, 2277, 5520, 2 } },
              },
            },
          },
        },
        {
          id = "climb2",
          when = {
            {
              all = {
                { box = { 2262, 5514, 2284, 5556, 1 } },
              },
            },
          },
        },
        {
          id = "climb1",
          when = {
            {
              all = {
                { box = { 2274, 5521, 2286, 5557, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2268, 5515, 0 }, kind = "object", name = "GRIM_MOUSE_HOLE_WALL_CLIMB_UP" },
          },
          text = "Go back up the nails.",
          when = {
            {
              all = {
                { box = { 2263, 5516, 2276, 5519, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2277, 5551, 2 }, kind = "object", name = "GRIM_MOUSE_HOLE_WALL_CLIMB_DOWN" },
          },
          text = "Go back down the nails.",
          when = {
            {
              all = {
                { box = { 2276, 5549, 2285, 5560, 2 } },
              },
            },
          },
        },
        {
          id = "drinkPotion",
          when = {
            {
              all = {
                { box = { 2901, 3466, 2907, 3476, 0 } },
                { has = 11204 },
              },
            },
          },
        },
        {
          id = "leaveBasement",
          when = {
            {
              all = {
                { box = { 2897, 9870, 2909, 9878, 0 } },
                { has = 11204 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2900, 3473, 0 }, kind = "object", name = "WITCHHOUSEDOOR" },
          },
          requires = {
            { id = 2409, name = "Door key" },
            { id = 11204, name = "Shrink-me-quick" },
          },
          text = "Return to the witch's house with your shrinking potion.",
          when = {
            {
              all = {
                { has = 11204 },
              },
            },
          },
        },
        {
          id = "makePotions",
          when = {
            {
              all = {
                { eq = 1, varbit = "GRIM_HEAD_FOUND" },
              },
            },
          },
        },
        {
          id = "searchPiano",
          when = {
            {
              all = {
                { box = { 2897, 9870, 2909, 9878, 0 } },
                { eq = 1, varbit = "GRIM_PIANO_USED" },
              },
            },
          },
        },
        {
          id = "lowerAAgain",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
                { eq = 8, varbit = "GRIM_PIANOTRACK" },
              },
            },
          },
        },
        {
          id = "lowerG",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
                { eq = 7, varbit = "GRIM_PIANOTRACK" },
              },
            },
          },
        },
        {
          id = "lowerE",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
                { eq = 6, varbit = "GRIM_PIANOTRACK" },
              },
            },
          },
        },
        {
          id = "lowerA",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
                { eq = 5, varbit = "GRIM_PIANOTRACK" },
              },
            },
          },
        },
        {
          id = "upperC",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
                { eq = 4, varbit = "GRIM_PIANOTRACK" },
              },
            },
          },
        },
        {
          id = "upperD",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
                { eq = 3, varbit = "GRIM_PIANOTRACK" },
              },
            },
          },
        },
        {
          id = "upperEAgain",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
                { eq = 2, varbit = "GRIM_PIANOTRACK" },
              },
            },
          },
        },
        {
          id = "upperF",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
                { eq = 1, varbit = "GRIM_PIANOTRACK" },
              },
            },
          },
        },
        {
          id = "upperE",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
              },
            },
          },
        },
        {
          id = "playPiano",
          when = {
            {
              all = {
                { box = { 2897, 9870, 2909, 9878, 0 } },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
              },
            },
          },
        },
        {
          id = "enterWitchBasement",
          when = {
            {
              all = {
                { box = { 2901, 3466, 2907, 3476, 0 } },
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
              },
            },
          },
        },
        {
          id = "enterWitchsHouse",
          when = {
            {
              all = {
                { gte = 20, varbit = "GRIM_DWARFQUEST" },
              },
            },
          },
        },
        {
          id = "climbDownBeard",
          when = {
            {
              all = {
                { box = { 2966, 3465, 2972, 3473, 2 } },
                { gte = 15, varbit = "GRIM_DWARFQUEST" },
              },
            },
          },
        },
        {
          id = "talkToMiazrqa",
          when = {
            {
              all = {
                { gte = 15, varbit = "GRIM_DWARFQUEST" },
              },
            },
          },
        },
        {
          id = "talkToRupert",
          when = {
            {
              all = {
                { box = { 2966, 3465, 2972, 3473, 2 } },
              },
            },
          },
        },
        {
          id = "climbBeard",
          when = {
            {
              all = {
                { box = { 2966, 3460, 2970, 3464, 0 } },
                { gte = 10, varbit = "GRIM_DWARFQUEST" },
              },
            },
          },
        },
        {
          id = "talkToDrainPipeAgain",
          when = {
            {
              all = {
                { gte = 5, varbit = "GRIM_DWARFQUEST" },
                { box = { 2966, 3460, 2970, 3464, 0 } },
              },
            },
          },
        },
        {
          id = "talkToDrainPipe",
          when = {
            {
              all = {
                { box = { 2966, 3460, 2970, 3464, 0 } },
              },
            },
          },
        },
        { id = "climbWall", when = {} },
      },
    },
  },
  stepDefs = {
    chopBean = {
      id = "chopBean",
      highlights = {
        { coords = { 2922, 3425, 0 }, kind = "object", name = "GRIM_BEANSTALK_MULTI" },
      },
      requires = {
        { name = "Any axe" },
      },
      text = "Chop down the bean stalk.",
    },
    climb1 = {
      id = "climb1",
      highlights = {
        { coords = { 2282, 5543, 0 }, kind = "object", name = "GRIM_MOUSE_HOLE_WALL_CLIMB_UP" },
      },
      text = "Climb the nails in the north east of the room",
    },
    climb2 = {
      id = "climb2",
      highlights = {
        { coords = { 2268, 5520, 1 }, kind = "object", name = "GRIM_MOUSE_HOLE_WALL_CLIMB_UP" },
      },
      text = "Climb up the nails in the south west of the room.",
    },
    climb3 = {
      id = "climb3",
      highlights = {
        { coords = { 2270, 5515, 2 }, kind = "object", name = "GRIM_MOUSE_HOLE_WALL_CLIMB_UP" },
      },
      text = "Climb the nails in the south of the room.",
    },
    climb4 = {
      id = "climb4",
      highlights = {
        { coords = { 2283, 5530, 3 }, kind = "object", name = "GRIM_MOUSE_HOLE_WALL_CLIMB_DOWN" },
      },
      text = "Climb down the nails in the north east of the room.",
    },
    climb5 = {
      id = "climb5",
      highlights = {
        { coords = { 2284, 5542, 2 }, kind = "object", name = "GRIM_MOUSE_HOLE_WALL_CLIMB_UP" },
      },
      text = "Climb down the nails in the north east of the room.",
    },
    climbBean = {
      id = "climbBean",
      highlights = {
        { coords = { 2922, 3425, 0 }, kind = "object", name = "GRIM_BEANSTALK_MULTI" },
      },
      requires = {
        { id = -1, name = "Combat gear and food", quantity = -1 },
      },
      text = "Climb the bean stalk, ready to fight Glod.",
    },
    climbBeard = {
      id = "climbBeard",
      highlights = {
        { coords = { 2968, 3464, 0 }, kind = "object", name = "GRIM_WATCHTOWER_BEARD_BOTTOM_MULTI" },
      },
      text = "Climb the beard.",
    },
    climbDownBeard = {
      id = "climbDownBeard",
      highlights = {
        { coords = { 2968, 3467, 2 }, kind = "object", name = "GRIM_WATCHTOWER_SOUTH_WINDOW_MULTI" },
      },
      text = "Climb down the beard.",
    },
    climbWall = {
      id = "climbWall",
      highlights = {
        { coords = { 2971, 3462, 0 }, kind = "object", name = "GRIM_WATCHTOWER_COURTYARD_WALL_JUMP" },
      },
      text = "Climb over the crumbling wall of the tower south east of Goblin Village.",
    },
    drinkPotion = {
      id = "drinkPotion",
      highlights = {
        { coords = { 2903, 3466, 0 }, kind = "tile" },
      },
      requires = {
        { id = 11204, name = "Shrink-me-quick" },
      },
      text = "Stand in the south room and drink the shrink-me-quick potion.",
    },
    enterWitchBasement = {
      id = "enterWitchBasement",
      highlights = {
        { coords = { 2907, 3476, 0 }, kind = "object", name = "GRIM_WITCH_LADDER_DOWN" },
      },
      text = "Go down the ladder to the basement.",
    },
    enterWitchsHouse = {
      id = "enterWitchsHouse",
      highlights = {
        { coords = { 2900, 3473, 0 }, kind = "object", name = "WITCHHOUSEDOOR" },
      },
      requires = {
        { id = 2409, name = "Door key" },
      },
      text = "Enter the witch's house.",
    },
    giveGoldenGoblinToSylas = {
      id = "giveGoldenGoblinToSylas",
      highlights = {
        { coords = { 2892, 3454, 0 }, kind = "npc", name = "GRIM_SYLAS" },
      },
      requires = {
        { id = 11210, name = "Golden goblin" },
      },
      text = "Bring the golden goblin to Sylas in Taverley.",
    },
    giveHelmetToSylas = {
      id = "giveHelmetToSylas",
      highlights = {
        { coords = { 2892, 3454, 0 }, kind = "npc", name = "GRIM_SYLAS" },
      },
      requires = {
        { id = 11199, name = "Rupert's helmet" },
      },
      text = "Bring Sylas in Taverley Rupert's helmet.",
    },
    givePendant = {
      id = "givePendant",
      highlights = {
        { coords = { 2968, 3473, 0 }, kind = "npc", name = "GRIM_MIAZRQA" },
      },
      requires = {
        { id = 11197, name = "Miazrqa's pendant" },
      },
      text = "Return the pendant to Miazrqa.",
    },
    killGlod = {
      id = "killGlod",
      highlights = {
        { kind = "npc", name = "GRIM_GLOD" },
      },
      text = "Kill Glod.",
    },
    leaveBasement = {
      id = "leaveBasement",
      highlights = {
        { coords = { 2907, 9876, 0 }, kind = "object", name = "GRIM_WITCH_LADDER_UP" },
      },
      text = "Climb back up the ladder.",
    },
    lowerA = { id = "lowerA", text = "Press lower A." },
    lowerAAgain = { id = "lowerAAgain", text = "Presslower A." },
    lowerE = { id = "lowerE", text = "Press lower E." },
    lowerG = { id = "lowerG", text = "Press lower G." },
    makePotions = {
      id = "makePotions",
      requires = {
        { id = 95, name = "Tarromin potion (unf)" },
        { id = 11205, name = "Shrunk ogleroot" },
      },
      text = "Add the shrunk ogleroot to both your tarromin potion (unf). You'll need the second potion for later in the quest.",
    },
    pickUpGoldenGoblin = {
      id = "pickUpGoldenGoblin",
      requires = {
        { id = 11210, name = "Golden goblin" },
      },
      text = "Pick up the golden goblin.",
    },
    plantBean = {
      id = "plantBean",
      highlights = {
        { coords = { 2922, 3425, 0 }, kind = "object", name = "GRIM_BEANSTALK_MULTI" },
      },
      requires = {
        { name = "Magic beans" },
        { id = 5343, name = "Seed dibber" },
        { name = "Watering can with at least 1 use" },
      },
      text = "Plant the magic beans in the earth mound in south east Taverley",
    },
    playPiano = {
      id = "playPiano",
      highlights = {
        { coords = { 2908, 9870, 0 }, kind = "object", name = "GRIM_GRANDPIANO" },
      },
      substeps = {
        { id = "upperE" },
        { id = "upperF" },
        { id = "upperEAgain" },
        { id = "upperD" },
        { id = "upperC" },
        { id = "lowerA" },
        { id = "lowerE" },
        { id = "lowerG" },
        { id = "lowerAAgain" },
      },
      text = "Play the piano. Press upper E-F-E-D-C, then lower A-E-G-A.",
    },
    returnFeatherToSylas = {
      id = "returnFeatherToSylas",
      highlights = {
        { coords = { 2892, 3454, 0 }, kind = "npc", name = "GRIM_SYLAS" },
      },
      requires = {
        { id = 11196, name = "Griffin feather" },
      },
      text = "Bring Sylas in Taverley a griffin feather.",
    },
    searchPiano = {
      id = "searchPiano",
      highlights = {
        { coords = { 2908, 9870, 0 }, kind = "object", name = "GRIM_GRANDPIANO" },
      },
      text = "Right-click search the piano.",
    },
    stealFeather = {
      id = "stealFeather",
      highlights = {
        { coords = { 2864, 3510, 0 }, kind = "object", name = "GRIM_FEATHER_PILE" },
      },
      text = "Steal a feather from Grimgnash.",
    },
    takePendant = {
      id = "takePendant",
      highlights = {
        { coords = { 2279, 5555, 3 }, kind = "object", name = "GRIM_PENDANT_MULTI" },
      },
      text = "Take the pendant and return to Miazrqa.",
    },
    talkToDrainPipe = {
      id = "talkToDrainPipe",
      highlights = {
        { coords = { 2966, 3465, 0 }, kind = "object", name = "GRIM_WATCHTOWER_03_PIPE" },
      },
      text = "Talk to the drain pipe.",
    },
    talkToDrainPipeAgain = {
      id = "talkToDrainPipeAgain",
      dialog = { "I could try and climb up.", "Is there anything up there that can help?" },
      highlights = {
        { coords = { 2966, 3465, 0 }, kind = "object", name = "GRIM_WATCHTOWER_03_PIPE" },
      },
      text = "Talk to the drain pipe again.",
    },
    talkToGrimgnash = {
      id = "talkToGrimgnash",
      dialog = {
        "I heard you were a great and mighty Griffin!",
        "There once was a graveyard filled with undead.",
        "There lived a skeleton named Skullrot.",
        "Skullrot was insane!",
        "Skullrot hungrily grabbed the gnome's hair.",
        "Started to strangle the poor gnome.",
        "He saw some bones lying in the corner.",
      },
      highlights = {
        { coords = { 2862, 3511, 0 }, kind = "npc", name = "GRIM_GRIMGNASH_AWAKE" },
      },
      text = "Talk to Grimgnash in the north east of White Wolf Mountain.",
    },
    talkToMiazrqa = {
      id = "talkToMiazrqa",
      dialog = {
        "I see there is an embarrassed-looking dwarf...",
        "Your second-cousin, twice removed?",
        "I need a key for the house.",
        "I should be off, I think.",
      },
      highlights = {
        { coords = { 2968, 3473, 0 }, kind = "npc", name = "GRIM_MIAZRQA" },
      },
      text = "Talk to Miazrqa.",
    },
    talkToRupert = {
      id = "talkToRupert",
      highlights = {
        { coords = { 2968, 3467, 2 }, kind = "object", name = "GRIM_WATCHTOWER_SOUTH_WINDOW_MULTI" },
      },
      text = "Talk to Rupert the beard.",
    },
    talkToRupertAfterAmulet = {
      id = "talkToRupertAfterAmulet",
      highlights = {
        { coords = { 2968, 3475, 0 }, kind = "npc", name = "GRIM_RUPERT_VISIBLE" },
      },
      text = "Talk to Rupert the beard to get his helmet.",
    },
    talkToSylas = {
      id = "talkToSylas",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2892, 3454, 0 }, kind = "npc", name = "GRIM_SYLAS" },
      },
      text = "Talk to Sylas in Taverley.",
    },
    talkToSylasAfterGivingItems = {
      id = "talkToSylasAfterGivingItems",
      highlights = {
        { coords = { 2892, 3454, 0 }, kind = "npc", name = "GRIM_SYLAS" },
      },
      text = "Talk to Sylas in Taverley.",
    },
    talkToSylasFinish = {
      id = "talkToSylasFinish",
      highlights = {
        { coords = { 2892, 3454, 0 }, kind = "npc", name = "GRIM_SYLAS" },
      },
      text = "Talk to Sylas in Taverley.",
    },
    upperC = { id = "upperC", text = "Press upper C." },
    upperD = { id = "upperD", text = "Press upper D." },
    upperE = { id = "upperE", text = "Press upper E." },
    upperEAgain = { id = "upperEAgain", text = "Press upper E again." },
    upperF = { id = "upperF", text = "Press upper F." },
    usePotionOnBean = {
      id = "usePotionOnBean",
      highlights = {
        { coords = { 2922, 3425, 0 }, kind = "object", name = "GRIM_BEANSTALK_MULTI" },
        { id = 11204, kind = "item" },
      },
      requires = {
        { id = 11204, name = "Shrink-me-quick" },
        { name = "Any axe" },
      },
      text = "Use a shrink potion on the bean stalk.",
    },
    waterBean = {
      id = "waterBean",
      highlights = {
        { coords = { 2922, 3425, 0 }, kind = "object", name = "GRIM_BEANSTALK_MULTI" },
      },
      requires = {
        { name = "Watering can with at least 1 use" },
      },
      text = "Use your watering can on the magic beans you just planted in the earth mound",
    },
  },
  steps = {
    { id = "talkToSylas", trackerValue = 0 },
    { id = "talkToSylas", trackerValue = 1 },
    { id = "talkToSylas", trackerValue = 2 },
    { id = "talkToSylas", trackerValue = 3 },
    { id = "talkToSylas", trackerValue = 4 },
    {
      rules = {
        {
          ["goto"] = "getHelmet",
          when = {
            { eq = 1, varbit = "GRIM_GIVEN_FEATHER" },
          },
        },
        {
          id = "returnFeatherToSylas",
          when = {
            { has = 11196 },
          },
        },
        {
          id = "stealFeather",
          when = {
            { eq = 1, varbit = "GRIM_GRIFFIN_ASLEEP" },
          },
        },
        { id = "talkToGrimgnash", when = {} },
      },
      trackerValue = 10,
    },
    { id = "talkToSylasAfterGivingItems", trackerValue = 12 },
    { id = "talkToSylasAfterGivingItems", trackerValue = 15 },
    { id = "talkToSylasAfterGivingItems", trackerValue = 16 },
    { id = "talkToSylasAfterGivingItems", trackerValue = 17 },
    { id = "talkToSylasAfterGivingItems", trackerValue = 19 },
    {
      rules = {
        {
          id = "waterBean",
          when = {
            { eq = 1, varbit = "GRIM_STALK_STATE" },
          },
        },
        { id = "plantBean", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "giveGoldenGoblinToSylas",
          when = {
            { has = 11210 },
          },
        },
        {
          id = "pickUpGoldenGoblin",
          when = {
            {
              all = {
                { box = { 2130, 5522, 2156, 5547, 3 } },
                { eq = 1, varbit = "GRIM_GIANT_DEAD" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2922, 3425, 0 }, kind = "object", name = "GRIM_BEANSTALK_MULTI" },
          },
          text = "Climb the bean stalk for another golden goblin.",
          when = {
            { eq = 1, varbit = "GRIM_GIANT_DEAD" },
          },
        },
        {
          id = "killGlod",
          when = {
            { box = { 2130, 5522, 2156, 5547, 3 } },
          },
        },
        { id = "climbBean", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "chopBean",
          when = {
            { eq = 3, varbit = "GRIM_STALK_STATE" },
          },
        },
        { id = "usePotionOnBean", when = {} },
      },
      trackerValue = 40,
    },
    { id = "talkToSylasFinish", trackerValue = 50 },
  },
  spec = "1.0",
}
