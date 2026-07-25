return {
  id = "mournings_end_part_i_i",
  title = "Mournings End Part I I",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MOURNING_QUEST_PART2" },
  requirements = {
    quests = {
      { title = "Mournings End Part I" },
    },
  },
  itemsRequired = {
    "mournerOutfit",
    { id = 1755, name = "Chisel" },
    { name = "Access to the Death Altar or 50 items asked of you by a dwarf" },
    { id = 954, name = "Rope" },
  },
  recommended = {
    items = {
      { id = 48227, name = "Stamina potions" },
      { id = 143, name = "Prayer potions for Protect from Melee", quantity = -1 },
      { name = "Food", quantity = -1 },
      { id = 42609, name = "West ardougne teleport" },
      { name = "Lletya teleport. Teleport crystal" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "60000 Agility XP",
      "1 x A Crystal Trinket",
      "1 x A Death Talisman",
      "Ability to craft Death Runes.",
      "Ability to kill Dark Beasts and receive them as a slayer task.",
    },
  },
  sections = {
    { steps = { "topStep" }, name = "Starting off" },
    {
      requirements = {
        { id = 1755, name = "Chisel" },
        { name = "Full mourners' outfit" },
      },
      recommended = {
        { id = 42609, name = "West ardougne teleport" },
        { name = "Lletya teleport. Teleport crystal" },
      },
      steps = {
        "talkToEssyllt",
        "enterCave",
        "searchCorpse",
        "goUpStairsTemple",
        "goUpSouthLadder",
        "goToMiddleFromSouth",
        "goUpFromMiddleToNorth",
        "useChisel",
        "bringCrystalToArianwyn",
        "talkToElunedAfterGivingCrystal",
        "talkToArianwynAfterGivingCrystal",
      },
      name = "Explore the caves",
    },
    {
      requirements = {
        { id = 954, name = "Rope" },
        { name = "Full mourners' outfit" },
        { name = "Access to the Death Altar" },
        { name = "(KeyringRequirement — unsupported)" },
        { id = 6651, name = "Newly made crystal (if already have death talisman)" },
      },
      steps = { "enterTempleOfLight" },
      name = "Return to the Temple",
    },
    {
      steps = {
        "goUpStairsTempleC1",
        "pullDispenser1",
        "puzzle1Pillar1",
        "puzzle1Pillar2",
        "puzzle1Pillar3",
        "puzzle1Pillar4",
        "puzzle1Pillar5",
        "climbWallSupport",
        "searchBlueChest",
      },
      name = "Puzzle 1",
    },
    {
      steps = {
        "pullDispenser2",
        "puzzle2Pillar1",
        "puzzle2Pillar2",
        "puzzle2Pillar3",
        "puzzle2Pillar4",
        "puzzle2Pillar5",
        "puzzle2Pillar6",
        "searchMagentaChest",
      },
      name = "Puzzle 2",
    },
    {
      steps = {
        "puzzle3Pillar6RemoveYellow",
        "goUpLadderNorthForPuzzle3",
        "puzzle3Pillar7",
        "goDownFromF2NorthRoomPuzzle3",
        "goUpToFloor2Puzzle3",
        "puzzle3Pillar8",
        "goDownFromF2Puzzle3",
        "goDownFromF1Puzzle3",
        "enterNorthWestRoomPuzzle3",
        "puzzle3Pillar9",
        "searchYellowChest",
      },
      name = "Puzzle 3",
    },
    {
      requirements = {
        { id = 954, name = "Rope" },
      },
      steps = {
        "goUpToFirstFloorPuzzle4",
        "puzzle4Pillar3RemoveCyan",
        "goUpToFloor2Puzzle4",
        "puzzle4Pillar8",
        "puzzle4Pillar9",
        "goDownFromF2Puzzle4",
        "useRope",
        "goDownRope",
        "searchCyanChest",
      },
      name = "Puzzle 4",
    },
    {
      steps = {
        "climbUpRope",
        "pullDispenser5",
        "puzzle5Pillar1",
        "puzzle5Pillar2",
        "puzzle5Pillar3",
        "puzzle5Pillar4",
        "puzzle5Pillar5",
        "climbWallSupportPuzzle5",
        "puzzle5Pillar6",
      },
      name = "Puzzle 5 P1",
    },
    {
      steps = {
        "puzzle5Pillar5RemoveMirror",
        "puzzle5Pillar3RotateUp",
        "goUpToFloor2Puzzle5",
        "goDownToMiddleFromSouthPuzzle5",
        "goUpFromMiddleToNorthPuzzle5",
        "puzzle5Pillar7",
        "goDownToMiddleFromNorthPuzzle5",
        "puzzle5Pillar8",
        "puzzle5Pillar9",
        "puzzle5Pillar10",
        "puzzle5Pillar11",
        "goDownFromF2Puzzle5",
        "goDownFromF1Puzzle5",
        "puzzle5Pillar12",
        "puzzle5Pillar13",
        "puzzle5Pillar14",
        "searchMagentaYellowChest",
      },
      name = "Puzzle 5 P2",
    },
    {
      steps = {
        "pullDispenser6",
        "goUpToF1Puzzle6",
        "puzzle6Pillar1",
        "puzzle6Pillar2",
        "goDownFromF1Puzzle6",
        "puzzle6Pillar3",
        "puzzle6Pillar4",
        "puzzle6Pillar5",
        "puzzle6Pillar6",
        "puzzle6Pillar7",
        "puzzle6Pillar8",
        "goUpToF1Puzzle6",
        "puzzle6Pillar9",
        "goUpNorthLadderToF2Puzzle6",
        "puzzle6Pillar10",
        "goDownNorthLadderToF1Puzzle6",
        "goUpToFloor2Puzzle6",
        "puzzle6Pillar11",
        "puzzle6Pillar12",
        "puzzle6Pillar13",
        "goDownToMiddleFromSouthPuzzle6",
        "goUpFromMiddleToNorthPuzzle6",
        "puzzle6Pillar14",
        "puzzle6Pillar15",
        "puzzle6Pillar16",
        "puzzle6Pillar17",
        "goDownToCentre",
        "turnKeyMirror",
      },
      name = "Reach the Death Altar",
    },
    {
      requirements = {
        { name = "Access to the Death Altar" },
        { id = 6651, name = "Newly made crystal" },
      },
      steps = {
        "enterDeathAltarBarrier",
        "getDeathTalisman",
        "enterDeathAltar",
        "useCrystalOnAltar",
        "leaveDeathAltar",
        "returnToArianwyn",
      },
      name = "Repair the defences",
    },
  },
  shared = {
    addCrystal = {
      rules = {
        {
          id = "useCrystalOnCrystal",
          when = {
            {
              all = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "goUpFromCentre",
          when = {
            {
              all = {
                { box = { 1886, 4638, 1886, 4640, 0 } },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "goUpFromCentre",
          when = {
            {
              all = {
                { box = { 1866, 4625, 1885, 4655, 0 } },
                { has = 6651 },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_B_EAST" },
              },
            },
          },
        },
        {
          id = "turnPillarFromTemple",
          when = {
            {
              all = {
                { box = { 1866, 4625, 1885, 4655, 0 } },
                { has = 6651 },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_B_WEST" },
              },
            },
          },
        },
        {
          id = "turnPillarFromTemple",
          when = {
            {
              all = {
                { box = { 1857, 4635, 1865, 4643, 0 } },
                { has = 6651 },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_B_WEST" },
              },
            },
          },
        },
        {
          id = "goUpToNorthToCharge",
          when = {
            {
              all = {
                { box = { 1890, 4637, 1892, 4641, 1 } },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "goDownToMiddleFromSouthCrystal",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4634, 2 } },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "enterFloor2Crystal",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "enterFloor1Crystal",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1919, 4590, 2033, 4687, 0 } },
                    { box = { 1853, 4608, 1918, 4673, 0 } },
                  },
                },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "enterMournerCaveCrystal",
          when = {
            {
              all = {
                { box = { 2034, 4628, 2045, 4651, 0 } },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "enterMournerBasementCrystal",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2547, 3321, 2555, 3327, 0 } },
                    { box = { 2542, 3324, 2546, 3327, 0 } },
                  },
                },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "enterMournerHQCrystal",
          when = {
            {
              all = {
                { box = { 1857, 4635, 1865, 4643, 0 } },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "leaveDeathAltar",
          when = {
            {
              all = {
                { box = { 2183, 4812, 2237, 4869, 0 } },
                { has = 6651 },
              },
            },
          },
        },
        {
          id = "useCrystalOnAltar",
          when = {
            { box = { 2183, 4812, 2237, 4869, 0 } },
          },
        },
        {
          id = "enterDeathAltar",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 1857, 4635, 1865, 4643, 0 } },
              },
            },
          },
        },
        {
          id = "enterDeathAltar",
          when = {
            {
              all = {
                { box = { 1866, 4625, 1885, 4655, 0 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_B_WEST" },
              },
            },
          },
        },
        {
          id = "turnKeyMirrorCharging",
          when = {
            {
              all = {
                { box = { 1866, 4625, 1885, 4655, 0 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_B_EAST" },
              },
            },
          },
        },
        {
          id = "getDeathTalismanInCentre",
          when = {
            {
              all = {
                { box = { 1857, 4635, 1865, 4643, 0 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_B_WEST" },
              },
            },
          },
        },
        {
          id = "getDeathTalismanInCentre",
          when = {
            {
              all = {
                { box = { 1866, 4625, 1885, 4655, 0 } },
              },
            },
          },
        },
        {
          dialog = { "Okay sure thing, what do you need?", "I've got some of them with me.", "Yeah sure." },
          highlights = {
            { coords = { 1881, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_B" },
          },
          text = "Get a Death Talisman and return. Buy one, or help Thorgel at the altar for one.",
          when = {
            {
              all = {
                { box = { 1857, 4635, 1865, 4643, 0 } },
              },
            },
          },
        },
        {
          id = "turnKeyMirrorCharging",
          when = {
            {
              all = {
                { box = { 1886, 4638, 1886, 4640, 0 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_B_EAST" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1888, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
          },
          text = "Go down to the central area.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 1890, 4637, 1892, 4641, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1891, 4636, 2 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
          },
          text = "Go down the staircase north of you.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1894, 4620, 1 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_BASE" },
          },
          text = "Go up the south stairs to the second floor.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 1853, 4608, 1918, 4673, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1903, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
          },
          text = "Enter the Temple of Light, and go up the south staircase to the second floor.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 1919, 4590, 2033, 4687, 0 } },
                    { box = { 1853, 4608, 1918, 4673, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2034, 4636, 0 }, kind = "object", name = "MOURNER_HIDEOUT_DOOR4" },
          },
          text = "Enter the Mourner Caves.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2034, 4628, 2045, 4651, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2542, 3327, 0 }, kind = "object", name = "MOURNING_HIDEOUT_TRAP_DOOR" },
          },
          text = "Enter the Mourner HQ basement.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2547, 3321, 2555, 3327, 0 } },
                    { box = { 2542, 3324, 2546, 3327, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
          },
          requires = {
            { name = "Access to the Death Altar" },
            { id = 6651, name = "Newly made crystal" },
            { id = 1506, name = "Gas mask" },
            { id = 6065, name = "Mourner top" },
            { id = 6067, name = "Mourner trousers" },
            { id = 6070, name = "Mourner cloak" },
            { id = 6068, name = "Mourner gloves" },
            { id = 6069, name = "Mourner boots" },
          },
          text = "Return to the Temple of Light with a Death Talisman, or items for Thorgel for his.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2016, 4712, 1 }, kind = "object", name = "UPASS_TEMPLEDOOR_CLOSED_RIGHT" },
          },
          text = "Leave the well area, and head to the dwarven camp below to the south.",
          when = {
            {
              all = {
                { box = { 1999, 4704, 2015, 4717, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2311, 9792, 0 }, kind = "object", name = "CAVEWALLTUNNEL_TO_TEMPLE" },
          },
          text = "Enter the cave entrance behind the dwarf camp under Iban's area to the south.",
          when = {
            {
              all = {
                { box = { 2296, 9781, 2400, 9921, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2150, 4545, 1 }, kind = "object", name = "CAVEWALLTUNNEL_UPASS_DOWN" },
          },
          text = "Enter the south cave to go to the lower level of the pass.",
          when = {
            {
              all = {
                { box = { 2105, 4540, 2187, 4750, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2342, 9623, 0 }, kind = "object", name = "REGICIDE_VOYAGE_TEMPLE_WELL2" },
          },
          text = "Enter the Well of Voyage.",
          when = {
            {
              all = {
                { box = { 2311, 9608, 2354, 9637, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2314, 3217, 0 }, kind = "object", name = "REGICIDE_VOYAGE_TEMPLE_ENTRANCE" },
          },
          requires = {
            { name = "Access to the Death Altar" },
            { id = 6651, name = "Newly made crystal" },
          },
          text = "You didn't unlock the light door from the Mourner entrance, so you'll need to return to the Death Altar via the Underground Pass. Enter from the Elven Lands entrance. Bring a Death Talisman, or items for Thorgel for his Death Talisman.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "getDeathTalisman", when = {} },
      },
    },
    deathAltarPuzzle = {
      rules = {
        {
          id = "enterDeathAltarBarrier",
          when = {
            {
              all = {
                { box = { 1866, 4625, 1885, 4655, 0 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_B_WEST" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_3_5_WEST" },
              },
            },
          },
        },
        {
          id = "turnKeyMirror",
          when = {
            {
              all = {
                { box = { 1866, 4625, 1885, 4655, 0 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_B_EAST" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_3_5_WEST" },
              },
            },
          },
        },
        {
          id = "turnKeyMirror",
          when = {
            {
              all = {
                { box = { 1886, 4638, 1886, 4640, 0 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_3_8_EAST" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_3_5_WEST" },
              },
            },
          },
        },
        {
          id = "goDownToCentre",
          when = {
            {
              all = {
                { box = { 1890, 4637, 1892, 4641, 1 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_3_8_EAST" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_3_5_WEST" },
              },
            },
          },
        },
        {
          id = "goDownToCentre",
          when = {
            {
              all = {
                { box = { 1890, 4637, 1892, 4641, 1 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_3_8_EAST" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_3_5_WEST" },
              },
            },
          },
        },
        {
          id = "goDownToMiddleFromNorthPuzzle6",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_3_8_EAST" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_3_5_WEST" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar17",
          when = {
            {
              all = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_3_1_8" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_3_5_WEST" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar16",
          when = {
            {
              all = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_3_5_WEST" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar15",
          when = {
            {
              all = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_5_6" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar14",
          when = {
            {
              all = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_6_11" },
              },
            },
          },
        },
        {
          id = "goUpFromMiddleToNorthPuzzle6",
          when = {
            {
              all = {
                { box = { 1890, 4637, 1892, 4641, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_6_11" },
              },
            },
          },
        },
        {
          id = "goDownToMiddleFromSouthPuzzle6",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4634, 2 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_6_11" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar13",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_12" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar12",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_3_10_WEST" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_12_UP" },
              },
            },
          },
        },
        {
          id = "goDownNorthLadderToF1Puzzle6",
          when = {
            {
              all = {
                { box = { 1891, 4659, 1918, 4667, 2 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_12_UP" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar11",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_12_UP" },
              },
            },
          },
        },
        {
          id = "goUpToFloor2Puzzle6",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_12_UP" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar10",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_3_UP" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_12_UP" },
              },
            },
          },
        },
        {
          id = "goUpNorthLadderToF2Puzzle6",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_3_UP" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_12_UP" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar9",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_3_UP" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_12_UP" },
              },
            },
          },
        },
        {
          id = "goUpToF1Puzzle6",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_3_UP" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_12_UP" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar8",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_3_UP" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar7",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_3_UP" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar6",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_6_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_3_UP" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar5",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_6_11" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar4",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_6_7" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_7_UP" },
              },
            },
          },
        },
        {
          id = "goDownFromF1Puzzle6",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_1_7_UP" },
              },
            },
          },
        },
        {
          id = "pullDispenser6",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_UP" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar2",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_7_9" },
              },
            },
          },
        },
        {
          id = "puzzle6Pillar1",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
              },
            },
          },
        },
        {
          id = "pullDispenser6",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "genericGoDownToFloor1",
          when = {
            {
              any = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { box = { 1853, 4608, 1918, 4634, 2 } },
              },
            },
          },
        },
        {
          id = "genericGoUpToFloor1",
          when = {
            { box = { 1853, 4608, 1918, 4673, 0 } },
          },
        },
        {
          id = "enterTempleOfLight",
          when = {
            { box = { 1919, 4590, 2033, 4687, 0 } },
          },
        },
        {
          id = "goBackIntoMournerCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "goBackIntoMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "goBackIntoMournerHQ", when = {} },
      },
    },
    puzzle1 = {
      rules = {
        {
          id = "searchBlueChest",
          when = {
            {
              all = {
                { box = { 1911, 4611, 1917, 4615, 1 } },
                -- puzzle solved: yellow beam exits east into the blue room
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_15_EAST" },
              },
            },
          },
        },
        {
          id = "climbWallSupport",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                -- puzzle solved: yellow beam reaches the far-east segment
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_15_EAST" },
              },
            },
          },
        },
        {
          id = "puzzle1Pillar5",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                -- yellow beam has reached pillar 2_15 (last mirror placed at 2_11)
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_11_15" },
              },
            },
          },
        },
        {
          id = "puzzle1Pillar4",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                -- white beam runs south out of pillar 2_6 (mirror at 2_6 placed)
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_11" },
              },
            },
          },
        },
        {
          id = "puzzle1Pillar3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                -- white beam runs west into pillar 2_6 (mirror at 2_7 placed)
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_7" },
              },
            },
          },
        },
        {
          id = "puzzle1Pillar2",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { has = 6639 },
                -- white beam runs north out of pillar 2_9 (startColumnN: first mirror placed)
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_7_9" },
              },
            },
          },
        },
        {
          id = "puzzle1Pillar1",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { has = 6639 },
              },
            },
          },
        },
        {
          id = "pullDispenser1",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "genericGoDownToFloor1",
          when = {
            {
              any = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { box = { 1853, 4608, 1918, 4634, 2 } },
              },
            },
          },
        },
        {
          id = "goUpStairsTempleC1",
          when = {
            { box = { 1853, 4608, 1918, 4673, 0 } },
          },
        },
        {
          id = "enterTempleOfLight",
          when = {
            { box = { 1919, 4590, 2033, 4687, 0 } },
          },
        },
        {
          id = "goBackIntoMournerCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "goBackIntoMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "goBackIntoMournerHQ", when = {} },
      },
    },
    puzzle2 = {
      rules = {
        {
          id = "searchMagentaChest",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_3_EAST" },
              },
            },
          },
        },
        {
          id = "pullDispenser2",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_11_15" },
              },
            },
          },
        },
        {
          id = "puzzle2Pillar6",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_2_2_3" },
              },
            },
          },
        },
        {
          id = "puzzle2Pillar5",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_2_2_5" },
              },
            },
          },
        },
        {
          id = "puzzle2Pillar4",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_2_5_6" },
              },
            },
          },
        },
        {
          id = "puzzle2Pillar3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_7" },
              },
            },
          },
        },
        {
          id = "puzzle2Pillar2",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_7_9" },
              },
            },
          },
        },
        {
          id = "puzzle2Pillar1",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
              },
            },
          },
        },
        {
          id = "pullDispenser2",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "genericGoDownToFloor1",
          when = {
            {
              any = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { box = { 1853, 4608, 1918, 4634, 2 } },
              },
            },
          },
        },
        {
          id = "genericGoUpToFloor1",
          when = {
            { box = { 1853, 4608, 1918, 4673, 0 } },
          },
        },
        {
          id = "enterTempleOfLight",
          when = {
            { box = { 1919, 4590, 2033, 4687, 0 } },
          },
        },
        {
          id = "goBackIntoMournerCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "goBackIntoMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "goBackIntoMournerHQ", when = {} },
      },
    },
    puzzle3 = {
      rules = {
        {
          id = "searchYellowChest",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1858, 4647, 1862, 4668, 0 } },
                    { box = { 1863, 4652, 1880, 4661, 0 } },
                  },
                },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_1_SOUTH" },
              },
            },
          },
        },
        {
          id = "pullDispenser3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_1_SOUTH" },
              },
            },
          },
        },
        {
          id = "puzzle3Pillar9",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1858, 4647, 1862, 4668, 0 } },
                    { box = { 1863, 4652, 1880, 4661, 0 } },
                  },
                },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_1_UP" },
              },
            },
          },
        },
        {
          id = "enterNorthWestRoomPuzzle3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_1_UP" },
              },
            },
          },
        },
        {
          id = "goDownFromF1Puzzle3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_1_UP" },
              },
            },
          },
        },
        {
          id = "goDownFromF2NorthRoomPuzzle3",
          when = {
            {
              all = {
                { box = { 1891, 4659, 1918, 4667, 2 } },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
              },
            },
          },
        },
        {
          id = "goDownFromF2Puzzle3",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_1_UP" },
              },
            },
          },
        },
        {
          id = "puzzle3Pillar8",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
              },
            },
          },
        },
        {
          id = "goUpToFloor2Puzzle3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
              },
            },
          },
        },
        {
          id = "puzzle3Pillar7",
          when = {
            {
              all = {
                { box = { 1891, 4659, 1918, 4667, 2 } },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_2_3_UP" },
              },
            },
          },
        },
        {
          id = "goUpLadderNorthForPuzzle3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_2_3_UP" },
              },
            },
          },
        },
        {
          id = "puzzle3Pillar6RemoveYellow",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_2_3_EAST" },
              },
            },
          },
        },
        {
          id = "puzzle3Pillar6",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_2_2_3" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1887, 4665, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_2" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar to the north and point it east.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1887, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_5" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar to the west and point it north.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1898, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_6" },
            { id = 6643, kind = "item" },
          },
          requires = {
            { id = 6643, name = "Cyan crystal" },
          },
          text = "Put a cyan crystal in the pillar to the west.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1909, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_7" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar to the north and point it west.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1909, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_9" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar next to the dispenser and have the light point north.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
              },
            },
          },
        },
        {
          id = "pullDispenser3",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "genericGoDownToFloor1",
          when = {
            {
              any = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { box = { 1853, 4608, 1918, 4634, 2 } },
              },
            },
          },
        },
        {
          id = "genericGoUpToFloor1",
          when = {
            { box = { 1853, 4608, 1918, 4673, 0 } },
          },
        },
        {
          id = "enterTempleOfLight",
          when = {
            { box = { 1919, 4590, 2033, 4687, 0 } },
          },
        },
        {
          id = "goBackIntoMournerCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "goBackIntoMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "goBackIntoMournerHQ", when = {} },
      },
    },
    puzzle4 = {
      rules = {
        {
          id = "searchCyanChest",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1858, 4611, 1862, 4627, 0 } },
                    { box = { 1863, 4618, 1881, 4623, 0 } },
                  },
                },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_13_UP" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1863, 4613, 0 }, kind = "object", name = "MOURNING_DOOR_1_13_EAST" },
          },
          text = "Enter the south west cyan room and search the chest.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1903, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
          },
          text = "Go down to the ground floor.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goDownRope",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 1, varbit = "MOURNING_TEMPLE_ROPE" },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_13_UP" },
              },
            },
          },
        },
        {
          id = "useRope",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_13_UP" },
              },
            },
          },
        },
        {
          id = "goDownFromF2Puzzle4",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_13_UP" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1860, 4639, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_8" },
          },
          text = "Remove the item from the pillar in the west of the second floor.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "puzzle4Pillar9",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 1, varbit = "MOURNING_LIGHT_TEMPLE_3_1_8" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1860, 4665, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_1" },
          },
          text = "Turn the mirror in the pillar in the room to point the light east to leave.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1858, 4647, 1862, 4668, 0 } },
                    { box = { 1863, 4652, 1880, 4661, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goUpToFirstFloorPuzzle4",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
              },
            },
          },
        },
        {
          id = "puzzle4Pillar8",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
              },
            },
          },
        },
        {
          id = "goUpToFloor2Puzzle4",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_3_2_3" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1898, 4668, 2 }, kind = "object", name = "MOURNING_TEMPLE_LADDER_WALL_TOP" },
          },
          text = "Go down the north ladder to the first floor.",
          when = {
            {
              all = {
                { box = { 1891, 4659, 1918, 4667, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1898, 4665, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_3" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar next to you and point it west.",
          when = {
            {
              all = {
                { box = { 1891, 4659, 1918, 4667, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1898, 4668, 1 }, kind = "object", name = "MOURNING_TEMPLE_LADDER_WALL" },
          },
          text = "Go up the north ladder to the second floor.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1898, 4665, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_3" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar to the east and point it up.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1887, 4665, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_2" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar to the north and point it east.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1887, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_5" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar to the west and point it north.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "puzzle4Pillar3RemoveCyan",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 4, varbit = "MOURNING_LIGHT_TEMPLE_2_5_6" },
              },
            },
          },
        },
        {
          id = "puzzle4Pillar3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_7" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1909, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_7" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar to the north and point it west.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1909, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_9" },
            { id = 6639, kind = "item" },
          },
          requires = {
            { id = 6639, name = "Hand mirror" },
          },
          text = "Put a mirror in the pillar next to the dispenser and have the light point north.",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
              },
            },
          },
        },
        {
          dialog = { "Pull it.", "Take everything." },
          highlights = {
            { coords = { 1913, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_WALL_LEVER" },
          },
          text = "Pull the Crystal Dispenser in the east room to reset the puzzle.",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "genericGoDownToFloor1",
          when = {
            {
              any = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { box = { 1853, 4608, 1918, 4634, 2 } },
              },
            },
          },
        },
        {
          id = "genericGoUpToFloor1",
          when = {
            { box = { 1853, 4608, 1918, 4673, 0 } },
          },
        },
        {
          id = "enterTempleOfLight",
          when = {
            { box = { 1919, 4590, 2033, 4687, 0 } },
          },
        },
        {
          id = "goBackIntoMournerCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "goBackIntoMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "goBackIntoMournerHQ", when = {} },
      },
    },
    puzzle5Part2 = {
      rules = {
        {
          id = "searchMagentaYellowChest",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_1_14_EAST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_16_NORTH" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar14",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_15" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_1_14_EAST" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_16_UP" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar13",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_15" },
                { eq = 3, varbit = "MOURNING_LIGHT_TEMPLE_1_10_14" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_16_UP" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar12",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 0 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_15" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_16_UP" },
              },
            },
          },
        },
        {
          id = "goDownFromF1Puzzle5",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_15" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_16_UP" },
              },
            },
          },
        },
        {
          id = "goDownFromF2Puzzle5",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1853, 4635, 1918, 4673, 2 } },
                    { box = { 1853, 4608, 1918, 4634, 2 } },
                  },
                },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_15" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_16_UP" },
              },
            },
          },
        },
        {
          text = "You haven't placed a blue crystal in the blue room. Place one there to continue.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "puzzle5Pillar11",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4634, 2 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_15" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_15_16" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar10",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4634, 2 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_15" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_10_UP" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar9",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4634, 2 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_12" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_10_11" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_11_15" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar8",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4634, 2 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_6_11" },
              },
            },
          },
        },
        {
          id = "goUpFromMiddleToSouthPuzzle5",
          when = {
            {
              all = {
                { box = { 1890, 4637, 1892, 4641, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_6_11" },
              },
            },
          },
        },
        {
          id = "goDownToMiddleFromNorthPuzzle5",
          when = {
            {
              all = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_3_6_11" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar7",
          when = {
            {
              all = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_UP" },
              },
            },
          },
        },
        {
          id = "goUpFromMiddleToNorthPuzzle5",
          when = {
            {
              all = {
                { box = { 1890, 4637, 1892, 4641, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_UP" },
              },
            },
          },
        },
        {
          id = "goDownToMiddleFromSouthPuzzle5",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4634, 2 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_UP" },
              },
            },
          },
        },
        {
          id = "goUpToFloor2Puzzle5",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_UP" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar5RemoveMirror",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                {
                  any = {
                  { gte = 1, varbit = "MOURNING_LIGHT_TEMPLE_2_15_EAST" },
                  { gte = 1, varbit = "MOURNING_LIGHT_TEMPLE_2_15_UP" },
                  { gte = 1, varbit = "MOURNING_LIGHT_TEMPLE_1_15_UP" },
                  { gte = 1, varbit = "MOURNING_LIGHT_TEMPLE_2_15_WEST" },
                  },
                },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar3RotateUp",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_11_15" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar4",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_11" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_7" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar2",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_7_9" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar1",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
              },
            },
          },
        },
        {
          id = "pullDispenser5",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "genericGoDownToFloor1",
          when = {
            {
              any = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { box = { 1853, 4608, 1918, 4634, 2 } },
              },
            },
          },
        },
        {
          id = "genericGoUpToFloor1",
          when = {
            { box = { 1853, 4608, 1918, 4673, 0 } },
          },
        },
        {
          id = "enterTempleOfLight",
          when = {
            { box = { 1919, 4590, 2033, 4687, 0 } },
          },
        },
        {
          id = "goBackIntoMournerCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "goBackIntoMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "goBackIntoMournerHQ", when = {} },
      },
    },
    puzzle5PlaceBlue = {
      rules = {
        {
          id = "puzzle5Pillar5RemoveMirror",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { box = { 1911, 4611, 1917, 4615, 1 } },
                        { widget = { "you place the blue crystal in the pillar." } },
                      },
                    },
                  },
                  once = true,
                },
                { eq = 5, varbit = "MOURNING_LIGHT_TEMPLE_1_16_UP" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar6",
          when = {
            {
              all = {
                { box = { 1911, 4611, 1917, 4615, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_15_EAST" },
              },
            },
          },
        },
        {
          id = "climbWallSupportPuzzle5",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_15_EAST" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar5",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_11_15" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar4",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_11" },
              },
            },
          },
        },
        {
          id = "pullDispenser5",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 2, varbit = "MOURNING_LIGHT_TEMPLE_2_5_6" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar3",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_6_7" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar2",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
                { eq = 7, varbit = "MOURNING_LIGHT_TEMPLE_2_7_9" },
              },
            },
          },
        },
        {
          id = "puzzle5Pillar1",
          when = {
            {
              all = {
                { box = { 1853, 4608, 1918, 4673, 1 } },
                { eq = 0, varbit = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY" },
              },
            },
          },
        },
        {
          id = "pullDispenser5",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "climbUpRope",
          when = {
            {
              any = {
                { box = { 1858, 4611, 1862, 4627, 0 } },
                { box = { 1863, 4618, 1881, 4623, 0 } },
              },
            },
          },
        },
        {
          id = "genericGoDownToFloor1",
          when = {
            {
              any = {
                { box = { 1853, 4635, 1918, 4673, 2 } },
                { box = { 1853, 4608, 1918, 4634, 2 } },
              },
            },
          },
        },
        {
          id = "genericGoUpToFloor1",
          when = {
            { box = { 1853, 4608, 1918, 4673, 0 } },
          },
        },
        {
          id = "enterTempleOfLight",
          when = {
            { box = { 1919, 4590, 2033, 4687, 0 } },
          },
        },
        {
          id = "goBackIntoMournerCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "goBackIntoMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "puzzle5Pillar5", when = {} },
      },
    },
  },
  stepDefs = {
    bringCrystalToArianwyn = {
      id = "bringCrystalToArianwyn",
      highlights = {
        { coords = { 2354, 3170, 0 }, kind = "npc", id = "WTL_ARIANWYN" },
      },
      requires = {
        { id = 6650, name = "Blackened crystal" },
      },
      text = "Bring the crystal to Arianwyn in Lletya.",
    },
    climbUpRope = {
      id = "climbUpRope",
      highlights = {
        { coords = { 1877, 4620, 0 }, kind = "object", name = "MOURNING_TEMPLE_WAY_ROPEMULTI" },
      },
      text = "Return to the first floor and reset the puzzle.",
    },
    climbWallSupport = {
      id = "climbWallSupport",
      highlights = {
        { coords = { 1902, 4612, 1 }, kind = "object", name = "MOURNING_TEMPLE_AGILITY_HANGING" },
      },
      text = "Attempt to climb the wall support to the south west. You may fail this multiple times. Agility boosts help your chances.",
    },
    climbWallSupportPuzzle5 = {
      id = "climbWallSupportPuzzle5",
      highlights = {
        { coords = { 1902, 4612, 1 }, kind = "object", name = "MOURNING_TEMPLE_AGILITY_HANGING" },
      },
      requires = {
        { id = 6644, name = "Blue crystal" },
      },
      text = "Make sure you have the blue crystal, and attempt to climb the wall support to the south west. You may fail this multiple times.",
    },
    enterCave = {
      id = "enterCave",
      highlights = {
        { coords = { 2034, 4636, 0 }, kind = "object", name = "MOURNER_HIDEOUT_DOOR4" },
      },
      text = "Enter the Mourner Caves.",
    },
    enterDeathAltar = {
      id = "enterDeathAltar",
      highlights = {
        { coords = { 1860, 4639, 0 }, kind = "object", name = "DEATHTEMPLE_RUINED" },
      },
      requires = {
        { name = "Access to the Death Altar" },
      },
      text = "Enter the death altar ruins.",
    },
    enterDeathAltarBarrier = {
      id = "enterDeathAltarBarrier",
      highlights = {
        { coords = { 1865, 4639, 0 }, kind = "object", name = "MOURNING_DOOR_1_C" },
      },
      text = "Enter the barrier to the death altar to the west.",
    },
    enterFloor1Crystal = {
      id = "enterFloor1Crystal",
      highlights = {
        { coords = { 1903, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Enter the Temple of Light, and go up the south staircase to the second floor.",
    },
    enterFloor2Crystal = {
      id = "enterFloor2Crystal",
      highlights = {
        { coords = { 1894, 4620, 1 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_BASE" },
      },
      text = "Go up the south stairs to the second floor.",
    },
    enterMournerBasement = {
      id = "enterMournerBasement",
      highlights = {
        { coords = { 2542, 3327, 0 }, kind = "object", name = "MOURNING_HIDEOUT_TRAP_DOOR" },
      },
      text = "Enter the Mourner HQ basement.",
    },
    enterMournerBasementCrystal = {
      id = "enterMournerBasementCrystal",
      highlights = {
        { coords = { 2542, 3327, 0 }, kind = "object", name = "MOURNING_HIDEOUT_TRAP_DOOR" },
      },
      text = "Enter the Mourner HQ basement.",
    },
    enterMournerCaveCrystal = {
      id = "enterMournerCaveCrystal",
      highlights = {
        { coords = { 2034, 4636, 0 }, kind = "object", name = "MOURNER_HIDEOUT_DOOR4" },
      },
      text = "Enter the Mourner Caves.",
    },
    enterMournerHQ = {
      id = "enterMournerHQ",
      highlights = {
        { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 1506, name = "Gas mask" },
        { id = 6065, name = "Mourner top" },
        { id = 6067, name = "Mourner trousers" },
        { id = 6070, name = "Mourner cloak" },
        { id = 6068, name = "Mourner gloves" },
        { id = 6069, name = "Mourner boots" },
      },
      text = "Talk to Essyllt in the Mourner HQ basement.",
    },
    enterMournerHQCrystal = {
      id = "enterMournerHQCrystal",
      highlights = {
        { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
      },
      requires = {
        { name = "Access to the Death Altar" },
        { id = 6651, name = "Newly made crystal" },
        { id = 1506, name = "Gas mask" },
        { id = 6065, name = "Mourner top" },
        { id = 6067, name = "Mourner trousers" },
        { id = 6070, name = "Mourner cloak" },
        { id = 6068, name = "Mourner gloves" },
        { id = 6069, name = "Mourner boots" },
      },
      text = "Return to the Temple of Light with a Death Talisman, or items for Thorgel for his.",
    },
    enterNorthWestRoomPuzzle3 = {
      id = "enterNorthWestRoomPuzzle3",
      highlights = {
        { coords = { 1863, 4665, 0 }, kind = "object", name = "MOURNING_DOOR_1_1_EAST" },
      },
      text = "Enter the room in the far north west corner.",
    },
    enterTempleOfLight = {
      id = "enterTempleOfLight",
      highlights = {
        { coords = { 1907, 4640, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "goBackIntoMournerHQ" },
        { id = "goBackIntoMournerBasement" },
        { id = "goBackIntoMournerCave" },
      },
      text = "If you are an ironman, you can earn the death talisman later. Return to the Temple of Light. Make sure you're prepared for shadows to be continuously attacking you.",
    },
    genericGoDownToFloor1 = {
      id = "genericGoDownToFloor1",
      highlights = {
        { coords = { 1894, 4620, 2 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_TOP" },
      },
      text = "Go down to the first floor.",
    },
    genericGoUpToFloor1 = {
      id = "genericGoUpToFloor1",
      highlights = {
        { coords = { 1903, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Go up the stairs to the first floor.",
    },
    getDeathTalisman = {
      id = "getDeathTalisman",
      text = "You need to get a Death Talisman. Buy one, or talk to the dwarf at the Death Altar to help him collect 50 items for one.",
    },
    getDeathTalismanInCentre = {
      id = "getDeathTalismanInCentre",
      dialog = { "Okay sure thing, what do you need?", "I've got some of them with me.", "Yeah sure." },
      highlights = {
        { coords = { 1881, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_B" },
      },
      text = "Get a Death Talisman and return. Buy one, or help Thorgel at the altar for one. TURN THE MIDDLE PILLAR TO POINT BACK EAST OR YOU'LL HAVE TO RETURN VIA THE UNDERGROUND PASS.",
    },
    goBackIntoMournerBasement = {
      id = "goBackIntoMournerBasement",
      highlights = {
        { coords = { 2542, 3327, 0 }, kind = "object", name = "MOURNING_HIDEOUT_TRAP_DOOR" },
      },
      text = "Enter the Mourner HQ basement.",
    },
    goBackIntoMournerCave = {
      id = "goBackIntoMournerCave",
      highlights = {
        { coords = { 2034, 4636, 0 }, kind = "object", name = "MOURNER_HIDEOUT_DOOR4" },
      },
      text = "Enter the Mourner Caves.",
    },
    goBackIntoMournerHQ = {
      id = "goBackIntoMournerHQ",
      highlights = {
        { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
      },
      requires = {
        { id = 954, name = "Rope" },
        { id = 1506, name = "Gas mask" },
        { id = 6065, name = "Mourner top" },
        { id = 6067, name = "Mourner trousers" },
        { id = 6070, name = "Mourner cloak" },
        { id = 6068, name = "Mourner gloves" },
        { id = 6069, name = "Mourner boots" },
        { name = "Access to the Death Altar" },
        { id = 6651, name = "Newly made crystal (if already have death talisman)" },
      },
      text = "Return to the Temple of Light.",
    },
    goDownFromF1Puzzle3 = {
      id = "goDownFromF1Puzzle3",
      highlights = {
        { coords = { 1903, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      text = "Go down to the ground floor.",
    },
    goDownFromF1Puzzle5 = {
      id = "goDownFromF1Puzzle5",
      highlights = {
        { coords = { 1903, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      text = "Go down to the ground floor.",
    },
    goDownFromF1Puzzle6 = {
      id = "goDownFromF1Puzzle6",
      highlights = {
        { coords = { 1903, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      text = "Go down to the ground floor.",
    },
    goDownFromF2NorthRoomPuzzle3 = {
      id = "goDownFromF2NorthRoomPuzzle3",
      highlights = {
        { coords = { 1898, 4668, 2 }, kind = "object", name = "MOURNING_TEMPLE_LADDER_WALL_TOP" },
      },
      text = "Go down the north ladder to the first floor.",
    },
    goDownFromF2Puzzle3 = {
      id = "goDownFromF2Puzzle3",
      highlights = {
        { coords = { 1894, 4620, 2 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_TOP" },
      },
      substeps = {
        { id = "goDownFromF1Puzzle3" },
      },
      text = "Go down to the ground floor.",
    },
    goDownFromF2Puzzle4 = {
      id = "goDownFromF2Puzzle4",
      highlights = {
        { coords = { 1894, 4620, 2 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_TOP" },
      },
      text = "Go down to the first floor.",
    },
    goDownFromF2Puzzle5 = {
      id = "goDownFromF2Puzzle5",
      highlights = {
        { coords = { 1894, 4620, 2 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_TOP" },
      },
      text = "Go down to the first floor.",
    },
    goDownNorthLadderToF1Puzzle6 = {
      id = "goDownNorthLadderToF1Puzzle6",
      highlights = {
        { coords = { 1898, 4668, 2 }, kind = "object", name = "MOURNING_TEMPLE_LADDER_WALL_TOP" },
      },
      text = "Go down the north ladder to the first floor.",
    },
    goDownRope = {
      id = "goDownRope",
      highlights = {
        { coords = { 1876, 4620, 1 }, kind = "object", name = "MOURNING_TEMPLE_WAY_DOWN" },
      },
      text = "Go down the rope you tied in the south room of the first floor.",
    },
    goDownToCentre = {
      id = "goDownToCentre",
      highlights = {
        { coords = { 1888, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      substeps = {
        { id = "goDownToMiddleFromNorthPuzzle6" },
      },
      text = "Go down to the central area.",
    },
    goDownToMiddleFromNorthPuzzle5 = {
      id = "goDownToMiddleFromNorthPuzzle5",
      highlights = {
        { coords = { 1891, 4642, 2 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      substeps = {
        { id = "goUpFromMiddleToSouthPuzzle5" },
      },
      text = "Go back to the south side of floor 2.",
    },
    goDownToMiddleFromNorthPuzzle6 = {
      id = "goDownToMiddleFromNorthPuzzle6",
      highlights = {
        { coords = { 1891, 4636, 2 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      text = "Go down to the central area.",
    },
    goDownToMiddleFromSouthCrystal = {
      id = "goDownToMiddleFromSouthCrystal",
      highlights = {
        { coords = { 1891, 4636, 2 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      text = "Go down the staircase north of you.",
    },
    goDownToMiddleFromSouthPuzzle5 = {
      id = "goDownToMiddleFromSouthPuzzle5",
      highlights = {
        { coords = { 1891, 4636, 2 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      text = "Go down the staircase north of you.",
    },
    goDownToMiddleFromSouthPuzzle6 = {
      id = "goDownToMiddleFromSouthPuzzle6",
      highlights = {
        { coords = { 1891, 4636, 2 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      text = "Go down the staircase north of you.",
    },
    goToMiddleFromSouth = {
      id = "goToMiddleFromSouth",
      highlights = {
        { coords = { 1891, 4636, 2 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_TOP" },
      },
      text = "Go down the staircase north of you.",
    },
    goUpFromCentre = {
      id = "goUpFromCentre",
      highlights = {
        { coords = { 1888, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      requires = {
        { id = 6651, name = "Newly made crystal" },
      },
      text = "Go up to the dark crystal.",
    },
    goUpFromMiddleToNorth = {
      id = "goUpFromMiddleToNorth",
      highlights = {
        { coords = { 1891, 4642, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Go up the stairs to the north.",
    },
    goUpFromMiddleToNorthPuzzle5 = {
      id = "goUpFromMiddleToNorthPuzzle5",
      highlights = {
        { coords = { 1891, 4642, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Go up the stairs to the north.",
    },
    goUpFromMiddleToNorthPuzzle6 = {
      id = "goUpFromMiddleToNorthPuzzle6",
      highlights = {
        { coords = { 1891, 4642, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Go up the stairs to the north.",
    },
    goUpFromMiddleToSouthPuzzle5 = {
      id = "goUpFromMiddleToSouthPuzzle5",
      highlights = {
        { coords = { 1891, 4636, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Go back to the south side of floor 2.",
    },
    goUpLadderNorthForPuzzle3 = {
      id = "goUpLadderNorthForPuzzle3",
      highlights = {
        { coords = { 1898, 4668, 1 }, kind = "object", name = "MOURNING_TEMPLE_LADDER_WALL" },
      },
      text = "Go up the north ladder to the second floor.",
    },
    goUpNorthLadderToF2Puzzle6 = {
      id = "goUpNorthLadderToF2Puzzle6",
      highlights = {
        { coords = { 1898, 4668, 1 }, kind = "object", name = "MOURNING_TEMPLE_LADDER_WALL" },
      },
      text = "Go up the north ladder to the second floor.",
    },
    goUpSouthLadder = {
      id = "goUpSouthLadder",
      highlights = {
        { coords = { 1894, 4620, 1 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_BASE" },
      },
      text = "Go up the south staircase.",
    },
    goUpStairsTemple = {
      id = "goUpStairsTemple",
      highlights = {
        { coords = { 1903, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Follow the caves to the west to the Temple of Light. Go up the stairs in it.",
    },
    goUpStairsTempleC1 = {
      id = "goUpStairsTempleC1",
      highlights = {
        { coords = { 1903, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Go up the stairs to the first floor.",
    },
    goUpToF1Puzzle6 = {
      id = "goUpToF1Puzzle6",
      highlights = {
        { coords = { 1903, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Go up the stairs to the first floor.",
    },
    goUpToFirstFloorPuzzle4 = {
      id = "goUpToFirstFloorPuzzle4",
      highlights = {
        { coords = { 1903, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      text = "Go up the stairs to the first floor.",
    },
    goUpToFloor2Puzzle3 = {
      id = "goUpToFloor2Puzzle3",
      highlights = {
        { coords = { 1897, 4613, 1 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_BASE" },
      },
      text = "Go up the south staircase to the second floor.",
    },
    goUpToFloor2Puzzle4 = {
      id = "goUpToFloor2Puzzle4",
      highlights = {
        { coords = { 1897, 4613, 1 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_BASE" },
      },
      text = "Go up the south staircase to the second floor.",
    },
    goUpToFloor2Puzzle5 = {
      id = "goUpToFloor2Puzzle5",
      highlights = {
        { coords = { 1894, 4620, 1 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_BASE" },
      },
      text = "Go up the south staircase to the second floor.",
    },
    goUpToFloor2Puzzle6 = {
      id = "goUpToFloor2Puzzle6",
      highlights = {
        { coords = { 1897, 4613, 1 }, kind = "object", name = "MOURNING_TEMPLE_STAIRS_BASE" },
      },
      text = "Go up the south staircase to the second floor.",
    },
    goUpToNorthToCharge = {
      id = "goUpToNorthToCharge",
      highlights = {
        { coords = { 1891, 4642, 1 }, kind = "object", name = "MOURNING_TEMPLE_CIRCLE_STAIRS_BASE" },
      },
      requires = {
        { id = 6651, name = "Newly made crystal" },
      },
      text = "Go up the stairs to the north.",
    },
    leaveDeathAltar = {
      id = "leaveDeathAltar",
      highlights = {
        { coords = { 2208, 4829, 0 }, kind = "object", name = "DEATHTEMPLE_EXIT_PORTAL" },
      },
      substeps = {
        { id = "enterMournerHQCrystal" },
        { id = "enterMournerBasementCrystal" },
        { id = "enterMournerCaveCrystal" },
        { id = "enterFloor1Crystal" },
        { id = "enterFloor2Crystal" },
        { id = "goDownToMiddleFromSouthCrystal" },
        { id = "useCrystalOnCrystal" },
        { id = "goUpToNorthToCharge" },
        { id = "goUpFromCentre" },
        { id = "turnPillarFromTemple" },
      },
      text = "Leave the Death Altar and go use the charged crystal on the dark crystal.",
    },
    pullDispenser1 = {
      id = "pullDispenser1",
      dialog = { "Pull the lever.", "Pull it.", "Take everything." },
      highlights = {
        { coords = { 1913, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_WALL_LEVER" },
      },
      text = "Pull the Crystal Dispenser in the east room.",
    },
    pullDispenser2 = {
      id = "pullDispenser2",
      dialog = { "Pull it.", "Take everything." },
      highlights = {
        { coords = { 1913, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_WALL_LEVER" },
      },
      text = "Pull the Crystal Dispenser in the east room to reset the puzzle.",
    },
    pullDispenser3 = {
      id = "pullDispenser3",
      dialog = { "Pull it.", "Take everything." },
      highlights = {
        { coords = { 1913, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_WALL_LEVER" },
      },
      text = "Pull the Crystal Dispenser in the east room to reset the puzzle.",
    },
    pullDispenser5 = {
      id = "pullDispenser5",
      dialog = { "Pull it.", "Take everything." },
      highlights = {
        { coords = { 1913, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_WALL_LEVER" },
      },
      text = "Pull the Crystal Dispenser in the east room to reset the puzzle, and take all the items.",
    },
    pullDispenser6 = {
      id = "pullDispenser6",
      dialog = { "Pull it.", "Take everything." },
      highlights = {
        { coords = { 1913, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_WALL_LEVER" },
      },
      text = "Pull the Crystal Dispenser in the east room to reset the puzzle, and take all the items.",
    },
    puzzle1Pillar1 = {
      id = "puzzle1Pillar1",
      highlights = {
        { coords = { 1909, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_9" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar next to the dispenser and have the light point north.",
    },
    puzzle1Pillar2 = {
      id = "puzzle1Pillar2",
      highlights = {
        { coords = { 1909, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_7" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the north and point it west.",
    },
    puzzle1Pillar3 = {
      id = "puzzle1Pillar3",
      highlights = {
        { coords = { 1898, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_6" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the west and point it south.",
    },
    puzzle1Pillar4 = {
      id = "puzzle1Pillar4",
      highlights = {
        { coords = { 1898, 4628, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_11" },
        { id = 6641, kind = "item" },
      },
      requires = {
        { id = 6641, name = "Yellow crystal" },
      },
      text = "Put a yellow crystal in the pillar to the south.",
    },
    puzzle1Pillar5 = {
      id = "puzzle1Pillar5",
      highlights = {
        { coords = { 1898, 4613, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_15" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the south and point it east.",
    },
    puzzle2Pillar1 = {
      id = "puzzle2Pillar1",
      highlights = {
        { coords = { 1909, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_9" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar next to the dispenser and have the light point north.",
    },
    puzzle2Pillar2 = {
      id = "puzzle2Pillar2",
      highlights = {
        { coords = { 1909, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_7" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the north and point it west.",
    },
    puzzle2Pillar3 = {
      id = "puzzle2Pillar3",
      highlights = {
        { coords = { 1898, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_6" },
        { id = 6643, kind = "item" },
      },
      requires = {
        { id = 6643, name = "Cyan crystal" },
      },
      text = "Put a cyan crystal in the pillar to the west.",
    },
    puzzle2Pillar4 = {
      id = "puzzle2Pillar4",
      highlights = {
        { coords = { 1887, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_5" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the west and point it north.",
    },
    puzzle2Pillar5 = {
      id = "puzzle2Pillar5",
      highlights = {
        { coords = { 1887, 4665, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_2" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the north and point it east.",
    },
    puzzle2Pillar6 = {
      id = "puzzle2Pillar6",
      highlights = {
        { coords = { 1898, 4665, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_3" },
        { id = 6641, kind = "item" },
      },
      requires = {
        { id = 6641, name = "Yellow crystal" },
      },
      text = "Put a yellow crystal in the pillar to the east.",
    },
    puzzle3Pillar6 = {
      id = "puzzle3Pillar6",
      highlights = {
        { coords = { 1898, 4665, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_3" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the east and point it up.",
    },
    puzzle3Pillar6RemoveYellow = {
      id = "puzzle3Pillar6RemoveYellow",
      highlights = {
        { coords = { 1898, 4665, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_3" },
      },
      substeps = {
        { id = "puzzle3Pillar6" },
      },
      text = "Take the yellow crystal out of the pillar, and replace it with a mirror pointing up.",
    },
    puzzle3Pillar7 = {
      id = "puzzle3Pillar7",
      highlights = {
        { coords = { 1898, 4665, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_3" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar next to you and point it west.",
    },
    puzzle3Pillar8 = {
      id = "puzzle3Pillar8",
      highlights = {
        { coords = { 1860, 4665, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_1" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the far north-west corner's pillar pointing down.",
    },
    puzzle3Pillar9 = {
      id = "puzzle3Pillar9",
      highlights = {
        { coords = { 1860, 4665, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_1" },
      },
      text = "Turn the mirror in the pillar in the room to point the light south.",
    },
    puzzle4Pillar3 = {
      id = "puzzle4Pillar3",
      highlights = {
        { coords = { 1898, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_6" },
        { id = 6641, kind = "item" },
      },
      requires = {
        { id = 6641, name = "Yellow crystal" },
      },
      text = "Put a yellow crystal in the pillar to north west of the dispenser.",
    },
    puzzle4Pillar3RemoveCyan = {
      id = "puzzle4Pillar3RemoveCyan",
      highlights = {
        { coords = { 1898, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_6" },
      },
      substeps = {
        { id = "puzzle4Pillar3" },
      },
      text = "Take the cyan crystal out of the pillar north of the stairs, and replace it with a yellow crystal.",
    },
    puzzle4Pillar8 = {
      id = "puzzle4Pillar8",
      highlights = {
        { coords = { 1860, 4665, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_1" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the far north-west corner's pillar pointing south.",
    },
    puzzle4Pillar9 = {
      id = "puzzle4Pillar9",
      highlights = {
        { coords = { 1860, 4613, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_13" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Go to the far south-west corner and place a mirror pointing down.",
    },
    puzzle5Pillar1 = {
      id = "puzzle5Pillar1",
      highlights = {
        { coords = { 1909, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_9" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar next to the dispenser and have the light point north.",
    },
    puzzle5Pillar10 = {
      id = "puzzle5Pillar10",
      highlights = {
        { coords = { 1898, 4613, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_15" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the pillar to the south east and point it east.",
    },
    puzzle5Pillar11 = {
      id = "puzzle5Pillar11",
      highlights = {
        { coords = { 1915, 4613, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_16" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the pillar to the east and point it down.",
    },
    puzzle5Pillar12 = {
      id = "puzzle5Pillar12",
      highlights = {
        { coords = { 1887, 4628, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_10" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Add a mirror to the pillar where green light is coming down, and point it south.",
    },
    puzzle5Pillar13 = {
      id = "puzzle5Pillar13",
      highlights = {
        { coords = { 1887, 4613, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_14" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Add a mirror to the pillar to the south, and point it east.",
    },
    puzzle5Pillar14 = {
      id = "puzzle5Pillar14",
      highlights = {
        { coords = { 1915, 4613, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_16" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Enter the south east room, and add a mirror pointing to the north.",
    },
    puzzle5Pillar2 = {
      id = "puzzle5Pillar2",
      highlights = {
        { coords = { 1909, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_7" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the north and point it west.",
    },
    puzzle5Pillar3 = {
      id = "puzzle5Pillar3",
      highlights = {
        { coords = { 1898, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_6" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the west and point it south.",
    },
    puzzle5Pillar3RotateUp = {
      id = "puzzle5Pillar3RotateUp",
      highlights = {
        { coords = { 1898, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_6" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Have the mirror in the pillar north west of the dispenser point up.",
    },
    puzzle5Pillar4 = {
      id = "puzzle5Pillar4",
      highlights = {
        { coords = { 1898, 4628, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_11" },
        { id = 6641, kind = "item" },
      },
      requires = {
        { id = 6641, name = "Yellow crystal" },
      },
      text = "Put a yellow crystal in the pillar to the south.",
    },
    puzzle5Pillar5 = {
      id = "puzzle5Pillar5",
      highlights = {
        { coords = { 1898, 4613, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_15" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the south and point it east.",
    },
    puzzle5Pillar5RemoveMirror = {
      id = "puzzle5Pillar5RemoveMirror",
      highlights = {
        { coords = { 1898, 4613, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_15" },
      },
      text = "REMOVE the mirror from the pillar in the south of the first floor.",
    },
    puzzle5Pillar6 = {
      id = "puzzle5Pillar6",
      highlights = {
        { coords = { 1915, 4613, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_16" },
        { id = 6644, kind = "item" },
      },
      requires = {
        { id = 6644, name = "Blue crystal" },
      },
      text = "Put a blue crystal in the pillar in the blue room.",
    },
    puzzle5Pillar7 = {
      id = "puzzle5Pillar7",
      highlights = {
        { coords = { 1898, 4650, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_6" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the pillar north east of you and face it south.",
    },
    puzzle5Pillar8 = {
      id = "puzzle5Pillar8",
      highlights = {
        { coords = { 1898, 4628, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_11" },
      },
      requires = {
        { name = "Fractured crystal" },
      },
      text = "Place the fractured crystal in the pillar a bit east.",
    },
    puzzle5Pillar9 = {
      id = "puzzle5Pillar9",
      highlights = {
        { coords = { 1887, 4628, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_10" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the pillar to the west and point it down.",
    },
    puzzle6Pillar1 = {
      id = "puzzle6Pillar1",
      highlights = {
        { coords = { 1909, 4639, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_9" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar next to the dispenser and have the light point north.",
    },
    puzzle6Pillar10 = {
      id = "puzzle6Pillar10",
      highlights = {
        { coords = { 1898, 4665, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_3" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar next to you and point it west.",
    },
    puzzle6Pillar11 = {
      id = "puzzle6Pillar11",
      highlights = {
        { coords = { 1887, 4628, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_10" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the pillar to the north of the stairs and point it west.",
    },
    puzzle6Pillar12 = {
      id = "puzzle6Pillar12",
      highlights = {
        { coords = { 1909, 4628, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_12" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the pillar to the far east, and point it west.",
    },
    puzzle6Pillar13 = {
      id = "puzzle6Pillar13",
      highlights = {
        { coords = { 1898, 4628, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_11" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror to the west and point it north.",
    },
    puzzle6Pillar14 = {
      id = "puzzle6Pillar14",
      highlights = {
        { coords = { 1898, 4650, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_6" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the pillar north east of the stairs pointing west.",
    },
    puzzle6Pillar15 = {
      id = "puzzle6Pillar15",
      highlights = {
        { coords = { 1887, 4650, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_5" },
        { id = 6644, kind = "item" },
      },
      requires = {
        { id = 6644, name = "Blue crystal" },
      },
      text = "Place the blue crystal in the pillar to the west.",
    },
    puzzle6Pillar16 = {
      id = "puzzle6Pillar16",
      highlights = {
        { coords = { 1860, 4665, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_1" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the far north-west corner's pillar pointing south.",
    },
    puzzle6Pillar17 = {
      id = "puzzle6Pillar17",
      highlights = {
        { coords = { 1860, 4639, 2 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_3_8" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Place a mirror in the south pillar pointing east.",
    },
    puzzle6Pillar2 = {
      id = "puzzle6Pillar2",
      highlights = {
        { coords = { 1909, 4650, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_7" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the north and point it down.",
    },
    puzzle6Pillar3 = {
      id = "puzzle6Pillar3",
      highlights = {
        { coords = { 1909, 4650, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_7" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar north of the stairs and have the light point west.",
    },
    puzzle6Pillar4 = {
      id = "puzzle6Pillar4",
      highlights = {
        { coords = { 1898, 4650, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_6" },
      },
      requires = {
        { name = "Fractured crystal" },
      },
      text = "Put the fractured crystal (dark/light side split down middle) in the pillar to the west.",
    },
    puzzle6Pillar5 = {
      id = "puzzle6Pillar5",
      highlights = {
        { coords = { 1898, 4665, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_3" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar north and have the light point up.",
    },
    puzzle6Pillar6 = {
      id = "puzzle6Pillar6",
      highlights = {
        { coords = { 1898, 4628, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_11" },
      },
      requires = {
        { name = "Fractured crystal" },
      },
      text = "Put the other fractured crystal in the pillar south of the other fractured crystal.",
    },
    puzzle6Pillar7 = {
      id = "puzzle6Pillar7",
      highlights = {
        { coords = { 1887, 4628, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_10" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Add a mirror to the pillar to the west, and point it up.",
    },
    puzzle6Pillar8 = {
      id = "puzzle6Pillar8",
      highlights = {
        { coords = { 1909, 4628, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_12" },
        { id = 6639, kind = "item" },
      },
      requires = {
        { id = 6639, name = "Hand mirror" },
      },
      text = "Put a mirror in the pillar to the east and have the light point up.",
    },
    puzzle6Pillar9 = {
      id = "puzzle6Pillar9",
      highlights = {
        { coords = { 1898, 4665, 1 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_2_3" },
        { id = 6641, kind = "item" },
      },
      requires = {
        { id = 6641, name = "Yellow crystal" },
      },
      text = "Go to the far north where the ladder going up is, and place the yellow crystal there.",
    },
    returnToArianwyn = {
      id = "returnToArianwyn",
      highlights = {
        { coords = { 2354, 3170, 0 }, kind = "tile" },
      },
      text = "Return to Arianwyn in Lletya.",
    },
    searchBlueChest = {
      id = "searchBlueChest",
      highlights = {
        { coords = { 1917, 4613, 1 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_2_CLOSED" },
        { kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_2_OPEN" },
      },
      text = "Search the chest in the blue light room.",
    },
    searchCorpse = {
      id = "searchCorpse",
      highlights = {
        { coords = { 1925, 4642, 0 }, kind = "object", name = "MOURNING_DEAD_GUARD4" },
      },
      text = "Follow the caves to the west until you reach the Temple of Light. Search the guard corpse nearby.",
    },
    searchCyanChest = {
      id = "searchCyanChest",
      highlights = {
        { coords = { 1858, 4613, 0 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_4_CLOSED" },
        { kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_4_OPEN" },
      },
      text = "Search the chest in the south west room.",
    },
    searchMagentaChest = {
      id = "searchMagentaChest",
      highlights = {
        { coords = { 1917, 4665, 1 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_3_CLOSED" },
        { kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_3_OPEN" },
      },
      text = "Search the chest in the magenta room in the north east corner.",
    },
    searchMagentaYellowChest = {
      id = "searchMagentaYellowChest",
      highlights = {
        { coords = { 1910, 4622, 0 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_6_CLOSED" },
        { kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_6_OPEN" },
      },
      text = "Search the chest in the room north of you.",
    },
    searchYellowChest = {
      id = "searchYellowChest",
      highlights = {
        { coords = { 1880, 4659, 0 }, kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_5_CLOSED" },
        { kind = "object", name = "MOURNING_TEMPLE_LIGHT_PARTS_5_OPEN" },
      },
      text = "Search the chest in the room south of you.",
    },
    talkToArianwynAfterGivingCrystal = {
      id = "talkToArianwynAfterGivingCrystal",
      highlights = {
        { coords = { 2354, 3170, 0 }, kind = "npc", name = "WTL_ARIANWYN" },
      },
      text = "Talk to Arianwyn in Lletya.",
    },
    talkToElunedAfterGivingCrystal = {
      id = "talkToElunedAfterGivingCrystal",
      highlights = {
        { coords = { 2354, 3169, 0 }, kind = "npc", name = "ROVING_FEMALE_WOODELF_TEMP_1" },
      },
      text = "Talk to Eluned in Lletya next to Arianwyn.",
    },
    talkToEssyllt = {
      id = "talkToEssyllt",
      highlights = {
        { coords = { 2043, 4631, 0 }, kind = "npc", name = "MOURNER_HIDEOUT_HEAD_MOURNER" },
      },
      substeps = {
        { id = "enterMournerHQ" },
        { id = "enterMournerHQ" },
      },
      text = "Talk to Essyllt.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2352, 3172, 0 }, kind = "npc", name = "ROVING_FEMALE_WOODELF_TEMP_1" },
      },
      text = "Talk to Arianwyn in Lletya.",
    },
    turnKeyMirror = {
      id = "turnKeyMirror",
      highlights = {
        { coords = { 1881, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_B" },
      },
      text = "Enter the central area, and turn the pillar's mirror west.",
    },
    turnKeyMirrorCharging = {
      id = "turnKeyMirrorCharging",
      highlights = {
        { coords = { 1881, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_B" },
      },
      text = "Enter the central area, and turn the pillar's mirror west.",
    },
    turnPillarFromTemple = {
      id = "turnPillarFromTemple",
      highlights = {
        { coords = { 1881, 4639, 0 }, kind = "object", name = "MOURNING_TEMPLE_PILLAR_1_B" },
      },
      requires = {
        { id = 6651, name = "Newly made crystal" },
      },
      text = "Enter the central area, and turn the pillar's mirror east.",
    },
    useChisel = {
      id = "useChisel",
      highlights = {
        { coords = { 1909, 4639, 2 }, kind = "object", name = "MOURNING_TEMPLE_OBSIDIAN_CRYSTAL" },
        { id = 1755, kind = "item" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
      },
      text = "Use a chisel on the dark crystal to the east.",
    },
    useCrystalOnAltar = {
      id = "useCrystalOnAltar",
      highlights = {
        { coords = { 2205, 4836, 0 }, kind = "object", name = "DEATH_ALTAR" },
        { id = 6651, kind = "item" },
      },
      requires = {
        { id = 6651, name = "Newly made crystal" },
      },
      text = "Use the newly made crystal on the death altar.",
    },
    useCrystalOnCrystal = {
      id = "useCrystalOnCrystal",
      highlights = {
        { coords = { 1909, 4639, 2 }, kind = "object", name = "MOURNING_TEMPLE_OBSIDIAN_CRYSTAL" },
        { id = 6651, kind = "item" },
      },
      requires = {
        { id = 6651, name = "Newly made crystal" },
      },
      text = "Use the charged crystal on the dark crystal north of you.",
    },
    useRope = {
      id = "useRope",
      highlights = {
        { coords = { 1876, 4620, 1 }, kind = "object", name = "MOURNING_TEMPLE_WAY_DOWN" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the rocks in the small room in the south of the first floor.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToEssyllt",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "enterMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "enterMournerHQ", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "bringCrystalToArianwyn",
          when = {
            { has = 6650 },
          },
        },
        {
          id = "useChisel",
          when = {
            { box = { 1853, 4635, 1918, 4673, 2 } },
          },
        },
        {
          id = "goUpFromMiddleToNorth",
          when = {
            { box = { 1890, 4637, 1892, 4641, 1 } },
          },
        },
        {
          id = "goToMiddleFromSouth",
          when = {
            { box = { 1853, 4608, 1918, 4634, 2 } },
          },
        },
        {
          id = "goUpSouthLadder",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "goUpStairsTemple",
          when = {
            {
              any = {
                { box = { 1919, 4590, 2033, 4687, 0 } },
                { box = { 1853, 4608, 1918, 4673, 0 } },
              },
            },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "enterMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "enterMournerHQ", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "bringCrystalToArianwyn",
          when = {
            { has = 6650 },
          },
        },
        {
          id = "useChisel",
          when = {
            { box = { 1853, 4635, 1918, 4673, 2 } },
          },
        },
        {
          id = "goUpFromMiddleToNorth",
          when = {
            { box = { 1890, 4637, 1892, 4641, 1 } },
          },
        },
        {
          id = "goToMiddleFromSouth",
          when = {
            { box = { 1853, 4608, 1918, 4634, 2 } },
          },
        },
        {
          id = "goUpSouthLadder",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "goUpStairsTemple",
          when = {
            {
              any = {
                { box = { 1919, 4590, 2033, 4687, 0 } },
                { box = { 1853, 4608, 1918, 4673, 0 } },
              },
            },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "enterMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "enterMournerHQ", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "bringCrystalToArianwyn",
          when = {
            { has = 6650 },
          },
        },
        {
          id = "useChisel",
          when = {
            { box = { 1853, 4635, 1918, 4673, 2 } },
          },
        },
        {
          id = "goUpFromMiddleToNorth",
          when = {
            { box = { 1890, 4637, 1892, 4641, 1 } },
          },
        },
        {
          id = "goToMiddleFromSouth",
          when = {
            { box = { 1853, 4608, 1918, 4634, 2 } },
          },
        },
        {
          id = "goUpSouthLadder",
          when = {
            { box = { 1853, 4608, 1918, 4673, 1 } },
          },
        },
        {
          id = "goUpStairsTemple",
          when = {
            {
              any = {
                { box = { 1919, 4590, 2033, 4687, 0 } },
                { box = { 1853, 4608, 1918, 4673, 0 } },
              },
            },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "enterMournerBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "enterMournerHQ", when = {} },
      },
      trackerValue = 20,
    },
    { id = "talkToElunedAfterGivingCrystal", trackerValue = 30 },
    {
      rules = {
        {
          ["goto"] = "addCrystal",
          when = {
            {
              all = {
                { eq = 1, varbit = "MOURNING_LIGHT_DOOR_1_C_FIRST_TIME" },
              },
            },
          },
        },
        {
          ["goto"] = "deathAltarPuzzle",
          when = {
            {
              all = {
                { eq = 1, varbit = "MOURNING_TEMPLE_PARTS_6" },
              },
            },
          },
        },
        {
          ["goto"] = "puzzle5Part2",
          when = {
            {
              all = {
                { eq = 1, varbit = "MOURNING_TEMPLE_PARTS_5" },
                { eq = 1, varbit = "MOURNING_TEMPLE_PARTS_4" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      all = {
                        { box = { 1911, 4611, 1917, 4615, 1 } },
                        { widget = { "you place the blue crystal in the pillar." } },
                      },
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "puzzle5PlaceBlue",
          when = {
            {
              all = {
                { eq = 1, varbit = "MOURNING_TEMPLE_PARTS_5" },
                { eq = 1, varbit = "MOURNING_TEMPLE_PARTS_4" },
              },
            },
          },
        },
        {
          ["goto"] = "puzzle4",
          when = {
            { eq = 1, varbit = "MOURNING_TEMPLE_PARTS_5" },
          },
        },
        {
          ["goto"] = "puzzle3",
          when = {
            { eq = 1, varbit = "MOURNING_TEMPLE_PARTS_3" },
          },
        },
        {
          ["goto"] = "puzzle2",
          when = {
            { eq = 1, varbit = "MOURNING_TEMPLE_PARTS_2" },
          },
        },
        {
          ["goto"] = "puzzle1",
          when = {
            { eq = 1, varbit = "MOURNING_ARIANWYN_TOLD" },
          },
        },
        { id = "talkToArianwynAfterGivingCrystal", when = {} },
      },
      trackerValue = 40,
    },
    { id = "returnToArianwyn", trackerValue = 50 },
  },
  spec = "1.0",
}
