return {
  id = "fairytale_i",
  title = "Fairytale I",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "FAIRYTALE_MULTI" },
  requirements = {
    quests = {
      { title = "Lost City" },
      { title = "Nature Spirit" },
    },
  },
  itemsRequired = {
    { id = 5329, name = "Secateurs" },
    { id = 952, name = "Spade" },
    { id = 552, name = "Ghostspeak amulet" },
    { id = 772, name = "Dramen or lunar staff" },
    { id = 7408, name = "Draynor skull" },
  },
  recommended = {
    items = {
      { id = "POH_TABLET_VARROCKTELEPORT", name = "Varrock teleport" },
      { id = "POH_TABLET_FALADORTELEPORT", name = "Falador teleport" },
      { id = "POH_TABLET_LUMBRIDGETELEPORT", name = "Lumbridge teleport" },
      { name = "Teleport to Morytania" },
      { name = "Food", quantity = -1 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "3500 Farming XP", "2000 Attack XP", "1000 Magic XP", "1 x Magic Secateurs" },
  },
  sections = {
    { steps = { "topStep", "talkToFarmers", "talkToMartinAgain" }, name = "Investigating" },
    {
      requirements = {
        { id = 772, name = "Dramen or lunar staff" },
      },
      steps = { "enterZanaris", "talkToGodfather", "talkToNuff", "talkToZandar" },
      name = "Unnatural events",
    },
    {
      requirements = {
        { id = 7408, name = "Draynor skull or a spade to get it" },
      },
      steps = { "getSkull", "talkToMortifer" },
      name = "Finding a cure",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 5329, name = "Secateurs" },
        { id = -1, name = "3 items Mortifer told you to get", quantity = -1 },
      },
      steps = { "enterGrotto", "talkToSpirit" },
      name = "Enchanting secateurs",
    },
    {
      requirements = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 7409, name = "Magic secateurs" },
        { name = "Food", quantity = -1 },
      },
      steps = { "enterZanarisForFight", "enterTanglefootRoom", "killTanglefoot", "talkToGodfatherToFinish" },
      name = "Defeat the Tanglefoot",
    },
  },
  stepDefs = {
    climbTowerF0ToF1 = {
      id = "climbTowerF0ToF1",
      highlights = {
        { coords = { 2908, 3335, 0 }, kind = "object", name = "FAI_DARKWIZTOWER_SPIRALSTAIRS" },
      },
      requires = {
        { id = 7411, name = "Symptoms list" },
      },
      text = "Talk to Zandar in the Dark Wizards' Tower west of Falador.",
    },
    climbTowerF1ToF2 = {
      id = "climbTowerF1ToF2",
      dialog = { "Climb up" },
      highlights = {
        { coords = { 2908, 3335, 1 }, kind = "object", name = "FAI_DARKWIZTOWER_SPIRALSTAIRS_MIDDLE" },
      },
      requires = {
        { id = 7411, name = "Symptoms list" },
      },
      text = "Talk to Zandar in the Dark Wizards' Tower west of Falador.",
    },
    enterGrotto = {
      id = "enterGrotto",
      highlights = {
        { coords = { 3440, 3337, 0 }, kind = "object", name = "GROTTO_DOOR_DRUIDICSPIRIT" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 5329, name = "Secateurs" },
        { id = -1, name = "3 items Mortifer told you to get", quantity = -1 },
      },
      text = "Get the items Mortifer tells you to get, and enter the Grotto in the south of Mort Myre.",
    },
    enterTanglefootRoom = {
      id = "enterTanglefootRoom",
      highlights = {
        { coords = { 2399, 4379, 0 }, kind = "object", name = "FAIRY_WALLS_MULTI" },
      },
      requires = {
        { id = 7409, name = "Magic secateurs" },
        { name = "Food", quantity = -1 },
      },
      text = "Enter the tanglefoot lair in the south of Zanaris, near the cosmic altar.",
    },
    enterZanaris = {
      id = "enterZanaris",
      highlights = {
        { coords = { 3202, 3169, 0 }, kind = "object", name = "ZANARISDOOR" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
      },
      text = "Travel to Zanaris.",
    },
    enterZanarisForEnd = {
      id = "enterZanarisForEnd",
      highlights = {
        { coords = { 3202, 3169, 0 }, kind = "object", name = "ZANARISDOOR" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 7410, name = "Queen's secateurs" },
      },
      text = "Talk to the Fairy Godfather in Zanaris to finish the quest.",
    },
    enterZanarisForFight = {
      id = "enterZanarisForFight",
      highlights = {
        { coords = { 3202, 3169, 0 }, kind = "object", name = "ZANARISDOOR" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 7409, name = "Magic secateurs" },
      },
      text = "Travel to Zanaris, ready to fight the Tanglefoot.",
    },
    getSkull = {
      id = "getSkull",
      highlights = {
        { coords = { 3106, 3383, 0 }, kind = "tile" },
      },
      text = "Dig for a skull in the north of Draynor Manor.",
    },
    killTanglefoot = {
      id = "killTanglefoot",
      highlights = {
        { coords = { 2375, 4385, 0 }, kind = "npc", name = "FAIRY_TANGLEFOOT" },
      },
      requires = {
        { id = 7409, name = "Magic secateurs" },
      },
      text = "Kill the large Tanglefoot with the Magic Secateurs. You can flinch it on a corner.",
    },
    talkToFarmers = {
      id = "talkToFarmers",
      dialog = { "Are you a member of the Group of Advanced Gardeners?" },
      highlights = {
        { kind = "npc", name = "ELSTAN" },
        { kind = "npc", name = "FARMING_GARDENER_SPIRIT_TREE_1" },
        { kind = "npc", name = "FARMING_GARDENER_TREE_2" },
        { kind = "npc", name = "FARMING_GARDENER_BUSH_1" },
        { kind = "npc", name = "FARMING_GARDENER_TREE_4" },
        { kind = "npc", name = "FARMING_GARDENER_TREE_3" },
      },
      info = {
        "If you don't already have one, a secateurs can be purchased from Sarah in South Falador Farm",
        "Frizzy in Port Sarim.",
        "Elstan north west of Draynor.",
        "Heskel in Falador Park.",
        "Treznor south of Varrock Castle.",
        "Dreven south of Varrock, next to the Champions' Guild.",
      },
      substeps = {
        { id = "talkToMartinAgain" },
      },
      text = "Talk to 5 farmers, then return to Martin in Draynor Village. The recommended 5 are:",
    },
    talkToGodfather = {
      id = "talkToGodfather",
      dialog = { "Where's the Fairy Queen?" },
      highlights = {
        { coords = { 2447, 4430, 0 }, kind = "npc", name = "FAIRY_GODFATHER2" },
      },
      text = "Talk to the Fairy Godfather in the Throne Room.",
    },
    talkToGodfatherToFinish = {
      id = "talkToGodfatherToFinish",
      highlights = {
        { coords = { 2447, 4430, 0 }, kind = "npc", name = "FAIRY_GODFATHER2" },
      },
      requires = {
        { id = 7410, name = "Queen's secateurs" },
      },
      substeps = {
        { id = "enterZanarisForEnd" },
      },
      text = "Talk to the Fairy Godfather to finish the quest.",
    },
    talkToMartinAgain = {
      id = "talkToMartinAgain",
      dialog = { "Ask about the quest." },
      highlights = {
        { coords = { 3078, 3256, 0 }, kind = "npc", name = "MARTIN_THE_MASTER_FARMER" },
      },
      text = "Return to Martin in the Draynor Market.",
    },
    talkToMortifer = {
      id = "talkToMortifer",
      dialog = { "I need help with fighting a Tanglefoot.", "I was asking you about fighting a Tanglefoot..." },
      highlights = {
        { coords = { 3001, 3266, 0 }, kind = "npc", name = "ELEMENTAL_WIZARD_BOSS" },
      },
      requires = {
        { id = 7408, name = "Draynor skull" },
      },
      text = "Talk to Malignius Mortifer west of Port Sarim.",
    },
    talkToNuff = {
      id = "talkToNuff",
      highlights = {
        { coords = { 2386, 4472, 0 }, kind = "npc", name = "FAIRY_NUFF2" },
      },
      text = "Talk to Fairy Nuff in north west Zanaris.",
    },
    talkToSpirit = {
      id = "talkToSpirit",
      highlights = {
        { coords = { 3441, 9738, 1 }, kind = "npc", name = "FILLIMAN_TARLOCK_NS" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 5329, name = "Secateurs" },
        { id = -1, name = "3 items Mortifer told you to get", quantity = -1 },
      },
      text = "Talk to the Nature Spirit.",
    },
    talkToZandar = {
      id = "talkToZandar",
      highlights = {
        { coords = { 2907, 3335, 2 }, kind = "npc", name = "ZANDAR_HORFYRE" },
      },
      requires = {
        { id = 7411, name = "Symptoms list" },
      },
      substeps = {
        { id = "climbTowerF1ToF2" },
        { id = "climbTowerF0ToF1" },
      },
      text = "Talk to Zandar in the Dark Wizards' Tower west of Falador.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Ask about the quest.", "Anything I can help with?", "Now that I think about it, you're right!" },
      highlights = {
        { coords = { 3078, 3256, 0 }, kind = "npc", name = "MARTIN_THE_MASTER_FARMER" },
      },
      text = "Talk to Martin in the Draynor Market.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToMartinAgain",
          when = {
            {
              any = {
                { widget = { "back and talk to martin" } },
                { dialog = "Right, well thanks for your input." },
                { dialog = "I don't think the crops ARE failing" },
              },
              once = true,
            },
          },
        },
        { id = "talkToFarmers", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToGodfather",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "enterZanaris", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToNuff",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "enterZanaris", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToZandar",
          when = {
            { box = { 2900, 3324, 2914, 3341, 2 } },
          },
        },
        {
          id = "climbTowerF1ToF2",
          when = {
            { box = { 2900, 3324, 2914, 3341, 1 } },
          },
        },
        { id = "climbTowerF0ToF1", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "talkToMortifer",
          when = {
            { has = 7408 },
          },
        },
        { id = "getSkull", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "talkToSpirit",
          when = {
            { box = { 3435, 9733, 3448, 9746, 1 } },
          },
        },
        { id = "enterGrotto", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          requires = {
            { id = 7410, name = "Queen's secateurs" },
          },
          text = "Pick up the queen's secateurs.",
          when = {
            { npc = 7410 },
          },
        },
        {
          id = "killTanglefoot",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2368, 4353, 2402, 4399, 0 } },
              },
            },
          },
        },
        {
          id = "enterTanglefootRoom",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "enterZanarisForFight", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "talkToGodfatherToFinish",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "enterZanarisForEnd", when = {} },
      },
      trackerValue = 80,
    },
  },
  spec = "1.0",
}
