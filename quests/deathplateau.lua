return {
  id = "death_plateau",
  title = "Death Plateau",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TROLL_QUEST" },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 60 },
    { id = 2028, name = "Premade blurb' sp." },
    { id = 2351, name = "Iron bar" },
    { id = 2309, name = "Bread (UNNOTED)", quantity = 10 },
    { id = 333, name = "Trout (UNNOTED)", quantity = 10 },
  },
  recommended = {
    items = {
      { id = 3867, name = "Games necklace" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "3000 Attack XP",
      "1 x A pair of Steel Claws",
      "The ability to craft claws.",
      "The ability to purchase and equip Climbing Boots.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 60 },
        { id = 2028, name = "Premade blurb' sp." },
      },
      steps = {
        "topStep",
        "talkToEohric1",
        "talkToHarold1",
        "talkToEohric2",
        "takeAsgarnianAle",
        "talkToHarold2",
        "giveHaroldBlurberry",
        "gambleWithHarold",
        "readIou",
        "placeStones",
      },
      name = "The equipment room",
    },
    {
      requirements = {
        { id = 2351, name = "Iron bar" },
      },
      steps = { "enterSabaCave", "talkToSaba", "talkToTenzing1", "talkToDunstan1", "talkToDunstan2" },
      name = "Get spiked boots",
    },
    {
      requirements = {
        { id = 2309, name = "Bread (UNNOTED)", quantity = 10 },
        { name = "Trout (UNNOTED)", quantity = 10 },
      },
      steps = { "talkToTenzing2", "goNorth", "talkToDenulth3" },
      name = "The secret path",
    },
  },
  stepDefs = {
    enterSabaCave = {
      id = "enterSabaCave",
      highlights = {
        { coords = { 2858, 3579, 0 }, kind = "object", name = "DEATH_HERMITCAVE_ENTRANCE" },
      },
      text = "Enter the cave north west of Burthorpe.",
    },
    gambleWithHarold = {
      id = "gambleWithHarold",
      dialog = { 2, "Would you like to gamble?" },
      highlights = {
        { coords = { 2906, 3540, 1 }, kind = "npc", name = "DEATH_GUARD_EQUIPROOM" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 60 },
      },
      text = "Gamble with Harold (101 coins to immediately bankrupt him).",
    },
    giveHaroldBlurberry = {
      id = "giveHaroldBlurberry",
      dialog = { 3, "Can I buy you a drink?" },
      highlights = {
        { coords = { 2906, 3540, 1 }, kind = "npc", name = "DEATH_GUARD_EQUIPROOM" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 60 },
        { id = 2028, name = "Premade blurb' sp." },
      },
      text = "Talk to Harold to give him a Blurberry Special.",
    },
    goNorth = {
      id = "goNorth",
      highlights = {
        { coords = { 2865, 3609, 0 }, kind = "tile" },
      },
      requires = {
        { id = 3104, name = "Secret way map" },
      },
      text = "Exit Tenzing's house into the backyard THROUGH THE NORTH DOOR and OVER THE STILE. Continue north past the Death Plateau warning, and around to the east until you stop and say you've gone far enough.",
    },
    goToEohric1 = {
      id = "goToEohric1",
      highlights = {
        { coords = { 2917, 3561, 0 }, kind = "object", name = "BOARD_GAME_STAIRS_GREY_BASE" },
      },
      text = "Ask Eohric, upstairs in Burthorpe castle, about the guard that was on duty last night.",
    },
    goToEohric2 = {
      id = "goToEohric2",
      highlights = {
        { coords = { 2898, 3567, 0 }, kind = "object", name = "BOARD_GAME_STAIRS_GREY_BASE" },
      },
      text = "Talk to Eohric.",
    },
    goToHaroldDoor1 = {
      id = "goToHaroldDoor1",
      highlights = {
        { coords = { 2917, 3561, 1 }, kind = "object", name = "DEATH_HAROLD_DOOR" },
      },
      text = "Talk to Harold, upstairs in the bar in Burthorpe.",
    },
    goToHaroldDoor2 = {
      id = "goToHaroldDoor2",
      highlights = {
        { coords = { 2906, 3543, 1 }, kind = "object", name = "DEATH_HAROLD_DOOR" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 60 },
        { id = 1905, name = "Asgarnian ale" },
        { id = 2028, name = "Premade blurb' sp." },
      },
      text = "Talk to Harold.",
    },
    goToHaroldDoor3 = {
      id = "goToHaroldDoor3",
      highlights = {
        { coords = { 2906, 3543, 1 }, kind = "object", name = "DEATH_HAROLD_DOOR" },
      },
      text = "If you lost the Combination, retrieve it from Harold.",
    },
    goToHaroldStairs1 = {
      id = "goToHaroldStairs1",
      highlights = {
        { coords = { 2915, 3540, 0 }, kind = "object", name = "STAIRS" },
      },
      text = "Talk to Harold, upstairs in the bar in Burthorpe.",
    },
    goToHaroldStairs2 = {
      id = "goToHaroldStairs2",
      highlights = {
        { coords = { 2915, 3540, 0 }, kind = "object", name = "STAIRS" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 60 },
        { id = 1905, name = "Asgarnian ale" },
        { id = 2028, name = "Premade blurb' sp." },
      },
      text = "Talk to Harold.",
    },
    leaveSabaCave = {
      id = "leaveSabaCave",
      highlights = {
        { coords = { 2269, 4751, 0 }, kind = "object", name = "DEATH_HERMITCAVE_EXIT" },
      },
      text = "Leave Saba's cave.",
    },
    placeBlueStone = {
      id = "placeBlueStone",
      highlights = {
        { coords = { 2894, 3562, 0 }, kind = "object", name = "DEATH_STONE_MECHANISM_CORNER" },
      },
      requires = {
        { name = "Stone ball" },
      },
      text = "Use the blue stone on the mechanism.",
    },
    placeGreenStone = {
      id = "placeGreenStone",
      highlights = {
        { coords = { 2917, 3561, 0 }, kind = "object", name = "DEATH_STONE_MECHANISM_CORNER" },
      },
      requires = {
        { name = "Stone ball" },
      },
      text = "Use the green stone on the mechanism.",
    },
    placePinkStone = {
      id = "placePinkStone",
      highlights = {
        { coords = { 2895, 3563, 0 }, kind = "object", name = "DEATH_STONE_MECHANISM_SIDE" },
      },
      requires = {
        { name = "Stone ball" },
      },
      text = "Use the pink stone on the mechanism.",
    },
    placeRedStone = {
      id = "placeRedStone",
      highlights = {
        { coords = { 2894, 3563, 0 }, kind = "object", name = "DEATH_STONE_MECHANISM_SIDE" },
      },
      requires = {
        { name = "Stone ball" },
      },
      text = "Use the red stone on the mechanism.",
    },
    placeStones = {
      id = "placeStones",
      highlights = {
        { coords = { 2917, 3561, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "placeRedStone" },
        { id = "placeBlueStone" },
        { id = "placeYellowStone" },
        { id = "placePinkStone" },
        { id = "placeGreenStone" },
      },
      text = "Go back to Burthorpe castle, and place the coloured stone balls in the correct spots on the mechanism.",
    },
    placeYellowStone = {
      id = "placeYellowStone",
      highlights = {
        { coords = { 2895, 3562, 0 }, kind = "object", name = "DEATH_STONE_MECHANISM_CORNER" },
      },
      requires = {
        { name = "Stone ball" },
      },
      text = "Use the yellow stone on the mechanism.",
    },
    readIou = {
      id = "readIou",
      requires = {
        { id = 3103, name = "IOU" },
      },
      text = "Read the IOU, and then keep the Combination for the end of the quest.",
    },
    takeAsgarnianAle = {
      id = "takeAsgarnianAle",
      highlights = {
        { coords = { 2906, 3538, 0 }, kind = "tile" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 60 },
        { id = 1905, name = "Asgarnian ale" },
        { id = 2028, name = "Premade blurb' sp." },
      },
      text = "Take an Asgarnian ale from the bar.",
    },
    talkToDenulth3 = {
      id = "talkToDenulth3",
      highlights = {
        { coords = { 2896, 3529, 0 }, kind = "npc", name = "DEATH_IG_COMMANDER" },
      },
      requires = {
        { id = 3104, name = "Secret way map" },
        { id = 3102, name = "Combination" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 2915, 3540, 0 }, kind = "object", name = "STAIRS" },
          },
          text = "If you lost the Combination, retrieve it from Harold.",
        },
        { id = "goToHaroldDoor3" },
        { id = "talkToHarold3" },
      },
      text = "Home Teleport to Burthorpe and talk to Denulth to complete the quest.",
    },
    talkToDenulthForDunstan = {
      id = "talkToDenulthForDunstan",
      highlights = {
        { coords = { 2896, 3529, 0 }, kind = "npc", name = "DEATH_IG_COMMANDER" },
      },
      text = "Ask Denulth about Dunstan's son.",
    },
    talkToDunstan1 = {
      id = "talkToDunstan1",
      highlights = {
        { coords = { 2917, 3561, 0 }, kind = "npc", name = "DEATH_SMITHY" },
      },
      requires = {
        { id = 18788, name = "Climbing boots" },
      },
      substeps = {
        { id = "talkToDenulthForDunstan" },
      },
      text = "Home Teleport to Burthorpe, then speak to Dunstan south-east of Denulth to add spikes to your climbing boots.",
    },
    talkToDunstan2 = {
      id = "talkToDunstan2",
      highlights = {
        { coords = { 2920, 3573, 0 }, kind = "npc", name = "DEATH_SMITHY" },
      },
      requires = {
        { id = 18788, name = "Climbing boots" },
        { id = 3114, name = "Certificate" },
        { id = 2351, name = "Iron bar" },
      },
      text = "Talk to Dunstan to exchange the climbing boots for spiked boots.",
    },
    talkToEohric1 = {
      id = "talkToEohric1",
      dialog = { 1, "I'm looking for the guard that was on last night." },
      highlights = {
        { coords = { 2917, 3561, 1 }, kind = "npc", name = "DEATH_HEADSERVANT" },
      },
      substeps = {
        { id = "goToEohric1" },
      },
      text = "Ask Eohric, upstairs in Burthorpe castle, about the guard that was on duty last night.",
    },
    talkToEohric2 = {
      id = "talkToEohric2",
      highlights = {
        { coords = { 2900, 3566, 1 }, kind = "npc", name = "DEATH_HEADSERVANT" },
      },
      substeps = {
        { id = "goToEohric2" },
      },
      text = "Talk to Eohric.",
    },
    talkToHarold1 = {
      id = "talkToHarold1",
      dialog = { 1, "You're the guard that was on duty last night?" },
      highlights = {
        { coords = { 2906, 3540, 1 }, kind = "npc", name = "DEATH_GUARD_EQUIPROOM" },
      },
      substeps = {
        { id = "goToHaroldStairs1" },
        { id = "goToHaroldDoor1" },
      },
      text = "Talk to Harold, upstairs in the bar in Burthorpe.",
    },
    talkToHarold2 = {
      id = "talkToHarold2",
      highlights = {
        { coords = { 2906, 3540, 1 }, kind = "npc", name = "DEATH_GUARD_EQUIPROOM" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 60 },
        { id = 1905, name = "Asgarnian ale" },
        { id = 2028, name = "Premade blurb' sp." },
      },
      substeps = {
        { id = "goToHaroldStairs2" },
        { id = "goToHaroldDoor2" },
      },
      text = "Talk to Harold.",
    },
    talkToHarold3 = {
      id = "talkToHarold3",
      highlights = {
        { coords = { 2925, 3551, 1 }, kind = "npc", name = "DEATH_GUARD_EQUIPROOM" },
      },
      text = "If you lost the Combination, retrieve it from Harold.",
    },
    talkToSaba = {
      id = "talkToSaba",
      dialog = { "Do you know of another way up Death Plateau?" },
      highlights = {
        { coords = { 2270, 4757, 0 }, kind = "npc", name = "DEATH_HERMIT" },
      },
      text = "Talk to Saba.",
    },
    talkToTenzing1 = {
      id = "talkToTenzing1",
      dialog = { 1, "OK, I'll get those for you." },
      highlights = {
        { coords = { 2820, 3555, 0 }, kind = "npc", name = "DEATH_SHERPA" },
      },
      substeps = {
        { id = "leaveSabaCave" },
      },
      text = "Exit the cave, follow the path west, then south into the house, and talk to Freda.",
    },
    talkToTenzing2 = {
      id = "talkToTenzing2",
      highlights = {
        { coords = { 2820, 3555, 0 }, kind = "npc", name = "DEATH_SHERPA" },
      },
      requires = {
        { id = 3107, name = "Spiked boots" },
        { id = 2309, name = "Bread (UNNOTED)", quantity = 10 },
        { name = "Trout (UNNOTED)", quantity = 10 },
      },
      text = "Bring the spiked boots back to Freda.",
    },
    topStep = {
      id = "topStep",
      dialog = { 1, "Do you have any quests for me?", 1, "Yes." },
      highlights = {
        { coords = { 2896, 3529, 0 }, kind = "npc", name = "DEATH_IG_COMMANDER" },
      },
      text = "Talk to Denulth in Burthorpe. You can get there with the Burthorpe minigame teleport or a games necklace.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToEohric1",
          when = {
            { box = { 2891, 3556, 2906, 3571, 1 } },
          },
        },
        { id = "goToEohric1", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToHarold1",
          when = {
            {
              any = {
                { box = { 2905, 3536, 2906, 3542, 1 } },
                { box = { 2907, 3542, 2907, 3542, 1 } },
              },
            },
          },
        },
        {
          id = "goToHaroldDoor1",
          when = {
            { box = { 2905, 3536, 2915, 3544, 1 } },
          },
        },
        { id = "goToHaroldStairs1", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToEohric2",
          when = {
            { box = { 2891, 3556, 2906, 3571, 1 } },
          },
        },
        { id = "goToEohric2", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToHarold2",
          when = {
            {
              all = {
                { has = 1905 },
                {
                  any = {
                    { box = { 2905, 3536, 2906, 3542, 1 } },
                    { box = { 2907, 3542, 2907, 3542, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToHaroldDoor2",
          when = {
            {
              all = {
                { has = 1905 },
                { box = { 2905, 3536, 2915, 3544, 1 } },
              },
            },
          },
        },
        {
          id = "goToHaroldStairs2",
          when = {
            {
              all = {
                { has = 1905 },
              },
            },
          },
        },
        { id = "takeAsgarnianAle", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "gambleWithHarold",
          when = {
            { dialog = "You give Harold a Blurberry Special." },
          },
        },
        { id = "giveHaroldBlurberry", when = {} },
      },
      trackerValue = 50,
    },
    { id = "readIou", trackerValue = 55 },
    {
      rules = {
        {
          id = "placeGreenStone",
          when = {
            {
              all = {
                { box = { 2893, 3558, 2904, 3569, 0 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "placePinkStone",
          when = {
            {
              all = {
                { box = { 2893, 3558, 2904, 3569, 0 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "placeYellowStone",
          when = {
            {
              all = {
                { box = { 2893, 3558, 2904, 3569, 0 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "placeBlueStone",
          when = {
            {
              all = {
                { box = { 2893, 3558, 2904, 3569, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "placeRedStone",
          when = {
            {
              all = {
                { box = { 2893, 3558, 2904, 3569, 0 } },
              },
            },
          },
        },
        { id = "placeStones", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "talkToDenulth3",
          when = {
            {
              all = {
                { dialog = "You should go and speak to Denulth." },
                { has = 3102 },
              },
            },
          },
        },
        {
          id = "talkToHarold3",
          when = {
            {
              all = {
                { dialog = "You should go and speak to Denulth." },
                {
                  any = {
                    { box = { 2905, 3536, 2906, 3542, 1 } },
                    { box = { 2907, 3542, 2907, 3542, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToHaroldDoor3",
          when = {
            {
              all = {
                { dialog = "You should go and speak to Denulth." },
                { box = { 2905, 3536, 2915, 3544, 1 } },
              },
            },
          },
        },
        {
          id = "goToHaroldDoor3",
          when = {
            {
              all = {
                { dialog = "You should go and speak to Denulth." },
              },
            },
          },
        },
        {
          id = "goNorth",
          when = {
            {
              all = {
                { has = 3104 },
              },
            },
          },
        },
        {
          id = "talkToTenzing2",
          when = {
            {
              all = {
                { has = 3107 },
              },
            },
          },
        },
        {
          id = "talkToDunstan2",
          when = {
            {
              all = {
                { has = 18788 },
                { has = 3114 },
              },
            },
          },
        },
        {
          id = "talkToDenulthForDunstan",
          when = {
            {
              all = {
                { has = 18788 },
                {
                  any = {
                    { dialog = "My son has just turned 16" },
                    { dialog = "Have you managed to get my son" },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToDunstan1",
          when = {
            {
              all = {
                { has = 18788 },
              },
            },
          },
        },
        {
          id = "leaveSabaCave",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "Before the trolls came there used to be a nettlesome" },
                    { dialog = "Have you got rid of those pesky trolls yet?" },
                  },
                  once = true,
                },
                { box = { 2266, 4752, 2273, 4762, 0 } },
              },
            },
          },
        },
        {
          id = "talkToTenzing1",
          when = {
            {
              any = {
                { dialog = "Before the trolls came there used to be a nettlesome" },
                { dialog = "Have you got rid of those pesky trolls yet?" },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToSaba",
          when = {
            { box = { 2266, 4752, 2273, 4762, 0 } },
          },
        },
        { id = "enterSabaCave", when = {} },
      },
      trackerValue = 70,
    },
  },
  spec = "1.0",
}
