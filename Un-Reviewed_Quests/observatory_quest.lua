return {
  id = "observatory_quest",
  title = "Observatory Quest",
  series = "No Series",
  members = true,
  difficulty = "Intermediate",
  length = "Medium",
  questPoints = 2,
  age = "Sixth Age",
  release = "2003-03-17",
  start = {
    text = "Talk to the Observatory professor north of Castle Wars.",
    npc = {
      name = "Observatory professor",
      id = 488
    },
    coords = { 2442, 3186, 0 }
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
        name = "Ring of dueling"
      },
      {
        name = "Antipoison",
        note = "There is a spawn of superantipoison near the Observatory."
      },
      {
        name = "Food"
      }
    },
    other = {}
  },
  itemsRequired = {
    {
      name = "Plank",
      id = 960,
      quantity = 3
    },
    {
      name = "Bronze bar",
      id = 2349,
      quantity = 1
    },
    {
      name = "Molten glass",
      id = 1775,
      quantity = 1
    }
  },
  itemsOnQuest = {
    {
      name = "Lens mould",
      id = 602
    },
    {
      name = "Observatory lens",
      id = 603
    },
    {
      name = "Goblin kitchen key",
      id = 601,
      note = "Found on the goblin guard in the dungeon, or check your bank."
    }
  },
  enemies = {
    {
      name = "Goblin guard",
      level = 42,
      note = "Can be lured onto the marked tile north of the gate instead of being killed."
    }
  },
  rewards = {
    questPoints = 2,
    experience = {
      {
        skill = "Crafting",
        amount = 2250
      }
    },
    items = {},
    other = { "A reward depending on which constellation you observed." }
  },
  tracker = {
    var = 2796,
    start = 1,
    complete = 7
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to the Observatory professor north of Castle Wars.",
      highlights = {
        {
          kind = "npc",
          id = 488,
          name = "Observatory professor",
          coords = { 2442, 3186, 0 }
        },
        {
          kind = "item",
          id = 960,
          name = "Plank"
        },
        {
          kind = "item",
          id = 1775,
          name = "Molten glass"
        },
        {
          kind = "item",
          id = 2349,
          name = "Bronze bar"
        }
      },
      dialogue = { "Talk about the Observatory Quest.", "An Observatory?", "[Accept Quest]" }
    },
    {
      number = 2,
      trackerValue = 1,
      text = "Give the professor 3 planks.",
      highlights = {
        {
          kind = "npc",
          id = 488,
          name = "Observatory professor",
          coords = { 2442, 3186, 0 }
        },
        {
          kind = "item",
          id = 960,
          name = "Plank"
        }
      },
      dialogue = { "Talk about the Observatory Quest." }
    },
    {
      number = 3,
      trackerValue = 2,
      text = "Give the professor a bronze bar.",
      highlights = {
        {
          kind = "npc",
          id = 488,
          name = "Observatory professor",
          coords = { 2442, 3186, 0 }
        },
        {
          kind = "item",
          id = 2349,
          name = "Bronze bar"
        }
      },
      dialogue = { "Talk about the Observatory Quest." }
    },
    {
      number = 4,
      trackerValue = 3,
      text = "Give the professor some molten glass.",
      highlights = {
        {
          kind = "npc",
          id = 488,
          name = "Observatory professor",
          coords = { 2442, 3186, 0 }
        },
        {
          kind = "item",
          id = 1775,
          name = "Molten glass"
        }
      },
      dialogue = { "Talk about the Observatory Quest." }
    },
    {
      number = 5,
      trackerValue = 4,
      text = "Enter the dungeon east of the Professor.",
      highlights = {
        {
          kind = "object",
          id = 25432,
          name = "Staircase",
          coords = { 2458, 3186, 0 }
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
              box = { 2295, 9340, 2370, 9410, 0 }
            }
          },
          text = "Search only the marked chests in the dungeon. Unmarked chests contain monsters and may poison you.",
          highlights = {
            {
              kind = "object",
              id = 25385,
              name = "Chest"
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
              box = { 2295, 9340, 2370, 9410, 0 }
            },
            {
              any = {
                {
                  has = 601
                },
                {
                  varbit = "OBSERVATORY_GATELOCK",
                  eq = 1
                }
              }
            }
          },
          text = "Deal with the sleeping guard to the north, either killing him or luring him onto the marked tile, then search the goblin stove.",
          highlights = {
            {
              kind = "npc",
              id = 6122,
              name = "Goblin guard",
              coords = { 2327, 9394, 0 }
            },
            {
              kind = "object",
              id = 25442,
              name = "Stove",
              coords = { 2327, 9389, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              varbit = "OBSERVATORY_MOULD_PRES",
              eq = 1
            }
          },
          text = "Give the professor the lens mould. If you don't have it, check your bank.",
          dialogue = { "Talk about the Observatory Quest." },
          highlights = {
            {
              kind = "npc",
              id = 488,
              name = "Observatory professor",
              coords = { 2442, 3186, 0 }
            },
            {
              kind = "item",
              id = 602,
              name = "Lens mould"
            }
          }
        }
      }
    },
    {
      number = 9,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              box = { 2295, 9340, 2370, 9410, 0 }
            },
            {
              varbit = "OBSERVATORY_MOULD_PRES",
              eq = 1
            }
          },
          text = "Climb the stairs back to the surface.",
          highlights = {
            {
              kind = "object",
              id = 25429,
              name = "Staircase",
              coords = { 2355, 9396, 0 }
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 5,
      text = "Enter the dungeon east of the Professor.",
      highlights = {
        {
          kind = "object",
          id = 25432,
          name = "Staircase",
          coords = { 2458, 3186, 0 }
        }
      }
    },
    {
      number = 11,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              box = { 2295, 9340, 2370, 9410, 0 }
            },
            {
              varbit = "OBSERVATORY_GATELOCK",
              eq = 1
            }
          },
          text = "Deal with the sleeping guard to the north, either killing him or luring him onto the marked tile, then search the goblin stove.",
          highlights = {
            {
              kind = "npc",
              id = 6122,
              name = "Goblin guard",
              coords = { 2327, 9394, 0 }
            },
            {
              kind = "object",
              id = 25442,
              name = "Stove",
              coords = { 2327, 9389, 0 }
            }
          }
        }
      }
    },
    {
      number = 12,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              varbit = "OBSERVATORY_MOULD_PRES",
              eq = 1
            }
          },
          text = "Use the molten glass on the mould.",
          highlights = {
            {
              kind = "item",
              id = 1775,
              name = "Molten glass"
            },
            {
              kind = "item",
              id = 602,
              name = "Lens mould"
            }
          }
        }
      }
    },
    {
      number = 13,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              box = { 2295, 9340, 2370, 9410, 0 }
            },
            {
              varbit = "OBSERVATORY_MOULD_PRES",
              eq = 1
            }
          },
          text = "Climb the stairs back to the surface.",
          highlights = {
            {
              kind = "object",
              id = 25429,
              name = "Staircase",
              coords = { 2355, 9396, 0 }
            }
          }
        }
      }
    },
    {
      number = 14,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              has = 603
            }
          },
          text = "Give the professor the lens mould and lens.",
          dialogue = { "Talk about the Observatory quest." },
          highlights = {
            {
              kind = "npc",
              id = 488,
              name = "Observatory professor",
              coords = { 2442, 3186, 0 }
            },
            {
              kind = "item",
              id = 602,
              name = "Lens mould"
            },
            {
              kind = "item",
              id = 603,
              name = "Observatory lens"
            }
          }
        }
      }
    },
    {
      number = 15,
      trackerValue = 6,
      text = "Enter the dungeon east of the Professor.",
      highlights = {
        {
          kind = "object",
          id = 25432,
          name = "Staircase",
          coords = { 2458, 3186, 0 }
        }
      }
    },
    {
      number = 16,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              box = { 2295, 9340, 2370, 9410, 0 }
            }
          },
          text = "Follow the dungeon around anti-clockwise to a staircase, then climb it.",
          highlights = {
            {
              kind = "object",
              id = 25429,
              name = "Staircase",
              coords = { 2335, 9352, 0 }
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              box = { 2433, 3154, 2448, 3169, 0 }
            }
          },
          text = "Climb up the stairs in the observatory.",
          highlights = {
            {
              kind = "object",
              id = 25431,
              name = "Staircase",
              coords = { 2444, 3160, 0 }
            }
          }
        }
      }
    },
    {
      number = 18,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              box = { 2433, 3154, 2448, 3169, 1 }
            }
          },
          text = "Use the telescope.",
          highlights = {
            {
              kind = "object",
              id = 25591,
              name = "Telescope",
              coords = { 2441, 3162, 1 }
            }
          }
        }
      }
    },
    {
      number = 19,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              varbit = "CUTSCENE_STATUS",
              eq = 1
            },
            {
              any = {
                {
                  box = { 2433, 3154, 2448, 3169, 0 }
                },
                {
                  box = { 2433, 3154, 2448, 3169, 1 }
                }
              }
            }
          },
          text = "Watch the cutscene.",
          highlights = {}
        }
      }
    },
    {
      number = 20,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              varbit = "OBSERVATORY_SCOPELOOKED",
              eq = 1
            },
            {
              box = { 2433, 3154, 2448, 3169, 1 }
            }
          },
          text = "Tell the professor which constellation you observed through the telescope.",
          highlights = {
            {
              kind = "npc",
              id = 488,
              name = "Observatory professor",
              coords = { 2440, 3159, 1 }
            }
          }
        }
      }
    }
  }
}
