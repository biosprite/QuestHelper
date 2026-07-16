return {
  id = "stronghold_of_security",
  title = "Stronghold Of Security",
  members = true,
  questPoints = 0,
  recommended = {
    items = {
      { name = "Food", quantity = -1 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "10000 x Coins", "1 x Fancy or Fighting boots", "Flap, Slap Head, Idea and Stamp emotes." },
  },
  sections = {
    { steps = { "talkToCountCheck", "enterStronghold" }, name = "Entering the stronghold" },
    {
      steps = { "openChestWar", "openChestFamine", "openChestPestilence" },
      name = "Claiming coins",
    },
    { steps = { "openChestDeath" }, name = "Claiming boots" },
  },
  stepDefs = {
    enterFloorDeath = {
      id = "enterFloorDeath",
      highlights = {
        { coords = { 2148, 5284, 0 }, kind = "object", name = "SOS_PEST_LADD_DOWN" },
      },
      text = "Go to the 4th floor of the stronghold.",
    },
    enterFloorFamine = {
      id = "enterFloorFamine",
      highlights = {
        { coords = { 1902, 5222, 0 }, kind = "object", name = "SOS_WAR_LADD_DOWN" },
      },
      text = "Go to the 2nd floor of the stronghold.",
    },
    enterFloorPestilence = {
      id = "enterFloorPestilence",
      highlights = {
        { coords = { 2026, 5218, 0 }, kind = "object", name = "SOS_FAM_LADD_DOWN" },
      },
      text = "Go to the 3rd floor of the stronghold.",
    },
    enterStronghold = {
      id = "enterStronghold",
      highlights = {
        { coords = { 3081, 3420, 0 }, kind = "object", name = "SOS_DUNG_ENT_OPEN" },
      },
      text = "Climb down the entrance to the Stronghold of Security in Barbarian Village, west of Varrock.",
    },
    openChestDeath = {
      id = "openChestDeath",
      highlights = {
        { coords = { 2344, 5214, 0 }, kind = "object", name = "SOS_DEATH_PRAM" },
      },
      substeps = {
        { id = "enterFloorDeath" },
        { id = "usePortalPestilence" },
      },
      text = "Claim Fancy boots or Fighting boots, and the Stamp emote.",
    },
    openChestFamine = {
      id = "openChestFamine",
      highlights = {
        { coords = { 2021, 5216, 0 }, kind = "object", name = "SOS_FAM_SACK" },
      },
      substeps = {
        { id = "enterFloorFamine" },
        { id = "usePortalWar" },
      },
      text = "Claim 3k coins and the Slap Head emote.",
    },
    openChestPestilence = {
      id = "openChestPestilence",
      highlights = {
        { coords = { 2144, 5280, 0 }, kind = "object", name = "SOS_PEST_CHEST" },
      },
      substeps = {
        { id = "enterFloorPestilence" },
        { id = "usePortalFamine" },
      },
      text = "Claim 5k coins and the Idea emote.",
    },
    openChestWar = {
      id = "openChestWar",
      highlights = {
        { coords = { 1907, 5222, 0 }, kind = "object", name = "SOS_WAR_CHEST" },
      },
      text = "Claim 2k coins and the Flap emote.",
    },
    talkToCountCheck = {
      id = "talkToCountCheck",
      dialog = { "Where can I learn more about security?", "Yes" },
      highlights = {
        { coords = { 3238, 3199, 0 }, kind = "tile" },
      },
      text = "Have Count Check teleport you to the Stronghold. (one-time only)",
    },
    usePortalFamine = {
      id = "usePortalFamine",
      highlights = {
        { coords = { 2039, 5240, 0 }, kind = "object", name = "SOS_FAM_PORTAL" },
      },
      text = "Enter the portal.",
    },
    usePortalPestilence = {
      id = "usePortalPestilence",
      highlights = {
        { coords = { 2120, 5258, 0 }, kind = "object", name = "SOS_PEST_PORTAL" },
      },
      text = "Enter the portal.",
    },
    usePortalWar = {
      id = "usePortalWar",
      highlights = {
        { coords = { 1863, 5238, 0 }, kind = "object", name = "SOS_WAR_PORTAL" },
      },
      text = "Enter the portal.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToCountCheck",
          when = {
            {
              all = {
                { box = { 3120, 3135, 3267, 3275, 0 } },
                { eq = 0, varbit = "SOS_TELEPORTED_BY_COUNT" },
              },
            },
          },
        },
        {
          id = "usePortalWar",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "SOS_EMOTE_FLAP" },
                  },
                },
                { box = { 1855, 5184, 1920, 5248, 0 } },
                { box = { 1855, 5239, 1866, 5246, 0 } },
              },
            },
          },
        },
        {
          id = "openChestWar",
          when = {
            {
              all = {
                { eq = 0, varbit = "SOS_EMOTE_FLAP" },
                { box = { 1855, 5184, 1920, 5248, 0 } },
              },
            },
          },
        },
        {
          id = "enterFloorFamine",
          when = {
            {
              all = {
                { eq = 0, varbit = "SOS_EMOTE_STAMP" },
                { box = { 1855, 5184, 1920, 5248, 0 } },
              },
            },
          },
        },
        {
          id = "usePortalFamine",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "SOS_EMOTE_DOH" },
                  },
                },
                { box = { 1983, 5184, 2048, 5248, 0 } },
                { box = { 2040, 5240, 2046, 5245, 0 } },
              },
            },
          },
        },
        {
          id = "openChestFamine",
          when = {
            {
              all = {
                { eq = 0, varbit = "SOS_EMOTE_DOH" },
                { box = { 1983, 5184, 2048, 5248, 0 } },
              },
            },
          },
        },
        {
          id = "enterFloorPestilence",
          when = {
            {
              all = {
                { eq = 0, varbit = "SOS_EMOTE_STAMP" },
                { box = { 1983, 5184, 2048, 5248, 0 } },
              },
            },
          },
        },
        {
          id = "usePortalPestilence",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "SOS_EMOTE_IDEA" },
                  },
                },
                { box = { 2111, 5248, 2176, 5310, 0 } },
                { box = { 2117, 5251, 2133, 5258, 0 } },
              },
            },
          },
        },
        {
          id = "openChestPestilence",
          when = {
            {
              all = {
                { eq = 0, varbit = "SOS_EMOTE_IDEA" },
                { box = { 2111, 5248, 2176, 5310, 0 } },
              },
            },
          },
        },
        {
          id = "enterFloorDeath",
          when = {
            {
              all = {
                { eq = 0, varbit = "SOS_EMOTE_STAMP" },
                { box = { 2111, 5248, 2176, 5310, 0 } },
              },
            },
          },
        },
        {
          id = "openChestDeath",
          when = {
            {
              all = {
                { eq = 0, varbit = "SOS_EMOTE_STAMP" },
                { box = { 2304, 5184, 2367, 5248, 0 } },
              },
            },
          },
        },
        { id = "enterStronghold", when = {} },
      },
      trackerValue = 0,
    },
  },
  spec = "1.0",
}
