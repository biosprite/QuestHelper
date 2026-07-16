return {
  id = "regicide",
  title = "Regicide",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "REGICIDE_QUEST" },
  requirements = {
    quests = {
      { title = "Underground Pass" },
    },
    skills = {
      { level = 10, skill = "Crafting" },
      { boostable = true, level = 56, skill = "Agility" },
    },
  },
  itemsRequired = {
    { name = "Bow (not crossbow)" },
    { name = "Arrows (metal, unpoisoned)" },
    { id = 954, name = "Rope", quantity = 2 },
    { id = 952, name = "Spade" },
    { id = 3211, name = "Limestone" },
    { id = 590, name = "Tinderbox" },
    { id = 3224, name = "Strip of cloth" },
    { id = 233, name = "Pestle and mortar" },
    { name = "Gloves which fully cover your hand" },
    { id = 1931, name = "Pot" },
    { id = 453, name = "Coal", quantity = 20 },
    { id = 3228, name = "Cooked rabbit" },
  },
  recommended = {
    items = {
      { id = 48227, name = "Stamina Potions" },
      { id = 179, name = "Antidotes/antipoisons", quantity = -1 },
      { name = "Summer pie as food + agility boost", quantity = -1 },
      { id = 960, name = "Plank" },
      { id = 14759, name = "Falador teleport" },
      { id = -1, name = "Combat Equipment", quantity = -1 },
      { id = 42609, name = "West Ardougne teleport", quantity = 4 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "3 Quest Points",
      "13750 Agility XP",
      "15000 x Coins",
      "Access to Tirannwn & Arandar",
      "Ability to wield the Dragon Halberd",
      "Ability to charter a ship to Port Tyras.",
      "Ability to use Iorwerth Camp teleport scrolls.",
      "Ability to use Zul-Andra teleport scrolls and battle Zulrah.",
    },
  },
  sections = {
    { steps = { "talkToKingLathas" }, name = "Starting out" },
    {
      requirements = {
        { name = "Bow (not crossbow)" },
        { name = "Arrows (metal, unpoisoned)" },
        { id = 954, name = "Rope" },
        { id = 952, name = "Spade" },
        { id = 179, name = "Antidotes/antipoisons", quantity = -1 },
        { id = -1, name = "Combat Equipment", quantity = -1 },
        { name = "Agility boosting items like Summer Pie (+5) or Agility potion (+3)", quantity = 5 },
      },
      recommended = {
        { id = 48227, name = "Stamina Potions" },
      },
      steps = {
        "goThroughUndergroundPass",
        "goTalkToIorwerth",
        "goTalkToTracker",
        "goReturnToIorwerth",
        "goReturnToTracker",
        "goClickTracks",
        "goTalkToTrackerAfterTracks",
        "goDefeatGuard",
        "goIntoTyrasCamp",
        "goToIorwerthAfterCamp",
        "readBigBookOfBangs",
        "goLearnAboutBomb",
      },
      name = "To the Elven Lands",
    },
    {
      requirements = {
        { id = 3211, name = "Limestone" },
        { name = "Gloves which fully cover your hand" },
        { id = 3209, name = "Sulphur" },
        { id = 1931, name = "Pot" },
        { id = 233, name = "Pestle and mortar" },
        { id = 3224, name = "Strip of cloth" },
        { id = 3220, name = "Barrel of coal tar", quantity = 2 },
        { id = 453, name = "Coal", quantity = 20 },
      },
      steps = {
        "useLimestoneOnFurnace",
        "usePestleOnQuicklime",
        "usePestleOnSulphur",
        "talkToChemist",
        "useTarOnFractionalisingStill",
        "operateStill",
        "useQuicklimeOnNaphtha",
        "useGroundSulphurOnNaphtha",
        "useClothOnBarrelBomb",
      },
      name = "Making a bomb",
    },
    {
      requirements = {
        { name = "Bow (not crossbow)" },
        { name = "Arrows (metal, unpoisoned)" },
        { id = 954, name = "Rope" },
        { id = 590, name = "Tinderbox" },
        { id = 952, name = "Spade" },
        { id = 179, name = "Antidotes/antipoisons", quantity = -1 },
        { name = "Barrel bomb (fused)" },
        { id = 3228, name = "Cooked rabbit" },
        { name = "Agility boosting items like Summer Pie (+5) or Agility potion (+3)", quantity = 5 },
      },
      steps = {
        "goThroughUndergroundPassAgain",
        "goGiveRabbitToGuard",
        "useBombOnCatapult",
        "goTalkToIorwerthAfterRegicide",
        "talkToArianwyn",
        "goTalkToLathasToFinish",
      },
      name = "Regicide",
    },
  },
  shared = {
    crossTheBridge = {
      rules = {
        {
          highlights = {
            { coords = { 2480, 9713, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
          },
          text = "Climb-over rockslide.",
          when = {
            { box = { 2473, 9713, 2500, 9720, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2471, 9706, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
          },
          text = "Climb-over rockslide.",
          when = {
            { box = { 2471, 9705, 2481, 9712, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2458, 9712, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
          },
          text = "Climb-over rockslide.",
          when = {
            { box = { 2457, 9704, 2470, 9711, 0 } },
          },
        },
        {
          highlights = {
            { kind = "object", name = "OLDBRIDGE_GUIDEROPE" },
          },
          requires = {
            { name = "Bow (not crossbow)" },
            { name = "Lit Arrow" },
          },
          substeps = {
            { id = "searchBagForCloth" },
            { id = "useClothOnArrow" },
            { id = "lightArrow" },
            { id = "walkNorthEastOfBridge" },
          },
          text = "Wield a lit arrow and shoot the guide-rope.",
          when = {
            {
              all = {
                { box = { 2445, 9719, 2456, 9727, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "walkNorthEastOfBridge",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "lightArrow",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useClothOnArrow",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchBagForCloth",
          when = {
            {
              any = {
                { box = { 2445, 9713, 2467, 9719, 0 } },
                { box = { 2445, 9719, 2456, 9727, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2434, 3315, 0 }, kind = "object", name = "UPASS_CAVEENTRANCE2" },
          },
          requires = {
            { name = "Bow (not crossbow)" },
            { name = "Arrows (metal, unpoisoned)" },
            { id = 954, name = "Rope" },
            { id = 952, name = "Spade" },
          },
          text = "Enter the Underground Pass.",
          when = {},
        },
      },
    },
    descendingDeeper = {
      rules = {
        {
          id = "goThroughPipe",
          when = {
            {
              any = {
                { box = { 2416, 9597, 2432, 9645, 0 } },
                { box = { 2404, 9615, 2420, 9624, 0 } },
              },
            },
          },
        },
        {
          substeps = {
            { id = "pickCellLock" },
            { id = "digMud" },
            { id = "crossLedge" },
            { id = "goThroughPipe" },
          },
          text = "Navigate the maze, or use the shortcut to the south with 50 Thieving.",
          when = {
            {
              any = {
                { box = { 2369, 9616, 2415, 9638, 0 } },
                { box = { 2398, 9639, 2404, 9646, 0 } },
              },
            },
          },
        },
        {
          id = "crossLedge",
          when = {
            { box = { 2374, 9639, 2395, 9647, 0 } },
          },
        },
        {
          id = "digMud",
          when = {
            { box = { 2392, 9650, 2394, 9654, 0 } },
          },
        },
        { id = "pickCellLock", when = {} },
      },
    },
    goClickTracks = {
      rules = {
        {
          id = "clickTracks",
          when = {
            {
              any = {
                { box = { 2232, 3111, 2317, 3173, 0 } },
                { box = { 2221, 3174, 2235, 3190, 0 } },
                { box = { 2196, 3184, 2234, 3202, 0 } },
              },
            },
          },
        },
        {
          id = "goFromLeavesToStickTrap",
          when = {
            {
              any = {
                { box = { 2236, 3173, 2275, 3202, 0 } },
                { box = { 2233, 3203, 2263, 3272, 0 } },
              },
            },
          },
        },
        {
          id = "goFromCaveToLeaves",
          when = {
            { box = { 2265, 3203, 2318, 3237, 0 } },
          },
        },
        {
          id = "goFromCampToLeavesSouth",
          when = {
            {
              any = {
                { box = { 2164, 3194, 2200, 3232, 0 } },
                { box = { 2201, 3203, 2225, 3238, 0 } },
              },
            },
          },
        },
        {
          id = "crossLogFromCamp",
          when = {
            {
              any = {
                { box = { 2187, 3233, 2200, 3267, 0 } },
                { box = { 2201, 3241, 2232, 3267, 0 } },
              },
            },
          },
        },
        { id = "clickTracks", when = {} },
      },
      text = "Click the tracks near the Tracker.",
    },
    goDefeatGuard = {
      rules = {
        {
          highlights = {
            { kind = "npc", name = "REGICIDE_OLD_CAMP_GUARD" },
          },
          text = "Kill the guard.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          highlights = {
            { coords = { 2188, 3170, 0 }, kind = "npc", name = "REGICIDE_TYRAS_CAMP_GUARD" },
          },
          text = "Go through the dense forest north then to the west, and fight the guard there.",
          when = {
            {
              any = {
                { box = { 2161, 3155, 2206, 3193, 0 } },
                { box = { 2207, 3155, 2227, 3179, 0 } },
                { box = { 2126, 3039, 2204, 3154, 0 } },
              },
            },
          },
        },
        { ["goto"] = "goToTyrasCampEntrance", when = {} },
      },
      text = "Climb through the dense forest near the Tracker, and defeat the guard you find. This requires 56 Agility.",
    },
    goGiveRabbitToGuard = {
      rules = {
        {
          highlights = {
            { coords = { 2183, 3185, 0 }, kind = "npc", name = "REGICIDE_TYRAS_LAZY_GUARD" },
            { id = 3228, kind = "item" },
          },
          requires = {
            { id = 3228, name = "Cooked rabbit" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 2161, 3155, 2206, 3193, 0 } },
                { box = { 2207, 3155, 2227, 3179, 0 } },
                { box = { 2126, 3039, 2204, 3154, 0 } },
              },
            },
          },
        },
        { ["goto"] = "goToTyrasCampEntrance", when = {} },
      },
      text = "Go give a cooked rabbit to the guard north of the Tyras Camp.",
    },
    goIntoTyrasCamp = {
      rules = {
        { ["goto"] = "goToTyrasCampEntrance", when = {} },
      },
      text = "Enter the Tyras Camp.",
    },
    goLearnAboutBomb = {
      rules = {
        {
          dialog = { "More options...", "I need a fuse." },
          highlights = {
            { coords = { 2203, 3255, 0 }, kind = "npc", name = "LORD_IORWERTH" },
          },
          text = "Ask Iorwerth about a fuse.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2187, 3233, 2200, 3267, 0 } },
                    { box = { 2201, 3241, 2232, 3267, 0 } },
                  },
                },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
                { eq = 1, varbit = "REGICIDE_BARREL_CHAT" },
              },
            },
          },
        },
        {
          dialog = { "More options...", "I need a barrel." },
          highlights = {
            { coords = { 2203, 3255, 0 }, kind = "npc", name = "LORD_IORWERTH" },
          },
          text = "Ask Iorwerth about a barrel.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2187, 3233, 2200, 3267, 0 } },
                    { box = { 2201, 3241, 2232, 3267, 0 } },
                  },
                },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
              },
            },
          },
        },
        {
          dialog = { "Previous options...", "I need some sulphur." },
          highlights = {
            { coords = { 2203, 3255, 0 }, kind = "npc", name = "LORD_IORWERTH" },
          },
          text = "Ask Iorwerth about sulphur.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2187, 3233, 2200, 3267, 0 } },
                    { box = { 2201, 3241, 2232, 3267, 0 } },
                  },
                },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
              },
            },
          },
        },
        {
          dialog = { "Previous options...", "I need some naphtha." },
          highlights = {
            { coords = { 2203, 3255, 0 }, kind = "npc", name = "LORD_IORWERTH" },
          },
          text = "Ask Iorwerth about naphtha.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2187, 3233, 2200, 3267, 0 } },
                    { box = { 2201, 3241, 2232, 3267, 0 } },
                  },
                },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
              },
            },
          },
        },
        {
          dialog = { "Previous options...", "I need some quicklime." },
          highlights = {
            { coords = { 2203, 3255, 0 }, kind = "npc", name = "LORD_IORWERTH" },
          },
          text = "Ask Iorwerth about quicklime.",
          when = {
            {
              any = {
                { box = { 2187, 3233, 2200, 3267, 0 } },
                { box = { 2201, 3241, 2232, 3267, 0 } },
              },
            },
          },
        },
        { ["goto"] = "pathToIorwerth", when = {} },
      },
      text = "Ask Iorwerth about all the parts needed for the barrel bomb.",
    },
    goMakeQuicklime = {
      rules = {
        {
          id = "usePestleOnQuicklime",
          when = {
            { has = 3213 },
          },
        },
        { id = "useLimestoneOnFurnace", when = {} },
      },
    },
    goReturnToIorwerth = {
      rules = {
        { ["goto"] = "pathToIorwerth", when = {} },
      },
      text = "Return to Lord Iorwerth in the north west of the elven forest.",
    },
    goReturnToTracker = {
      rules = {
        { ["goto"] = "pathToTracker", when = {} },
      },
      text = "Return to the Elven Tracker in the south of the forest.",
    },
    goTalkToIorwerth = {
      rules = {
        { ["goto"] = "pathToIorwerth", when = {} },
      },
      text = "WAIT OUTSIDE AROUND the cave entrance for Idris to appear and talk to her (If Idris does not appear in the couple minutes enter and exit the cave). Afterwards, Go talk to Lord Iorwerth in the north west of the elven forest.",
    },
    goTalkToIorwerthAfterRegicide = {
      rules = {
        {
          highlights = {
            { coords = { 2220, 3154, 0 }, kind = "object", name = "REGICIDE_TRAP_TRIPWIRE" },
          },
          text = "Go to the east, then south to the traps and cross them.",
          when = {
            {
              any = {
                { box = { 2161, 3155, 2206, 3193, 0 } },
                { box = { 2207, 3155, 2227, 3179, 0 } },
                { box = { 2126, 3039, 2204, 3154, 0 } },
              },
            },
          },
        },
        { ["goto"] = "pathToIorwerth", when = {} },
      },
      text = "Report back to Lord Iorwerth.",
    },
    goTalkToTracker = {
      rules = {
        { ["goto"] = "pathToTracker", when = {} },
      },
      text = "Go talk to the Elven Tracker in the south of the forest.",
    },
    goTalkToTrackerAfterTracks = {
      rules = {
        { ["goto"] = "pathToTracker", when = {} },
      },
      text = "Talk to the Elven Tracker again.",
    },
    goThroughUndergroundPass = {
      rules = {
        { ["goto"] = "travelThroughPassSection3", when = {} },
      },
      text = "Traverse the Underground Pass.",
    },
    goThroughUndergroundPassAgain = {
      rules = {
        { ["goto"] = "travelThroughPassSection3", when = {} },
      },
      text = "Traverse the Underground Pass again.",
    },
    goToIorwerthAfterCamp = {
      rules = {
        {
          ["goto"] = "pathToIorwerth",
          when = {
            {
              all = {
                { has = { 3220, 3220 }, quantity = 2 },
                { has = 3209 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2261, 3130, 0 }, kind = "object", name = "REGICIDE_SULPHAR2" },
          },
          text = "Pick up some sulphur.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2232, 3111, 2317, 3173, 0 } },
                    { box = { 2221, 3174, 2235, 3190, 0 } },
                    { box = { 2196, 3184, 2234, 3202, 0 } },
                  },
                },
                { has = { 3220, 3220 }, quantity = 2 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2263, 3127, 0 }, kind = "object", name = "REGICIDE_TAR_COLLECTION" },
          },
          text = "Fill the barrels from the waste to the south.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2232, 3111, 2317, 3173, 0 } },
                    { box = { 2221, 3174, 2235, 3190, 0 } },
                    { box = { 2196, 3184, 2234, 3202, 0 } },
                  },
                },
                { has = { 3216, 3220, 3221 }, quantity = 2 },
              },
            },
          },
        },
        {
          id = "climbThroughForest",
          when = {
            {
              all = {
                { box = { 2205, 3115, 2236, 3154, 0 } },
                { has = { 3216, 3220, 3221 }, quantity = 2 },
              },
            },
          },
        },
        {
          id = "goFromTyrasToTrap",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2161, 3155, 2206, 3193, 0 } },
                    { box = { 2207, 3155, 2227, 3179, 0 } },
                    { box = { 2126, 3039, 2204, 3154, 0 } },
                  },
                },
                { has = { 3216, 3220, 3221 }, quantity = 2 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2190, 3144, 0 }, kind = "tile" },
          },
          requires = {
            { id = 3216, name = "Barrel", quantity = 2 },
          },
          text = "Take 2 barrels from the Tyras Camp.",
          when = {
            {
              any = {
                { box = { 2161, 3155, 2206, 3193, 0 } },
                { box = { 2207, 3155, 2227, 3179, 0 } },
                { box = { 2126, 3039, 2204, 3154, 0 } },
              },
            },
          },
        },
        { ["goto"] = "goToTyrasCampEntrance", when = {} },
      },
      text = "Fill some barrels with tar, pick up some sulphur there, and then return to Lord Iorwerth.",
    },
    goToTyrasCampEntrance = {
      rules = {
        {
          highlights = {
            { coords = { 2220, 3154, 0 }, kind = "object", name = "REGICIDE_TRAP_TRIPWIRE" },
          },
          text = "Cross the tripwire to the north. It may poison you if you fail it.",
          when = {
            { box = { 2205, 3115, 2236, 3154, 0 } },
          },
        },
        {
          id = "climbThroughForest",
          when = {
            {
              any = {
                { box = { 2232, 3111, 2317, 3173, 0 } },
                { box = { 2221, 3174, 2235, 3190, 0 } },
                { box = { 2196, 3184, 2234, 3202, 0 } },
              },
            },
          },
        },
        {
          id = "goFromLeavesToStickTrap",
          when = {
            {
              any = {
                { box = { 2236, 3173, 2275, 3202, 0 } },
                { box = { 2233, 3203, 2263, 3272, 0 } },
              },
            },
          },
        },
        {
          id = "goFromCaveToLeaves",
          when = {
            { box = { 2265, 3203, 2318, 3237, 0 } },
          },
        },
        {
          id = "goFromCampToLeavesSouth",
          when = {
            {
              any = {
                { box = { 2164, 3194, 2200, 3232, 0 } },
                { box = { 2201, 3203, 2225, 3238, 0 } },
              },
            },
          },
        },
        {
          id = "crossLogFromCamp",
          when = {
            {
              any = {
                { box = { 2187, 3233, 2200, 3267, 0 } },
                { box = { 2201, 3241, 2232, 3267, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2190, 3144, 0 }, kind = "tile" },
          },
          text = "Enter the Tyras Camp.",
          when = {},
        },
      },
    },
    pathToIorwerth = {
      rules = {
        {
          highlights = {
            { coords = { 2201, 3237, 0 }, kind = "object", name = "REGICIDE_LOGBALANCE1_START" },
          },
          text = "Cross the log to the north to the Iorwerth Camp.",
          when = {
            {
              any = {
                { box = { 2164, 3194, 2200, 3232, 0 } },
                { box = { 2201, 3203, 2225, 3238, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2209, 3202, 0 }, kind = "object", name = "REGICIDE_PITFALL_SIDE" },
          },
          text = "Go north, and jump over the leaves.",
          when = {
            {
              any = {
                { box = { 2232, 3111, 2317, 3173, 0 } },
                { box = { 2221, 3174, 2235, 3190, 0 } },
                { box = { 2196, 3184, 2234, 3202, 0 } },
              },
            },
          },
        },
        {
          id = "climbThroughForest",
          when = {
            { box = { 2205, 3115, 2236, 3154, 0 } },
          },
        },
        {
          id = "goFromTyrasToTrap",
          when = {
            {
              any = {
                { box = { 2161, 3155, 2206, 3193, 0 } },
                { box = { 2207, 3155, 2227, 3179, 0 } },
                { box = { 2126, 3039, 2204, 3154, 0 } },
              },
            },
          },
        },
        {
          id = "goFromLeavesToStickTrap",
          when = {
            {
              any = {
                { box = { 2236, 3173, 2275, 3202, 0 } },
                { box = { 2233, 3203, 2263, 3272, 0 } },
              },
            },
          },
        },
        {
          id = "goFromCaveToLeaves",
          when = {
            { box = { 2265, 3203, 2318, 3237, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2203, 3255, 0 }, kind = "npc", name = "LORD_IORWERTH" },
          },
          text = "",
          when = {},
        },
      },
    },
    pathToTracker = {
      rules = {
        {
          id = "talkToTracker",
          when = {
            {
              any = {
                { box = { 2232, 3111, 2317, 3173, 0 } },
                { box = { 2221, 3174, 2235, 3190, 0 } },
                { box = { 2196, 3184, 2234, 3202, 0 } },
              },
            },
          },
        },
        {
          id = "goFromLeavesToStickTrap",
          when = {
            {
              any = {
                { box = { 2236, 3173, 2275, 3202, 0 } },
                { box = { 2233, 3203, 2263, 3272, 0 } },
              },
            },
          },
        },
        {
          id = "goFromCaveToLeaves",
          when = {
            { box = { 2265, 3203, 2318, 3237, 0 } },
          },
        },
        {
          id = "goFromCampToLeavesSouth",
          when = {
            {
              any = {
                { box = { 2164, 3194, 2200, 3232, 0 } },
                { box = { 2201, 3203, 2225, 3238, 0 } },
              },
            },
          },
        },
        {
          id = "crossLogFromCamp",
          when = {
            {
              any = {
                { box = { 2187, 3233, 2200, 3267, 0 } },
                { box = { 2201, 3241, 2232, 3267, 0 } },
              },
            },
          },
        },
        { id = "talkToTracker", when = {} },
      },
    },
    theUndergroundPass = {
      rules = {
        {
          id = "collectPlank",
          when = {
            {
              ["not"] = { has = 960 },
            },
          },
        },
        {
          highlights = {
            { coords = { 2463, 9699, 0 }, kind = "object", name = "OBSTICAL_ROCKSWING_NOROPE" },
            { id = 954, kind = "item" },
          },
          requires = {
            { id = 954, name = "Rope" },
          },
          substeps = {
            { id = "collectPlank" },
          },
          text = "Swing across the pit with a rope.",
          when = {
            {
              any = {
                { box = { 2431, 9684, 2443, 9728, 0 } },
                { box = { 2439, 9691, 2463, 9703, 0 } },
              },
            },
          },
        },
        {
          id = "climbOverRockslide4",
          when = {
            { box = { 2463, 9691, 2493, 9709, 0 } },
          },
        },
        {
          id = "climbOverRockslide5",
          when = {
            { box = { 2482, 9668, 2494, 9690, 0 } },
          },
        },
        {
          substeps = {
            { id = "climbOverRockslide4" },
            { id = "climbOverRockslide5" },
            { id = "pullLeverAfterGrid" },
          },
          text = "Cross the grid by trial and error. The correct path is the same as it was during Underground Pass.",
          when = {
            { box = { 2467, 9672, 2482, 9684, 0 } },
          },
        },
        {
          id = "pullLeverAfterGrid",
          when = {
            { box = { 2466, 9672, 2466, 9683, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2443, 9678, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
          },
          substeps = {
            { id = "passTrap2" },
            { id = "passTrap3" },
            { id = "passTrap4" },
            { id = "passTrap5" },
          },
          text = "Either disable or walk past the traps.",
          when = {
            { box = { 2444, 9668, 2465, 9690, 0 } },
          },
        },
        {
          id = "passTrap2",
          when = {
            { box = { 2441, 9676, 2442, 9678, 0 } },
          },
        },
        {
          id = "passTrap3",
          when = {
            { box = { 2436, 9675, 2439, 9683, 0 } },
          },
        },
        {
          id = "passTrap4",
          when = {
            { box = { 2433, 9675, 2434, 9677, 0 } },
          },
        },
        {
          id = "passTrap5",
          when = {
            { box = { 2431, 9675, 2431, 9677, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2417, 9675, 0 }, kind = "object", name = "CAVE_WELL" },
          },
          text = "Climb down the well.",
          when = {},
        },
      },
    },
    travelThroughPassSection3 = {
      rules = {
        {
          highlights = {
            { coords = { 2336, 9793, 0 }, kind = "object", name = "CAVEWALLTUNNEL_UPASS_UP" },
          },
          text = "Return up to Iban's Cavern.",
          when = {
            { box = { 2304, 9789, 2365, 9921, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2313, 9624, 0 }, kind = "object", name = "REGICIDE_VOYAGE_TEMPLE_EXIT" },
          },
          text = "Leave the cave.",
          when = {
            { box = { 2311, 9608, 2354, 9637, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2009, 4712, 1 }, kind = "object", name = "REGICIDE_VOYAGE_TEMPLE_WELL1" },
          },
          text = "Enter the well.",
          when = {
            { box = { 1999, 4704, 2015, 4717, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2144, 4648, 1 }, kind = "object", name = "UPASS_TEMPLEDOOR_CLOSED_RIGHT" },
          },
          text = "Enter the central area from the north east corner of the area.",
          when = {
            { box = { 2110, 4544, 2177, 4739, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2369, 9720, 0 }, kind = "object", name = "CAVETEMPLEDOOR2R" },
          },
          text = "Open the door at the end of the path.",
          when = {
            {
              any = {
                { box = { 2369, 9666, 2379, 9728, 0 } },
                { box = { 2379, 9693, 2413, 9728, 0 } },
                { box = { 2414, 9705, 2429, 9728, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2375, 9611, 0 }, kind = "object", name = "UPASS_UNICORN_DOORL" },
          },
          text = "Enter the tunnel.",
          when = {
            { box = { 2366, 9586, 2390, 9612, 0 } },
          },
        },
        {
          ["goto"] = "descendingDeeper",
          when = {
            { box = { 2365, 9590, 2430, 9661, 0 } },
          },
        },
        {
          ["goto"] = "theUndergroundPass",
          when = {
            {
              any = {
                { box = { 2431, 9660, 2443, 9728, 0 } },
                { box = { 2444, 9660, 2494, 9703, 0 } },
                { box = { 2485, 9704, 2494, 9707, 0 } },
                { box = { 2380, 9663, 2430, 9698, 0 } },
              },
            },
          },
        },
        { ["goto"] = "crossTheBridge", when = {} },
      },
    },
  },
  stepDefs = {
    clickTracks = {
      id = "clickTracks",
      highlights = {
        { coords = { 2241, 3150, 0 }, kind = "object", name = "REGICIDE_OLD_CAMP_FOOTPRINTS" },
      },
      text = "",
    },
    climbOverRockslide4 = {
      id = "climbOverRockslide4",
      highlights = {
        { coords = { 2491, 9691, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
      },
      text = "Climb-over rockslide",
    },
    climbOverRockslide5 = {
      id = "climbOverRockslide5",
      highlights = {
        { coords = { 2482, 9679, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
      },
      text = "Climb-over rockslide",
    },
    climbThroughForest = {
      id = "climbThroughForest",
      highlights = {
        { coords = { 2239, 3149, 0 }, kind = "object", name = "REGICIDE_CROSS_OVER3" },
      },
      text = "",
    },
    collectPlank = {
      id = "collectPlank",
      highlights = {
        { coords = { 2435, 9726, 0 }, kind = "tile" },
      },
      requires = {
        { id = 960, name = "Plank" },
      },
      text = "Pick up the plank in the north room.",
    },
    crossLedge = {
      id = "crossLedge",
      highlights = {
        { coords = { 2374, 9644, 0 }, kind = "object", name = "UPASS_LEDGE" },
      },
      text = "Cross the ledge.",
    },
    crossLogFromCamp = {
      id = "crossLogFromCamp",
      highlights = {
        { coords = { 2197, 3237, 0 }, kind = "object", name = "REGICIDE_LOGBALANCE1_START" },
      },
      text = "Cross the log from the camp.",
    },
    digMud = {
      id = "digMud",
      highlights = {
        { coords = { 2393, 9650, 0 }, kind = "object", name = "UPASS_MUD" },
        { id = 952, kind = "item" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Dig the loose mud.",
    },
    goFromCampToLeavesSouth = {
      id = "goFromCampToLeavesSouth",
      highlights = {
        { coords = { 2209, 3204, 0 }, kind = "object", name = "REGICIDE_PITFALL_SIDE" },
      },
      text = "Go south, and jump over the leaves.",
    },
    goFromCaveToLeaves = {
      id = "goFromCaveToLeaves",
      highlights = {
        { coords = { 2268, 3204, 0 }, kind = "object", name = "REGICIDE_PITFALL_CORNER" },
      },
      text = "Follow the path along and hop over the leaves.",
    },
    goFromLeavesToStickTrap = {
      id = "goFromLeavesToStickTrap",
      highlights = {
        { coords = { 2236, 3181, 0 }, kind = "object", name = "REGICIDE_TRAP_WOODSPRING" },
      },
      text = "Head west, and cross the sticks there. To do so without failing, stand next to them and spam-click it until you cross it.",
    },
    goFromTyrasToTrap = {
      id = "goFromTyrasToTrap",
      highlights = {
        { coords = { 2220, 3154, 0 }, kind = "object", name = "REGICIDE_TRAP_TRIPWIRE" },
      },
      text = "Return back out the camp, to the east, then south to the traps and cross them.",
    },
    goTalkToLathasToFinish = {
      id = "goTalkToLathasToFinish",
      rules = {
        {
          id = "talkToKingLathas",
          when = {
            { box = { 2568, 3283, 2591, 3310, 1 } },
          },
        },
        { id = "goToArdougneCastleFloor2", when = {} },
      },
      text = "Report back to King Lathas to finish the quest.",
    },
    goThroughPipe = {
      id = "goThroughPipe",
      highlights = {
        { coords = { 2418, 9605, 0 }, kind = "object", name = "UPASS_PIPE6" },
      },
      text = "Enter the pipe to the next section.",
    },
    goToArdougneCastleFloor2 = {
      id = "goToArdougneCastleFloor2",
      highlights = {
        { coords = { 2572, 3296, 0 }, kind = "object", name = "STAIRS" },
      },
      text = "Go to the second floor of Ardougne Castle.",
    },
    lightArrow = {
      id = "lightArrow",
      highlights = {
        { coords = { 2451, 9715, 0 }, kind = "object", name = "FIRE" },
      },
      requires = {
        { name = "Fire Arrow" },
      },
      text = "Light the fire arrow.",
    },
    operateStill = {
      id = "operateStill",
      highlights = {
        { coords = { 2927, 3212, 0 }, kind = "object", name = "REGICIDE_FRACTIONALIZING_STILL" },
      },
      info = {
        "1. Turn the tar regulator valve all the way to the right.",
        "2. Wait until the pressure is in the green, then turn the pressure valve to the middle.",
        "3. Add 2 coal, and then 1 additional coal whenever the heat gauge falls below the green zone until the tar is distilled.",
      },
      text = "Operate the still. To properly distill the barrel: ",
    },
    passTrap2 = {
      id = "passTrap2",
      highlights = {
        { coords = { 2440, 9678, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
      },
      text = "Either disable or walk past the traps.",
    },
    passTrap3 = {
      id = "passTrap3",
      highlights = {
        { coords = { 2435, 9676, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
      },
      text = "Either disable or walk past the traps.",
    },
    passTrap4 = {
      id = "passTrap4",
      highlights = {
        { coords = { 2432, 9676, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
      },
      text = "Either disable or walk past the traps.",
    },
    passTrap5 = {
      id = "passTrap5",
      highlights = {
        { coords = { 2430, 9676, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
      },
      text = "Either disable or walk past the traps.",
    },
    pickCellLock = {
      id = "pickCellLock",
      highlights = {
        { coords = { 2393, 9655, 0 }, kind = "object", name = "CAVE_RAILINGS2" },
      },
      text = "Pick the lock to enter the cell.",
    },
    pullLeverAfterGrid = {
      id = "pullLeverAfterGrid",
      highlights = {
        { kind = "object", name = "PORTCULLIS_LEVER_UP" },
      },
      text = "Pull the lever to raise the gate.",
    },
    readBigBookOfBangs = {
      id = "readBigBookOfBangs",
      requires = {
        { id = 3230, name = "Big book of bangs" },
      },
      text = "Read the big book of bangs.",
    },
    searchBagForCloth = {
      id = "searchBagForCloth",
      highlights = {
        { coords = { 2452, 9715, 0 }, kind = "object", name = "UPASS_GEAR" },
      },
      text = "Search the abandoned equipment for an oily cloth.",
    },
    talkToArianwyn = {
      id = "talkToArianwyn",
      highlights = {
        { coords = { 2582, 3298, 0 }, kind = "npc", name = "REGICIDE_GOOD_ELF3" },
      },
      requires = {
        { id = 3207, name = "Iorwerth's message" },
      },
      text = "Talk to Arianwyn outside Ardougne Castle.",
    },
    talkToChemist = {
      id = "talkToChemist",
      dialog = { "Your quest." },
      highlights = {
        { coords = { 2933, 3210, 0 }, kind = "npc", name = "CHEMIST" },
      },
      requires = {
        { id = 3220, name = "Barrel of coal tar", quantity = 2 },
        { id = 453, name = "Coal", quantity = 20 },
      },
      text = "Talk to the Chemist in Rimmington.",
    },
    talkToKingLathas = {
      id = "talkToKingLathas",
      dialog = { "I assume you have a plan?", "I can handle it.", "Yes." },
      highlights = {
        { coords = { 2578, 3293, 1 }, kind = "npc", name = "KINGLATHAS" },
      },
      substeps = {
        { id = "goToArdougneCastleFloor2" },
      },
      text = "Talk to King Lathas.",
    },
    talkToTracker = {
      id = "talkToTracker",
      highlights = {
        { coords = { 2258, 3148, 0 }, kind = "npc", name = "REGICIDE_OLD_CAMP_TRACKER" },
      },
      text = "",
    },
    useBombOnCatapult = {
      id = "useBombOnCatapult",
      highlights = {
        { coords = { 2184, 3185, 0 }, kind = "object", name = "REGICIDE_CATAPULT_RIGHT" },
      },
      requires = {
        { name = "Barrel bomb (fused)" },
      },
      text = "Use the barrel bomb on the catapult.",
    },
    useClothOnArrow = {
      id = "useClothOnArrow",
      requires = {
        { name = "Oily Cloth" },
        { name = "Arrows (metal, unpoisoned)" },
      },
      text = "Use the oily cloth on an arrow.",
    },
    useClothOnBarrelBomb = {
      id = "useClothOnBarrelBomb",
      requires = {
        { id = 3224, name = "Strip of cloth" },
        { id = 3218, name = "Barrel bomb (unfused)" },
      },
      text = "Use the cloth on the barrel bomb.",
    },
    useGroundSulphurOnNaphtha = {
      id = "useGroundSulphurOnNaphtha",
      requires = {
        { id = 3215, name = "Ground sulphur" },
        { name = "Naphtha mix" },
      },
      text = "Add the ground sulphur to the naphtha mix.",
    },
    useLimestoneOnFurnace = {
      id = "useLimestoneOnFurnace",
      requires = {
        { id = 3211, name = "Limestone" },
        { name = "Gloves which fully cover your hand" },
      },
      text = "Use some limestone on a furnace whilst wearing gloves.",
    },
    usePestleOnQuicklime = {
      id = "usePestleOnQuicklime",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 3213, name = "Quicklime" },
        { id = 1931, name = "Pot" },
      },
      text = "Use a pestle and mortar on the quicklime with a pot in your inventory.",
    },
    usePestleOnSulphur = {
      id = "usePestleOnSulphur",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 3209, name = "Sulphur" },
      },
      text = "Use a pestle and mortar on some sulphur.",
    },
    useQuicklimeOnNaphtha = {
      id = "useQuicklimeOnNaphtha",
      requires = {
        { id = 3214, name = "Pot of quicklime" },
        { id = 3221, name = "Barrel of naphtha" },
      },
      text = "Make another barrel of naphtha for Mourning's End if you'd like, then add the quicklime to the naphtha.",
    },
    useTarOnFractionalisingStill = {
      id = "useTarOnFractionalisingStill",
      highlights = {
        { coords = { 2927, 3212, 0 }, kind = "object", name = "REGICIDE_FRACTIONALIZING_STILL" },
        { id = 3220, kind = "item" },
      },
      requires = {
        { id = 3220, name = "Barrel of coal tar" },
      },
      text = "Use a barrel of coal on the still outside the Chemist's house.",
    },
    walkNorthEastOfBridge = {
      id = "walkNorthEastOfBridge",
      highlights = {
        { coords = { 2447, 9722, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Lit Arrow" },
      },
      text = "Walk to the room north of Koftik.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToKingLathas",
          when = {
            { box = { 2568, 3283, 2591, 3310, 1 } },
          },
        },
        { id = "goToArdougneCastleFloor2", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToKingLathas",
          when = {
            { box = { 2568, 3283, 2591, 3310, 1 } },
          },
        },
        { id = "goToArdougneCastleFloor2", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          highlights = {
            { kind = "npc", name = "REGICIDE_GOOD_ELF1" },
          },
          text = "Talk to Idris.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          ["goto"] = "goTalkToIorwerth",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2572, 3296, 1 }, kind = "object", name = "STAIRSTOP" },
          },
          text = "Enter the Underground Pass.",
          when = {
            { box = { 2568, 3283, 2591, 3310, 1 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          highlights = {
            { kind = "npc", name = "REGICIDE_GOOD_ELF1" },
          },
          text = "Talk to Idris.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          ["goto"] = "goTalkToIorwerth",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2572, 3296, 1 }, kind = "object", name = "STAIRSTOP" },
          },
          text = "Enter the Underground Pass.",
          when = {
            { box = { 2568, 3283, 2591, 3310, 1 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "goTalkToTracker",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          ["goto"] = "goReturnToTracker",
          when = {
            {
              all = {
                { box = { 2113, 3076, 2390, 3334, 0 } },
                { has = 3208 },
              },
            },
          },
        },
        {
          ["goto"] = "goReturnToIorwerth",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          ["goto"] = "goClickTracks",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          ["goto"] = "goTalkToTrackerAfterTracks",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          ["goto"] = "goDefeatGuard",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          ["goto"] = "goIntoTyrasCamp",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          ["goto"] = "goToIorwerthAfterCamp",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "useBombOnCatapult",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2113, 3076, 2390, 3334, 0 } },
                { eq = 1, varbit = "REGICIDE_GIVEN_RABBIT" },
              },
            },
          },
        },
        {
          ["goto"] = "goGiveRabbitToGuard",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2113, 3076, 2390, 3334, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "goThroughUndergroundPassAgain",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useClothOnBarrelBomb",
          when = {
            {
              all = {
                { eq = 1, varbit = "REGICIDE_READ_BOOK" },
                { eq = 1, varbit = "REGICIDE_FUSE_CHAT" },
                { eq = 1, varbit = "REGICIDE_BARREL_CHAT" },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
                { has = 3218 },
              },
            },
          },
        },
        {
          id = "useGroundSulphurOnNaphtha",
          when = {
            {
              all = {
                { eq = 1, varbit = "REGICIDE_READ_BOOK" },
                { eq = 1, varbit = "REGICIDE_FUSE_CHAT" },
                { eq = 1, varbit = "REGICIDE_BARREL_CHAT" },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useQuicklimeOnNaphtha",
          when = {
            {
              all = {
                { eq = 1, varbit = "REGICIDE_READ_BOOK" },
                { eq = 1, varbit = "REGICIDE_FUSE_CHAT" },
                { eq = 1, varbit = "REGICIDE_BARREL_CHAT" },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
                { has = 3221 },
              },
            },
          },
        },
        {
          id = "operateStill",
          when = {
            {
              all = {
                { eq = 1, varbit = "REGICIDE_READ_BOOK" },
                { eq = 1, varbit = "REGICIDE_FUSE_CHAT" },
                { eq = 1, varbit = "REGICIDE_BARREL_CHAT" },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
                { eq = 1, varbit = "REGICIDE_HAD_TAR" },
              },
            },
          },
        },
        {
          id = "useTarOnFractionalisingStill",
          when = {
            {
              all = {
                { eq = 1, varbit = "REGICIDE_READ_BOOK" },
                { eq = 1, varbit = "REGICIDE_FUSE_CHAT" },
                { eq = 1, varbit = "REGICIDE_BARREL_CHAT" },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
                {
                  all = {
                    { has = 3214 },
                  },
                  once = true,
                },
                { eq = 1, varbit = "REGICIDE_CHEMIST_CHAT" },
              },
            },
          },
        },
        {
          id = "talkToChemist",
          when = {
            {
              all = {
                { eq = 1, varbit = "REGICIDE_READ_BOOK" },
                { eq = 1, varbit = "REGICIDE_FUSE_CHAT" },
                { eq = 1, varbit = "REGICIDE_BARREL_CHAT" },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
                {
                  all = {
                    { has = 3214 },
                  },
                  once = true,
                },
                {
                  all = {
                    { has = 3215 },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "usePestleOnSulphur",
          when = {
            {
              all = {
                { eq = 1, varbit = "REGICIDE_READ_BOOK" },
                { eq = 1, varbit = "REGICIDE_FUSE_CHAT" },
                { eq = 1, varbit = "REGICIDE_BARREL_CHAT" },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
                {
                  all = {
                    { has = 3214 },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "goMakeQuicklime",
          when = {
            {
              all = {
                { eq = 1, varbit = "REGICIDE_READ_BOOK" },
                { eq = 1, varbit = "REGICIDE_FUSE_CHAT" },
                { eq = 1, varbit = "REGICIDE_BARREL_CHAT" },
                { eq = 1, varbit = "REGICIDE_QUICKLIME_CHAT" },
                { eq = 1, varbit = "REGICIDE_SULPHUR_CHAT" },
                { eq = 1, varbit = "REGICIDE_NAPHTHA_CHAT" },
              },
            },
          },
        },
        {
          ["goto"] = "goLearnAboutBomb",
          when = {
            {
              all = {
                { eq = 1, varbit = "REGICIDE_READ_BOOK" },
              },
            },
          },
        },
        { id = "readBigBookOfBangs", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          ["goto"] = "goTalkToIorwerthAfterRegicide",
          when = {
            { box = { 2113, 3076, 2390, 3334, 0 } },
          },
        },
        { ["goto"] = "goThroughUndergroundPass", when = {} },
      },
      trackerValue = 12,
    },
    { id = "talkToArianwyn", trackerValue = 13 },
    {
      id = "goTalkToLathasToFinish",
      rules = {
        {
          id = "talkToKingLathas",
          when = {
            { box = { 2568, 3283, 2591, 3310, 1 } },
          },
        },
        { id = "goToArdougneCastleFloor2", when = {} },
      },
      text = "Report back to King Lathas to finish the quest.",
      trackerValue = 14,
    },
  },
  spec = "1.0",
}
