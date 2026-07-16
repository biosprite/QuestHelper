return {
  id = "a_tail_of_two_cats",
  title = "A Tail Of Two Cats",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TWOCATS_VARBIT" },
  itemsRequired = {
    { name = "(FollowerItemRequirement — unsupported)" },
    { id = 4677, name = "Catspeak amulet" },
    { id = 560, name = "Death runes", quantity = 5 },
    { id = 1901, name = "Chocolate cake" },
    { id = 1511, name = "Logs" },
    { id = 590, name = "Tinderbox" },
    { id = 1927, name = "Bucket of milk" },
    { id = 1735, name = "Shears" },
    { id = 5318, name = "Potato seeds", quantity = 4 },
    { id = 5341, name = "Rake" },
    { id = 5343, name = "Seed dibber" },
    { id = 227, name = "Vial of water" },
    { id = 1833, name = "Desert shirt" },
    { id = 1835, name = "Desert robe" },
  },
  recommended = {
    items = {
      { name = "Burthorpe teleport", quantity = 4 },
      { id = 14753, name = "Varrock teleport", quantity = 4 },
      { name = "Sophanem teleport" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "2 x 2,500 Experience Lamps (Any skill over level 30).",
      "1 x A Doctors hat",
      "1 x A Nurse hat",
      "1 x A Mouse Toy",
    },
  },
  sections = {
    {
      requirements = {
        { name = "(FollowerItemRequirement — unsupported)" },
        { id = 4677, name = "Catspeak amulet" },
        { id = 560, name = "Death runes", quantity = 5 },
      },
      steps = { "talkToUnferth", "talkToHild", "findBob", "talkToBob" },
      name = "Starting off",
    },
    {
      requirements = {
        { name = "(FollowerItemRequirement — unsupported)" },
      },
      steps = { "talkToGertrude", "talkToReldo", "findBobAgain", "talkToBobAgain", "talkToSphinx" },
      name = "Bob's past",
    },
    {
      requirements = {
        { name = "(FollowerItemRequirement — unsupported)" },
        { id = 6544, name = "Catspeak amulet (e)" },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
        { id = 5318, name = "Potato seeds", quantity = 4 },
        { id = 1511, name = "Logs" },
        { id = 590, name = "Tinderbox" },
        { id = 1901, name = "Chocolate cake" },
        { id = 1927, name = "Bucket of milk" },
        { id = 1735, name = "Shears" },
      },
      steps = {
        "useRake",
        "plantSeeds",
        "makeBed",
        "useLogsOnFireplace",
        "lightLogs",
        "useChocolateCakeOnTable",
        "useMilkOnTable",
        "useShearsOnUnferth",
        "reportToUnferth",
      },
      name = "Helping Unferth",
    },
    {
      requirements = {
        { name = "(FollowerItemRequirement — unsupported)" },
        { id = 6544, name = "Catspeak amulet (e)" },
        { id = 227, name = "Vial of water" },
        { id = 1833, name = "Desert shirt" },
        { id = 1835, name = "Desert robe" },
      },
      steps = { "talkToApoth", "talkToUnferthAsDoctor", "findBobToFinish", "talkToBobToFinish", "talkToUnferthToFinish" },
      name = "'Curing' Unferth",
    },
  },
  stepDefs = {
    findBob = {
      id = "findBob",
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Operate the catspeak amulet (e) to locate Bob the Cat. He's often near the Varrock west bank anvil (hop worlds to find him).",
    },
    findBobAgain = {
      id = "findBobAgain",
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Use the catspeak amulet (e) again to locate Bob the Cat.",
    },
    findBobToFinish = {
      id = "findBobToFinish",
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Use the catspeak amulet (e) to locate Bob once more.",
    },
    lightLogs = {
      id = "lightLogs",
      highlights = {
        { coords = { 2929, 3538, 0 }, kind = "object", name = "TWOCATS_FIREPLACE" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Use a tinderbox on Unferth's fireplace.",
    },
    makeBed = {
      id = "makeBed",
      highlights = {
        { coords = { 2927, 3538, 0 }, kind = "object", name = "TWOCATS_BED" },
      },
      text = "Make Unferth's bed.",
    },
    plantSeeds = {
      id = "plantSeeds",
      highlights = {
        { coords = { 2932, 3540, 0 }, kind = "object", name = "TWOCATS_PATCH" },
        { id = 5318, kind = "item" },
      },
      requires = {
        { id = 5343, name = "Seed dibber" },
        { id = 5318, name = "Potato seeds", quantity = 4 },
      },
      text = "Plant 4 potato seeds in Unferth's patch. These can take 15-35 minutes to grow.",
    },
    reportToUnferth = {
      id = "reportToUnferth",
      highlights = {
        { coords = { 2928, 3539, 0 }, kind = "npc", name = "TWOCATS_UNFERTH_BALD" },
      },
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Talk to Unferth in his house in Burthorpe again.",
    },
    talkToApoth = {
      id = "talkToApoth",
      dialog = { "Talk about A Tail of Two Cats." },
      highlights = {
        { coords = { 3195, 3405, 0 }, kind = "npc", name = "APOTHECARY" },
      },
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Talk to the Apothecary in south west Varrock.",
    },
    talkToBob = {
      id = "talkToBob",
      highlights = {
        { kind = "npc", name = "DEATH_GROWNCAT_BLACK" },
      },
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Talk to Bob the Cat.",
    },
    talkToBobAgain = {
      id = "talkToBobAgain",
      highlights = {
        { kind = "npc", name = "DEATH_GROWNCAT_BLACK" },
      },
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Talk to Bob the Cat again.",
    },
    talkToBobToFinish = {
      id = "talkToBobToFinish",
      highlights = {
        { kind = "npc", name = "DEATH_GROWNCAT_BLACK" },
      },
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Talk to Bob the Cat again.",
    },
    talkToGertrude = {
      id = "talkToGertrude",
      dialog = { "Ask about Bob's parents." },
      highlights = {
        { coords = { 3151, 3413, 0 }, kind = "npc", name = "GERTRUDE" },
      },
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Talk to Gertrude in her house west of Varrock.",
    },
    talkToHild = {
      id = "talkToHild",
      highlights = {
        { coords = { 2913, 3523, 0 }, kind = "npc", name = "DEATH_WOMAN_INDOORS1" },
      },
      requires = {
        { id = 560, name = "Death runes", quantity = 5 },
        { id = 4677, name = "Catspeak amulet" },
      },
      text = "Talk to Hild in the building north of the Heroes' Guild.",
    },
    talkToReldo = {
      id = "talkToReldo",
      dialog = { "I have a cat related question.", "Ask about Robert the Strong." },
      highlights = {
        { coords = { 3211, 3494, 0 }, kind = "npc", name = "RELDO_NORMAL" },
        { kind = "npc", name = "RELDO" },
      },
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Talk to Reldo in the Varrock palace library.",
    },
    talkToSphinx = {
      id = "talkToSphinx",
      dialog = { "Ask the Sphinx for help for Bob." },
      highlights = {
        { coords = { 3304, 2760, 0 }, kind = "npc", name = "ICS_LITTLE_SPHINX" },
      },
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
      },
      text = "Talk to the Sphinx in Sophanem.",
    },
    talkToUnferth = {
      id = "talkToUnferth",
      dialog = { "I'll help you.", "Yes." },
      highlights = {
        { coords = { 2928, 3539, 0 }, kind = "npc", name = "TWOCATS_UNFERTH_BALD" },
      },
      requires = {
        { id = 4677, name = "Catspeak amulet" },
      },
      text = "Talk to Unferth in his house in eastern Burthorpe.",
    },
    talkToUnferthAsDoctor = {
      id = "talkToUnferthAsDoctor",
      highlights = {
        { coords = { 2928, 3539, 0 }, kind = "npc", name = "TWOCATS_UNFERTH_BALD" },
      },
      requires = {
        { id = 6544, name = "Catspeak amulet (e)" },
        { name = "Doctor's or Nurse hat" },
        { id = 1833, name = "Desert shirt" },
        { id = 1835, name = "Desert robe" },
        { id = 227, name = "Vial of water" },
      },
      text = "Talk to Unferth whilst wearing the doctor/nurse hat, a desert shirt and a desert robe, and no weapon/shield.",
    },
    talkToUnferthToFinish = {
      id = "talkToUnferthToFinish",
      highlights = {
        { coords = { 2928, 3539, 0 }, kind = "npc", name = "TWOCATS_UNFERTH_BALD" },
      },
      text = "Talk to Unferth to complete the quest.",
    },
    useChocolateCakeOnTable = {
      id = "useChocolateCakeOnTable",
      highlights = {
        { coords = { 2928, 3541, 0 }, kind = "object", name = "TWOCATS_TABLE" },
        { id = 1901, kind = "item" },
      },
      requires = {
        { id = 1901, name = "Chocolate cake" },
      },
      text = "USE a chocolate cake on Unferth's table.",
    },
    useLogsOnFireplace = {
      id = "useLogsOnFireplace",
      highlights = {
        { coords = { 2929, 3538, 0 }, kind = "object", name = "TWOCATS_FIREPLACE" },
        { id = 1511, kind = "item" },
      },
      requires = {
        { id = 1511, name = "Logs" },
      },
      text = "Use logs on Unferth's fireplace",
    },
    useMilkOnTable = {
      id = "useMilkOnTable",
      highlights = {
        { coords = { 2928, 3541, 0 }, kind = "object", name = "TWOCATS_TABLE" },
        { id = 1927, kind = "item" },
      },
      requires = {
        { id = 1927, name = "Bucket of milk" },
      },
      text = "Use a bucket of milk on Unferth's table.",
    },
    useRake = {
      id = "useRake",
      highlights = {
        { coords = { 2932, 3540, 0 }, kind = "object", name = "TWOCATS_PATCH" },
        { id = 5341, kind = "item" },
      },
      requires = {
        { id = 5341, name = "Rake" },
      },
      text = "Rake Unferth's patch behind his house",
    },
    useShearsOnUnferth = {
      id = "useShearsOnUnferth",
      highlights = {
        { coords = { 2928, 3539, 0 }, kind = "npc", name = "TWOCATS_UNFERTH_LONGHAIR" },
        { kind = "npc", name = "TWOCATS_UNFERTH_BALD" },
        { kind = "npc", name = "TWOCATS_UNFERTH_SHORTHAIR" },
        { kind = "npc", name = "TWOCATS_UNFERTH_MEDIUMHAIR" },
        { kind = "npc", name = "TWOCATS_UNFERTH_SPIKEYHAIR" },
        { id = 1735, kind = "item" },
      },
      requires = {
        { id = 1735, name = "Shears" },
      },
      text = "Use some shears on Unferth in his house in Burthorpe.",
    },
  },
  steps = {
    { id = "talkToUnferth", trackerValue = 0 },
    { id = "talkToHild", trackerValue = 5 },
    { id = "talkToHild", trackerValue = 10 },
    {
      rules = {
        {
          id = "talkToBob",
          when = {
            { npc = "DEATH_GROWNCAT_BLACK" },
          },
        },
        { id = "findBob", when = {} },
      },
      trackerValue = 15,
    },
    { id = "talkToGertrude", trackerValue = 20 },
    { id = "talkToReldo", trackerValue = 25 },
    { id = "talkToReldo", trackerValue = 28 },
    {
      rules = {
        {
          id = "talkToBobAgain",
          when = {
            { npc = "DEATH_GROWNCAT_BLACK" },
          },
        },
        { id = "findBobAgain", when = {} },
      },
      trackerValue = 30,
    },
    { id = "talkToSphinx", trackerValue = 35 },
    {
      rules = {
        {
          text = "You now need to wait 15-35 minutes for the potatoes to grow.",
          when = {
            {
              all = {
                { gte = 4, varbit = "TWOCATS_CHORES_TIDYGARDEN" },
                { eq = 1, varbit = "TWOCATS_CHORES_TIDYHOUSE" },
                { eq = 2, varbit = "TWOCATS_CHORES_WARMHUMAN" },
                { eq = 4, varbit = "TWOCATS_CHORES_FEEDHUMAN" },
                { eq = 8, varbit = "TWOCATS_CHORES_TIDYHUMAN" },
              },
            },
          },
        },
        {
          id = "useShearsOnUnferth",
          when = {
            {
              all = {
                { gte = 4, varbit = "TWOCATS_CHORES_TIDYGARDEN" },
                { eq = 1, varbit = "TWOCATS_CHORES_TIDYHOUSE" },
                { eq = 2, varbit = "TWOCATS_CHORES_WARMHUMAN" },
                { eq = 4, varbit = "TWOCATS_CHORES_FEEDHUMAN" },
              },
            },
          },
        },
        {
          id = "useMilkOnTable",
          when = {
            {
              all = {
                { gte = 4, varbit = "TWOCATS_CHORES_TIDYGARDEN" },
                { eq = 1, varbit = "TWOCATS_CHORES_TIDYHOUSE" },
                { eq = 2, varbit = "TWOCATS_CHORES_WARMHUMAN" },
                { eq = 3, varbit = "TWOCATS_CHORES_FEEDHUMAN" },
              },
            },
          },
        },
        {
          id = "useChocolateCakeOnTable",
          when = {
            {
              all = {
                { gte = 4, varbit = "TWOCATS_CHORES_TIDYGARDEN" },
                { eq = 1, varbit = "TWOCATS_CHORES_TIDYHOUSE" },
                { eq = 2, varbit = "TWOCATS_CHORES_WARMHUMAN" },
              },
            },
          },
        },
        {
          id = "lightLogs",
          when = {
            {
              all = {
                { gte = 4, varbit = "TWOCATS_CHORES_TIDYGARDEN" },
                { eq = 1, varbit = "TWOCATS_CHORES_TIDYHOUSE" },
                { eq = 1, varbit = "TWOCATS_CHORES_WARMHUMAN" },
              },
            },
          },
        },
        {
          id = "useLogsOnFireplace",
          when = {
            {
              all = {
                { gte = 4, varbit = "TWOCATS_CHORES_TIDYGARDEN" },
                { eq = 1, varbit = "TWOCATS_CHORES_TIDYHOUSE" },
              },
            },
          },
        },
        {
          id = "makeBed",
          when = {
            { gte = 4, varbit = "TWOCATS_CHORES_TIDYGARDEN" },
          },
        },
        {
          id = "plantSeeds",
          when = {
            { eq = 3, varbit = "TWOCATS_CHORES_TIDYGARDEN" },
          },
        },
        { id = "useRake", when = {} },
      },
      trackerValue = 40,
    },
    { id = "reportToUnferth", trackerValue = 45 },
    { id = "talkToApoth", trackerValue = 50 },
    { id = "talkToUnferthAsDoctor", trackerValue = 55 },
    {
      rules = {
        {
          id = "talkToBobToFinish",
          when = {
            { npc = "DEATH_GROWNCAT_BLACK" },
          },
        },
        { id = "findBobToFinish", when = {} },
      },
      trackerValue = 60,
    },
    { id = "talkToUnferthToFinish", trackerValue = 65 },
  },
  spec = "1.0",
}
