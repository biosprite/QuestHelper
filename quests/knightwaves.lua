return {
  id = "knight_waves",
  title = "Knight Waves",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MAGICTRAINING6" },
  requirements = {
    quests = {
      { title = "Kings Ransom" },
    },
  },
  itemsRequired = {
    { id = -1, name = "Melee combat gear", quantity = -1 },
    { name = "Poisoned weapon such as Dragon dagger (p++)" },
    { name = "Food", quantity = 25 },
    { id = -1, name = "Attack and strength potions for boost", quantity = -1 },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "20000 Attack XP",
      "20000 Strength XP",
      "20000 Defence XP",
      "20000 Hitpoints XP",
      "Access to Chivalry Prayer (60 Prayer & 65 Defence)",
      "Access to Piety (70 Prayer & 70 Defence)",
      "Ability to change your spawn point to Camelot.",
    },
  },
  sections = {
    {
      requirements = {
        { id = -1, name = "Melee combat gear", quantity = -1 },
        { name = "Poisoned weapon such as Dragon dagger (p++)" },
        { name = "Food", quantity = 25 },
        { id = -1, name = "Attack and strength potions for boost", quantity = -1 },
      },
      steps = { "talkToSquireSteps", "killKnightsSteps" },
      name = "Complete the Knight Waves",
    },
  },
  shared = {
    killKnightsSteps = {
      rules = {
        {
          highlights = {
            { coords = { 2757, 3507, 2 }, kind = "npc", name = "KR_KNIGHT6" },
            { kind = "npc", name = "KR_CAM_GAWAIN" },
            { kind = "npc", name = "KR_CAM_BEDIVERE" },
            { kind = "npc", name = "KR_KNIGHT1" },
            { kind = "npc", name = "KR_CAM_PELLEAS" },
            { kind = "npc", name = "KR_CAM_PELLEAS_JAIL" },
            { kind = "npc", name = "KR_KNIGHT2" },
            { kind = "npc", name = "KR_CAM_TRISTRAM" },
            { kind = "npc", name = "KR_KNIGHT3" },
            { kind = "npc", name = "KR_CAM_PALOMEDES" },
            { kind = "npc", name = "KR_KNIGHT4" },
            { kind = "npc", name = "KR_CAM_LUCAN" },
            { kind = "npc", name = "KR_KNIGHT5" },
            { kind = "npc", name = "KR_CAM_KAY" },
            { kind = "npc", name = "KR_CAM_KAY_JAIL" },
            { kind = "npc", name = "KR_KNIGHT7" },
            { kind = "npc", name = "KR_CAM_LANCELOT" },
            { kind = "npc", name = "KR_KNIGHT8" },
            { coords = { 2753, 3510, 2 }, kind = "tile" },
          },
          text = "",
          when = {
            { box = { 2752, 3502, 2764, 3513, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2751, 3508, 2 }, kind = "object", name = "KR_CAM_WAVE_DOUBLEDOORL" },
          },
          text = "Enter the room to fight.",
          when = {
            { box = { 2740, 3480, 2770, 3518, 2 } },
          },
        },
        {
          id = "goToFloor2",
          when = {
            { box = { 2740, 3480, 2770, 3518, 1 } },
          },
        },
        { id = "goToFloor1", when = {} },
      },
      text = "Defeat the 8 Knights of the Round Table in the room on top of Camelot. It's recommended to flinch the knights on one of the dummies around the room, and use a poisoned weapon to make the process even easier.",
    },
    talkToSquireSteps = {
      rules = {
        {
          highlights = {
            { coords = { 2750, 3507, 2 }, kind = "npc", name = "KR_SQUIRE" },
          },
          text = "",
          when = {
            { box = { 2740, 3480, 2770, 3518, 2 } },
          },
        },
        {
          id = "goToFloor2",
          when = {
            { box = { 2740, 3480, 2770, 3518, 1 } },
          },
        },
        { id = "goToFloor1", when = {} },
      },
      text = "Talk to the Squire on the roof of Camelot.",
    },
  },
  stepDefs = {
    goToFloor1 = {
      id = "goToFloor1",
      highlights = {
        { coords = { 2747, 3493, 0 }, kind = "object", name = "KR_CAM_LADDER" },
      },
      text = "Climb the south west ladder of Camelot.",
    },
    goToFloor2 = {
      id = "goToFloor2",
      highlights = {
        { coords = { 2749, 3491, 1 }, kind = "object", name = "KR_CAM_LADDER" },
      },
      text = "Climb up to the roof.",
    },
  },
  steps = {
    {
      rules = {
        {
          ["goto"] = "killKnightsSteps",
          when = {
            { eq = 1, varbit = "KR_WAVE_INSTR" },
          },
        },
        { ["goto"] = "talkToSquireSteps", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          ["goto"] = "killKnightsSteps",
          when = {
            { eq = 1, varbit = "KR_WAVE_INSTR" },
          },
        },
        { ["goto"] = "talkToSquireSteps", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          ["goto"] = "killKnightsSteps",
          when = {
            { eq = 1, varbit = "KR_WAVE_INSTR" },
          },
        },
        { ["goto"] = "talkToSquireSteps", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          ["goto"] = "killKnightsSteps",
          when = {
            { eq = 1, varbit = "KR_WAVE_INSTR" },
          },
        },
        { ["goto"] = "talkToSquireSteps", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "killKnightsSteps",
          when = {
            { eq = 1, varbit = "KR_WAVE_INSTR" },
          },
        },
        { ["goto"] = "talkToSquireSteps", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          ["goto"] = "killKnightsSteps",
          when = {
            { eq = 1, varbit = "KR_WAVE_INSTR" },
          },
        },
        { ["goto"] = "talkToSquireSteps", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          ["goto"] = "killKnightsSteps",
          when = {
            { eq = 1, varbit = "KR_WAVE_INSTR" },
          },
        },
        { ["goto"] = "talkToSquireSteps", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          ["goto"] = "killKnightsSteps",
          when = {
            { eq = 1, varbit = "KR_WAVE_INSTR" },
          },
        },
        { ["goto"] = "talkToSquireSteps", when = {} },
      },
      trackerValue = 7,
    },
  },
  spec = "1.0",
}
