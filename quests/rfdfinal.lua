return {
  id = "r_f_d_final",
  title = "R F D Final",
  members = true,
  questPoints = 0,
  requirements = {
    other = {
      { text = "(QuestPointRequirement — unsupported)" },
    },
    quests = {
      { title = "Desert Treasure" },
      { title = "Horror From The Deep" },
    },
  },
  itemsRequired = {
    { id = 1580, name = "Ice gloves" },
    { id = 131, name = "Restore potions for Karamel" },
    { id = -1, name = "Combat gear, food and potions", quantity = -1 },
  },
  enemies = {
    { name = "Agrith-Na-Na (level 146)" },
    { name = "Flambeed (level 149)" },
    { name = "Karamel (level 136)" },
    { name = "Dessourt (level 121)" },
    { name = "Gelatinnoth Mother (level 130)" },
    { name = "Culinaromancer (level 75)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "1 x 20,000 Experience Lamp (Any skill over level 50)", "Full access to the Culinaromancer's Chest" },
  },
  sections = {
    {
      steps = {
        "enterPortal",
        "killAgrith",
        "killFlambeed",
        "killKaramel",
        "killDessourt",
        "killMother",
        "killCulinaromancer",
      },
      name = "Defeating the Culinaromancer",
    },
  },
  stepDefs = {
    enterPortal = {
      id = "enterPortal",
      highlights = {
        { coords = { 3209, 3218, 0 }, kind = "object", name = "HUNDRED_PORTAL_MULTI" },
      },
      requires = {
        { name = "Ice gloves" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Enter the portal in Lumbridge Castle, ready to fight. You can leave between fights to re-gear. Have your ice gloves pre-equipped for the second fight against Flambeed to avoid them making you drop your weapon on the floor.",
    },
    enterPortalCulinaromancer = {
      id = "enterPortalCulinaromancer",
      highlights = {
        { coords = { 3209, 3218, 0 }, kind = "object", name = "HUNDRED_PORTAL_MULTI" },
      },
      requires = {
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Enter the portal in Lumbridge Castle, ready to fight the Culinaromancer. Try to keep your distance.",
    },
    enterPortalDessourt = {
      id = "enterPortalDessourt",
      highlights = {
        { coords = { 3209, 3218, 0 }, kind = "object", name = "HUNDRED_PORTAL_MULTI" },
      },
      requires = {
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Enter the portal in Lumbridge Castle, ready to fight Dessourt.",
    },
    enterPortalFlambeed = {
      id = "enterPortalFlambeed",
      highlights = {
        { coords = { 3209, 3218, 0 }, kind = "object", name = "HUNDRED_PORTAL_MULTI" },
      },
      requires = {
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
        { name = "Ice gloves" },
      },
      text = "Enter the portal in Lumbridge Castle, ready to fight kill Flambeed. Water spells are especially effective. If you have a full inventory and no ice gloves on Flambeed can make you drop your weapon, so it's recommended you keep a free inventory slot.",
    },
    enterPortalKaramel = {
      id = "enterPortalKaramel",
      highlights = {
        { coords = { 3209, 3218, 0 }, kind = "object", name = "HUNDRED_PORTAL_MULTI" },
      },
      requires = {
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
        { id = 131, name = "Restore potions for Karamel" },
      },
      text = "Enter the portal to fight Karamel. Stand in melee distance, and bring restore potions to as they drain your stats. Fire spells are especially effective.",
    },
    enterPortalMother = {
      id = "enterPortalMother",
      highlights = {
        { coords = { 3209, 3218, 0 }, kind = "object", name = "HUNDRED_PORTAL_MULTI" },
      },
      requires = {
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Enter the portal in Lumbridge Castle, ready to fight the Gelatinnoth mother. You'll need to use air spells when she's white, earth when brown, fire when red and water when blue.",
    },
    killAgrith = {
      id = "killAgrith",
      highlights = {
        { coords = { 1900, 5355, 2 }, kind = "npc", name = "HUNDRED_MINION1" },
      },
      text = "Kill Agrith-Na-Na. He uses magic at ranged, and melee up close.",
    },
    killCulinaromancer = {
      id = "killCulinaromancer",
      highlights = {
        { coords = { 1900, 5355, 2 }, kind = "npc", name = "HUNDRED_CULINAROMANCER_FINAL" },
      },
      substeps = {
        { id = "enterPortalCulinaromancer" },
      },
      text = "Kill the Culinaromancer. Try to keep your distance.",
    },
    killDessourt = {
      id = "killDessourt",
      highlights = {
        { coords = { 1900, 5355, 2 }, kind = "npc", name = "HUNDRED_MINION4" },
      },
      substeps = {
        { id = "enterPortalDessourt" },
      },
      text = "Kill Dessourt.",
    },
    killFlambeed = {
      id = "killFlambeed",
      highlights = {
        { coords = { 1900, 5355, 2 }, kind = "npc", name = "HUNDRED_MINION2" },
      },
      requires = {
        { name = "Ice gloves" },
      },
      substeps = {
        { id = "enterPortalFlambeed" },
      },
      text = "Equip ice gloves and kill Flambeed. Water spells are especially effective. FLAMBEED WILL MAKE YOU DROP YOUR WEAPON ON THE FLOOR if you do not have ice gloves on and have a full inventory.",
    },
    killKaramel = {
      id = "killKaramel",
      highlights = {
        { coords = { 1900, 5355, 2 }, kind = "npc", name = "HUNDRED_MINION3" },
      },
      requires = {
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
        { id = 131, name = "Restore potions for Karamel" },
      },
      substeps = {
        { id = "enterPortalKaramel" },
      },
      text = "Kill Karamel. Stand in melee distance, and bring restore potions to as they drain your stats. Fire spells are especially effective.",
    },
    killMother = {
      id = "killMother",
      highlights = {
        { coords = { 1900, 5355, 2 }, kind = "npc", name = "HUNDRED_MINION5_AIR" },
        { kind = "npc", name = "HUNDRED_MINION5_MELEE" },
        { kind = "npc", name = "HUNDRED_MINION5_WATER" },
        { kind = "npc", name = "HUNDRED_MINION5_FIRE" },
        { kind = "npc", name = "HUNDRED_MINION5_RANGED" },
        { kind = "npc", name = "HUNDRED_MINION5_EARTH" },
      },
      substeps = {
        { id = "enterPortalMother" },
      },
      text = "Kill the Gelatinnoth mother. You'll need to use air spells when she's white, earth when brown, fire when red and water when blue, melee when orange and ranged when green.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "killCulinaromancer",
          when = {
            {
              all = {
                { eq = 5, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
                { box = { 1889, 5345, 1910, 5366, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalCulinaromancer",
          when = {
            {
              all = {
                { eq = 5, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
              },
            },
          },
        },
        {
          id = "killMother",
          when = {
            {
              all = {
                { eq = 4, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
                { box = { 1889, 5345, 1910, 5366, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalMother",
          when = {
            {
              all = {
                { eq = 4, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
              },
            },
          },
        },
        {
          id = "killDessourt",
          when = {
            {
              all = {
                { eq = 3, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
                { box = { 1889, 5345, 1910, 5366, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalDessourt",
          when = {
            {
              all = {
                { eq = 3, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
              },
            },
          },
        },
        {
          id = "killKaramel",
          when = {
            {
              all = {
                { eq = 2, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
                { box = { 1889, 5345, 1910, 5366, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalKaramel",
          when = {
            {
              all = {
                { eq = 2, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
              },
            },
          },
        },
        {
          id = "killFlambeed",
          when = {
            {
              all = {
                { eq = 1, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
                { box = { 1889, 5345, 1910, 5366, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalFlambeed",
          when = {
            {
              all = {
                { eq = 1, varbit = "HUNDRED_MINIONSKILLED_TALLY" },
              },
            },
          },
        },
        {
          id = "killAgrith",
          when = {
            { box = { 1889, 5345, 1910, 5366, 2 } },
          },
        },
        { id = "enterPortal", when = {} },
      },
      trackerValue = 4,
    },
  },
  spec = "1.0",
}
