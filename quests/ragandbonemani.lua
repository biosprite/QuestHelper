return {
  id = "rag_and_bone_man_i",
  title = "Rag And Bone Man I",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "RAG_QUEST" },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 8 },
    { id = 1931, name = "Pot", quantity = 8 },
    { id = 1511, name = "Logs", quantity = 8 },
    { id = 590, name = "Tinderbox" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
      { id = 14753, name = "Varrock teleport" },
      { id = 14756, name = "Lumbridge teleport" },
      { id = 14806, name = "Digsite pendant" },
      { name = "Draynor teleport" },
      { id = 84762, name = "Karamja teleport" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "500 Cooking XP", "500 Prayer XP" },
  },
  sections = {
    { steps = { "talkToOddOldMan" }, name = "Starting out" },
    {
      recommended = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = {
        "killGiantRat",
        "killUnicorn",
        "killBear",
        "killRam",
        "killGoblin",
        "killFrog",
        "killMonkey",
        "killBat",
        "pickupBone",
      },
      name = "Collecting bones",
    },
    {
      steps = { "talkToFortunato", "makePotOfVinegar", "useBonesOnVinegar" },
      name = "Preparing the bones",
    },
    {
      steps = { "placeLogs", "useBoneOnBoiler", "lightLogs", "waitForCooking", "removePot", "repeatSteps" },
      name = "Cleaning the bones",
    },
    { steps = { "giveBones" }, name = "Handing the bones in" },
  },
  shared = {
    collectBonesSteps = {
      rules = {
        {
          id = "pickupBone",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { text = "Unknown state.", when = {} },
      },
    },
    cookingSteps = {
      rules = {
        {
          id = "removePot",
          when = {
            { eq = 4, varbit = "RAG_BOILER" },
          },
        },
        {
          id = "waitForCooking",
          when = {
            { gte = 3, varbit = "RAG_BOILER" },
          },
        },
        {
          id = "lightLogs",
          when = {
            { gte = 2, varbit = "RAG_BOILER" },
          },
        },
        {
          id = "useBoneOnBoiler",
          when = {
            { gte = 1, varbit = "RAG_BOILER" },
          },
        },
        { id = "placeLogs", when = {} },
      },
    },
    preparingBonesSteps = {
      rules = {
        {
          id = "useBonesOnVinegar",
          when = {
            { has = 7811, quantity = 8 },
          },
        },
        {
          id = "makePotOfVinegar",
          when = {
            { eq = 1, varbit = "RAG_WINE" },
          },
        },
        { id = "talkToFortunato", when = {} },
      },
    },
  },
  stepDefs = {
    giveBones = {
      id = "giveBones",
      highlights = {
        { coords = { 3362, 3502, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "talkToFinish" },
      },
      text = "Give the Odd Old Man the bones.",
    },
    killBat = {
      id = "killBat",
      highlights = {
        { coords = { 2858, 9572, 0 }, kind = "npc", name = "SMALL_BAT" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 2857, 3169, 0 }, kind = "object", name = "VOLCANO_ENTRANCE" },
          },
          text = "Kill a giant bat in the Karamja Volcano Dungeon.",
        },
      },
      text = "Kill a giant bat in the Karamja Volcano Dungeon.",
    },
    killBear = {
      id = "killBear",
      highlights = {
        { coords = { 3295, 3354, 0 }, kind = "npc", name = "DARKBEAR" },
      },
      text = "Kill the bear south east of Varrock.",
    },
    killFrog = {
      id = "killFrog",
      highlights = {
        { coords = { 3216, 3182, 0 }, kind = "tile" },
      },
      text = "Kill a big frog in the Lumbridge Swamp.",
    },
    killGiantRat = {
      id = "killGiantRat",
      highlights = {
        { coords = { 3289, 3373, 0 }, kind = "npc", name = "GIANTRAT" },
        { kind = "npc", name = "GIANTRAT2" },
        { kind = "npc", name = "GIANTRAT3" },
        { kind = "npc", name = "GIANTRAT_GREY" },
        { kind = "npc", name = "GIANTRAT_GREY2" },
        { kind = "npc", name = "GIANTRAT_GREY3" },
        { kind = "npc", name = "GIANTRAT1" },
        { kind = "npc", name = "GIANTRAT1_2" },
        { kind = "npc", name = "GIANTRAT1_3" },
      },
      text = "Kill a giant rat south east of Varrock.",
    },
    killGoblin = {
      id = "killGoblin",
      highlights = {
        { coords = { 3252, 3251, 0 }, kind = "npc", name = "GOBLIN_RED_SOLDIER_2" },
        { kind = "npc", name = "GOBLIN_UNARMED_MELEE_1" },
        { kind = "npc", name = "GOBLIN_UNARMED_MELEE_2" },
        { kind = "npc", name = "GOBLIN_UNARMED_MELEE_3" },
        { kind = "npc", name = "GOBLIN_UNARMED_MELEE_4" },
        { kind = "npc", name = "GOBLIN_UNARMED_MELEE_5" },
        { kind = "npc", name = "GOBLIN_UNARMED_MELEE_6" },
        { kind = "npc", name = "GOBLIN_UNARMED_MELEE_7" },
        { kind = "npc", name = "GOBLIN_UNARMED_MELEE_8" },
      },
      text = "Kill a goblin east of Lumbridge.",
    },
    killMonkey = {
      id = "killMonkey",
      highlights = {
        { coords = { 2886, 3167, 0 }, kind = "npc", name = "MONKEY" },
      },
      text = "Kill a monkey on Karamja.",
    },
    killRam = {
      id = "killRam",
      highlights = {
        { coords = { 3253, 3350, 0 }, kind = "tile" },
      },
      text = "Kill a ram south of Varrock.",
    },
    killUnicorn = {
      id = "killUnicorn",
      highlights = {
        { coords = { 3285, 3351, 0 }, kind = "npc", name = "UNICORN" },
      },
      text = "Kill the unicorn south east of Varrock.",
    },
    lightLogs = {
      id = "lightLogs",
      highlights = {
        { coords = { 3360, 3505, 0 }, kind = "object", name = "RAG_MULTI_POTBOILER" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Light the logs under the pot-boiler.",
    },
    makePotOfVinegar = {
      id = "makePotOfVinegar",
      requires = {
        { id = 7810, name = "Jug of vinegar", quantity = 8 },
        { id = 1931, name = "Pot", quantity = 8 },
      },
      text = "Use the vinegar on pots for 8 pots of vinegar.",
    },
    pickupBone = { id = "pickupBone", text = "Pickup the bone." },
    placeLogs = {
      id = "placeLogs",
      highlights = {
        { coords = { 3360, 3505, 0 }, kind = "object", name = "RAG_MULTI_POTBOILER" },
        { id = 1511, kind = "item" },
      },
      requires = {
        { id = 1511, name = "Logs" },
      },
      text = "Place logs under the pot-boiler near the Odd Old Man. If you've already polished all the bones, hand them in to the Odd Old Man.",
    },
    removePot = {
      id = "removePot",
      highlights = {
        { coords = { 3360, 3505, 0 }, kind = "object", name = "RAG_MULTI_POTBOILER" },
      },
      text = "Take the pot from the pot-boiler.",
    },
    repeatSteps = { id = "repeatSteps", text = "Repeat the steps until all the bones are cleaned." },
    talkToFinish = {
      id = "talkToFinish",
      highlights = {
        { coords = { 3362, 3502, 0 }, kind = "tile" },
      },
      text = "Talk to the Odd Old Man to finish.",
    },
    talkToFortunato = {
      id = "talkToFortunato",
      highlights = {
        { coords = { 3085, 3251, 0 }, kind = "npc", name = "RAG_WINE_MERCHANT" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 8 },
      },
      text = "Talk to Fortunato in Draynor Village, and then buy 8 jugs of vinegar from him.",
    },
    talkToOddOldMan = {
      id = "talkToOddOldMan",
      dialog = { "Anything I can do to help?", "Yes." },
      highlights = {
        { coords = { 3362, 3502, 0 }, kind = "tile" },
      },
      text = "Talk to the Odd Old Man east of Varrock.",
    },
    useBoneOnBoiler = {
      id = "useBoneOnBoiler",
      highlights = {
        { coords = { 3360, 3505, 0 }, kind = "object", name = "RAG_MULTI_POTBOILER" },
      },
      text = "Add a bone to the pot boiler.",
    },
    useBonesOnVinegar = {
      id = "useBonesOnVinegar",
      requires = {
        { id = 7811, name = "Pot of vinegar" },
      },
      text = "Use the bones on the pots of vinegar.",
    },
    waitForCooking = {
      id = "waitForCooking",
      text = "Wait for the bones to be cleaned. You can hop worlds to make this happen instantly.",
    },
  },
  steps = {
    { id = "talkToOddOldMan", trackerValue = 0 },
    { id = "talkToOddOldMan", trackerValue = 1 },
    {
      rules = {
        {
          id = "giveBones",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          ["goto"] = "cookingSteps",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          ["goto"] = "preparingBonesSteps",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "collectBonesSteps", when = {} },
      },
      trackerValue = 2,
    },
    { id = "talkToFinish", trackerValue = 3 },
  },
  spec = "1.0",
}
