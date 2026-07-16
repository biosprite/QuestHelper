return {
  id = "nature_spirit",
  title = "Nature Spirit",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SPIRITTREE_PERM" },
  requirements = {
    quests = {
      { title = "The Restless Ghost" },
      { title = "Priest In Peril" },
    },
  },
  itemsRequired = {
    { id = 552, name = "Ghostspeak amulet" },
    { id = 2961, name = "Silver sickle" },
  },
  recommended = {
    items = {
      { name = "Salve Graveyard Teleports", quantity = 2 },
      { id = -1, name = "Combat gear to kill the ghasts", quantity = -1 },
    },
  },
  enemies = {
    { name = "3 Ghasts (level 30)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "3000 Crafting XP",
      "2000 Defence XP",
      "2000 Hitpoints XP",
      "Access to Mort Myre Swamp",
      "Ability to fight Ghasts.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 2961, name = "Silver sickle" },
        { name = "(PrayerPointRequirement — unsupported)" },
      },
      steps = {
        "talkToDrezel",
        "enterSwamp",
        "tryToEnterGrotto",
        "talkToFilliman",
        "takeWashingBowl",
        "takeMirror",
        "useMirrorOnFilliman",
        "searchGrotto",
        "useJournalOnFilliman",
      },
      name = "Start the quest",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 2961, name = "Silver sickle" },
      },
      steps = {
        "talkToDrezelForBlessing",
        "castSpellAndGetMushroom",
        "useMushroom",
        "useSpellCard",
        "standOnOrange",
        "tellFillimanToCast",
        "enterGrotto",
        "searchAltar",
        "talkToFillimanInGrotto",
        "blessSickle",
      },
      name = "Helping Filliman",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 2963, name = "Silver sickle (b)" },
        { name = "(PrayerPointRequirement — unsupported)" },
      },
      steps = { "fillPouches", "killGhasts", "enterGrottoAgain", "talkToNatureSpiritToFinish" },
      name = "Killing Ghasts",
    },
  },
  stepDefs = {
    blessSickle = {
      id = "blessSickle",
      highlights = {
        { coords = { 3441, 9738, 0 }, kind = "npc", name = "FILLIMAN_TARLOCK_NS" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 2961, name = "Silver sickle" },
      },
      text = "Talk to the Nature Spirit in the grotto to bless your sickle.",
    },
    castSpellAndGetMushroom = {
      id = "castSpellAndGetMushroom",
      dialog = { "Could I have another bloom scroll please?" },
      highlights = {
        { kind = "object", name = "LOG_DRUIDICSPIRIT2" },
      },
      requires = {
        { id = 2968, name = "Druidic spell" },
      },
      text = "Cast the druidic spell next to a rotten log in Mort Myre to grow a mushroom. Pick it. If you already have, open the quest journal to re-sync your state.",
    },
    enterGrotto = {
      id = "enterGrotto",
      highlights = {
        { coords = { 3440, 3337, 0 }, kind = "object", name = "GROTTO_DOOR_DRUIDICSPIRIT" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 2961, name = "Silver sickle" },
      },
      text = "Enter the Grotto in the south of Mort Myre.",
    },
    enterGrottoAgain = {
      id = "enterGrottoAgain",
      highlights = {
        { coords = { 3440, 3337, 0 }, kind = "object", name = "GROTTO_DOOR_DRUIDICSPIRIT" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Enter the Grotto in the south of Mort Myre.",
    },
    enterSwamp = {
      id = "enterSwamp",
      highlights = {
        { coords = { 3444, 3458, 0 }, kind = "object", name = "MORTMYRE_METALGATECLOSED_L" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      substeps = {
        { id = "leaveDrezel" },
      },
      text = "Enter the Mort Myre from the north gate.",
    },
    fillPouches = {
      id = "fillPouches",
      requires = {
        { id = 2963, name = "Silver sickle (b)" },
        { id = 2957, name = "Druidic pouch" },
      },
      text = "Right-click 'bloom' the blessed sickle next to rotten logs for mort myre fungi. Use these to fill the druid pouch.",
    },
    goBackDownToDrezel = {
      id = "goBackDownToDrezel",
      highlights = {
        { coords = { 3422, 3485, 0 }, kind = "object", name = "PIPEASTSIDETRAPDOOR" },
        { kind = "object", name = "PIPEASTSIDETRAPDOOR_OPEN" },
      },
      text = "Return to Drezel under the Paterdomus Temple to get blessed.",
    },
    goDownToDrezel = {
      id = "goDownToDrezel",
      highlights = {
        { coords = { 3405, 3507, 0 }, kind = "object", name = "TRAPDOOR" },
        { kind = "object", name = "TRAPDOOR_OPEN" },
      },
      text = "Talk to Drezel under the Paterdomus Temple.",
    },
    killGhast = {
      id = "killGhast",
      highlights = {
        { kind = "npc", name = "GHAST_VIS" },
      },
      requires = {
        { name = "Druidic pouch" },
      },
      text = "Kill the ghast.",
    },
    killGhasts = {
      id = "killGhasts",
      highlights = {
        { kind = "npc", name = "GHAST_INVIS" },
      },
      requires = {
        { name = "Druidic pouch" },
      },
      substeps = {
        { id = "killGhast" },
      },
      text = "Use the filled druid pouch on a ghast to make it attackable and kill it. You'll need to kill 3.",
    },
    leaveDrezel = {
      id = "leaveDrezel",
      highlights = {
        { coords = { 3440, 9886, 0 }, kind = "object", name = "PIP_UNDERGROUND_WALL_SIDE_WITHPORTAL" },
      },
      text = "Enter the Mort Myre from the north gate.",
    },
    searchAltar = {
      id = "searchAltar",
      highlights = {
        { coords = { 3442, 9741, 0 }, kind = "object", name = "DRUIDIC_SPIRIT_GROTTO" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Search the grotto inside.",
    },
    searchGrotto = {
      id = "searchGrotto",
      highlights = {
        { coords = { 3440, 3339, 0 }, kind = "object", name = "GROTTO_DRUIDICSPIRIT" },
      },
      text = "Right-click search the grotto tree.",
    },
    spawnFillimanForRitual = {
      id = "spawnFillimanForRitual",
      dialog = { "I think I've solved the puzzle!" },
      highlights = {
        { coords = { 3440, 3337, 0 }, kind = "object", name = "GROTTO_DOOR_DRUIDICSPIRIT" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Attempt to enter the Grotto in the south of Mort Myre to spawn Filliman.",
    },
    standOnOrange = {
      id = "standOnOrange",
      highlights = {
        { coords = { 3440, 3335, 0 }, kind = "tile" },
      },
      text = "Stand on the orange stone outside the grotto.",
    },
    takeMirror = {
      id = "takeMirror",
      highlights = {
        { coords = { 3437, 3337, 0 }, kind = "tile" },
      },
      requires = {
        { id = 2966, name = "Mirror" },
      },
      text = "Pick up the mirror.",
    },
    takeWashingBowl = {
      id = "takeWashingBowl",
      highlights = {
        { coords = { 3437, 3337, 0 }, kind = "tile" },
      },
      requires = {
        { id = 2964, name = "Washing bowl" },
      },
      text = "Pick up the washing bowl.",
    },
    talkToDrezel = {
      id = "talkToDrezel",
      dialog = { "Well, what is it, I may be able to help?", "Yes." },
      highlights = {
        { coords = { 3439, 9896, 0 }, kind = "npc", name = "PRIESTPERILTRAPPEDMONK" },
      },
      substeps = {
        { id = "goDownToDrezel" },
      },
      text = "Talk to Drezel under the Paterdomus Temple.",
    },
    talkToDrezelForBlessing = {
      id = "talkToDrezelForBlessing",
      highlights = {
        { coords = { 3439, 9896, 0 }, kind = "npc", name = "PRIESTPERILTRAPPEDMONK" },
      },
      substeps = {
        { id = "goBackDownToDrezel" },
        { id = "goBackDownToDrezel" },
      },
      text = "Return to Drezel under the Paterdomus Temple to get blessed.",
    },
    talkToFilliman = {
      id = "talkToFilliman",
      dialog = { "How long have you been a ghost?" },
      highlights = {
        { coords = { 3440, 3336, 0 }, kind = "npc", name = "FILLIMAN_TARLOCK_SPIRIT" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Filliman Tarlock.",
    },
    talkToFillimanInGrotto = {
      id = "talkToFillimanInGrotto",
      highlights = {
        { coords = { 3441, 9738, 0 }, kind = "npc", name = "FILLIMAN_TARLOCK_SPIRIT" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 2961, name = "Silver sickle" },
      },
      text = "Talk to Filliman in the grotto to bless your sickle.",
    },
    talkToNatureSpiritToFinish = {
      id = "talkToNatureSpiritToFinish",
      highlights = {
        { coords = { 3441, 9738, 0 }, kind = "npc", name = "FILLIMAN_TARLOCK_NS" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      substeps = {
        { id = "touchAltarAgain" },
      },
      text = "Talk to the Nature Spirit in the grotto to finish the quest!",
    },
    tellFillimanToCast = {
      id = "tellFillimanToCast",
      dialog = { "I think I've solved the puzzle!" },
      highlights = {
        { coords = { 3440, 3336, 0 }, kind = "npc", name = "FILLIMAN_TARLOCK_SPIRIT" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      substeps = {
        { id = "spawnFillimanForRitual" },
      },
      text = "Tell Filliman Tarlock you're ready.",
    },
    touchAltarAgain = {
      id = "touchAltarAgain",
      highlights = {
        { coords = { 3442, 9741, 0 }, kind = "object", name = "DRUIDIC_SPIRIT_GROTTO" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Search the grotto inside.",
    },
    tryToEnterGrotto = {
      id = "tryToEnterGrotto",
      dialog = { "How long have you been a ghost?" },
      highlights = {
        { coords = { 3440, 3337, 0 }, kind = "object", name = "GROTTO_DOOR_DRUIDICSPIRIT" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Attempt to enter the Grotto in the south of Mort Myre.",
    },
    useJournalOnFilliman = {
      id = "useJournalOnFilliman",
      dialog = { "How can I help?" },
      highlights = {
        { coords = { 3440, 3336, 0 }, kind = "npc", name = "FILLIMAN_TARLOCK_SPIRIT" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { name = "Journal" },
      },
      text = "Use the journal on Filliman Tarlock.",
    },
    useMirrorOnFilliman = {
      id = "useMirrorOnFilliman",
      dialog = { "How long have you been a ghost?" },
      highlights = {
        { coords = { 3440, 3336, 0 }, kind = "npc", name = "FILLIMAN_TARLOCK_SPIRIT" },
        { id = 2966, kind = "item" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 2966, name = "Mirror" },
      },
      text = "Use the mirror on Filliman Tarlock.",
    },
    useMushroom = {
      id = "useMushroom",
      highlights = {
        { coords = { 3439, 3336, 0 }, kind = "object", name = "STONEDISC_DS_NATURE" },
        { id = 2970, kind = "item" },
      },
      requires = {
        { id = 2970, name = "Mort myre fungus" },
      },
      text = "Use the mushroom on the brown stone outside the grotto. If you already have, search it instead.",
    },
    useSpellCard = {
      id = "useSpellCard",
      highlights = {
        { coords = { 3441, 3336, 0 }, kind = "object", name = "STONEDISC_DS_SPIRIT" },
      },
      requires = {
        { id = 2968, name = "A used spell or druidic spell" },
      },
      text = "Use the used spell on the gray stone outside the grotto. If you already have, search it instead.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goDownToDrezel", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "leaveDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "enterSwamp", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "leaveDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "enterSwamp", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "leaveDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "enterSwamp", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "leaveDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "enterSwamp", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "leaveDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "enterSwamp", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToFilliman",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "tryToEnterGrotto", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToFilliman",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "tryToEnterGrotto", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "useMirrorOnFilliman",
          when = {
            {
              all = {
                { has = 2966 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToEnterGrotto",
          when = {
            { has = 2966 },
          },
        },
        {
          id = "takeMirror",
          when = {
            { npc = 2966 },
          },
        },
        { id = "takeWashingBowl", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "useJournalOnFilliman",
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
          id = "tryToEnterGrotto",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "searchGrotto", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "useJournalOnFilliman",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "tryToEnterGrotto", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToDrezelForBlessing",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goBackDownToDrezel", when = {} },
      },
      trackerValue = 35,
    },
    {
      rules = {
        {
          id = "tellFillimanToCast",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
                { box = { 3440, 3335, 3440, 3335, 0 } },
              },
            },
          },
        },
        {
          id = "standOnOrange",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spawnFillimanForRitual",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useSpellCard",
          when = {
            {
              any = {
                { dialog = "The stone seems to absorb the fungus." },
                { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                { widget = { "mort myre fungi was absorbed" } },
              },
              once = true,
            },
          },
        },
        {
          id = "useMushroom",
          when = {
            { has = 2970 },
          },
        },
        { id = "castSpellAndGetMushroom", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "tellFillimanToCast",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
                { box = { 3440, 3335, 3440, 3335, 0 } },
              },
            },
          },
        },
        {
          id = "standOnOrange",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spawnFillimanForRitual",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useSpellCard",
          when = {
            {
              any = {
                { dialog = "The stone seems to absorb the fungus." },
                { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                { widget = { "mort myre fungi was absorbed" } },
              },
              once = true,
            },
          },
        },
        {
          id = "useMushroom",
          when = {
            { has = 2970 },
          },
        },
        { id = "castSpellAndGetMushroom", when = {} },
      },
      trackerValue = 45,
    },
    {
      rules = {
        {
          id = "tellFillimanToCast",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
                { box = { 3440, 3335, 3440, 3335, 0 } },
              },
            },
          },
        },
        {
          id = "standOnOrange",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spawnFillimanForRitual",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useSpellCard",
          when = {
            {
              any = {
                { dialog = "The stone seems to absorb the fungus." },
                { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                { widget = { "mort myre fungi was absorbed" } },
              },
              once = true,
            },
          },
        },
        {
          id = "useMushroom",
          when = {
            { has = 2970 },
          },
        },
        { id = "castSpellAndGetMushroom", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "tellFillimanToCast",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
                { box = { 3440, 3335, 3440, 3335, 0 } },
              },
            },
          },
        },
        {
          id = "standOnOrange",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spawnFillimanForRitual",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The stone seems to absorb the fungus." },
                    { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                    { widget = { "mort myre fungi was absorbed" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The stone seems to absorb the used spell scroll." },
                    { dialog = "The stone seems to absorb the spell scroll." },
                    { widget = { "spirit symbol scratched into it. this stone seems to be complete" } },
                    { widget = { "spell scroll was absorbed" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useSpellCard",
          when = {
            {
              any = {
                { dialog = "The stone seems to absorb the fungus." },
                { widget = { "nature symbol scratched into it. this stone seems complete in some way." } },
                { widget = { "mort myre fungi was absorbed" } },
              },
              once = true,
            },
          },
        },
        {
          id = "useMushroom",
          when = {
            { has = 2970 },
          },
        },
        { id = "castSpellAndGetMushroom", when = {} },
      },
      trackerValue = 55,
    },
    {
      rules = {
        {
          id = "talkToFillimanInGrotto",
          when = {
            {
              all = {
                { box = { 3435, 9733, 3448, 9746, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchAltar",
          when = {
            { box = { 3435, 9733, 3448, 9746, 0 } },
          },
        },
        { id = "enterGrotto", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "blessSickle",
          when = {
            {
              all = {
                { box = { 3435, 9733, 3448, 9746, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchAltar",
          when = {
            { box = { 3435, 9733, 3448, 9746, 0 } },
          },
        },
        { id = "enterGrotto", when = {} },
      },
      trackerValue = 65,
    },
    {
      rules = {
        {
          id = "blessSickle",
          when = {
            {
              all = {
                { box = { 3435, 9733, 3448, 9746, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchAltar",
          when = {
            { box = { 3435, 9733, 3448, 9746, 0 } },
          },
        },
        { id = "enterGrotto", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "killGhast",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killGhasts",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fillPouches", when = {} },
      },
      trackerValue = 75,
    },
    {
      rules = {
        {
          id = "killGhast",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killGhasts",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fillPouches", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "killGhast",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killGhasts",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fillPouches", when = {} },
      },
      trackerValue = 85,
    },
    {
      rules = {
        {
          id = "killGhast",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killGhasts",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fillPouches", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "killGhast",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killGhasts",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fillPouches", when = {} },
      },
      trackerValue = 95,
    },
    {
      rules = {
        {
          id = "killGhast",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killGhasts",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fillPouches", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "talkToNatureSpiritToFinish",
          when = {
            {
              all = {
                { box = { 3435, 9733, 3448, 9746, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "touchAltarAgain",
          when = {
            { box = { 3435, 9733, 3448, 9746, 0 } },
          },
        },
        { id = "enterGrottoAgain", when = {} },
      },
      trackerValue = 105,
    },
  },
  spec = "1.0",
}
