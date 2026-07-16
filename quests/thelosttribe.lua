return {
  id = "the_lost_tribe",
  title = "The Lost Tribe",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "LOST_TRIBE" },
  requirements = {
    quests = {
      { title = "Goblin Diplomacy" },
      { title = "Rune Mysteries" },
    },
    skills = {
      { boostable = true, level = 13, skill = "Agility" },
      { boostable = true, level = 13, skill = "Thieving" },
      { boostable = true, level = 17, skill = "Mining" },
    },
  },
  itemsRequired = {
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
    { name = "A light source" },
  },
  recommended = {
    items = {
      { id = 14756, name = "Lumbridge teleports", quantity = 3 },
      { id = 14753, name = "Varrock teleport" },
      { id = 14759, name = "Falador teleport" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "3000 Mining XP",
      "1 x Ring of Life",
      "Access to the Dorgesh-Kaan mine.",
      "Access to Nardok's Bone Weapon Store",
      "2 new goblin emotes.",
    },
  },
  sections = {
    {
      steps = { "topStep", "findGoblinWitnessSteps", "goTalkToDukeAfterHans" },
      name = "Starting off",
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
        { name = "A light source" },
      },
      steps = { "goMineRubble", "enterTunnels", "grabBrooch", "goShowBroochToDuke" },
      name = "Investigating",
    },
    { steps = { "searchBookcase", "readBook", "talkToGenerals" }, name = "Learning about goblins" },
    {
      requirements = {
        { name = "A light source" },
      },
      steps = { "goTravelToMistag", "emoteAtMistag", "goTalkToDukeAfterEmote" },
      name = "Making contact",
    },
    {
      requirements = {
        { name = "A light source" },
      },
      steps = { "goGetKey", "goOpenRobeChest", "goIntoHamLair", "goToDukeWithSilverware", "travelToMakePeace" },
      name = "Resolving tensions",
    },
  },
  shared = {
    enterTunnels = {
      rules = {
        {
          id = "climbThroughHole",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Enter the hole in Lumbridge Castle's basement.",
    },
    goDownToBasement = {
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 3209, 3216, 0 }, kind = "object", name = "QIP_COOK_TRAPDOOR_OPEN" },
          },
          text = "Enter the Lumbridge Castle basement.",
          when = {},
        },
      },
    },
    goGetKey = {
      rules = {
        {
          highlights = {
            { coords = { 3210, 3222, 1 }, kind = "npc", name = "LOST_TRIBE_SIGMUND_THERE" },
          },
          text = "",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Pickpocket Sigmund for a key.",
    },
    goIntoHamLair = {
      rules = {
        {
          highlights = {
            { coords = { 3152, 9645, 0 }, kind = "object", name = "LOST_TRIBE_CRATE" },
          },
          text = "",
          when = {
            { box = { 3140, 9600, 3190, 9655, 0 } },
          },
        },
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3166, 3252, 0 }, kind = "object", name = "HAM_MULTI_TRAPDOOR" },
          },
          text = "",
          when = {},
        },
      },
      text = "Enter the H.A.M lair west of Lumbridge and search a crate in its entrance for the silverware.",
    },
    goOpenRobeChest = {
      rules = {
        {
          highlights = {
            { coords = { 3209, 3217, 1 }, kind = "object", name = "LOST_TRIBE_CHEST" },
          },
          text = "",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Open the chest in the room next to the Duke's room.",
    },
    goShowBroochToDuke = {
      rules = {
        {
          dialog = { "I dug through the rubble..." },
          highlights = {
            { coords = { 3210, 3222, 1 }, kind = "npc", name = "DUKE_OF_LUMBRIDGE" },
          },
          text = "",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Show the brooch to Duke Horacio in Lumbridge Castle.",
    },
    goToDukeWithSilverware = {
      dialog = { "I found the missing silverware in the HAM cave!" },
      rules = {
        {
          id = "talkToDuke",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Take the silverware to Duke Horacio.",
    },
    goToF1Steps = {
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3221, 9618, 0 }, kind = "object", name = "LOST_TRIBE_CAVEWALL_HOLE_WALLDECOR" },
          },
          text = "",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          dialog = { "Can you show me the way out of the mines?" },
          highlights = {
            { coords = { 3205, 3208, 0 }, kind = "object", name = "SPIRALSTAIRS" },
          },
          text = "Go up to the first floor of Lumbridge Castle.",
          when = {},
        },
      },
    },
    goTravelToMistag = {
      rules = {
        {
          id = "climbThroughHole",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Travel through the tunnels under Lumbridge until you reach Mistag.",
    },
  },
  stepDefs = {
    climbThroughHole = {
      id = "climbThroughHole",
      highlights = {
        { coords = { 3219, 9618, 0 }, kind = "object", name = "LOST_TRIBE_CELLAR_WALL" },
      },
      text = "",
    },
    emoteAtMistag = {
      id = "emoteAtMistag",
      highlights = {
        { coords = { 3319, 9615, 0 }, kind = "tile" },
      },
      text = "Perform the Goblin Bow emote next to Mistag and talk to him.",
    },
    findGoblinWitnessSteps = {
      id = "findGoblinWitnessSteps",
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          id = "talkToHans",
          when = {
            { eq = 0, varbit = "LOST_TRIBE_CONTACT" },
          },
        },
        {
          id = "talkToBob",
          when = {
            { eq = 1, varbit = "LOST_TRIBE_CONTACT" },
          },
        },
        {
          dialog = { "Do you know what happened in the castle cellar?" },
          highlights = {
            { kind = "npc", name = "COOK" },
            { kind = "npc", name = "FATHER_AERECK" },
          },
          substeps = {
            { id = "talkToHans" },
            { id = "talkToBob" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Cook, Hans, Father Aereck, and Bob in Lumbridge until one tells you about seeing a goblin.",
    },
    goDownFromF1 = {
      id = "goDownFromF1",
      dialog = { "Climb down the stairs." },
      highlights = {
        { coords = { 3205, 3208, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE" },
      },
      text = "Go down the staircase.",
    },
    goDownFromF2 = {
      id = "goDownFromF2",
      highlights = {
        { coords = { 3205, 3208, 2 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      text = "Go downstairs.",
    },
    goMineRubble = {
      id = "goMineRubble",
      rules = {
        {
          highlights = {
            { coords = { 3219, 9618, 0 }, kind = "object", name = "LOST_TRIBE_CELLAR_WALL" },
          },
          text = "",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Use a pickaxe on the rubble in the Lumbridge Castle basement.",
    },
    goTalkToDukeAfterEmote = {
      id = "goTalkToDukeAfterEmote",
      dialog = { "I've made contact with the cave goblins..." },
      rules = {
        {
          id = "talkToDuke",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Talk to Duke Horacio in Lumbridge Castle. You can fast-travel with Mistag back to Lumbridge.",
    },
    goTalkToDukeAfterHans = {
      id = "goTalkToDukeAfterHans",
      dialog = {
        "Hans says he saw something in the cellar",
        "Bob says he saw something in the cellar",
        "Father Aereck says he saw something in the cellar",
        "The cook says he saw something in the cellar",
      },
      rules = {
        {
          id = "talkToDuke",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Talk to Duke Horacio in Lumbridge Castle.",
    },
    goUpFromBasement = {
      id = "goUpFromBasement",
      highlights = {
        { coords = { 3209, 9616, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      text = "Go up to the surface.",
    },
    grabBrooch = {
      id = "grabBrooch",
      highlights = {
        { coords = { 3230, 9610, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Brooch" },
      },
      text = "Pick up the brooch on the floor.",
    },
    readBook = {
      id = "readBook",
      requires = {
        { id = 5009, name = "Goblin symbol book" },
      },
      text = "Read the entire goblin symbol book.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 3207, 3496, 0 }, kind = "object", name = "LOST_TRIBE_BOOKCASE" },
      },
      text = "Search the north west bookcase in the Varrock Castle Library.",
    },
    talkToBob = {
      id = "talkToBob",
      dialog = { "Do you know what happened in the castle cellar?" },
      highlights = {
        { coords = { 3231, 3203, 0 }, kind = "npc", name = "BOB" },
      },
      text = "Talk to Bob in the south of Lumbridge.",
    },
    talkToDuke = {
      id = "talkToDuke",
      highlights = {
        { coords = { 3210, 3222, 1 }, kind = "npc", name = "DUKE_OF_LUMBRIDGE" },
      },
      text = "",
    },
    talkToGenerals = {
      id = "talkToGenerals",
      dialog = {
        "Have you ever heard of the Dorgeshuun?",
        "It doesn't really matter",
        "Well either way they refused to fight",
        "Well I found a brooch underground...",
        "Well why not show me both greetings?",
      },
      highlights = {
        { coords = { 2957, 3512, 0 }, kind = "npc", name = "GENERAL_WARTFACE_GREEN" },
      },
      text = "Talk to the Goblin Generals in the Goblin Village.",
    },
    talkToHans = {
      id = "talkToHans",
      dialog = { "Do you know what happened in the cellar?" },
      highlights = {
        { coords = { 3222, 3218, 0 }, kind = "npc", name = "HANS" },
      },
      text = "Talk to Hans who is roaming around the castle.",
    },
    topStep = {
      id = "topStep",
      rules = {
        {
          dialog = { "Do you have any quests for me?", "Yes." },
          highlights = {
            { coords = { 3210, 3222, 1 }, kind = "npc", name = "LOST_TRIBE_SIGMUND_THERE" },
          },
          text = "",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Talk to Sigmund in Lumbridge Castle.",
    },
    travelToMakePeace = {
      id = "travelToMakePeace",
      dialog = { "What was I doing again?" },
      rules = {
        {
          highlights = {
            { coords = { 3319, 9615, 0 }, kind = "npc", name = "LOST_TRIBE_MISTAG" },
          },
          text = "",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        {
          dialog = { "Can you show me the way to the mines?" },
          highlights = {
            { coords = { 3230, 9610, 0 }, kind = "npc", name = "LOST_TRIBE_GUIDE" },
          },
          text = "Travel with Kazgar to shortcut to Mistag.",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          id = "climbThroughHole",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Travel through the tunnels until you reach Mistag, and give him the treaty.",
    },
  },
  steps = {
    {
      id = "topStep",
      rules = {
        {
          dialog = { "Do you have any quests for me?", "Yes." },
          highlights = {
            { coords = { 3210, 3222, 1 }, kind = "npc", name = "LOST_TRIBE_SIGMUND_THERE" },
          },
          text = "",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Talk to Sigmund in Lumbridge Castle.",
      trackerValue = 0,
    },
    {
      id = "findGoblinWitnessSteps",
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          id = "talkToHans",
          when = {
            { eq = 0, varbit = "LOST_TRIBE_CONTACT" },
          },
        },
        {
          id = "talkToBob",
          when = {
            { eq = 1, varbit = "LOST_TRIBE_CONTACT" },
          },
        },
        {
          dialog = { "Do you know what happened in the castle cellar?" },
          highlights = {
            { kind = "npc", name = "COOK" },
            { kind = "npc", name = "FATHER_AERECK" },
          },
          substeps = {
            { id = "talkToHans" },
            { id = "talkToBob" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Cook, Hans, Father Aereck, and Bob in Lumbridge until one tells you about seeing a goblin.",
      trackerValue = 1,
    },
    {
      id = "goTalkToDukeAfterHans",
      dialog = {
        "Hans says he saw something in the cellar",
        "Bob says he saw something in the cellar",
        "Father Aereck says he saw something in the cellar",
        "The cook says he saw something in the cellar",
      },
      rules = {
        {
          id = "talkToDuke",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Talk to Duke Horacio in Lumbridge Castle.",
      trackerValue = 2,
    },
    {
      id = "goMineRubble",
      rules = {
        {
          highlights = {
            { coords = { 3219, 9618, 0 }, kind = "object", name = "LOST_TRIBE_CELLAR_WALL" },
          },
          text = "",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Use a pickaxe on the rubble in the Lumbridge Castle basement.",
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "goShowBroochToDuke",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "grabBrooch",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        { ["goto"] = "enterTunnels", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "readBook",
          when = {
            { has = 5009 },
          },
        },
        { id = "searchBookcase", when = {} },
      },
      trackerValue = 5,
    },
    { id = "talkToGenerals", trackerValue = 6 },
    {
      rules = {
        {
          id = "emoteAtMistag",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3319, 9615, 0 }, kind = "tile" },
          },
          text = "Travel through the tunnels. Make sure you follow the marked path, or you'll be dropped into a hole and your light source extinguished!",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        { ["goto"] = "goTravelToMistag", when = {} },
      },
      trackerValue = 7,
    },
    {
      id = "goTalkToDukeAfterEmote",
      dialog = { "I've made contact with the cave goblins..." },
      rules = {
        {
          id = "talkToDuke",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { ["goto"] = "goToF1Steps", when = {} },
      },
      text = "Talk to Duke Horacio in Lumbridge Castle. You can fast-travel with Mistag back to Lumbridge.",
      trackerValue = 8,
    },
    {
      rules = {
        {
          ["goto"] = "goToDukeWithSilverware",
          when = {
            { has = 5011 },
          },
        },
        {
          ["goto"] = "goIntoHamLair",
          when = {
            { gte = 1, varbit = "LOST_TRIBE_HAM" },
          },
        },
        {
          ["goto"] = "goOpenRobeChest",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "goGetKey", when = {} },
      },
      trackerValue = 9,
    },
    {
      id = "travelToMakePeace",
      dialog = { "What was I doing again?" },
      rules = {
        {
          highlights = {
            { coords = { 3319, 9615, 0 }, kind = "npc", name = "LOST_TRIBE_MISTAG" },
          },
          text = "",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        {
          dialog = { "Can you show me the way to the mines?" },
          highlights = {
            { coords = { 3230, 9610, 0 }, kind = "npc", name = "LOST_TRIBE_GUIDE" },
          },
          text = "Travel with Kazgar to shortcut to Mistag.",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          id = "climbThroughHole",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Travel through the tunnels until you reach Mistag, and give him the treaty.",
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
