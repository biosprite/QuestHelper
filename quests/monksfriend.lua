return {
  id = "monk_s_friend",
  title = "Monk's Friend",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DRUNKMONKQUEST" },
  itemsRequired = {
    { id = 1937, name = "Jug of Water" },
    { id = 1511, name = "Logs" },
  },
  recommended = {
    items = {
      { id = 15345, name = "Ardougne cloak 1 or higher for teleports to the monastery" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "2000 Woodcutting XP", "8 x Law Runes" },
  },
  sections = {
    {
      requirements = {
        { id = 1937, name = "Jug of Water" },
        { id = 1511, name = "Logs" },
      },
      steps = { "talkToOmad" },
      name = "Starting off",
    },
    {
      steps = { "goDownLadder", "grabBlanket", "goUpLadder", "returnToOmadWithBlanket" },
      name = "Finding the blanket",
    },
    {
      steps = { "talkToOmadAgain", "talkToCedric", "talkToCedricWithJug", "talkToCedricWithLog", "finishQuest" },
      name = "Help Cedric",
    },
  },
  stepDefs = {
    continueTalkingToCedric = {
      id = "continueTalkingToCedric",
      dialog = { "Yes, I'd be happy to!" },
      highlights = {
        { coords = { 2614, 3258, 0 }, kind = "npc", name = "BROTHER_CEDRIC" },
      },
      text = "Talk to Brother Cedric again.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2607, 3211, 0 }, kind = "npc", name = "BROTHER_OMAD" },
      },
      text = "Return to Brother Omad to finish the quest.",
    },
    goDownLadder = {
      id = "goDownLadder",
      highlights = {
        { coords = { 2561, 3222, 0 }, kind = "object", name = "LADDER_OUTSIDE_TO_UNDERGROUND" },
      },
      text = "Go down the ladder in a circle of stones west of the monastery.",
    },
    goUpLadder = {
      id = "goUpLadder",
      highlights = {
        { coords = { 2561, 9622, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      requires = {
        { id = 90, name = "Child's blanket" },
      },
      text = "Go back up the ladder.",
    },
    grabBlanket = {
      id = "grabBlanket",
      highlights = {
        { coords = { 2570, 9604, 0 }, kind = "tile" },
      },
      requires = {
        { id = 90, name = "Child's blanket" },
      },
      text = "Pick up the Child's blanket in the room to the south.",
    },
    returnToOmadWithBlanket = {
      id = "returnToOmadWithBlanket",
      highlights = {
        { coords = { 2607, 3211, 0 }, kind = "npc", name = "BROTHER_OMAD" },
      },
      requires = {
        { id = 90, name = "Child's blanket" },
      },
      text = "Bring the blanket back to Brother Omad in the monastery.",
    },
    talkToCedric = {
      id = "talkToCedric",
      highlights = {
        { coords = { 2614, 3258, 0 }, kind = "npc", name = "BROTHER_CEDRIC" },
      },
      text = "Talk to Brother Cedric north of the monastery.",
    },
    talkToCedricWithJug = {
      id = "talkToCedricWithJug",
      dialog = { "Yes, I'd be happy to!" },
      highlights = {
        { coords = { 2614, 3258, 0 }, kind = "npc", name = "BROTHER_CEDRIC" },
      },
      requires = {
        { id = 1937, name = "Jug of Water" },
      },
      substeps = {
        { id = "continueTalkingToCedric" },
      },
      text = "Talk to Brother Cedric again.",
    },
    talkToCedricWithLog = {
      id = "talkToCedricWithLog",
      highlights = {
        { coords = { 2614, 3258, 0 }, kind = "npc", name = "BROTHER_CEDRIC" },
      },
      requires = {
        { id = 1511, name = "Logs" },
      },
      text = "Talk to Brother Cedric once again with logs.",
    },
    talkToOmad = {
      id = "talkToOmad",
      dialog = { "Why can't you sleep, what's wrong?", "Yes." },
      highlights = {
        { coords = { 2607, 3211, 0 }, kind = "npc", name = "BROTHER_OMAD" },
      },
      text = "Talk to Brother Omad in the monastery south of East Ardougne.",
    },
    talkToOmadAgain = {
      id = "talkToOmadAgain",
      dialog = { "Is there anything else I can help with?", "Who's Brother Cedric?", "Where should I look?" },
      highlights = {
        { coords = { 2607, 3211, 0 }, kind = "npc", name = "BROTHER_OMAD" },
      },
      text = "Talk to Brother Omad again.",
    },
  },
  steps = {
    { id = "talkToOmad", trackerValue = 0 },
    {
      rules = {
        {
          id = "goUpLadder",
          when = {
            {
              all = {
                { box = { 2559, 9597, 2582, 9623, 0 } },
                { has = 90 },
              },
            },
          },
        },
        {
          id = "returnToOmadWithBlanket",
          when = {
            { has = 90 },
          },
        },
        {
          id = "grabBlanket",
          when = {
            { box = { 2559, 9597, 2582, 9623, 0 } },
          },
        },
        { id = "goDownLadder", when = {} },
      },
      trackerValue = 10,
    },
    { id = "talkToOmadAgain", trackerValue = 20 },
    { id = "talkToCedric", trackerValue = 30 },
    { id = "talkToCedricWithJug", trackerValue = 40 },
    { id = "continueTalkingToCedric", trackerValue = 50 },
    { id = "talkToCedricWithLog", trackerValue = 60 },
    { id = "finishQuest", trackerValue = 70 },
  },
  spec = "1.0",
}
