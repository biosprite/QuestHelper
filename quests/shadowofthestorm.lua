return {
  id = "shadow_of_the_storm",
  title = "Shadow Of The Storm",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "AGRITH_QUEST_VARP" },
  requirements = {
    quests = {
      { title = "The Golem" },
      { title = "Demon Slayer" },
    },
    skills = {
      { boostable = true, level = 30, skill = "Crafting" },
    },
  },
  itemsRequired = {
    { id = 2402, name = "Silverlight" },
    { name = "pieces of black clothing", quantity = 3 },
    { id = 2355, name = "Silver bar" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear + potions", quantity = -1 },
      { id = 995, name = "Coins or more for carpet rides", quantity = 400 },
      { id = 2566, name = "Al Kharid Teleport" },
    },
  },
  enemies = {
    { name = "Agrith-Naar (level 100)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "1 x 10,000 Experience Lamp (Any combat skill except Prayer)", "1 x Darklight" },
  },
  sections = {
    { steps = { "topStep" }, name = "Starting off" },
    {
      requirements = {
        { id = 2402, name = "Silverlight" },
        { name = "pieces of black clothing", quantity = 3 },
      },
      steps = {
        "talkToBadden",
        "pickMushroom",
        "dyeSilverlight",
        "goIntoRuin",
        "pickUpStrangeImplement",
        "talkToEvilDave",
        "talkToDenath",
        "talkToJennifer",
        "talkToMatthew",
      },
      name = "Infiltrate the cult",
    },
    {
      requirements = {
        { id = 2355, name = "Silver bar" },
        { id = 6745, name = "Silverlight (dyed)" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      steps = {
        "smeltSigil",
        "talkToGolem",
        "pwSearchKilns",
        "readBook",
        "talkToMatthewAfterBook",
        "standInCircle",
        "readIncantation",
      },
      name = "Uncovering the truth",
    },
    {
      requirements = {
        { id = 6745, name = "Silverlight (dyed)" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      steps = {
        "pickUpSigil",
        "leavePortal",
        "pickUpSigil2",
        "tellDaveToReturn",
        "talkToBaddenAfterRitual",
        "talkToReenAfterRitual",
        "talkToTheGolemAfterRitual",
        "useImplementOnGolem",
        "talkToGolemAfterReprogramming",
        "talkToMatthewToStartFight",
        "standInCircleAgain",
        "pwIncantRitual",
        "killDemon",
        "unequipDarklight",
      },
      name = "Defeating Agrith-Naar",
    },
  },
  shared = {
    pwSearchKilns = {
      rules = {
        {
          highlights = {
            { coords = { 3479, 3083, 0 }, kind = "object", name = "AGRITH_KILN_2" },
          },
          text = "",
          when = {
            { eq = 1, varbit = "AGRITH_KILN" },
          },
        },
        {
          highlights = {
            { coords = { 3473, 3093, 0 }, kind = "object", name = "AGRITH_KILN_3" },
          },
          text = "",
          when = {
            { eq = 2, varbit = "AGRITH_KILN" },
          },
        },
        {
          highlights = {
            { coords = { 3501, 3085, 0 }, kind = "object", name = "AGRITH_KILN_4" },
          },
          text = "",
          when = {
            { eq = 3, varbit = "AGRITH_KILN" },
          },
        },
        {
          highlights = {
            { coords = { 3468, 3124, 0 }, kind = "object", name = "AGRITH_KILN_1" },
          },
          text = "",
          when = {},
        },
      },
      text = "Search the kilns in Uzer until you find a book.",
    },
  },
  stepDefs = {
    dyeSilverlight = {
      id = "dyeSilverlight",
      requires = {
        { id = 2402, name = "Silverlight" },
        { id = 4620, name = "Black mushroom" },
      },
      text = "Use the black mushrooms on Silverlight.",
    },
    enterPortal = {
      id = "enterPortal",
      highlights = {
        { coords = { 2722, 4913, 0 }, kind = "object", name = "GOLEM_PORTAL" },
      },
      text = "Enter the portal.",
    },
    enterPortalAfterBook = {
      id = "enterPortalAfterBook",
      highlights = {
        { coords = { 2722, 4913, 0 }, kind = "object", name = "GOLEM_PORTAL" },
      },
      requires = {
        { id = 6749, name = "Demonic tome" },
        { id = 6748, name = "Demonic sigil" },
      },
      text = "Enter the portal.",
    },
    enterPortalAfterRecruiting = {
      id = "enterPortalAfterRecruiting",
      highlights = {
        { coords = { 2722, 4913, 0 }, kind = "object", name = "GOLEM_PORTAL" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { id = 6748, name = "Demonic sigil" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      text = "Enter the portal.",
    },
    enterPortalForFight = {
      id = "enterPortalForFight",
      highlights = {
        { coords = { 2722, 4913, 0 }, kind = "object", name = "GOLEM_PORTAL" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      text = "Enter the portal to finish fighting Agrith-Naar.",
    },
    enterPortalForRitual = {
      id = "enterPortalForRitual",
      highlights = {
        { coords = { 2722, 4913, 0 }, kind = "object", name = "GOLEM_PORTAL" },
      },
      text = "Enter the portal.",
    },
    enterRuinAfterBook = {
      id = "enterRuinAfterBook",
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { id = 6749, name = "Demonic tome" },
        { id = 6748, name = "Demonic sigil" },
      },
      text = "Enter the Uzer ruins.",
    },
    enterRuinAfterRecruiting = {
      id = "enterRuinAfterRecruiting",
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { id = 6748, name = "Demonic sigil" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      text = "Enter the Uzer ruins.",
    },
    enterRuinForDave = {
      id = "enterRuinForDave",
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP" },
      },
      text = "Talk to Evil Dave in the Uzer ruins.",
    },
    enterRuinForFight = {
      id = "enterRuinForFight",
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      text = "Enter the Uzer ruins to finish fighting Agrith-Naar.",
    },
    enterRuinForRitual = {
      id = "enterRuinForRitual",
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP" },
      },
      requires = {
        { id = 6748, name = "Demonic sigil" },
        { id = 6745, name = "Silverlight (dyed)" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      text = "Enter the Uzer ruins.",
    },
    enterRuinNoDark = {
      id = "enterRuinNoDark",
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP" },
      },
      text = "Enter the Uzer ruins.",
    },
    goIntoRuin = {
      id = "goIntoRuin",
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { name = "pieces of black clothing", quantity = 3 },
      },
      text = "Enter the Uzer ruins.",
    },
    goUpToBadden = {
      id = "goUpToBadden",
      highlights = {
        { coords = { 2722, 4885, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_BASE" },
      },
      text = "Leave the ruins.",
    },
    killDemon = {
      id = "killDemon",
      highlights = {
        { kind = "npc", name = "AGRITH_NAAR" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      substeps = {
        { id = "enterRuinForFight" },
        { id = "enterPortalForFight" },
      },
      text = "Kill Agrith-Naar. You can hurt him with any weapon, BUT YOU MUST DEAL THE FINAL BLOW WITH SILVERLIGHT.",
    },
    leavePortal = {
      id = "leavePortal",
      highlights = {
        { coords = { 2720, 4883, 2 }, kind = "object", name = "AGRITH_PORTAL_CLOSING" },
      },
      text = "Leave the throne room.",
    },
    pickMushroom = {
      id = "pickMushroom",
      highlights = {
        { coords = { 3495, 3088, 0 }, kind = "object", name = "GOLEM_BLACK_MUSHROOMS" },
      },
      text = "Pick up some black mushrooms.",
    },
    pickUpImplementAfterRitual = {
      id = "pickUpImplementAfterRitual",
      highlights = {
        { coords = { 2713, 4913, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4619, name = "Strange implement" },
      },
      text = "Pick up the strange implement in the north west corner of the ruin.",
    },
    pickUpSigil = {
      id = "pickUpSigil",
      requires = {
        { id = 6748, name = "Demonic sigil" },
      },
      text = "Pick up the demonic sigil from the circle.",
    },
    pickUpSigil2 = {
      id = "pickUpSigil2",
      requires = {
        { id = 6748, name = "Demonic sigil" },
      },
      text = "Pick up the demonic sigil Tanya dropped.",
    },
    pickUpStrangeImplement = {
      id = "pickUpStrangeImplement",
      highlights = {
        { coords = { 2713, 4913, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4619, name = "Strange implement" },
      },
      text = "Pick up the strange implement in the north west corner of the ruin.",
    },
    pwIncantRitual = {
      id = "pwIncantRitual",
      requires = {
        { id = 6748, name = "Demonic sigil" },
      },
      text = "Click the demonic sigil and read the incantation.",
    },
    readBook = {
      id = "readBook",
      requires = {
        { id = 6749, name = "Demonic tome" },
      },
      text = "Read the book.",
    },
    readIncantation = {
      id = "readIncantation",
      requires = {
        { id = 6748, name = "Demonic sigil" },
      },
      text = "Click the demonic sigil and read the incantation.",
    },
    smeltSigil = {
      id = "smeltSigil",
      requires = {
        { id = 2355, name = "Silver bar" },
        { id = 6747, name = "Demonic sigil mould" },
      },
      text = "Travel to any furnace with the sigil mould and silver bar and smelt a sigil.",
    },
    standInCircle = {
      id = "standInCircle",
      highlights = {
        { coords = { 2718, 4902, 2 }, kind = "tile" },
      },
      requires = {
        { id = 6748, name = "Demonic sigil" },
      },
      substeps = {
        { id = "enterRuinForRitual" },
        { id = "enterPortalForRitual" },
      },
      text = "Stand in the correct spot in the circle.",
    },
    standInCircleAgain = {
      id = "standInCircleAgain",
      highlights = {
        { coords = { 2720, 4903, 2 }, kind = "tile" },
      },
      requires = {
        { id = 6748, name = "Demonic sigil" },
      },
      text = "Stand in the correct spot in the circle.",
    },
    talkToBadden = {
      id = "talkToBadden",
      dialog = { "Uzer", "Reen sent me.", "So what do you want me to do?", "How can I do that?" },
      highlights = {
        { coords = { 3490, 3090, 0 }, kind = "npc", name = "AGRITH_BADDEN" },
      },
      requires = {
        { id = 2402, name = "Silverlight" },
        { name = "pieces of black clothing", quantity = 3 },
      },
      text = "Talk to Father Badden in Uzer.",
    },
    talkToBaddenAfterRitual = {
      id = "talkToBaddenAfterRitual",
      highlights = {
        { coords = { 3490, 3090, 0 }, kind = "npc", name = "AGRITH_BADDEN" },
      },
      requires = {
        { id = 6748, name = "Demonic sigil", quantity = 2 },
      },
      substeps = {
        { id = "goUpToBadden" },
        { id = "pickUpImplementAfterRitual" },
      },
      text = "Talk to Father Badden in Uzer.",
    },
    talkToDenath = {
      id = "talkToDenath",
      dialog = { "What do I have to do?" },
      highlights = {
        { coords = { 2720, 4912, 2 }, kind = "npc", name = "AGRITH_DENATH" },
      },
      substeps = {
        { id = "enterRuinNoDark" },
        { id = "enterPortal" },
      },
      text = "Talk to Denath next to the throne.",
    },
    talkToEvilDave = {
      id = "talkToEvilDave",
      dialog = { "I want to join your group.", "I'm evil!" },
      highlights = {
        { coords = { 2721, 4911, 0 }, kind = "npc", name = "AGRITH_DAVE" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { name = "pieces of black clothing", quantity = 3 },
      },
      text = "Talk to Evil Dave with the dyed Silverlight and 3 dark clothing items equipped.",
    },
    talkToGolem = {
      id = "talkToGolem",
      dialog = { "Uzer", "Did you see anything happen last night?" },
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_FIXED_GOLEM" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { id = 6748, name = "Demonic sigil" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      text = "Talk to the Golem in Uzer.",
    },
    talkToGolemAfterReprogramming = {
      id = "talkToGolemAfterReprogramming",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_FIXED_GOLEM" },
      },
      requires = {
        { id = 6748, name = "Demonic sigil", quantity = 2 },
      },
      text = "Talk to the Golem again.",
    },
    talkToJennifer = {
      id = "talkToJennifer",
      dialog = { "Do you have the demonic sigil mould?" },
      highlights = {
        { coords = { 2723, 4901, 2 }, kind = "npc", name = "AGRITH_JENNIFER" },
      },
      text = "Talk to Jennifer.",
    },
    talkToMatthew = {
      id = "talkToMatthew",
      dialog = { "Do you know what happened to Josef?" },
      highlights = {
        { coords = { 2727, 4897, 2 }, kind = "npc", name = "AGRITH_MATTHEW" },
      },
      text = "Talk to Matthew.",
    },
    talkToMatthewAfterBook = {
      id = "talkToMatthewAfterBook",
      highlights = {
        { coords = { 2727, 4897, 2 }, kind = "npc", name = "AGRITH_MATTHEW" },
      },
      requires = {
        { id = 6749, name = "Demonic tome" },
      },
      substeps = {
        { id = "enterRuinAfterBook" },
        { id = "enterPortalAfterBook" },
      },
      text = "Bring the book to Matthew in the Demon Throne Room. Afterwards Denath should start the ritual. If he doesn't, leave and re-enter the throne room and talk to Matthew again.",
    },
    talkToMatthewToStartFight = {
      id = "talkToMatthewToStartFight",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2727, 4897, 2 }, kind = "npc", name = "AGRITH_MATTHEW" },
      },
      requires = {
        { id = 6745, name = "Silverlight (dyed)" },
        { id = 6748, name = "Demonic sigil" },
        { id = -1, name = "Combat gear + potions", quantity = -1 },
      },
      substeps = {
        { id = "enterRuinAfterRecruiting" },
        { id = "enterPortalAfterRecruiting" },
      },
      text = "Talk to Matthew in the throne room.",
    },
    talkToReenAfterRitual = {
      id = "talkToReenAfterRitual",
      dialog = { "Oh, don't be so simple-minded!" },
      highlights = {
        { coords = { 3490, 3090, 0 }, kind = "npc", name = "AGRITH_REEN" },
      },
      requires = {
        { id = 6748, name = "Demonic sigil", quantity = 2 },
      },
      text = "Talk to Father Reen in Uzer.",
    },
    talkToTheGolemAfterRitual = {
      id = "talkToTheGolemAfterRitual",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_FIXED_GOLEM" },
      },
      requires = {
        { id = 4619, name = "Strange implement" },
      },
      text = "Talk to the Golem in Uzer.",
    },
    tellDaveToReturn = {
      id = "tellDaveToReturn",
      dialog = { "You've got to get back to the throne room!" },
      highlights = {
        { coords = { 2721, 4900, 0 }, kind = "npc", name = "AGRITH_DAVE" },
      },
      substeps = {
        { id = "enterRuinForDave" },
      },
      text = "Talk to Evil Dave.",
    },
    topStep = {
      id = "topStep",
      dialog = { "That's me!", "Yes." },
      highlights = {
        { coords = { 3270, 3159, 0 }, kind = "npc", name = "AGRITH_REEN" },
      },
      text = "Talk to Father Reen outside Al Kharid bank.",
    },
    unequipDarklight = { id = "unequipDarklight", text = "Unequip Darklight to complete the quest!" },
    useImplementOnGolem = {
      id = "useImplementOnGolem",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_FIXED_GOLEM" },
        { id = 4619, kind = "item" },
      },
      requires = {
        { id = 4619, name = "Strange implement" },
      },
      text = "Use the strange implement on the Golem in Uzer.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToBadden", trackerValue = 10 },
    {
      rules = {
        {
          id = "talkToEvilDave",
          when = {
            {
              all = {
                { has = 6745 },
                { has = 4619 },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "pickUpStrangeImplement",
          when = {
            {
              all = {
                { has = 6745 },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "goIntoRuin",
          when = {
            { has = 6745 },
          },
        },
        {
          id = "dyeSilverlight",
          when = {
            { has = 4620 },
          },
        },
        { id = "pickMushroom", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToDenath",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        {
          id = "enterPortal",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuinNoDark", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToMatthewAfterBook",
          when = {
            {
              all = {
                { has = 6749 },
                { has = 6748 },
                { box = { 2709, 4879, 2731, 4919, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalAfterBook",
          when = {
            {
              all = {
                { has = 6749 },
                { has = 6748 },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "enterRuinAfterBook",
          when = {
            {
              all = {
                { has = 6749 },
                { has = 6748 },
              },
            },
          },
        },
        {
          ["goto"] = "pwSearchKilns",
          when = {
            {
              all = {
                { gte = 60, varbit = "AGRITH_QUEST" },
                { has = 6748 },
              },
            },
          },
        },
        {
          id = "talkToGolem",
          when = {
            {
              all = {
                { gte = 50, varbit = "AGRITH_QUEST" },
                { has = 6748 },
              },
            },
          },
        },
        {
          id = "smeltSigil",
          when = {
            {
              all = {
                { gte = 50, varbit = "AGRITH_QUEST" },
                { has = 6747 },
              },
            },
          },
        },
        {
          id = "talkToMatthew",
          when = {
            {
              all = {
                { box = { 2709, 4879, 2731, 4919, 2 } },
                { has = 6747 },
              },
            },
          },
        },
        {
          id = "talkToJennifer",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        {
          id = "enterPortal",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuinNoDark", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "talkToMatthewAfterBook",
          when = {
            {
              all = {
                { has = 6749 },
                { has = 6748 },
                { box = { 2709, 4879, 2731, 4919, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalAfterBook",
          when = {
            {
              all = {
                { has = 6749 },
                { has = 6748 },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "enterRuinAfterBook",
          when = {
            {
              all = {
                { has = 6749 },
                { has = 6748 },
              },
            },
          },
        },
        {
          ["goto"] = "pwSearchKilns",
          when = {
            {
              all = {
                { gte = 60, varbit = "AGRITH_QUEST" },
                { has = 6748 },
              },
            },
          },
        },
        {
          id = "talkToGolem",
          when = {
            {
              all = {
                { gte = 50, varbit = "AGRITH_QUEST" },
                { has = 6748 },
              },
            },
          },
        },
        {
          id = "smeltSigil",
          when = {
            {
              all = {
                { gte = 50, varbit = "AGRITH_QUEST" },
                { has = 6747 },
              },
            },
          },
        },
        {
          id = "talkToMatthew",
          when = {
            {
              all = {
                { box = { 2709, 4879, 2731, 4919, 2 } },
                { has = 6747 },
              },
            },
          },
        },
        {
          id = "talkToJennifer",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        {
          id = "enterPortal",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuinNoDark", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "talkToMatthewAfterBook",
          when = {
            {
              all = {
                { has = 6749 },
                { has = 6748 },
                { box = { 2709, 4879, 2731, 4919, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalAfterBook",
          when = {
            {
              all = {
                { has = 6749 },
                { has = 6748 },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "enterRuinAfterBook",
          when = {
            {
              all = {
                { has = 6749 },
                { has = 6748 },
              },
            },
          },
        },
        {
          ["goto"] = "pwSearchKilns",
          when = {
            {
              all = {
                { gte = 60, varbit = "AGRITH_QUEST" },
                { has = 6748 },
              },
            },
          },
        },
        {
          id = "talkToGolem",
          when = {
            {
              all = {
                { gte = 50, varbit = "AGRITH_QUEST" },
                { has = 6748 },
              },
            },
          },
        },
        {
          id = "smeltSigil",
          when = {
            {
              all = {
                { gte = 50, varbit = "AGRITH_QUEST" },
                { has = 6747 },
              },
            },
          },
        },
        {
          id = "talkToMatthew",
          when = {
            {
              all = {
                { box = { 2709, 4879, 2731, 4919, 2 } },
                { has = 6747 },
              },
            },
          },
        },
        {
          id = "talkToJennifer",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        {
          id = "enterPortal",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuinNoDark", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "talkToMatthewAfterBook",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        {
          id = "enterPortalForRitual",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuinForRitual", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "readIncantation",
          when = {
            { box = { 2718, 4902, 2718, 4902, 2 } },
          },
        },
        {
          id = "standInCircle",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        {
          id = "enterPortalForRitual",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuinForRitual", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "pickUpSigil",
          when = {
            { npc = 6748 },
          },
        },
        {
          id = "talkToMatthewToStartFight",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 3, varbit = "AGRITH_CONVINCED_GOLEM" },
                { box = { 2709, 4879, 2731, 4919, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalAfterRecruiting",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 3, varbit = "AGRITH_CONVINCED_GOLEM" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "enterRuinAfterRecruiting",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 3, varbit = "AGRITH_CONVINCED_GOLEM" },
              },
            },
          },
        },
        {
          id = "talkToGolemAfterReprogramming",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 2, varbit = "AGRITH_CONVINCED_GOLEM" },
              },
            },
          },
        },
        {
          id = "useImplementOnGolem",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 1, varbit = "AGRITH_CONVINCED_GOLEM" },
              },
            },
          },
        },
        {
          id = "talkToTheGolemAfterRitual",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
              },
            },
          },
        },
        {
          id = "talkToReenAfterRitual",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
              },
            },
          },
        },
        {
          id = "goUpToBadden",
          when = {
            {
              all = {
                { has = 4619 },
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "pickUpImplementAfterRitual",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "talkToBaddenAfterRitual",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
              },
            },
          },
        },
        {
          id = "tellDaveToReturn",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        {
          id = "leavePortal",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        { id = "enterRuinForDave", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "pickUpSigil",
          when = {
            { npc = 6748 },
          },
        },
        {
          id = "talkToMatthewToStartFight",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 3, varbit = "AGRITH_CONVINCED_GOLEM" },
                { box = { 2709, 4879, 2731, 4919, 2 } },
              },
            },
          },
        },
        {
          id = "enterPortalAfterRecruiting",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 3, varbit = "AGRITH_CONVINCED_GOLEM" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "enterRuinAfterRecruiting",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 3, varbit = "AGRITH_CONVINCED_GOLEM" },
              },
            },
          },
        },
        {
          id = "talkToGolemAfterReprogramming",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 2, varbit = "AGRITH_CONVINCED_GOLEM" },
              },
            },
          },
        },
        {
          id = "useImplementOnGolem",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
                { gte = 1, varbit = "AGRITH_CONVINCED_GOLEM" },
              },
            },
          },
        },
        {
          id = "talkToTheGolemAfterRitual",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
                { gte = 2, varbit = "AGRITH_REEN_UZER" },
              },
            },
          },
        },
        {
          id = "talkToReenAfterRitual",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { gte = 2, varbit = "AGRITH_BADDEN_UZER" },
              },
            },
          },
        },
        {
          id = "goUpToBadden",
          when = {
            {
              all = {
                { has = 4619 },
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "pickUpImplementAfterRitual",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "talkToBaddenAfterRitual",
          when = {
            {
              all = {
                { gte = 2, varbit = "AGRITH_CONVINCED_DAVE" },
              },
            },
          },
        },
        {
          id = "tellDaveToReturn",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        {
          id = "leavePortal",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        { id = "enterRuinForDave", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "pwIncantRitual",
          when = {
            { box = { 2720, 4903, 2720, 4903, 2 } },
          },
        },
        {
          id = "standInCircleAgain",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        {
          id = "enterPortalAfterRecruiting",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuinAfterRecruiting", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "killDemon",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        {
          id = "enterPortalForFight",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuinForFight", when = {} },
      },
      trackerValue = 120,
    },
    { id = "unequipDarklight", trackerValue = 124 },
  },
  spec = "1.0",
}
