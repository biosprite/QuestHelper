return {
  id = "alfred_grimhands_barcrawl",
  title = "Alfred Grimhands Barcrawl",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "BARCRAWL" },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 208 },
  },
  recommended = {
    items = {
      { id = 3867, name = "Games necklace" },
      { id = 14753, name = "Varrock teleport" },
      { id = 19480, name = "Lumberyard teleport" },
      { id = 14759, name = "Falador teleport" },
      { id = 1704, name = "Amulet of Glory" },
      { id = 14768, name = "Ardougne teleport" },
      { id = 14763, name = "Camelot teleport" },
      { id = 2566, name = "Ring of dueling" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "Access to Barbarian Outpost Agility Course",
      "Speak to the Barbarian Guard to learn how to smash empty vials automatically.",
    },
  },
  sections = {
    { steps = { "talkToGuardToGetCard" }, name = "Getting started" },
    {
      requirements = {
        { id = 455, name = "Barcrawl card" },
        { id = 995, name = "Coins", quantity = 208 },
      },
      steps = {
        "talkToBlueMoon",
        "talkToJollyBoar",
        "talkToRisingSun",
        "talkToRustyAnchor",
        "talkToZambo",
        "talkToDeadMansChest",
        "talkToFlyingHorseInn",
        "talkToForestersArms",
        "talkToBlurberry",
        "talkToDragonInn",
        "talkToGuardAgain",
      },
      name = "Drinking",
    },
  },
  stepDefs = {
    goUpToBlurberry = {
      id = "goUpToBlurberry",
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "object", name = "GNOME_GRAND_TREE_LADDERBOTTOM" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 10 },
      },
      text = "Talk to Blurberry in the Grand Tree.",
    },
    talkToBlueMoon = {
      id = "talkToBlueMoon",
      dialog = { "I'm doing Alfred Grimhand's Barcrawl." },
      highlights = {
        { coords = { 3226, 3399, 0 }, kind = "npc", name = "BLUEMOON_BARTENDER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 50 },
      },
      text = "Talk to the bartender in the Blue Moon Inn in Varrock.",
    },
    talkToBlurberry = {
      id = "talkToBlurberry",
      highlights = {
        { coords = { 2482, 3491, 1 }, kind = "npc", name = "BLURBERRY" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 10 },
      },
      substeps = {
        { id = "goUpToBlurberry" },
      },
      text = "Talk to Blurberry in the Grand Tree.",
    },
    talkToDeadMansChest = {
      id = "talkToDeadMansChest",
      dialog = { "I'm doing Alfred Grimhand's Barcrawl." },
      highlights = {
        { coords = { 2796, 3156, 0 }, kind = "npc", name = "DEADMANS_BARTENDER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 15 },
      },
      text = "Talk to the bartender in the Dead Man's Chest in Brimhaven.",
    },
    talkToDragonInn = {
      id = "talkToDragonInn",
      dialog = { "I'm doing Alfred Grimhand's Barcrawl." },
      highlights = {
        { coords = { 2556, 3079, 0 }, kind = "npc", name = "DRAGON_BARTENDER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 12 },
      },
      text = "Talk to the bartender in Dragon Inn in Yanille.",
    },
    talkToFlyingHorseInn = {
      id = "talkToFlyingHorseInn",
      dialog = { "I'm doing Alfred Grimhand's Barcrawl." },
      highlights = {
        { coords = { 2574, 3323, 0 }, kind = "npc", name = "FLYINGHORSE_BARTENDER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 8 },
      },
      text = "Talk to the bartender in the Flying Horse Inn in Ardougne.",
    },
    talkToForestersArms = {
      id = "talkToForestersArms",
      dialog = { "I'm doing Alfred Grimhand's Barcrawl." },
      highlights = {
        { coords = { 2690, 3494, 0 }, kind = "npc", name = "FORESTERS_BARTENDER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 18 },
      },
      text = "Talk to the bartender in the Forester's Arms in Seers' Village.",
    },
    talkToGuardAgain = {
      id = "talkToGuardAgain",
      highlights = {
        { coords = { 2544, 3568, 0 }, kind = "npc", name = "BARBGUARD1" },
      },
      text = "Return to the barbarian guards outside the Barbarian Agility Course.",
    },
    talkToGuardToGetCard = {
      id = "talkToGuardToGetCard",
      dialog = { "I want to come through this gate.", "Looks can be deceiving, I am in fact a barbarian." },
      highlights = {
        { coords = { 2544, 3568, 0 }, kind = "npc", name = "BARBGUARD1" },
      },
      text = "Talk to a barbarian guard outside the Barbarian Agility Course at the Barbarian Outpost to learn about Alfred Grimhand's Barcrawl.",
    },
    talkToJollyBoar = {
      id = "talkToJollyBoar",
      dialog = { "I'm doing Alfred Grimhands Barcrawl." },
      highlights = {
        { coords = { 3279, 3488, 0 }, kind = "npc", name = "JOLLYBOAR_BARTENDER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 10 },
      },
      text = "Talk to the bartender in the Jolly Boar Inn north east of Varrock.",
    },
    talkToRisingSun = {
      id = "talkToRisingSun",
      dialog = { "I'm doing Alfred Grimhand's barcrawl." },
      highlights = {
        { coords = { 2956, 3370, 0 }, kind = "npc", name = "RISINGSUN_BARMAID2" },
        { kind = "npc", name = "RISINGSUN_BARMAID" },
        { kind = "npc", name = "RISINGSUN_BARMAID3" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 70 },
      },
      text = "Talk to a bartender in the Rising Sun Inn in Falador.",
    },
    talkToRustyAnchor = {
      id = "talkToRustyAnchor",
      dialog = { "I'm doing Alfred Grimhand's Barcrawl." },
      highlights = {
        { coords = { 3046, 3257, 0 }, kind = "npc", name = "RUSTYANCHOR_BARTENDER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 8 },
      },
      text = "Talk to the bartender in the Rusty Anchor in Port Sarim.",
    },
    talkToZambo = {
      id = "talkToZambo",
      dialog = { "I'm doing Alfred Grimhand's barcrawl." },
      highlights = {
        { coords = { 2927, 3144, 0 }, kind = "npc", name = "ZEMBO" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 7 },
      },
      text = "Talk to Zembo in the Karamja Spirits Bar on Musa Point.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToGuardToGetCard",
          when = {
            { bit = 0, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToBlueMoon",
          when = {
            { bit = 3, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToJollyBoar",
          when = {
            { bit = 9, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToRisingSun",
          when = {
            { bit = 11, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToRustyAnchor",
          when = {
            { bit = 12, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToZambo",
          when = {
            { bit = 10, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToDeadMansChest",
          when = {
            { bit = 5, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToFlyingHorseInn",
          when = {
            { bit = 7, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToForestersArms",
          when = {
            { bit = 8, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToBlurberry",
          when = {
            {
              all = {
                { bit = 4, eq = 0, var = "BARCRAWL" },
                { box = { 2437, 3474, 2493, 3511, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToBlurberry",
          when = {
            { bit = 4, eq = 0, var = "BARCRAWL" },
          },
        },
        {
          id = "talkToDragonInn",
          when = {
            { bit = 6, eq = 0, var = "BARCRAWL" },
          },
        },
        { id = "talkToGuardAgain", when = {} },
      },
      trackerValue = 0,
    },
  },
  spec = "1.0",
}
