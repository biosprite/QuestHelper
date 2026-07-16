return {
  id = "dream_mentor",
  title = "Dream Mentor",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DREAM_MAIN" },
  requirements = {
    other = {
      { text = "(CombatLevelRequirement — unsupported)" },
    },
    quests = {
      { title = "Lunar Diplomacy" },
      { title = "Eadgars Ruse" },
    },
  },
  itemsRequired = {
    { id = 9083, name = "Seal of passage" },
    { id = -1, name = "some type of food", quantity = 7 },
    { id = -1, name = "some other type of food", quantity = 7 },
    { id = -1, name = "a third type of food", quantity = 6 },
    { id = 3261, name = "Goutweed" },
    { id = 9075, name = "Astral rune" },
    { id = 2347, name = "Hammer" },
    { id = 233, name = "Pestle and mortar" },
    { id = 590, name = "Tinderbox" },
    { id = -1, name = "Combat gear", quantity = -1 },
  },
  recommended = {
    items = {
      { name = "Lunar isle teleport", quantity = 3 },
      { id = 48227, name = "Stamina potion" },
    },
  },
  enemies = {
    { name = "The Inadequacy (level 343)" },
    { name = "The Everlasting (level 223, safespottable)" },
    { name = "The Untouchable (level 274, safespottable)" },
    { name = "The Illusive (level 108, won't attack you)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "15000 Hitpoints XP",
      "10000 Magic XP",
      "1 x 15,000 Experience Lamp (Combat, No Prayer or Attack)",
      "7 New Lunar Spells",
      "Ability to bank without the Seal of Passage by talking to 'Birds-Eye-Jack'",
    },
  },
  sections = {
    {
      requirements = {
        { id = -1, name = "some type of food", quantity = 7 },
        { id = -1, name = "some other type of food", quantity = 7 },
        { id = -1, name = "a third type of food", quantity = 6 },
        { id = 9083, name = "Seal of passage" },
      },
      recommended = {
        { name = "Lunar isle teleport", quantity = 3 },
        { id = 48227, name = "Stamina potion" },
      },
      steps = {
        "goDownToCyrisus",
        "enterCyrisusCave",
        "talkToCyrisus",
        "feed4Food",
        "talkToCyrisus2",
        "feed4Food2",
        "talkToCyrisus3",
        "feed6Food",
        "talkToCyrisus4",
        "talkToJack",
        "giveCyrisusGear",
        "useFood3",
        "supportCyrisusToRecovery",
      },
      name = "Helping Cyrisus",
    },
    {
      requirements = {
        { id = 9083, name = "Seal of passage" },
        { id = 3261, name = "Goutweed" },
        { id = 9075, name = "Astral rune" },
        { id = 2347, name = "Hammer" },
        { id = 233, name = "Pestle and mortar" },
        { id = 590, name = "Tinderbox" },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = {
        "talkToOneiromancer",
        "fillVialWithWater",
        "addGoutweed",
        "useHammerOnAstralRune",
        "usePestleOnShards",
        "useGroundAstralOnVial",
        "lightBrazier",
        "talkToCyrisusForDream",
        "killInadaquacy",
        "killEverlasting",
        "killUntouchable",
        "killIllusive",
        "returnToOneiromancer",
      },
      name = "Defeating his fear",
    },
  },
  stepDefs = {
    addGoutweed = {
      id = "addGoutweed",
      requires = {
        { id = 11152, name = "Dream vial (water)" },
        { id = 3261, name = "Goutweed" },
      },
      text = "Add a goutweed to the dream vial.",
    },
    enterCyrisusCave = {
      id = "enterCyrisusCave",
      highlights = {
        { coords = { 2335, 10346, 2 }, kind = "object", name = "DREAM_CAVE_WALL_ENTRANCE" },
      },
      text = "Enter the cave entrance on the north wall.",
    },
    enterCyrisusCaveAgain = {
      id = "enterCyrisusCaveAgain",
      highlights = {
        { coords = { 2335, 10346, 2 }, kind = "object", name = "DREAM_CAVE_WALL_ENTRANCE" },
      },
      text = "Enter the cave entrance on the north wall.",
    },
    feed4Food = {
      id = "feed4Food",
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS_UNCONSCIOUS" },
      },
      requires = {
        {
          id = -1,
          name = "food: 1x some type of food, 1x some other type of food, 2x a third type of food",
          quantity = 4,
        },
      },
      text = "Feed the fallen man 4 food. You'll need to alternate between at least 3 different types of food.",
    },
    feed4Food2 = {
      id = "feed4Food2",
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS_BARELY_CONSCIOUS" },
      },
      requires = {
        {
          id = -1,
          name = "food: 1x some type of food, 1x some other type of food, 2x a third type of food",
          quantity = 4,
        },
      },
      text = "Feed the fallen man 4 food. You'll need to alternate between at least 3 different types of food.",
    },
    feed6Food = {
      id = "feed6Food",
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS_SITTING" },
      },
      requires = {
        {
          id = -1,
          name = "food: 2x some type of food, 2x some other type of food, 2x a third type of food",
          quantity = 6,
        },
      },
      text = "Feed Cyrisus 6 food. You'll need to alternate between at least 3 different types of food.",
    },
    fillVialWithWater = {
      id = "fillVialWithWater",
      highlights = {
        { coords = { 2091, 3922, 0 }, kind = "object", name = "LUNAR_MOONCLAN_SINK" },
        { id = 11151, kind = "item" },
      },
      requires = {
        { id = 11151, name = "Dream vial (empty)" },
      },
      text = "Fill the vial with water.",
    },
    giveCyrisusGear = {
      id = "giveCyrisusGear",
      dialog = { "Talk about the Armament" },
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS" },
      },
      requires = {
        { id = 11158, name = "Cyrisus's chest" },
      },
      substeps = {
        { id = "goBackDownToCyrisus" },
        { id = "enterCyrisusCaveAgain" },
      },
      text = "Give Cyrisus his equipment.",
    },
    goBackDownAfterGearing = {
      id = "goBackDownAfterGearing",
      highlights = {
        { coords = { 2142, 3944, 0 }, kind = "object", name = "LUNAR_MINE_SLANTY_LADDER_DOWN" },
      },
      requires = {
        {
          id = -1,
          name = "food: 2x some type of food, 2x some other type of food, 2x a third type of food",
          quantity = 6,
        },
      },
      text = "Enter the mine in the north east of Lunar Isle.",
    },
    goBackDownToCyrisus = {
      id = "goBackDownToCyrisus",
      highlights = {
        { coords = { 2142, 3944, 0 }, kind = "object", name = "LUNAR_MINE_SLANTY_LADDER_DOWN" },
      },
      requires = {
        { id = 11158, name = "Cyrisus's chest" },
        {
          id = -1,
          name = "food: 2x some type of food, 2x some other type of food, 2x a third type of food",
          quantity = 6,
        },
      },
      text = "Enter the mine in the north east of Lunar Isle.",
    },
    goDownToCyrisus = {
      id = "goDownToCyrisus",
      highlights = {
        { coords = { 2142, 3944, 0 }, kind = "object", name = "LUNAR_MINE_SLANTY_LADDER_DOWN" },
      },
      requires = {
        {
          id = -1,
          name = "food: 5x some type food, 5x some other type of food, 4x a third type of food",
          quantity = 14,
        },
      },
      text = "Enter the mine in the north east of Lunar Isle.",
    },
    goUpToSurface = {
      id = "goUpToSurface",
      highlights = {
        { coords = { 2330, 10353, 2 }, kind = "object", name = "LUNAR_MINE_SLANTY_LADDER_UP" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to 'Bird's-Eye' Jack in the Lunar Isle bank.",
    },
    killEverlasting = {
      id = "killEverlasting",
      highlights = {
        { coords = { 1824, 5150, 2 }, kind = "npc", name = "DREAM_EVERLASTING" },
      },
      text = "Kill The Everlasting. You can safe spot it by the entry book.",
    },
    killIllusive = {
      id = "killIllusive",
      highlights = {
        { coords = { 1824, 5150, 2 }, kind = "npc", name = "DREAM_ILLUSIVE" },
      },
      text = "Kill The Illusive.",
    },
    killInadaquacy = {
      id = "killInadaquacy",
      highlights = {
        { coords = { 1824, 5150, 2 }, kind = "npc", name = "DREAM_INADEQUACY" },
      },
      text = "Kill The Inadequacy.",
    },
    killUntouchable = {
      id = "killUntouchable",
      highlights = {
        { coords = { 1824, 5150, 2 }, kind = "npc", name = "DREAM_UNTOUCHABLE" },
      },
      text = "Kill The Untouchable. You can safe spot it by the entry book.",
    },
    leaveCave = {
      id = "leaveCave",
      highlights = {
        { coords = { 12437, 2955, 0 }, kind = "object", name = "DREAM_CAVE_WALL_ENTRANCE" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to 'Bird's-Eye' Jack in the Lunar Isle bank.",
    },
    lightBrazier = {
      id = "lightBrazier",
      highlights = {
        { coords = { 2073, 3912, 0 }, kind = "object", name = "LUNAR_MOONCLAN_BRAZIER_MULTI" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
        { id = 590, name = "Tinderbox" },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Equip your combat equipment, food, and light the Brazier in the west of Lunar Isle's town. The upcoming fight is hard, and you can only leave via the lecturn in the arena and cannot pray. Magic attacks are extremely effective for the fight.",
    },
    returnToOneiromancer = {
      id = "returnToOneiromancer",
      dialog = { "Cyrisus." },
      highlights = {
        { coords = { 2151, 3867, 0 }, kind = "npc", name = "LUNAR_ONEIROMANCER" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to the Oneiromancer to finish the quest!",
    },
    selectEquipment = { id = "selectEquipment", text = "Take the marked items out of the bank." },
    supportCyrisusToRecovery = {
      id = "supportCyrisusToRecovery",
      dialog = {
        "You're looking better now.",
        "Well, you look and sound more lively.",
        "Are you looking forward to getting out?",
        "That's the spirit!",
        "You seem like a nice guy.",
        "Just being honest.",
        "When we get out of here I'll buy you a drink!",
        "Whatever and wherever you want - my treat.",
        "I'm very impressed you managed to get into this cave.",
        "I would have given up personally.",
        "You'll survive this easily.",
        "Think of all the places you can visit when you get out!",
        "Just don't worry.",
        "Of course.",
        "What are you going to do when you get out of here?",
        "That's up to you. You could travel with me!",
        "It's a good thing you have me to look after you.",
        "Not that I'm bragging or anything.",
        "Not long now and you'll be back on your feet!",
        "On whether you mind me helping you further.",
        "You're sounding much better.",
        "If you need anything, just let me know.",
        "It's quite cosy in here.",
        "The perfect environment for getting back on your feet!",
        "You're very safe in this little cave.",
        "The suqah will never fit through that tunnel.",
        "Tell me a bit about yourself.",
        "Fishing!",
      },
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS" },
        { kind = "npc", name = "DREAM_CYRISUS_RANGER" },
        { kind = "npc", name = "DREAM_CYRISUS_MELEE" },
        { kind = "npc", name = "DREAM_CYRISUS_CASTER" },
      },
      substeps = {
        { id = "talkAfterHelping" },
      },
      text = "Talk to Cyrisus until he's fully recovered.",
    },
    talkAfterHelping = {
      id = "talkAfterHelping",
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS" },
        { kind = "npc", name = "DREAM_CYRISUS_RANGER" },
        { kind = "npc", name = "DREAM_CYRISUS_MELEE" },
        { kind = "npc", name = "DREAM_CYRISUS_CASTER" },
      },
      text = "Talk to Cyrisus.",
    },
    talkToCyrisus = {
      id = "talkToCyrisus",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS_UNCONSCIOUS" },
      },
      text = "Attempt to talk to the fallen man.",
    },
    talkToCyrisus2 = {
      id = "talkToCyrisus2",
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS_BARELY_CONSCIOUS" },
        { kind = "npc", name = "DREAM_CYRISUS_UNCONSCIOUS" },
      },
      text = "Talk to the fallen man.",
    },
    talkToCyrisus3 = {
      id = "talkToCyrisus3",
      dialog = {
        "You're looking better now.",
        "Well, you look and sound more lively.",
        "Are you looking forward to getting out?",
        "That's the spirit!",
        "You seem like a nice guy.",
        "Just being honest.",
        "When we get out of here I'll buy you a drink!",
        "Whatever and wherever you want - my treat.",
        "I'm very impressed you managed to get into this cave.",
        "I would have given up personally.",
        "You'll survive this easily.",
        "Think of all the places you can visit when you get out!",
        "Just don't worry.",
        "Of course.",
        "What are you going to do when you get out of here?",
        "That's up to you. You could travel with me!",
        "It's a good thing you have me to look after you.",
        "Not that I'm bragging or anything.",
        "Not long now and you'll be back on your feet!",
        "On whether you mind me helping you further.",
        "You're sounding much better.",
        "If you need anything, just let me know.",
        "It's quite cosy in here.",
        "The perfect environment for getting back on your feet!",
        "You're very safe in this little cave.",
        "The suqah will never fit through that tunnel.",
        "Tell me a bit about yourself.",
        "Fishing!",
      },
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS_BARELY_CONSCIOUS" },
        { kind = "npc", name = "DREAM_CYRISUS_SITTING" },
      },
      text = "Talk to the fallen man.",
    },
    talkToCyrisus4 = {
      id = "talkToCyrisus4",
      dialog = {
        "You're looking better now.",
        "Well, you look and sound more lively.",
        "Are you looking forward to getting out?",
        "That's the spirit!",
        "You seem like a nice guy.",
        "Just being honest.",
        "When we get out of here I'll buy you a drink!",
        "Whatever and wherever you want - my treat.",
        "I'm very impressed you managed to get into this cave.",
        "I would have given up personally.",
        "You'll survive this easily.",
        "Think of all the places you can visit when you get out!",
        "Just don't worry.",
        "Of course.",
        "What are you going to do when you get out of here?",
        "That's up to you. You could travel with me!",
        "It's a good thing you have me to look after you.",
        "Not that I'm bragging or anything.",
        "Not long now and you'll be back on your feet!",
        "On whether you mind me helping you further.",
        "You're sounding much better.",
        "If you need anything, just let me know.",
        "It's quite cosy in here.",
        "The perfect environment for getting back on your feet!",
        "You're very safe in this little cave.",
        "The suqah will never fit through that tunnel.",
        "Tell me a bit about yourself.",
        "Fishing!",
      },
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS_SITTING" },
        { kind = "npc", name = "DREAM_CYRISUS" },
      },
      text = "Talk to Cyrisus.",
    },
    talkToCyrisusForDream = {
      id = "talkToCyrisusForDream",
      dialog = { "Yes, let's go!" },
      highlights = {
        { coords = { 2075, 3912, 0 }, kind = "npc", name = "DREAM_CYRISUS" },
        { kind = "npc", name = "DREAM_CYRISUS_RANGER" },
        { kind = "npc", name = "DREAM_CYRISUS_MELEE" },
        { kind = "npc", name = "DREAM_CYRISUS_CASTER" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to Cyrisus to enter the dream.",
    },
    talkToJack = {
      id = "talkToJack",
      dialog = { "Cyrisus in the mine" },
      highlights = {
        { coords = { 2099, 3921, 0 }, kind = "npc", name = "DREAM_BIRDS_EYE_JACK" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      substeps = {
        { id = "leaveCave" },
        { id = "goUpToSurface" },
        { id = "selectEquipment" },
      },
      text = "Talk to 'Bird's-Eye' Jack in the Lunar Isle bank for Cyrisus's equipment.",
    },
    talkToOneiromancer = {
      id = "talkToOneiromancer",
      dialog = { "Cyrisus." },
      highlights = {
        { coords = { 2151, 3867, 0 }, kind = "npc", name = "LUNAR_ONEIROMANCER" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to the Oneiromancer in the south east of Lunar Isle.",
    },
    useFood3 = {
      id = "useFood3",
      highlights = {
        { coords = { 2346, 10360, 2 }, kind = "npc", name = "DREAM_CYRISUS" },
        { kind = "npc", name = "DREAM_CYRISUS_RANGER" },
        { kind = "npc", name = "DREAM_CYRISUS_MELEE" },
        { kind = "npc", name = "DREAM_CYRISUS_CASTER" },
      },
      requires = {
        {
          id = -1,
          name = "food: 2x some type of food, 2x some other type of food, 2x a third type of food",
          quantity = 6,
        },
      },
      substeps = {
        { id = "goBackDownAfterGearing" },
      },
      text = "Feed Cyrisus alternating types of food.",
    },
    useGroundAstralOnVial = {
      id = "useGroundAstralOnVial",
      requires = {
        { id = 11155, name = "Ground astral rune" },
        { id = 11153, name = "Dream vial (herb)" },
      },
      text = "Add the ground astral rune to the dream vial.",
    },
    useHammerOnAstralRune = {
      id = "useHammerOnAstralRune",
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 9075, name = "Astral rune" },
      },
      text = "Use an astral rune on an anvil.",
    },
    usePestleOnShards = {
      id = "usePestleOnShards",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 11156, name = "Astral rune shards" },
      },
      text = "Use a pestle and mortar on the astral rune shards.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToCyrisus",
          when = {
            { box = { 2337, 10356, 2350, 10363, 2 } },
          },
        },
        {
          id = "enterCyrisusCave",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "goDownToCyrisus", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToCyrisus",
          when = {
            { box = { 2337, 10356, 2350, 10363, 2 } },
          },
        },
        {
          id = "enterCyrisusCave",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "goDownToCyrisus", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "feed4Food",
          when = {
            { box = { 2337, 10356, 2350, 10363, 2 } },
          },
        },
        {
          id = "enterCyrisusCave",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "goDownToCyrisus", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToCyrisus2",
          when = {
            { box = { 2337, 10356, 2350, 10363, 2 } },
          },
        },
        {
          id = "enterCyrisusCave",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "goDownToCyrisus", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToCyrisus3",
          when = {
            {
              all = {
                { box = { 2337, 10356, 2350, 10363, 2 } },
                { gte = 40, varbit = "DREAM_HEALTH" },
              },
            },
          },
        },
        {
          id = "feed4Food2",
          when = {
            { box = { 2337, 10356, 2350, 10363, 2 } },
          },
        },
        {
          id = "enterCyrisusCave",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "goDownToCyrisus", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "talkToCyrisus3",
          when = {
            {
              all = {
                { box = { 2337, 10356, 2350, 10363, 2 } },
                { gte = 40, varbit = "DREAM_HEALTH" },
              },
            },
          },
        },
        {
          id = "feed4Food2",
          when = {
            { box = { 2337, 10356, 2350, 10363, 2 } },
          },
        },
        {
          id = "enterCyrisusCave",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "goDownToCyrisus", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToCyrisus4",
          when = {
            {
              all = {
                { box = { 2337, 10356, 2350, 10363, 2 } },
                { gte = 70, varbit = "DREAM_HEALTH" },
              },
            },
          },
        },
        {
          id = "feed6Food",
          when = {
            { box = { 2337, 10356, 2350, 10363, 2 } },
          },
        },
        {
          id = "enterCyrisusCave",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "goDownToCyrisus", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "talkToCyrisus4",
          when = {
            {
              all = {
                { box = { 2337, 10356, 2350, 10363, 2 } },
                { gte = 70, varbit = "DREAM_HEALTH" },
              },
            },
          },
        },
        {
          id = "feed6Food",
          when = {
            { box = { 2337, 10356, 2350, 10363, 2 } },
          },
        },
        {
          id = "enterCyrisusCave",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "goDownToCyrisus", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          id = "supportCyrisusToRecovery",
          when = {
            {
              all = {
                { box = { 2337, 10356, 2350, 10363, 2 } },
                { eq = 100, varbit = "DREAM_ARMAMENT" },
                { gte = 100, varbit = "DREAM_HEALTH" },
              },
            },
          },
        },
        {
          id = "enterCyrisusCaveAgain",
          when = {
            {
              all = {
                { box = { 2300, 10313, 2370, 10354, 2 } },
                { eq = 100, varbit = "DREAM_ARMAMENT" },
                { gte = 100, varbit = "DREAM_HEALTH" },
              },
            },
          },
        },
        {
          id = "goBackDownAfterGearing",
          when = {
            {
              all = {
                { eq = 100, varbit = "DREAM_ARMAMENT" },
                { gte = 100, varbit = "DREAM_HEALTH" },
              },
            },
          },
        },
        {
          id = "useFood3",
          when = {
            {
              all = {
                { box = { 2337, 10356, 2350, 10363, 2 } },
                { eq = 100, varbit = "DREAM_ARMAMENT" },
              },
            },
          },
        },
        {
          id = "enterCyrisusCaveAgain",
          when = {
            {
              all = {
                { box = { 2300, 10313, 2370, 10354, 2 } },
                { eq = 100, varbit = "DREAM_ARMAMENT" },
              },
            },
          },
        },
        {
          id = "goBackDownAfterGearing",
          when = {
            {
              all = {
                { eq = 100, varbit = "DREAM_ARMAMENT" },
              },
            },
          },
        },
        {
          id = "giveCyrisusGear",
          when = {
            {
              all = {
                { box = { 2337, 10356, 2350, 10363, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "enterCyrisusCaveAgain",
          when = {
            {
              all = {
                { box = { 2300, 10313, 2370, 10354, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goBackDownToCyrisus",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "selectEquipment",
          when = {
            { widget = { "cyrisus's bank" } },
          },
        },
        {
          id = "leaveCave",
          when = {
            { box = { 2337, 10356, 2350, 10363, 2 } },
          },
        },
        {
          id = "goUpToSurface",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "talkToJack", when = {} },
      },
      trackerValue = 16,
    },
    { id = "talkAfterHelping", trackerValue = 18 },
    { id = "talkToOneiromancer", trackerValue = 20 },
    { id = "talkToOneiromancer", trackerValue = 22 },
    {
      rules = {
        {
          id = "killIllusive",
          when = {
            {
              all = {
                { box = { 1806, 5135, 1840, 5167, 2 } },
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
          id = "killUntouchable",
          when = {
            {
              all = {
                { box = { 1806, 5135, 1840, 5167, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killEverlasting",
          when = {
            {
              all = {
                { box = { 1806, 5135, 1840, 5167, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killInadaquacy",
          when = {
            {
              all = {
                { box = { 1806, 5135, 1840, 5167, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killIllusive",
          when = {
            { box = { 1806, 5135, 1840, 5167, 2 } },
          },
        },
        {
          id = "talkToCyrisusForDream",
          when = {
            {
              all = {
                { eq = 1, varbit = "LUNAR_BRAZIER_LIT" },
                {
                  any = {
                    { has = 11154 },
                    { eq = 1, varbit = "DREAM_CUTSCENE_SEEN" },
                  },
                },
              },
            },
          },
        },
        {
          id = "lightBrazier",
          when = {
            {
              any = {
                { eq = 1, varbit = "DREAM_CUTSCENE_SEEN" },
                { has = 11154 },
              },
            },
          },
        },
        {
          id = "useGroundAstralOnVial",
          when = {
            {
              all = {
                { has = 11153 },
                { has = 11155 },
              },
            },
          },
        },
        {
          id = "usePestleOnShards",
          when = {
            {
              all = {
                { has = 11153 },
                { has = 11156 },
              },
            },
          },
        },
        {
          id = "useHammerOnAstralRune",
          when = {
            { has = 11153 },
          },
        },
        {
          id = "addGoutweed",
          when = {
            { has = 11152 },
          },
        },
        { id = "fillVialWithWater", when = {} },
      },
      trackerValue = 24,
    },
    { id = "returnToOneiromancer", trackerValue = 26 },
  },
  spec = "1.0",
}
