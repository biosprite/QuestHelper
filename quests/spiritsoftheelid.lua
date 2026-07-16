return {
  id = "spirits_of_the_elid",
  title = "Spirits Of The Elid",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ELID_MAIN" },
  requirements = {
    skills = {
      { boostable = true, level = 33, skill = "Magic" },
      { boostable = true, level = 37, skill = "Ranged" },
      { boostable = true, level = 37, skill = "Mining" },
      { boostable = true, level = 37, skill = "Thieving" },
    },
  },
  itemsRequired = {
    { id = 556, name = "Air Rune" },
    { id = 563, name = "Law Rune" },
    { id = 1733, name = "Needle" },
    { id = 1734, name = "Thread", quantity = 2 },
    { id = -1, name = "Crush Weapon Style" },
    { id = -1, name = "Stab Weapon Style" },
    { id = -1, name = "Slash Weapon Style" },
    { name = "Light source" },
    { id = 946, name = "Knife" },
    { id = 954, name = "Rope" },
    {
      name = "Any Pickaxe",
      oneOf = {
        { id = 1265, name = "Bronze pickaxe" },
        { id = 1267, name = "Iron pickaxe" },
        { id = 45467, name = "Steel pickaxe" },
        { id = 45494, name = "Mithril pickaxe" },
        { id = 45521, name = "Adamant pickaxe" },
        { id = 45548, name = "Rune pickaxe" },
        { id = 15259, name = "Dragon pickaxe" },
        { id = 32646, name = "Crystal pickaxe" },
        { id = 29522, name = "Imcando pickaxe" },
        { id = 14107, name = "Sacred clay pickaxe" },
        { id = 14099, name = "Volatile clay pickaxe" },
      },
    },
    { name = "Any bow" },
    { name = "Arrows for bow" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat Gear" },
      { id = 1831, name = "Waterskins", quantity = -1 },
      { id = 9083, name = "Necklace of Passage" },
      { id = -1, name = "Spear or Hasta for the 3 weapon styles" },
      { id = 995, name = "Coins for magic carpet", quantity = -1 },
      { name = "Food", quantity = -1 },
    },
  },
  enemies = {
    { name = "Black Golem, Grey Golem, White Golem (Level 75)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "8000 Prayer XP", "1000 Thieving XP", "1000 Magic XP", "Access to Nardah's Fountain and Shrine" },
  },
  sections = {
    {
      requirements = {
        { id = 556, name = "Air Rune" },
        { id = 563, name = "Law Rune" },
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread", quantity = 2 },
      },
      steps = { "speakToAwusah", "speakToGhaslor", "openCupboard", "useNeedleTornRobes", "telegrabKey" },
      name = "Starting Off",
    },
    {
      requirements = {
        { id = 6792, name = "Ancestral Key" },
        { id = 6786, name = "Robe of Elidinis (top)" },
        { id = 6787, name = "Robe of Elidinis (bottom)" },
        { id = 954, name = "Rope" },
        {
          name = "Any Pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { name = "Any bow" },
        { name = "Arrows for bow" },
        { id = -1, name = "Crush Weapon Style" },
        { id = -1, name = "Stab Weapon Style" },
        { id = -1, name = "Slash Weapon Style" },
      },
      steps = {
        "enterCave",
        "useAncestralKey",
        "openStabDoor",
        "clearChannel",
        "openSlashDoor",
        "clearChannel2",
        "openCrushDoor",
        "clearChannel3",
        "openFarNorthDoor",
        "speakToSpirits",
      },
      name = "The Golems",
    },
    {
      requirements = {
        { id = 946, name = "Knife" },
        { id = 954, name = "Rope" },
        { name = "Light source" },
      },
      steps = {
        "speakToAwusah2",
        "takeShoes",
        "cutShoes",
        "enterCrevice",
        "talkToGenie",
        "talkToGenieAgain",
        "useStatuette",
      },
      name = "The Genie",
    },
  },
  stepDefs = {
    clearChannel = {
      id = "clearChannel",
      highlights = {
        { coords = { 3365, 9538, 0 }, kind = "object", name = "ELID_WATER_CHANNEL_SPIKETRAP" },
      },
      text = "Clear the Water Channel then leave the room.",
    },
    clearChannel2 = {
      id = "clearChannel2",
      highlights = {
        { coords = { 3378, 9547, 0 }, kind = "object", name = "ELID_WATER_CHANNEL_BLOCKED_ROCKS" },
      },
      requires = {
        { name = "Any Pickaxe" },
      },
      text = "Clear the Water Channel then leave the room.",
    },
    clearChannel3 = {
      id = "clearChannel3",
      highlights = {
        { coords = { 3376, 9557, 0 }, kind = "npc", name = "ELID_RANGING_TARGET" },
      },
      requires = {
        { name = "Any bow" },
        { name = "Arrows for bow" },
      },
      text = "Clear the Water Channel by shooting the target then leave the room.",
    },
    cutShoes = {
      id = "cutShoes",
      requires = {
        { id = 946, name = "Knife" },
        { name = "Shoes" },
      },
      text = "Use a knife on the shoes to cut out the sole.",
    },
    enterCave = {
      id = "enterCave",
      highlights = {
        { coords = { 3370, 3132, 0 }, kind = "object", name = "DESERT_WATER_CAVE_ROOT" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use the rope on the root to enter the cave north-west of Nardah where the river turns into a waterfall.",
    },
    enterCrevice = {
      id = "enterCrevice",
      highlights = {
        { coords = { 3373, 2905, 0 }, kind = "object", name = "ELID_CREVICE_CLICKZONE" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
        { name = "Light source" },
      },
      text = "Enter the crevice to the west of Nardah.",
    },
    leaveAwusah = {
      id = "leaveAwusah",
      highlights = {
        { coords = { 3431, 2915, 0 }, kind = "tile" },
      },
      text = "Leave Awusah's home.",
    },
    openCrushDoor = {
      id = "openCrushDoor",
      highlights = {
        { coords = { 3372, 9556, 0 }, kind = "object", name = "ELID_BLACKGOLEM_DOOR" },
      },
      requires = {
        { id = -1, name = "Crush Weapon Style" },
      },
      substeps = {
        { id = "openCrushDoorAfterGolem" },
      },
      text = "Open the door to the north-east and fight the Black Golem (level-75). You can only damage the Golem with the crush attack style.",
    },
    openCrushDoorAfterGolem = {
      id = "openCrushDoorAfterGolem",
      highlights = {
        { coords = { 3372, 9556, 0 }, kind = "object", name = "ELID_BLACKGOLEM_DOOR" },
      },
      text = "Open the north-eastern door again.",
    },
    openCupboard = {
      id = "openCupboard",
      highlights = {
        { coords = { 3420, 2930, 0 }, kind = "object", name = "ELID_CUPBOARD_CLOSED_WITHROBES" },
        { kind = "object", name = "ELID_CUPBOARD_OPEN_WITHROBES" },
      },
      text = "Open and search the cupboard in the north-west corner of the house that is north of the fountain.",
    },
    openFarNorthDoor = {
      id = "openFarNorthDoor",
      highlights = {
        { coords = { 3354, 9558, 0 }, kind = "object", name = "ELID_UNDERGROUND_LAKE_DOOR" },
      },
      text = "Open the door to the north near the lake.",
    },
    openSlashDoor = {
      id = "openSlashDoor",
      highlights = {
        { coords = { 3374, 9547, 0 }, kind = "object", name = "ELID_GREYGOLEM_DOOR" },
      },
      requires = {
        { id = -1, name = "Slash Weapon Style" },
      },
      substeps = {
        { id = "openSlashDoorAfterGolem" },
      },
      text = "Open the door to the east and fight the Grey Golem (level-75). You can only damage the Golem with the slash attack style.",
    },
    openSlashDoorAfterGolem = {
      id = "openSlashDoorAfterGolem",
      highlights = {
        { coords = { 3374, 9547, 0 }, kind = "object", name = "ELID_GREYGOLEM_DOOR" },
      },
      text = "Open the eastern door again.",
    },
    openStabDoor = {
      id = "openStabDoor",
      highlights = {
        { coords = { 3365, 9542, 0 }, kind = "object", name = "ELID_WHITEGOLEM_DOOR" },
      },
      requires = {
        { id = -1, name = "Stab Weapon Style" },
      },
      substeps = {
        { id = "openStabDoorAfterGolem" },
      },
      text = "Open the door to the south and fight the White Golem (level-75). You can only damage the Golem with the stab attack style.",
    },
    openStabDoorAfterGolem = {
      id = "openStabDoorAfterGolem",
      highlights = {
        { coords = { 3365, 9542, 0 }, kind = "object", name = "ELID_WHITEGOLEM_DOOR" },
      },
      text = "Open the southern door again.",
    },
    speakToAwusah = {
      id = "speakToAwusah",
      dialog = {
        "I am an adventurer in search of quests.",
        "Any idea how you got this curse?",
        "Yes.",
        "Ok I will have a look around and see what I can do.",
      },
      highlights = {
        { coords = { 3443, 2915, 0 }, kind = "npc", name = "ELID_MAYOR" },
      },
      text = "Speak to Awusah the Mayor in Nardah.",
    },
    speakToAwusah2 = {
      id = "speakToAwusah2",
      highlights = {
        { coords = { 3443, 2915, 0 }, kind = "npc", name = "ELID_MAYOR" },
      },
      text = "Return to Nardah and speak to Awusah the Mayor.",
    },
    speakToGhaslor = {
      id = "speakToGhaslor",
      dialog = { "I am trying to find out the cause of this town's curse.", "River spirits, what are they?" },
      highlights = {
        { coords = { 3441, 2932, 0 }, kind = "npc", name = "ELID_GHASLOR" },
      },
      text = "Speak to Ghaslor the Elder, just north of Awusah.",
    },
    speakToSpirits = {
      id = "speakToSpirits",
      dialog = { "I come as an emissary from the people of Nardah.", "Is there anything they can do to get their fountain working again?" },
      highlights = {
        { coords = { 3364, 9589, 0 }, kind = "npc", name = "ELID_WATERSPIRIT" },
        { kind = "npc", name = "ELID_WATERSPIRIT_SITTING" },
        { kind = "npc", name = "ELID_WATERSPIRIT_MALE" },
      },
      text = "Talk to the Water Spirits on the north side of the lake.",
    },
    takeShoes = {
      id = "takeShoes",
      highlights = {
        { coords = { 3439, 2913, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Shoes" },
      },
      substeps = {
        { id = "leaveAwusah" },
      },
      text = "Take the shoes near the doorway then leave Awusah's house.",
    },
    talkToGenie = {
      id = "talkToGenie",
      dialog = { "I'm after a statue that was thrown down here.", "Maybe I can make a deal for it?", "Ok I agree to the deal." },
      highlights = {
        { coords = { 3371, 9320, 0 }, kind = "npc", name = "ELID_GENIE" },
      },
      text = "Talk to the Genie in the Crevice.",
    },
    talkToGenieAgain = {
      id = "talkToGenieAgain",
      highlights = {
        { coords = { 3371, 9320, 0 }, kind = "npc", name = "ELID_GENIE" },
      },
      requires = {
        { id = 6791, name = "Sole" },
      },
      text = "Talk to the Genie again with the sole.",
    },
    telegrabKey = {
      id = "telegrabKey",
      highlights = {
        { coords = { 3432, 2929, 0 }, kind = "object", name = "ELID_WOODEN_TABLE" },
      },
      requires = {
        { id = 556, name = "Air Rune" },
        { id = 563, name = "Law Rune" },
      },
      text = "Cast the Telekinetic Grab spell on the ancestral key on the table.",
    },
    useAncestralKey = {
      id = "useAncestralKey",
      highlights = {
        { coords = { 3353, 9544, 0 }, kind = "object", name = "ELID_UNDERGROUND_ROBE_DOOR" },
        { kind = "object", name = "ELID_UNDERGROUND_ROBE_DOOR_MIRROR" },
        { id = 6792, kind = "item" },
      },
      requires = {
        { id = 6792, name = "Ancestral Key" },
        { id = 6786, name = "Robe of Elidinis (top)" },
        { id = 6787, name = "Robe of Elidinis (bottom)" },
      },
      text = "Equip the Robes of Elidinis and use the ancestral key on the door.",
    },
    useNeedleTornRobes = {
      id = "useNeedleTornRobes",
      requires = {
        { id = 1733, name = "Needle" },
        { name = "Torn Robe (bottom)" },
      },
      substeps = {
        { id = "useNeedleTornRobesTop" },
      },
      text = "Use the needle and thread on the torn robes (both top and bottom).",
    },
    useNeedleTornRobesTop = {
      id = "useNeedleTornRobesTop",
      requires = {
        { id = 1733, name = "Needle" },
        { name = "Torn Robe (top)" },
      },
      text = "Use the needle and thread on the torn robes (both top and bottom).",
    },
    useStatuette = {
      id = "useStatuette",
      highlights = {
        { coords = { 3427, 2930, 0 }, kind = "object", name = "ELID_STATUETTE_MULTILOC" },
      },
      requires = {
        { name = "Statuette" },
      },
      text = "Return to Nardah and use the statuette on the statuette plinth in the northern house.",
    },
  },
  steps = {
    { id = "speakToAwusah", trackerValue = 0 },
    { id = "speakToGhaslor", trackerValue = 10 },
    {
      rules = {
        {
          id = "enterCave",
          when = {
            {
              all = {
                { has = 6786 },
                { has = 6787 },
                { has = 6792 },
              },
            },
          },
        },
        {
          id = "telegrabKey",
          when = {
            {
              all = {
                { has = 6786 },
                { has = 6787 },
              },
            },
          },
        },
        {
          id = "useNeedleTornRobesTop",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 6786 },
                  },
                },
                { has = 6787 },
              },
            },
          },
        },
        {
          id = "useNeedleTornRobes",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 6786 },
                  },
                },
              },
            },
          },
        },
        { id = "openCupboard", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "useAncestralKey",
          when = {
            { box = { 3343, 9532, 3356, 9544, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "openFarNorthDoor",
          when = {
            {
              all = {
                { box = { 3336, 9532, 3384, 9600, 0 } },
                { eq = 1, varbit = "ELID_RANGINGCHANNEL" },
              },
            },
          },
        },
        {
          id = "clearChannel3",
          when = {
            {
              all = {
                { box = { 3336, 9532, 3384, 9600, 0 } },
                { box = { 3372, 9553, 3380, 9561, 0 } },
              },
            },
          },
        },
        {
          id = "openCrushDoorAfterGolem",
          when = {
            {
              all = {
                { box = { 3336, 9532, 3384, 9600, 0 } },
                { eq = 1, varbit = "ELID_BLACKGOLEM" },
              },
            },
          },
        },
        {
          id = "openCrushDoor",
          when = {
            {
              all = {
                { box = { 3336, 9532, 3384, 9600, 0 } },
                { eq = 1, varbit = "ELID_MININGCHANNEL" },
              },
            },
          },
        },
        {
          id = "clearChannel2",
          when = {
            {
              all = {
                { box = { 3336, 9532, 3384, 9600, 0 } },
                { box = { 3374, 9543, 3381, 9550, 0 } },
              },
            },
          },
        },
        {
          id = "openSlashDoorAfterGolem",
          when = {
            {
              all = {
                { box = { 3336, 9532, 3384, 9600, 0 } },
                { eq = 1, varbit = "ELID_GREYGOLEM" },
              },
            },
          },
        },
        {
          id = "openSlashDoor",
          when = {
            {
              all = {
                { box = { 3336, 9532, 3384, 9600, 0 } },
                { eq = 1, varbit = "ELID_THIEVINGCHANNEL" },
              },
            },
          },
        },
        {
          id = "clearChannel",
          when = {
            {
              all = {
                { box = { 3336, 9532, 3384, 9600, 0 } },
                { box = { 3360, 9535, 3369, 9542, 0 } },
              },
            },
          },
        },
        {
          id = "openStabDoorAfterGolem",
          when = {
            {
              all = {
                { box = { 3336, 9532, 3384, 9600, 0 } },
                { eq = 1, varbit = "ELID_WHITEGOLEM" },
              },
            },
          },
        },
        {
          id = "openStabDoor",
          when = {
            { box = { 3336, 9532, 3384, 9600, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 27,
    },
    {
      rules = {
        {
          id = "speakToSpirits",
          when = {
            { box = { 3336, 9532, 3384, 9600, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 30,
    },
    { id = "speakToAwusah2", trackerValue = 35 },
    {
      rules = {
        {
          id = "talkToGenie",
          when = {
            { box = { 3362, 9298, 3380, 9329, 0 } },
          },
        },
        {
          id = "enterCrevice",
          when = {
            { has = 6791 },
          },
        },
        {
          id = "cutShoes",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3387, 2885, 3435, 2949, 0 } },
              },
            },
          },
        },
        {
          id = "leaveAwusah",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "takeShoes", when = {} },
      },
      trackerValue = 40,
    },
    { id = "talkToGenieAgain", trackerValue = 50 },
    { id = "useStatuette", trackerValue = 55 },
  },
  spec = "1.0",
}
