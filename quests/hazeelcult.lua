return {
  id = "hazeel_cult",
  title = "Hazeel Cult",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "HAZEELCULTQUEST" },
  recommended = {
    items = {
      { name = "Ardougne cloak for Monastery teleport" },
    },
  },
  enemies = {
    { name = "Alomone (level 13) if taking Ceril's side" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "1500 Thieving XP",
      "2000 x (2,005 if siding with Ceril) Coins",
      "1 x Hazeel's mark (if you sided with Hazeel)",
      "1 x Carnillean armour (if you sided with Ceril)",
    },
  },
  sections = {
    { steps = { "topStep", "enterCave", "talkToClivet" }, name = "Starting off" },
    {
      steps = {
        "leaveCaveForValves",
        "turnValve1",
        "turnValve2",
        "turnValve3",
        "turnValve4",
        "turnValve5",
        "enterCaveAfterValvesForCeril",
        "boardRaftToKill",
        "talkToAlomoneToKill",
        "killAlomone",
        "retrieveArmourFromChest",
        "talkToCerilAfterKilling",
        "talkToJonesAfterKilling",
        "searchCupboardForEvidence",
        "talkToCerilToFinish",
      },
      name = "Siding with Ceril",
    },
    {
      steps = {
        "getPoison",
        "leaveCaveWithPoison",
        "enterKitchen",
        "usePoisonOnRange",
        "leaveKitchen",
        "talkToCerilAfterPoison",
        "turnValve1",
        "turnValve2",
        "turnValve3",
        "turnValve4",
        "turnValve5",
        "talkToClivetAfterPoison",
        "boardRaftAfterPoison",
        "talkToAlomone",
        "searchCrateForKey",
        "leaveKitchenWithKey",
        "goToF1WithKey",
        "climbLadderWithKey",
        "searchChestForScroll",
        "giveAlomoneScroll",
      },
      name = "Siding with Hazeel",
    },
  },
  shared = {
    cerilSteps = {
      rules = {
        {
          id = "talkToCerilToFinish",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "HAZEELCULT_JONES_CUTSCENE" },
              },
            },
          },
        },
        {
          id = "searchCupboardForEvidence",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2564, 3267, 2576, 3275, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToCupboard",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "leaveCaveAfterKilling",
          when = {
            {
              all = {
                { box = { 2565, 9679, 2571, 9685, 0 } },
                {
                  any = {
                    { eq = 1, varbit = "HAZEELCULT_GIVEN_ARMOUR" },
                    { has = 2405 },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnOnRaftAfterKilling",
          when = {
            {
              all = {
                { box = { 2600, 9666, 2615, 9693, 0 } },
                {
                  any = {
                    { eq = 1, varbit = "HAZEELCULT_GIVEN_ARMOUR" },
                    { has = 2405 },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToCerilAfterKilling",
          when = {
            {
              any = {
                { eq = 1, varbit = "HAZEELCULT_GIVEN_ARMOUR" },
                { has = 2405 },
              },
            },
          },
        },
        {
          id = "retrieveArmourFromChest",
          when = {
            {
              all = {
                { box = { 2600, 9666, 2615, 9693, 0 } },
                { eq = 2, varbit = "HAZEELCULT_ALOMONE_VIS" },
              },
            },
          },
        },
        {
          id = "killAlomone",
          when = {
            {
              all = {
                { box = { 2600, 9666, 2615, 9693, 0 } },
                { eq = 1, varbit = "HAZEELCULT_ALOMONE_VIS" },
              },
            },
          },
        },
        {
          id = "talkToAlomoneToKill",
          when = {
            {
              all = {
                { box = { 2600, 9666, 2615, 9693, 0 } },
              },
            },
          },
        },
        {
          id = "boardRaftToKill",
          when = {
            {
              all = {
                { box = { 2565, 9679, 2571, 9685, 0 } },
                { eq = 1, varbit = "SEWERVALVES1" },
                { eq = 1, varbit = "SEWERVALVES2" },
                { eq = 1, varbit = "SEWERVALVES3" },
                { eq = 1, varbit = "SEWERVALVES4" },
                { eq = 1, varbit = "SEWERVALVES5" },
              },
            },
          },
        },
        {
          id = "enterCaveAfterValvesForCeril",
          when = {
            {
              all = {
                { eq = 1, varbit = "SEWERVALVES1" },
                { eq = 1, varbit = "SEWERVALVES2" },
                { eq = 1, varbit = "SEWERVALVES3" },
                { eq = 1, varbit = "SEWERVALVES4" },
                { eq = 1, varbit = "SEWERVALVES5" },
              },
            },
          },
        },
        {
          id = "leaveCaveForValves",
          when = {
            { box = { 2565, 9679, 2571, 9685, 0 } },
          },
        },
        { ["goto"] = "valveStepsCeril", when = {} },
      },
    },
    goTalkAfterPoison = {
      rules = {
        {
          id = "leaveKitchen",
          when = {
            { box = { 2535, 9692, 2550, 9703, 0 } },
          },
        },
        { id = "talkToCerilAfterPoison", when = {} },
      },
    },
    hazeel4GoPoisonSteps = {
      rules = {
        {
          id = "usePoisonOnRange",
          when = {
            { box = { 2535, 9692, 2550, 9703, 0 } },
          },
        },
        {
          id = "leaveCaveWithPoison",
          when = {
            { box = { 2565, 9679, 2571, 9685, 0 } },
          },
        },
        { id = "enterKitchen", when = {} },
      },
    },
    hazeelSteps = {
      rules = {
        {
          id = "giveAlomoneScroll",
          when = {
            {
              all = {
                { box = { 2600, 9666, 2615, 9693, 0 } },
                {
                  any = {
                    { has = 2403 },
                    { eq = 1, varbit = "HAZEELCULT_GIVEN_SCROLL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "boardRaftWithScroll",
          when = {
            {
              all = {
                { box = { 2565, 9679, 2571, 9685, 0 } },
                {
                  any = {
                    { has = 2403 },
                    { eq = 1, varbit = "HAZEELCULT_GIVEN_SCROLL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "knockOnWallToExit",
          when = {
            {
              all = {
                { box = { 2564, 3267, 2576, 3275, 1 } },
                {
                  any = {
                    { has = 2403 },
                    { eq = 1, varbit = "HAZEELCULT_GIVEN_SCROLL" },
                  },
                },
                { box = { 2571, 3271, 2573, 3271, 1 } },
              },
            },
          },
        },
        {
          id = "goF1ToF0WithScroll",
          when = {
            {
              all = {
                { box = { 2564, 3267, 2576, 3275, 1 } },
                {
                  any = {
                    { has = 2403 },
                    { eq = 1, varbit = "HAZEELCULT_GIVEN_SCROLL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goF2ToF1WithScroll",
          when = {
            {
              all = {
                { box = { 2564, 3267, 2576, 3275, 2 } },
                {
                  any = {
                    { has = 2403 },
                    { eq = 1, varbit = "HAZEELCULT_GIVEN_SCROLL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterCaveWithScroll",
          when = {
            {
              any = {
                { has = 2403 },
                { eq = 1, varbit = "HAZEELCULT_GIVEN_SCROLL" },
              },
            },
          },
        },
        {
          id = "searchChestForScroll",
          when = {
            {
              all = {
                { box = { 2564, 3267, 2576, 3275, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "climbLadderWithKey",
          when = {
            {
              all = {
                { box = { 2564, 3267, 2576, 3275, 1 } },
                { UNSUPPORTED = true },
                { box = { 2571, 3271, 2573, 3271, 1 } },
              },
            },
          },
        },
        {
          id = "knockOnWall",
          when = {
            {
              all = {
                { box = { 2564, 3267, 2576, 3275, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveKitchenWithKey",
          when = {
            {
              all = {
                { box = { 2535, 9692, 2550, 9703, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goToF1WithKey",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchCrateForKey",
          when = {
            { box = { 2535, 9692, 2550, 9703, 0 } },
          },
        },
        {
          id = "leaveCaveAfterAlomone",
          when = {
            { box = { 2565, 9679, 2571, 9685, 0 } },
          },
        },
        {
          id = "returnOnRaftAfterAlomone",
          when = {
            { box = { 2600, 9666, 2615, 9693, 0 } },
          },
        },
        { id = "enterKitchenAfterButler", when = {} },
      },
    },
    valveStepsCeril = {
      rules = {
        {
          id = "turnValve1",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES1" },
                },
                { box = { 2560, 3245, 2565, 3251, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve1NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES1" },
            },
          },
        },
        {
          id = "turnValve2",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES2" },
                },
                { box = { 2567, 3262, 2575, 3264, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve2NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES2" },
            },
          },
        },
        {
          id = "turnValve3",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES3" },
                },
                { box = { 2581, 3242, 2589, 3248, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve3NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES3" },
            },
          },
        },
        {
          id = "turnValve4",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES4" },
                },
                { box = { 2594, 3261, 2600, 3266, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve4NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES4" },
            },
          },
        },
        {
          id = "turnValve5",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES5" },
                },
                { box = { 2607, 3239, 2615, 3245, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve5NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES5" },
            },
          },
        },
        { id = "catchState", when = {} },
      },
      text = "Turn the valves near the cave to direct the underground water.",
    },
    valveStepsHazeel = {
      rules = {
        {
          id = "turnValve1",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES1" },
                },
                { box = { 2560, 3245, 2565, 3251, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve1NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES1" },
            },
          },
        },
        {
          id = "turnValve2",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES2" },
                },
                { box = { 2567, 3262, 2575, 3264, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve2NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES2" },
            },
          },
        },
        {
          id = "turnValve3",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES3" },
                },
                { box = { 2581, 3242, 2589, 3248, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve3NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES3" },
            },
          },
        },
        {
          id = "turnValve4",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES4" },
                },
                { box = { 2594, 3261, 2600, 3266, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve4NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES4" },
            },
          },
        },
        {
          id = "turnValve5",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "SEWERVALVES5" },
                },
                { box = { 2607, 3239, 2615, 3245, 0 } },
              },
            },
          },
        },
        {
          id = "turnValve5NoDialog",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SEWERVALVES5" },
            },
          },
        },
        { id = "catchState", when = {} },
      },
      text = "Turn the valves near the cave to direct the underground water.",
    },
  },
  stepDefs = {
    boardRaftAfterPoison = {
      id = "boardRaftAfterPoison",
      highlights = {
        { coords = { 2568, 9679, 0 }, kind = "object", name = "HAZEELSEWERRAFT" },
      },
      text = "Board the raft.",
    },
    boardRaftToKill = {
      id = "boardRaftToKill",
      highlights = {
        { coords = { 2568, 9679, 0 }, kind = "object", name = "HAZEELSEWERRAFT" },
      },
      text = "Board the raft.",
    },
    boardRaftWithScroll = {
      id = "boardRaftWithScroll",
      highlights = {
        { coords = { 2568, 9679, 0 }, kind = "object", name = "HAZEELSEWERRAFT" },
      },
      requires = {
        { id = 2403, name = "Hazeel scroll" },
      },
      text = "Return to Alomone with the scroll. If the raft doesn't go to Alomone, repeat the prior valve steps first.",
    },
    catchState = { id = "catchState", text = "You've entered an unknown state." },
    climbLadderWithKey = {
      id = "climbLadderWithKey",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2571, 3267, 1 }, kind = "object", name = "LADDER" },
      },
      requires = {
        { name = "Chest key" },
      },
      substeps = {
        { id = "knockOnWall" },
      },
      text = "Knock the wall to enter the hidden room, then climb up the ladder.",
    },
    enterCave = {
      id = "enterCave",
      highlights = {
        { coords = { 2587, 3235, 0 }, kind = "object", name = "HAZEELCULTCAVE" },
      },
      text = "Enter the cave south east of the Clock Tower entrance.",
    },
    enterCaveAfterPoison = {
      id = "enterCaveAfterPoison",
      highlights = {
        { coords = { 2587, 3235, 0 }, kind = "object", name = "HAZEELCULTCAVE" },
      },
      text = "Return to Clivet in the cave south of East Ardougne.",
    },
    enterCaveAfterValvesForCeril = {
      id = "enterCaveAfterValvesForCeril",
      highlights = {
        { coords = { 2587, 3235, 0 }, kind = "object", name = "HAZEELCULTCAVE" },
      },
      text = "Re-enter the cave.",
    },
    enterCaveWithScroll = {
      id = "enterCaveWithScroll",
      highlights = {
        { coords = { 2587, 3235, 0 }, kind = "object", name = "HAZEELCULTCAVE" },
      },
      requires = {
        { id = 2403, name = "Hazeel scroll" },
      },
      text = "Return to Alomone with the scroll.",
    },
    enterKitchen = {
      id = "enterKitchen",
      highlights = {
        { coords = { 2570, 3267, 0 }, kind = "object", name = "CARNILLEAN_LADDER_DOWN" },
      },
      requires = {
        { id = 273, name = "Poison" },
      },
      text = "Climb down the ladder in the Carnillean house to the kitchen.",
    },
    enterKitchenAfterButler = {
      id = "enterKitchenAfterButler",
      highlights = {
        { coords = { 2570, 3267, 0 }, kind = "object", name = "CARNILLEAN_LADDER_DOWN" },
      },
      text = "Search a crate in the Carnillean's basement kitchen for a key.",
    },
    getPoison = {
      id = "getPoison",
      highlights = {
        { coords = { 2569, 9682, 0 }, kind = "npc", name = "CLIVET_HAZEEL_CULTIST" },
      },
      text = "Talk to Clivet for some poison.",
    },
    giveAlomoneScroll = {
      id = "giveAlomoneScroll",
      highlights = {
        { coords = { 2607, 9673, 0 }, kind = "npc", name = "ALOMONE_HAZEEL_CULTIST" },
      },
      requires = {
        { id = 2403, name = "Hazeel scroll" },
      },
      substeps = {
        { id = "goF2ToF1WithScroll" },
        { id = "knockOnWallToExit" },
        { id = "goF1ToF0WithScroll" },
        { id = "enterCaveWithScroll" },
        { id = "boardRaftWithScroll" },
      },
      text = "Return to Alomone with the scroll.",
    },
    goF1ToF0WithScroll = {
      id = "goF1ToF0WithScroll",
      highlights = {
        { coords = { 2569, 3269, 1 }, kind = "object", name = "CARNILLEAN_STAIRSTOP" },
      },
      requires = {
        { id = 2403, name = "Hazeel scroll" },
      },
      text = "Return to Alomone with the scroll.",
    },
    goF2ToF1WithScroll = {
      id = "goF2ToF1WithScroll",
      highlights = {
        { coords = { 2571, 3267, 2 }, kind = "object", name = "LADDERTOP" },
      },
      requires = {
        { id = 2403, name = "Hazeel scroll" },
      },
      text = "Return to Alomone with the scroll.",
    },
    goToF1WithKey = {
      id = "goToF1WithKey",
      highlights = {
        { coords = { 2569, 3269, 0 }, kind = "object", name = "CARNILLEAN_STAIRS" },
      },
      requires = {
        { name = "Chest key" },
      },
      text = "Go upstairs in the house.",
    },
    goUpToCupboard = {
      id = "goUpToCupboard",
      highlights = {
        { coords = { 2569, 3269, 0 }, kind = "object", name = "STAIRS" },
      },
      text = "Go upstairs in the house.",
    },
    killAlomone = {
      id = "killAlomone",
      highlights = {
        { coords = { 2607, 9673, 0 }, kind = "npc", name = "ALOMONE_HAZEEL_CULTIST" },
      },
      text = "Kill Alomone.",
    },
    knockOnWall = {
      id = "knockOnWall",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2572, 3270, 1 }, kind = "object", name = "CARNILLEANBOOKCASE_KNOCK" },
      },
      text = "Knock the wall to enter the hidden room.",
    },
    knockOnWallToExit = {
      id = "knockOnWallToExit",
      highlights = {
        { coords = { 2572, 3270, 1 }, kind = "object", name = "CARNILLEANBOOKCASE_KNOCK" },
      },
      requires = {
        { id = 2403, name = "Hazeel scroll" },
      },
      text = "Return to Alomone with the scroll.",
    },
    leaveCaveAfterAlomone = {
      id = "leaveCaveAfterAlomone",
      highlights = {
        { coords = { 2571, 9684, 0 }, kind = "object", name = "HAZEELCULTSTAIRS" },
      },
      text = "Search a crate in the Carnillean's kitchen for a key.",
    },
    leaveCaveAfterKilling = {
      id = "leaveCaveAfterKilling",
      highlights = {
        { coords = { 2571, 9684, 0 }, kind = "object", name = "HAZEELCULTSTAIRS" },
      },
      requires = {
        { id = 2405, name = "Carnillean armour" },
      },
      text = "Return to Ceril Carnillean.",
    },
    leaveCaveForValves = {
      id = "leaveCaveForValves",
      highlights = {
        { coords = { 2571, 9684, 0 }, kind = "object", name = "HAZEELCULTSTAIRS" },
      },
      text = "Go back to the surface.",
    },
    leaveCaveWithPoison = {
      id = "leaveCaveWithPoison",
      highlights = {
        { coords = { 2571, 9684, 0 }, kind = "object", name = "HAZEELCULTSTAIRS" },
      },
      requires = {
        { id = 273, name = "Poison" },
      },
      text = "Go back to the surface.",
    },
    leaveKitchen = {
      id = "leaveKitchen",
      highlights = {
        { coords = { 2544, 9694, 0 }, kind = "object", name = "CARNILLEAN_LADDER_UP" },
      },
      text = "Leave the kitchen.",
    },
    leaveKitchenWithKey = {
      id = "leaveKitchenWithKey",
      highlights = {
        { coords = { 2544, 9694, 0 }, kind = "object", name = "CARNILLEAN_LADDER_UP" },
      },
      requires = {
        { name = "Chest key" },
      },
      text = "Go back upstairs from the kitchen.",
    },
    retrieveArmourFromChest = {
      id = "retrieveArmourFromChest",
      highlights = {
        { coords = { 2611, 9674, 0 }, kind = "object", name = "HAZEEL_CHEST_CLOSED" },
      },
      requires = {
        { id = 2405, name = "Carnillean armour" },
      },
      text = "Pick up the Carnillean armour Alomone drops. To keep a set for yourself, drop it and kill Alomone again.",
    },
    returnOnRaftAfterAlomone = {
      id = "returnOnRaftAfterAlomone",
      highlights = {
        { coords = { 2607, 9693, 0 }, kind = "object", name = "HAZEELSEWERRAFT" },
      },
      text = "Search a crate in the Carnillean's kitchen for a key.",
    },
    returnOnRaftAfterKilling = {
      id = "returnOnRaftAfterKilling",
      highlights = {
        { coords = { 2607, 9693, 0 }, kind = "object", name = "HAZEELSEWERRAFT" },
      },
      requires = {
        { id = 2405, name = "Carnillean armour" },
      },
      text = "Return to Ceril Carnillean.",
    },
    searchChestForScroll = {
      id = "searchChestForScroll",
      highlights = {
        { coords = { 2571, 3269, 2 }, kind = "object", name = "CARNILLEANSHUTCHEST" },
      },
      requires = {
        { name = "Chest key" },
      },
      text = "Open the chest.",
    },
    searchCrateForKey = {
      id = "searchCrateForKey",
      highlights = {
        { coords = { 2545, 9696, 0 }, kind = "object", name = "CARNILLEANCRATE" },
      },
      substeps = {
        { id = "returnOnRaftAfterAlomone" },
        { id = "leaveCaveAfterAlomone" },
        { id = "enterKitchenAfterButler" },
      },
      text = "Search a crate in the Carnillean's basement kitchen for a key.",
    },
    searchCupboardForEvidence = {
      id = "searchCupboardForEvidence",
      highlights = {
        { coords = { 2574, 3267, 1 }, kind = "object", name = "HAZEELCBSHUT" },
        { kind = "object", name = "HAZEELCBOPEN" },
      },
      substeps = {
        { id = "goUpToCupboard" },
      },
      text = "Search the cupboard in the east room.",
    },
    talkToAlomone = {
      id = "talkToAlomone",
      highlights = {
        { coords = { 2607, 9673, 0 }, kind = "npc", name = "ALOMONE_HAZEEL_CULTIST" },
      },
      text = "Talk to Alomone.",
    },
    talkToAlomoneToKill = {
      id = "talkToAlomoneToKill",
      highlights = {
        { coords = { 2607, 9673, 0 }, kind = "npc", name = "ALOMONE_HAZEEL_CULTIST" },
      },
      text = "Talk to Alomone. Be ready to fight him (level 13).",
    },
    talkToCerilAfterKilling = {
      id = "talkToCerilAfterKilling",
      highlights = {
        { coords = { 2569, 3275, 0 }, kind = "npc", name = "SIR_CERIL_CARNILLEAN" },
      },
      requires = {
        { id = 2405, name = "Carnillean armour" },
      },
      substeps = {
        { id = "returnOnRaftAfterKilling" },
        { id = "leaveCaveAfterKilling" },
      },
      text = "Bring the armour to Ceril in house in the south west of East Ardougne.",
    },
    talkToCerilAfterPoison = {
      id = "talkToCerilAfterPoison",
      highlights = {
        { coords = { 2569, 3275, 0 }, kind = "npc", name = "SIR_CERIL_CARNILLEAN" },
      },
      text = "Talk to Ceril Carnillean to confirm the results of the poison.",
    },
    talkToCerilToFinish = {
      id = "talkToCerilToFinish",
      highlights = {
        { coords = { 2569, 3275, 0 }, kind = "npc", name = "SIR_CERIL_CARNILLEAN" },
      },
      text = "Talk to Ceril to finish the quest.",
    },
    talkToClivet = {
      id = "talkToClivet",
      dialog = { "Alright, I've made my decision.", "Actually, I have no questions.", "I have no more questions.", "What do you mean?" },
      highlights = {
        { coords = { 2569, 9682, 0 }, kind = "npc", name = "CLIVET_HAZEEL_CULTIST" },
      },
      text = "Talk to Clivet. You can choose to either side with him or with the Carnilleans.",
    },
    talkToClivetAfterPoison = {
      id = "talkToClivetAfterPoison",
      highlights = {
        { coords = { 2569, 9682, 0 }, kind = "npc", name = "CLIVET_HAZEEL_CULTIST" },
      },
      substeps = {
        { id = "enterCaveAfterPoison" },
      },
      text = "Return to Clivet.",
    },
    talkToJonesAfterKilling = {
      id = "talkToJonesAfterKilling",
      highlights = {
        { coords = { 2569, 3271, 0 }, kind = "npc", name = "BUTLER_JONES_HAZEEL_CULTIST_OP" },
      },
      text = "Talk to Butler Jones.",
    },
    topStep = {
      id = "topStep",
      dialog = { "What's wrong?", "Yes." },
      highlights = {
        { coords = { 2569, 3275, 0 }, kind = "npc", name = "SIR_CERIL_CARNILLEAN" },
      },
      text = "Talk to Ceril Carnillean in the south west of East Ardougne.",
    },
    turnValve1 = {
      id = "turnValve1",
      dialog = { "Turn it to the right." },
      highlights = {
        { coords = { 2562, 3247, 0 }, kind = "object", name = "SEWERVALVE1" },
      },
      substeps = {
        { id = "catchState" },
        { id = "turnValve1NoDialog" },
      },
      text = "Turn the valve west of the Clocktower to the right.",
    },
    turnValve1NoDialog = {
      id = "turnValve1NoDialog",
      highlights = {
        { coords = { 2562, 3247, 0 }, kind = "object", name = "SEWERVALVE1" },
      },
      text = "Turn the valve west of the Clocktower to the right.",
    },
    turnValve2 = {
      id = "turnValve2",
      dialog = { "Turn it to the right." },
      highlights = {
        { coords = { 2572, 3263, 0 }, kind = "object", name = "SEWERVALVE2" },
      },
      substeps = {
        { id = "turnValve2NoDialog" },
      },
      text = "Turn the valve next to the Carnillean home to the right.",
    },
    turnValve2NoDialog = {
      id = "turnValve2NoDialog",
      highlights = {
        { coords = { 2572, 3263, 0 }, kind = "object", name = "SEWERVALVE2" },
      },
      text = "Turn the valve next to the Carnillean home to the right.",
    },
    turnValve3 = {
      id = "turnValve3",
      dialog = { "Turn it to the left." },
      highlights = {
        { coords = { 2585, 3245, 0 }, kind = "object", name = "SEWERVALVE3" },
      },
      substeps = {
        { id = "turnValve3NoDialog" },
      },
      text = "Turn the valve east of the Clocktower to the left.",
    },
    turnValve3NoDialog = {
      id = "turnValve3NoDialog",
      highlights = {
        { coords = { 2585, 3245, 0 }, kind = "object", name = "SEWERVALVE3" },
      },
      text = "Turn the valve east of the Clocktower to the left.",
    },
    turnValve4 = {
      id = "turnValve4",
      dialog = { "Turn it to the right." },
      highlights = {
        { coords = { 2597, 3263, 0 }, kind = "object", name = "SEWERVALVE4" },
      },
      substeps = {
        { id = "turnValve4NoDialog" },
      },
      text = "Turn the valve next to the zoo to the right.",
    },
    turnValve4NoDialog = {
      id = "turnValve4NoDialog",
      highlights = {
        { coords = { 2597, 3263, 0 }, kind = "object", name = "SEWERVALVE4" },
      },
      text = "Turn the valve next to the zoo to the right.",
    },
    turnValve5 = {
      id = "turnValve5",
      dialog = { "Turn it to the right." },
      highlights = {
        { coords = { 2611, 3242, 0 }, kind = "object", name = "SEWERVALVE5" },
      },
      substeps = {
        { id = "turnValve5NoDialog" },
      },
      text = "Turn the valve north of the monastery to the right.",
    },
    turnValve5NoDialog = {
      id = "turnValve5NoDialog",
      highlights = {
        { coords = { 2611, 3242, 0 }, kind = "object", name = "SEWERVALVE5" },
      },
      text = "Turn the valve north of the monastery to the right.",
    },
    usePoisonOnRange = {
      id = "usePoisonOnRange",
      highlights = {
        { coords = { 2538, 9699, 0 }, kind = "object", name = "CARNILLEANRANGE" },
        { id = 273, kind = "item" },
      },
      requires = {
        { id = 273, name = "Poison" },
      },
      text = "Use the poison on the range.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToClivet",
          when = {
            { box = { 2565, 9679, 2571, 9685, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "talkToClivet",
          when = {
            { box = { 2565, 9679, 2571, 9685, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "cerilSteps",
          when = {
            { eq = 1, varbit = "HAZEELCULT_CLIVET_LOCATION" },
          },
        },
        {
          ["goto"] = "hazeel4GoPoisonSteps",
          when = {
            { has = 273 },
          },
        },
        {
          id = "getPoison",
          when = {
            { box = { 2565, 9679, 2571, 9685, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToAlomone",
          when = {
            {
              all = {
                { box = { 2600, 9666, 2615, 9693, 0 } },
                { has = 2406 },
              },
            },
          },
        },
        {
          id = "boardRaftAfterPoison",
          when = {
            {
              all = {
                { box = { 2565, 9679, 2571, 9685, 0 } },
                { eq = 1, varbit = "SEWERVALVES1" },
                { eq = 1, varbit = "SEWERVALVES2" },
                { eq = 1, varbit = "SEWERVALVES3" },
                { eq = 1, varbit = "SEWERVALVES4" },
                { eq = 1, varbit = "SEWERVALVES5" },
                { has = 2406 },
              },
            },
          },
        },
        {
          id = "talkToClivetAfterPoison",
          when = {
            {
              all = {
                { box = { 2565, 9679, 2571, 9685, 0 } },
                { eq = 1, varbit = "SEWERVALVES1" },
                { eq = 1, varbit = "SEWERVALVES2" },
                { eq = 1, varbit = "SEWERVALVES3" },
                { eq = 1, varbit = "SEWERVALVES4" },
                { eq = 1, varbit = "SEWERVALVES5" },
              },
            },
          },
        },
        {
          id = "enterCaveAfterPoison",
          when = {
            {
              all = {
                { eq = 1, varbit = "SEWERVALVES1" },
                { eq = 1, varbit = "SEWERVALVES2" },
                { eq = 1, varbit = "SEWERVALVES3" },
                { eq = 1, varbit = "SEWERVALVES4" },
                { eq = 1, varbit = "SEWERVALVES5" },
              },
            },
          },
        },
        {
          ["goto"] = "valveStepsHazeel",
          when = {
            { eq = 1, varbit = "HAZEELCULT_POISON_SUCCESS" },
          },
        },
        { ["goto"] = "goTalkAfterPoison", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          ["goto"] = "cerilSteps",
          when = {
            { eq = 1, varbit = "HAZEELCULT_CLIVET_LOCATION" },
          },
        },
        { ["goto"] = "hazeelSteps", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          ["goto"] = "cerilSteps",
          when = {
            { eq = 1, varbit = "HAZEELCULT_CLIVET_LOCATION" },
          },
        },
        { ["goto"] = "hazeelSteps", when = {} },
      },
      trackerValue = 7,
    },
  },
  spec = "1.0",
}
