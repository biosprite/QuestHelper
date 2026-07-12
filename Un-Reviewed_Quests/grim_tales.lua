return {
  id = "grim_tales",
  title = "Grim Tales",
  series = "No Series",
  members = true,
  difficulty = "Master",
  length = "Medium",
  questPoints = 1,
  age = "Sixth Age",
  release = "2007-06-04",
  start = {
    text = "Talk to Sylas in Taverley.",
    npc = {
      name = "Sylas",
      id = 5987
    },
    coords = { 2892, 3454, 0 }
  },
  requirements = {
    quests = {
      {
        id = "witchs_house",
        title = "Witch's House"
      }
    },
    skills = {
      {
        skill = "Farming",
        level = 45,
        boostable = true
      },
      {
        skill = "Herblore",
        level = 52,
        boostable = true
      },
      {
        skill = "Thieving",
        level = 58,
        boostable = true
      },
      {
        skill = "Agility",
        level = 59,
        boostable = true
      },
      {
        skill = "Woodcutting",
        level = 71,
        boostable = true
      }
    },
    other = {
      {
        text = "Able to defeat Glod (level 138)."
      }
    }
  },
  recommended = {
    skills = {},
    items = {},
    other = {}
  },
  itemsRequired = {
    {
      name = "Door key",
      id = 2409,
      quantity = 1,
      note = "You can get another from the pot outside the Witch's House."
    },
    {
      name = "Tarromin potion (unf)",
      id = 95,
      quantity = 2
    },
    {
      name = "Seed dibber",
      id = 5343,
      quantity = 1
    },
    {
      name = "Watering can with at least 1 use",
      quantity = 1,
      note = "Gricollers' can is also valid."
    },
    {
      name = "Any axe",
      quantity = 1
    },
    {
      name = "Combat gear and food",
      note = "For the fight with Glod."
    }
  },
  itemsOnQuest = {
    {
      name = "Griffin feather",
      id = 11196
    },
    {
      name = "Rupert's helmet",
      id = 11199
    },
    {
      name = "Miazrqa's pendant",
      id = 11197
    },
    {
      name = "Shrunk ogleroot",
      id = 11205
    },
    {
      name = "Shrink-me-quick",
      id = 11204
    },
    {
      name = "Magic beans",
      id = 11211
    },
    {
      name = "Golden goblin",
      id = 11210
    }
  },
  enemies = {
    {
      name = "Glod",
      level = 138,
      note = "Fought at the top of the bean stalk."
    }
  },
  rewards = {
    questPoints = 1,
    experience = {
      {
        skill = "Farming",
        amount = 10000
      },
      {
        skill = "Herblore",
        amount = 15000
      },
      {
        skill = "Constitution",
        amount = 5000
      },
      {
        skill = "Woodcutting",
        amount = 60000
      },
      {
        skill = "Agility",
        amount = 25000
      },
      {
        skill = "Thieving",
        amount = 25000
      }
    },
    items = {
      {
        name = "A Dwarven Helmet",
        id = 11200,
        quantity = 1
      }
    },
    other = {}
  },
  tracker = {
    var = 2726,
    start = 1,
    complete = 60
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Sylas in Taverley to start the quest.",
      highlights = {
        {
          kind = "npc",
          id = 5987,
          name = "Sylas",
          coords = { 2892, 3454, 0 }
        }
      },
      dialogue = { "[Accept Quest]" }
    },
    {
      number = 2,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              has = 11196
            }
          },
          text = "Bring the griffin feather to Sylas in Taverley.",
          highlights = {
            {
              kind = "npc",
              id = 5987,
              name = "Sylas",
              coords = { 2892, 3454, 0 }
            },
            {
              kind = "item",
              id = 11196,
              name = "Griffin feather"
            }
          }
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
              varbit = "GRIM_GRIFFIN_ASLEEP",
              eq = 1
            }
          },
          text = "Steal a feather from Grimgnash.",
          highlights = {
            {
              kind = "object",
              id = 24841,
              name = "Feather pile",
              coords = { 2864, 3510, 0 }
            }
          }
        }
      }
    },
    {
      number = 4,
      trackerValue = 10,
      text = "Talk to Grimgnash in the north east of White Wolf Mountain and tell him the tale to lull him to sleep.",
      highlights = {
        {
          kind = "npc",
          id = 5989,
          name = "Grimgnash",
          coords = { 2862, 3511, 0 }
        }
      },
      dialogue = { "I heard you were a great and mighty Griffin!", "There once was graveyard filled with undead.", "There lived a skeleton named Skullrot.", "Skullrot was insane!", "Skullrot hungrily grabbed the gnome's hair.", "Started to strangle the poor gnome." }
    },
    {
      number = 5,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_GIVEN_FEATHER",
              eq = 1
            },
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 5
            },
            {
              box = { 2966, 3460, 2970, 3464, 0 }
            }
          },
          text = "Talk to the drain pipe again.",
          highlights = {
            {
              kind = "object",
              id = 24723,
              name = "Drain pipe",
              coords = { 2966, 3465, 0 }
            }
          }
        }
      }
    },
    {
      number = 6,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_GIVEN_FEATHER",
              eq = 1
            },
            {
              box = { 2966, 3460, 2970, 3464, 0 }
            }
          },
          text = "Talk to the drain pipe.",
          highlights = {
            {
              kind = "object",
              id = 24723,
              name = "Drain pipe",
              coords = { 2966, 3465, 0 }
            }
          }
        }
      }
    },
    {
      number = 7,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_GIVEN_FEATHER",
              eq = 1
            }
          },
          text = "Climb over the crumbling wall of the tower south east of Goblin Village.",
          highlights = {
            {
              kind = "object",
              id = 24749,
              name = "Crumbling wall",
              coords = { 2971, 3462, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 10
            },
            {
              box = { 2966, 3465, 2972, 3473, 2 }
            },
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 15
            }
          },
          text = "Climb down the beard.",
          highlights = {
            {
              kind = "object",
              id = 24774,
              name = "Window",
              coords = { 2968, 3467, 2 }
            }
          }
        }
      }
    },
    {
      number = 9,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 10
            },
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 15
            }
          },
          text = "Talk to Miazrqa outside the watchtower.",
          dialogue = { "Your second-cousin, twice removed?", "I need a key for the house.", "I should be off, I think." },
          highlights = {
            {
              kind = "npc",
              id = 5988,
              name = "Miazrqa",
              coords = { 2968, 3473, 0 }
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 10
            },
            {
              box = { 2966, 3465, 2972, 3473, 2 }
            }
          },
          text = "Talk to Rupert the beard through the window.",
          highlights = {
            {
              kind = "object",
              id = 24774,
              name = "Window",
              coords = { 2968, 3467, 2 }
            }
          }
        }
      }
    },
    {
      number = 11,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 10
            },
            {
              box = { 2966, 3460, 2970, 3464, 0 }
            },
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 10
            }
          },
          text = "Climb the beard.",
          highlights = {
            {
              kind = "object",
              id = 24776,
              name = "Beard",
              coords = { 2968, 3464, 0 }
            }
          }
        }
      }
    },
    {
      number = 12,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 20
            },
            {
              box = { 2897, 9870, 2909, 9878, 0 }
            },
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            }
          },
          text = "Right-click search the piano.",
          highlights = {
            {
              kind = "object",
              id = 24881,
              name = "Grand piano",
              coords = { 2908, 9870, 0 }
            }
          }
        }
      }
    },
    {
      number = 13,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 20
            },
            {
              box = { 2897, 9870, 2909, 9878, 0 }
            },
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 20
            }
          },
          text = "Play the piano. Press upper E-F-E-D-C, then lower A-E-G-A.",
          highlights = {
            {
              kind = "object",
              id = 24881,
              name = "Grand piano",
              coords = { 2908, 9870, 0 }
            }
          }
        }
      }
    },
    {
      number = 14,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 20
            },
            {
              box = { 2901, 3466, 2907, 3476, 0 }
            },
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 20
            }
          },
          text = "Go down the ladder to the basement.",
          highlights = {
            {
              kind = "object",
              id = 24718,
              name = "Ladder",
              coords = { 2907, 3476, 0 }
            }
          }
        }
      }
    },
    {
      number = 15,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 20
            },
            {
              varbit = "GRIM_DWARFQUEST",
              gte = 20
            }
          },
          text = "Enter the Witch's House.",
          highlights = {
            {
              kind = "object",
              id = 2861,
              name = "Door",
              coords = { 2900, 3473, 0 }
            },
            {
              kind = "item",
              id = 2409,
              name = "Door key"
            }
          }
        }
      }
    },
    {
      number = 16,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2276, 5539, 2284, 5556, 3 }
            }
          },
          text = "Take the pendant and return to Miazrqa.",
          highlights = {
            {
              kind = "object",
              id = 24886,
              name = "Pendant",
              coords = { 2279, 5555, 3 }
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2276, 5524, 2283, 5545, 2 }
            }
          },
          text = "Climb the nails in the north east of the room.",
          highlights = {
            {
              kind = "object",
              id = 24795,
              name = "Nails",
              coords = { 2284, 5542, 2 }
            }
          }
        }
      }
    },
    {
      number = 18,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2263, 5513, 2284, 5532, 3 }
            }
          },
          text = "Climb down the nails in the north east of the room.",
          highlights = {
            {
              kind = "object",
              id = 24796,
              name = "Nails",
              coords = { 2283, 5530, 3 }
            }
          }
        }
      }
    },
    {
      number = 19,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2263, 5514, 2277, 5520, 2 }
            }
          },
          text = "Climb the nails in the south of the room.",
          highlights = {
            {
              kind = "object",
              id = 24795,
              name = "Nails",
              coords = { 2270, 5515, 2 }
            }
          }
        }
      }
    },
    {
      number = 20,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2262, 5514, 2284, 5556, 1 }
            }
          },
          text = "Climb up the nails in the south west of the room.",
          highlights = {
            {
              kind = "object",
              id = 24795,
              name = "Nails",
              coords = { 2268, 5520, 1 }
            }
          }
        }
      }
    },
    {
      number = 21,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2274, 5521, 2286, 5557, 0 }
            }
          },
          text = "Climb the nails in the north east of the room.",
          highlights = {
            {
              kind = "object",
              id = 24795,
              name = "Nails",
              coords = { 2282, 5543, 0 }
            }
          }
        }
      }
    },
    {
      number = 22,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2263, 5516, 2276, 5519, 0 }
            }
          },
          text = "Go back up the nails.",
          highlights = {
            {
              kind = "object",
              id = 24795,
              name = "Nails",
              coords = { 2268, 5515, 0 }
            }
          }
        }
      }
    },
    {
      number = 23,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2276, 5549, 2285, 5560, 2 }
            }
          },
          text = "Go back down the nails.",
          highlights = {
            {
              kind = "object",
              id = 24796,
              name = "Nails",
              coords = { 2277, 5551, 2 }
            }
          }
        }
      }
    },
    {
      number = 24,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2901, 3466, 2907, 3476, 0 }
            },
            {
              has = 11204
            }
          },
          text = "Stand in the south room and drink the Shrink-me-quick potion.",
          highlights = {
            {
              kind = "item",
              id = 11204,
              name = "Shrink-me-quick"
            }
          }
        }
      }
    },
    {
      number = 25,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              box = { 2897, 9870, 2909, 9878, 0 }
            },
            {
              has = 11204
            }
          },
          text = "Climb back up the ladder out of the basement.",
          highlights = {
            {
              kind = "object",
              id = 24717,
              name = "Ladder",
              coords = { 2907, 9876, 0 }
            }
          }
        }
      }
    },
    {
      number = 26,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              has = 11204
            }
          },
          text = "Return to the Witch's House with your shrinking potion.",
          highlights = {
            {
              kind = "object",
              id = 2861,
              name = "Door",
              coords = { 2900, 3473, 0 }
            }
          }
        }
      }
    },
    {
      number = 27,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_PIANO_USED",
              eq = 1
            },
            {
              varbit = "GRIM_HEAD_FOUND",
              eq = 1
            }
          },
          text = "Add a shrunk ogleroot to both of your tarromin potions (unf). You will need the second potion later in the quest.",
          highlights = {
            {
              kind = "item",
              id = 95,
              name = "Tarromin potion (unf)"
            },
            {
              kind = "item",
              id = 11205,
              name = "Shrunk ogleroot"
            }
          }
        }
      }
    },
    {
      number = 28,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_HAVE_PENDANT",
              eq = 1
            },
            {
              has = 11199
            }
          },
          text = "Bring Rupert's helmet to Sylas in Taverley.",
          highlights = {
            {
              kind = "npc",
              id = 5987,
              name = "Sylas",
              coords = { 2892, 3454, 0 }
            },
            {
              kind = "item",
              id = 11199,
              name = "Rupert's helmet"
            }
          }
        }
      }
    },
    {
      number = 29,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_HAVE_PENDANT",
              eq = 1
            },
            {
              varbit = "GRIM_DWARF_VIS",
              eq = 1
            }
          },
          text = "Talk to Rupert the beard to get his helmet.",
          highlights = {
            {
              kind = "npc",
              id = 5999,
              name = "Rupert",
              coords = { 2968, 3475, 0 }
            }
          }
        }
      }
    },
    {
      number = 30,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_HAVE_PENDANT",
              eq = 1
            },
            {
              varbit = "GRIM_DWARFQUEST",
              eq = 25
            }
          },
          text = "Talk to Miazrqa outside the watchtower.",
          highlights = {
            {
              kind = "npc",
              id = 5988,
              name = "Miazrqa",
              coords = { 2968, 3473, 0 }
            }
          }
        }
      }
    },
    {
      number = 31,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_HAVE_PENDANT",
              eq = 1
            },
            {
              varbit = "GRIM_HAVE_PENDANT",
              eq = 1
            }
          },
          text = "Return the pendant to Miazrqa.",
          highlights = {
            {
              kind = "npc",
              id = 5988,
              name = "Miazrqa",
              coords = { 2968, 3473, 0 }
            },
            {
              kind = "item",
              id = 11197,
              name = "Miazrqa's pendant"
            }
          }
        }
      }
    },
    {
      number = 32,
      trackerValue = 12,
      text = "Talk to Sylas in Taverley.",
      highlights = {
        {
          kind = "npc",
          id = 5987,
          name = "Sylas",
          coords = { 2892, 3454, 0 }
        }
      }
    },
    {
      number = 33,
      trackerValue = 20,
      text = "Plant the magic beans in the earth mound in south east Taverley.",
      highlights = {
        {
          kind = "object",
          id = 24884,
          name = "Bean stalk",
          coords = { 2922, 3425, 0 }
        },
        {
          kind = "item",
          id = 11211,
          name = "Magic beans"
        },
        {
          kind = "item",
          id = 5343,
          name = "Seed dibber"
        }
      }
    },
    {
      number = 34,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_STALK_STATE",
              eq = 1
            }
          },
          text = "Use your watering can on the magic beans you just planted in the earth mound.",
          highlights = {
            {
              kind = "object",
              id = 24884,
              name = "Bean stalk",
              coords = { 2922, 3425, 0 }
            }
          }
        }
      }
    },
    {
      number = 35,
      trackerValue = 30,
      text = "Climb the bean stalk, ready to fight Glod.",
      highlights = {
        {
          kind = "object",
          id = 24884,
          name = "Bean stalk",
          coords = { 2922, 3425, 0 }
        }
      }
    },
    {
      number = 36,
      trackerValue = 30,
      rules = {
        {
          when = {
            {
              box = { 2130, 5522, 2156, 5547, 3 }
            }
          },
          text = "Kill Glod.",
          highlights = {
            {
              kind = "npc",
              id = 5996,
              name = "Glod"
            }
          }
        }
      }
    },
    {
      number = 37,
      trackerValue = 30,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_GIANT_DEAD",
              eq = 1
            }
          },
          text = "Climb the bean stalk for another golden goblin.",
          highlights = {
            {
              kind = "object",
              id = 24884,
              name = "Bean stalk",
              coords = { 2922, 3425, 0 }
            }
          }
        }
      }
    },
    {
      number = 38,
      trackerValue = 30,
      rules = {
        {
          when = {
            {
              box = { 2130, 5522, 2156, 5547, 3 }
            },
            {
              varbit = "GRIM_GIANT_DEAD",
              eq = 1
            }
          },
          text = "Pick up the golden goblin.",
          highlights = {
            {
              kind = "item",
              id = 11210,
              name = "Golden goblin"
            }
          }
        }
      }
    },
    {
      number = 39,
      trackerValue = 30,
      rules = {
        {
          when = {
            {
              has = 11210
            }
          },
          text = "Bring the golden goblin to Sylas in Taverley.",
          highlights = {
            {
              kind = "npc",
              id = 5987,
              name = "Sylas",
              coords = { 2892, 3454, 0 }
            },
            {
              kind = "item",
              id = 11210,
              name = "Golden goblin"
            }
          }
        }
      }
    },
    {
      number = 40,
      trackerValue = 40,
      text = "Use a Shrink-me-quick potion on the bean stalk.",
      highlights = {
        {
          kind = "object",
          id = 24884,
          name = "Bean stalk",
          coords = { 2922, 3425, 0 }
        },
        {
          kind = "item",
          id = 11204,
          name = "Shrink-me-quick"
        }
      }
    },
    {
      number = 41,
      trackerValue = 40,
      rules = {
        {
          when = {
            {
              varbit = "GRIM_STALK_STATE",
              eq = 3
            }
          },
          text = "Chop down the bean stalk.",
          highlights = {
            {
              kind = "object",
              id = 24884,
              name = "Bean stalk",
              coords = { 2922, 3425, 0 }
            }
          }
        }
      }
    },
    {
      number = 42,
      trackerValue = 50,
      text = "Talk to Sylas in Taverley to complete the quest.",
      highlights = {
        {
          kind = "npc",
          id = 5987,
          name = "Sylas",
          coords = { 2892, 3454, 0 }
        }
      }
    }
  }
}
