return {
  id = "enter_the_abyss",
  title = "Enter The Abyss",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ABYSSAL_MINIQUEST" },
  requirements = {
    quests = {
      { title = "Rune Mysteries" },
    },
  },
  recommended = {
    items = {
      { name = "Teleport to Edgeville" },
      { id = 14753, name = "Teleports to Varrock", quantity = 2 },
      { id = 9083, name = "Teleport to Wizards' Tower" },
      { id = 14768, name = "Teleport to Ardougne" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1000 Runecraft XP", "1 x A small rune pouch", "Ability to enter The Abyss" },
  },
  sections = {
    {
      steps = {
        "topStep",
        "talkToMageInVarrock",
        "talkToAubury",
        "talkToSedridor",
        "talkToCromperty",
        "talkToMageAfterTeleports",
        "talkToMageToFinish",
      },
      name = "Helping the Zamorakians",
    },
  },
  stepDefs = {
    goDownInWizardsTower = {
      id = "goDownInWizardsTower",
      dialog = { "Wizard's Tower" },
      highlights = {
        { coords = { 3104, 3162, 0 }, kind = "object", name = "WIZARDS_TOWER_LADDERTOP" },
      },
      requires = {
        { id = 5519, name = "Scrying orb" },
      },
      text = "Teleport to the essence mine with Sedridor upstairs in the Wizard Tower.",
    },
    talkToAubury = {
      id = "talkToAubury",
      dialog = { "Can you teleport me to the Rune Essence Mine?" },
      highlights = {
        { coords = { 3253, 3401, 0 }, kind = "tile" },
      },
      requires = {
        { id = 5519, name = "Scrying orb" },
      },
      text = "Teleport to the essence mine with Aubury in south east Varrock.",
    },
    talkToCromperty = {
      id = "talkToCromperty",
      dialog = { "Can you teleport me to the Rune Essence Mine?" },
      highlights = {
        { coords = { 2684, 3323, 0 }, kind = "npc", name = "CROMPERTY" },
      },
      requires = {
        { id = 5519, name = "Scrying orb" },
      },
      text = "Teleport to the essence mine with Wizard Cromperty in East Ardougne.",
    },
    talkToMageAfterTeleports = {
      id = "talkToMageAfterTeleports",
      highlights = {
        { coords = { 3259, 3383, 0 }, kind = "npc", name = "RCU_ZAMMY_MAGE1_EDGE" },
      },
      requires = {
        { id = 5519, name = "Scrying orb" },
      },
      text = "Talk to the Mage of Zamorak in south east Varrock.",
    },
    talkToMageInVarrock = {
      id = "talkToMageInVarrock",
      dialog = {
        "Where do you get your runes from?",
        "Maybe I could make it worth your while?",
        "Yes, but I can still help you as well.",
        "I did it so that I could then steal their secrets.",
        "Deal.",
        "But I'm a loyal servant of Zamorak as well!",
        "Okay, fine. I don't really serve Zamorak.",
        "Because I can still help you.",
      },
      highlights = {
        { coords = { 3259, 3383, 0 }, kind = "npc", name = "RCU_ZAMMY_MAGE1_EDGE" },
      },
      text = "Talk to the Mage of Zamorak in south east Varrock.",
    },
    talkToMageToFinish = {
      id = "talkToMageToFinish",
      highlights = {
        { coords = { 3259, 3383, 0 }, kind = "npc", name = "RCU_ZAMMY_MAGE1_EDGE" },
      },
      text = "Talk to the Mage of Zamorak again.",
    },
    talkToSedridor = {
      id = "talkToSedridor",
      dialog = { "Can you teleport me to the Rune Essence Mine?" },
      highlights = {
        { id = 5034, coords = { 3104, 9571, 0 }, kind = "npc" },
      },
      requires = {
        { id = 5519, name = "Scrying orb" },
      },
      substeps = {
        { id = "goDownInWizardsTower" },
      },
      text = "Teleport to the essence mine with Sedridor upstairs in the Wizard Tower.",
    },
    topStep = {
      id = "topStep",
      highlights = {
        { coords = { 3102, 3557, 0 }, kind = "npc", name = "RCU_ZAMMY_MAGE1" },
      },
      text = "Talk to the Mage of Zamorak in the Wilderness north of Edgeville. BRING NOTHING AS YOU CAN BE KILLED BY OTHER PLAYERS HERE.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToMageInVarrock", trackerValue = 1 },
    {
      rules = {
        {
          id = "talkToMageAfterTeleports",
          when = {
            {
              all = {
                { has = 5519 },
              },
            },
          },
        },
        {
          id = "talkToCromperty",
          when = {
            {
              all = {
                { eq = 1, varbit = "RCU_ESSENCESPOT_AUBURY" },
                { eq = 1, varbit = "RCU_ESSENCESPOT_WIZARDSTOWER" },
              },
            },
          },
        },
        {
          id = "talkToSedridor",
          when = {
            {
              all = {
                { eq = 1, varbit = "RCU_ESSENCESPOT_AUBURY" },
                { box = { 3094, 9553, 3125, 9582, 0 } },
              },
            },
          },
        },
        {
          id = "goDownInWizardsTower",
          when = {
            { eq = 1, varbit = "RCU_ESSENCESPOT_AUBURY" },
          },
        },
        { id = "talkToAubury", when = {} },
      },
      trackerValue = 2,
    },
    { id = "talkToMageToFinish", trackerValue = 3 },
  },
  spec = "1.0",
}
