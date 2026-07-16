return {
  id = "sheep_herder",
  title = "Sheep Herder",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SHEEPHERDERQUEST" },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 100 },
  },
  recommended = {
    items = {
      { name = "Energy restoring items" },
    },
  },
  rewards = { questPoints = 0, experience = {}, other = { "4 Quest Points", "3100 x Coins" } },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 100 },
      },
      steps = { "topStep", "talkToOrbon" },
      name = "Starting out",
    },
    {
      requirements = {
        { id = 284, name = "Plague jacket" },
        { id = 285, name = "Plague trousers" },
      },
      steps = {
        "enterEnclosure",
        "pickupCattleprod",
        "prodBlueSheep",
        "prodYellowSheep",
        "prodGreenSheep",
        "prodRedSheep",
        "feedSheep",
        "pickupBones",
        "useBonesOnIncinerator",
        "talkToHalgriveToFinish",
      },
      name = "Killing sheep",
    },
  },
  stepDefs = {
    enterEnclosure = {
      id = "enterEnclosure",
      highlights = {
        { coords = { 2594, 3362, 0 }, kind = "object", name = "PLAGUESHEEP_GATEL" },
      },
      requires = {
        { id = 284, name = "Plague jacket" },
        { id = 285, name = "Plague trousers" },
      },
      text = "Enter the enclosure north of Ardougne wearing the plague jacket and trousers.",
    },
    feedSheep = {
      id = "feedSheep",
      highlights = {
        { coords = { 2597, 3361, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_3" },
        { kind = "npc", name = "HERDER_PLAGUESHEEP_2" },
        { kind = "npc", name = "HERDER_PLAGUESHEEP_1" },
        { kind = "npc", name = "HERDER_PLAGUESHEEP_4" },
        { id = 279, kind = "item" },
      },
      requires = {
        { id = 279, name = "Sheep feed" },
      },
      text = "Feed the sheep the sheep feed.",
    },
    pickupBones = {
      id = "pickupBones",
      requires = {
        { name = "Sheep bones 1" },
        { name = "Sheep bones 2" },
        { name = "Sheep bones 3" },
        { name = "Sheep bones 4" },
      },
      text = "Pick up the bones.",
    },
    pickupCattleprod = {
      id = "pickupCattleprod",
      highlights = {
        { coords = { 2604, 3357, 0 }, kind = "tile" },
      },
      requires = {
        { id = 278, name = "Cattle prod" },
      },
      text = "Pick up the nearby cattleprod.",
    },
    prodBlueSheep = {
      id = "prodBlueSheep",
      highlights = {
        { coords = { 2562, 3389, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_3" },
        { coords = { 2594, 3362, 0 }, kind = "tile" },
      },
      requires = {
        { id = 278, name = "Cattle prod" },
        { id = 284, name = "Plague jacket" },
        { id = 285, name = "Plague trousers" },
      },
      text = "Prod one of the blue sheep north west of the enclosure to the enclosure gate.",
    },
    prodGreenSheep = {
      id = "prodGreenSheep",
      highlights = {
        { coords = { 2617, 3371, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_2" },
        { coords = { 2594, 3362, 0 }, kind = "tile" },
      },
      requires = {
        { id = 278, name = "Cattle prod" },
        { id = 284, name = "Plague jacket" },
        { id = 285, name = "Plague trousers" },
      },
      text = "Prod one of the green sheep east of the enclosure to the enclosure gate.",
    },
    prodRedSheep = {
      id = "prodRedSheep",
      highlights = {
        { coords = { 2609, 3347, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_1" },
        { coords = { 2594, 3362, 0 }, kind = "tile" },
      },
      requires = {
        { id = 278, name = "Cattle prod" },
        { id = 284, name = "Plague jacket" },
        { id = 285, name = "Plague trousers" },
      },
      text = "Prod one of the red sheep south east of the enclosure to the enclosure gate.",
    },
    prodYellowSheep = {
      id = "prodYellowSheep",
      highlights = {
        { coords = { 2610, 3385, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_4" },
        { coords = { 2594, 3362, 0 }, kind = "tile" },
      },
      requires = {
        { id = 278, name = "Cattle prod" },
        { id = 284, name = "Plague jacket" },
        { id = 285, name = "Plague trousers" },
      },
      text = "Prod one of the yellow sheep north of the enclosure to the enclosure gate.",
    },
    talkToHalgriveToFinish = {
      id = "talkToHalgriveToFinish",
      highlights = {
        { coords = { 2615, 3298, 0 }, kind = "npc", name = "COUNCILLOR_HALGRIVE" },
      },
      text = "Return to Councillor Halgrive.",
    },
    talkToOrbon = {
      id = "talkToOrbon",
      dialog = { "Okay, I'll take it." },
      highlights = {
        { coords = { 2616, 3306, 0 }, kind = "npc", name = "DOCTOR_ORBON" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 100 },
      },
      text = "Talk to Doctor Orbon in the East Ardougne Church.",
    },
    topStep = {
      id = "topStep",
      dialog = { "What's wrong?", "Yes." },
      highlights = {
        { coords = { 2615, 3298, 0 }, kind = "npc", name = "COUNCILLOR_HALGRIVE" },
      },
      text = "Talk to Councillor Halgrive outside the East Ardougne church.",
    },
    useBonesOnIncinerator = {
      id = "useBonesOnIncinerator",
      highlights = {
        { coords = { 2607, 3361, 0 }, kind = "object", name = "PLAGUESHEEP_FURNACE" },
      },
      requires = {
        { name = "Sheep bones 1" },
        { name = "Sheep bones 2" },
        { name = "Sheep bones 3" },
        { name = "Sheep bones 4" },
      },
      text = "Pick up the bones and incinerate them.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToOrbon", trackerValue = 1 },
    {
      rules = {
        {
          id = "talkToHalgriveToFinish",
          when = {
            {
              all = {
                { eq = 6, varbit = "SHEEPHERDER_SHEEP_C" },
                { eq = 6, varbit = "SHEEPHERDER_SHEEP_D" },
                { eq = 6, varbit = "SHEEPHERDER_SHEEP_B" },
                { eq = 6, varbit = "SHEEPHERDER_SHEEP_A" },
              },
            },
          },
        },
        {
          id = "useBonesOnIncinerator",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_C" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_D" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_B" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_A" },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickupBones",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "feedSheep",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_C" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_C" },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_D" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_D" },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_B" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_B" },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_A" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_A" },
                  },
                },
              },
            },
          },
        },
        {
          id = "prodRedSheep",
          when = {
            {
              all = {
                { has = 278 },
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_C" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_C" },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_D" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_D" },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_B" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_B" },
                  },
                },
              },
            },
          },
        },
        {
          id = "prodGreenSheep",
          when = {
            {
              all = {
                { has = 278 },
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_C" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_C" },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_D" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_D" },
                  },
                },
              },
            },
          },
        },
        {
          id = "prodYellowSheep",
          when = {
            {
              all = {
                { has = 278 },
                {
                  any = {
                    { eq = 1, varbit = "SHEEPHERDER_SHEEP_C" },
                    { UNSUPPORTED = true },
                    { eq = 6, varbit = "SHEEPHERDER_SHEEP_C" },
                  },
                },
              },
            },
          },
        },
        {
          id = "prodBlueSheep",
          when = {
            { has = 278 },
          },
        },
        {
          id = "pickupCattleprod",
          when = {
            { box = { 2595, 3351, 2609, 3364, 0 } },
          },
        },
        { id = "enterEnclosure", when = {} },
      },
      trackerValue = 2,
    },
  },
  spec = "1.0",
}
