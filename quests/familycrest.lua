return {
  id = "family_crest",
  title = "Family Crest",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "CRESTQUEST" },
  requirements = {
    skills = {
      { boostable = true, level = 40, skill = "Mining" },
      { boostable = true, level = 40, skill = "Smithing" },
      { boostable = true, level = 59, skill = "Magic" },
      { boostable = true, level = 40, skill = "Crafting" },
    },
  },
  recommended = {
    items = {
      { id = 14753, name = "Varrock Teleports", quantity = 2 },
      { id = 14763, name = "Camelot/Catherby Teleport" },
      { id = 14759, name = "Falador Teleport" },
      { id = 14768, name = "Ardougne Teleport" },
      { id = 2566, name = "Al-Kharid Teleport", quantity = 2 },
      { name = "Teleport to the Dwarven Mine (Combat Bracelet [3], Skills Necklace [2])" },
    },
  },
  enemies = {
    { name = "Chronozon (level 170, in the Wilderness)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "1 x A pair of Steel Gauntlets" },
  },
  sections = {
    { steps = { "talkToDimintheis" }, name = "Starting off" },
    {
      requirements = {
        { id = 315, name = "Shrimps" },
        { id = 329, name = "Salmon" },
        { id = 361, name = "Tuna" },
        { id = 365, name = "Bass" },
        { id = 373, name = "Swordfish" },
      },
      steps = { "talkToCaleb", "talkToCalebWithFish", "talkToCalebOnceMore" },
      name = "Caleb's piece",
    },
    {
      requirements = {
        {
          name = "Any pickaxe",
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
        { id = 1603, name = "Ruby", quantity = 2 },
        { id = 1597, name = "Necklace mould" },
        { id = 1592, name = "Ring mould" },
      },
      steps = {
        "talkToGemTrader",
        "talkToMan",
        "talkToBoot",
        "enterWitchavenDungeon",
        "pullNorthLever",
        "pullSouthRoomLever",
        "pullNorthLeverAgain",
        "pullNorthRoomLever",
        "pullNorthLever3",
        "pullSouthRoomLever2",
        "mineGold",
        "smeltGold",
        "makeNecklace",
        "makeRing",
        "returnToMan",
      },
      name = "Avan's piece",
    },
    {
      requirements = {
        { id = -1, name = "Runes for casting each of the 4 blast spells", quantity = -1 },
        { id = 179, name = "At least one dose of antipoison or superantipoison" },
      },
      steps = { "goUpToJohnathon", "giveJohnathonAntipoison", "killChronizon" },
      name = "Johnathon's piece",
    },
    { steps = { "repairCrest", "returnCrest" }, name = "Return the crest" },
  },
  stepDefs = {
    enterDwarvenMine = {
      id = "enterDwarvenMine",
      highlights = {
        { coords = { 3019, 3450, 0 }, kind = "object", name = "FAI_DWARF_TRAPDOOR_DOWN" },
      },
      text = "Talk to Boot in the south western Dwarven Mines.",
    },
    enterWitchavenDungeon = {
      id = "enterWitchavenDungeon",
      highlights = {
        { coords = { 2696, 3283, 0 }, kind = "object", name = "SLUG2_RUIN_ENTRANCE" },
      },
      text = "Enter the old ruin entrance west of Witchaven.",
    },
    giveJohnathonAntipoison = {
      id = "giveJohnathonAntipoison",
      highlights = {
        { coords = { 3277, 3504, 1 }, kind = "npc", name = "JOHNATHON_FITZHARMON" },
      },
      requires = {
        { id = 179, name = "At least one dose of antipoison or superantipoison" },
      },
      text = "Give Johnathon some antipoison.",
    },
    goDownToChronizon = {
      id = "goDownToChronizon",
      highlights = {
        { coords = { 3097, 3468, 0 }, kind = "object", name = "TRAPDOOR_OPEN" },
        { kind = "object", name = "TRAPDOOR" },
      },
      requires = {
        { id = -1, name = "Runes for casting each of the 4 blast spells", quantity = -1 },
      },
      text = "Enter the Edgeville Wilderness Dungeon, ready to kill Chronozon. Other players will be able to attack you.",
    },
    goUpToJohnathon = {
      id = "goUpToJohnathon",
      highlights = {
        { coords = { 3286, 3494, 0 }, kind = "object", name = "FAI_VARROCK_STAIRS_TALLER" },
      },
      requires = {
        { id = 179, name = "At least one dose of antipoison or superantipoison" },
      },
      substeps = {
        { id = "talkToJohnathon" },
      },
      text = "Go upstairs in the Jolly Boar Inn north east of Varrock and talk to Johnathon.",
    },
    killChronizon = {
      id = "killChronizon",
      highlights = {
        { coords = { 3087, 9936, 0 }, kind = "npc", name = "CHRONOZON" },
      },
      requires = {
        { id = -1, name = "Runes for casting each of the 4 blast spells", quantity = -1 },
      },
      substeps = {
        { id = "goDownToChronizon" },
        { id = "pickUpCrest3" },
      },
      text = "Kill Chronozon in the south west corner of the Edgeville Wilderness Dungeon. You need to hit him at least once with all 4 elemental blast spell.",
    },
    makeNecklace = {
      id = "makeNecklace",
      highlights = {
        { kind = "object", name = "FAI_FALADOR_FURNACE" },
      },
      requires = {
        { id = 2365, name = "'perfect' gold bar" },
        { id = 1603, name = "Ruby" },
        { id = 1597, name = "Necklace mould" },
      },
      text = "Make a perfect ruby necklace at a furnace. Make sure to only craft one.",
    },
    makeRing = {
      id = "makeRing",
      highlights = {
        { kind = "object", name = "FAI_FALADOR_FURNACE" },
      },
      requires = {
        { id = 2365, name = "'perfect' gold bar" },
        { id = 1603, name = "Ruby" },
        { id = 1592, name = "Ring mould" },
      },
      text = "Make a perfect ruby ring at a furnace. Make sure to only craft one.",
    },
    mineGold = {
      id = "mineGold",
      highlights = {
        { coords = { 2732, 9680, 0 }, kind = "object", name = "GOLDROCK2" },
      },
      requires = {
        { name = "Any pickaxe" },
        { id = 446, name = "'perfect' gold ore", quantity = 2 },
      },
      text = "Mine 2 perfect gold in the east room.",
    },
    pickUpCrest3 = {
      id = "pickUpCrest3",
      requires = {
        { name = "Crest part" },
      },
      text = "Pick up the crest part.",
    },
    pullNorthLever = {
      id = "pullNorthLever",
      highlights = {
        { coords = { 2722, 9710, 0 }, kind = "object", name = "LEVERG" },
      },
      text = "Follow the path around, and pull the lever on the wall in the north east corner.",
    },
    pullNorthLever3 = {
      id = "pullNorthLever3",
      highlights = {
        { coords = { 2722, 9710, 0 }, kind = "object", name = "LEVERG" },
      },
      text = "Pull the north wall lever again.",
    },
    pullNorthLeverAgain = {
      id = "pullNorthLeverAgain",
      highlights = {
        { coords = { 2722, 9710, 0 }, kind = "object", name = "LEVERG2" },
      },
      text = "Pull the north wall lever again.",
    },
    pullNorthRoomLever = {
      id = "pullNorthRoomLever",
      highlights = {
        { coords = { 2722, 9718, 0 }, kind = "object", name = "LEVERI" },
      },
      text = "Pull the lever in the north room up.",
    },
    pullSouthRoomLever = {
      id = "pullSouthRoomLever",
      highlights = {
        { coords = { 2724, 9669, 0 }, kind = "object", name = "LEVERH" },
      },
      text = "Pull the lever in the south room up.",
    },
    pullSouthRoomLever2 = {
      id = "pullSouthRoomLever2",
      highlights = {
        { coords = { 2724, 9669, 0 }, kind = "object", name = "LEVERH2" },
      },
      text = "Pull the lever in the south room down.",
    },
    repairCrest = {
      id = "repairCrest",
      requires = {
        { name = "Crest part" },
        { name = "Crest part" },
        { name = "Crest part" },
      },
      text = "Combine the 3 crest parts together.",
    },
    returnCrest = {
      id = "returnCrest",
      highlights = {
        { coords = { 3280, 3402, 0 }, kind = "npc", name = "DIMINTHEIS" },
      },
      requires = {
        { id = 116, name = "Family crest" },
      },
      text = "Return the family crest to Dimintheis in south east Varrock.",
    },
    returnToMan = {
      id = "returnToMan",
      highlights = {
        { coords = { 3295, 3275, 0 }, kind = "tile" },
      },
      requires = {
        { id = 773, name = "'perfect' ring" },
        { id = 774, name = "'perfect' necklace" },
      },
      text = "Return to the man south of the Al Kharid mine.",
    },
    smeltGold = {
      id = "smeltGold",
      highlights = {
        { coords = { 3273, 3186, 0 }, kind = "object", name = "FAI_FALADOR_FURNACE" },
        { id = 444, kind = "item" },
      },
      requires = {
        { id = 446, name = "'perfect' gold ore", quantity = 2 },
      },
      text = "Smelt the perfect gold ore into bars.",
    },
    talkToBoot = {
      id = "talkToBoot",
      dialog = { "Hello. I'm in search of very high quality gold." },
      highlights = {
        { coords = { 2984, 9810, 0 }, kind = "npc", name = "BOOT_THE_DWARF" },
      },
      substeps = {
        { id = "enterDwarvenMine" },
      },
      text = "Talk to Boot in the south western Dwarven Mines.",
    },
    talkToCaleb = {
      id = "talkToCaleb",
      dialog = { "Are you Caleb Fitzharmon?", "So can I have your bit?", "Ok, I will get those." },
      highlights = {
        { coords = { 2819, 3452, 0 }, kind = "npc", name = "CALEB_FITZHARMON" },
      },
      text = "Talk to Caleb in Gertrude's house west of Varrock.",
    },
    talkToCalebOnceMore = {
      id = "talkToCalebOnceMore",
      dialog = { "Uh.. what happened to the rest of the crest?" },
      highlights = {
        { coords = { 2819, 3452, 0 }, kind = "npc", name = "CALEB_FITZHARMON" },
      },
      text = "Talk to Caleb in Catherby once more.",
    },
    talkToCalebWithFish = {
      id = "talkToCalebWithFish",
      highlights = {
        { coords = { 2819, 3452, 0 }, kind = "npc", name = "CALEB_FITZHARMON" },
      },
      requires = {
        { id = 315, name = "Shrimps" },
        { id = 329, name = "Salmon" },
        { id = 361, name = "Tuna" },
        { id = 365, name = "Bass" },
        { id = 373, name = "Swordfish" },
      },
      text = "Talk to Caleb again with the required fish.",
    },
    talkToDimintheis = {
      id = "talkToDimintheis",
      dialog = { "Why would a nobleman live in a dump like this?", "So where is this crest?", "Ok, I will help you." },
      highlights = {
        { coords = { 3280, 3402, 0 }, kind = "npc", name = "DIMINTHEIS" },
      },
      text = "Talk to Dimintheis in south east Varrock.",
    },
    talkToGemTrader = {
      id = "talkToGemTrader",
      dialog = { "I'm in search of a man named Avan Fitzharmon." },
      highlights = {
        { coords = { 3286, 3211, 0 }, kind = "npc", name = "GEM_TRADER" },
      },
      text = "Talk to the Gem Trader in Al Kharid.",
    },
    talkToJohnathon = {
      id = "talkToJohnathon",
      highlights = {
        { coords = { 3277, 3504, 1 }, kind = "npc", name = "JOHNATHON_FITZHARMON" },
      },
      requires = {
        { id = 179, name = "At least one dose of antipoison or superantipoison" },
      },
      text = "Talk to Johnathon.",
    },
    talkToMan = {
      id = "talkToMan",
      dialog = { "I'm looking for a man named Avan Fitzharmon." },
      highlights = {
        { coords = { 3295, 3275, 0 }, kind = "tile" },
      },
      text = "Talk to the man south of the Al Kharid mine.",
    },
  },
  steps = {
    { id = "talkToDimintheis", trackerValue = 0 },
    { id = "talkToCaleb", trackerValue = 1 },
    { id = "talkToCalebWithFish", trackerValue = 2 },
    { id = "talkToCalebOnceMore", trackerValue = 3 },
    { id = "talkToGemTrader", trackerValue = 4 },
    { id = "talkToMan", trackerValue = 5 },
    {
      rules = {
        {
          id = "talkToBoot",
          when = {
            { box = { 2960, 9696, 3062, 9854, 0 } },
          },
        },
        { id = "enterDwarvenMine", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "returnToMan",
          when = {
            {
              all = {
                { has = 774 },
                { has = 773 },
              },
            },
          },
        },
        {
          id = "makeRing",
          when = {
            { has = 774 },
          },
        },
        {
          id = "smeltGold",
          when = {
            {
              all = {
                { has = 446 },
                { has = 2365 },
              },
            },
          },
        },
        {
          id = "makeNecklace",
          when = {
            { has = 2365 },
          },
        },
        {
          id = "smeltGold",
          when = {
            { has = 446, quantity = 2 },
          },
        },
        {
          id = "mineGold",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pullSouthRoomLever2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pullNorthLever3",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pullNorthRoomLever",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pullNorthLeverAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pullSouthRoomLever",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pullNorthLever",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          highlights = {
            { coords = { 2721, 9700, 0 }, kind = "tile" },
          },
          text = "Follow the dungeon around to the east.",
          when = {
            { box = { 2691, 9665, 2749, 9720, 0 } },
          },
        },
        { id = "enterWitchavenDungeon", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "talkToJohnathon",
          when = {
            { box = { 3271, 3485, 3288, 3511, 1 } },
          },
        },
        { id = "goUpToJohnathon", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "giveJohnathonAntipoison",
          when = {
            { box = { 3271, 3485, 3288, 3511, 1 } },
          },
        },
        { id = "goUpToJohnathon", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "returnCrest",
          when = {
            { has = 116 },
          },
        },
        {
          id = "repairCrest",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pickUpCrest3",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killChronizon",
          when = {
            { box = { 3073, 9820, 3287, 10000, 0 } },
          },
        },
        { id = "goDownToChronizon", when = {} },
      },
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
