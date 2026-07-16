return {
  id = "sea_slug",
  title = "Sea Slug",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SEASLUGQUEST" },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "7125 Fishing XP", "Access to the Fishing Platform" },
  },
  sections = {
    {
      requirements = {
        { id = 1941, name = "Swamp paste" },
      },
      steps = { "topStep" },
      name = "Starting off",
    },
    {
      steps = { "talkToHolgart", "travelWithHolgart", "climbLadder", "talkToKennith", "goDownLadder", "goToIsland" },
      name = "Investigation",
    },
    { steps = { "talkToKent", "returnFromIsland" }, name = "Talking with Kent" },
    {
      steps = {
        "talkToBaileyForTorch",
        "pickupGlass",
        "pickupDampSticks",
        "useGlassOnDampSticks",
        "rubSticks",
        "goBackUpLadder",
        "talkToKennithAgain",
        "kickWall",
        "talkToKennithAfterKicking",
        "activateCrane",
        "goDownLadderAgain",
        "returnWithHolgart",
        "finishQuest",
      },
      name = "Saving Kennith",
    },
  },
  shared = {
    goToFirstFloor = {
      rules = {
        {
          id = "goBackUpLadder",
          when = {
            {
              all = {
                { has = 594 },
              },
            },
          },
        },
        {
          id = "rubSticks",
          when = {
            {
              all = {
                { has = 596 },
                { has = 1468 },
              },
            },
          },
        },
        {
          id = "useGlassOnDampSticks",
          when = {
            {
              all = {
                { has = 596 },
                { has = 1469 },
                { has = 1467 },
              },
            },
          },
        },
        {
          id = "pickupDampSticks",
          when = {
            {
              all = {
                { has = 596 },
                { has = 1469 },
              },
            },
          },
        },
        {
          id = "pickupGlass",
          when = {
            {
              all = {
                { has = 596 },
              },
            },
          },
        },
        {
          id = "talkToBaileyForTorch",
          when = {
            {
              any = {
                { box = { 2760, 3271, 2795, 3293, 1 } },
                { box = { 2760, 3271, 2795, 3293, 0 } },
              },
            },
          },
        },
        { id = "travelWithHolgartFreeingKennith", when = {} },
      },
    },
  },
  stepDefs = {
    activateCrane = {
      id = "activateCrane",
      highlights = {
        { coords = { 2772, 3289, 1 }, kind = "object", name = "SEASLUG_CRANE" },
      },
      text = "Rotate the crane east of Kennith's cabin.",
    },
    climbLadder = {
      id = "climbLadder",
      highlights = {
        { coords = { 2784, 3286, 0 }, kind = "object", name = "SEASLUG_LADDER" },
      },
      text = "Climb the ladder in the north east corner of the platform.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2717, 3303, 0 }, kind = "npc", name = "CAROLINE" },
      },
      text = "Talk to Caroline to complete the quest.",
    },
    goBackUpLadder = {
      id = "goBackUpLadder",
      highlights = {
        { coords = { 2784, 3286, 0 }, kind = "object", name = "SEASLUG_LADDER" },
      },
      text = "Go up the ladder in the north east corner of the platform.",
    },
    goDownLadder = {
      id = "goDownLadder",
      highlights = {
        { coords = { 2784, 3286, 1 }, kind = "object", name = "SEASLUG_LADDER_TOP" },
      },
      text = "Go back down the ladder.",
    },
    goDownLadderAgain = {
      id = "goDownLadderAgain",
      highlights = {
        { coords = { 2784, 3286, 1 }, kind = "object", name = "SEASLUG_LADDER_TOP" },
      },
      text = "Go back down the ladder.",
    },
    goToIsland = {
      id = "goToIsland",
      highlights = {
        { coords = { 2781, 3274, 0 }, kind = "npc", name = "HOLGARTPLATFORM" },
      },
      substeps = {
        { id = "goToIsland" },
      },
      text = "Travel with Holgart to a nearby island.",
    },
    kickWall = {
      id = "kickWall",
      highlights = {
        { coords = { 2768, 3289, 1 }, kind = "object", name = "SLUG_BREAKABLE_PANEL" },
      },
      text = "Kick in the badly repaired wall east of Kennith.",
    },
    pickupDampSticks = {
      id = "pickupDampSticks",
      highlights = {
        { coords = { 2784, 3289, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1467, name = "Damp sticks" },
      },
      text = "Pick up the damp sticks in the north east corner of the platform.",
    },
    pickupGlass = {
      id = "pickupGlass",
      requires = {
        { id = 1469, name = "Broken glass" },
      },
      text = "Pick up the broken glass in the room.",
    },
    returnFromIsland = {
      id = "returnFromIsland",
      highlights = {
        { coords = { 2801, 3320, 0 }, kind = "npc", name = "HOLGARTSUNKBOAT" },
      },
      substeps = {
        { id = "travelWithHolgartFreeingKennith" },
      },
      text = "Return to the platform with Holgart.",
    },
    returnWithHolgart = {
      id = "returnWithHolgart",
      highlights = {
        { coords = { 2781, 3274, 0 }, kind = "npc", name = "HOLGARTPLATFORM" },
      },
      text = "Travel with Holgart back to the mainland.",
    },
    rubSticks = { id = "rubSticks", text = "Rub the dry sticks to light the unlit torch." },
    talkToBaileyForTorch = {
      id = "talkToBaileyForTorch",
      highlights = {
        { coords = { 2764, 3275, 0 }, kind = "npc", name = "BAILEY" },
      },
      text = "Talk to Bailey for an unlit torch.",
    },
    talkToHolgart = {
      id = "talkToHolgart",
      highlights = {
        { coords = { 2717, 3303, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1941, name = "Swamp paste" },
      },
      substeps = {
        { id = "talkToHolgartWithSwampPaste" },
      },
      text = "Talk to Holgart nearby and give him some swamp paste.",
    },
    talkToHolgartWithSwampPaste = {
      id = "talkToHolgartWithSwampPaste",
      highlights = {
        { coords = { 2717, 3303, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1941, name = "Swamp paste" },
      },
      text = "Give Holgart some swamp paste.",
    },
    talkToKennith = {
      id = "talkToKennith",
      highlights = {
        { coords = { 2765, 3289, 1 }, kind = "npc", name = "KENNITH_PLATFORM" },
      },
      text = "Talk to Kennith from inside the cabin on the west side of the first floor.",
    },
    talkToKennithAfterKicking = {
      id = "talkToKennithAfterKicking",
      highlights = {
        { coords = { 2765, 3289, 1 }, kind = "npc", name = "KENNITH_PLATFORM" },
      },
      text = "Talk to Kennith again.",
    },
    talkToKennithAgain = {
      id = "talkToKennithAgain",
      highlights = {
        { coords = { 2765, 3289, 1 }, kind = "npc", name = "KENNITH_PLATFORM" },
      },
      text = "Talk to Kennith to the west.",
    },
    talkToKent = {
      id = "talkToKent",
      highlights = {
        { coords = { 2794, 3322, 0 }, kind = "npc", name = "KENT" },
      },
      text = "Talk to Kent on the island.",
    },
    topStep = {
      id = "topStep",
      dialog = { "I suppose so, how do I get there?" },
      highlights = {
        { coords = { 2717, 3303, 0 }, kind = "npc", name = "CAROLINE" },
      },
      text = "Talk to Caroline just north of Witchaven, east of East Ardougne.",
    },
    travelWithHolgart = {
      id = "travelWithHolgart",
      dialog = { "Will you take me there?" },
      highlights = {
        { coords = { 2717, 3303, 0 }, kind = "tile" },
      },
      text = "Travel with Holgart to the fishing platform.",
    },
    travelWithHolgartFreeingKennith = {
      id = "travelWithHolgartFreeingKennith",
      highlights = {
        { coords = { 2717, 3303, 0 }, kind = "npc", name = "HOLGARTSUNKBOAT" },
      },
      text = "Travel with Holgart to the fishing platform.",
    },
    useGlassOnDampSticks = {
      id = "useGlassOnDampSticks",
      requires = {
        { id = 1469, name = "Broken glass" },
        { id = 1467, name = "Damp sticks" },
      },
      text = "Use the broken glass on damp sticks to dry them.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToHolgart", trackerValue = 1 },
    { id = "talkToHolgartWithSwampPaste", trackerValue = 2 },
    {
      rules = {
        {
          id = "talkToKennith",
          when = {
            { box = { 2760, 3271, 2795, 3293, 1 } },
          },
        },
        {
          id = "climbLadder",
          when = {
            { box = { 2760, 3271, 2795, 3293, 0 } },
          },
        },
        { id = "travelWithHolgart", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "goToIsland",
          when = {
            { box = { 2760, 3271, 2795, 3293, 0 } },
          },
        },
        {
          id = "goDownLadder",
          when = {
            { box = { 2760, 3271, 2795, 3293, 1 } },
          },
        },
        { id = "travelWithHolgart", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToKent",
          when = {
            { box = { 2787, 3312, 2802, 3327, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2717, 3303, 0 }, kind = "tile" },
          },
          text = "Travel with Holgart north of Witchaven to find Kent.",
          when = {},
        },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "returnFromIsland",
          when = {
            { box = { 2787, 3312, 2802, 3327, 0 } },
          },
        },
        { ["goto"] = "goToFirstFloor", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToKennithAgain",
          when = {
            { box = { 2760, 3271, 2795, 3293, 1 } },
          },
        },
        { ["goto"] = "goToFirstFloor", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "kickWall",
          when = {
            { box = { 2760, 3271, 2795, 3293, 1 } },
          },
        },
        { ["goto"] = "goToFirstFloor", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "talkToKennithAfterKicking",
          when = {
            { box = { 2760, 3271, 2795, 3293, 1 } },
          },
        },
        { ["goto"] = "goToFirstFloor", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "activateCrane",
          when = {
            { box = { 2760, 3271, 2795, 3293, 1 } },
          },
        },
        { ["goto"] = "goToFirstFloor", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "returnWithHolgart",
          when = {
            { box = { 2760, 3271, 2795, 3293, 0 } },
          },
        },
        {
          id = "goDownLadderAgain",
          when = {
            { box = { 2760, 3271, 2795, 3293, 1 } },
          },
        },
        { id = "finishQuest", when = {} },
      },
      trackerValue = 11,
    },
  },
  spec = "1.0",
}
