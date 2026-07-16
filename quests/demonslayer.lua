return {
  id = "demon_slayer",
  title = "Demon Slayer",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DEMONSTART" },
  itemsRequired = {
    { id = 995, name = "Coin" },
    { id = 526, name = "Bones (UNNOTED)", quantity = 25 },
    { id = 1929, name = "Bucket of water" },
    { id = -1, name = "Armour", quantity = -1 },
    { name = "Food", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 14753, name = "Varrock teleport" },
      { name = "Teleport to the Wizards' Tower" },
    },
  },
  enemies = {
    { name = "Delrith (level 27)" },
  },
  rewards = { questPoints = 0, experience = {}, other = { "3 Quest Points", "1 x Silverlight" } },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coin" },
        { id = 1929, name = "Bucket of water" },
      },
      steps = { "talkToAris", "talkToPrysin" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 1929, name = "Bucket of water" },
      },
      steps = { "talkToRovin" },
      name = "Get Rovin's key",
    },
    {
      steps = { "useFilledBucketOnDrain", "goDownManhole", "pickupSecondKey" },
      name = "Get Prysin's key",
    },
    {
      requirements = {
        { id = 526, name = "Bones (UNNOTED)", quantity = 25 },
      },
      steps = { "talkToTraiborn" },
      name = "Get Traiborn's key",
    },
    {
      requirements = {
        { name = "Silverlight key" },
        { name = "Silverlight key" },
        { name = "Silverlight key" },
        { id = -1, name = "Armour", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      steps = { "returnToPrysin", "killDelrithStep" },
      name = "Kill Delrith",
    },
  },
  shared = {
    getFirstKey = {
      rules = {
        {
          id = "talkToRovin",
          when = {
            { box = { 3200, 3494, 3206, 3500, 2 } },
          },
        },
        {
          id = "goUpToRovin2",
          when = {
            { box = { 3200, 3490, 3206, 3500, 1 } },
          },
        },
        { id = "goUpToRovin", when = {} },
      },
    },
    getSecondKey = {
      rules = {
        {
          id = "pickupSecondKey",
          when = {
            {
              all = {
                { eq = 1, varbit = "DELRITH_DRAIN_KEY" },
                { box = { 3151, 9855, 3290, 9919, 0 } },
              },
            },
          },
        },
        {
          id = "goDownManhole",
          when = {
            { eq = 1, varbit = "DELRITH_DRAIN_KEY" },
          },
        },
        {
          id = "goDownstairsFromRovin2",
          when = {
            { box = { 3200, 3490, 3206, 3500, 1 } },
          },
        },
        {
          id = "goDownstairsFromRovin",
          when = {
            { box = { 3200, 3494, 3206, 3500, 2 } },
          },
        },
        {
          id = "goDownFromBucket",
          when = {
            {
              all = {
                { box = { 3207, 3487, 3225, 3497, 1 } },
                {
                  any = {
                    { has = 1925 },
                    { has = 1929 },
                  },
                },
              },
            },
          },
        },
        {
          id = "useFilledBucketOnDrain",
          when = {
            { has = 1929 },
          },
        },
        {
          id = "fillBucket",
          when = {
            { has = 1925 },
          },
        },
        {
          id = "pickupBucket",
          when = {
            { box = { 3207, 3487, 3225, 3497, 1 } },
          },
        },
        { id = "goUpToBucket", when = {} },
      },
    },
    getThirdKey = {
      rules = {
        {
          id = "talkToTraiborn",
          when = {
            { box = { 3102, 3154, 3114, 3165, 1 } },
          },
        },
        {
          id = "goUpManhole",
          when = {
            { box = { 3151, 9855, 3290, 9919, 0 } },
          },
        },
        { id = "goUpstairsWizard", when = {} },
      },
    },
    goAndKillDelrith = {
      rules = {
        {
          ["goto"] = "killDelrith",
          when = {
            { has = 2402 },
          },
        },
        { id = "getSilverlightBack", when = {} },
      },
    },
    killDelrith = {
      rules = {
        { id = "killDelrithStep", when = {} },
      },
    },
  },
  stepDefs = {
    fillBucket = {
      id = "fillBucket",
      highlights = {
        { coords = { 3224, 3495, 0 }, kind = "object", name = "FAI_VARROCK_POSH_SINK" },
        { id = 1925, kind = "item" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Use the bucket on the sink.",
    },
    getSilverlightBack = {
      id = "getSilverlightBack",
      highlights = {
        { coords = { 3203, 3472, 0 }, kind = "npc", name = "SIR_PRYSIN" },
      },
      text = "Get Silverlight back from Sir Prysin in the south west of Varrock Castle.",
    },
    goDownFromBucket = {
      id = "goDownFromBucket",
      highlights = {
        { coords = { 3219, 3497, 1 }, kind = "object", name = "VARROCK_SPIRALSTAIRSTOP" },
      },
      text = "Go back down to the kitchen.",
    },
    goDownManhole = {
      id = "goDownManhole",
      highlights = {
        { coords = { 3237, 3458, 0 }, kind = "object", name = "MANHOLEOPEN" },
        { kind = "object", name = "MANHOLECLOSED" },
      },
      text = "Go down into Varrock Sewer via the Manhole south east of Varrock Castle.",
    },
    goDownstairsFromRovin = {
      id = "goDownstairsFromRovin",
      highlights = {
        { coords = { 3203, 3498, 2 }, kind = "object", name = "VARROCK_SPIRALSTAIRSTOP" },
      },
      text = "Go to the Varrock Castle kitchen.",
    },
    goDownstairsFromRovin2 = {
      id = "goDownstairsFromRovin2",
      highlights = {
        { coords = { 3203, 3498, 1 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_MIDDLE_TALLER" },
      },
      text = "Go to the Varrock Castle kitchen.",
    },
    goUpManhole = {
      id = "goUpManhole",
      highlights = {
        { coords = { 3237, 9858, 0 }, kind = "object", name = "FAI_VARROCK_MANHOLE_LADDER" },
      },
      requires = {
        { id = 526, name = "Bones (UNNOTED)", quantity = 25 },
      },
      text = "Bring Wizard Traiborn 25 bones in the Wizards' Tower.",
    },
    goUpToBucket = {
      id = "goUpToBucket",
      highlights = {
        { coords = { 3219, 3497, 0 }, kind = "object", name = "VARROCK_SPIRALSTAIRS" },
      },
      text = "Get a bucket from above the Varrock Castle kitchen.",
    },
    goUpToRovin = {
      id = "goUpToRovin",
      highlights = {
        { coords = { 3203, 3498, 0 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_TALLER" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    goUpToRovin2 = {
      id = "goUpToRovin2",
      dialog = { "Climb up" },
      highlights = {
        { coords = { 3203, 3498, 1 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_MIDDLE_TALLER" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    goUpstairsWizard = {
      id = "goUpstairsWizard",
      highlights = {
        { coords = { 3104, 3160, 0 }, kind = "object", name = "FAI_WIZTOWER_SPIRALSTAIRS" },
      },
      requires = {
        { id = 526, name = "Bones (UNNOTED)", quantity = 25 },
      },
      text = "Bring Wizard Traiborn 25 bones in the Wizards' Tower.",
    },
    killDelrithStep = {
      id = "killDelrithStep",
      highlights = {
        { coords = { 3227, 3370, 0 }, kind = "tile" },
      },
      requires = {
        { id = 2402, name = "Silverlight" },
        { id = -1, name = "Armour", quantity = -1 },
      },
      text = "Fight Delrith (level 27) using Silverlight in the Zamorakian Crypt below the Zamorak temple, south of Aubury's Rune Shop.",
    },
    pickupBucket = {
      id = "pickupBucket",
      highlights = {
        { coords = { 3221, 3497, 1 }, kind = "tile" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Pick up the bucket nearby.",
    },
    pickupSecondKey = {
      id = "pickupSecondKey",
      highlights = {
        { coords = { 3225, 9897, 0 }, kind = "object", name = "QIP_DS_SEWER_KEY" },
      },
      text = "Pick up the Rusty Key north of the Sewer entrance.",
    },
    returnToPrysin = {
      id = "returnToPrysin",
      highlights = {
        { coords = { 3203, 3472, 0 }, kind = "npc", name = "SIR_PRYSIN" },
      },
      requires = {
        { name = "Silverlight key" },
        { name = "Silverlight key" },
        { name = "Silverlight key" },
      },
      substeps = {
        { id = "getSilverlightBack" },
      },
      text = "Return to Sir Prysin in the south west of Varrock Castle.",
    },
    talkToAris = {
      id = "talkToAris",
      dialog = {
        "The Demon Slayer Quest",
        "Yes.",
        "Ok, here you go.",
        "Okay, where is he? I'll kill him for you!",
        "So how did Wally kill Delrith?",
      },
      highlights = {
        { coords = { 3204, 3424, 0 }, kind = "tile" },
      },
      requires = {
        { id = 995, name = "Coin" },
      },
      text = "Talk to Gideon Bede inside the church in north-east Varrock.",
    },
    talkToPrysin = {
      id = "talkToPrysin",
      dialog = {
        "Aris said I should come and talk to you.",
        "I need to find Silverlight.",
        "He's back and unfortunately I've got to deal with him.",
        "So give me the keys!",
        "Can you give me your key?",
      },
      highlights = {
        { coords = { 3203, 3472, 0 }, kind = "npc", name = "SIR_PRYSIN" },
      },
      text = "Talk to Sir Prysin in the south west corner of Varrock Castle.",
    },
    talkToRovin = {
      id = "talkToRovin",
      dialog = {
        "Yes I know, but this is important.",
        "There's a demon who wants to invade this city.",
        "Yes, very.",
        "It's not them who are going to fight the demon, it's me.",
        "Sir Prysin said you would give me the key.",
        "Why did he give you one of the keys then?",
      },
      highlights = {
        { coords = { 3205, 3498, 2 }, kind = "npc", name = "CAPTAIN_ROVIN" },
      },
      substeps = {
        { id = "goUpToRovin" },
        { id = "goUpToRovin2" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    talkToTraiborn = {
      id = "talkToTraiborn",
      dialog = {
        "Talk about Demon Slayer.",
        "I need to get a key given to you by Sir Prysin.",
        "Well, have you got any keys knocking around?",
        "I'll get the bones for you.",
      },
      highlights = {
        { coords = { 3114, 3163, 1 }, kind = "npc", name = "TRAIBORN" },
      },
      requires = {
        { id = 526, name = "Bones (UNNOTED)", quantity = 25 },
      },
      substeps = {
        { id = "goUpManhole" },
        { id = "goUpstairsWizard" },
      },
      text = "Bring Wizard Traiborn 25 bones in the Wizards' Tower. You don't need to bring them all at once.",
    },
    useFilledBucketOnDrain = {
      id = "useFilledBucketOnDrain",
      highlights = {
        { coords = { 3225, 3496, 0 }, kind = "object", name = "QIP_DS_QUESTDRAIN_KEY" },
        { kind = "object", name = "QIP_DS_QUESTDRAIN_NOKEY" },
        { id = 1929, kind = "item" },
      },
      requires = {
        { id = 1929, name = "Bucket of water" },
      },
      substeps = {
        { id = "goDownstairsFromRovin" },
        { id = "goDownstairsFromRovin2" },
        { id = "goUpToBucket" },
        { id = "pickupBucket" },
        { id = "goDownFromBucket" },
        { id = "fillBucket" },
      },
      text = "Use the bucket of water on the drain outside the kitchen.",
    },
  },
  steps = {
    { id = "talkToAris", trackerValue = 0 },
    { id = "talkToPrysin", trackerValue = 1 },
    {
      rules = {
        {
          ["goto"] = "goAndKillDelrith",
          when = {
            { eq = 1, varbit = "DELRITH_SILVERLIGHT_CASE" },
          },
        },
        {
          id = "returnToPrysin",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getThirdKey",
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
          ["goto"] = "getSecondKey",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "getFirstKey", when = {} },
      },
      trackerValue = 2,
    },
  },
  spec = "1.0",
}
