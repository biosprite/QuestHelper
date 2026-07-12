return {
  id = "tower_of_life",
  title = "Tower of Life",
  series = "No Series",
  members = true,
  difficulty = "Intermediate",
  length = "Medium",
  questPoints = 2,
  age = "Fifth Age",
  release = "2007-02-19",
  start = {
    text = "Talk to Effigy outside the Tower of Life, south of Ardougne.",
    npc = {
      name = "Effigy",
      id = 5578
    },
    coords = { 2637, 3218, 0 }
  },
  requirements = {
    quests = {},
    skills = {
      {
        skill = "Construction",
        level = 10
      }
    },
    other = {}
  },
  recommended = {
    skills = {},
    items = {},
    other = {}
  },
  itemsRequired = {
    {
      name = "Beer",
      id = 1917
    },
    {
      name = "Raw chicken",
      id = 2138
    },
    {
      name = "Raw swordfish",
      id = 371
    }
  },
  itemsOnQuest = {
    {
      name = "Hard hat",
      id = 10862
    },
    {
      name = "Builder's shirt",
      id = 10863
    },
    {
      name = "Builder's trousers",
      id = 10864
    },
    {
      name = "Builder's boots",
      id = 10865
    }
  },
  enemies = {},
  rewards = {
    questPoints = 2,
    experience = {
      {
        skill = "Construction",
        amount = 1000
      },
      {
        skill = "Crafting",
        amount = 500
      },
      {
        skill = "Thieving",
        amount = 500
      }
    },
    items = {},
    other = { "Ability to create homunculi and alchemical creatures at the Tower of Life." }
  },
  tracker = {
    var = 9803,
    start = 2,
    complete = 18
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Effigy outside the Tower of Life.",
      highlights = {
        {
          kind = "npc",
          id = 5578,
          name = "Effigy",
          coords = { 2637, 3218, 0 }
        }
      },
      dialogue = { "Sure, why not." }
    },
    {
      number = 2,
      trackerValue = 2,
      text = "Talk to Bonafido, the head builder.",
      highlights = {
        {
          kind = "npc",
          id = 5580,
          name = "Bonafido",
          coords = { 2651, 3228, 0 }
        }
      }
    },
    {
      number = 3,
      trackerValue = 4,
      text = "Get the hard hat from 'Black-eye'.",
      highlights = {
        {
          kind = "npc",
          id = 5589,
          name = "'Black-eye'",
          coords = { 2648, 3226, 0 }
        }
      },
      dialogue = { "Three", "Torn curtains", "10 clay pieces" }
    },
    {
      number = 4,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              has = 10862
            }
          },
          text = "Get the builder's boots.",
          highlights = {
            {
              kind = "npc",
              id = 5590,
              name = "'No fingers'",
              coords = { 2645, 3224, 0 }
            }
          }
        }
      }
    },
    {
      number = 5,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              has = 10862
            },
            {
              has = 10865
            }
          },
          text = "Get the builder's shirt from 'The Guns' by giving him a beer.",
          highlights = {
            {
              kind = "npc",
              id = 5592,
              name = "'The Guns'",
              coords = { 2643, 3226, 0 }
            }
          }
        }
      }
    },
    {
      number = 6,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              has = 10862
            },
            {
              has = 10865
            },
            {
              has = 10863
            }
          },
          text = "Get the builder's trousers from 'No fingers' by pickpocketing him.",
          highlights = {
            {
              kind = "npc",
              id = 5590,
              name = "'No fingers'",
              coords = { 2645, 3224, 0 }
            }
          }
        }
      }
    },
    {
      number = 7,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              has = 10862
            },
            {
              has = 10865
            },
            {
              has = 10863
            },
            {
              has = 10864
            }
          },
          text = "Return to Bonafido with the full builder's outfit.",
          dialogue = { "Tea", "Whistle for attention", "Your legs are getting a bit cold", "Carry on, it'll fix itself" },
          highlights = {
            {
              kind = "npc",
              id = 5580,
              name = "Bonafido",
              coords = { 2651, 3228, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 6,
      text = "Equip the builder's outfit and enter the tower.",
      highlights = {
        {
          kind = "object",
          id = 21814,
          name = "Door",
          coords = { 2649, 3225, 0 }
        }
      }
    },
    {
      number = 9,
      trackerValue = 8,
      text = "Enter the tower.",
      highlights = {
        {
          kind = "object",
          id = 21814,
          name = "Door",
          coords = { 2649, 3225, 0 }
        }
      }
    },
    {
      number = 10,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 0 }
            }
          },
          text = "Get metal sheets from the crate on the ground floor.",
          highlights = {
            {
              kind = "object",
              id = 21913,
              name = "Crate",
              coords = { 2643, 3219, 0 }
            }
          }
        }
      }
    },
    {
      number = 11,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              has = 10873
            }
          },
          text = "Get 4 pressure balls from the crate.",
          highlights = {
            {
              kind = "object",
              id = 21914,
              name = "Crate",
              coords = { 2644, 3216, 0 }
            }
          }
        }
      }
    },
    {
      number = 12,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              has = 10873
            },
            {
              has = 10874
            }
          },
          text = "Get wheels from the crate.",
          highlights = {
            {
              kind = "object",
              id = 21912,
              name = "Crate",
              coords = { 2655, 3217, 0 }
            }
          }
        }
      }
    },
    {
      number = 13,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              has = 10873
            },
            {
              has = 10874
            },
            {
              has = 10875
            }
          },
          text = "Build the pressure machine on the first floor.",
          highlights = {
            {
              kind = "object",
              id = 21873,
              name = "Pressure machine",
              coords = { 2649, 3223, 1 }
            }
          }
        }
      }
    },
    {
      number = 14,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 1
            }
          },
          text = "Calibrate the pressure machine puzzle on the first floor by clicking the wheels.",
          highlights = {
            {
              kind = "object",
              id = 21873,
              name = "Pressure machine",
              coords = { 2649, 3223, 1 }
            }
          }
        }
      }
    },
    {
      number = 15,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 2
            }
          },
          text = "Get 4 pipes from the crate.",
          highlights = {
            {
              kind = "object",
              id = 21909,
              name = "Crate",
              coords = { 2648, 3222, 0 }
            }
          }
        }
      }
    },
    {
      number = 16,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 2
            },
            {
              has = 10871
            }
          },
          text = "Get 5 rings from the crate.",
          highlights = {
            {
              kind = "object",
              id = 21910,
              name = "Crate",
              coords = { 2652, 3222, 0 }
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 2
            },
            {
              has = 10871
            },
            {
              has = 10872
            }
          },
          text = "Get 6 rivets from the crate.",
          highlights = {
            {
              kind = "object",
              id = 21911,
              name = "Crate",
              coords = { 2654, 3220, 0 }
            }
          }
        }
      }
    },
    {
      number = 18,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 2
            },
            {
              has = 10871
            },
            {
              has = 10872
            },
            {
              has = 10866
            }
          },
          text = "Build the pipe machine on the second floor.",
          highlights = {
            {
              kind = "object",
              id = 21943,
              name = "Pipe machine",
              coords = { 2650, 3214, 2 }
            }
          }
        }
      }
    },
    {
      number = 19,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 2
            },
            {
              varbit = "TOL_PIPE_PROG",
              eq = 1
            }
          },
          text = "Calibrate the pipe machine puzzle on the second floor.",
          highlights = {
            {
              kind = "object",
              id = 21943,
              name = "Pipe machine",
              coords = { 2650, 3214, 2 }
            }
          }
        }
      }
    },
    {
      number = 20,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 2
            },
            {
              varbit = "TOL_PIPE_PROG",
              eq = 2
            }
          },
          text = "Get 5 metal bars from the crate on the top floor.",
          highlights = {
            {
              kind = "object",
              id = 21917,
              name = "Crate",
              coords = { 2650, 3212, 0 }
            }
          }
        }
      }
    },
    {
      number = 21,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 2
            },
            {
              varbit = "TOL_PIPE_PROG",
              eq = 2
            },
            {
              has = 10876
            }
          },
          text = "Get 4 binding fluid from the crate on the top floor.",
          highlights = {
            {
              kind = "object",
              id = 21915,
              name = "Crate",
              coords = { 2651, 3213, 0 }
            }
          }
        }
      }
    },
    {
      number = 22,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 2
            },
            {
              varbit = "TOL_PIPE_PROG",
              eq = 2
            },
            {
              has = 10876
            },
            {
              has = 10870
            }
          },
          text = "Build the cage on the top floor of the tower.",
          highlights = {
            {
              kind = "object",
              id = 21941,
              name = "Cage",
              coords = { 2649, 3218, 3 }
            }
          }
        }
      }
    },
    {
      number = 23,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_PRES_PROG",
              eq = 2
            },
            {
              varbit = "TOL_PIPE_PROG",
              eq = 2
            },
            {
              varbit = "TOL_CAGE_PROG",
              eq = 1
            }
          },
          text = "Assemble the cage puzzle on the top floor.",
          highlights = {
            {
              kind = "object",
              id = 21941,
              name = "Cage",
              coords = { 2649, 3218, 3 }
            }
          }
        }
      }
    },
    {
      number = 24,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              varbit = "TOL_CAGE_STATE",
              eq = 1
            }
          },
          text = "The tower is fixed. Return to the ground floor and talk to Effigy.",
          highlights = {
            {
              kind = "npc",
              id = 5578,
              name = "Effigy",
              coords = { 2637, 3218, 0 }
            }
          }
        }
      }
    },
    {
      number = 25,
      trackerValue = 10,
      text = "Enter the tower.",
      highlights = {
        {
          kind = "object",
          id = 21814,
          name = "Door",
          coords = { 2649, 3225, 0 }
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
              box = { 2643, 3212, 2655, 3224, 0 }
            }
          },
          text = "Go upstairs.",
          highlights = {
            {
              kind = "object",
              id = 21871,
              name = "Stairs",
              coords = { 2645, 3220, 0 }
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
              box = { 2643, 3212, 2655, 3224, 1 }
            }
          },
          text = "Go upstairs.",
          highlights = {
            {
              kind = "object",
              id = 21871,
              name = "Stairs",
              coords = { 2653, 3220, 1 }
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
              box = { 2643, 3212, 2655, 3224, 2 }
            }
          },
          text = "Go upstairs.",
          highlights = {
            {
              kind = "object",
              id = 17974,
              name = "Ladder",
              coords = { 2647, 3221, 2 }
            }
          }
        }
      }
    },
    {
      number = 29,
      trackerValue = 11,
      text = "Talk to Effigy on the ground floor.",
      highlights = {
        {
          kind = "npc",
          id = 5578,
          name = "Effigy",
          coords = { 2637, 3218, 0 }
        }
      }
    },
    {
      number = 30,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 1 }
            }
          },
          text = "Go downstairs.",
          highlights = {
            {
              kind = "object",
              id = 21872,
              name = "Gap",
              coords = { 2645, 3220, 1 }
            }
          }
        }
      }
    },
    {
      number = 31,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 2 }
            }
          },
          text = "Go downstairs.",
          highlights = {
            {
              kind = "object",
              id = 21872,
              name = "Gap",
              coords = { 2653, 3220, 2 }
            }
          }
        }
      }
    },
    {
      number = 32,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 3 }
            }
          },
          text = "Go downstairs.",
          highlights = {
            {
              kind = "object",
              id = 17975,
              name = "Ladder",
              coords = { 2647, 3221, 3 }
            }
          }
        }
      }
    },
    {
      number = 33,
      trackerValue = 12,
      text = "Enter the tower.",
      highlights = {
        {
          kind = "object",
          id = 21814,
          name = "Door",
          coords = { 2649, 3225, 0 }
        }
      }
    },
    {
      number = 34,
      trackerValue = 12,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 0 }
            }
          },
          text = "Go upstairs.",
          highlights = {
            {
              kind = "object",
              id = 21871,
              name = "Stairs",
              coords = { 2645, 3220, 0 }
            }
          }
        }
      }
    },
    {
      number = 35,
      trackerValue = 12,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 1 }
            }
          },
          text = "Go upstairs.",
          highlights = {
            {
              kind = "object",
              id = 21871,
              name = "Stairs",
              coords = { 2653, 3220, 1 }
            }
          }
        }
      }
    },
    {
      number = 36,
      trackerValue = 12,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 2 }
            }
          },
          text = "Go upstairs.",
          highlights = {
            {
              kind = "object",
              id = 17974,
              name = "Ladder",
              coords = { 2647, 3221, 2 }
            }
          }
        }
      }
    },
    {
      number = 37,
      trackerValue = 12,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 3 }
            }
          },
          text = "Talk to the homunculus at the top of the tower.",
          dialogue = { "Get some logs and a tinderbox.", "By ignition of gas in their belly as they exhale.", "Fletching, Crafting, Smithing.", "Bury them.", "Run, run as fast as you can.", "People mix together ingredients in vials. The nutrients will help you.", "Take a rune stone to an altar and use a talisman." },
          highlights = {
            {
              kind = "npc",
              id = 5583,
              name = "Homunculus",
              coords = { 2649, 3218, 3 }
            }
          }
        }
      }
    },
    {
      number = 38,
      trackerValue = 16,
      text = "Talk to Effigy on the ground floor.",
      highlights = {
        {
          kind = "npc",
          id = 5578,
          name = "Effigy",
          coords = { 2637, 3218, 0 }
        }
      }
    },
    {
      number = 39,
      trackerValue = 16,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 1 }
            }
          },
          text = "Go downstairs.",
          highlights = {
            {
              kind = "object",
              id = 21872,
              name = "Gap",
              coords = { 2645, 3220, 1 }
            }
          }
        }
      }
    },
    {
      number = 40,
      trackerValue = 16,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 2 }
            }
          },
          text = "Go downstairs.",
          highlights = {
            {
              kind = "object",
              id = 21872,
              name = "Gap",
              coords = { 2653, 3220, 2 }
            }
          }
        }
      }
    },
    {
      number = 41,
      trackerValue = 16,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 3 }
            }
          },
          text = "Go downstairs.",
          highlights = {
            {
              kind = "object",
              id = 17975,
              name = "Ladder",
              coords = { 2647, 3221, 3 }
            }
          }
        }
      }
    },
    {
      number = 42,
      trackerValue = 17,
      text = "Enter the tower.",
      highlights = {
        {
          kind = "object",
          id = 21814,
          name = "Door",
          coords = { 2649, 3225, 0 }
        }
      }
    },
    {
      number = 43,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 2643, 3212, 2655, 3224, 0 }
            }
          },
          text = "Go down the trapdoor to the basement.",
          highlights = {
            {
              kind = "object",
              id = 21944,
              name = "Trapdoor",
              coords = { 2648, 3212, 0 }
            }
          }
        }
      }
    },
    {
      number = 44,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3010, 4354, 3068, 4412, 0 }
            }
          },
          text = "Talk to the homunculus to finish the quest.",
          highlights = {
            {
              kind = "npc",
              id = 5581,
              name = "Homunculus",
              coords = { 3040, 4400, 0 }
            }
          }
        }
      }
    }
  }
}
