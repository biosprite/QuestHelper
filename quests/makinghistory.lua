return {
  id = "making_history",
  title = "Making History",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MAKINGHISTORY" },
  requirements = {
    other = {
      { text = "(QuestRequirement — unsupported)" },
    },
    quests = {
      { title = "Priest In Peril" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "3 Quest Points", "1000 Crafting XP", "1000 Prayer XP", "750 x Coins", "1 x An Enchanted Key" },
  },
  sections = {
    { steps = { "talkToJorral" }, name = "Starting off" },
    {
      requirements = {
        { id = 952, name = "Spade" },
      },
      steps = { "talkToSilverMerchant", "dig", "openChest" },
      name = "Find the book",
    },
    { steps = { "talkToBlanin", "talkToDron" }, name = "Fremennik tale" },
    {
      requirements = {
        { id = 1694, name = "Sapphire amulet" },
        { id = 552, name = "Ghostspeak amulet" },
        { name = "(TODO: portPhasmatysEntry — unimplemented step)" },
      },
      steps = { "talkToDroalak", "talkToMelina", "returnToDroalak" },
      name = "Find the scroll",
    },
    { steps = { "returnToJorral", "talkToLathas", "finishQuest" }, name = "Finishing off" },
  },
  shared = {
    dronSteps = {
      rules = {
        {
          id = "talkToDron",
          when = {
            { eq = 1, varbit = "MAKINGHISTORY_WARR_PROG" },
          },
        },
        { id = "talkToBlanin", when = {} },
      },
    },
    ghostSteps = {
      rules = {
        {
          id = "returnToDroalak",
          when = {
            { eq = 4, varbit = "MAKINGHISTORY_GHOST_PROG" },
          },
        },
        {
          id = "talkToMelina",
          when = {
            { eq = 2, varbit = "MAKINGHISTORY_GHOST_PROG" },
          },
        },
        { id = "talkToDroalak", when = {} },
      },
    },
    keySteps = {
      rules = {
        {
          id = "openChest",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "dig",
          when = {
            { gte = 1, varbit = "MAKINGHISTORY_TRADER_PROG" },
          },
        },
        { id = "talkToSilverMerchant", when = {} },
      },
    },
  },
  stepDefs = {
    continueTalkingToJorral = {
      id = "continueTalkingToJorral",
      highlights = {
        { coords = { 2436, 3346, 0 }, kind = "npc", name = "MAKINGHISTORY_JORRAL" },
      },
      text = "Return to Jorral north of West Ardougne.",
    },
    dig = {
      id = "dig",
      highlights = {
        { coords = { 2442, 3140, 0 }, kind = "tile" },
      },
      text = "Dig at the marked spot north of Castle Wars.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2436, 3346, 0 }, kind = "npc", name = "MAKINGHISTORY_JORRAL" },
      },
      requires = {
        { name = "Letter" },
      },
      text = "Return to Jorral north of West Ardougne with the letter to finish the quest.",
    },
    goUpToLathas = {
      id = "goUpToLathas",
      highlights = {
        { coords = { 2572, 3296, 0 }, kind = "object", name = "STAIRS" },
      },
      text = "Talk to King Lathas in East Ardougne castle.",
    },
    openChest = {
      id = "openChest",
      requires = {
        { name = "Enchanted key" },
        { name = "Chest" },
      },
      text = "Use the enchanted key on the chest.",
    },
    returnToDroalak = {
      id = "returnToDroalak",
      highlights = {
        { coords = { 3659, 3468, 0 }, kind = "npc", name = "MAKINGHISTORY_DROALAK" },
      },
      text = "Return to Droalak outside the general store.",
    },
    returnToJorral = {
      id = "returnToJorral",
      highlights = {
        { coords = { 2436, 3346, 0 }, kind = "npc", name = "MAKINGHISTORY_JORRAL" },
      },
      requires = {
        { name = "Scroll" },
        { name = "Journal" },
      },
      substeps = {
        { id = "continueTalkingToJorral" },
      },
      text = "Return to Jorral north of West Ardougne with the scroll and journal.",
    },
    talkToBlanin = {
      id = "talkToBlanin",
      highlights = {
        { coords = { 2673, 3670, 0 }, kind = "npc", name = "MAKINGHISTORY_BLANIN" },
      },
      text = "Talk to Blanin in south east Rellekka.",
    },
    talkToDroalak = {
      id = "talkToDroalak",
      highlights = {
        { coords = { 3659, 3468, 0 }, kind = "npc", name = "MAKINGHISTORY_DROALAK" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Enter Port Phasmatys and talk to Droalak outside the general store.",
    },
    talkToDron = {
      id = "talkToDron",
      dialog = {
        "I'm after important answers.",
        "Why, you're the famous warrior Dron!",
        "An iron mace",
        1,
        "Breakfast",
        2,
        "Lunch",
        "Bunnies",
        "Red",
        "36",
        "8",
        "Fifth and Fourth",
        "North East side of town",
        "Blanin",
        "Fluffy",
        "12, but what does that have to do with anything?",
      },
      highlights = {
        { coords = { 2661, 3698, 0 }, kind = "npc", name = "MAKINGHISTORY_DRON" },
      },
      text = "Talk to Dron in north Rellekka.",
    },
    talkToJorral = {
      id = "talkToJorral",
      dialog = { "The Outpost", "Tell me more.", "Ok, I'll make a stand for history!" },
      highlights = {
        { coords = { 2436, 3346, 0 }, kind = "npc", name = "MAKINGHISTORY_JORRAL" },
      },
      text = "Talk to Jorral at the outpost south of the Tree Gnome Stronghold. You can teleport there with a Necklace of Passage.",
    },
    talkToLathas = {
      id = "talkToLathas",
      dialog = { "Talk about the outpost." },
      highlights = {
        { coords = { 2578, 3293, 1 }, kind = "npc", name = "KINGLATHAS" },
      },
      substeps = {
        { id = "goUpToLathas" },
      },
      text = "Talk to King Lathas in East Ardougne castle.",
    },
    talkToMelina = {
      id = "talkToMelina",
      highlights = {
        { coords = { 3674, 3479, 0 }, kind = "npc", name = "MAKINGHISTORY_MELINA" },
      },
      requires = {
        { id = 1694, name = "Sapphire amulet" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Give Melina a sapphire amulet in the house north east of the general store.",
    },
    talkToSilverMerchant = {
      id = "talkToSilverMerchant",
      dialog = { "Ask about the outpost." },
      highlights = {
        { coords = { 2658, 3316, 0 }, kind = "tile" },
      },
      text = "Talk to the Silver Merchant in the East Ardougne Market.",
    },
  },
  steps = {
    { id = "talkToJorral", trackerValue = 0 },
    {
      rules = {
        {
          id = "continueTalkingToJorral",
          when = {
            {
              all = {
                { eq = 4, varbit = "MAKINGHISTORY_TRADER_PROG" },
                { eq = 6, varbit = "MAKINGHISTORY_GHOST_PROG" },
                { gte = 3, varbit = "MAKINGHISTORY_WARR_PROG" },
              },
            },
          },
        },
        {
          id = "returnToJorral",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 4, varbit = "MAKINGHISTORY_TRADER_PROG" },
                    { UNSUPPORTED = true },
                  },
                },
                { gte = 3, varbit = "MAKINGHISTORY_WARR_PROG" },
                {
                  any = {
                    { eq = 6, varbit = "MAKINGHISTORY_GHOST_PROG" },
                    { eq = 5, varbit = "MAKINGHISTORY_GHOST_PROG" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "ghostSteps",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 4, varbit = "MAKINGHISTORY_TRADER_PROG" },
                    { UNSUPPORTED = true },
                  },
                },
                { gte = 3, varbit = "MAKINGHISTORY_WARR_PROG" },
              },
            },
          },
        },
        {
          ["goto"] = "dronSteps",
          when = {
            {
              any = {
                { eq = 4, varbit = "MAKINGHISTORY_TRADER_PROG" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { ["goto"] = "keySteps", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "talkToLathas",
          when = {
            { box = { 2570, 3283, 2590, 3310, 1 } },
          },
        },
        { id = "goUpToLathas", when = {} },
      },
      trackerValue = 2,
    },
    { id = "finishQuest", trackerValue = 3 },
  },
  spec = "1.0",
}
