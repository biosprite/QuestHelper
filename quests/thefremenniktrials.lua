return {
  id = "the_fremennik_trials",
  title = "The Fremennik Trials",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "VIKING" },
  requirements = {
    skills = {
      { boostable = true, level = 25, skill = "Fletching" },
      { boostable = true, level = 40, skill = "Woodcutting" },
      { boostable = true, level = 40, skill = "Crafting" },
    },
  },
  enemies = {
    { name = "Koschei the deathless" },
    { name = "Draugen (level 69)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "3 Quest Points",
      "2812 Agility XP",
      "2812 Attack XP",
      "2812 Crafting XP",
      "2812 Defence XP",
      "2812 Fishing XP",
      "2812 Fletching XP",
      "2812 Hitpoints XP",
      "2812 Strength XP",
      "2812 Thieving XP",
      "2812 Woodcutting XP",
      "Access to Miscellania, Etceteria, Neitiznot, Jatizso and the facilities of Rellekka.",
      "Ability to wear and purchase Fremmennik Helms",
      "Free travel to Waterbirth Island",
    },
  },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 5250 },
        { name = "Raw shark, manta ray or sea turtle" },
        { id = 590, name = "Tinderbox" },
        { id = 946, name = "Knife" },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        { id = -1, name = "Combat gear + food", quantity = -1 },
      },
      steps = { "talkToBrundt" },
      name = "Talk to Brundt",
    },
    {
      requirements = {
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        { id = 946, name = "Knife" },
        { name = "Raw shark, manta ray or sea turtle" },
        { id = -1, name = "Empty inventory slots for vegetables and a pet rock", quantity = 4 },
      },
      steps = {
        "talkToOlaf",
        "talkToLalli",
        "talkToAskeladdenForRock",
        "useOnion",
        "talkToLaliAfterStew",
        "chopSwayingTree",
        "fletchLyre",
        "spinWool",
        "makeLyre",
        "enchantLyre",
        "performMusic",
      },
      name = "Olaf's task",
    },
    {
      requirements = {
        { id = 590, name = "Tinderbox" },
        { id = 995, name = "Coins", quantity = 250 },
      },
      steps = {
        "talkToManni",
        "pickUpBeer",
        "getStrangeObject",
        "getAlcoholFreeBeer",
        "prepareToUseStrangeObject",
        "useStrangeObject",
        "getKegOfBeer",
        "useAlcoholFreeOnKeg",
        "cheatInBeerDrinking",
      },
      name = "Manni's task",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear + food", quantity = -1 },
      },
      steps = { "talkToSigli", "huntDraugen", "returnToSigli" },
      name = "Sigli's task",
    },
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 5000 },
      },
      steps = {
        "talkToSigmund",
        "talkToSailor",
        "talkToOlafForSigmund",
        "talkToYsra",
        "talkToBrundtForSigmund",
        "talkToSigliForSigmund",
        "talkToSkulgrimenForSigmund",
        "talkToFishermanForSigmund",
        "talkToSwenesenForSigmund",
        "talkToPeerForSigmund",
        "talkToThorvaldForSigmund",
        "talkToManniForSigmund",
        "talkToThoraForSigmund",
        "talkToAskeladdenForSigmund",
        "bringNoteToThora",
        "bringCocktailToManni",
        "bringChampionsTokenToThorvald",
        "bringWarriorsContractToPeer",
        "bringWeatherForecastToSwensen",
        "bringSeaFishingMapToFisherman",
        "bringUnusualFishToSkulgrimen",
        "bringCustomBowStringToSigli",
        "bringTrackingMapToBrundt",
        "bringFiscalStatementToYsra",
        "bringSturdyBootsToOlaf",
        "bringBalladToSailor",
        "bringExoticFlowerToSigmund",
      },
      name = "Sigmund's task",
    },
    {
      requirements = {
        { id = -1, name = "Nothing except for food, potions, and rings of recoil", quantity = -1 },
        {
          name = "Optionally a Dramen branch + knife to make a dramen staff once inside Koschei's arena",
        },
      },
      steps = { "talkToThorvald", "goDownLadderToKoschei", "killKoschei1" },
      name = "Thorvald's task",
    },
    {
      steps = {
        "talkToSwensen",
        "goDownLadderSwensen",
        "swensen1South",
        "swensen2West",
        "swensen3East",
        "swensen4North",
        "swensen5South",
        "swensen6East",
        "swensen7North",
        "swensenUpLadder",
      },
      name = "Swensen's task",
    },
    {
      steps = {
        "talkToPeer",
        "enterPeerHouse",
        "enterCode",
        "goUpEntranceLadderPeer",
        "searchBookcase",
        "searchBull",
        "searchUnicorn",
        "cookHerring",
        "useGoopOnDisk",
        "openTrapDoorAndGoDown1",
        "useDiskAnyOnMural",
        "goUpstairsWithVaseLid",
        "searchCupboard1",
        "searchChest1",
        "useBucketOnTap1RealStep",
        "useBucketOnJug1",
        "useJugOnDrain1",
        "useBucketOnJug2",
        "useBucketOnTap2",
        "useBucketOnJug3",
        "useBucketOnScale",
        "fillVase",
        "useLidOnVase",
        "useVaseOnTable",
        "useFrozenKeyOnRange",
        "goDownstairsWithKey",
        "leaveSeersHouse",
      },
      name = "Peer's task",
    },
    { steps = { "finishQuest" }, name = "Finish off" },
  },
  shared = {
    manniTask = {
      rules = {
        {
          id = "cheatInBeerDrinking",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 3801 },
              },
            },
          },
        },
        {
          id = "getKegOfBeer",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useAlcoholFreeOnKeg",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 3712 },
                { has = 3801 },
              },
            },
          },
        },
        {
          id = "getKegOfBeer",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 3712 },
              },
            },
          },
        },
        {
          id = "getAlcoholFreeBeer",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useStrangeObjectOnPipe",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 3714 },
                { has = 3712 },
                { box = { 2663, 3671, 2667, 3676, 0 } },
              },
            },
          },
        },
        {
          id = "useStrangeObject",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = { 3713, 3714 } },
                { has = 3712 },
                { box = { 2663, 3671, 2667, 3676, 0 } },
              },
            },
          },
        },
        {
          id = "prepareToUseStrangeObject",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = { 3713, 3714 } },
                { has = 3712 },
              },
            },
          },
        },
        {
          id = "getAlcoholFreeBeer",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = { 3713, 3714 } },
              },
            },
          },
        },
        {
          id = "getStrangeObject",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = "Beer", quantity = 1917 },
              },
            },
          },
        },
        {
          id = "pickUpBeer",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToManni", when = {} },
      },
    },
    olafTask = {
      rules = {
        {
          id = "performMusic",
          when = {
            { has = 51275 },
          },
        },
        {
          id = "enchantLyre",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 3689 },
              },
            },
          },
        },
        {
          id = "makeLyre",
          when = {
            {
              all = {
                { has = 3694 },
                { has = 3688 },
              },
            },
          },
        },
        {
          id = "spinWool",
          when = {
            {
              all = {
                { has = { 3693, 3694 } },
                { has = 3688 },
              },
            },
          },
        },
        {
          id = "fletchLyre",
          when = {
            {
              all = {
                { has = { 3693, 3694 } },
                { has = 3692 },
              },
            },
          },
        },
        {
          id = "chopSwayingTree",
          when = {
            { has = { 3693, 3694 } },
          },
        },
        {
          id = "talkToLaliAfterStew",
          when = {
            {
              all = {
                { eq = 1, varbit = "ASKELLADEN_HASOP" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useRock",
          when = {
            {
              all = {
                { eq = 1, varbit = "ASKELLADEN_HASOP" },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "usePotato",
          when = {
            {
              all = {
                { eq = 1, varbit = "ASKELLADEN_HASOP" },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useCabbage",
          when = {
            {
              all = {
                { eq = 1, varbit = "ASKELLADEN_HASOP" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useOnion",
          when = {
            { eq = 1, varbit = "ASKELLADEN_HASOP" },
          },
        },
        {
          id = "talkToAskeladdenForRock",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToLalli",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToOlaf", when = {} },
      },
    },
    peerTask = {
      rules = {
        {
          id = "leaveSeersHouse",
          when = {
            {
              all = {
                { box = { 2634, 3659, 2638, 3666, 0 } },
                { has = 3745 },
              },
            },
          },
        },
        {
          id = "goDownstairsWithKey2",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = 3745 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goDownstairsWithKey",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = 3745 },
              },
            },
          },
        },
        {
          id = "useFrozenKeyOnRange",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Frozen key" },
              },
            },
          },
        },
        {
          id = "useVaseOnTable",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Sealed vase" },
              },
            },
          },
        },
        {
          id = "useLidOnVase",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { has = "Vase of water" },
              },
            },
          },
        },
        {
          id = "fillVase",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { has = "Vase" },
              },
            },
          },
        },
        {
          requires = {
            { id = "Sealed vase", name = "Sealed vase" },
          },
          text = "Take the lid off the vase and fill the vase.",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Sealed vase" },
              },
            },
          },
        },
        {
          id = "useBucketOnScale",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { has = "4/5ths full bucket" },
              },
            },
          },
        },
        {
          id = "useBucketOnJug3",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { has = "Full bucket" },
                { has = "2/3rds full jug" },
              },
            },
          },
        },
        {
          id = "useBucketOnTap2",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { has = "Empty bucket" },
                { has = "2/3rds full jug" },
              },
            },
          },
        },
        {
          id = "useBucketOnJug2",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { has = "2/5ths full bucket" },
                { has = "Empty jug" },
              },
            },
          },
        },
        {
          id = "useJugOnDrain1",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { has = "2/5ths full bucket" },
                { has = "Full jug" },
              },
            },
          },
        },
        {
          id = "useBucketOnJug1",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { has = "Full bucket" },
                { has = "Empty jug" },
              },
            },
          },
        },
        {
          id = "useBucketOnTap1RealStep",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { has = "Empty bucket" },
                { has = "Empty jug" },
              },
            },
          },
        },
        {
          text = "Empty jug and bucket to restart.",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                {
                  any = {
                    { has = "1/5ths full bucket" },
                    { has = "2/5ths full bucket" },
                    { has = "3/5ths full bucket" },
                    { has = "4/5ths full bucket" },
                    { has = "Full bucket" },
                    { has = "Empty bucket" },
                  },
                },
                {
                  any = {
                    { has = "1/3rds full jug" },
                    { has = "2/3rds full jug" },
                    { has = "Empty jug" },
                    { has = "Full jug" },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchChest2",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                {
                  any = {
                    { has = "1/5ths full bucket" },
                    { has = "2/5ths full bucket" },
                    { has = "3/5ths full bucket" },
                    { has = "4/5ths full bucket" },
                    { has = "Full bucket" },
                    { has = "Empty bucket" },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchChest1",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                {
                  any = {
                    { has = "1/5ths full bucket" },
                    { has = "2/5ths full bucket" },
                    { has = "3/5ths full bucket" },
                    { has = "4/5ths full bucket" },
                    { has = "Full bucket" },
                    { has = "Empty bucket" },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchCupboard2",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchCupboard1",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Vase lid" },
              },
            },
          },
        },
        {
          id = "goUpstairsWithVaseLid",
          when = {
            {
              all = {
                { box = { 2634, 3659, 2638, 3666, 0 } },
                { has = "Vase lid" },
              },
            },
          },
        },
        {
          id = "useDiskNewOnMuralRealStep",
          when = {
            {
              all = {
                { box = { 2634, 3659, 2638, 3666, 0 } },
                { has = "Red disk" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useDiskOldOnMural",
          when = {
            {
              all = {
                { box = { 2634, 3659, 2638, 3666, 0 } },
                { has = "Old red disk" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useDiskAnyOnMural",
          when = {
            {
              all = {
                { box = { 2634, 3659, 2638, 3666, 0 } },
                { has = "Old red disk" },
                { has = "Red disk" },
              },
            },
          },
        },
        {
          id = "goDown1",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Old red disk" },
                { has = "Red disk" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openTrapDoorAndGoDown1",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Old red disk" },
                { has = "Red disk" },
              },
            },
          },
        },
        {
          id = "useGoopOnDisk",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Sticky red goop" },
                { has = "Wooden disk" },
                { has = "Old red disk" },
              },
            },
          },
        },
        {
          id = "cookHerring",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                { has = "Red herring" },
                { has = "Wooden disk" },
                { has = "Old red disk" },
              },
            },
          },
        },
        {
          id = "searchUnicorn",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                {
                  any = {
                    { has = "Red disk" },
                    {
                      all = {
                        { has = "Red herring" },
                        { has = "Wooden disk" },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchBull",
          when = {
            {
              all = {
                { box = { 2629, 3659, 2638, 3666, 2 } },
                {
                  any = {
                    { has = "Sticky red goop" },
                    { has = "Red herring" },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchBookcase",
          when = {
            { box = { 2629, 3659, 2638, 3666, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2636, 3663, 0 }, kind = "object", name = "VIKING_SEER_DOWN_LADDER" },
          },
          text = "Go back upstairs.",
          when = {
            { box = { 2634, 3659, 2638, 3666, 0 } },
          },
        },
        {
          id = "goUpEntranceLadderPeer",
          when = {
            {
              any = {
                { box = { 2629, 3659, 2633, 3666, 0 } },
                { dialog = "You have solved the riddle!" },
              },
            },
          },
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution WIND.",
          when = {
            {
              all = {
                { widget = { "my first is in wizard" } },
              },
              once = true,
            },
          },
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution TIME.",
          when = {
            {
              all = {
                { widget = { "my first is in water" } },
              },
              once = true,
            },
          },
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution FIRE.",
          when = {
            {
              all = {
                { widget = { "my first is in fish" } },
              },
              once = true,
            },
          },
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution LIFE.",
          when = {
            {
              all = {
                { widget = { "my first is in well" } },
              },
              once = true,
            },
          },
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution TREE.",
          when = {
            {
              all = {
                { widget = { "my first is in tar" } },
              },
              once = true,
            },
          },
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution MIND.",
          when = {
            {
              all = {
                { widget = { "my first is in mage" } },
              },
              once = true,
            },
          },
        },
        {
          id = "enterPeerHouse",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToPeer", when = {} },
      },
    },
    resyncCondition = {
      rules = {
        { text = "Please open the quest's Quest Journal to sync your state.", when = {} },
      },
    },
    sigliTask = {
      rules = {
        {
          id = "returnToSigli",
          when = {
            { has = 3697 },
          },
        },
        {
          id = "huntDraugen",
          when = {
            { has = 3697 },
          },
        },
        { id = "talkToSigli", when = {} },
      },
    },
    sigmundTask = {
      rules = {
        {
          id = "bringExoticFlowerToSigmund",
          when = {
            { has = 3698 },
          },
        },
        {
          id = "bringBalladToSailor",
          when = {
            { has = 3699 },
          },
        },
        {
          id = "bringSturdyBootsToOlaf",
          when = {
            { has = 3700 },
          },
        },
        {
          id = "bringFiscalStatementToYsra",
          when = {
            { has = 3708 },
          },
        },
        {
          id = "bringTrackingMapToBrundt",
          when = {
            { has = 3701 },
          },
        },
        {
          id = "bringCustomBowStringToSigli",
          when = {
            { has = 3702 },
          },
        },
        {
          id = "bringUnusualFishToSkulgrimen",
          when = {
            { has = 3703 },
          },
        },
        {
          id = "bringSeaFishingMapToFisherman",
          when = {
            { has = 3704 },
          },
        },
        {
          id = "bringWeatherForecastToSwensen",
          when = {
            { has = 3944 },
          },
        },
        {
          id = "bringWarriorsContractToPeer",
          when = {
            { has = 3710 },
          },
        },
        {
          id = "bringChampionsTokenToThorvald",
          when = {
            { has = 3706 },
          },
        },
        {
          id = "bringCocktailToManni",
          when = {
            { has = 3707 },
          },
        },
        {
          id = "bringNoteToThora",
          when = {
            { has = 3709 },
          },
        },
        {
          id = "talkToAskeladdenForSigmund2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToAskeladdenForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToThoraForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToManniForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToThorvaldForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToPeerForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToSwenesenForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToFishermanForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToSkulgrimenForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToSigliForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToBrundtForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToYsra",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToOlafForSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToSailor",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToSigmund", when = {} },
      },
    },
    swensenTask = {
      rules = {
        {
          id = "swensenUpLadder",
          when = {
            { box = { 2661, 10034, 2670, 10043, 0 } },
          },
        },
        {
          id = "swensen7North",
          when = {
            { box = { 2662, 10022, 2670, 10030, 0 } },
          },
        },
        {
          id = "swensen6East",
          when = {
            { box = { 2650, 10034, 2656, 10040, 0 } },
          },
        },
        {
          id = "swensen5South",
          when = {
            { box = { 2627, 10023, 2633, 10029, 0 } },
          },
        },
        {
          id = "swensen4North",
          when = {
            { box = { 2662, 10012, 2668, 10018, 0 } },
          },
        },
        {
          id = "swensen3East",
          when = {
            { box = { 2650, 10001, 2656, 10007, 0 } },
          },
        },
        {
          id = "swensen2West",
          when = {
            { box = { 2639, 10012, 2645, 10018, 0 } },
          },
        },
        {
          id = "swensen1South",
          when = {
            { box = { 2626, 10001, 2634, 10008, 0 } },
          },
        },
        {
          text = "Climb up a rope/ladder to restart the puzzle.",
          when = {
            { box = { 2626, 10001, 2674, 10044, 0 } },
          },
        },
        {
          id = "goDownLadderSwensen",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToSwensen", when = {} },
      },
    },
    thorvaldTask = {
      rules = {
        {
          id = "killKoschei4",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killKoschei3",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killKoschei2",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killKoschei1",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          text = "Wait for Koschei the Deathless to spawn. If you brought a dramen branch you should now fletch it and equip the staff.",
          when = {
            { box = { 2641, 10064, 2672, 10099, 2 } },
          },
        },
        {
          id = "goDownLadderToKoschei",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToThorvald", when = {} },
      },
    },
  },
  stepDefs = {
    bringBalladToSailor = {
      id = "bringBalladToSailor",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2629, 3693, 0 }, kind = "npc", name = "VIKING_SAILOR" },
      },
      requires = {
        { id = 3699, name = "Fremennik ballad" },
      },
      text = "Bring the ballad to the Sailor on the docks.",
    },
    bringChampionsTokenToThorvald = {
      id = "bringChampionsTokenToThorvald",
      dialog = { "Ask about the Merchant's trial", "Yes" },
      highlights = {
        { coords = { 2666, 3693, 0 }, kind = "npc", name = "VIKING_THORVALD" },
      },
      requires = {
        { id = 3706, name = "Champions token" },
      },
      text = "Bring the champions token to Thorvald north of the longhall.",
    },
    bringCocktailToManni = {
      id = "bringCocktailToManni",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2658, 3675, 0 }, kind = "npc", name = "VIKING_REVELLER_3" },
      },
      requires = {
        { id = 3707, name = "Legendary cocktail" },
      },
      text = "Bring the cocktail to Manni the Reveller in the longhall.",
    },
    bringCustomBowStringToSigli = {
      id = "bringCustomBowStringToSigli",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2658, 3650, 0 }, kind = "npc", name = "VIKING_SIGLI" },
      },
      requires = {
        { id = 3702, name = "Custom bow string" },
      },
      text = "Bring the custom bow string to Sigli south of the longhall.",
    },
    bringExoticFlowerToSigmund = {
      id = "bringExoticFlowerToSigmund",
      highlights = {
        { coords = { 2642, 3680, 0 }, kind = "npc", name = "VIKING_SIGMUND" },
      },
      requires = {
        { id = 3698, name = "Exotic flower" },
      },
      text = "Finally, bring the exotic flower to Sigmund the Merchant in the Rellekka market.",
    },
    bringFiscalStatementToYsra = {
      id = "bringFiscalStatementToYsra",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2624, 3675, 0 }, kind = "npc", name = "VIKING_CLOTHING_SHOPKEEPER" },
      },
      requires = {
        { id = 3708, name = "Fiscal statement" },
      },
      text = "Bring the fiscal statement to Ysra in her shop west of the market.",
    },
    bringNoteToThora = {
      id = "bringNoteToThora",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2662, 3673, 0 }, kind = "npc", name = "VIKING_LONGHALL_BARKEEP" },
      },
      requires = {
        { id = 3709, name = "Promissory note" },
      },
      text = "Bring the promissory note to Thora the Barkeep in the longhall.",
    },
    bringSeaFishingMapToFisherman = {
      id = "bringSeaFishingMapToFisherman",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2641, 3699, 0 }, kind = "npc", name = "VIKING_FISHERMAN1" },
      },
      requires = {
        { id = 3704, name = "Sea fishing map" },
      },
      text = "Bring the sea fishing map to the Fisherman on the pier north of the market.",
    },
    bringSturdyBootsToOlaf = {
      id = "bringSturdyBootsToOlaf",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2673, 3683, 0 }, kind = "npc", name = "VIKING_OLAF" },
      },
      requires = {
        { id = 3700, name = "Sturdy boots" },
      },
      text = "Bring the sturdy boots to Olaf the Bard east of the longhall.",
    },
    bringTrackingMapToBrundt = {
      id = "bringTrackingMapToBrundt",
      dialog = { "Ask about the Merchant's trial", "Ask about anything else." },
      highlights = {
        { coords = { 2658, 3669, 0 }, kind = "tile" },
      },
      requires = {
        { id = 3701, name = "Tracking map" },
      },
      text = "Bring the tracking map to Brundt in the longhall.",
    },
    bringUnusualFishToSkulgrimen = {
      id = "bringUnusualFishToSkulgrimen",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2663, 3692, 0 }, kind = "npc", name = "VIKING_WEAPONS_SALESMAN" },
      },
      requires = {
        { id = 3703, name = "Unusual fish" },
      },
      text = "Bring the unusual fish to Skulgrimen north of the longhall.",
    },
    bringWarriorsContractToPeer = {
      id = "bringWarriorsContractToPeer",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2633, 3667, 0 }, kind = "npc", name = "VIKING_PEER" },
      },
      requires = {
        { id = 3710, name = "Warriors' contract" },
      },
      text = "Bring the warriors' contract to Peer the Seer south west of the market.",
    },
    bringWeatherForecastToSwensen = {
      id = "bringWeatherForecastToSwensen",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2646, 3660, 0 }, kind = "npc", name = "VIKING_HALLIFRED" },
      },
      requires = {
        { id = 3944, name = "Weather forecast" },
      },
      text = "Bring the weather forecast to Swensen the Navigator in his hut south west of the longhall.",
    },
    cheatInBeerDrinking = {
      id = "cheatInBeerDrinking",
      dialog = { "Ask about becoming a Fremennik", "Yes" },
      highlights = {
        { coords = { 2658, 3675, 0 }, kind = "npc", name = "VIKING_REVELLER_3" },
      },
      requires = {
        { id = 3801, name = "Keg of beer" },
      },
      text = "Talk to Manni the Reveller to cheat in the competition.",
    },
    chopSwayingTree = {
      id = "chopSwayingTree",
      highlights = {
        { coords = { 2739, 3639, 0 }, kind = "object", name = "VIKING_MUSICAL_TREE" },
      },
      requires = {
        { name = "Any axe" },
        { id = 946, name = "Knife" },
      },
      text = "Go south east of Rellekka and cut a branch from the swaying tree",
    },
    cookHerring = {
      id = "cookHerring",
      highlights = {
        { coords = { 2629, 3664, 2 }, kind = "object", name = "VIKING_SEER_RANGE" },
      },
      requires = {
        { id = "Red herring", name = "Red herring" },
      },
      text = "Use the red herring on the cooking range.",
    },
    enchantLyre = {
      id = "enchantLyre",
      highlights = {
        { coords = { 2626, 3598, 0 }, kind = "object", name = "VIKING_LAKE_SHRINE_ALTAR" },
      },
      requires = {
        { id = 3689, name = "Lyre" },
        { name = "Raw shark, manta ray or sea turtle" },
      },
      text = "Bring your lyre to the Strange Altar south west of Rellekka, and use either a raw shark, raw sea turtle or raw manta ray on it.",
    },
    enterCode = {
      id = "enterCode",
      substeps = {
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution MIND.",
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution TREE.",
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution LIFE.",
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution FIRE.",
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution TIME.",
        },
        {
          dialog = { "Solve the riddle" },
          highlights = {
            { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
          },
          text = "Click on the door again, then use the arrows to solve the combination lock with solution WIND.",
        },
      },
      text = "Enter the solution to Peer's door.",
    },
    enterPeerHouse = {
      id = "enterPeerHouse",
      dialog = { "Read the riddle" },
      highlights = {
        { coords = { 2631, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR1" },
      },
      text = "Try to enter Peer the Seer's house after banking all your items. Peer the Seer will offer to bank everything for you.",
    },
    fillVase = {
      id = "fillVase",
      highlights = {
        { coords = { 2629, 3661, 2 }, kind = "object", name = "VIKING_SEERS_TAP" },
      },
      requires = {
        { id = "Vase", name = "Vase" },
      },
      text = "Use the empty vase on the tap.",
    },
    finishQuest = {
      id = "finishQuest",
      dialog = { "Ask about anything else." },
      highlights = {
        { coords = { 2658, 3669, 0 }, kind = "tile" },
      },
      text = "Talk to Brundt in Rellekka's longhall to finish the quest.",
    },
    fletchLyre = {
      id = "fletchLyre",
      requires = {
        { id = 946, name = "Knife" },
        { id = 3692, name = "Branch" },
      },
      text = "Use a knife on the branch to make an unstrung lyre",
    },
    getAlcoholFreeBeer = {
      id = "getAlcoholFreeBeer",
      dialog = { "Talk about the Fremennik Trials", "Yes" },
      highlights = {
        { coords = { 2695, 3491, 0 }, kind = "npc", name = "POISON_SALESMAN" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 250 },
      },
      text = "Buy some alcohol free beer from the Poison Salesman in the Seer's Village pub.",
    },
    getKegOfBeer = {
      id = "getKegOfBeer",
      highlights = {
        { coords = { 2660, 3676, 0 }, kind = "tile" },
      },
      requires = {
        { id = 3801, name = "Keg of beer" },
      },
      text = "Pick up a keg of beer in the longhall.",
    },
    getStrangeObject = {
      id = "getStrangeObject",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2654, 3593, 0 }, kind = "npc", name = "VT_COUNCIL_WORKMEN" },
      },
      requires = {
        { id = "Beer", name = "Beer", quantity = 1917 },
      },
      text = "Give the Council workman on the bridge south of Rellekka going to Seer's Village a beer.",
    },
    goDown1 = {
      id = "goDown1",
      highlights = {
        { coords = { 2636, 3663, 2 }, kind = "object", name = "VIKING_SEER_TRAPDOOR_OPEN" },
      },
      text = "Go down the trapdoor.",
    },
    goDownLadderSwensen = {
      id = "goDownLadderSwensen",
      highlights = {
        { coords = { 2644, 3657, 0 }, kind = "object", name = "VT_MAZELADDERTOPENTRANCE" },
      },
      text = "Climb down Swensen's ladder.",
    },
    goDownLadderToKoschei = {
      id = "goDownLadderToKoschei",
      highlights = {
        { coords = { 2667, 3694, 0 }, kind = "object", name = "VIKING_WARRIOR_LADDER" },
      },
      requires = {
        { id = -1, name = "Nothing except for food, potions, and rings of recoil", quantity = -1 },
      },
      text = "When you're ready to fight Koschei, go down the ladder.",
    },
    goDownstairsWithKey = {
      id = "goDownstairsWithKey",
      highlights = {
        { coords = { 2636, 3663, 2 }, kind = "object", name = "VIKING_SEER_TRAPDOOR_CLOSED" },
      },
      requires = {
        { id = 3745, name = "Seer's key" },
      },
      substeps = {
        { id = "goDownstairsWithKey2" },
      },
      text = "Open and go down the trapdoor.",
    },
    goDownstairsWithKey2 = {
      id = "goDownstairsWithKey2",
      highlights = {
        { coords = { 2636, 3663, 2 }, kind = "object", name = "VIKING_SEER_TRAPDOOR_OPEN" },
      },
      requires = {
        { id = 3745, name = "Seer's key" },
      },
      text = "Go down the trapdoor.",
    },
    goUpEntranceLadderPeer = {
      id = "goUpEntranceLadderPeer",
      highlights = {
        { coords = { 2631, 3663, 0 }, kind = "object", name = "VIKING_SEER_UP_LADDER" },
      },
      text = "Go up the ladder.",
    },
    goUpstairsWithVaseLid = {
      id = "goUpstairsWithVaseLid",
      highlights = {
        { coords = { 2636, 3663, 0 }, kind = "object", name = "VIKING_SEER_DOWN_LADDER" },
      },
      text = "Go back upstairs.",
    },
    huntDraugen = {
      id = "huntDraugen",
      highlights = {
        { kind = "npc", name = "VIKING_DRAUGEN_SAFE" },
      },
      text = "Use the hunter's talisman to hunt down the Draugen. It'll appear near one of the butterflies in the area.",
    },
    killKoschei1 = {
      id = "killKoschei1",
      highlights = {
        { coords = { 2660, 10080, 2 }, kind = "npc", name = "VIKING_ENEMY1" },
      },
      substeps = {
        { id = "killKoschei2" },
        { id = "killKoschei3" },
        { id = "killKoschei4" },
      },
      text = "Fight Koschei the Deathless and 'kill' him at least 3 times. Dying to his fourth phase is a SAFE death.",
    },
    killKoschei2 = {
      id = "killKoschei2",
      highlights = {
        { coords = { 2660, 10080, 2 }, kind = "npc", name = "VIKING_ENEMY1" },
      },
      text = "Fight Koschei the Deathless and 'kill' him at least 3 times. Dying to his fourth phase is a SAFE death.",
    },
    killKoschei3 = {
      id = "killKoschei3",
      highlights = {
        { coords = { 2660, 10080, 2 }, kind = "npc", name = "VIKING_ENEMY1" },
      },
      text = "Fight Koschei the Deathless and 'kill' him at least 3 times. Dying to his fourth phase is a SAFE death.",
    },
    killKoschei4 = {
      id = "killKoschei4",
      highlights = {
        { coords = { 2660, 10080, 2 }, kind = "npc", name = "VIKING_ENEMY1" },
      },
      text = "You must now either die (SAFE DEATH), or defeat Koschei once more. Do not leave or you'll have to fight him again.",
    },
    leaveSeersHouse = {
      id = "leaveSeersHouse",
      highlights = {
        { coords = { 2636, 3667, 0 }, kind = "object", name = "VIKING_SEERS_DOOR2" },
      },
      requires = {
        { id = 3745, name = "Seer's key" },
      },
      text = "Leave the Seer's house.",
    },
    makeLyre = {
      id = "makeLyre",
      requires = {
        { id = 3688, name = "Unstrung lyre" },
        { id = 3694, name = "Golden wool" },
      },
      text = "Use the golden wool on your unstrung lyre.",
    },
    openTrapDoorAndGoDown1 = {
      id = "openTrapDoorAndGoDown1",
      highlights = {
        { coords = { 2636, 3663, 2 }, kind = "object", name = "VIKING_SEER_TRAPDOOR_CLOSED" },
      },
      substeps = {
        { id = "goDown1" },
      },
      text = "Open and go down the trapdoor.",
    },
    performMusic = {
      id = "performMusic",
      highlights = {
        { coords = { 2658, 3683, 0 }, kind = "tile" },
      },
      requires = {
        { id = 51275, name = "Enchanted lyre" },
      },
      text = "Return to Rellekka and enter the longhall's stage to perform. Once on stage, play the enchanted lyre.",
    },
    pickUpBeer = {
      id = "pickUpBeer",
      highlights = {
        { coords = { 2658, 3676, 0 }, kind = "tile" },
      },
      requires = {
        { id = "Beer", name = "Beer", quantity = 1917 },
      },
      text = "Get some beer. There is beer tankard in the Rellekka longhall.",
    },
    prepareToUseStrangeObject = {
      id = "prepareToUseStrangeObject",
      highlights = {
        { coords = { 2664, 3674, 0 }, kind = "tile" },
      },
      requires = {
        { id = 3713, name = "Strange object" },
        { id = 590, name = "Tinderbox" },
        { id = 3712, name = "Low alcohol keg" },
      },
      text = "Return to Rellekka with the strange object, a tinderbox, and low alcohol beer.",
    },
    returnToSigli = {
      id = "returnToSigli",
      highlights = {
        { coords = { 2658, 3650, 0 }, kind = "npc", name = "VIKING_SIGLI" },
      },
      requires = {
        { id = 3697, name = "Hunters' talisman" },
      },
      text = "Return the charged hunters' talisman to Sigli.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 2634, 3665, 2 }, kind = "object", name = "VIKING_SEER_BOOKCASE" },
      },
      text = "Search the bookcase for a red herring. If you've already unlocked the mural, go search it instead.",
    },
    searchBull = {
      id = "searchBull",
      highlights = {
        { coords = { 2634, 3660, 2 }, kind = "object", name = "VIKING_BULLMOUNTEDHEAD" },
      },
      text = "Study the bull's head.",
    },
    searchChest1 = {
      id = "searchChest1",
      highlights = {
        { coords = { 2635, 3660, 2 }, kind = "object", name = "VIKING_SEER_CHEST_CLOSED" },
      },
      substeps = {
        { id = "searchChest2" },
      },
      text = "Search the chest in the south of the room.",
    },
    searchChest2 = {
      id = "searchChest2",
      highlights = {
        { coords = { 2635, 3660, 2 }, kind = "object", name = "VIKING_SEER_CHEST_OPEN" },
      },
      text = "Search the chest in the south of the room.",
    },
    searchCupboard1 = {
      id = "searchCupboard1",
      highlights = {
        { coords = { 2630, 3660, 2 }, kind = "object", name = "VIKING_CUPBOARDHIGH" },
      },
      substeps = {
        { id = "searchCupboard2" },
      },
      text = "Search the cupboard in the south west of the room.",
    },
    searchCupboard2 = {
      id = "searchCupboard2",
      highlights = {
        { coords = { 2630, 3660, 2 }, kind = "object", name = "VIKING_CUPBOARDOPEN_HIGH" },
      },
      text = "Search the cupboard in the south west of the room.",
    },
    searchUnicorn = {
      id = "searchUnicorn",
      highlights = {
        { coords = { 2632, 3660, 2 }, kind = "object", name = "VIKING_UNIMOUNTEDHEAD" },
      },
      text = "Study the unicorn's head.",
    },
    spinWool = {
      id = "spinWool",
      requires = {
        { id = 3693, name = "Golden fleece" },
      },
      text = "Spin the golden fleece into wool using a spinning wheel. The closest wheel is in Seers' Village.",
    },
    swensen1South = {
      id = "swensen1South",
      highlights = {
        { coords = { 2631, 10002, 0 }, kind = "object", name = "VT_MAZEPORTAL_1" },
      },
      text = "Go through the south portal.",
    },
    swensen2West = {
      id = "swensen2West",
      highlights = {
        { coords = { 2639, 10015, 0 }, kind = "object", name = "VT_MAZEPORTAL_2" },
      },
      text = "Go through the west portal.",
    },
    swensen3East = {
      id = "swensen3East",
      highlights = {
        { coords = { 2656, 10004, 0 }, kind = "object", name = "VT_MAZEPORTAL_3" },
      },
      text = "Go through the east portal.",
    },
    swensen4North = {
      id = "swensen4North",
      highlights = {
        { coords = { 2665, 10018, 0 }, kind = "object", name = "VT_MAZEPORTAL_4" },
      },
      text = "Go through the north portal.",
    },
    swensen5South = {
      id = "swensen5South",
      highlights = {
        { coords = { 2630, 10023, 0 }, kind = "object", name = "VT_MAZEPORTAL_5" },
      },
      text = "Go through the south portal.",
    },
    swensen6East = {
      id = "swensen6East",
      highlights = {
        { coords = { 2656, 10037, 0 }, kind = "object", name = "VT_MAZEPORTAL_6" },
      },
      text = "Go through the east portal.",
    },
    swensen7North = {
      id = "swensen7North",
      highlights = {
        { coords = { 2666, 10029, 0 }, kind = "object", name = "VT_MAZEPORTAL_7" },
      },
      text = "Go through the north portal.",
    },
    swensenUpLadder = {
      id = "swensenUpLadder",
      highlights = {
        { coords = { 2665, 10037, 0 }, kind = "object", name = "VT_MAZELADDEREXIT" },
      },
      text = "Climb up the ladder.",
    },
    talkToAskeladdenForRock = {
      id = "talkToAskeladdenForRock",
      dialog = { "Ask about becoming a Fremennik" },
      highlights = {
        { coords = { 2658, 3660, 0 }, kind = "tile" },
      },
      text = "Return to Rellekka and talk to Askeladden for a pet rock.",
    },
    talkToAskeladdenForSigmund = {
      id = "talkToAskeladdenForSigmund",
      dialog = { "Ask about the Merchant's trial", "Yes" },
      highlights = {
        { coords = { 2659, 3660, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "talkToAskeladdenForSigmund2" },
      },
      text = "Talk to Askeladden south of the longhall.",
    },
    talkToAskeladdenForSigmund2 = {
      id = "talkToAskeladdenForSigmund2",
      dialog = { "Ask about the Merchant's trial", "Yes" },
      highlights = {
        { coords = { 2659, 3660, 0 }, kind = "tile" },
      },
      text = "Talk to Askeladden south of the longhall.",
    },
    talkToBrundt = {
      id = "talkToBrundt",
      dialog = { "Ask about anything else.", "Do you have any quests?", "Yes, I am interested.", "I want to become a Fremennik!" },
      highlights = {
        { coords = { 2658, 3669, 0 }, kind = "tile" },
      },
      text = "Talk to Brundt in Rellekka's longhall.",
    },
    talkToBrundtForSigmund = {
      id = "talkToBrundtForSigmund",
      dialog = { "Ask about the Merchant's trial", "Ask about anything else." },
      highlights = {
        { coords = { 2658, 3669, 0 }, kind = "tile" },
      },
      text = "Talk to Brundt in the longhall.",
    },
    talkToFishermanForSigmund = {
      id = "talkToFishermanForSigmund",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2641, 3699, 0 }, kind = "npc", name = "VIKING_FISHERMAN1" },
      },
      text = "Talk to the Fisherman on the pier north of the market.",
    },
    talkToLaliAfterStew = {
      id = "talkToLaliAfterStew",
      highlights = {
        { coords = { 2771, 3621, 0 }, kind = "npc", name = "VIKING_LALLI_TROLL" },
      },
      text = "Talk to Lalli for golden wool.",
    },
    talkToLalli = {
      id = "talkToLalli",
      dialog = { "Other human?" },
      highlights = {
        { coords = { 2771, 3621, 0 }, kind = "npc", name = "VIKING_LALLI_TROLL" },
      },
      text = "Talk to Lalli to the south east of Rellekka.",
    },
    talkToManni = {
      id = "talkToManni",
      dialog = { "Ask about becoming a Fremennik", "Yes" },
      highlights = {
        { coords = { 2658, 3675, 0 }, kind = "npc", name = "VIKING_REVELLER_3" },
      },
      text = "Talk to Manni the Reveller in the Rellekka longhall.",
    },
    talkToManniForSigmund = {
      id = "talkToManniForSigmund",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2658, 3675, 0 }, kind = "npc", name = "VIKING_REVELLER_3" },
      },
      text = "Talk to Manni the Reveller in the longhall.",
    },
    talkToOlaf = {
      id = "talkToOlaf",
      dialog = { "Ask about becoming a Fremennik", "Yes" },
      highlights = {
        { coords = { 2673, 3683, 0 }, kind = "npc", name = "VIKING_OLAF" },
      },
      text = "Talk to Olaf the Bard north east of the longhall.",
    },
    talkToOlafForSigmund = {
      id = "talkToOlafForSigmund",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2673, 3683, 0 }, kind = "npc", name = "VIKING_OLAF" },
      },
      text = "Talk to Olaf the Bard east of the longhall.",
    },
    talkToPeer = {
      id = "talkToPeer",
      dialog = { "Ask about becoming a Fremennik", "Yes" },
      highlights = {
        { coords = { 2633, 3667, 0 }, kind = "npc", name = "VIKING_PEER" },
      },
      text = "Talk to Peer the Seer south west of the Rellekka market. You will need to bank all your items. Peer will offer to do this for you.",
    },
    talkToPeerForSigmund = {
      id = "talkToPeerForSigmund",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2633, 3667, 0 }, kind = "npc", name = "VIKING_PEER" },
      },
      text = "Talk to Peer the Seer south west of the market.",
    },
    talkToSailor = {
      id = "talkToSailor",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2629, 3693, 0 }, kind = "npc", name = "VIKING_SAILOR" },
      },
      text = "Talk to the Sailor on the docks.",
    },
    talkToSigli = {
      id = "talkToSigli",
      dialog = { "Ask about becoming a Fremennik", "What's a Draugen?", "Yes" },
      highlights = {
        { coords = { 2658, 3650, 0 }, kind = "npc", name = "VIKING_SIGLI" },
      },
      text = "Talk to Sigli south of the longhall for a hunters' talisman.",
    },
    talkToSigliForSigmund = {
      id = "talkToSigliForSigmund",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2658, 3650, 0 }, kind = "npc", name = "VIKING_SIGLI" },
      },
      text = "Talk to Sigli south of the longhall.",
    },
    talkToSigmund = {
      id = "talkToSigmund",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2642, 3680, 0 }, kind = "npc", name = "VIKING_SIGMUND" },
      },
      text = "Talk to Sigmund the Merchant in the Rellekka market.",
    },
    talkToSkulgrimenForSigmund = {
      id = "talkToSkulgrimenForSigmund",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2663, 3692, 0 }, kind = "npc", name = "VIKING_WEAPONS_SALESMAN" },
      },
      text = "Talk to Skulgrimen north of the longhall.",
    },
    talkToSwenesenForSigmund = {
      id = "talkToSwenesenForSigmund",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2646, 3660, 0 }, kind = "npc", name = "VIKING_HALLIFRED" },
      },
      text = "Talk to Swensen the Navigator in his hut south west of the longhall.",
    },
    talkToSwensen = {
      id = "talkToSwensen",
      dialog = { "Yes", "Ask about becoming a Fremennik" },
      highlights = {
        { coords = { 2646, 3660, 0 }, kind = "npc", name = "VIKING_HALLIFRED" },
      },
      text = "Talk to Swensen the Navigator in his hut south west of the longhall.",
    },
    talkToThoraForSigmund = {
      id = "talkToThoraForSigmund",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2662, 3673, 0 }, kind = "npc", name = "VIKING_LONGHALL_BARKEEP" },
      },
      text = "Talk to Thora the Barkeep in the longhall.",
    },
    talkToThorvald = {
      id = "talkToThorvald",
      dialog = { "Ask about becoming a Fremennik" },
      highlights = {
        { coords = { 2666, 3693, 0 }, kind = "npc", name = "VIKING_THORVALD" },
      },
      text = "Talk to Thorvald north of the longhall.",
    },
    talkToThorvaldForSigmund = {
      id = "talkToThorvaldForSigmund",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2666, 3693, 0 }, kind = "npc", name = "VIKING_THORVALD" },
      },
      text = "Talk to Thorvald north of the longhall.",
    },
    talkToYsra = {
      id = "talkToYsra",
      dialog = { "Ask about the Merchant's trial" },
      highlights = {
        { coords = { 2624, 3675, 0 }, kind = "npc", name = "VIKING_CLOTHING_SHOPKEEPER" },
      },
      text = "Talk to Ysra in her shop west of the market.",
    },
    useAlcoholFreeOnKeg = {
      id = "useAlcoholFreeOnKeg",
      highlights = {
        { coords = { 2658, 3673, 0 }, kind = "tile" },
      },
      requires = {
        { id = 3712, name = "Low alcohol keg" },
        { id = 3801, name = "Keg of beer" },
      },
      text = "Use the low alcohol beer on the keg of beer whilst in the longhall.",
    },
    useBucketOnJug1 = {
      id = "useBucketOnJug1",
      requires = {
        { id = "Full bucket", name = "Full bucket" },
        { id = "Empty jug", name = "Empty jug" },
      },
      text = "Use the full bucket on the empty jug.",
    },
    useBucketOnJug2 = {
      id = "useBucketOnJug2",
      requires = {
        { id = "2/5ths full bucket", name = "2/5ths full bucket" },
        { id = "Empty jug", name = "Empty jug" },
      },
      text = "Use the 2/5ths full bucket on the empty jug.",
    },
    useBucketOnJug3 = {
      id = "useBucketOnJug3",
      requires = {
        { id = "Full bucket", name = "Full bucket" },
        { id = "2/3rds full jug", name = "2/3rds full jug" },
      },
      text = "Use the full bucket on the 2/3rds full jug.",
    },
    useBucketOnScale = {
      id = "useBucketOnScale",
      highlights = {
        { coords = { 2632, 3665, 2 }, kind = "object", name = "VIKING_SEER_CHEST_CLOSED_SCALES" },
      },
      requires = {
        { id = "4/5ths full bucket", name = "4/5ths full bucket" },
      },
      text = "Use the 4/5ths full bucket on the chest with a scale on it.",
    },
    useBucketOnTap1RealStep = {
      id = "useBucketOnTap1RealStep",
      highlights = {
        { coords = { 2629, 3661, 2 }, kind = "object", name = "VIKING_SEERS_TAP" },
      },
      requires = {
        { id = "Empty bucket", name = "Empty bucket" },
      },
      text = "Use the empty bucket on the tap.",
    },
    useBucketOnTap2 = {
      id = "useBucketOnTap2",
      highlights = {
        { coords = { 2629, 3661, 2 }, kind = "object", name = "VIKING_SEERS_TAP" },
      },
      requires = {
        { id = "Empty bucket", name = "Empty bucket" },
      },
      text = "Use the empty bucket on the tap.",
    },
    useCabbage = {
      id = "useCabbage",
      highlights = {
        { coords = { 2773, 3624, 0 }, kind = "object", name = "VIKING_TROLL_CAULDRON" },
        { id = 1965, kind = "item" },
      },
      requires = {
        { id = 3695, name = "Pet rock" },
        { id = 1965, name = "Cabbage" },
        { id = 1942, name = "Potato" },
      },
      text = "Use a cabbage on the stew.",
    },
    useDiskAnyOnMural = {
      id = "useDiskAnyOnMural",
      highlights = {
        { coords = { 2634, 3663, 0 }, kind = "object", name = "VIKING_SEERS_MURAL" },
      },
      requires = {
        { id = "Old red disk", name = "Old red disk" },
        { id = "Red disk", name = "Red disk" },
      },
      substeps = {
        { id = "useDiskOldOnMural" },
        { id = "useDiskNewOnMuralRealStep" },
      },
      text = "Use the red disks on the abstract mural.",
    },
    useDiskNewOnMuralRealStep = {
      id = "useDiskNewOnMuralRealStep",
      highlights = {
        { coords = { 2634, 3663, 0 }, kind = "object", name = "VIKING_SEERS_MURAL" },
      },
      requires = {
        { id = "Red disk", name = "Red disk" },
      },
      text = "Use the other red disk on the abstract mural.",
    },
    useDiskOldOnMural = {
      id = "useDiskOldOnMural",
      highlights = {
        { coords = { 2634, 3663, 0 }, kind = "object", name = "VIKING_SEERS_MURAL" },
      },
      requires = {
        { id = "Old red disk", name = "Old red disk" },
      },
      text = "Use the old red disk on the abstract mural.",
    },
    useFrozenKeyOnRange = {
      id = "useFrozenKeyOnRange",
      highlights = {
        { coords = { 2629, 3664, 2 }, kind = "object", name = "VIKING_SEER_RANGE" },
      },
      requires = {
        { id = "Frozen key", name = "Frozen key" },
      },
      text = "Use the frozen key on the cooking range.",
    },
    useGoopOnDisk = {
      id = "useGoopOnDisk",
      requires = {
        { id = "Sticky red goop", name = "Sticky red goop" },
        { id = "Wooden disk", name = "Wooden disk" },
      },
      text = "Use the sticky red goop on the wooden disk.",
    },
    useJugOnDrain1 = {
      id = "useJugOnDrain1",
      highlights = {
        { coords = { 2629, 3662, 2 }, kind = "object", name = "VIKING_SEERS_DRAIN" },
      },
      requires = {
        { id = "Full jug", name = "Full jug" },
      },
      text = "Empty the full jug into the drain.",
    },
    useLidOnVase = {
      id = "useLidOnVase",
      requires = {
        { id = "Vase of water", name = "Vase of water" },
        { id = "Vase lid", name = "Vase lid" },
      },
      text = "Use the vase lid on the filled vase",
    },
    useOnion = {
      id = "useOnion",
      highlights = {
        { coords = { 2773, 3624, 0 }, kind = "object", name = "VIKING_TROLL_CAULDRON" },
        { id = 1957, kind = "item" },
      },
      requires = {
        { id = 3695, name = "Pet rock" },
        { id = 1965, name = "Cabbage" },
        { id = 1942, name = "Potato" },
        { id = 1957, name = "Onion" },
      },
      substeps = {
        { id = "useCabbage" },
        { id = "usePotato" },
        { id = "useRock" },
      },
      text = "Return to Lalli and use a onion, cabbage, potato, and pet rock on their stew. You can find the vegetables growing in the south east of Rellekka.",
    },
    usePotato = {
      id = "usePotato",
      highlights = {
        { coords = { 2773, 3624, 0 }, kind = "object", name = "VIKING_TROLL_CAULDRON" },
        { id = 1942, kind = "item" },
      },
      requires = {
        { id = 3695, name = "Pet rock" },
        { id = 1942, name = "Potato" },
      },
      text = "Use a potato on the stew.",
    },
    useRock = {
      id = "useRock",
      highlights = {
        { coords = { 2773, 3624, 0 }, kind = "object", name = "VIKING_TROLL_CAULDRON" },
        { id = 3695, kind = "item" },
      },
      requires = {
        { id = 3695, name = "Pet rock" },
      },
      text = "Use your pet rock on the stew.",
    },
    useStrangeObject = {
      id = "useStrangeObject",
      highlights = {
        { coords = { 2663, 3674, 0 }, kind = "object", name = "VIKING_PIPE_END_LONGHALL" },
      },
      requires = {
        { id = 3713, name = "Strange object" },
        { id = 590, name = "Tinderbox" },
      },
      substeps = {
        { id = "useStrangeObjectOnPipe" },
      },
      text = "Use a tinderbox on the strange object then use it on the nearby pipe.",
    },
    useStrangeObjectOnPipe = {
      id = "useStrangeObjectOnPipe",
      highlights = {
        { coords = { 2663, 3674, 0 }, kind = "object", name = "VIKING_PIPE_END_LONGHALL" },
        { id = 3714, kind = "item" },
      },
      requires = {
        { id = 3714, name = "Lit strange object" },
      },
      text = "Use the lit strange object on the nearby pipe!",
    },
    useVaseOnTable = {
      id = "useVaseOnTable",
      highlights = {
        { coords = { 2638, 3665, 2 }, kind = "object", name = "VIKING_SMALL_TABLE_FROZEN" },
      },
      requires = {
        { id = "Sealed vase", name = "Sealed vase" },
      },
      text = "Use the filled, sealed vase on the frozen table.",
    },
  },
  steps = {
    { id = "talkToBrundt", trackerValue = 0 },
    {
      rules = {
        {
          ["goto"] = "peerTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "swensenTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "thorvaldTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigmundTask",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigliTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "manniTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "olafTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
              once = true,
            },
          },
        },
        { ["goto"] = "resyncCondition", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          ["goto"] = "peerTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "swensenTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "thorvaldTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigmundTask",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigliTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "manniTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "olafTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
              once = true,
            },
          },
        },
        { ["goto"] = "resyncCondition", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          ["goto"] = "peerTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "swensenTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "thorvaldTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigmundTask",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigliTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "manniTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "olafTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
              once = true,
            },
          },
        },
        { ["goto"] = "resyncCondition", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "peerTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "swensenTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "thorvaldTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigmundTask",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigliTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "manniTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "olafTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
              once = true,
            },
          },
        },
        { ["goto"] = "resyncCondition", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          ["goto"] = "peerTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "swensenTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "thorvaldTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigmundTask",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigliTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "manniTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "olafTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
              once = true,
            },
          },
        },
        { ["goto"] = "resyncCondition", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          ["goto"] = "peerTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "swensenTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "thorvaldTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigmundTask",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigliTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "manniTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "olafTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
              once = true,
            },
          },
        },
        { ["goto"] = "resyncCondition", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          ["goto"] = "peerTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "swensenTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "thorvaldTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigmundTask",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "sigliTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "manniTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "olafTask",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
              once = true,
            },
          },
        },
        { ["goto"] = "resyncCondition", when = {} },
      },
      trackerValue = 7,
    },
    { id = "finishQuest", trackerValue = 8 },
  },
  spec = "1.0",
}
