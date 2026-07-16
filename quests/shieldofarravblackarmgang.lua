return {
  id = "shield_of_arrav_black_arm_gang",
  title = "Shield Of Arrav Black Arm Gang",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "BLACKARMGANG" },
  rewards = { questPoints = 0, experience = {}, other = { "1 Quest Point", "600 x Coins" } },
  sections = {
    {
      steps = { "startQuest", "searchBookcase", "talkToReldoAgain", "talkToCharlie", "talkToKatrine" },
      name = "Start quest",
    },
    {
      steps = { "getWeaponStoreKey", "goUpToWeaponStore", "killWeaponsMaster", "pickupTwoCrossbows", "returnToKatrine" },
      name = "Get the phoenix crossbows",
    },
    {
      steps = { "goUpstairsInBase", "getShieldFromCupboard", "talkToHaig", "tradeCertificateHalf", "combineCertificate", "talkToRoald" },
      name = "Return the shield",
    },
  },
  stepDefs = {
    combineCertificate = {
      id = "combineCertificate",
      requires = {
        { name = "Half certificate" },
        { name = "Half certificate" },
      },
      text = "Use the two certificate halves together to create the certificate.",
    },
    getShieldFromCupboard = {
      id = "getShieldFromCupboard",
      highlights = {
        { coords = { 3189, 3386, 1 }, kind = "object", name = "BLACKARMCUPBOARDSHUT" },
      },
      substeps = {
        { id = "getShieldFromCupboard1" },
      },
      text = "Search the cupboard for half of the Shield of Arrav.",
    },
    getShieldFromCupboard1 = {
      id = "getShieldFromCupboard1",
      highlights = {
        { coords = { 3189, 3386, 1 }, kind = "object", name = "BLACKARMCUPBOARDOPEN" },
      },
      text = "Search the cupboard for half of the Shield of Arrav.",
    },
    getWeaponStoreKey = {
      id = "getWeaponStoreKey",
      text = "Get the weapon storeroom key from another player. If you cannot trade, have them use the key on you to drop it at your feet.",
    },
    goDownFromWeaponStore = {
      id = "goDownFromWeaponStore",
      highlights = {
        { coords = { 3252, 3384, 1 }, kind = "object", name = "FAI_VARROCK_LADDER_TALLER_TOP" },
      },
      requires = {
        { id = 767, name = "Phoenix crossbow", quantity = 2 },
      },
      text = "Go back down from the storeroom.",
    },
    goDownstairsInBase = {
      id = "goDownstairsInBase",
      highlights = {
        { coords = { 3189, 3391, 1 }, kind = "object", name = "FAI_VARROCK_STAIRS_TOP" },
      },
      text = "Go back downstairs.",
    },
    goUpToWeaponStore = {
      id = "goUpToWeaponStore",
      highlights = {
        { coords = { 3252, 3384, 0 }, kind = "object", name = "FAI_VARROCK_LADDER" },
      },
      requires = {
        { id = 759, name = "Weapon store key" },
      },
      text = "Go up the ladder in south east Varrock to the Phoenix Weapon Storeroom.",
    },
    goUpstairsInBase = {
      id = "goUpstairsInBase",
      highlights = {
        { coords = { 3189, 3390, 0 }, kind = "object", name = "FAI_VARROCK_STAIRS" },
      },
      text = "Go up the stairs in the Black Arm Gang base.",
    },
    killWeaponsMaster = {
      id = "killWeaponsMaster",
      highlights = {
        { coords = { 3247, 3384, 1 }, kind = "npc", name = "WEAPONSMASTER" },
      },
      text = "Kill the Weaponsmaster, or have someone else kill him.",
    },
    pickupTwoCrossbows = {
      id = "pickupTwoCrossbows",
      requires = {
        { id = 767, name = "Phoenix crossbow", quantity = 2 },
      },
      text = "Pick up TWO phoenix crossbows",
    },
    returnToKatrine = {
      id = "returnToKatrine",
      highlights = {
        { coords = { 3185, 3385, 0 }, kind = "npc", name = "KATRINE" },
      },
      requires = {
        { id = 767, name = "Phoenix crossbow", quantity = 2 },
      },
      substeps = {
        { id = "goDownFromWeaponStore" },
      },
      text = "Return to Katrine with the crossbows.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 3212, 3493, 0 }, kind = "object", name = "QUESTBOOKCASE" },
      },
      requires = {
        { name = "Book" },
      },
      text = "Search the marked bookcase for a book, then read it.",
    },
    startQuest = {
      id = "startQuest",
      dialog = { "I'm in search of a quest.", "Yes." },
      highlights = {
        { coords = { 3210, 3494, 0 }, kind = "npc", name = "RELDO_NORMAL" },
      },
      text = "Talk to Reldo in the Varrock Castle library.",
    },
    talkToCharlie = {
      id = "talkToCharlie",
      dialog = { "Is there anything down this alleyway?", "I'm looking for the Black Arm Gang.", "Do you think they would let me join?" },
      highlights = {
        { coords = { 3208, 3392, 0 }, kind = "npc", name = "TRAMPPG" },
      },
      text = "To start the quest as the Black Arm Gang, talk to Charlie the Tramp in south Varrock to start.",
    },
    talkToHaig = {
      id = "talkToHaig",
      highlights = {
        { coords = { 3255, 3449, 0 }, kind = "npc", name = "CURATOR" },
      },
      requires = {
        { name = "Broken shield" },
      },
      substeps = {
        { id = "goDownstairsInBase" },
      },
      text = "Talk to Curator Haig in the Varrock Museum.",
    },
    talkToKatrine = {
      id = "talkToKatrine",
      dialog = {
        "I've heard you're the Black Arm Gang.",
        "I'd rather not reveal my sources.",
        "I want to become a member of your gang.",
        "Well, you can give me a try can't you?",
        "Ok, no problem.",
      },
      highlights = {
        { coords = { 3185, 3385, 0 }, kind = "npc", name = "KATRINE" },
      },
      text = "Talk to Katrine down the alley to the west.",
    },
    talkToReldoAgain = {
      id = "talkToReldoAgain",
      dialog = { "Okay, I've read that book about the Shield of Arrav." },
      highlights = {
        { coords = { 3210, 3494, 0 }, kind = "npc", name = "RELDO_NORMAL" },
      },
      text = "Talk to Reldo again.",
    },
    talkToRoald = {
      id = "talkToRoald",
      highlights = {
        { coords = { 3222, 3473, 0 }, kind = "npc", name = "KING_ROALD" },
      },
      requires = {
        { id = 3114, name = "Certificate" },
      },
      text = "Talk to King Roald in Varrock Castle to finish the quest.",
    },
    tradeCertificateHalf = {
      id = "tradeCertificateHalf",
      text = "Trade one of your certificate halves for the other half with another player. If you cannot trade, use the certificate on them to drop it at their feet. They can do the same for you.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToReldoAgain",
          when = {
            { gte = 2, varbit = "PHOENIXGANG" },
          },
        },
        {
          id = "searchBookcase",
          when = {
            { gte = 1, varbit = "SHIELDOFARRAV" },
          },
        },
        { id = "startQuest", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToKatrine",
          when = {
            { eq = 1, varbit = "SOA_CHARLIE_MET" },
          },
        },
        { id = "talkToCharlie", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "goDownFromWeaponStore",
          when = {
            {
              all = {
                { has = 767, quantity = 2 },
                { box = { 3242, 3380, 3252, 3386, 1 } },
              },
            },
          },
        },
        {
          id = "returnToKatrine",
          when = {
            { has = 767, quantity = 2 },
          },
        },
        {
          id = "killWeaponsMaster",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3242, 3380, 3252, 3386, 1 } },
              },
            },
          },
        },
        {
          id = "pickupTwoCrossbows",
          when = {
            { box = { 3242, 3380, 3252, 3386, 1 } },
          },
        },
        {
          id = "goUpToWeaponStore",
          when = {
            { has = 759 },
          },
        },
        { id = "getWeaponStoreKey", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "talkToRoald",
          when = {
            { has = 3114 },
          },
        },
        {
          id = "combineCertificate",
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
          id = "tradeCertificateHalf",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "goDownstairsInBase",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3182, 3382, 3201, 3398, 1 } },
              },
            },
          },
        },
        {
          id = "talkToHaig",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "getShieldFromCupboard1",
          when = {
            {
              all = {
                { box = { 3182, 3382, 3201, 3398, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getShieldFromCupboard",
          when = {
            { box = { 3182, 3382, 3201, 3398, 1 } },
          },
        },
        { id = "goUpstairsInBase", when = {} },
      },
      trackerValue = 3,
    },
  },
  spec = "1.0",
}
