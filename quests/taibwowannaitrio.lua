return {
  id = "tai_bwo_wannai_trio",
  title = "Tai Bwo Wannai Trio",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TAI_BWO_CLEANUP" },
  requirements = {
    other = {
      {
        text = "65 Fishing for Raw Karambwan if any type of Ironman account, if you burn the one given to you.",
      },
    },
    quests = {
      { title = "Jungle Potion" },
    },
    skills = {
      { level = 30, skill = "Firemaking" },
      { level = 15, skill = "Agility" },
      { level = 30, skill = "Cooking" },
      { level = 5, skill = "Fishing" },
    },
  },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 30 },
    { id = 2347, name = "Hammer" },
    { id = 303, name = "Small Fishing Net" },
    { id = 233, name = "Pestle And Mortar" },
    { id = 1239, name = "Iron spear or better (You will lose the spear)" },
    { name = "Agility Potion (4)" },
    { id = -1, name = "Ranged or Magic equipment to kill a level 3 monkey", quantity = -1 },
    { id = 590, name = "Tinderbox" },
    { oneOf = { { id = 3162, name = "Sliced banana" }, { id = 946, name = "knife" } }, name = "Sliced banana or a knife" },
    { id = 1511, name = "Any logs to make a fire" },
    { id = 3142, name = "Raw karambwan" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "5000 Cooking XP",
      "5000 Fishing XP",
      "2500 Attack XP",
      "2500 Strength XP",
      "2000 x Coins",
      "Ability to catch and cook Karambwans (after talking to Tinsay after the quest)",
      "Ability to use Tai Bwo Wannai teleport scrolls",
      "Ability to complete the smithing section of Barbarian Training",
    },
  },
  sections = {
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 303, name = "Small Fishing Net" },
        { id = 233, name = "Pestle And Mortar" },
        { name = "Iron spear or better (You will lose the spear)" },
        { name = "Agility Potion (4)" },
        { id = -1, name = "Ranged or Magic equipment to kill a level 3 monkey", quantity = -1 },
        { id = 590, name = "Tinderbox" },
        { name = "Sliced banana or a knife" },
        { id = 1511, name = "Any logs to make a fire" },
      },
      steps = { "talkToTimfrakuStart" },
      name = "Starting Off",
    },
    {
      requirements = {
        { id = 303, name = "Small Fishing Net" },
        { name = "Sliced banana or a knife" },
      },
      steps = {
        "fishKarambwaji",
        "goToLubufu",
        "getMoreVessel",
        "fillVessel",
        "getRum",
        "sliceBanana",
        "makeBananaRum",
      },
      name = "Gathering quest materials",
    },
    { steps = { "talkToTiadeche1", "giveVessel", "askAboutResearch" }, name = "Helping Tiadechel" },
    {
      requirements = {
        { id = 590, name = "Tinderbox" },
        { name = "Or More Raw Karambwanji", quantity = 23 },
        { id = 233, name = "Pestle And Mortar" },
      },
      steps = {
        "pickupSeaweed",
        "getJogreBones",
        "burnBones",
        "pickupBurntBones",
        "makeKarambwanjiPaste",
        "usePasteOnBones",
        "getPoisonKarambwan",
        "cookBones",
        "cookKarambwan",
        "usePestleOnKarambwan",
        "usePasteOnSpear",
      },
      name = "Collecting final items",
    },
    {
      requirements = {
        { name = "Agility Potion (4)" },
        { name = "Iron spear or better (kp) (You will lose the spear)" },
        { name = "Karamjan Rum (with banana slices)" },
        { name = "Marinated Jogre Bones" },
      },
      steps = {
        "talkToTamayu1",
        "givePotion",
        "giveSpear",
        "goOnHuntToKill",
        "getMonkeyCorpse",
        "useCorpseOnTamayu",
        "makeSeaweedSandwich",
        "talkToTinsay",
        "useVesselOnTinsay",
        "goToTiadecheFinal",
      },
      name = "Helping Tamayu and Tinsay",
    },
    { steps = { "goToTimfrakuLadderEnd", "talkToTimfrakuEnd" }, name = "Finishing the quest" },
  },
  shared = {
    coreQuest = {
      rules = {
        {
          id = "goToTiadecheFinal",
          when = {
            {
              any = {
                { has = 3161 },
                { widget = { "you hand over the crafting manual to tiadeche." } },
                { widget = { "retrieved crafting instructions for tiadeche." } },
              },
              once = true,
            },
          },
        },
        {
          id = "useVesselOnTinsay",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "I did it! I, Tamayu, first son of Timfraku, did slay the Shaikahan!" },
                    { dialog = "The deaths of my kin have been avenged. You are my witness." },
                    { widget = { "tamayu has slain the shaikahan!" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                    { widget = { "i have given him a burnt jogre bones marinated in" } },
                    { dialog = "Finally! A near lifetime of craving satisfied!" },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToTinsay",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "makeSeaweedSandwich",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "I did it! I, Tamayu, first son of Timfraku, did slay the Shaikahan!" },
                    { dialog = "The deaths of my kin have been avenged. You are my witness." },
                    { widget = { "tamayu has slain the shaikahan!" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useCorpseOnTamayu",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "I did it! I, Tamayu, first son of Timfraku, did slay the Shaikahan!" },
                    { dialog = "The deaths of my kin have been avenged. You are my witness." },
                    { widget = { "tamayu has slain the shaikahan!" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickupCorpse",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "I did it! I, Tamayu, first son of Timfraku, did slay the Shaikahan!" },
                    { dialog = "The deaths of my kin have been avenged. You are my witness." },
                    { widget = { "tamayu has slain the shaikahan!" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getMonkeyCorpse",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "I did it! I, Tamayu, first son of Timfraku, did slay the Shaikahan!" },
                    { dialog = "The deaths of my kin have been avenged. You are my witness." },
                    { widget = { "tamayu has slain the shaikahan!" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "goOnHuntToKill",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { widget = { "you hand over the agility potion to tamayu." } },
                    { dialog = "Thank you Bwana. Now I must prepare for my next" },
                    { widget = { "i have increased his agility to match the shaikahan's." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Tamayu, try using this weapon." },
                    { widget = { "you hand the spear to tamayu." } },
                    { widget = { "i have give him a stronger and karambwan poisoned spear." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "giveSpear",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
                {
                  any = {
                    { widget = { "you hand over the agility potion to tamayu." } },
                    { dialog = "Thank you Bwana. Now I must prepare for my next" },
                    { widget = { "i have increased his agility to match the shaikahan's." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "givePotion",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      dialog = { "I simply cannot match the Shaikahan's agility!", "I cannot do enough damage with this spear..." },
                    },
                    { widget = { "he appears to be having difficulty in the hunt." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToTamayu1",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "usePasteOnSpear",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "usePestleOnKarambwan",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                { has = 3146 },
              },
            },
          },
        },
        {
          id = "cookKarambwan",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                        { widget = { "i have given him a burnt jogre bones marinated in" } },
                        { dialog = "Finally! A near lifetime of craving satisfied!" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { has = 3142 },
                    { has = 3146 },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { dialog = "Tamayu, try using this weapon." },
                        { widget = { "you hand the spear to tamayu." } },
                        { widget = { "i have give him a stronger and karambwan poisoned spear." } },
                      },
                      once = true,
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "cookBones",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
                {
                  any = {
                    { has = 3142 },
                    { has = 3146 },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { dialog = "Tamayu, try using this weapon." },
                        { widget = { "you hand the spear to tamayu." } },
                        { widget = { "i have give him a stronger and karambwan poisoned spear." } },
                      },
                      once = true,
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "getPoisonKarambwan",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "usePasteOnBones",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "makeKarambwanjiPaste",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickupBurntBones",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "burnBones",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                { has = 3125 },
              },
            },
          },
        },
        {
          id = "pickupBones",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                { npc = 3125 },
              },
            },
          },
        },
        {
          id = "getJogreBones",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 401 },
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                        { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                        { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickupSeaweed",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      any = {
                        { widget = { "you hand tinsay the sliced bananas in karamjan rum." } },
                        { widget = { "i have given him sliced banana in karamja rum." } },
                        { dialog = "Yes ... that's it! Hits just the spot!" },
                        {
                          any = {
                            { widget = { "you hand tinsay the seaweed in monkey skin sandwich." } },
                            { widget = { "i have given him a seaweed in monkey skin sandwich." } },
                            { dialog = "Yes ... perfect! You really do not understand how necessary that was." },
                            {
                              any = {
                                { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                                { widget = { "i have given him a burnt jogre bones marinated in" } },
                                { dialog = "Finally! A near lifetime of craving satisfied!" },
                              },
                              once = true,
                            },
                          },
                          once = true,
                        },
                        {
                          any = {
                            { widget = { "you hand tinsay the burnt jogre bones marinated" } },
                            { widget = { "i have given him a burnt jogre bones marinated in" } },
                            { dialog = "Finally! A near lifetime of craving satisfied!" },
                          },
                          once = true,
                        },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { dialog = "Take a Karambwan vessel to my brother Tinsay." },
                    { widget = { "i must take a karambwan vessel to tinsay and retrieve" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "askAboutResearch",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  any = {
                    { widget = { "he has successfully caught a karambwan." } },
                    { widget = { "you hand over the karambwan vessel to tiadeche." } },
                    { dialog = "What is it?" },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "giveVessel",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  any = {
                    {
                      any = {
                        { widget = { "he has successfully caught a karambwan." } },
                        { widget = { "you hand over the karambwan vessel to tiadeche." } },
                        { dialog = "What is it?" },
                      },
                      once = true,
                    },
                    { dialog = "I will return only when I have caught a Karambwan." },
                    { widget = { "how are you fishing for the karambwan?" } },
                    { widget = { "he will only return to the village once he has caught a" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToTiadeche1",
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
          id = "makeBananaRum",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 431 },
                { has = 3162 },
              },
            },
          },
        },
        {
          id = "sliceBanana",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 431 },
              },
            },
          },
        },
        {
          id = "getRum",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "fillVessel",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickupVessel",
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
          id = "getAnotherVessel",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "dropVessel",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getMoreVessel",
          when = {
            {
              any = {
                {
                  any = {
                    {
                      any = {
                        { widget = { "he has successfully caught a karambwan." } },
                        { widget = { "you hand over the karambwan vessel to tiadeche." } },
                        { dialog = "What is it?" },
                      },
                      once = true,
                    },
                    { widget = { "you hand lubufu 20 raw karambwanji." } },
                    { widget = { "i have given lubufu 20 karambwanji." } },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goToLubufu",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fishKarambwaji", when = {} },
      },
    },
  },
  stepDefs = {
    askAboutResearch = {
      id = "askAboutResearch",
      highlights = {
        { coords = { 2912, 3116, 0 }, kind = "npc", name = "TBWT_TIADECHE" },
      },
      text = "Talk to Tiadeche more.",
    },
    burnBones = {
      id = "burnBones",
      dialog = { "Yes" },
      requires = {
        { id = 590, name = "Tinderbox" },
        { id = 3125, name = "Jogre Bones" },
      },
      text = "Use a tinderbox on the jogre bones to set them on fire.",
    },
    cookBones = {
      id = "cookBones",
      highlights = {
        { coords = { 2790, 3048, 0 }, kind = "object", name = "FIRE" },
      },
      requires = {
        { name = "Pasty Jogre Bones" },
      },
      text = "RIGHT-CLICK use the bones on a fire. You can either make one yourself, or use them on the fire south of Tai Bwo Wannai.",
    },
    cookKarambwan = {
      id = "cookKarambwan",
      text = "Cook the karambwan for a poison karambwan. Note you may fail this and need to try again.",
    },
    dropVessel = {
      id = "dropVessel",
      requires = {
        { name = "Karambwan Vessel" },
      },
      text = "Drop the vessel, then get another from Lubufu.",
    },
    fillVessel = {
      id = "fillVessel",
      requires = {
        { name = "Or More Raw Karambwanji", quantity = 23 },
        { name = "Karambwan Vessel" },
      },
      text = "Use a karambwanji on a karambwan Vessel to fill it.",
    },
    fishKarambwaji = {
      id = "fishKarambwaji",
      highlights = {
        { coords = { 2791, 3019, 0 }, kind = "npc", name = "_0_43_47_KARAMBWANJI" },
      },
      requires = {
        { id = 303, name = "Small Fishing Net" },
      },
      text = "Using your small fishing net, catch atleast 23 raw karambwanji just south of Tai Bwo Wannai.",
    },
    getAnotherVessel = {
      id = "getAnotherVessel",
      dialog = { "Actually, I've lost my Karambwan vessel.", "... a shark ate it!" },
      highlights = {
        { kind = "npc", name = "TBWT_LUBUFU" },
      },
      text = "Get another Vessel from Lubufu.",
    },
    getJogreBones = {
      id = "getJogreBones",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2925, 3062, 0 }, kind = "npc", name = "JOGRE" },
      },
      requires = {
        { id = 3125, name = "Jogre Bones" },
      },
      substeps = {
        { id = "pickupBones" },
      },
      text = "Get some jogre bones. You can kill the jogres south of Tiadeche.",
    },
    getMonkeyCorpse = {
      id = "getMonkeyCorpse",
      highlights = {
        { kind = "npc", name = "MONKEY" },
      },
      requires = {
        { id = -1, name = "Ranged or Magic equipment to kill a level 3 monkey", quantity = -1 },
      },
      substeps = {
        { id = "pickupCorpse" },
      },
      text = "Kill a monkey to get its corpse, there are plenty of monkeys around Karamja and you will need either magic or range to kill one.",
    },
    getMoreVessel = {
      id = "getMoreVessel",
      dialog = { "What do you use to catch Karambwan?", "Yes!", "Actually, I've lost my Karambwan vessel.", "... a shark ate it!" },
      highlights = {
        { kind = "npc", name = "TBWT_LUBUFU" },
      },
      substeps = {
        { id = "dropVessel" },
        { id = "getAnotherVessel" },
        { id = "pickupVessel" },
      },
      text = "Get a Vessel from Lubufu by asking what he uses to catch them multiple times. Drop it, and talk to him go get another, then pick up the one you dropped. You can get as many as you want but you need 2 to complete this quest.",
    },
    getPoisonKarambwan = {
      id = "getPoisonKarambwan",
      text = "Fish raw Karambwan next to Tiadeche with a loaded vessel or buy them from the GE.",
    },
    getRum = {
      id = "getRum",
      highlights = {
        { coords = { 2925, 3143, 0 }, kind = "npc", name = "ZEMBO" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 30 },
      },
      text = "Go east to Musa point to buy some Karamjan rum from Zembo.",
    },
    givePotion = {
      id = "givePotion",
      highlights = {
        { coords = { 2845, 3041, 0 }, kind = "npc", name = "TBWT_TAMAYU" },
      },
      requires = {
        { name = "Agility Potion (4)" },
      },
      text = "Use an agility potion (4) on Tamayu.",
    },
    giveSpear = {
      id = "giveSpear",
      highlights = {
        { coords = { 2845, 3041, 0 }, kind = "npc", name = "TBWT_TAMAYU" },
      },
      requires = {
        { name = "Iron spear or better (kp) (You will lose the spear)" },
      },
      text = "Use a poisoned spear on Tamayu.",
    },
    giveVessel = {
      id = "giveVessel",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2912, 3116, 0 }, kind = "npc", name = "TBWT_TIADECHE" },
      },
      requires = {
        { name = "Karabmwan Vessel (full)" },
      },
      text = "Use a filled vessel on Tiadeche. Make sure to finish the dialogue with him and accept the karambwan he offers!",
    },
    goOnHuntToKill = {
      id = "goOnHuntToKill",
      dialog = { "Take me on your next hunt for the Shaikahan." },
      highlights = {
        { coords = { 2845, 3041, 0 }, kind = "npc", name = "TBWT_TAMAYU" },
      },
      text = "Go on a hunt with Tamayu.",
    },
    goToLubufu = {
      id = "goToLubufu",
      dialog = {
        "Talk about him...",
        "What do you do?",
        "What do you do with your Karambwan?",
        "I could help collect the bait.",
        "You sound like you could do with the help.",
        "What do you use to catch Karambwan?",
        "Yes!",
      },
      highlights = {
        { kind = "npc", name = "TBWT_LUBUFU" },
      },
      requires = {
        { name = "Or More Raw Karambwanji", quantity = 20 },
      },
      text = "Go to Brimhaven and talk to Lubufu. You have to talk to him multiple times. You'll need to ask him twice about what he does, then talk to him to give him the karambwanji.",
    },
    goToTiadecheFinal = {
      id = "goToTiadecheFinal",
      highlights = {
        { coords = { 2912, 3116, 0 }, kind = "npc", name = "TBWT_TIADECHE" },
      },
      text = "Go back to Tiadeche located north of fairy ring DKP and use the crafting manual on him.",
    },
    goToTimfrakuLadder = {
      id = "goToTimfrakuLadder",
      highlights = {
        { kind = "object", name = "LADDER" },
      },
      text = "Talk to Timfraku upstairs in his house in Tai Bwo Wannai.",
    },
    goToTimfrakuLadderEnd = {
      id = "goToTimfrakuLadderEnd",
      highlights = {
        { kind = "object", name = "LADDER" },
      },
      text = "Go to Timfraku's house to finish the quest.",
    },
    makeBananaRum = {
      id = "makeBananaRum",
      requires = {
        { id = 3162, name = "Sliced Banana" },
        { id = 431, name = "Karamjan Rum" },
      },
      text = "Add banana slices to the karamjan rum to make Karamjan rum with banana slices.",
    },
    makeKarambwanjiPaste = {
      id = "makeKarambwanjiPaste",
      requires = {
        { id = 233, name = "Pestle And Mortar" },
        { name = "Or More Raw Karambwanji", quantity = 23 },
      },
      text = "Use a pestle and mortar on a karambwanji.",
    },
    makeSeaweedSandwich = {
      id = "makeSeaweedSandwich",
      requires = {
        { id = 401, name = "Seaweed" },
        { name = "Monkey Skin" },
      },
      text = "Use your seaweed on your monkey skin to make a seaweed sandwich.",
    },
    pickupBones = {
      id = "pickupBones",
      requires = {
        { id = 3125, name = "Jogre Bones" },
      },
      text = "Pickup the jogre bones.",
    },
    pickupBurntBones = {
      id = "pickupBurntBones",
      requires = {
        { name = "Burnt Jogre Bones" },
      },
      text = "Wait for the bones to burn, then pick them up.",
    },
    pickupCorpse = {
      id = "pickupCorpse",
      requires = {
        { name = "Monkey Corpse" },
      },
      text = "Pickup the monkey corpse.",
    },
    pickupSeaweed = {
      id = "pickupSeaweed",
      dialog = { "Yes" },
      requires = {
        { id = 401, name = "Seaweed" },
      },
      text = "Pickup some seaweed from Karamja's coast.",
    },
    pickupVessel = {
      id = "pickupVessel",
      requires = {
        { name = "Karambwan Vessel", quantity = 2 },
      },
      text = "Pick up the vessel you dropped.",
    },
    sliceBanana = {
      id = "sliceBanana",
      requires = {
        { id = 946, name = "Knife" },
        { id = 1963, name = "Banana" },
      },
      text = "Slice a banana with a knife. You can get a banana from one of the trees in the plantation.",
    },
    talkToTamayu1 = {
      id = "talkToTamayu1",
      dialog = { "When will you succeed?", "Yes" },
      highlights = {
        { coords = { 2845, 3041, 0 }, kind = "npc", name = "TBWT_TAMAYU" },
      },
      text = "Talk to Tamayu, he is located north of Shilo Village near the mining sign on the map, after watching him use your tinder box on your jogre bones and pick up the burnt jogre bones.",
    },
    talkToTiadeche1 = {
      id = "talkToTiadeche1",
      highlights = {
        { coords = { 2912, 3116, 0 }, kind = "npc", name = "TBWT_TIADECHE" },
      },
      text = "Talk to Tiadeche in east Karamja, near the fairy ring DKP. You can teleport off Karamja; the Karamjan rum with banana will not break.",
    },
    talkToTimfrakuEnd = {
      id = "talkToTimfrakuEnd",
      dialog = {
        "Oh it was nothing really.",
        "I'd rather have some gold please.",
        "You know your sons have serious issues...",
        "Eternal gratitude accepted.",
      },
      highlights = {
        { kind = "npc", name = "TBWT_TIMFRAKU" },
      },
      text = "Talk to Timfraku to end the quest, the option chosen here does not matter. NOTE: you will need to talk to each of the brothers individually in Tai Bwo Wannai to receive experience rewards as well as the ability to cook karambwans properly.",
    },
    talkToTimfrakuStart = {
      id = "talkToTimfrakuStart",
      dialog = {
        "I am a roving adventurer.",
        "I am a travelling explorer.",
        "I am a wandering wayfarer.",
        "Who me? Oh I'm just a nobody.",
        "Trufitus sent me.",
        "Your gratitude is all I deserve.",
        "Well, some gold would be nice.",
        "So far??",
        "Yes.",
      },
      highlights = {
        { kind = "npc", name = "TBWT_TIMFRAKU" },
      },
      substeps = {
        { id = "goToTimfrakuLadder" },
      },
      text = "Talk to Timfraku upstairs in his house in Tai Bwo Wannai.",
    },
    talkToTinsay = {
      id = "talkToTinsay",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2764, 2975, 0 }, kind = "npc", name = "TBWT_TINSAY" },
      },
      text = "Talk to Tinsay on Cairn Isle west of Shilo Village, south of fairy ring CKR. Keep talking to him, giving him the items he asks for.",
    },
    useCorpseOnTamayu = {
      id = "useCorpseOnTamayu",
      highlights = {
        { coords = { 2845, 3041, 0 }, kind = "npc", name = "TBWT_TAMAYU" },
      },
      requires = {
        { name = "Monkey Corpse" },
      },
      text = "Use your monkey corpse on Tamayu to have him skin it for you.",
    },
    usePasteOnBones = {
      id = "usePasteOnBones",
      requires = {
        { name = "Karambwanji paste" },
        { name = "Burnt Jogre Bones" },
      },
      text = "Use the karambwanji paste on the burnt jogre bones.",
    },
    usePasteOnSpear = {
      id = "usePasteOnSpear",
      requires = {
        { name = "Karambwan paste" },
        { name = "Iron spear or better (You will lose the spear)" },
      },
      text = "Use the karambwan paste on a iron or better spear.",
    },
    usePestleOnKarambwan = {
      id = "usePestleOnKarambwan",
      requires = {
        { id = 233, name = "Pestle And Mortar" },
        { id = 3146, name = "Poison karambwan" },
      },
      text = "Use a pestle and mortar on a poison karambwan.",
    },
    useVesselOnTinsay = {
      id = "useVesselOnTinsay",
      highlights = {
        { coords = { 2764, 2975, 0 }, kind = "npc", name = "TBWT_TINSAY" },
      },
      requires = {
        { name = "Karambwan Vessel" },
      },
      text = "Use the vessel on Tinsay.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToTimfrakuStart",
          when = {
            { box = { 2778, 3084, 2786, 3090, 1 } },
          },
        },
        { id = "goToTimfrakuLadder", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToTimfrakuStart",
          when = {
            { box = { 2778, 3084, 2786, 3090, 1 } },
          },
        },
        { id = "goToTimfrakuLadder", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "talkToTimfrakuStart",
          when = {
            { box = { 2778, 3084, 2786, 3090, 1 } },
          },
        },
        { id = "goToTimfrakuLadder", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          ["goto"] = "coreQuest",
          when = {
            {
              any = {
                { widget = { "tai bwo wannai trio" } },
                {
                  all = {
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
              },
              once = true,
            },
          },
        },
        { text = "Open your quest journal to sync your current state.", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToTimfrakuEnd",
          when = {
            { box = { 2778, 3084, 2786, 3090, 1 } },
          },
        },
        { id = "goToTimfrakuLadderEnd", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToTimfrakuEnd",
          when = {
            { box = { 2778, 3084, 2786, 3090, 1 } },
          },
        },
        { id = "goToTimfrakuLadderEnd", when = {} },
      },
      trackerValue = 5,
    },
  },
  spec = "1.0",
}
