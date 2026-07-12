return {
  id = "recruitment_drive",
  title = "Recruitment Drive",
  series = "Temple Knight",
  members = true,
  difficulty = "Intermediate",
  length = "Medium",
  questPoints = 1,
  age = "Fifth Age",
  release = "2005-06-27",
  start = {
    text = "Talk to Sir Tiffy Cashien in Falador Park, then Sir Amik Varze on the second floor of Falador Castle.",
    npc = {
      name = "Sir Amik Varze",
      id = 608
    },
    coords = { 2960, 3339, 2 }
  },
  requirements = {
    quests = {
      {
        id = "black_knights_fortress",
        title = "Black Knights' Fortress"
      },
      {
        id = "druidic_ritual",
        title = "Druidic Ritual"
      }
    },
    skills = {},
    other = {
      {
        text = "Able to survive the combat challenge (a Fadli / knight around level 40)."
      }
    }
  },
  recommended = {
    skills = {},
    items = {},
    other = {}
  },
  itemsRequired = {},
  itemsOnQuest = {},
  enemies = {
    {
      name = "Combat challenger",
      note = "Fought unarmed in Sir Kuam Ferentse's room."
    }
  },
  rewards = {
    questPoints = 1,
    experience = {
      {
        skill = "Prayer",
        amount = 1000
      },
      {
        skill = "Agility",
        amount = 1000
      },
      {
        skill = "Herblore",
        amount = 1000
      }
    },
    items = {
      {
        name = "Basic Temple Knight helm",
        id = 5574,
        quantity = 1
      }
    },
    other = { "Access to the Temple Knight training grounds." }
  },
  tracker = {
    var = 2508,
    start = 1,
    complete = 2
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Climb the staircase in Falador Castle.",
      highlights = {
        {
          kind = "object",
          id = 11729,
          name = "Staircase",
          coords = { 2955, 3338, 0 }
        }
      }
    },
    {
      number = 2,
      trackerValue = 0,
      rules = {
        {
          when = {
            {
              box = { 2954, 3335, 2966, 3343, 1 }
            }
          },
          text = "Climb the next staircase.",
          highlights = {
            {
              kind = "object",
              id = 11729,
              name = "Staircase",
              coords = { 2960, 3336, 1 }
            }
          }
        }
      }
    },
    {
      number = 3,
      trackerValue = 0,
      rules = {
        {
          when = {
            {
              box = { 2955, 3334, 2964, 3342, 2 }
            }
          },
          text = "Talk to Sir Amik Varze.",
          dialogue = { "I seek a quest!", "[Accept Quest]" },
          highlights = {
            {
              kind = "npc",
              id = 608,
              name = "Sir Amik Varze",
              coords = { 2960, 3339, 2 }
            }
          }
        }
      }
    },
    {
      number = 4,
      trackerValue = 1,
      text = "Wait to be teleported to the next challenge room.",
      highlights = {
        {
          kind = "npc",
          id = 2290,
          name = "Teleporter",
          coords = { 2458, 4948, 0 }
        }
      },
      dialogue = { "Yes, let's go!" }
    },
    {
      number = 5,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2453, 4958, 2466, 4970, 0 }
            }
          },
          text = "Sir Kuam Ferentse's room: defeat the combat challenger with no weapons or armour, then leave.",
          highlights = {
            {
              kind = "npc",
              id = 2285,
              name = "Combat challenger",
              coords = { 2459, 4964, 0 }
            }
          }
        }
      }
    },
    {
      number = 6,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2469, 4968, 2492, 4980, 0 }
            }
          },
          text = "Sir Spishyus' room: follow the recipe on the chemical shelves to cast a key mould and make a key that opens the door.",
          highlights = {
            {
              kind = "object",
              id = 7333,
              name = "Chemical shelves",
              coords = { 2475, 4968, 0 }
            }
          }
        }
      }
    },
    {
      number = 7,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2445, 4974, 2461, 4987, 0 }
            }
          },
          text = "The Lady's room: memorise the coloured statue sequence, then reproduce it on the table to open the door.",
          highlights = {
            {
              kind = "object",
              id = 7303,
              name = "Statue",
              coords = { 2451, 4980, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2438, 4952, 2448, 4962, 0 }
            }
          },
          text = "Sir Ren Itchood's room: solve his anagram to answer the riddle and open the door.",
          highlights = {
            {
              kind = "object",
              id = 7323,
              name = "Exit door",
              coords = { 2443, 4952, 0 }
            }
          }
        }
      }
    },
    {
      number = 9,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2446, 4934, 2457, 4946, 0 }
            }
          },
          text = "Ms Hynn Terprett's room: read the book, then answer her logic questions correctly.",
          highlights = {
            {
              kind = "object",
              id = 7327,
              name = "Bookshelf",
              coords = { 2451, 4934, 0 }
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2471, 4954, 2481, 4960, 0 }
            }
          },
          text = "Sir Tinley's room: do NOT move. Stand still until he lets you pass — moving fails the test.",
          highlights = {
            {
              kind = "object",
              id = 7317,
              name = "Exit door",
              coords = { 2476, 4954, 0 }
            }
          }
        }
      }
    },
    {
      number = 11,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2466, 4936, 2480, 4947, 0 }
            }
          },
          text = "Miss Cheevers' room: cross to the exit following the safe path, avoiding the trapped tiles.",
          highlights = {
            {
              kind = "object",
              id = 7274,
              name = "Exit door",
              coords = { 2473, 4936, 0 }
            }
          }
        }
      }
    }
  }
}
