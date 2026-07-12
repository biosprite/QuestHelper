return {
  id = "monks_friend",
  title = "Monk's Friend",
  series = "No Series",
  members = true,
  difficulty = "Novice",
  length = "Short",
  questPoints = 1,
  age = "Sixth Age",
  release = "2002-05-28",
  start = {
    text = "Talk to Brother Omad in the monastery south of East Ardougne.",
    npc = {
      name = "Brother Omad",
      id = 279
    },
    coords = { 2607, 3211, 0 }
  },
  requirements = {
    quests = {},
    skills = {},
    other = {}
  },
  recommended = {
    skills = {},
    items = {
      {
        name = "Ardougne cloak",
        note = "1 or higher, for teleports to the monastery"
      }
    },
    other = {}
  },
  itemsRequired = {
    {
      name = "Jug of water",
      id = 1937,
      quantity = 1,
      note = "One can be bought from the Yanille cooking shop."
    },
    {
      name = "Logs",
      id = 1511,
      quantity = 1
    }
  },
  itemsOnQuest = {
    {
      name = "Child's blanket",
      id = 90
    }
  },
  enemies = {},
  rewards = {
    questPoints = 1,
    experience = {
      {
        skill = "Woodcutting",
        amount = 2000
      }
    },
    items = {
      {
        name = "Law runes",
        id = 563,
        quantity = 8
      }
    },
    other = {}
  },
  tracker = {
    var = 2370,
    start = 10,
    complete = 80
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Brother Omad in the monastery south of East Ardougne to start the quest.",
      highlights = {
        {
          kind = "npc",
          id = 279,
          name = "Brother Omad",
          coords = { 2607, 3211, 0 }
        }
      },
      dialogue = { "Why can't you sleep?", "[Accept Quest]" }
    },
    {
      number = 2,
      trackerValue = 10,
      text = "Go down the ladder in the circle of stones west of the monastery.",
      highlights = {
        {
          kind = "object",
          id = 20987,
          name = "Ladder",
          coords = { 2561, 3222, 0 }
        }
      }
    },
    {
      number = 3,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              box = { 2559, 9597, 2582, 9623, 0 }
            }
          },
          text = "Pick up the child's blanket in the room to the south.",
          highlights = {
            {
              kind = "item",
              id = 90,
              name = "Child's blanket",
              coords = { 2570, 9604, 0 }
            }
          }
        }
      }
    },
    {
      number = 4,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              has = 90
            }
          },
          text = "Bring the blanket back to Brother Omad in the monastery.",
          highlights = {
            {
              kind = "npc",
              id = 279,
              name = "Brother Omad",
              coords = { 2607, 3211, 0 }
            }
          }
        }
      }
    },
    {
      number = 5,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              box = { 2559, 9597, 2582, 9623, 0 }
            },
            {
              has = 90
            }
          },
          text = "Go back up the ladder.",
          highlights = {
            {
              kind = "object",
              id = 1755,
              name = "Ladder",
              coords = { 2561, 9622, 0 }
            }
          }
        }
      }
    },
    {
      number = 6,
      trackerValue = 20,
      text = "Talk to Brother Omad again about Brother Cedric.",
      highlights = {
        {
          kind = "npc",
          id = 279,
          name = "Brother Omad",
          coords = { 2607, 3211, 0 }
        }
      },
      dialogue = { "Is there anything else I can help with?", "Who's Brother Cedric?", "Where should I look?" }
    },
    {
      number = 7,
      trackerValue = 30,
      text = "Talk to Brother Cedric north of the monastery.",
      highlights = {
        {
          kind = "npc",
          id = 280,
          name = "Brother Cedric",
          coords = { 2614, 3258, 0 }
        }
      }
    },
    {
      number = 8,
      trackerValue = 40,
      text = "Talk to Brother Cedric again with a jug of water.",
      highlights = {
        {
          kind = "npc",
          id = 280,
          name = "Brother Cedric",
          coords = { 2614, 3258, 0 }
        },
        {
          kind = "item",
          id = 1937,
          name = "Jug of water"
        }
      },
      dialogue = { "Yes, I'd be happy to!" }
    },
    {
      number = 9,
      trackerValue = 50,
      text = "Talk to Brother Cedric again.",
      highlights = {
        {
          kind = "npc",
          id = 280,
          name = "Brother Cedric",
          coords = { 2614, 3258, 0 }
        }
      },
      dialogue = { "Yes, I'd be happy to!" }
    },
    {
      number = 10,
      trackerValue = 60,
      text = "Talk to Brother Cedric once again with a set of logs.",
      highlights = {
        {
          kind = "npc",
          id = 280,
          name = "Brother Cedric",
          coords = { 2614, 3258, 0 }
        },
        {
          kind = "item",
          id = 1511,
          name = "Logs"
        }
      }
    },
    {
      number = 11,
      trackerValue = 70,
      text = "Return to Brother Omad to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 279,
          name = "Brother Omad",
          coords = { 2607, 3211, 0 }
        }
      }
    }
  }
}
