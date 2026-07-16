return {
  id = "the_grand_tree",
  title = "The Grand Tree",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "GRANDTREE" },
  itemsRequired = {
    {
      id = 995,
      name = "Coins to enter the Stronghold if you didn't help Femi previously",
      quantity = 1000,
    },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear. Safespotting is possible.", quantity = -1 },
      { name = "Food", quantity = -1 },
      { id = 143, name = "Prayer potions", quantity = -1 },
      { name = "Energy restoration", quantity = -1 },
      { name = "Access to Fairy Rings" },
      { id = 9083, name = "Transport to the Grand Tree" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "5 Quest Points",
      "18400 Attack XP",
      "7900 Agility XP",
      "2150 Magic XP",
      "Ability to use the Spirit Tree in the Tree Gnome Stronghold.",
    },
  },
  sections = {
    { steps = { "talkToKingNarnode" }, name = "Getting started" },
    {
      requirements = {
        { name = "Bark Sample" },
        { name = "Translation Book" },
      },
      steps = { "climbUpToHazelmere", "talkToHazelmere" },
      name = "Hazelmere",
    },
    {
      steps = {
        "bringScrollToKingNarnode",
        "climbUpToGlough",
        "talkToGlough",
        "talkToKingNarnodeAfterGlough",
        "goTalkToCharlie",
        "goFindGloughJournal",
        "goConfrontGlough",
        "talkToCharlieFromCell",
        "talkToKingNarnodeBeforeEscape",
        "escapeByGlider",
      },
      name = "Investigation",
    },
    {
      requirements = {
        {
          id = 995,
          name = "Coins to enter the Stronghold if you didn't help Femi previously",
          quantity = 1000,
        },
      },
      steps = { "enterTheShipyard", "talkToForeman" },
      name = "Karamja",
    },
    {
      steps = { "goTalkToCharlie3", "goGetAnitaKey", "findInvasionPlans", "takeInvasionPlansToKing", "placeTwigs" },
      name = "Tuzo",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear. Safespotting is possible.", quantity = -1 },
        { name = "Food", quantity = -1 },
        { id = 143, name = "Prayer potions", quantity = -1 },
      },
      steps = { "climbDownTrapDoor", "killBlackDemon", "talkToKingAfterFight", "findDaconiaStone", "giveDaconiaStoneToKingNarnode" },
      name = "Defeat the Black Demon",
    },
  },
  shared = {
    climbToBottomOfGrandTree = {
      rules = {
        {
          highlights = {
            { coords = { 2466, 3495, 3 }, kind = "object", name = "GRAND_TREE_F3_LADDER" },
          },
          text = "",
          when = {
            { box = { 2438, 3478, 2493, 3511, 3 } },
          },
        },
        {
          dialog = { "Climb Down." },
          highlights = {
            { coords = { 2466, 3495, 2 }, kind = "object", name = "GRAND_TREE_F2_LADDER" },
          },
          text = "",
          when = {
            { box = { 2437, 3474, 2493, 3511, 2 } },
          },
        },
        {
          dialog = { "Climb Down." },
          highlights = {
            { coords = { 2466, 3495, 1 }, kind = "object", name = "GRAND_TREE_F1_LADDER" },
          },
          text = "",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2466, 3495, 0 }, kind = "tile" },
          },
          text = "Travel to the Tree Gnome Stronghold.",
          when = {},
        },
      },
    },
    climbToTopOfGrandTree = {
      rules = {
        {
          dialog = { "Climb Up." },
          highlights = {
            { coords = { 2466, 3495, 2 }, kind = "object", name = "GRAND_TREE_F2_LADDER" },
          },
          text = "",
          when = {
            { box = { 2437, 3474, 2493, 3511, 2 } },
          },
        },
        {
          dialog = { "Climb Up." },
          highlights = {
            { coords = { 2466, 3495, 1 }, kind = "object", name = "GRAND_TREE_F1_LADDER" },
          },
          text = "",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2466, 3495, 0 }, kind = "object", name = "GRAND_TREE_F0_LADDER" },
          },
          text = "",
          when = {},
        },
      },
    },
    goConfrontGlough = {
      rules = {
        {
          ["goto"] = "climbToBottomOfGrandTree",
          when = {
            {
              any = {
                { box = { 2437, 3474, 2493, 3511, 1 } },
                { box = { 2437, 3474, 2493, 3511, 2 } },
                { box = { 2438, 3478, 2493, 3511, 3 } },
              },
            },
          },
        },
        {
          highlights = {
            { kind = "npc", name = "GRANDTREE_GLOUGH_VISIBLE" },
          },
          text = "",
          when = {
            { box = { 2474, 3461, 2488, 3466, 1 } },
          },
        },
        { id = "returnToGlough", when = {} },
      },
      text = "Confront Glough about his journal.",
    },
    goGetAnitaKey = {
      rules = {
        {
          dialog = { "I suppose so." },
          text = "",
          when = {
            { box = { 2386, 3512, 2392, 3517, 1 } },
          },
        },
        {
          ["goto"] = "climbToBottomOfGrandTree",
          when = {
            {
              any = {
                { box = { 2437, 3474, 2493, 3511, 1 } },
                { box = { 2437, 3474, 2493, 3511, 2 } },
                { box = { 2438, 3478, 2493, 3511, 3 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2390, 3513, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to Anita in her house west of the Grand Tree.",
    },
    goUpToWatchtower = {
      rules = {
        {
          id = "climbUpToWatchtower",
          when = {
            { box = { 2474, 3461, 2488, 3466, 1 } },
          },
        },
        { id = "climbUpToGloughForWatchtower", when = {} },
      },
    },
    returnToGrandTreeTunnels = {
      rules = {
        {
          id = "climbDownTrapDoorAfterFight",
          when = {
            { box = { 2482, 3459, 2491, 3469, 2 } },
          },
        },
        { ["goto"] = "goUpToWatchtower", when = {} },
      },
    },
  },
  stepDefs = {
    bringScrollToKingNarnode = {
      id = "bringScrollToKingNarnode",
      dialog = {
        "I think so!",
        "None of the above.",
        "A man came to me with the King's seal.",
        "I gave the man Daconia rocks.",
        "And Daconia rocks will kill the tree!",
      },
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      text = "Return to King Narnode in the Grand Tree.",
    },
    climbDownTrapDoor = {
      id = "climbDownTrapDoor",
      highlights = {
        { kind = "object", name = "GRANDTREE_TRAPDOORTOWEROPEN" },
      },
      text = "Go down the trap door. Be prepared for the fight against a Black Demon (level 172).",
    },
    climbDownTrapDoorAfterFight = {
      id = "climbDownTrapDoorAfterFight",
      highlights = {
        { kind = "object", name = "GRANDTREE_TRAPDOORTOWEROPEN" },
      },
      text = "Go down the trap door again.",
    },
    climbUpToGlough = {
      id = "climbUpToGlough",
      highlights = {
        { coords = { 2476, 3463, 0 }, kind = "object", name = "LADDER" },
      },
      text = "Go up to Glough in the Tree Gnome Stronghold.",
    },
    climbUpToGloughAgain = {
      id = "climbUpToGloughAgain",
      highlights = {
        { coords = { 2476, 3463, 0 }, kind = "object", name = "LADDER" },
      },
      text = "Go up to Glough's house again.",
    },
    climbUpToGloughForWatchtower = {
      id = "climbUpToGloughForWatchtower",
      highlights = {
        { coords = { 2476, 3463, 0 }, kind = "object", name = "LADDER" },
      },
      text = "Go up to Glough's house again.",
    },
    climbUpToHazelmere = {
      id = "climbUpToHazelmere",
      highlights = {
        { coords = { 2677, 3087, 0 }, kind = "object", name = "LADDER" },
      },
      requires = {
        { name = "Translation Book" },
        { name = "Bark Sample" },
      },
      text = "Go up to Hazelmere, on the island east of Yanille. Fairy ring CLS or minigame teleport near Yanille.",
    },
    climbUpToWatchtower = {
      id = "climbUpToWatchtower",
      highlights = {
        { kind = "object", name = "GRANDTREE_CLIMBTREE" },
      },
      text = "Climb up the tree to the watchtower in Glough's house.",
    },
    enterTheShipyard = {
      id = "enterTheShipyard",
      dialog = { "Glough sent me.", "Ka.", "Lu.", "Min." },
      highlights = {
        { coords = { 2945, 3041, 0 }, kind = "object", name = "GRANDTREE_FENCEGATE_L" },
      },
      text = "Enter the shipyard on Karamja.",
    },
    escapeByGlider = {
      id = "escapeByGlider",
      dialog = { "Take me to Karamja please!" },
      highlights = {
        { coords = { 2466, 3495, 3 }, kind = "tile" },
      },
      text = "Travel with the glider to escape.",
    },
    findDaconiaStone = {
      id = "findDaconiaStone",
      highlights = {
        { kind = "object", name = "LARGEROOT_GNOME" },
        { kind = "object", name = "LARGEROOT2_GNOME" },
      },
      text = "Search the roots under the Grand Tree until you find the Daconia stone. If you lose the rock, it will be in the same root again.",
    },
    findInvasionPlans = {
      id = "findInvasionPlans",
      highlights = {
        { kind = "object", name = "GRANDTREE_CHESTCLOSED" },
        { id = 788, kind = "item" },
      },
      requires = {
        { id = 788, name = "Glough's key" },
      },
      substeps = {
        { id = "climbUpToGloughAgain" },
      },
      text = "Search the chest in Glough's house.",
    },
    giveDaconiaStoneToKingNarnode = {
      id = "giveDaconiaStoneToKingNarnode",
      highlights = {
        { coords = { 2465, 9895, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      requires = {
        { id = 793, name = "Daconia stone" },
      },
      text = "Give the Daconia stone to King Narnode under the Grand Tree.",
    },
    goFindGloughJournal = {
      id = "goFindGloughJournal",
      rules = {
        {
          ["goto"] = "climbToBottomOfGrandTree",
          when = {
            {
              any = {
                { box = { 2437, 3474, 2493, 3511, 1 } },
                { box = { 2437, 3474, 2493, 3511, 2 } },
                { box = { 2438, 3478, 2493, 3511, 3 } },
              },
            },
          },
        },
        {
          highlights = {
            { kind = "object", name = "GRANDTREE_CUPBOARDCLOSED" },
            { kind = "object", name = "GRANDTREE_CUPBOARDOPEN" },
          },
          text = "",
          when = {
            { box = { 2474, 3461, 2488, 3466, 1 } },
          },
        },
        { id = "returnToGlough", when = {} },
      },
      text = "Return to Glough's house and search the cupboard for Glough's Journal.",
    },
    goTalkToCharlie = {
      id = "goTalkToCharlie",
      rules = {
        {
          id = "talkToCharlie",
          when = {
            { box = { 2438, 3478, 2493, 3511, 3 } },
          },
        },
        { ["goto"] = "climbToTopOfGrandTree", when = {} },
      },
      text = "Talk to Charlie on the top floor of the Grand Tree.",
    },
    goTalkToCharlie3 = {
      id = "goTalkToCharlie3",
      rules = {
        {
          id = "talkToCharlie",
          when = {
            { box = { 2438, 3478, 2493, 3511, 3 } },
          },
        },
        { ["goto"] = "climbToTopOfGrandTree", when = {} },
      },
      text = "Talk to Charlie on the top floor of the Grand Tree.",
    },
    killBlackDemon = {
      id = "killBlackDemon",
      highlights = {
        { kind = "npc", name = "GRANDTREE_BLACKDEMON" },
      },
      text = "Kill the black Demon. You can safespot from where Glough stands.",
    },
    placeTwigs = {
      id = "placeTwigs",
      requires = {
        { id = 789, name = "Twigs (T)" },
        { id = 790, name = "Twigs (U)" },
        { id = 791, name = "Twigs (Z)" },
        { id = 792, name = "Twigs (O)" },
      },
      substeps = {
        { id = "climbUpToGloughForWatchtower" },
        { id = "climbUpToWatchtower" },
        { id = "placeTwigsT" },
        { id = "placeTwigsU" },
        { id = "placeTwigsZ" },
        { id = "placeTwigsO" },
      },
      text = "Place the twigs to spell 'TUZO' in the watchtower in Glough's house. Return to King Narnode if you lost any.",
    },
    placeTwigsO = {
      id = "placeTwigsO",
      highlights = {
        { kind = "object", name = "GRANDTREE_PILLARO" },
        { id = 792, kind = "item" },
      },
      requires = {
        { id = 792, name = "Twigs (O)" },
      },
      text = "Place the twigs (O). Return to King Narnode if you lost them.",
    },
    placeTwigsT = {
      id = "placeTwigsT",
      highlights = {
        { kind = "object", name = "GRANDTREE_PILLART" },
        { id = 789, kind = "item" },
      },
      requires = {
        { id = 789, name = "Twigs (T)" },
      },
      text = "Place the twigs (T). Return to King Narnode if you lost them.",
    },
    placeTwigsU = {
      id = "placeTwigsU",
      highlights = {
        { kind = "object", name = "GRANDTREE_PILLARU" },
        { id = 790, kind = "item" },
      },
      requires = {
        { id = 790, name = "Twigs (U)" },
      },
      text = "Place the twigs (U). Return to King Narnode if you lost them.",
    },
    placeTwigsZ = {
      id = "placeTwigsZ",
      highlights = {
        { kind = "object", name = "GRANDTREE_PILLARZ" },
        { id = 791, kind = "item" },
      },
      requires = {
        { id = 791, name = "Twigs (Z)" },
      },
      text = "Place the twigs (Z). Return to King Narnode if you lost them.",
    },
    returnToGlough = {
      id = "returnToGlough",
      highlights = {
        { coords = { 2476, 3463, 0 }, kind = "object", name = "LADDER" },
      },
      text = "",
    },
    takeInvasionPlansToKing = {
      id = "takeInvasionPlansToKing",
      highlights = {
        { coords = { 2465, 3496, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      requires = {
        { id = 794, name = "Invasion plans" },
      },
      text = "Take the invasion plans to King Narnode in the Grand Tree.",
    },
    talkToCharlie = {
      id = "talkToCharlie",
      highlights = {
        { coords = { 2464, 3495, 3 }, kind = "npc", name = "GRANDTREE_CHARLIE" },
      },
      text = "",
    },
    talkToCharlieFromCell = {
      id = "talkToCharlieFromCell",
      highlights = {
        { coords = { 2464, 3495, 3 }, kind = "npc", name = "GRANDTREE_CHARLIE" },
      },
      text = "Talk to Charlie.",
    },
    talkToForeman = {
      id = "talkToForeman",
      dialog = { "Sadly his wife is no longer with us!", "He loves worm holes.", "Anita." },
      highlights = {
        { coords = { 3000, 3044, 0 }, kind = "npc", name = "GRANDTREE_FOREMAN" },
      },
      text = "Get the Lumber order from the Foreman on the southern docks. You can either kill him or talk to him.",
    },
    talkToGlough = {
      id = "talkToGlough",
      highlights = {
        { kind = "npc", name = "GRANDTREE_GLOUGH_VISIBLE" },
      },
      substeps = {
        { id = "climbUpToGlough" },
      },
      text = "Talk to Glough.",
    },
    talkToHazelmere = {
      id = "talkToHazelmere",
      highlights = {
        { kind = "npc", name = "GRANDTREE_HAZELMERE" },
      },
      requires = {
        { name = "Translation Book" },
        { name = "Bark Sample" },
      },
      text = "Talk to Hazelmere.",
    },
    talkToKingAfterFight = {
      id = "talkToKingAfterFight",
      highlights = {
        { coords = { 2465, 9895, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      substeps = {
        { id = "climbDownTrapDoorAfterFight" },
      },
      text = "Talk to King Narnode deeper in the cave.",
    },
    talkToKingNarnode = {
      id = "talkToKingNarnode",
      dialog = { "You seem worried, what's up?", "I'd be happy to help!" },
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      substeps = {
        { id = "talkToKingNarnodeCaves" },
      },
      text = "Talk to King Narnode Shareen in the Grand Tree(Make sure to have two empty inventory slots to start the quest).",
    },
    talkToKingNarnodeAfterGlough = {
      id = "talkToKingNarnodeAfterGlough",
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      text = "Talk to King Narnode again in the Grand Tree.",
    },
    talkToKingNarnodeBeforeEscape = {
      id = "talkToKingNarnodeBeforeEscape",
      highlights = {
        { kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      text = "Talk to King Narnode outside Charlie's cell.",
    },
    talkToKingNarnodeCaves = {
      id = "talkToKingNarnodeCaves",
      dialog = { "I'd be happy to help!" },
      highlights = {
        { coords = { 2465, 9895, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      text = "Talk to King Narnode.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToKingNarnodeCaves",
          when = {
            { box = { 2431, 9856, 2500, 9920, 0 } },
          },
        },
        { id = "talkToKingNarnode", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToHazelmere",
          when = {
            { box = { 2674, 3085, 2680, 3089, 1 } },
          },
        },
        { id = "climbUpToHazelmere", when = {} },
      },
      trackerValue = 10,
    },
    { id = "bringScrollToKingNarnode", trackerValue = 20 },
    {
      rules = {
        {
          id = "talkToGlough",
          when = {
            { box = { 2474, 3461, 2488, 3466, 1 } },
          },
        },
        { id = "climbUpToGlough", when = {} },
      },
      trackerValue = 30,
    },
    { id = "talkToKingNarnodeAfterGlough", trackerValue = 40 },
    {
      id = "goTalkToCharlie",
      rules = {
        {
          id = "talkToCharlie",
          when = {
            { box = { 2438, 3478, 2493, 3511, 3 } },
          },
        },
        { ["goto"] = "climbToTopOfGrandTree", when = {} },
      },
      text = "Talk to Charlie on the top floor of the Grand Tree.",
      trackerValue = 50,
    },
    {
      id = "goFindGloughJournal",
      rules = {
        {
          ["goto"] = "climbToBottomOfGrandTree",
          when = {
            {
              any = {
                { box = { 2437, 3474, 2493, 3511, 1 } },
                { box = { 2437, 3474, 2493, 3511, 2 } },
                { box = { 2438, 3478, 2493, 3511, 3 } },
              },
            },
          },
        },
        {
          highlights = {
            { kind = "object", name = "GRANDTREE_CUPBOARDCLOSED" },
            { kind = "object", name = "GRANDTREE_CUPBOARDOPEN" },
          },
          text = "",
          when = {
            { box = { 2474, 3461, 2488, 3466, 1 } },
          },
        },
        { id = "returnToGlough", when = {} },
      },
      text = "Return to Glough's house and search the cupboard for Glough's Journal.",
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "talkToCharlieFromCell",
          when = {
            { box = { 2464, 3496, 2464, 3496, 3 } },
          },
        },
        {
          id = "talkToKingNarnodeBeforeEscape",
          when = {
            {
              all = {
                { box = { 2438, 3478, 2493, 3511, 3 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { ["goto"] = "goConfrontGlough", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "escapeByGlider",
          when = {
            { box = { 2438, 3478, 2493, 3511, 3 } },
          },
        },
        {
          id = "talkToForeman",
          when = {
            { box = { 2945, 3015, 3007, 3070, 0 } },
          },
        },
        { id = "enterTheShipyard", when = {} },
      },
      trackerValue = 80,
    },
    {
      id = "goTalkToCharlie3",
      rules = {
        {
          id = "talkToCharlie",
          when = {
            { box = { 2438, 3478, 2493, 3511, 3 } },
          },
        },
        { ["goto"] = "climbToTopOfGrandTree", when = {} },
      },
      text = "Talk to Charlie on the top floor of the Grand Tree.",
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "findInvasionPlans",
          when = {
            {
              all = {
                { has = 788 },
                { box = { 2474, 3461, 2488, 3466, 1 } },
              },
            },
          },
        },
        {
          id = "climbUpToGloughAgain",
          when = {
            { has = 788 },
          },
        },
        { ["goto"] = "goGetAnitaKey", when = {} },
      },
      trackerValue = 100,
    },
    { id = "takeInvasionPlansToKing", trackerValue = 110 },
    {
      rules = {
        {
          id = "placeTwigsT",
          when = {
            {
              all = {
                { box = { 2482, 3459, 2491, 3469, 2 } },
                { has = 789 },
              },
            },
          },
        },
        {
          id = "placeTwigsU",
          when = {
            {
              all = {
                { box = { 2482, 3459, 2491, 3469, 2 } },
                { has = 790 },
              },
            },
          },
        },
        {
          id = "placeTwigsZ",
          when = {
            {
              all = {
                { box = { 2482, 3459, 2491, 3469, 2 } },
                { has = 791 },
              },
            },
          },
        },
        {
          id = "placeTwigsO",
          when = {
            {
              all = {
                { box = { 2482, 3459, 2491, 3469, 2 } },
                { has = 792 },
              },
            },
          },
        },
        {
          id = "placeTwigs",
          when = {
            { box = { 2482, 3459, 2491, 3469, 2 } },
          },
        },
        { ["goto"] = "goUpToWatchtower", when = {} },
      },
      trackerValue = 120,
    },
    {
      rules = {
        {
          id = "killBlackDemon",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "climbDownTrapDoor",
          when = {
            { box = { 2482, 3459, 2491, 3469, 2 } },
          },
        },
        { ["goto"] = "goUpToWatchtower", when = {} },
      },
      trackerValue = 130,
    },
    {
      rules = {
        {
          id = "talkToKingAfterFight",
          when = {
            { box = { 2431, 9856, 2500, 9920, 0 } },
          },
        },
        { ["goto"] = "returnToGrandTreeTunnels", when = {} },
      },
      trackerValue = 140,
    },
    {
      rules = {
        {
          id = "giveDaconiaStoneToKingNarnode",
          when = {
            { has = 793 },
          },
        },
        {
          id = "findDaconiaStone",
          when = {
            { box = { 2431, 9856, 2500, 9920, 0 } },
          },
        },
        { ["goto"] = "returnToGrandTreeTunnels", when = {} },
      },
      trackerValue = 150,
    },
  },
  spec = "1.0",
}
