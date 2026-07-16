return {
  id = "shield_of_arrav_phoenix_gang",
  title = "Shield Of Arrav Phoenix Gang",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "PHOENIXGANG" },
  rewards = { questPoints = 0, experience = {}, other = { "1 Quest Point", "600 x Coins" } },
  sections = {
    {
      steps = { "startQuest", "searchBookcase", "talkToReldoAgain", "talkToBaraek", "goDownToPhoenixGang", "talkToStraven" },
      name = "Locating the Phoenix Gang",
    },
    {
      steps = { "goUpFromPhoenixGang", "killJonny", "pickupIntelReport", "returnDownLadder", "talkToStravenAgain" },
      name = "Joining the gang",
    },
    {
      steps = { "getShieldHalf", "talkToHaig", "tradeCertificateHalf", "combineCertificate", "talkToRoald" },
      name = "Returning the shield",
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
    getShieldHalf = {
      id = "getShieldHalf",
      highlights = {
        { coords = { 3235, 9761, 0 }, kind = "object", name = "PHOENIXSHUTCHEST" },
      },
      substeps = {
        { id = "getShieldHalf1" },
      },
      text = "Search the chest in the Phoenix base for half of the Shield of Arrav.",
    },
    getShieldHalf1 = {
      id = "getShieldHalf1",
      highlights = {
        { coords = { 3235, 9761, 0 }, kind = "object", name = "PHOENIXOPENCHEST" },
      },
      text = "Search the chest in the Phoenix base for half of the Shield of Arrav.",
    },
    goDownToPhoenixGang = {
      id = "goDownToPhoenixGang",
      highlights = {
        { coords = { 3244, 3383, 0 }, kind = "object", name = "FAI_VARROCK_LADDER_DEEP" },
      },
      text = "Head into the Phoenix Gang's base in south Varrock.",
    },
    goUpFromPhoenixGang = {
      id = "goUpFromPhoenixGang",
      highlights = {
        { coords = { 3244, 9783, 0 }, kind = "object", name = "PHOENIXLADDER" },
      },
      text = "Go back up to the surface.",
    },
    killJonny = {
      id = "killJonny",
      highlights = {
        { coords = { 3222, 3395, 0 }, kind = "npc", name = "JONNY_THE_BEARD" },
      },
      text = "Kill Jonny the Beard in the Blue Moon Inn in Varrock.",
    },
    leaveAfterGettingShieldHalf = {
      id = "leaveAfterGettingShieldHalf",
      highlights = {
        { coords = { 3244, 9783, 0 }, kind = "object", name = "PHOENIXLADDER" },
      },
      text = "Go back up to the surface.",
    },
    pickupIntelReport = {
      id = "pickupIntelReport",
      requires = {
        { id = 761, name = "Intel report" },
      },
      text = "Pick up the Intel Report.",
    },
    returnDownLadder = {
      id = "returnDownLadder",
      highlights = {
        { coords = { 3244, 3383, 0 }, kind = "object", name = "FAI_VARROCK_LADDER_DEEP" },
      },
      text = "Return to the Phoenix Gang's base.",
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
    talkToBaraek = {
      id = "talkToBaraek",
      dialog = { "Can you tell me where I can find the Phoenix Gang?", "Okay. Have 20 gold coins." },
      highlights = {
        { coords = { 3218, 3435, 0 }, kind = "npc", name = "BARAEK" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 20 },
      },
      text = "Talk to Baraek in the Varrock Square.",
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
        { id = "leaveAfterGettingShieldHalf" },
      },
      text = "Trade your weapon store key to your partner. If you can't trade, use the key on them to drop it at their feet. AFTERWARDS, talk to Curator Haig in the Varrock Museum.",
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
        { coords = { 3222, 3473, 0 }, kind = "npc", name = "KING_ROALD_CUTSCENE" },
      },
      requires = {
        { id = 3114, name = "Certificate" },
      },
      text = "Talk to King Roald in Varrock Castle to finish the quest.",
    },
    talkToStraven = {
      id = "talkToStraven",
      dialog = { "I know who you are!", "I'd like to offer you my services." },
      highlights = {
        { coords = { 3247, 9781, 0 }, kind = "npc", name = "STRAVEN" },
      },
      text = "Talk to Straven.",
    },
    talkToStravenAgain = {
      id = "talkToStravenAgain",
      highlights = {
        { coords = { 3247, 9781, 0 }, kind = "npc", name = "STRAVEN" },
      },
      text = "Talk to Straven again.",
    },
    tradeCertificateHalf = {
      id = "tradeCertificateHalf",
      text = "Trade one of your certificate halves for the other half with another player. If you cannot trade, use the certificate on them to drop it at their feet. They can do the same for you.",
    },
  },
  steps = {
    { id = "startQuest", trackerValue = 0 },
    { id = "searchBookcase", trackerValue = 1 },
    { id = "talkToReldoAgain", trackerValue = 2 },
    { id = "talkToBaraek", trackerValue = 3 },
    {
      rules = {
        {
          id = "talkToStraven",
          when = {
            { box = { 3239, 9780, 3249, 9786, 0 } },
          },
        },
        { id = "goDownToPhoenixGang", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToStravenAgain",
          when = {
            {
              all = {
                { has = 761 },
                { box = { 3239, 9780, 3249, 9786, 0 } },
              },
            },
          },
        },
        {
          id = "returnDownLadder",
          when = {
            { has = 761 },
          },
        },
        {
          id = "pickupIntelReport",
          when = {
            { npc = 761 },
          },
        },
        {
          id = "goUpFromPhoenixGang",
          when = {
            { box = { 3239, 9780, 3249, 9786, 0 } },
          },
        },
        { id = "killJonny", when = {} },
      },
      trackerValue = 8,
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
          id = "leaveAfterGettingShieldHalf",
          when = {
            {
              all = {
                { box = { 3232, 9761, 3254, 9785, 0 } },
                { UNSUPPORTED = true },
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
          id = "getShieldHalf1",
          when = {
            {
              all = {
                { box = { 3232, 9761, 3254, 9785, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getShieldHalf",
          when = {
            { box = { 3232, 9761, 3254, 9785, 0 } },
          },
        },
        { id = "returnDownLadder", when = {} },
      },
      trackerValue = 9,
    },
  },
  spec = "1.0",
}
