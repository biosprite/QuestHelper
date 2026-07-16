return {
  id = "ernest_the_chicken",
  title = "Ernest The Chicken",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "HAUNTED" },
  enemies = {
    { name = "Able to survive a skeleton (level 22) attacking you" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "4 Quest Points",
      "300 x Coins",
      "Access to the Killerwatt plane (Members Only).",
      "Ability to be assigned Killerwatts as a Slayer task.",
    },
  },
  sections = {
    { steps = { "talkToVeronica" }, name = "Starting off" },
    {
      steps = {
        "enterManor",
        "goToFirstFloor",
        "pickupFishFood",
        "goDownToGroundFloor",
        "pickupPoison",
        "usePoisonOnFishFood",
        "pickupSpade",
        "searchCompost",
        "useFishFoodOnFountain",
        "searchFountain",
        "enterManorWithKey",
        "getTube",
      },
      name = "Get the Gauge and Tube",
    },
    {
      steps = {
        "searchBookcase",
        "goDownLadder",
        "pullDownLeverA",
        "pullDownLeverB",
        "pullDownLeverD",
        "pullUpLeverB",
        "pullUpLeverA",
        "pullDownLeverF",
        "pullDownLeverE",
        "pullDownLeverC",
        "pullUpLeverE",
        "pickupOilCan",
      },
      name = "Get the oil can",
    },
    { steps = { "talkToOddenstein", "talkToOddenteinAgain" }, name = "Bring items to Oddenstein" },
  },
  shared = {
    finishOddensteinConversation = {
      rules = {
        {
          id = "talkToOddenteinAgain",
          when = {
            { box = { 3090, 3350, 3126, 3374, 2 } },
          },
        },
        {
          id = "goToSecondFloor",
          when = {
            { box = { 3090, 3350, 3126, 3374, 1 } },
          },
        },
        {
          id = "pullLeverToLeave",
          when = {
            { box = { 3090, 3354, 3096, 3363, 0 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3090, 9745, 3118, 9767, 0 } },
          },
        },
        { id = "goToFirstFloorToFinish", when = {} },
      },
    },
    getCan = {
      rules = {
        {
          id = "pullUpLeverE",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_A" },
                { eq = 1, varbit = "ERNESTLEVER_E" },
              },
            },
          },
        },
        {
          id = "pullUpLeverB",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_B" },
                { eq = 1, varbit = "ERNESTLEVER_C" },
                { eq = 1, varbit = "ERNESTLEVER_D" },
                { eq = 1, varbit = "ERNESTLEVER_F" },
                { eq = 1, varbit = "ERNESTLEVER_E" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3108, 9767, 0 }, kind = "object", name = "LEVERD" },
          },
          text = "Pull up lever D.",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_E" },
                { eq = 1, varbit = "ERNESTLEVER_F" },
                { eq = 0, varbit = "ERNESTLEVER_D" },
              },
            },
          },
        },
        {
          id = "pullDownLeverF",
          when = {
            {
              all = {
                {
                  ["not"] = { box = { 3105, 9758, 3112, 9767, 0 } },
                },
                { eq = 0, varbit = "ERNESTLEVER_B" },
                { eq = 1, varbit = "ERNESTLEVER_C" },
                { eq = 0, varbit = "ERNESTLEVER_F" },
              },
            },
          },
        },
        {
          id = "pullUpLeverE",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_F" },
                { eq = 1, varbit = "ERNESTLEVER_E" },
                { eq = 1, varbit = "ERNESTLEVER_C" },
              },
            },
          },
        },
        {
          id = "pickupOilCan",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_F" },
                { eq = 0, varbit = "ERNESTLEVER_E" },
                { eq = 1, varbit = "ERNESTLEVER_C" },
              },
            },
          },
        },
        {
          id = "pullDownLeverC",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_E" },
                { eq = 1, varbit = "ERNESTLEVER_F" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3112, 9760, 0 }, kind = "object", name = "LEVERC" },
          },
          text = "Pull up lever C.",
          when = {
            {
              all = {
                { box = { 3105, 9758, 3112, 9767, 0 } },
                { eq = 1, varbit = "ERNESTLEVER_C" },
              },
            },
          },
        },
        {
          id = "pullDownLeverD",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3105, 9758, 3112, 9767, 0 } },
                    { box = { 3100, 9758, 3104, 9762, 0 } },
                  },
                },
                { eq = 0, varbit = "ERNESTLEVER_D" },
              },
            },
          },
        },
        {
          id = "pullUpLeverB",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_B" },
                { eq = 1, varbit = "ERNESTLEVER_D" },
              },
            },
          },
        },
        {
          id = "pullUpLeverA",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_A" },
                { eq = 1, varbit = "ERNESTLEVER_D" },
              },
            },
          },
        },
        {
          id = "pullDownLeverF",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_D" },
                { eq = 1, varbit = "ERNESTLEVER_E" },
              },
            },
          },
        },
        {
          id = "pullDownLeverE",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_D" },
              },
            },
          },
        },
        {
          id = "pullDownLeverD",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_A" },
                { eq = 1, varbit = "ERNESTLEVER_B" },
              },
            },
          },
        },
        {
          id = "pullDownLeverB",
          when = {
            {
              all = {
                { eq = 1, varbit = "ERNESTLEVER_A" },
              },
            },
          },
        },
        {
          id = "pullDownLeverA",
          when = {
            { box = { 3090, 9745, 3118, 9767, 0 } },
          },
        },
        {
          id = "goDownLadder",
          when = {
            { box = { 3090, 3354, 3096, 3363, 0 } },
          },
        },
        {
          id = "searchBookcase",
          when = {
            {
              any = {
                { box = { 3097, 3354, 3119, 3373, 0 } },
                { box = { 3090, 3354, 3096, 3363, 0 } },
                { box = { 3120, 3354, 3126, 3360, 0 } },
              },
            },
          },
        },
        { id = "enterManor", when = {} },
      },
    },
    getGaugeAndTube = {
      rules = {
        {
          id = "getTube",
          when = {
            {
              all = {
                { has = 275 },
                { has = 271 },
                {
                  any = {
                    { box = { 3097, 3354, 3119, 3373, 0 } },
                    { box = { 3090, 3354, 3096, 3363, 0 } },
                    { box = { 3120, 3354, 3126, 3360, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterManorWithKey",
          when = {
            {
              all = {
                { has = 275 },
                { has = 271 },
              },
            },
          },
        },
        {
          id = "searchFountain",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 275 },
              },
            },
          },
        },
        {
          id = "useFishFoodOnFountain",
          when = {
            {
              all = {
                { has = 274 },
                { has = 275 },
              },
            },
          },
        },
        {
          id = "searchCompost",
          when = {
            {
              all = {
                { has = 274 },
                { has = 952 },
              },
            },
          },
        },
        {
          id = "pickupSpade",
          when = {
            {
              all = {
                { has = 274 },
              },
            },
          },
        },
        {
          id = "usePoisonOnFishFood",
          when = {
            {
              all = {
                { has = 272 },
                { has = 273 },
              },
            },
          },
        },
        {
          id = "pickupPoison",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3097, 3354, 3119, 3373, 0 } },
                    { box = { 3090, 3354, 3096, 3363, 0 } },
                    { box = { 3120, 3354, 3126, 3360, 0 } },
                  },
                },
                { has = 272 },
              },
            },
          },
        },
        {
          id = "goDownToGroundFloor",
          when = {
            {
              all = {
                { box = { 3090, 3350, 3126, 3374, 1 } },
                { has = 272 },
              },
            },
          },
        },
        {
          id = "pickupFishFood",
          when = {
            { box = { 3090, 3350, 3126, 3374, 1 } },
          },
        },
        {
          id = "goToFirstFloor",
          when = {
            {
              any = {
                { box = { 3097, 3354, 3119, 3373, 0 } },
                { box = { 3090, 3354, 3096, 3363, 0 } },
                { box = { 3120, 3354, 3126, 3360, 0 } },
              },
            },
          },
        },
        { id = "enterManor", when = {} },
      },
    },
    initialOddensteinConversation = {
      rules = {
        {
          id = "talkToOddenstein",
          when = {
            { box = { 3090, 3350, 3126, 3374, 2 } },
          },
        },
        {
          id = "goToSecondFloor",
          when = {
            { box = { 3090, 3350, 3126, 3374, 1 } },
          },
        },
        {
          id = "pullLeverToLeave",
          when = {
            { box = { 3090, 3354, 3096, 3363, 0 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3090, 9745, 3118, 9767, 0 } },
          },
        },
        { id = "goToFirstFloorToFinish", when = {} },
      },
    },
  },
  stepDefs = {
    enterManor = {
      id = "enterManor",
      highlights = {
        { coords = { 3108, 3353, 0 }, kind = "object", name = "HAUNTEDDOORL" },
      },
      text = "Enter Draynor Manor's ground floor.",
    },
    enterManorWithKey = {
      id = "enterManorWithKey",
      highlights = {
        { coords = { 3108, 3353, 0 }, kind = "object", name = "HAUNTEDDOORL" },
      },
      text = "Go back into the manor's ground floor.",
    },
    getTube = {
      id = "getTube",
      highlights = {
        { coords = { 3112, 3368, 0 }, kind = "tile" },
      },
      requires = {
        { id = 276, name = "Rubber tube" },
      },
      text = "Enter the small room north of the staircase with the key and pick up the rubber tube.",
    },
    goDownLadder = {
      id = "goDownLadder",
      highlights = {
        { coords = { 3092, 3362, 0 }, kind = "object", name = "PUZZLE_LADDER_TOP" },
      },
      text = "Climb down the ladder into the basement.",
    },
    goDownToGroundFloor = {
      id = "goDownToGroundFloor",
      highlights = {
        { coords = { 3109, 3365, 1 }, kind = "object", name = "DRAYNOR_MANOR_STAIRS_DOWN" },
      },
      text = "Go back downstairs and pick up the poison from the north west room.",
    },
    goToFirstFloor = {
      id = "goToFirstFloor",
      highlights = {
        { coords = { 3109, 3364, 0 }, kind = "object", name = "DRAYNOR_MANOR_STAIRS_UP" },
      },
      text = "Go upstairs and pick up the fish food.",
    },
    goToFirstFloorToFinish = {
      id = "goToFirstFloorToFinish",
      highlights = {
        { coords = { 3109, 3364, 0 }, kind = "object", name = "DRAYNOR_MANOR_STAIRS_UP" },
      },
      requires = {
        { id = 277, name = "Oil can" },
        { id = 276, name = "Rubber tube" },
        { id = 271, name = "Pressure gauge" },
      },
      text = "Bring all the items to Oddenstein on the top floor.",
    },
    goToSecondFloor = {
      id = "goToSecondFloor",
      highlights = {
        { coords = { 3105, 3363, 1 }, kind = "object", name = "DRAYNOR_SPIRALSTAIRS" },
      },
      requires = {
        { id = 277, name = "Oil can" },
        { id = 276, name = "Rubber tube" },
        { id = 271, name = "Pressure gauge" },
      },
      text = "Bring all the items to Oddenstein on the top floor.",
    },
    goUpFromBasement = {
      id = "goUpFromBasement",
      highlights = {
        { coords = { 3117, 9754, 0 }, kind = "object", name = "PUZZLE_LADDER_TOP" },
      },
      text = "Climb out of the basement.",
    },
    pickupFishFood = {
      id = "pickupFishFood",
      highlights = {
        { coords = { 3107, 3356, 1 }, kind = "tile" },
      },
      requires = {
        { id = 272, name = "Fish food" },
      },
      text = "Pick up the fish food in the south room.",
    },
    pickupOilCan = {
      id = "pickupOilCan",
      highlights = {
        { coords = { 3092, 9755, 0 }, kind = "tile" },
      },
      requires = {
        { id = 277, name = "Oil can" },
      },
      text = "Pick up the oil can in the west room.",
    },
    pickupPoison = {
      id = "pickupPoison",
      highlights = {
        { coords = { 3100, 3364, 0 }, kind = "tile" },
      },
      requires = {
        { id = 273, name = "Poison" },
      },
      text = "Pick up the poison from the north west room.",
    },
    pickupSpade = {
      id = "pickupSpade",
      highlights = {
        { coords = { 3122, 3363, 0 }, kind = "tile" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Pick up the spade in the east room. Exit the manor through the door in the same room.",
    },
    pullDownLeverA = {
      id = "pullDownLeverA",
      highlights = {
        { coords = { 3108, 9745, 0 }, kind = "object", name = "LEVERA" },
      },
      text = "Pull down lever A.",
    },
    pullDownLeverB = {
      id = "pullDownLeverB",
      highlights = {
        { coords = { 3118, 9752, 0 }, kind = "object", name = "LEVERB" },
      },
      text = "Pull down lever B.",
    },
    pullDownLeverC = {
      id = "pullDownLeverC",
      highlights = {
        { coords = { 3112, 9760, 0 }, kind = "object", name = "LEVERC" },
      },
      text = "Pull down lever C.",
    },
    pullDownLeverD = {
      id = "pullDownLeverD",
      highlights = {
        { coords = { 3108, 9767, 0 }, kind = "object", name = "LEVERD" },
      },
      text = "Pull down lever D.",
    },
    pullDownLeverE = {
      id = "pullDownLeverE",
      highlights = {
        { coords = { 3097, 9767, 0 }, kind = "object", name = "LEVERE" },
      },
      text = "Pull down lever E.",
    },
    pullDownLeverF = {
      id = "pullDownLeverF",
      highlights = {
        { coords = { 3096, 9765, 0 }, kind = "object", name = "LEVERF" },
      },
      text = "Pull down lever F.",
    },
    pullLeverToLeave = {
      id = "pullLeverToLeave",
      highlights = {
        { coords = { 3096, 3357, 0 }, kind = "object", name = "HAUNTEDLEVERUP" },
      },
      text = "Pull the lever to leave the secret room",
    },
    pullUpLeverA = {
      id = "pullUpLeverA",
      highlights = {
        { coords = { 3108, 9745, 0 }, kind = "object", name = "LEVERA" },
      },
      text = "Pull up lever A.",
    },
    pullUpLeverB = {
      id = "pullUpLeverB",
      highlights = {
        { coords = { 3118, 9752, 0 }, kind = "object", name = "LEVERB" },
      },
      text = "Pull up lever B.",
    },
    pullUpLeverE = {
      id = "pullUpLeverE",
      highlights = {
        { coords = { 3097, 9767, 0 }, kind = "object", name = "LEVERE" },
      },
      text = "Pull up lever E.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 3097, 3358, 0 }, kind = "object", name = "HAUNTEDBOOKCASEL" },
      },
      text = "Search the candle sconce on the western wall to enter the secret room.",
    },
    searchCompost = {
      id = "searchCompost",
      highlights = {
        { coords = { 3085, 3361, 0 }, kind = "object", name = "HAUNTEDCOMPOSTHEAP" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Search the compost heap west of the manor.",
    },
    searchFountain = {
      id = "searchFountain",
      highlights = {
        { coords = { 3088, 3335, 0 }, kind = "object", name = "HAUNTEDFOUNTAIN" },
      },
      text = "Search the fountain.",
    },
    talkToOddenstein = {
      id = "talkToOddenstein",
      dialog = { "I'm looking for a guy called Ernest.", "Change him back this instant!" },
      highlights = {
        { coords = { 3111, 3368, 2 }, kind = "npc", name = "PROFESSOR_ODDENSTEIN" },
      },
      substeps = {
        { id = "goUpFromBasement" },
        { id = "pullLeverToLeave" },
        { id = "goToFirstFloorToFinish" },
        { id = "goToSecondFloor" },
      },
      text = "Talk to Professor Oddenstein on the top floor.",
    },
    talkToOddenteinAgain = {
      id = "talkToOddenteinAgain",
      highlights = {
        { coords = { 3111, 3368, 2 }, kind = "npc", name = "PROFESSOR_ODDENSTEIN" },
      },
      requires = {
        { id = 277, name = "Oil can" },
        { id = 276, name = "Rubber tube" },
        { id = 271, name = "Pressure gauge" },
      },
      text = "Give Professor Oddenstein the items to finish.",
    },
    talkToVeronica = {
      id = "talkToVeronica",
      dialog = { "Aha, sounds like a quest. I'll help." },
      highlights = {
        { coords = { 3109, 3329, 0 }, kind = "npc", name = "VERONICA" },
      },
      text = "Talk to Veronica outside of Draynor Manor.",
    },
    useFishFoodOnFountain = {
      id = "useFishFoodOnFountain",
      highlights = {
        { coords = { 3088, 3335, 0 }, kind = "object", name = "HAUNTEDFOUNTAIN" },
        { id = 274, kind = "item" },
      },
      requires = {
        { id = 274, name = "Poisoned fish food" },
      },
      text = "Use the poisoned fish food on the fountain south west of the manor.",
    },
    usePoisonOnFishFood = {
      id = "usePoisonOnFishFood",
      requires = {
        { id = 273, name = "Poison" },
        { id = 272, name = "Fish food" },
      },
      text = "Use the poison on the fish food",
    },
  },
  steps = {
    { id = "talkToVeronica", trackerValue = 0 },
    {
      rules = {
        {
          ["goto"] = "initialOddensteinConversation",
          when = {
            {
              all = {
                { has = 271 },
                { has = 276 },
                { has = 277 },
              },
            },
          },
        },
        {
          ["goto"] = "getCan",
          when = {
            {
              all = {
                { has = 271 },
                { has = 276 },
              },
            },
          },
        },
        { ["goto"] = "getGaugeAndTube", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          ["goto"] = "finishOddensteinConversation",
          when = {
            {
              all = {
                { has = 271 },
                { has = 276 },
                { has = 277 },
              },
            },
          },
        },
        {
          ["goto"] = "getCan",
          when = {
            {
              all = {
                { has = 271 },
                { has = 276 },
              },
            },
          },
        },
        { ["goto"] = "getGaugeAndTube", when = {} },
      },
      trackerValue = 2,
    },
  },
  spec = "1.0",
}
