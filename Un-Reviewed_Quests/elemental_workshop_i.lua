return {
  id = "elemental_workshop_i",
  title = "Elemental Workshop I",
  series = "Elemental Workshop",
  members = true,
  difficulty = "Intermediate",
  length = "Short",
  questPoints = 1,
  age = "Sixth Age",
  release = "2004-06-02",
  start = {
    text = "Search the bookcase in the building in Seers' Village and read the battered book.",
    coords = { 2716, 3482, 0 }
  },
  requirements = {
    quests = {},
    skills = {
      {
        skill = "Mining",
        level = 20
      },
      {
        skill = "Smithing",
        level = 20
      },
      {
        skill = "Crafting",
        level = 20
      }
    },
    other = {
      {
        text = "Able to defeat an Earth elemental (level 35)."
      }
    }
  },
  recommended = {
    skills = {},
    items = {
      {
        name = "Combat gear"
      }
    },
    other = {}
  },
  itemsRequired = {
    {
      name = "Knife",
      id = 946
    },
    {
      name = "Any pickaxe"
    },
    {
      name = "Needle",
      id = 1733,
      note = "Costume needle does not work; can be obtained during the quest."
    },
    {
      name = "Thread",
      id = 1734
    },
    {
      name = "Leather",
      id = 1741,
      note = "Can be obtained during the quest."
    },
    {
      name = "Hammer"
    },
    {
      name = "Coal",
      id = 453,
      quantity = 4
    }
  },
  itemsOnQuest = {
    {
      name = "Battered book",
      id = 2886
    },
    {
      name = "Slashed book",
      id = 9715
    },
    {
      name = "Elemental ore",
      id = 2892
    },
    {
      name = "Elemental bar",
      id = 2893
    },
    {
      name = "Stone bowl",
      id = 2888
    }
  },
  enemies = {
    {
      name = "Earth elemental",
      level = 35,
      note = "Spawns when you mine an elemental rock."
    }
  },
  rewards = {
    questPoints = 1,
    experience = {
      {
        skill = "Crafting",
        amount = 5000
      },
      {
        skill = "Smithing",
        amount = 5000
      }
    },
    items = {
      {
        name = "Elemental shield",
        id = 2890,
        quantity = 1
      }
    },
    other = { "Access to the Elemental Workshop.", "Ability to craft and wield elemental equipment." }
  },
  tracker = {
    var = 2675,
    start = 2,
    complete = 1048576
  },
  steps = {
    {
      number = 1,
      text = "Search the marked bookcase in Seers' Village.",
      highlights = {
        {
          kind = "object",
          id = 26113,
          name = "Bookcase",
          coords = { 2716, 3482, 0 }
        }
      }
    },
    {
      number = 2,
      rules = {
        {
          when = {
            {
              has = 2886
            }
          },
          text = "Read the battered book.",
          highlights = {
            {
              kind = "item",
              id = 2886,
              name = "Battered book"
            }
          }
        }
      }
    },
    {
      number = 3,
      rules = {
        {
          when = {
            {
              var = 2675,
              bits = { 1, 1 },
              eq = 1
            }
          },
          text = "Search the bookcase in Seers' Village for another book.",
          highlights = {
            {
              kind = "object",
              id = 26113,
              name = "Bookcase",
              coords = { 2716, 3482, 0 }
            }
          }
        }
      }
    },
    {
      number = 4,
      rules = {
        {
          when = {
            {
              var = 2675,
              bits = { 1, 1 },
              eq = 1
            },
            {
              has = 2886
            }
          },
          text = "Use a knife on the battered book to slash it open.",
          highlights = {
            {
              kind = "item",
              id = 946,
              name = "Knife"
            }
          }
        }
      }
    },
    {
      number = 5,
      rules = {
        {
          when = {
            {
              var = 2675,
              bits = { 1, 1 },
              eq = 1
            },
            {
              has = 9715
            }
          },
          text = "Open the odd wall north of the bookcase.",
          highlights = {
            {
              kind = "object",
              id = 26115,
              name = "Odd wall",
              coords = { 2709, 3495, 0 }
            }
          }
        }
      }
    },
    {
      number = 6,
      rules = {
        {
          when = {
            {
              var = 2675,
              bits = { 1, 1 },
              eq = 1
            },
            {
              box = { 2709, 3496, 2711, 3498, 0 }
            }
          },
          text = "Climb down the staircase.",
          highlights = {
            {
              kind = "object",
              id = 3415,
              name = "Spiral staircase",
              coords = { 2711, 3498, 0 }
            }
          }
        }
      }
    },
    {
      number = 7,
      rules = {
        {
          when = {
            {
              var = 2675,
              bits = { 15, 15 },
              eq = 1
            }
          },
          text = "Open the odd wall and climb down to the workshop.",
          highlights = {
            {
              kind = "object",
              id = 26115,
              name = "Odd wall",
              coords = { 2709, 3495, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      rules = {
        {
          when = {
            {
              var = 2675,
              bits = { 15, 15 },
              eq = 1
            },
            {
              box = { 2709, 3496, 2711, 3498, 0 }
            }
          },
          text = "Climb down the staircase.",
          highlights = {
            {
              kind = "object",
              id = 3415,
              name = "Spiral staircase",
              coords = { 2711, 3498, 0 }
            }
          }
        }
      }
    },
    {
      number = 9,
      rules = {
        {
          when = {
            {
              var = 2675,
              bits = { 15, 15 },
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            }
          },
          text = "Turn the marked water control in the north room.",
          highlights = {
            {
              kind = "object",
              id = 3403,
              name = "Water control",
              coords = { 2726, 9908, 0 }
            }
          }
        }
      }
    },
    {
      number = 10,
      rules = {
        {
          when = {
            {
              var = 2675,
              bits = { 15, 15 },
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            },
            {
              varbit = "ELEMENTAL_WORKSHOP_GATE2",
              eq = 1
            }
          },
          text = "Turn the other marked water control in the north room.",
          highlights = {
            {
              kind = "object",
              id = 3404,
              name = "Water control",
              coords = { 2713, 9908, 0 }
            }
          }
        }
      }
    },
    {
      number = 11,
      rules = {
        {
          when = {
            {
              var = 2675,
              bits = { 15, 15 },
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            },
            {
              varbit = "ELEMENTAL_WORKSHOP_GATE2",
              eq = 1
            },
            {
              varbit = "ELEMENTAL_WORKSHOP_GATE1",
              eq = 1
            }
          },
          text = "Pull the lever in the north room.",
          highlights = {
            {
              kind = "object",
              id = 3406,
              name = "Lever",
              coords = { 2722, 9906, 0 }
            }
          }
        }
      }
    },
    {
      number = 12,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_SWITCH",
              eq = 1
            }
          },
          text = "Open the odd wall and climb down to the workshop.",
          highlights = {
            {
              kind = "object",
              id = 26115,
              name = "Odd wall",
              coords = { 2709, 3495, 0 }
            }
          }
        }
      }
    },
    {
      number = 13,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_SWITCH",
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            }
          },
          text = "Search the stacked crates in the west room for a needle.",
          highlights = {
            {
              kind = "object",
              id = 3395,
              name = "Crates",
              coords = { 2700, 9887, 0 }
            }
          }
        }
      }
    },
    {
      number = 14,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_SWITCH",
              eq = 1
            },
            {
              has = 1733
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            }
          },
          text = "Search the marked crate for some leather.",
          highlights = {
            {
              kind = "object",
              id = 3394,
              name = "Crate",
              coords = { 2717, 9894, 0 }
            }
          }
        }
      }
    },
    {
      number = 15,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_SWITCH",
              eq = 1
            },
            {
              has = 1733
            },
            {
              any = {
                {
                  varbit = "ELEMENTAL_WORKSHOP_LEATHER",
                  eq = 1
                },
                {
                  has = 1741
                }
              }
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            }
          },
          text = "Repair the bellows in the east room with the needle, thread and leather.",
          highlights = {
            {
              kind = "object",
              id = 3407,
              name = "Bellows",
              coords = { 2735, 9884, 0 }
            }
          }
        }
      }
    },
    {
      number = 16,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_SWITCH",
              eq = 1
            },
            {
              has = 1733
            },
            {
              any = {
                {
                  varbit = "ELEMENTAL_WORKSHOP_LEATHER",
                  eq = 1
                },
                {
                  has = 1741
                }
              }
            },
            {
              varbit = "ELEMENTAL_WORKSHOP_BELLOWS",
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            }
          },
          text = "Pull the lever next to the bellows in the east room.",
          highlights = {
            {
              kind = "object",
              id = 3409,
              name = "Lever",
              coords = { 2734, 9887, 0 }
            }
          }
        }
      }
    },
    {
      number = 17,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_BELLOWS_SWITCH",
              eq = 1
            }
          },
          text = "Open the odd wall and climb down to the workshop.",
          highlights = {
            {
              kind = "object",
              id = 26115,
              name = "Odd wall",
              coords = { 2709, 3495, 0 }
            }
          }
        }
      }
    },
    {
      number = 18,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_BELLOWS_SWITCH",
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            }
          },
          text = "Search the boxes in the north-east of the central room for a stone bowl.",
          highlights = {
            {
              kind = "object",
              id = 3397,
              name = "Boxes",
              coords = { 2724, 9894, 0 }
            }
          }
        }
      }
    },
    {
      number = 19,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_BELLOWS_SWITCH",
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            },
            {
              has = 2888
            }
          },
          text = "Use the stone bowl on the lava trough in the south room.",
          highlights = {
            {
              kind = "object",
              id = 18520,
              name = "Lava trough",
              coords = { 2717, 9871, 0 }
            }
          }
        }
      }
    },
    {
      number = 20,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_BELLOWS_SWITCH",
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            },
            {
              has = 2889
            }
          },
          text = "Use the lava-filled bowl on the furnace.",
          highlights = {
            {
              kind = "object",
              id = 3410,
              name = "Furnace",
              coords = { 2726, 9875, 0 }
            }
          }
        }
      }
    },
    {
      number = 21,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_FIRE",
              eq = 1
            }
          },
          text = "Open the odd wall and climb down to the workshop.",
          highlights = {
            {
              kind = "object",
              id = 26115,
              name = "Odd wall",
              coords = { 2709, 3495, 0 }
            }
          }
        }
      }
    },
    {
      number = 22,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_FIRE",
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            }
          },
          text = "Mine an elemental rock in the west room, kill the earth elemental, and pick up the elemental ore.",
          highlights = {
            {
              kind = "npc",
              id = 4911,
              name = "Elemental rock",
              coords = { 2703, 9894, 0 }
            }
          }
        }
      }
    },
    {
      number = 23,
      rules = {
        {
          when = {
            {
              varbit = "ELEMENTAL_WORKSHOP_FIRE",
              eq = 1
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            },
            {
              has = 2892
            }
          },
          text = "Use the elemental ore and 4 coal on the furnace in the south room to forge an elemental bar.",
          highlights = {
            {
              kind = "object",
              id = 3410,
              name = "Furnace",
              coords = { 2726, 9875, 0 }
            }
          }
        }
      }
    },
    {
      number = 24,
      rules = {
        {
          when = {
            {
              has = 2893
            }
          },
          text = "Open the odd wall and climb down to the workshop.",
          highlights = {
            {
              kind = "object",
              id = 26115,
              name = "Odd wall",
              coords = { 2709, 3495, 0 }
            }
          }
        }
      }
    },
    {
      number = 25,
      rules = {
        {
          when = {
            {
              has = 2893
            },
            {
              box = { 2682, 9862, 2747, 9927, 0 }
            }
          },
          text = "Use the elemental bar on a workbench to smith the elemental shield.",
          highlights = {
            {
              kind = "object",
              id = 3402,
              name = "Workbench",
              coords = { 2717, 9888, 0 }
            }
          }
        }
      }
    }
  }
}
