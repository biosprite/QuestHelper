return {
  id = "fishing_contest",
  title = "Fishing Contest",
  series = "No Series",
  members = true,
  difficulty = "Novice",
  length = "Short",
  questPoints = 1,
  age = "Fifth Age",
  release = "2002-05-28",
  start = {
    text = "Talk to Vestri just north of Catherby.",
    npc = {
      name = "Vestri",
      id = 3679
    },
    coords = { 2821, 3486, 0 }
  },
  requirements = {
    quests = {},
    skills = {
      {
        skill = "Fishing",
        level = 10,
        boostable = false
      }
    },
    other = {}
  },
  recommended = {
    skills = {},
    items = {
      {
        name = "Combat bracelet",
        note = "Highly recommended!"
      },
      {
        name = "Camelot teleport",
        id = 8010
      }
    },
    other = { "Fairytale II - Cure a Queen started, for fairy ring access" }
  },
  itemsRequired = {
    {
      name = "Coins",
      quantity = 5,
      note = "10 if you buy a fishing rod from Jack."
    },
    {
      name = "Red vine worm",
      id = 25,
      quantity = 1,
      note = "This can be obtained during the quest."
    },
    {
      name = "Garlic",
      id = 1550,
      quantity = 1,
      note = "This can be obtained during the quest."
    },
    {
      name = "Spade",
      id = 952,
      quantity = 1
    },
    {
      name = "Fishing rod",
      id = 307,
      quantity = 1,
      note = "This can be obtained during the quest for 5gp."
    }
  },
  itemsOnQuest = {
    {
      name = "Fishing pass",
      id = 27
    },
    {
      name = "Raw giant carp",
      id = 338
    },
    {
      name = "Fishing trophy",
      id = 26
    }
  },
  enemies = {},
  rewards = {
    questPoints = 1,
    experience = {
      {
        skill = "Fishing",
        amount = 2437
      }
    },
    items = {},
    other = { "Access to the underground White Wolf Mountain passage", "Ability to catch minnows in The Fishing Guild." }
  },
  tracker = {
    var = 2331,
    start = 1,
    complete = 5
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Vestri just north of Catherby to start the quest.",
      highlights = {
        {
          kind = "npc",
          id = 3679,
          name = "Vestri",
          coords = { 2821, 3486, 0 }
        }
      },
      dialogue = { "I was wondering what was down that tunnel?", "Why not?", "If you were my friend I wouldn't mind it.", "Well, let's be friends!", "And how am I meant to do that?", "[Accept Quest]" }
    },
    {
      number = 2,
      trackerValue = 1,
      text = "Enter Hemenster through the gate using your fishing pass.",
      highlights = {
        {
          kind = "object",
          id = 48,
          name = "Gate",
          coords = { 2642, 3441, 0 }
        }
      }
    },
    {
      number = 3,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              ["not"] = {
                has = 307
              }
            },
            {
              has = 25
            }
          },
          text = "Speak to Grandpa Jack to buy a fishing rod. Teleport there with a combat bracelet, or leave McGrubor's Woods via the northern entrance.",
          dialogue = { "Can I buy one of your fishing rods?", "Very fair, I'll buy that rod!" },
          highlights = {
            {
              kind = "npc",
              id = 230,
              name = "Grandpa Jack",
              coords = { 2649, 3451, 0 }
            }
          }
        }
      }
    },
    {
      number = 4,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              has = 307
            }
          },
          text = "Enter Hemenster through the gate using your fishing pass.",
          highlights = {
            {
              kind = "object",
              id = 48,
              name = "Gate",
              coords = { 2642, 3441, 0 }
            }
          }
        }
      }
    },
    {
      number = 5,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              ["not"] = {
                has = 25
              }
            }
          },
          text = "Gather a Red Vine Worm in McGrubor's Woods. Enter via the northern entrance, then use your spade on the red vines.",
          highlights = {
            {
              kind = "object",
              id = 2990,
              name = "Red vine",
              coords = { 2631, 3496, 0 }
            },
            {
              kind = "item",
              id = 952,
              name = "Spade"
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
              ["not"] = {
                varbit = 2051,
                eq = 1
              }
            },
            {
              ["not"] = {
                has = 1550
              }
            }
          },
          text = "Pick up the garlic from the table in Seers' Village. If it is missing it respawns roughly every 30 seconds.",
          highlights = {
            {
              kind = "object",
              id = 25930,
              name = "Table",
              coords = { 2714, 3478, 0 }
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
              box = { 2631, 3434, 2642, 3445, 0 }
            },
            {
              has = 307
            },
            {
              has = 25
            }
          },
          text = "With your fishing rod and Red Vine Worm, speak to Bonzo on the contest grounds to enter the competition.",
          dialogue = { "Pay 5 coins or fish at a fishing spot to start the contest" },
          highlights = {
            {
              kind = "npc",
              id = 225,
              name = "Bonzo",
              coords = { 2641, 3437, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 2,
      text = "Put the garlic into the pipe on the contest grounds.",
      highlights = {
        {
          kind = "object",
          id = 41,
          name = "Pipe",
          coords = { 2638, 3446, 0 }
        },
        {
          kind = "item",
          id = 1550,
          name = "Garlic"
        }
      }
    },
    {
      number = 9,
      trackerValue = 3,
      text = "Catch the winning fish at the fishing spot near the pipes.",
      highlights = {
        {
          kind = "npc",
          id = 234,
          name = "Fishing spot",
          coords = { 2637, 3444, 0 }
        },
        {
          kind = "item",
          id = 307,
          name = "Fishing rod"
        },
        {
          kind = "item",
          id = 25,
          name = "Red vine worm"
        }
      }
    },
    {
      number = 10,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              has = 338
            }
          },
          text = "Speak to Bonzo again with your Raw giant carp to hand in the winning fish.",
          dialogue = { "Give the carp to Bonzo" },
          highlights = {
            {
              kind = "npc",
              id = 225,
              name = "Bonzo",
              coords = { 2641, 3437, 0 }
            },
            {
              kind = "item",
              id = 338,
              name = "Raw giant carp"
            }
          }
        }
      }
    },
    {
      number = 11,
      trackerValue = 4,
      text = "Bring the fishing trophy to Vestri, just north of Catherby, to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 3679,
          name = "Vestri",
          coords = { 2821, 3486, 0 }
        },
        {
          kind = "item",
          id = 26,
          name = "Fishing trophy"
        }
      }
    }
  }
}
