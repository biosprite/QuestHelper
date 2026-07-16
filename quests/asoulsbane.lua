return {
  id = "a_souls_bane",
  title = "A Souls Bane",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SOULBANE" },
  itemsRequired = {
    { id = 954, name = "Rope" },
    { id = -1, name = "Combat gear + food", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 14806, name = "Digsite Teleport" },
      { id = 179, name = "Antipoison (or equivalent)" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "500 Defence XP", "500 Hitpoints XP", "500 x Coins", "Access to the Dungeon of Tolna" },
  },
  sections = {
    {
      requirements = {
        { id = 954, name = "Rope" },
        { id = -1, name = "Combat gear + food", quantity = -1 },
      },
      steps = { "talkToLauna", "useRopeOnRift", "enterRift" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear + food", quantity = -1 },
      },
      steps = { "takeWeapon", "killAnimals", "leaveAngerRoom" },
      name = "Anger room",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear + food", quantity = -1 },
      },
      steps = { "lookInsideHoles", "leaveFearRoom" },
      name = "Fear room",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear + food", quantity = -1 },
      },
      steps = { "killRealConfusionBeast", "leaveConfusionRoom" },
      name = "Confusion room",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear + food", quantity = -1 },
      },
      steps = { "killHopelessCreatures", "leaveHopelessRoom" },
      name = "Hopelessness room",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear + food", quantity = -1 },
      },
      steps = { "killHeads", "talkToTolna", "talkToTolnaAgain" },
      name = "Save Tolna",
    },
  },
  stepDefs = {
    enterRift = {
      id = "enterRift",
      highlights = {
        { coords = { 3310, 3452, 0 }, kind = "object", name = "SOULBANE_FALLOFF2_ROPE_MULTI" },
      },
      requires = {
        { id = -1, name = "Combat gear + food", quantity = -1 },
      },
      text = "Enter the rift.",
    },
    killAnimals = {
      id = "killAnimals",
      info = { "Sword - Unicorn", "Spear - Bear", "Mace - Rat", "Battleaxe - Goblin" },
      substeps = {
        { id = "killBears" },
        { id = "killGoblins" },
        { id = "killRats" },
        { id = "killUnicorn" },
      },
      text = "Kill animals with appropriate weapons until the Rage Metre fills.",
    },
    killBears = {
      id = "killBears",
      highlights = {
        { coords = { 3027, 5232, 0 }, kind = "npc", name = "SOULBANE_ANGER_BEAR" },
      },
      info = { "Sword - Unicorn", "Spear - Bear", "Mace - Rat", "Battleaxe - Goblin" },
      text = "Kill animals with appropriate weapons until the Rage Metre fills.",
    },
    killGoblins = {
      id = "killGoblins",
      highlights = {
        { coords = { 3027, 5232, 0 }, kind = "npc", name = "SOULBANE_ANGER_GOBLIN" },
      },
      info = { "Sword - Unicorn", "Spear - Bear", "Mace - Rat", "Battleaxe - Goblin" },
      text = "Kill animals with appropriate weapons until the Rage Metre fills.",
    },
    killHeads = {
      id = "killHeads",
      highlights = {
        { coords = { 2984, 5212, 1 }, kind = "npc", name = "SOULBANE_FINAL_TOLNA1" },
        { kind = "npc", name = "SOULBANE_FINAL_TOLNA2" },
        { kind = "npc", name = "SOULBANE_FINAL_TOLNA3" },
      },
      text = "Kill all three of Tolna's heads.",
    },
    killHopelessCreatures = {
      id = "killHopelessCreatures",
      highlights = {
        { coords = { 3087, 5198, 0 }, kind = "npc", name = "SOULBANE_HOPE_MONST3" },
        { kind = "npc", name = "SOULBANE_HOPE_MONST2" },
        { kind = "npc", name = "SOULBANE_HOPE_MONST1" },
        { kind = "npc", name = "SOULBANE_LESS_BEAST3" },
      },
      text = "Kill each hopeless creature 3 times.",
    },
    killRats = {
      id = "killRats",
      highlights = {
        { coords = { 3027, 5232, 0 }, kind = "npc", name = "SOULBANE_ANGER_RAT" },
      },
      info = { "Sword - Unicorn", "Spear - Bear", "Mace - Rat", "Battleaxe - Goblin" },
      text = "Kill animals with appropriate weapons until the Rage Metre fills.",
    },
    killRealConfusionBeast = {
      id = "killRealConfusionBeast",
      highlights = {
        { coords = { 3055, 5199, 0 }, kind = "npc", name = "SOULBANE_CONFU_CREEPER" },
        { kind = "npc", name = "SOULBANE_CONFU_CREEPER_FAKE1" },
        { kind = "npc", name = "SOULBANE_CONFU_CREEPER_FAKE2" },
        { kind = "npc", name = "SOULBANE_CONFU_CREEPER_FAKE3" },
        { kind = "npc", name = "SOULBANE_CONFU_CREEPER_FAKE4" },
      },
      text = "Attack the confusion beasts until you find one which takes damage, and kill it. The others will take 8 hits to die.",
    },
    killReaper = {
      id = "killReaper",
      highlights = {
        { coords = { 3058, 5230, 0 }, kind = "npc", name = "SOULBANE_FEAR_REAPER" },
      },
      text = "Kill the Fear Reaper.",
    },
    killUnicorn = {
      id = "killUnicorn",
      highlights = {
        { coords = { 3027, 5232, 0 }, kind = "npc", name = "SOULBANE_ANGER_UNICORN" },
      },
      info = { "Sword - Unicorn", "Spear - Bear", "Mace - Rat", "Battleaxe - Goblin" },
      text = "Kill animals with appropriate weapons until the Rage Metre fills.",
    },
    leaveAngerRoom = {
      id = "leaveAngerRoom",
      highlights = {
        { coords = { 3038, 5229, 0 }, kind = "object", name = "SOUL_BANE_AWALL_VOID_EXIT" },
      },
      text = "Go to the next room.",
    },
    leaveConfusionRoom = {
      id = "leaveConfusionRoom",
      highlights = {
        { coords = { 3051, 5200, 0 }, kind = "object", name = "SOULBANE_DOOR_MULTI6" },
      },
      text = "Leave the room through the confusing door.",
    },
    leaveFearRoom = {
      id = "leaveFearRoom",
      highlights = {
        { coords = { 3046, 5236, 0 }, kind = "object", name = "SOULBANE_FWALL_EXIT_MULTI" },
      },
      text = "Continue to the next room.",
    },
    leaveHopelessRoom = {
      id = "leaveHopelessRoom",
      highlights = {
        { coords = { 3021, 5188, 0 }, kind = "object", name = "SOUL_BANE_HWALL_VOID_EXIT" },
      },
      text = "Continue through the exit of the room.",
    },
    lookInsideHoles = {
      id = "lookInsideHoles",
      highlights = {
        { coords = { 3046, 5240, 0 }, kind = "object", name = "SOUL_BANE_FWALL_VOID6" },
        { kind = "object", name = "SOUL_BANE_FWALL_VOID" },
        { kind = "object", name = "SOUL_BANE_FWALL_VOID2" },
        { kind = "object", name = "SOUL_BANE_FWALL_VOID3" },
        { kind = "object", name = "SOUL_BANE_FWALL_VOID4" },
        { kind = "object", name = "SOUL_BANE_FWALL_VOID5" },
      },
      substeps = {
        { id = "killReaper" },
      },
      text = "Look inside the Dark Holes to cause fear reapers to appear. Kill 5 of them. You cannot search the same hole over and over again.",
    },
    takeWeapon = {
      id = "takeWeapon",
      highlights = {
        { coords = { 3012, 5244, 0 }, kind = "object", name = "SOULBANE_RACK_MULTI" },
      },
      info = { "Sword - Unicorn", "Spear - Bear", "Mace - Rat", "Battleaxe - Goblin" },
      text = "Take a weapon from the weapon rack. Kill the angry monsters with the appropriate weapon:",
    },
    talkToLauna = {
      id = "talkToLauna",
      dialog = { "Yes.", "Would you like me to go down to look for your husband and son?" },
      highlights = {
        { coords = { 3307, 3454, 0 }, kind = "npc", name = "SOULBANE_LAUNA" },
      },
      text = "Talk to Launa east of Varrock.",
    },
    talkToTolna = {
      id = "talkToTolna",
      highlights = {
        { coords = { 2984, 5212, 1 }, kind = "npc", name = "SOULBANE_TOLNA" },
      },
      text = "Talk to Tolna.",
    },
    talkToTolnaAgain = {
      id = "talkToTolnaAgain",
      highlights = {
        { coords = { 3307, 3454, 0 }, kind = "npc", name = "SOULBANE_TOLNA_TOP" },
      },
      text = "Talk to Tolna outside the rift.",
    },
    useRopeOnRift = {
      id = "useRopeOnRift",
      highlights = {
        { coords = { 3310, 3452, 0 }, kind = "object", name = "SOULBANE_FALLOFF2_ROPE_MULTI" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the rift.",
    },
  },
  steps = {
    { id = "talkToLauna", trackerValue = 0 },
    {
      rules = {
        {
          id = "killBears",
          when = {
            { eq = 2, varbit = "SOULBANE_ANGER_WEAPONMULTI" },
          },
        },
        {
          id = "killGoblins",
          when = {
            { eq = 4, varbit = "SOULBANE_ANGER_WEAPONMULTI" },
          },
        },
        {
          id = "killUnicorn",
          when = {
            { eq = 1, varbit = "SOULBANE_ANGER_WEAPONMULTI" },
          },
        },
        {
          id = "killRats",
          when = {
            { eq = 3, varbit = "SOULBANE_ANGER_WEAPONMULTI" },
          },
        },
        {
          id = "killAnimals",
          when = {
            {
              any = {
                { has = 7807 },
                { has = 7808 },
                { has = 7809 },
                { has = 7806 },
              },
            },
          },
        },
        {
          id = "takeWeapon",
          when = {
            { box = { 3010, 5217, 3038, 5246, 0 } },
          },
        },
        {
          id = "enterRift",
          when = {
            { eq = 1, varbit = "SOULBANE_RIFTROPE_PRES" },
          },
        },
        { id = "useRopeOnRift", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "killBears",
          when = {
            { eq = 2, varbit = "SOULBANE_ANGER_WEAPONMULTI" },
          },
        },
        {
          id = "killGoblins",
          when = {
            { eq = 4, varbit = "SOULBANE_ANGER_WEAPONMULTI" },
          },
        },
        {
          id = "killUnicorn",
          when = {
            { eq = 1, varbit = "SOULBANE_ANGER_WEAPONMULTI" },
          },
        },
        {
          id = "killRats",
          when = {
            { eq = 3, varbit = "SOULBANE_ANGER_WEAPONMULTI" },
          },
        },
        {
          id = "killAnimals",
          when = {
            {
              any = {
                { has = 7807 },
                { has = 7808 },
                { has = 7809 },
                { has = 7806 },
              },
            },
          },
        },
        {
          id = "takeWeapon",
          when = {
            { box = { 3010, 5217, 3038, 5246, 0 } },
          },
        },
        {
          id = "enterRift",
          when = {
            { eq = 1, varbit = "SOULBANE_RIFTROPE_PRES" },
          },
        },
        { id = "useRopeOnRift", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "killReaper",
          when = {
            {
              all = {
                { box = { 3044, 5218, 3071, 5247, 0 } },
                { eq = 1, varbit = "SOULBANE_FEAR_MONSPRES" },
              },
            },
          },
        },
        {
          id = "lookInsideHoles",
          when = {
            {
              all = {
                { box = { 3044, 5218, 3071, 5247, 0 } },
              },
            },
          },
        },
        {
          id = "leaveAngerRoom",
          when = {
            { box = { 3010, 5217, 3038, 5246, 0 } },
          },
        },
        { id = "enterRift", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "killReaper",
          when = {
            {
              all = {
                { box = { 3044, 5218, 3071, 5247, 0 } },
                { eq = 1, varbit = "SOULBANE_FEAR_MONSPRES" },
              },
            },
          },
        },
        {
          id = "lookInsideHoles",
          when = {
            {
              all = {
                { box = { 3044, 5218, 3071, 5247, 0 } },
              },
            },
          },
        },
        {
          id = "leaveAngerRoom",
          when = {
            { box = { 3010, 5217, 3038, 5246, 0 } },
          },
        },
        { id = "enterRift", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "killRealConfusionBeast",
          when = {
            { box = { 3043, 5185, 3071, 5213, 0 } },
          },
        },
        {
          id = "leaveFearRoom",
          when = {
            { box = { 3044, 5218, 3071, 5247, 0 } },
          },
        },
        { id = "enterRift", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "killRealConfusionBeast",
          when = {
            { box = { 3043, 5185, 3071, 5213, 0 } },
          },
        },
        {
          id = "leaveFearRoom",
          when = {
            { box = { 3044, 5218, 3071, 5247, 0 } },
          },
        },
        { id = "enterRift", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "killHopelessCreatures",
          when = {
            { box = { 3074, 5186, 3102, 5214, 0 } },
          },
        },
        {
          id = "leaveConfusionRoom",
          when = {
            { box = { 3043, 5185, 3071, 5213, 0 } },
          },
        },
        { id = "enterRift", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "killHopelessCreatures",
          when = {
            { box = { 3074, 5186, 3102, 5214, 0 } },
          },
        },
        {
          id = "leaveConfusionRoom",
          when = {
            { box = { 3043, 5185, 3071, 5213, 0 } },
          },
        },
        { id = "enterRift", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "killHeads",
          when = {
            { box = { 2967, 5201, 2993, 5225, 1 } },
          },
        },
        {
          id = "leaveHopelessRoom",
          when = {
            { box = { 3010, 5185, 3038, 5214, 0 } },
          },
        },
        { id = "enterRift", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "killHeads",
          when = {
            { box = { 2967, 5201, 2993, 5225, 1 } },
          },
        },
        {
          id = "leaveHopelessRoom",
          when = {
            { box = { 3010, 5185, 3038, 5214, 0 } },
          },
        },
        { id = "enterRift", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToTolna",
          when = {
            { box = { 2967, 5201, 2993, 5225, 1 } },
          },
        },
        { id = "enterRift", when = {} },
      },
      trackerValue = 11,
    },
    { id = "talkToTolnaAgain", trackerValue = 12 },
  },
  spec = "1.0",
}
