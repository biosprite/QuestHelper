return {
  id = "throne_of_miscellania",
  title = "Throne Of Miscellania",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Heroes Quest" },
      { title = "The Fremennik Trials" },
    },
    skills = {
      {
        level = 45,
        skill = "Woodcutting",
        text = "45 Woodcutting (or any of the other skill requirements)",
      },
      { level = 10, skill = "Farming", text = "10 Farming (or any of the other skill requirements)" },
      { level = 30, skill = "Mining", text = "30 Mining (or any of the other skill requirements)" },
      {
        level = 35,
        skill = "Smithing",
        text = "35 Smithing (or any of the other skill requirements)",
      },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "Ability to manage Miscellania.", "Ability to teleport to Miscellania with the Ring of Wealth." },
  },
  sections = {
    {
      requirements = {
        { name = "Flowers" },
        { name = "Any normal/oak/willow/maple/yew shortbow or longbow (if courting Astrid)" },
        { id = 1895, name = "Cake (if courting Brand)" },
        { name = "Any non-silver ring you are willing to lose" },
        { id = 2351, name = "Iron bar" },
        { id = 1511, name = "Logs" },
        { id = 301, name = "One of: a harpoon or lobster pot." },
      },
      steps = { "travelToMisc", "getFlowers", "talkToVargas" },
      name = "Talk to King Vargas",
    },
    {
      steps = {
        "goUpstairsToAstrid",
        "talkAstrid1",
        "giveFlowersToAstrid",
        "danceForAstrid",
        "talkAstrid2",
        "giveBowToAstrid",
        "talkAstrid3",
        "blowKissToAstrid",
        "useRingOnAstrid",
      },
      name = "Win over Astrid",
    },
    {
      steps = {
        "goUpstairsToBrand",
        "talkBrand1",
        "giveFlowersToBrand",
        "clapForBrand",
        "talkBrand2",
        "giveCakeToBrand",
        "talkBrand3",
        "blowKissToBrand",
        "useRingOnBrand",
      },
      name = "Win over Brand",
    },
    {
      steps = {
        "talkToSigridDip1",
        "talkToVargasDip1",
        "talkToSigridDip2",
        "talkToBrandDip",
        "talkToGhrimDip",
        "talkToSigridDip3",
        "talkToVargasDip2",
        "talkToDerrik",
        "makePen",
        "giveVargasPen",
      },
      name = "Establish peace",
    },
    {
      requirements = {
        { id = 301, name = "One of: a harpoon or lobster pot." },
      },
      steps = { "get75Support", "finishQuest" },
      name = "Get support",
    },
  },
  shared = {
    courtAstrid = {
      rules = {
        {
          id = "useRingOnAstrid",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S3_D1" },
                { eq = 1, varbit = "MISC_S3_D2" },
                { eq = 1, varbit = "MISC_S3_D3" },
                { eq = 1, varbit = "MISC_S3_EMOTE" },
              },
            },
          },
        },
        {
          id = "blowKissToAstrid",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S3_D1" },
                { eq = 1, varbit = "MISC_S3_D2" },
                { eq = 1, varbit = "MISC_S3_D3" },
              },
            },
          },
        },
        {
          id = "talkAstrid3",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { gte = 24, varbit = "MISC_AFFECTION" },
              },
            },
          },
        },
        {
          id = "giveBowToAstrid",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S2_D1" },
                { eq = 1, varbit = "MISC_S2_D2" },
                { eq = 1, varbit = "MISC_S2_D3" },
              },
            },
          },
        },
        {
          id = "talkAstrid2",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { gte = 15, varbit = "MISC_AFFECTION" },
              },
            },
          },
        },
        {
          id = "danceForAstrid",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S1_D3" },
                { eq = 1, varbit = "MISC_S1_D2" },
                { eq = 1, varbit = "MISC_S1_D3" },
                { eq = 1, varbit = "MISC_S1_GIVE" },
              },
            },
          },
        },
        {
          id = "giveFlowersToAstrid",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S1_D1" },
                { eq = 1, varbit = "MISC_S1_D2" },
                { eq = 1, varbit = "MISC_S1_D3" },
              },
            },
          },
        },
        {
          id = "talkAstrid1",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        {
          id = "goUpstairsToAstrid",
          when = {
            { box = { 2491, 3835, 2627, 3904, 0 } },
          },
        },
        { id = "travelToMisc", when = {} },
      },
    },
    courtBrand = {
      rules = {
        {
          id = "useRingOnBrand",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S3_D1" },
                { eq = 1, varbit = "MISC_S3_D2" },
                { eq = 1, varbit = "MISC_S3_D3" },
                { eq = 1, varbit = "MISC_S3_EMOTE" },
              },
            },
          },
        },
        {
          id = "blowKissToBrand",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S3_D1" },
                { eq = 1, varbit = "MISC_S3_D2" },
                { eq = 1, varbit = "MISC_S3_D3" },
              },
            },
          },
        },
        {
          id = "talkBrand3",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { gte = 24, varbit = "MISC_AFFECTION" },
              },
            },
          },
        },
        {
          id = "giveCakeToBrand",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S2_D1" },
                { eq = 1, varbit = "MISC_S2_D2" },
                { eq = 1, varbit = "MISC_S2_D3" },
              },
            },
          },
        },
        {
          id = "talkBrand2",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { gte = 15, varbit = "MISC_AFFECTION" },
              },
            },
          },
        },
        {
          id = "clapForBrand",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S1_D3" },
                { eq = 1, varbit = "MISC_S1_D2" },
                { eq = 1, varbit = "MISC_S1_D3" },
                { eq = 1, varbit = "MISC_S1_GIVE" },
              },
            },
          },
        },
        {
          id = "giveFlowersToBrand",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { eq = 1, varbit = "MISC_S1_D1" },
                { eq = 1, varbit = "MISC_S1_D2" },
                { eq = 1, varbit = "MISC_S1_D3" },
              },
            },
          },
        },
        {
          id = "talkBrand1",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        {
          id = "goUpstairsToBrand",
          when = {
            { box = { 2491, 3835, 2627, 3904, 0 } },
          },
        },
        { id = "travelToMisc", when = {} },
      },
    },
    courting = {
      rules = {
        {
          ["goto"] = "courtBrand",
          when = {
            { eq = 1, varbit = "MISC_PARTNER_MULTIVAR" },
          },
        },
        { ["goto"] = "courtAstrid", when = {} },
      },
    },
    establishPeace1 = {
      rules = {
        {
          id = "talkToSigridDip1",
          when = {
            { box = { 2607, 3864, 2618, 3886, 1 } },
          },
        },
        { id = "goUpEtcDip1", when = {} },
      },
    },
    establishPeace2 = {
      rules = {
        {
          id = "talkToVargasDip1",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        {
          id = "goDownEtcDip1",
          when = {
            { box = { 2607, 3864, 2618, 3886, 1 } },
          },
        },
        { id = "goUpMiscDip1", when = {} },
      },
    },
    establishPeace3 = {
      rules = {
        {
          id = "talkToSigridDip2",
          when = {
            { box = { 2607, 3864, 2618, 3886, 1 } },
          },
        },
        {
          id = "goDownMiscDip1",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        { id = "goUpEtcDip2", when = {} },
      },
    },
    establishPeace4 = {
      rules = {
        {
          id = "talkToBrandDip",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        {
          id = "goDownEtcDip2",
          when = {
            { box = { 2607, 3864, 2618, 3886, 1 } },
          },
        },
        { id = "goUpMiscDip2", when = {} },
      },
    },
    establishPeace5 = {
      rules = {
        {
          id = "talkToSigridDip3",
          when = {
            {
              all = {
                { box = { 2607, 3864, 2618, 3886, 1 } },
                { has = 3895 },
              },
            },
          },
        },
        {
          id = "goDownMiscDip2",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { has = 3895 },
              },
            },
          },
        },
        {
          id = "goUpEtcDip3",
          when = {
            { has = 3895 },
          },
        },
        {
          id = "talkToGhrimDip",
          when = {
            {
              all = {
                { has = 3894 },
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "getAnotherAwfulAnthem",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        { id = "goUpMiscDip2", when = {} },
      },
    },
    establishPeace6 = {
      rules = {
        {
          id = "talkToSigridDip3",
          when = {
            {
              all = {
                { box = { 2607, 3864, 2618, 3886, 1 } },
                { has = 3895 },
              },
            },
          },
        },
        {
          id = "goDownMiscDip2",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { has = 3895 },
              },
            },
          },
        },
        {
          id = "goUpEtcDip3",
          when = {
            { has = 3895 },
          },
        },
        {
          id = "talkToGhrimDip",
          when = {
            {
              all = {
                { has = 3894 },
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "getAnotherAwfulAnthem",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        { id = "goUpMiscDip2", when = {} },
      },
    },
    establishPeace7 = {
      rules = {
        {
          id = "talkToVargasDip2",
          when = {
            {
              all = {
                { has = 3896 },
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "goDownEtcDip3",
          when = {
            {
              all = {
                { has = 3896 },
                { box = { 2607, 3864, 2618, 3886, 1 } },
              },
            },
          },
        },
        {
          id = "goUpMiscDip3",
          when = {
            { has = 3896 },
          },
        },
        {
          id = "talkToSigridDip3",
          when = {
            { box = { 2607, 3864, 2618, 3886, 1 } },
          },
        },
        {
          id = "goDownMiscDip2",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        { id = "goUpEtcDip3", when = {} },
      },
    },
    establishPeace8 = {
      rules = {
        {
          id = "giveVargasPen",
          when = {
            {
              all = {
                { has = 3898 },
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "goUpMiscDip4",
          when = {
            { has = 3898 },
          },
        },
        {
          id = "makePen",
          when = {
            { has = 3897 },
          },
        },
        {
          id = "goDownMiscDip3",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        { id = "talkToDerrik", when = {} },
      },
    },
  },
  stepDefs = {
    blowKissToAstrid = { id = "blowKissToAstrid", text = "Blow kiss emote next to Princess Astrid." },
    blowKissToBrand = { id = "blowKissToBrand", text = "Use the blow kiss emote next to Prince Brand" },
    clapForBrand = { id = "clapForBrand", text = "Use the Clap emote next to Prince Brand" },
    danceForAstrid = { id = "danceForAstrid", text = "Dance in Princess Astrid's room." },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2501, 3860, 1 }, kind = "npc", name = "MISC_KING_VARGAS" },
      },
      substeps = {
        { id = "goUpMiscForSupport" },
      },
      text = "Talk to King Vargas to finish the quest.",
    },
    get75Support = {
      id = "get75Support",
      requires = {
        { name = "Any axe" },
        { name = "Any pickaxe" },
        { id = 5341, name = "Rake" },
        { id = 311, name = "Harpoon" },
        { id = 301, name = "Lobster pot" },
      },
      substeps = {
        { id = "goDownMiscForSupport" },
      },
      text = "Reach 75% support. You can do any of the following with your current levels: ",
    },
    getAnotherAwfulAnthem = {
      id = "getAnotherAwfulAnthem",
      highlights = {
        { coords = { 2502, 3852, 1 }, kind = "npc", name = "MISC_PRINCE_BRAND" },
      },
      requires = {
        { id = 3894, name = "Awful anthem" },
      },
      text = "Talk to Prince Brand in Miscellania castle for another Awful Anthem.",
    },
    getFlowers = {
      id = "getFlowers",
      dialog = { "Yes, please." },
      highlights = {
        { coords = { 2511, 3865, 0 }, kind = "npc", name = "MISC_FLOWERGIRL" },
      },
      text = "Buy some flowers from the Flower Girl for 15gp.",
    },
    giveBowToAstrid = {
      id = "giveBowToAstrid",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2502, 3867, 1 }, kind = "npc", name = "MISC_PRINCESS_ASTRID" },
      },
      requires = {
        { name = "Any normal/oak/willow/maple/yew shortbow or longbow (if courting Astrid)" },
      },
      text = "Use any bow on Astrid.",
    },
    giveCakeToBrand = {
      id = "giveCakeToBrand",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2502, 3852, 1 }, kind = "npc", name = "MISC_PRINCE_BRAND" },
      },
      requires = {
        { id = 1895, name = "Cake (if courting Brand)" },
      },
      text = "Give Prince Brand a cake.",
    },
    giveFlowersToAstrid = {
      id = "giveFlowersToAstrid",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2502, 3867, 1 }, kind = "npc", name = "MISC_PRINCESS_ASTRID" },
      },
      requires = {
        { name = "Flowers" },
      },
      text = "Use flowers on Astrid.",
    },
    giveFlowersToBrand = {
      id = "giveFlowersToBrand",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2502, 3852, 1 }, kind = "npc", name = "MISC_PRINCE_BRAND" },
      },
      requires = {
        { name = "Flowers" },
      },
      text = "Use flowers on Prince Brand.",
    },
    giveVargasPen = {
      id = "giveVargasPen",
      highlights = {
        { coords = { 2501, 3860, 1 }, kind = "npc", name = "MISC_KING_VARGAS" },
      },
      requires = {
        { id = 3898, name = "Giant pen" },
      },
      substeps = {
        { id = "goUpMiscDip4" },
      },
      text = "Talk to King Vargas with the giant pen.",
    },
    goDownEtcDip1 = {
      id = "goDownEtcDip1",
      highlights = {
        { coords = { 2614, 3867, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      text = "Return to King Vargas.",
    },
    goDownEtcDip2 = {
      id = "goDownEtcDip2",
      highlights = {
        { coords = { 2614, 3867, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      text = "Go talk to Prince Brand in Miscellania castle.",
    },
    goDownEtcDip3 = {
      id = "goDownEtcDip3",
      highlights = {
        { coords = { 2614, 3867, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      text = "Return to King Vargas.",
    },
    goDownMiscDip1 = {
      id = "goDownMiscDip1",
      dialog = { "Climb down the stairs." },
      highlights = {
        { coords = { 2506, 3849, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE_WOODEN" },
      },
      text = "Go downstairs then return to Queen Sigrid.",
    },
    goDownMiscDip2 = {
      id = "goDownMiscDip2",
      dialog = { "Climb down the stairs." },
      highlights = {
        { coords = { 2506, 3849, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE_WOODEN" },
      },
      text = "Go downstairs and return to Queen Sigrid.",
    },
    goDownMiscDip3 = {
      id = "goDownMiscDip3",
      dialog = { "Climb down the stairs." },
      highlights = {
        { coords = { 2506, 3849, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE_WOODEN" },
      },
      requires = {
        { id = 2351, name = "Iron bar" },
      },
      text = "Go downstairs then go talk to Derrik in the north of Miscellania.",
    },
    goDownMiscForSupport = {
      id = "goDownMiscForSupport",
      dialog = { "Climb down the stairs." },
      highlights = {
        { coords = { 2506, 3849, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE_WOODEN" },
      },
      text = "Go downstairs and get support from the subjects.",
    },
    goUpEtcDip1 = {
      id = "goUpEtcDip1",
      highlights = {
        { coords = { 2614, 3868, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Go upstairs in Etceteria castle, east of Miscellania.",
    },
    goUpEtcDip2 = {
      id = "goUpEtcDip2",
      highlights = {
        { coords = { 2614, 3868, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Return to Queen Sigrid.",
    },
    goUpEtcDip3 = {
      id = "goUpEtcDip3",
      highlights = {
        { coords = { 2614, 3868, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Return to Queen Sigrid.",
    },
    goUpMiscDip1 = {
      id = "goUpMiscDip1",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Return to King Vargas.",
    },
    goUpMiscDip2 = {
      id = "goUpMiscDip2",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Go talk to Prince Brand in Miscellania castle.",
    },
    goUpMiscDip3 = {
      id = "goUpMiscDip3",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Return to King Vargas.",
    },
    goUpMiscDip4 = {
      id = "goUpMiscDip4",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      requires = {
        { id = 3898, name = "Giant pen" },
      },
      text = "Return to King Vargas with the giant pen.",
    },
    goUpMiscForSupport = {
      id = "goUpMiscForSupport",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Return to King Vargas to finish the quest.",
    },
    goUpToVargas = {
      id = "goUpToVargas",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Go upstairs in the Miscellania castle.",
    },
    goUpstairsToAstrid = {
      id = "goUpstairsToAstrid",
      highlights = {
        { coords = { 2506, 3872, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Go upstairs in the Miscellania castle.",
    },
    goUpstairsToBrand = {
      id = "goUpstairsToBrand",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Go upstairs in the Miscellania castle.",
    },
    makePen = {
      id = "makePen",
      requires = {
        { id = 3897, name = "Giant nib" },
        { id = 1511, name = "Logs" },
      },
      text = "Use the giant nib on some logs. Cut a nearby evergreen if you don't have logs.",
    },
    talkAstrid1 = {
      id = "talkAstrid1",
      dialog = { "Archery is a noble art!", "He's been very helpful.", "Hahahaha!" },
      highlights = {
        { coords = { 2502, 3867, 1 }, kind = "npc", name = "MISC_PRINCESS_ASTRID" },
      },
      text = "Talk to Princess Astrid a few times.",
    },
    talkAstrid2 = {
      id = "talkAstrid2",
      dialog = { "What happened next?", "That sounds like a good idea.", "I'm quite fond of it myself." },
      highlights = {
        { coords = { 2502, 3867, 1 }, kind = "npc", name = "MISC_PRINCESS_ASTRID" },
      },
      text = "Keep talking to Princess Astrid.",
    },
    talkAstrid3 = {
      id = "talkAstrid3",
      dialog = { "It's a lovely little country.", "I suppose you don't have much opportunity to.", "And what a great bard he makes!" },
      highlights = {
        { coords = { 2502, 3867, 1 }, kind = "npc", name = "MISC_PRINCESS_ASTRID" },
      },
      text = "Keep talking to Princess Astrid.",
    },
    talkBrand1 = {
      id = "talkBrand1",
      dialog = { "Be still, my heart.", "You will be the greatest bard!", "They don't understand your poetry as I do." },
      highlights = {
        { coords = { 2502, 3852, 1 }, kind = "npc", name = "MISC_PRINCE_BRAND" },
      },
      text = "Talk to Prince Brand a few times.",
    },
    talkBrand2 = {
      id = "talkBrand2",
      dialog = { "A much nobler pursuit, to be sure.", "How inspiring!", "How poetic." },
      highlights = {
        { coords = { 2502, 3852, 1 }, kind = "npc", name = "MISC_PRINCE_BRAND" },
      },
      text = "Talk to Prince Brand more.",
    },
    talkBrand3 = {
      id = "talkBrand3",
      dialog = { "I'm glad to hear it.", "I wouldn't presume to have the skill...", "That was lovely. I'm touched!" },
      highlights = {
        { coords = { 2502, 3852, 1 }, kind = "npc", name = "MISC_PRINCE_BRAND" },
      },
      text = "Talk to Prince Brand more.",
    },
    talkToBrandDip = {
      id = "talkToBrandDip",
      highlights = {
        { coords = { 2502, 3852, 1 }, kind = "npc", name = "MISC_PRINCE_BRAND" },
      },
      substeps = {
        { id = "goDownEtcDip2" },
        { id = "goUpMiscDip2" },
        { id = "getAnotherAwfulAnthem" },
      },
      text = "Talk to Prince Brand in Miscellania castle.",
    },
    talkToDerrik = {
      id = "talkToDerrik",
      dialog = { "I have a slightly strange request..." },
      highlights = {
        { coords = { 2550, 3895, 0 }, kind = "npc", name = "MISC_SMITHY" },
      },
      requires = {
        { id = 2351, name = "Iron bar" },
      },
      substeps = {
        { id = "goDownMiscDip3" },
      },
      text = "Talk to Derrik in the north of Miscellania.",
    },
    talkToGhrimDip = {
      id = "talkToGhrimDip",
      dialog = { "How do I make peace with Etceteria?" },
      highlights = {
        { coords = { 2499, 3857, 1 }, kind = "npc", name = "MISC_ADVISOR_GHRIM" },
      },
      text = "Talk to Advisor Ghrim.",
    },
    talkToSigridDip1 = {
      id = "talkToSigridDip1",
      highlights = {
        { coords = { 2612, 3875, 1 }, kind = "npc", name = "MISC_QUEEN_SIGRID" },
      },
      substeps = {
        { id = "goUpEtcDip1" },
      },
      text = "Talk to Queen Sigrid in Etceteria castle.",
    },
    talkToSigridDip2 = {
      id = "talkToSigridDip2",
      highlights = {
        { coords = { 2612, 3875, 1 }, kind = "npc", name = "MISC_QUEEN_SIGRID" },
      },
      substeps = {
        { id = "goDownMiscDip1" },
        { id = "goUpEtcDip2" },
      },
      text = "Talk to Queen Sigrid.",
    },
    talkToSigridDip3 = {
      id = "talkToSigridDip3",
      highlights = {
        { coords = { 2612, 3875, 1 }, kind = "npc", name = "MISC_QUEEN_SIGRID" },
      },
      substeps = {
        { id = "goDownMiscDip2" },
        { id = "goUpEtcDip3" },
      },
      text = "Return to Queen Sigrid in Etceteria castle.",
    },
    talkToVargas = {
      id = "talkToVargas",
      dialog = { "Yes.", "If I may be so bold..." },
      highlights = {
        { coords = { 2501, 3860, 1 }, kind = "npc", name = "MISC_KING_VARGAS" },
      },
      substeps = {
        { id = "goUpToVargas" },
      },
      text = "Talk to King Vargas. You can choose whether to get Brand's or Astrid's approval",
    },
    talkToVargasDip1 = {
      id = "talkToVargasDip1",
      highlights = {
        { coords = { 2501, 3860, 1 }, kind = "npc", name = "MISC_KING_VARGAS" },
      },
      substeps = {
        { id = "goDownEtcDip1" },
        { id = "goUpMiscDip1" },
      },
      text = "Talk to King Vargas.",
    },
    talkToVargasDip2 = {
      id = "talkToVargasDip2",
      highlights = {
        { coords = { 2501, 3860, 1 }, kind = "npc", name = "MISC_KING_VARGAS" },
      },
      substeps = {
        { id = "goDownEtcDip3" },
        { id = "goUpMiscDip3" },
      },
      text = "Return to King Vargas.",
    },
    travelToMisc = {
      id = "travelToMisc",
      highlights = {
        { coords = { 2629, 3693, 0 }, kind = "npc", name = "VIKING_SAILOR" },
      },
      text = "Travel to Miscellania. You can take a boat from Rellekka. You can also use Fairy Rings to teleport there with the code CIP If you've unlocked them.",
    },
    useRingOnAstrid = {
      id = "useRingOnAstrid",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2502, 3867, 1 }, kind = "npc", name = "MISC_PRINCESS_ASTRID" },
      },
      requires = {
        { name = "Any non-silver ring you are willing to lose" },
      },
      text = "Use a ring on Astrid.",
    },
    useRingOnBrand = {
      id = "useRingOnBrand",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2502, 3852, 1 }, kind = "npc", name = "MISC_PRINCE_BRAND" },
      },
      requires = {
        { name = "Any non-silver ring you are willing to lose" },
      },
      text = "Use a ring on Prince Brand.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToVargas",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        {
          id = "goUpToVargas",
          when = {
            {
              all = {
                { box = { 2491, 3835, 2627, 3904, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getFlowers",
          when = {
            { box = { 2491, 3835, 2627, 3904, 0 } },
          },
        },
        { id = "travelToMisc", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          ["goto"] = "establishPeace1",
          when = {
            { eq = 1, varbit = "MISC_ACCEPTEDTORULE" },
          },
        },
        { ["goto"] = "courting", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          ["goto"] = "establishPeace2",
          when = {
            { eq = 1, varbit = "MISC_ACCEPTEDTORULE" },
          },
        },
        { ["goto"] = "courting", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          ["goto"] = "establishPeace3",
          when = {
            { eq = 1, varbit = "MISC_ACCEPTEDTORULE" },
          },
        },
        { ["goto"] = "courting", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          ["goto"] = "establishPeace4",
          when = {
            { eq = 1, varbit = "MISC_ACCEPTEDTORULE" },
          },
        },
        { ["goto"] = "courting", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          ["goto"] = "establishPeace5",
          when = {
            { eq = 1, varbit = "MISC_ACCEPTEDTORULE" },
          },
        },
        { ["goto"] = "courting", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          ["goto"] = "establishPeace6",
          when = {
            { eq = 1, varbit = "MISC_ACCEPTEDTORULE" },
          },
        },
        { ["goto"] = "courting", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          ["goto"] = "establishPeace7",
          when = {
            { eq = 1, varbit = "MISC_ACCEPTEDTORULE" },
          },
        },
        { ["goto"] = "courting", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          ["goto"] = "establishPeace8",
          when = {
            { eq = 1, varbit = "MISC_ACCEPTEDTORULE" },
          },
        },
        { ["goto"] = "courting", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
                { gte = 96, varbit = "MISC_APPROVAL" },
              },
            },
          },
        },
        {
          id = "goUpMiscForSupport",
          when = {
            { gte = 96, varbit = "MISC_APPROVAL" },
          },
        },
        {
          id = "goDownMiscForSupport",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        { id = "get75Support", when = {} },
      },
      trackerValue = 90,
    },
  },
  spec = "1.0",
}
