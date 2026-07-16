return {
  id = "troll_stronghold",
  title = "Troll Stronghold",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TROLL_QUEST" },
  requirements = {
    quests = {
      { title = "Death Plateau" },
    },
    skills = {
      {
        boostable = true,
        level = 15,
        skill = "Agility",
        text = "15 Agility (47+ Agility is recommended)",
      },
    },
  },
  enemies = {
    { name = "Dad (level 101) (safespottable)" },
    { name = "Troll General (level 113) (safespottable)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "1 x Law Talisman",
      "Ability to make Law Runes",
      "Access to Trollheim and the Troll Stronghold",
      "Access to the God Wars Dungeon",
    },
  },
  sections = {
    { steps = { "talkToDenulth" }, name = "Starting off" },
    {
      requirements = {
        { name = "Climbing boots or 12 coins" },
        { id = -1, name = "Mage or ranged gear for safe spotting", quantity = -1 },
        { name = "Food + prayer potions", quantity = -1 },
      },
      steps = {
        "travelToTenzing",
        "climbOverStile",
        "climbOverRocks",
        "enterArena",
        "fightDad",
        "leaveArena",
        "enterArenaCavern",
        "leaveArenaCavern",
        "enterStronghold",
      },
      name = "Reach the Stronghold",
    },
    {
      steps = {
        "killGeneral",
        "goDownInStronghold",
        "goThroughPrisonDoor",
        "goDownToPrison",
        "getBerryKey",
        "freeEadgar",
        "getTwigKey",
        "freeGodric",
      },
      name = "Free the prisoners",
    },
    { steps = { "goToDunstan" }, name = "Finish off" },
  },
  stepDefs = {
    buyClimbingBoots = {
      id = "buyClimbingBoots",
      dialog = { "Can I buy some Climbing boots?", "OK, sounds good." },
      highlights = {
        { coords = { 2820, 3555, 0 }, kind = "npc", name = "DEATH_SHERPA" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 12 },
      },
      text = "Follow the path west of Burthorpe, then go along the path going south. Buy some climbing boots from Tenzing in his hut here.",
    },
    climbOverRocks = {
      id = "climbOverRocks",
      highlights = {
        { coords = { 2856, 3612, 0 }, kind = "object", name = "TROLL_CLIMBINGROCKS" },
      },
      requires = {
        { id = 18788, name = "Climbing boots" },
      },
      text = "Follow the path until you reach some rocks. Climb over them.",
    },
    climbOverStile = {
      id = "climbOverStile",
      highlights = {
        { coords = { 2817, 3563, 0 }, kind = "object", name = "DEATH_FULLSTYLE" },
      },
      text = "Climb over the stile north of Tenzing.",
    },
    enterArena = {
      id = "enterArena",
      highlights = {
        { coords = { 2897, 3619, 0 }, kind = "object", name = "TROLL_STRONGHOLD_ARENA_ENTRANCE_RIGHT" },
      },
      text = "Follow the path from here east until you enter the arena.",
    },
    enterArenaCavern = {
      id = "enterArenaCavern",
      highlights = {
        { coords = { 2904, 3645, 0 }, kind = "object", name = "TROLL_PASS_ENTRANCE" },
      },
      text = "Enter the cave entrance.",
    },
    enterStronghold = {
      id = "enterStronghold",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      text = "Follow the path around Trollheim until you reach the Stronghold's entrance. Be wary of thrower trolls on the path, you'll want to use Protect from Ranged.",
    },
    fightDad = {
      id = "fightDad",
      dialog = { "I accept your challenge!" },
      highlights = {
        { coords = { 2913, 3617, 0 }, kind = "npc", name = "TROLL_CHAMPION" },
      },
      text = "Fight Dad until he gives up. You can safe spot him from the gate you entered through.",
    },
    freeEadgar = {
      id = "freeEadgar",
      highlights = {
        { coords = { 2832, 10082, 0 }, kind = "object", name = "TROLL_CELLDOOR_EADGAR" },
      },
      text = "Unlock Eadgar's cell.",
    },
    freeGodric = {
      id = "freeGodric",
      highlights = {
        { coords = { 2832, 10078, 0 }, kind = "object", name = "TROLL_CELLDOOR_GODRIC" },
      },
      text = "Unlock Godric's cell.",
    },
    getBerryKey = {
      id = "getBerryKey",
      highlights = {
        { coords = { 2833, 10083, 0 }, kind = "npc", name = "TROLL_PRISON_GUARD2" },
        { kind = "npc", name = "TROLL_PRISON_GUARD2_AWAKE" },
      },
      substeps = {
        { id = "pickupKey2" },
      },
      text = "Kill Berry for a cell key. With 30 Thieving you can pickpocket him instead.",
    },
    getCoinsOrBoots = {
      id = "getCoinsOrBoots",
      text = "Get some climbing boots or 12 coins, and prepare for fighting Dad and the Troll General. Both can be safe spotted by ranged/mage.",
    },
    getTwigKey = {
      id = "getTwigKey",
      highlights = {
        { coords = { 2833, 10079, 0 }, kind = "npc", name = "TROLL_PRISON_GUARD1" },
        { kind = "npc", name = "TROLL_PRISON_GUARD1_AWAKE" },
      },
      substeps = {
        { id = "pickupKey1" },
      },
      text = "Kill Twig for a cell key. With 30 Thieving you can pickpocket him instead.",
    },
    goDownInStronghold = {
      id = "goDownInStronghold",
      highlights = {
        { coords = { 2844, 10109, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Climb down the north staircase.",
    },
    goDownToPrison = {
      id = "goDownToPrison",
      highlights = {
        { coords = { 2853, 10108, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Climb down the stairs to the prison.",
    },
    goThroughPrisonDoor = {
      id = "goThroughPrisonDoor",
      highlights = {
        { coords = { 2848, 10107, 1 }, kind = "object", name = "TROLL_STRONGHOLD_PRISON_DOOR_CLOSED" },
      },
      text = "Enter the prison door.",
    },
    goToDunstan = {
      id = "goToDunstan",
      highlights = {
        { coords = { 2919, 3574, 0 }, kind = "npc", name = "DEATH_SMITHY" },
      },
      text = "Talk to Dunstan in north east Burthorpe to finish the quest.",
    },
    killGeneral = {
      id = "killGeneral",
      highlights = {
        { coords = { 2830, 10086, 2 }, kind = "npc", name = "TROLL_GENERAL" },
      },
      text = "Enter the west rooms and kill any of the Troll Generals for a prison key.",
    },
    leaveArena = {
      id = "leaveArena",
      dialog = { "I'll be going now." },
      highlights = {
        { coords = { 2916, 3629, 0 }, kind = "object", name = "TROLL_STRONGHOLD_ARENA_EXIT_LEFT" },
      },
      text = "Leave the arena and continue through the cave to the north.",
    },
    leaveArenaCavern = {
      id = "leaveArenaCavern",
      highlights = {
        { coords = { 2907, 10037, 0 }, kind = "object", name = "TROLL_PASS_EXIT" },
      },
      text = "Leave through cave's north exit.",
    },
    pickupKey1 = {
      id = "pickupKey1",
      requires = {
        { id = 3136, name = "Cell key 1" },
      },
      text = "Pickup the key.",
    },
    pickupKey2 = {
      id = "pickupKey2",
      requires = {
        { id = 3137, name = "Cell key 2" },
      },
      text = "Pickup the key.",
    },
    talkToDenulth = {
      id = "talkToDenulth",
      dialog = { "How goes your fight with the trolls?", "Is there anything I can do to help?", "I'll get Godric back!" },
      highlights = {
        { coords = { 2895, 3528, 0 }, kind = "npc", name = "DEATH_IG_COMMANDER" },
      },
      text = "Talk to Denulth in Burthorpe.",
    },
    travelToTenzing = {
      id = "travelToTenzing",
      highlights = {
        { coords = { 2820, 3555, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "getCoinsOrBoots" },
        { id = "buyClimbingBoots" },
      },
      text = "Follow the path west of Burthorpe, then go along the path going south.",
    },
  },
  steps = {
    { id = "talkToDenulth", trackerValue = 0 },
    {
      rules = {
        {
          id = "goToDunstan",
          when = {
            {
              all = {
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { eq = 40, varbit = "TROLL_QUEST" },
              },
            },
          },
        },
        {
          id = "freeGodric",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { has = 3136 },
              },
            },
          },
        },
        {
          id = "pickupKey1",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { npc = 3136 },
              },
            },
          },
        },
        {
          id = "getTwigKey",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          id = "freeEadgar",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { has = 3137 },
              },
            },
          },
        },
        {
          id = "pickupKey2",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { npc = 3137 },
              },
            },
          },
        },
        {
          id = "getBerryKey",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToPrison",
          when = {
            { box = { 2848, 10104, 2857, 10110, 1 } },
          },
        },
        {
          id = "goThroughPrisonDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 30, varbit = "TROLL_QUEST" },
                    { has = 3135 },
                  },
                },
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goDownInStronghold",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 30, varbit = "TROLL_QUEST" },
                    { has = 3135 },
                  },
                },
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          requires = {
            { id = 3135, name = "Prison key" },
          },
          text = "Pick up the prison key.",
          when = {
            { npc = 3135 },
          },
        },
        {
          id = "killGeneral",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2843, 10109, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
          },
          text = "Go back up the stairs.",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "enterStronghold",
          when = {
            { box = { 2836, 3651, 2934, 3773, 0 } },
          },
        },
        {
          id = "leaveArenaCavern",
          when = {
            { box = { 2904, 10019, 2927, 10035, 0 } },
          },
        },
        {
          id = "enterArenaCavern",
          when = {
            { box = { 2898, 3629, 2927, 3644, 0 } },
          },
        },
        {
          id = "leaveArena",
          when = {
            {
              all = {
                { box = { 2897, 3598, 2924, 3628, 0 } },
                { gte = 20, varbit = "TROLL_QUEST" },
              },
            },
          },
        },
        {
          id = "fightDad",
          when = {
            { box = { 2897, 3598, 2924, 3628, 0 } },
          },
        },
        {
          id = "enterArena",
          when = {
            { box = { 2822, 3613, 2896, 3637, 0 } },
          },
        },
        {
          id = "climbOverRocks",
          when = {
            {
              all = {
                { has = 18788 },
                {
                  any = {
                    { box = { 2814, 3563, 2823, 3593, 0 } },
                    { box = { 2824, 3589, 2831, 3599, 0 } },
                    { box = { 2832, 3595, 2836, 3603, 0 } },
                    { box = { 2837, 3601, 2843, 3607, 0 } },
                    { box = { 2844, 3607, 2876, 3611, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbOverStile",
          when = {
            {
              all = {
                { has = 18788 },
                { box = { 2814, 3553, 2822, 3562, 0 } },
              },
            },
          },
        },
        {
          id = "travelToTenzing",
          when = {
            { has = 18788 },
          },
        },
        {
          id = "buyClimbingBoots",
          when = {
            { has = 995, quantity = 12 },
          },
        },
        { id = "getCoinsOrBoots", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "goToDunstan",
          when = {
            {
              all = {
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { eq = 40, varbit = "TROLL_QUEST" },
              },
            },
          },
        },
        {
          id = "freeGodric",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { has = 3136 },
              },
            },
          },
        },
        {
          id = "pickupKey1",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { npc = 3136 },
              },
            },
          },
        },
        {
          id = "getTwigKey",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          id = "freeEadgar",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { has = 3137 },
              },
            },
          },
        },
        {
          id = "pickupKey2",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { npc = 3137 },
              },
            },
          },
        },
        {
          id = "getBerryKey",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToPrison",
          when = {
            { box = { 2848, 10104, 2857, 10110, 1 } },
          },
        },
        {
          id = "goThroughPrisonDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 30, varbit = "TROLL_QUEST" },
                    { has = 3135 },
                  },
                },
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goDownInStronghold",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 30, varbit = "TROLL_QUEST" },
                    { has = 3135 },
                  },
                },
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          requires = {
            { id = 3135, name = "Prison key" },
          },
          text = "Pick up the prison key.",
          when = {
            { npc = 3135 },
          },
        },
        {
          id = "killGeneral",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2843, 10109, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
          },
          text = "Go back up the stairs.",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "enterStronghold",
          when = {
            { box = { 2836, 3651, 2934, 3773, 0 } },
          },
        },
        {
          id = "leaveArenaCavern",
          when = {
            { box = { 2904, 10019, 2927, 10035, 0 } },
          },
        },
        {
          id = "enterArenaCavern",
          when = {
            { box = { 2898, 3629, 2927, 3644, 0 } },
          },
        },
        {
          id = "leaveArena",
          when = {
            {
              all = {
                { box = { 2897, 3598, 2924, 3628, 0 } },
                { gte = 20, varbit = "TROLL_QUEST" },
              },
            },
          },
        },
        {
          id = "fightDad",
          when = {
            { box = { 2897, 3598, 2924, 3628, 0 } },
          },
        },
        {
          id = "enterArena",
          when = {
            { box = { 2822, 3613, 2896, 3637, 0 } },
          },
        },
        {
          id = "climbOverRocks",
          when = {
            {
              all = {
                { has = 18788 },
                {
                  any = {
                    { box = { 2814, 3563, 2823, 3593, 0 } },
                    { box = { 2824, 3589, 2831, 3599, 0 } },
                    { box = { 2832, 3595, 2836, 3603, 0 } },
                    { box = { 2837, 3601, 2843, 3607, 0 } },
                    { box = { 2844, 3607, 2876, 3611, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbOverStile",
          when = {
            {
              all = {
                { has = 18788 },
                { box = { 2814, 3553, 2822, 3562, 0 } },
              },
            },
          },
        },
        {
          id = "travelToTenzing",
          when = {
            { has = 18788 },
          },
        },
        {
          id = "buyClimbingBoots",
          when = {
            { has = 995, quantity = 12 },
          },
        },
        { id = "getCoinsOrBoots", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "goToDunstan",
          when = {
            {
              all = {
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { eq = 40, varbit = "TROLL_QUEST" },
              },
            },
          },
        },
        {
          id = "freeGodric",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { has = 3136 },
              },
            },
          },
        },
        {
          id = "pickupKey1",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { npc = 3136 },
              },
            },
          },
        },
        {
          id = "getTwigKey",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          id = "freeEadgar",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { has = 3137 },
              },
            },
          },
        },
        {
          id = "pickupKey2",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { npc = 3137 },
              },
            },
          },
        },
        {
          id = "getBerryKey",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToPrison",
          when = {
            { box = { 2848, 10104, 2857, 10110, 1 } },
          },
        },
        {
          id = "goThroughPrisonDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 30, varbit = "TROLL_QUEST" },
                    { has = 3135 },
                  },
                },
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goDownInStronghold",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 30, varbit = "TROLL_QUEST" },
                    { has = 3135 },
                  },
                },
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          requires = {
            { id = 3135, name = "Prison key" },
          },
          text = "Pick up the prison key.",
          when = {
            { npc = 3135 },
          },
        },
        {
          id = "killGeneral",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2843, 10109, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
          },
          text = "Go back up the stairs.",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "enterStronghold",
          when = {
            { box = { 2836, 3651, 2934, 3773, 0 } },
          },
        },
        {
          id = "leaveArenaCavern",
          when = {
            { box = { 2904, 10019, 2927, 10035, 0 } },
          },
        },
        {
          id = "enterArenaCavern",
          when = {
            { box = { 2898, 3629, 2927, 3644, 0 } },
          },
        },
        {
          id = "leaveArena",
          when = {
            {
              all = {
                { box = { 2897, 3598, 2924, 3628, 0 } },
                { gte = 20, varbit = "TROLL_QUEST" },
              },
            },
          },
        },
        {
          id = "fightDad",
          when = {
            { box = { 2897, 3598, 2924, 3628, 0 } },
          },
        },
        {
          id = "enterArena",
          when = {
            { box = { 2822, 3613, 2896, 3637, 0 } },
          },
        },
        {
          id = "climbOverRocks",
          when = {
            {
              all = {
                { has = 18788 },
                {
                  any = {
                    { box = { 2814, 3563, 2823, 3593, 0 } },
                    { box = { 2824, 3589, 2831, 3599, 0 } },
                    { box = { 2832, 3595, 2836, 3603, 0 } },
                    { box = { 2837, 3601, 2843, 3607, 0 } },
                    { box = { 2844, 3607, 2876, 3611, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbOverStile",
          when = {
            {
              all = {
                { has = 18788 },
                { box = { 2814, 3553, 2822, 3562, 0 } },
              },
            },
          },
        },
        {
          id = "travelToTenzing",
          when = {
            { has = 18788 },
          },
        },
        {
          id = "buyClimbingBoots",
          when = {
            { has = 995, quantity = 12 },
          },
        },
        { id = "getCoinsOrBoots", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "goToDunstan",
          when = {
            {
              all = {
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { eq = 40, varbit = "TROLL_QUEST" },
              },
            },
          },
        },
        {
          id = "freeGodric",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { has = 3136 },
              },
            },
          },
        },
        {
          id = "pickupKey1",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
                { npc = 3136 },
              },
            },
          },
        },
        {
          id = "getTwigKey",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          id = "freeEadgar",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { has = 3137 },
              },
            },
          },
        },
        {
          id = "pickupKey2",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { npc = 3137 },
              },
            },
          },
        },
        {
          id = "getBerryKey",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToPrison",
          when = {
            { box = { 2848, 10104, 2857, 10110, 1 } },
          },
        },
        {
          id = "goThroughPrisonDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 30, varbit = "TROLL_QUEST" },
                    { has = 3135 },
                  },
                },
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goDownInStronghold",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 30, varbit = "TROLL_QUEST" },
                    { has = 3135 },
                  },
                },
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          requires = {
            { id = 3135, name = "Prison key" },
          },
          text = "Pick up the prison key.",
          when = {
            { npc = 3135 },
          },
        },
        {
          id = "killGeneral",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2843, 10109, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
          },
          text = "Go back up the stairs.",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "enterStronghold",
          when = {
            { box = { 2836, 3651, 2934, 3773, 0 } },
          },
        },
        {
          id = "leaveArenaCavern",
          when = {
            { box = { 2904, 10019, 2927, 10035, 0 } },
          },
        },
        {
          id = "enterArenaCavern",
          when = {
            { box = { 2898, 3629, 2927, 3644, 0 } },
          },
        },
        {
          id = "leaveArena",
          when = {
            {
              all = {
                { box = { 2897, 3598, 2924, 3628, 0 } },
                { gte = 20, varbit = "TROLL_QUEST" },
              },
            },
          },
        },
        {
          id = "fightDad",
          when = {
            { box = { 2897, 3598, 2924, 3628, 0 } },
          },
        },
        {
          id = "enterArena",
          when = {
            { box = { 2822, 3613, 2896, 3637, 0 } },
          },
        },
        {
          id = "climbOverRocks",
          when = {
            {
              all = {
                { has = 18788 },
                {
                  any = {
                    { box = { 2814, 3563, 2823, 3593, 0 } },
                    { box = { 2824, 3589, 2831, 3599, 0 } },
                    { box = { 2832, 3595, 2836, 3603, 0 } },
                    { box = { 2837, 3601, 2843, 3607, 0 } },
                    { box = { 2844, 3607, 2876, 3611, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbOverStile",
          when = {
            {
              all = {
                { has = 18788 },
                { box = { 2814, 3553, 2822, 3562, 0 } },
              },
            },
          },
        },
        {
          id = "travelToTenzing",
          when = {
            { has = 18788 },
          },
        },
        {
          id = "buyClimbingBoots",
          when = {
            { has = 995, quantity = 12 },
          },
        },
        { id = "getCoinsOrBoots", when = {} },
      },
      trackerValue = 40,
    },
  },
  spec = "1.0",
}
