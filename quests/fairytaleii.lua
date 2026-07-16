return {
  id = "a_fairy_tale_ii___cure_a_queen",
  title = "A Fairy Tale II - Cure a Queen",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "QUEENCURE_MULTI" },
  requirements = {
    quests = {
      { title = "Fairytale I Growing Pains" },
    },
  },
  itemsRequired = {
    { id = 772, name = "Dramen or lunar staff" },
    { id = 227, name = "Vial of water" },
    { id = 233, name = "Pestle and mortar" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "3500 Herblore XP",
      "2500 Thieving XP",
      "1 x 2,500 Experience Lamp (Any skill over level 30.)",
      "Access to Fairy Rings.",
      "Access to Fairy Fixit's Fairy Enhancement Store.",
    },
  },
  sections = {
    { steps = { "topStep", "waitForMartin", "talkToMartinAgain" }, name = "Starting off" },
    {
      requirements = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 227, name = "Vial of water" },
        { id = 233, name = "Pestle and mortar" },
      },
      steps = {
        "enterZanaris",
        "takeCertificate",
        "studyCertificate",
        "readSign",
        "talkToGodfather",
        "goToHideout",
        "talkToNuff",
        "pickpocketGodfather",
        "giveSecateursToNuff",
      },
      name = "Betrayal",
    },
    {
      requirements = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 227, name = "Vial of water" },
        { id = 233, name = "Pestle and mortar" },
        { id = 9025, name = "Nuff's certificate" },
      },
      steps = {
        "goToCkp",
        "waitForStarFlower",
        "pickStarFlower",
        "goToDir",
        "killGorak",
        "pickupGorakClaw",
        "useStarFlowerOnVial",
        "usePestleOnClaw",
        "usePowderOnPotion",
        "goToHideout2",
        "usePotionOnQueen",
        "talkToQueen",
      },
      name = "Making a cure",
    },
  },
  stepDefs = {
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
    giveSecateursToNuff = {
      id = "giveSecateursToNuff",
      highlights = {
        { coords = { 2355, 4455, 0 }, kind = "npc", name = "FAIRY_NUFF2" },
      },
      requires = {
        { id = 7410, name = "Queen's secateurs" },
      },
      substeps = {
        { id = "goToHideoutWithSec" },
        { id = "goToHideoutSurfaceWithSec" },
        { id = "goToHideoutAfterSec" },
        { id = "goToHideoutSurfaceAfterSec" },
        { id = "talkToNuffAfterSec" },
      },
      text = "Give Fairy Nuff the Queen's Secateurs.",
    },
    goToCkp = {
      id = "goToCkp",
      highlights = {
        { kind = "object", name = "FAIRYRING_HOMEHUB" },
        { kind = "object", name = "FAIRYRING_MINORHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
      },
      text = "Travel to C.K.P with a Fairy Ring. Even if you've already made a magic essence (unf), you'll need to make another.",
    },
    goToDir = {
      id = "goToDir",
      highlights = {
        { kind = "object", name = "FAIRYRING_HOMEHUB" },
        { kind = "object", name = "FAIRYRING_MINORHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Travel to D.I.R. with a Fairy Ring, ready to kill a Gorak. Goraks can hit through protection prayers.",
    },
    goToHideout = {
      id = "goToHideout",
      highlights = {
        { coords = { 2412, 4434, 0 }, kind = "object", name = "FAIRYRING_HOMEHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 9025, name = "Nuff's certificate" },
      },
      substeps = {
        { id = "goToHideoutSurface" },
      },
      text = "While carrying Nuff's certificate, use the Fairy Rings to travel to A.I.R., D.L.R., D.J.Q. then A.J.S.",
    },
    goToHideout2 = {
      id = "goToHideout2",
      highlights = {
        { kind = "object", name = "FAIRYRING_MINORHUB" },
        { kind = "object", name = "FAIRYRING_HOMEHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 9025, name = "Nuff's certificate" },
        { id = 9024, name = "Magic essence" },
      },
      text = "While carrying Nuff's certificate, use the Fairy Rings to travel to A.I.R., D.L.R., D.J.Q. then A.J.S.",
    },
    goToHideoutAfterSec = {
      id = "goToHideoutAfterSec",
      highlights = {
        { coords = { 2412, 4434, 0 }, kind = "object", name = "FAIRYRING_HOMEHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 9025, name = "Nuff's certificate" },
      },
      text = "While carrying Nuff's certificate, use the Fairy Rings to travel to A.I.R., D.L.R., D.J.Q. then A.J.S.",
    },
    goToHideoutSurface = {
      id = "goToHideoutSurface",
      highlights = {
        { kind = "object", name = "FAIRYRING_MINORHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 9025, name = "Nuff's certificate" },
      },
      text = "While carrying Nuff's certificate, use the Fairy Rings to travel to A.I.R., D.L.R., D.J.Q. then A.J.S.",
    },
    goToHideoutSurfaceAfterSec = {
      id = "goToHideoutSurfaceAfterSec",
      highlights = {
        { kind = "object", name = "FAIRYRING_MINORHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 9025, name = "Nuff's certificate" },
      },
      text = "While carrying Nuff's certificate, use the Fairy Rings to travel to A.I.R., D.L.R., D.J.Q. then A.J.S.",
    },
    goToHideoutSurfaceWithSec = {
      id = "goToHideoutSurfaceWithSec",
      highlights = {
        { kind = "object", name = "FAIRYRING_MINORHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 9025, name = "Nuff's certificate" },
        { id = 7410, name = "Queen's secateurs" },
      },
      text = "While carrying Nuff's certificate, use the Fairy Rings to travel to A.I.R., D.L.R., D.J.Q. then A.J.S.",
    },
    goToHideoutToFinish = {
      id = "goToHideoutToFinish",
      highlights = {
        { kind = "object", name = "FAIRYRING_MINORHUB" },
        { kind = "object", name = "FAIRYRING_HOMEHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 9025, name = "Nuff's certificate" },
      },
      text = "While carrying Nuff's certificate, use the Fairy Rings to travel to A.I.R., D.L.R., D.J.Q. then A.J.S.",
    },
    goToHideoutWithSec = {
      id = "goToHideoutWithSec",
      highlights = {
        { coords = { 2412, 4434, 0 }, kind = "object", name = "FAIRYRING_HOMEHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
        { id = 9025, name = "Nuff's certificate" },
        { id = 7410, name = "Queen's secateurs" },
      },
      text = "While carrying Nuff's certificate, use the Fairy Rings to travel to A.I.R., D.L.R., D.J.Q. then A.J.S.",
    },
    goToZanarisToPickpocket = {
      id = "goToZanarisToPickpocket",
      highlights = {
        { coords = { 3202, 3169, 0 }, kind = "object", name = "ZANARISDOOR" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
      },
      text = "Pickpocket the Fairy Godfather in the Zanaris Throne Room.",
    },
    killGorak = {
      id = "killGorak",
      highlights = {
        { kind = "npc", name = "FAIRYTALE2_GORAK" },
      },
      text = "Kill Goraks for their claws.",
    },
    pickStarFlower = {
      id = "pickStarFlower",
      highlights = {
        { coords = { 2070, 4841, 0 }, kind = "npc", name = "FAIRY2_STARFLOWER_FULLGROWN" },
      },
      text = "Pick a star flower.",
    },
    pickpocketGodfather = {
      id = "pickpocketGodfather",
      highlights = {
        { coords = { 2445, 4426, 0 }, kind = "npc", name = "FAIRY_GODFATHER2" },
      },
      substeps = {
        { id = "returnToZanarisFromBase" },
        { id = "goToZanarisToPickpocket" },
      },
      text = "Pickpocket the Fairy Godfather in the Zanaris Throne Room.",
    },
    pickupGorakClaw = {
      id = "pickupGorakClaw",
      requires = {
        { id = 9016, name = "Gorak claws" },
      },
      text = "Pickup the gorak's claws.",
    },
    readSign = {
      id = "readSign",
      highlights = {
        { coords = { 2409, 4369, 0 }, kind = "object", name = "FAIRY2_RUNETEMPLE_SIGN" },
      },
      text = "Read the sign near the Cosmic Temple in the south of Zanaris.",
    },
    returnToZanarisFromBase = {
      id = "returnToZanarisFromBase",
      highlights = {
        { coords = { 2328, 4426, 0 }, kind = "object", name = "FAIRYRING_MINORHUB" },
      },
      requires = {
        { id = 772, name = "Dramen or lunar staff" },
      },
      text = "Pickpocket the Fairy Godfather in the Zanaris Throne Room.",
    },
    studyCertificate = {
      id = "studyCertificate",
      requires = {
        { id = 9025, name = "Nuff's certificate" },
      },
      text = "Right-click study the certificate.",
    },
    takeCertificate = {
      id = "takeCertificate",
      highlights = {
        { coords = { 2389, 4471, 0 }, kind = "object", name = "FAIRYTALE2_CERT_LARGE_BROKEN_A_MULTI" },
      },
      text = "Search the healing certificate in Fairy Nuff's room.",
    },
    talkToGodfather = {
      id = "talkToGodfather",
      dialog = { "Where is the Fairy Queen?", "Where could she have been taken to?", "Yes, okay." },
      highlights = {
        { coords = { 2445, 4426, 0 }, kind = "npc", name = "FAIRY_GODFATHER2" },
      },
      text = "Talk to the Fairy Godfather in the Throne Room.",
    },
    talkToMartinAgain = {
      id = "talkToMartinAgain",
      dialog = { "Ask about the quest.", "I suppose I'd better go and see what the problem is then." },
      highlights = {
        { coords = { 3078, 3256, 0 }, kind = "npc", name = "MARTIN_THE_MASTER_FARMER" },
      },
      text = "Return to Martin in the Draynor Market.",
    },
    talkToNuff = {
      id = "talkToNuff",
      highlights = {
        { coords = { 2355, 4455, 0 }, kind = "npc", name = "FAIRY_NUFF2" },
      },
      text = "Talk to Fairy Nuff.",
    },
    talkToNuffAfterSec = {
      id = "talkToNuffAfterSec",
      highlights = {
        { coords = { 2355, 4455, 0 }, kind = "npc", name = "FAIRY_NUFF2" },
      },
      text = "Talk to Fairy Nuff.",
    },
    talkToQueen = {
      id = "talkToQueen",
      highlights = {
        { coords = { 2354, 4455, 0 }, kind = "npc", name = "FAIRY_QUEEN2" },
      },
      substeps = {
        { id = "goToHideoutToFinish" },
      },
      text = "Talk to the Fairy Queen.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Ask about the quest." },
      highlights = {
        { coords = { 3078, 3256, 0 }, kind = "npc", name = "MARTIN_THE_MASTER_FARMER" },
      },
      text = "Talk to Martin in the Draynor Market.",
    },
    usePestleOnClaw = {
      id = "usePestleOnClaw",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 9016, name = "Gorak claws" },
      },
      text = "Use a pestle and mortar on the gorak claws.",
    },
    usePotionOnQueen = {
      id = "usePotionOnQueen",
      highlights = {
        { coords = { 2352, 4457, 0 }, kind = "object", name = "FAIRY_QUEEN_SLEEPING_MULTI2" },
      },
      requires = {
        { id = 9024, name = "Magic essence" },
      },
      text = "Use the magic essence on the fairy queen.",
    },
    usePowderOnPotion = {
      id = "usePowderOnPotion",
      requires = {
        { id = 9018, name = "Gorak claw powder" },
        { id = 9019, name = "Magic essence (unf)" },
      },
      text = "Add the gorak claw powder on the unfinished potion.",
    },
    useStarFlowerOnVial = {
      id = "useStarFlowerOnVial",
      requires = {
        { id = 9017, name = "Star flower" },
        { id = 227, name = "Vial of water" },
      },
      text = "Add the star flower to a vial of water.",
    },
    waitForMartin = { id = "waitForMartin", text = "Wait 5 minutes." },
    waitForStarFlower = { id = "waitForStarFlower", text = "Wait for a star flower to appear." },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "waitForMartin", trackerValue = 5 },
    { id = "talkToMartinAgain", trackerValue = 10 },
    {
      rules = {
        {
          id = "talkToNuff",
          when = {
            {
              all = {
                { box = { 2324, 4420, 2367, 4468, 0 } },
              },
            },
          },
        },
        {
          id = "goToHideout",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 40, varbit = "QUEENCURE_MULTI" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToHideoutSurface",
          when = {
            {
              all = {
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 40, varbit = "QUEENCURE_MULTI" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToGodfather",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
              },
            },
          },
        },
        {
          id = "readSign",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
              },
            },
          },
        },
        {
          id = "studyCertificate",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { has = 9025 },
              },
            },
          },
        },
        {
          id = "takeCertificate",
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
            {
              all = {
                { box = { 2324, 4420, 2367, 4468, 0 } },
              },
            },
          },
        },
        {
          id = "goToHideout",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 40, varbit = "QUEENCURE_MULTI" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToHideoutSurface",
          when = {
            {
              all = {
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 40, varbit = "QUEENCURE_MULTI" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToGodfather",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
              },
            },
          },
        },
        {
          id = "readSign",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
              },
            },
          },
        },
        {
          id = "studyCertificate",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { has = 9025 },
              },
            },
          },
        },
        {
          id = "takeCertificate",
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
          id = "talkToNuff",
          when = {
            {
              all = {
                { box = { 2324, 4420, 2367, 4468, 0 } },
              },
            },
          },
        },
        {
          id = "goToHideout",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 40, varbit = "QUEENCURE_MULTI" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToHideoutSurface",
          when = {
            {
              all = {
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 40, varbit = "QUEENCURE_MULTI" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToGodfather",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
              },
            },
          },
        },
        {
          id = "readSign",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
              },
            },
          },
        },
        {
          id = "studyCertificate",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { has = 9025 },
              },
            },
          },
        },
        {
          id = "takeCertificate",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "enterZanaris", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "talkToNuff",
          when = {
            {
              all = {
                { box = { 2324, 4420, 2367, 4468, 0 } },
              },
            },
          },
        },
        {
          id = "goToHideout",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 40, varbit = "QUEENCURE_MULTI" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToHideoutSurface",
          when = {
            {
              all = {
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 40, varbit = "QUEENCURE_MULTI" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToGodfather",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
                { eq = 4, varbit = "FAIRY2_SIGN_READ" },
              },
            },
          },
        },
        {
          id = "readSign",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { eq = 1, varbit = "FAIRY2_CERTIFICUTE_EXAMINED" },
              },
            },
          },
        },
        {
          id = "studyCertificate",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { has = 9025 },
              },
            },
          },
        },
        {
          id = "takeCertificate",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "enterZanaris", when = {} },
      },
      trackerValue = 45,
    },
    {
      rules = {
        {
          id = "giveSecateursToNuff",
          when = {
            {
              all = {
                { box = { 2324, 4420, 2367, 4468, 0 } },
                { has = 7410 },
              },
            },
          },
        },
        {
          id = "goToHideoutWithSec",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { has = 7410 },
              },
            },
          },
        },
        {
          id = "goToHideoutSurfaceWithSec",
          when = {
            { has = 7410 },
          },
        },
        {
          id = "returnToZanarisFromBase",
          when = {
            { box = { 2324, 4420, 2367, 4468, 0 } },
          },
        },
        {
          id = "pickpocketGodfather",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "goToZanarisToPickpocket", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "giveSecateursToNuff",
          when = {
            {
              all = {
                { box = { 2324, 4420, 2367, 4468, 0 } },
                { has = 7410 },
              },
            },
          },
        },
        {
          id = "goToHideoutWithSec",
          when = {
            {
              all = {
                { box = { 2368, 4353, 2495, 4479, 0 } },
                { has = 7410 },
              },
            },
          },
        },
        {
          id = "goToHideoutSurfaceWithSec",
          when = {
            { has = 7410 },
          },
        },
        {
          id = "returnToZanarisFromBase",
          when = {
            { box = { 2324, 4420, 2367, 4468, 0 } },
          },
        },
        {
          id = "pickpocketGodfather",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "goToZanarisToPickpocket", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "talkToNuffAfterSec",
          when = {
            { box = { 2324, 4420, 2367, 4468, 0 } },
          },
        },
        {
          id = "goToHideoutAfterSec",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "goToHideoutSurfaceAfterSec", when = {} },
      },
      trackerValue = 65,
    },
    {
      rules = {
        {
          id = "usePotionOnQueen",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 73, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9024 },
                { box = { 2324, 4420, 2367, 4468, 0 } },
              },
            },
          },
        },
        {
          id = "goToHideout2",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 73, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9024 },
              },
            },
          },
        },
        {
          id = "usePowderOnPotion",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 72, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9018 },
                { has = 9019 },
              },
            },
          },
        },
        {
          id = "usePestleOnClaw",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 72, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9016 },
                { has = 9019 },
              },
            },
          },
        },
        {
          id = "useStarFlowerOnVial",
          when = {
            {
              all = {
                { has = 9016 },
                { has = 9017 },
              },
            },
          },
        },
        {
          id = "pickupGorakClaw",
          when = {
            {
              all = {
                { npc = 9016 },
                {
                  any = {
                    { has = 9017 },
                    {
                      all = {
                        {
                          any = {
                            { UNSUPPORTED = true },
                            { gte = 72, varbit = "QUEENCURE_MULTI" },
                          },
                        },
                        { has = 9019 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killGorak",
          when = {
            {
              all = {
                { box = { 3009, 5312, 3072, 5380, 0 } },
                {
                  any = {
                    { has = 9017 },
                    {
                      all = {
                        {
                          any = {
                            { UNSUPPORTED = true },
                            { gte = 72, varbit = "QUEENCURE_MULTI" },
                          },
                        },
                        { has = 9019 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToDir",
          when = {
            {
              any = {
                { has = 9017 },
                {
                  all = {
                    {
                      any = {
                        { UNSUPPORTED = true },
                        { gte = 72, varbit = "QUEENCURE_MULTI" },
                      },
                    },
                    { has = 9019 },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickStarFlower",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "waitForStarFlower",
          when = {
            { box = { 2060, 4806, 2098, 4862, 0 } },
          },
        },
        { id = "goToCkp", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "usePotionOnQueen",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 73, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9024 },
                { box = { 2324, 4420, 2367, 4468, 0 } },
              },
            },
          },
        },
        {
          id = "goToHideout2",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 73, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9024 },
              },
            },
          },
        },
        {
          id = "usePowderOnPotion",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 72, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9018 },
                { has = 9019 },
              },
            },
          },
        },
        {
          id = "usePestleOnClaw",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 72, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9016 },
                { has = 9019 },
              },
            },
          },
        },
        {
          id = "useStarFlowerOnVial",
          when = {
            {
              all = {
                { has = 9016 },
                { has = 9017 },
              },
            },
          },
        },
        {
          id = "pickupGorakClaw",
          when = {
            {
              all = {
                { npc = 9016 },
                {
                  any = {
                    { has = 9017 },
                    {
                      all = {
                        {
                          any = {
                            { UNSUPPORTED = true },
                            { gte = 72, varbit = "QUEENCURE_MULTI" },
                          },
                        },
                        { has = 9019 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killGorak",
          when = {
            {
              all = {
                { box = { 3009, 5312, 3072, 5380, 0 } },
                {
                  any = {
                    { has = 9017 },
                    {
                      all = {
                        {
                          any = {
                            { UNSUPPORTED = true },
                            { gte = 72, varbit = "QUEENCURE_MULTI" },
                          },
                        },
                        { has = 9019 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToDir",
          when = {
            {
              any = {
                { has = 9017 },
                {
                  all = {
                    {
                      any = {
                        { UNSUPPORTED = true },
                        { gte = 72, varbit = "QUEENCURE_MULTI" },
                      },
                    },
                    { has = 9019 },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickStarFlower",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "waitForStarFlower",
          when = {
            { box = { 2060, 4806, 2098, 4862, 0 } },
          },
        },
        { id = "goToCkp", when = {} },
      },
      trackerValue = 72,
    },
    {
      rules = {
        {
          id = "usePotionOnQueen",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 73, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9024 },
                { box = { 2324, 4420, 2367, 4468, 0 } },
              },
            },
          },
        },
        {
          id = "goToHideout2",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 73, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9024 },
              },
            },
          },
        },
        {
          id = "usePowderOnPotion",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 72, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9018 },
                { has = 9019 },
              },
            },
          },
        },
        {
          id = "usePestleOnClaw",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 72, varbit = "QUEENCURE_MULTI" },
                  },
                },
                { has = 9016 },
                { has = 9019 },
              },
            },
          },
        },
        {
          id = "useStarFlowerOnVial",
          when = {
            {
              all = {
                { has = 9016 },
                { has = 9017 },
              },
            },
          },
        },
        {
          id = "pickupGorakClaw",
          when = {
            {
              all = {
                { npc = 9016 },
                {
                  any = {
                    { has = 9017 },
                    {
                      all = {
                        {
                          any = {
                            { UNSUPPORTED = true },
                            { gte = 72, varbit = "QUEENCURE_MULTI" },
                          },
                        },
                        { has = 9019 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killGorak",
          when = {
            {
              all = {
                { box = { 3009, 5312, 3072, 5380, 0 } },
                {
                  any = {
                    { has = 9017 },
                    {
                      all = {
                        {
                          any = {
                            { UNSUPPORTED = true },
                            { gte = 72, varbit = "QUEENCURE_MULTI" },
                          },
                        },
                        { has = 9019 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToDir",
          when = {
            {
              any = {
                { has = 9017 },
                {
                  all = {
                    {
                      any = {
                        { UNSUPPORTED = true },
                        { gte = 72, varbit = "QUEENCURE_MULTI" },
                      },
                    },
                    { has = 9019 },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickStarFlower",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "waitForStarFlower",
          when = {
            { box = { 2060, 4806, 2098, 4862, 0 } },
          },
        },
        { id = "goToCkp", when = {} },
      },
      trackerValue = 73,
    },
    {
      rules = {
        {
          id = "talkToQueen",
          when = {
            { box = { 2324, 4420, 2367, 4468, 0 } },
          },
        },
        { id = "goToHideoutToFinish", when = {} },
      },
      trackerValue = 75,
    },
    {
      rules = {
        {
          id = "talkToQueen",
          when = {
            { box = { 2324, 4420, 2367, 4468, 0 } },
          },
        },
        { id = "goToHideoutToFinish", when = {} },
      },
      trackerValue = 80,
    },
  },
  spec = "1.0",
}
