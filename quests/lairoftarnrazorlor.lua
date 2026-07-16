return {
  id = "lair_of_tarn_razorlor",
  title = "Lair Of Tarn Razorlor",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "LOTR" },
  requirements = {
    quests = {
      { title = "Haunted Mine" },
    },
    skills = {
      { level = 40, skill = "Slayer" },
    },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "5000 Slayer XP", "1 x Tarn's Diary", "The ability to enchant Salve Amulets." },
  },
  sections = {
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = {
        "enterHauntedMine",
        "enterLair",
        "goThroughRoom1",
        "goThroughRoom2",
        "goThroughRoom3",
        "goThroughRoom4",
        "goThroughRoom5",
        "jumpToPillar1",
        "pressSwitch",
        "jumpToNorthLedge",
        "goThroughRoom6",
        "goThroughRoom7",
        "enterBossRoom",
        "killTarn",
        "enterFinalRoom",
        "pickUpDiary",
      },
      name = "Traversing the dungeon",
    },
  },
  shared = {
    tarnRoute = {
      rules = {
        {
          id = "enterBossRoom",
          when = {
            { box = { 3181, 4595, 3189, 4601, 0 } },
          },
        },
        {
          id = "goThroughRoom7",
          when = {
            { box = { 3179, 4593, 3195, 4602, 1 } },
          },
        },
        {
          id = "goThroughRoom6",
          when = {
            {
              any = {
                { box = { 3154, 4604, 3160, 4604, 1 } },
                { box = { 3159, 4596, 3175, 4602, 1 } },
              },
            },
          },
        },
        {
          id = "searchWall2Room6",
          when = {
            { box = { 3150, 4604, 3153, 4604, 1 } },
          },
        },
        {
          id = "searchWallRoom6",
          when = {
            {
              any = {
                { box = { 3141, 4601, 3163, 4607, 1 } },
                { box = { 3159, 4596, 3175, 4602, 1 } },
              },
            },
          },
        },
        {
          id = "jumpToNorthLedge",
          when = {
            { box = { 3144, 4599, 3144, 4599, 1 } },
          },
        },
        {
          id = "jumpToPillar6",
          when = {
            { box = { 3144, 4597, 3144, 4597, 1 } },
          },
        },
        {
          id = "jumpToPillar5",
          when = {
            {
              all = {
                { box = { 3144, 4595, 3144, 4595, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "jumpBackToPillar3",
          when = {
            {
              all = {
                { box = { 3142, 4595, 3142, 4595, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "jumpBackToPillar4",
          when = {
            {
              all = {
                { box = { 3137, 4593, 3140, 4601, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pressSwitch",
          when = {
            { box = { 3137, 4593, 3140, 4601, 1 } },
          },
        },
        {
          id = "jumpToSwitch",
          when = {
            { box = { 3142, 4595, 3142, 4595, 1 } },
          },
        },
        {
          id = "jumpToPillar4",
          when = {
            { box = { 3144, 4595, 3144, 4595, 1 } },
          },
        },
        {
          id = "jumpToPillar3",
          when = {
            { box = { 3146, 4595, 3146, 4595, 1 } },
          },
        },
        {
          id = "jumpToPillar2",
          when = {
            { box = { 3148, 4595, 3148, 4595, 1 } },
          },
        },
        {
          id = "jumpToPillar1",
          when = {
            { box = { 3136, 4592, 3151, 4600, 1 } },
          },
        },
        {
          id = "goThroughRoom5",
          when = {
            {
              any = {
                { box = { 3143, 4589, 3162, 4590, 1 } },
                { box = { 3154, 4590, 3157, 4598, 1 } },
              },
            },
          },
        },
        {
          id = "goThroughRoom4",
          when = {
            { box = { 3166, 4586, 3170, 4592, 0 } },
          },
        },
        {
          id = "goThroughRoom3",
          when = {
            { box = { 3166, 4575, 3170, 4579, 0 } },
          },
        },
        {
          id = "goThroughRoom2",
          when = {
            { box = { 3172, 4574, 3197, 4589, 1 } },
          },
        },
        {
          id = "goThroughRoom1",
          when = {
            { box = { 3193, 4563, 3196, 4570, 0 } },
          },
        },
        {
          id = "searchWall2Room1",
          when = {
            { box = { 3196, 4558, 3196, 4562, 0 } },
          },
        },
        {
          id = "searchWallRoom1",
          when = {
            { box = { 3136, 4544, 3199, 4570, 0 } },
          },
        },
        {
          id = "enterLair",
          when = {
            { box = { 3390, 9600, 3452, 9668, 0 } },
          },
        },
        { id = "enterHauntedMine", when = {} },
      },
    },
  },
  stepDefs = {
    enterBossRoom = {
      id = "enterBossRoom",
      highlights = {
        { coords = { 3185, 4602, 0 }, kind = "object", name = "LOTR_RUINS_DOOR_30" },
      },
      text = "Enter the north passageway, and be prepared to fight.",
    },
    enterFinalRoom = {
      id = "enterFinalRoom",
      highlights = {
        { coords = { 3186, 4627, 0 }, kind = "object", name = "LOTR_RUINS_TRAN_DOOR_OPEN" },
      },
      text = "Go into the north passageway. If you would like to complete a task for the Morytania Diary, you should kill a Terror Dog now.",
    },
    enterHauntedMine = {
      id = "enterHauntedMine",
      highlights = {
        { coords = { 3440, 3232, 0 }, kind = "object", name = "HAUNTEDMINE_SECONDARY_ENTRANCE" },
      },
      text = "Enter the Haunted Mine. If you have a Slayer Ring, instead teleport to Tarn's Lair to skip most of this.",
    },
    enterLair = {
      id = "enterLair",
      highlights = {
        { coords = { 3424, 9661, 0 }, kind = "object", name = "LOTR_ENTRANCE_DOOR_UNBLOCKED" },
      },
      text = "Enter the entrance to the north.",
    },
    goThroughRoom1 = {
      id = "goThroughRoom1",
      highlights = {
        { coords = { 3195, 4571, 0 }, kind = "object", name = "LOTR_RUINS_DOOR_19A" },
      },
      substeps = {
        { id = "searchWallRoom1" },
        { id = "searchWall2Room1" },
      },
      text = "Follow the path west then north, and go through the door you reach.",
    },
    goThroughRoom2 = {
      id = "goThroughRoom2",
      highlights = {
        { coords = { 3174, 4577, 1 }, kind = "object", name = "LOTR_RUINS_DOOR_17A" },
      },
      text = "Continue to the west of the room.",
    },
    goThroughRoom3 = {
      id = "goThroughRoom3",
      highlights = {
        { coords = { 3168, 4580, 0 }, kind = "object", name = "LOTR_RUINS_DOOR_22A" },
      },
      text = "Go through the north door.",
    },
    goThroughRoom4 = {
      id = "goThroughRoom4",
      highlights = {
        { coords = { 3165, 4589, 0 }, kind = "object", name = "LOTR_RUINS_DOOR_23A" },
      },
      text = "Go through the west door.",
    },
    goThroughRoom5 = {
      id = "goThroughRoom5",
      highlights = {
        { coords = { 3154, 4597, 1 }, kind = "object", name = "LOTR_RUINS_DOOR_27A" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 3168, 4596, 0 }, kind = "object", name = "LOTR_RUINS_DOOR_26A" },
          },
          text = "Go into the south door.",
        },
        {
          highlights = {
            { coords = { 3150, 4598, 0 }, kind = "object", name = "LOTR_RUINS_DOOR_25A" },
          },
          text = "Go into the east passageway.",
        },
      },
      text = "Go through the north door.",
    },
    goThroughRoom6 = {
      id = "goThroughRoom6",
      highlights = {
        { coords = { 3176, 4598, 1 }, kind = "object", name = "LOTR_RUINS_DOOR_28A" },
        { coords = { 3162, 4600, 1 }, kind = "tile" },
        { coords = { 3164, 4600, 1 }, kind = "tile" },
        { coords = { 3171, 4600, 1 }, kind = "tile" },
        { coords = { 3173, 4600, 1 }, kind = "tile" },
      },
      substeps = {
        { id = "searchWallRoom6" },
        { id = "searchWall2Room6" },
      },
      text = "Follow the path to the east. Avoid the walls which will occasionally stick out and knock you down, marked with a skull.",
    },
    goThroughRoom7 = {
      id = "goThroughRoom7",
      highlights = {
        { coords = { 3193, 4598, 1 }, kind = "object", name = "LOTR_RUINS_STAIRS_LVL1" },
      },
      text = "Activate Protect from Magic and jump across the pillars. Go down the stairs.",
    },
    jumpBackToPillar3 = {
      id = "jumpBackToPillar3",
      highlights = {
        { coords = { 3144, 4595, 1 }, kind = "object", name = "LOTR_RUINS_PILLAR_JUMP_06" },
      },
      text = "Jump across the pillars to the north side.",
    },
    jumpBackToPillar4 = {
      id = "jumpBackToPillar4",
      highlights = {
        { coords = { 3142, 4595, 1 }, kind = "object", name = "LOTR_RUINS_PILLAR_JUMP_07" },
      },
      text = "Jump across the pillars to the north side.",
    },
    jumpToNorthLedge = {
      id = "jumpToNorthLedge",
      highlights = {
        { coords = { 3144, 4601, 1 }, kind = "object", name = "LOTR_RUINS_FLOOR_EDGE_JUMP_06" },
      },
      substeps = {
        { id = "jumpBackToPillar3" },
        { id = "jumpBackToPillar4" },
        { id = "jumpToPillar5" },
        { id = "jumpToPillar6" },
      },
      text = "Jump across the pillars to the north side.",
    },
    jumpToPillar1 = {
      id = "jumpToPillar1",
      highlights = {
        { coords = { 3148, 4595, 1 }, kind = "object", name = "LOTR_RUINS_PILLAR_JUMP_04" },
      },
      substeps = {
        { id = "jumpToPillar2" },
        { id = "jumpToPillar3" },
        { id = "jumpToPillar4" },
        { id = "jumpToSwitch" },
      },
      text = "Jump across the pillars to the west ledge.",
    },
    jumpToPillar2 = {
      id = "jumpToPillar2",
      highlights = {
        { coords = { 3146, 4595, 1 }, kind = "object", name = "LOTR_RUINS_PILLAR_JUMP_05" },
      },
      text = "Jump across the pillars.",
    },
    jumpToPillar3 = {
      id = "jumpToPillar3",
      highlights = {
        { coords = { 3144, 4595, 1 }, kind = "object", name = "LOTR_RUINS_PILLAR_JUMP_06" },
      },
      text = "Jump across the pillars.",
    },
    jumpToPillar4 = {
      id = "jumpToPillar4",
      highlights = {
        { coords = { 3142, 4595, 1 }, kind = "object", name = "LOTR_RUINS_PILLAR_JUMP_07" },
      },
      text = "Jump across the pillars.",
    },
    jumpToPillar5 = {
      id = "jumpToPillar5",
      highlights = {
        { coords = { 3144, 4597, 1 }, kind = "object", name = "LOTR_RUINS_PILLAR_JUMP_08" },
      },
      text = "Jump across the pillars to the north side.",
    },
    jumpToPillar6 = {
      id = "jumpToPillar6",
      highlights = {
        { coords = { 3144, 4599, 1 }, kind = "object", name = "LOTR_RUINS_PILLAR_JUMP_09" },
      },
      text = "Jump across the pillars to the north side.",
    },
    jumpToSwitch = {
      id = "jumpToSwitch",
      highlights = {
        { coords = { 3140, 4595, 1 }, kind = "object", name = "LOTR_RUINS_FLOOR_EDGE_JUMP_05" },
      },
      text = "Jump to the ledge.",
    },
    killTarn = {
      id = "killTarn",
      highlights = {
        { coords = { 3186, 4619, 0 }, kind = "npc", name = "LOTR_TRAN_RAZORLOR_MUTANT" },
        { kind = "npc", name = "LOTR_TRAN_RAZORLOR" },
        { kind = "npc", name = "LOTR_TRAN_RAZORLOR_GHOST" },
      },
      text = "Kill Mutant and Ghost Tarn.",
    },
    pickUpDiary = {
      id = "pickUpDiary",
      requires = {
        { id = 10587, name = "Tarn's diary" },
      },
      text = "Pick up Tarn's diary. Quest complete!",
    },
    pressSwitch = {
      id = "pressSwitch",
      highlights = {
        { coords = { 3138, 4595, 1 }, kind = "object", name = "LOTR_TRAP_BUTTON_LVL1" },
      },
      text = "Search the floor.",
    },
    searchWall2Room1 = {
      id = "searchWall2Room1",
      highlights = {
        { coords = { 3197, 4562, 0 }, kind = "object", name = "LOTR_TRAP_SPEAR_WALL" },
      },
      text = "Follow the path west then north, and go through the door you reach.",
    },
    searchWall2Room6 = {
      id = "searchWall2Room6",
      highlights = {
        { coords = { 3154, 4605, 1 }, kind = "object", name = "LOTR_TRAP_SPEAR_WALL_LVL1" },
      },
      text = "Follow the path to the east.",
    },
    searchWallRoom1 = {
      id = "searchWallRoom1",
      highlights = {
        { coords = { 3196, 4557, 0 }, kind = "object", name = "LOTR_TRAP_SPEAR_WALL" },
      },
      text = "Follow the path east then north, and go through the door you reach.",
    },
    searchWallRoom6 = {
      id = "searchWallRoom6",
      highlights = {
        { coords = { 3149, 4604, 1 }, kind = "object", name = "LOTR_TRAP_SPEAR_WALL_LVL1" },
      },
      text = "Follow the path to the east.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "pickUpDiary",
          when = {
            { box = { 3181, 4632, 3191, 4637, 0 } },
          },
        },
        {
          id = "enterFinalRoom",
          when = {
            {
              all = {
                { box = { 3176, 4611, 3196, 4626, 0 } },
                { gte = 2, varbit = "LOTR_INSTANCE_ENTERED" },
              },
            },
          },
        },
        {
          id = "killTarn",
          when = {
            { box = { 3176, 4611, 3196, 4626, 0 } },
          },
        },
        { ["goto"] = "tarnRoute", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "pickUpDiary",
          when = {
            { box = { 3181, 4632, 3191, 4637, 0 } },
          },
        },
        {
          id = "enterFinalRoom",
          when = {
            {
              all = {
                { box = { 3176, 4611, 3196, 4626, 0 } },
                { gte = 2, varbit = "LOTR_INSTANCE_ENTERED" },
              },
            },
          },
        },
        {
          id = "killTarn",
          when = {
            { box = { 3176, 4611, 3196, 4626, 0 } },
          },
        },
        { ["goto"] = "tarnRoute", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "pickUpDiary",
          when = {
            { box = { 3181, 4632, 3191, 4637, 0 } },
          },
        },
        {
          id = "enterFinalRoom",
          when = {
            {
              all = {
                { box = { 3176, 4611, 3196, 4626, 0 } },
                { gte = 2, varbit = "LOTR_INSTANCE_ENTERED" },
              },
            },
          },
        },
        {
          id = "killTarn",
          when = {
            { box = { 3176, 4611, 3196, 4626, 0 } },
          },
        },
        { ["goto"] = "tarnRoute", when = {} },
      },
      trackerValue = 2,
    },
  },
  spec = "1.0",
}
