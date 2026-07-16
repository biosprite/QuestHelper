return {
  id = "tears_of_guthix",
  title = "Tears Of Guthix",
  members = true,
  questPoints = 0,
  requirements = {
    other = {
      { text = "(QuestPointRequirement — unsupported)" },
    },
    skills = {
      { boostable = true, level = 49, skill = "Firemaking" },
      { level = 20, skill = "Crafting" },
      { level = 20, skill = "Mining" },
    },
  },
  itemsRequired = {
    { id = 954, name = "Rope" },
    { id = 4702, name = "Sapphire lantern" },
    { id = 590, name = "Tinderbox" },
    { id = 1755, name = "Chisel" },
    {
      name = "Any pickaxe",
      oneOf = {
        { id = 1265, name = "Bronze pickaxe" },
        { id = 1267, name = "Iron pickaxe" },
        { id = 45467, name = "Steel pickaxe" },
        { id = 45494, name = "Mithril pickaxe" },
        { id = 45521, name = "Adamant pickaxe" },
        { id = 45548, name = "Rune pickaxe" },
        { id = 15259, name = "Dragon pickaxe" },
        { id = 32646, name = "Crystal pickaxe" },
        { id = 29522, name = "Imcando pickaxe" },
        { id = 14107, name = "Sacred clay pickaxe" },
        { id = 14099, name = "Volatile clay pickaxe" },
      },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "1000 Crafting XP", "Access to Tears of Guthix" },
  },
  sections = {
    {
      requirements = {
        { id = 954, name = "Rope" },
        { id = 4702, name = "Sapphire lantern" },
        { id = 590, name = "Tinderbox" },
        { id = 1755, name = "Chisel" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
      },
      steps = {
        "enterSwamp",
        "enterJunaRoom",
        "talkToJuna",
        "useLanternOnLightCreature",
        "mineRock",
        "useChiselOnRock",
        "talkToJunaToFinish",
      },
      name = "Making a bowl",
    },
  },
  shared = {
    getToJunaRoom = {
      rules = {
        {
          id = "enterJunaRoom",
          when = {
            { box = { 3138, 9536, 3261, 9601, 0 } },
          },
        },
        {
          id = "enterSwamp",
          when = {
            { eq = 1, varbit = "SWAMP_CAVES_ROPED_ENTRANCE" },
          },
        },
        { id = "addRope", when = {} },
      },
    },
  },
  stepDefs = {
    addRope = {
      id = "addRope",
      highlights = {
        { coords = { 3164, 3168, 0 }, kind = "object", name = "GOBLIN_CAVE_ENTRANCE" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
        { id = 4702, name = "Sapphire lantern" },
        { id = 1755, name = "Chisel" },
        { name = "Any pickaxe" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Enter the hole to Lumbridge swamp.",
    },
    enterJunaRoom = {
      id = "enterJunaRoom",
      highlights = {
        { coords = { 3226, 9540, 0 }, kind = "object", name = "TOG_CAVE_DOWN" },
      },
      text = "Enter the cave in the south east corner of the swamp.",
    },
    enterSwamp = {
      id = "enterSwamp",
      highlights = {
        { coords = { 3164, 3168, 0 }, kind = "object", name = "GOBLIN_CAVE_ENTRANCE" },
      },
      requires = {
        { id = 4702, name = "Sapphire lantern" },
        { id = 1755, name = "Chisel" },
        { name = "Any pickaxe" },
        { id = 590, name = "Tinderbox" },
      },
      substeps = {
        { id = "addRope" },
      },
      text = "Enter the hole to Lumbridge swamp.",
    },
    mineRock = {
      id = "mineRock",
      highlights = {
        { coords = { 3229, 9497, 2 }, kind = "object", name = "TOG_BLUE_STONE_ROCKS2" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine one of the rocks.",
    },
    talkToJuna = {
      id = "talkToJuna",
      dialog = { "Okay..." },
      highlights = {
        { coords = { 3252, 9517, 2 }, kind = "object", name = "TOG_JUNA" },
      },
      text = "Talk to Juna.",
    },
    talkToJunaToFinish = {
      id = "talkToJunaToFinish",
      highlights = {
        { coords = { 3252, 9517, 2 }, kind = "object", name = "TOG_JUNA" },
      },
      text = "Talk to Juna to complete the quest.",
    },
    useChiselOnRock = {
      id = "useChiselOnRock",
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 8788, name = "Magic stone" },
      },
      text = "Use a chisel on the magic stone.",
    },
    useLanternOnLightCreature = {
      id = "useLanternOnLightCreature",
      highlights = {
        { coords = { 3228, 9518, 2 }, kind = "npc", name = "DTTD_CUTSCENE_LIGHT_CREATURE" },
        { kind = "npc", name = "TOG_LIGHT_CREATURE" },
        { kind = "npc", name = "TOG_LIGHT_CREATURE_OP" },
        { kind = "npc", name = "TOG_LIGHT_CREATURE_CARRYING" },
      },
      requires = {
        { id = 4702, name = "Sapphire lantern" },
      },
      text = "Go back up the rocks and use the lit sapphire lantern on one of the light creatures nearby.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToJuna",
          when = {
            { box = { 3205, 9484, 3263, 9537, 0 } },
          },
        },
        { ["goto"] = "getToJunaRoom", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToJunaToFinish",
          when = {
            {
              all = {
                { has = 4704 },
                { box = { 3205, 9484, 3263, 9537, 0 } },
              },
            },
          },
        },
        {
          id = "useChiselOnRock",
          when = {
            { has = 8788 },
          },
        },
        {
          id = "mineRock",
          when = {
            { box = { 3209, 9486, 3238, 9508, 2 } },
          },
        },
        {
          id = "useLanternOnLightCreature",
          when = {
            { box = { 3205, 9484, 3263, 9537, 0 } },
          },
        },
        { ["goto"] = "getToJunaRoom", when = {} },
      },
      trackerValue = 1,
    },
  },
  spec = "1.0",
}
