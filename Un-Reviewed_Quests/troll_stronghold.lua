return {
  id = "troll_stronghold",
  title = "Troll Stronghold",
  series = "Troll",
  members = true,
  difficulty = "Intermediate",
  length = "Medium",
  questPoints = 1,
  age = "Fifth Age",
  release = "2004-08-24",
  start = {
    text = "Talk to Denulth in Burthorpe to start the quest.",
    npc = {
      name = "Denulth",
      id = 1060
    },
    coords = { 2895, 3528, 0 }
  },
  requirements = {
    quests = {
      {
        id = "death_plateau",
        title = "Death Plateau"
      }
    },
    skills = {
      {
        skill = "Agility",
        level = 15,
        boostable = true
      }
    },
    other = {}
  },
  recommended = {
    skills = {},
    items = {
      {
        name = "Games necklace"
      },
      {
        name = "Food and prayer potions"
      },
      {
        name = "Magic or ranged gear for safe spotting"
      }
    },
    other = { "47+ Agility is recommended for the mountain shortcuts, letting you avoid the thrower trolls on the path to the Stronghold." }
  },
  itemsRequired = {
    {
      name = "Climbing boots or 12 coins",
      note = "Climbing boots, or 12 coins to buy a pair from Tenzing."
    }
  },
  itemsOnQuest = {
    {
      name = "Prison key",
      id = 3135
    },
    {
      name = "Cell key 1",
      id = 3136,
      note = "Godric's cell key, dropped by Twig."
    },
    {
      name = "Cell key 2",
      id = 3137,
      note = "Eadgar's cell key, dropped by Berry."
    }
  },
  enemies = {
    {
      name = "Dad",
      level = 101,
      note = "Safespottable."
    },
    {
      name = "Troll General",
      level = 113,
      note = "Safespottable."
    }
  },
  rewards = {
    questPoints = 1,
    experience = {},
    items = {
      {
        name = "Law Talisman",
        id = 1458,
        quantity = 1
      }
    },
    other = { "Ability to make Law Runes", "Access to Trollheim and the Troll Stronghold", "Access to the God Wars Dungeon" }
  },
  tracker = {
    var = 2347,
    start = 10,
    complete = 50
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Denulth in Burthorpe to start the quest.",
      highlights = {
        {
          kind = "npc",
          id = 1060,
          name = "Denulth",
          coords = { 2895, 3528, 0 }
        }
      },
      dialogue = { "How goes your fight with the trolls?", "Is there anything I can do to help?", "[Accept Quest]" }
    },
    {
      number = 2,
      trackerValue = 10,
      text = "Get climbing boots, or buy a pair from Tenzing for 12 coins. Follow the path west of Burthorpe to Tenzing's hut and continue south.",
      highlights = {
        {
          kind = "npc",
          id = 1071,
          name = "Tenzing",
          coords = { 2820, 3555, 0 }
        }
      },
      dialogue = { "Can I buy some Climbing boots?", "OK, sounds good." }
    },
    {
      number = 3,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              box = { 2814, 3553, 2822, 3562, 0 }
            }
          },
          text = "Climb over the stile north of Tenzing.",
          highlights = {
            {
              kind = "object",
              id = 3730,
              name = "Stile",
              coords = { 2817, 3563, 0 }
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
              any = {
                {
                  box = { 2814, 3563, 2823, 3593, 0 }
                },
                {
                  box = { 2824, 3589, 2831, 3599, 0 }
                },
                {
                  box = { 2832, 3595, 2836, 3603, 0 }
                },
                {
                  box = { 2837, 3601, 2843, 3607, 0 }
                },
                {
                  box = { 2844, 3607, 2876, 3611, 0 }
                }
              }
            }
          },
          text = "Follow the path until you reach some rocks, then climb over them with climbing boots equipped.",
          highlights = {
            {
              kind = "object",
              id = 3748,
              name = "Rocks",
              coords = { 2856, 3612, 0 }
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
              box = { 2822, 3613, 2896, 3637, 0 }
            }
          },
          text = "Follow the path east until you enter the arena.",
          highlights = {
            {
              kind = "object",
              id = 78759,
              name = "Path",
              coords = { 2897, 3619, 0 }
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
              box = { 2897, 3598, 2924, 3628, 0 }
            }
          },
          text = "Fight Dad until he gives up. You can safe spot him from the gate you entered through.",
          dialogue = { "I accept your challenge!" },
          highlights = {
            {
              kind = "npc",
              id = 1125,
              name = "Dad",
              coords = { 2913, 3617, 0 }
            }
          }
        }
      }
    },
    {
      number = 7,
      trackerValue = 20,
      text = "Follow the path around Trollheim to the Stronghold's entrance. Watch for thrower trolls along the way and use Protect from Ranged.",
      highlights = {
        {
          kind = "object",
          id = 3771,
          name = "Stronghold entrance",
          coords = { 2839, 3690, 0 }
        }
      }
    },
    {
      number = 8,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              box = { 2904, 10019, 2927, 10035, 0 }
            }
          },
          text = "Leave through the cave's north exit.",
          highlights = {
            {
              kind = "object",
              id = 3758,
              name = "Cave exit",
              coords = { 2907, 10037, 0 }
            }
          }
        }
      }
    },
    {
      number = 9,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              box = { 2898, 3629, 2927, 3644, 0 }
            }
          },
          text = "Enter the cave entrance to the north.",
          highlights = {
            {
              kind = "object",
              id = 3757,
              name = "Cave",
              coords = { 2904, 3645, 0 }
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              box = { 2897, 3598, 2924, 3628, 0 }
            }
          },
          text = "Leave the arena and continue through the cave to the north.",
          highlights = {
            {
              kind = "object",
              id = 78760,
              name = "Cave",
              coords = { 2916, 3629, 0 }
            }
          }
        }
      }
    },
    {
      number = 11,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              box = { 2820, 10048, 2862, 10110, 1 }
            }
          },
          text = "Go back up the stairs.",
          highlights = {
            {
              kind = "object",
              id = 3788,
              name = "Stairs",
              coords = { 2843, 10109, 1 }
            }
          }
        }
      }
    },
    {
      number = 12,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              box = { 2820, 10048, 2862, 10110, 2 }
            }
          },
          text = "Enter the west rooms and kill a Troll General for a prison key, then pick it up.",
          highlights = {
            {
              kind = "npc",
              id = 1115,
              name = "Troll General",
              coords = { 2830, 10086, 2 }
            }
          }
        }
      }
    },
    {
      number = 13,
      trackerValue = 30,
      text = "Make your way down to the prison.",
      highlights = {
        {
          kind = "object",
          id = 3789,
          name = "Stairs",
          coords = { 2853, 10108, 1 }
        }
      }
    },
    {
      number = 14,
      trackerValue = 30,
      rules = {
        {
          when = {
            {
              box = { 2820, 10048, 2862, 10110, 2 }
            }
          },
          text = "Climb down the north staircase.",
          highlights = {
            {
              kind = "object",
              id = 3789,
              name = "Staircase",
              coords = { 2844, 10109, 2 }
            }
          }
        }
      }
    },
    {
      number = 15,
      trackerValue = 30,
      rules = {
        {
          when = {
            {
              box = { 2820, 10048, 2862, 10110, 1 }
            }
          },
          text = "Go through the prison door.",
          highlights = {
            {
              kind = "object",
              id = 3780,
              name = "Prison door",
              coords = { 2848, 10107, 1 }
            }
          }
        }
      }
    },
    {
      number = 16,
      trackerValue = 30,
      rules = {
        {
          when = {
            {
              box = { 2848, 10104, 2857, 10110, 1 }
            }
          },
          text = "Climb down the stairs to the prison.",
          highlights = {
            {
              kind = "object",
              id = 3789,
              name = "Stairs",
              coords = { 2853, 10108, 1 }
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 30,
      rules = {
        {
          when = {
            {
              box = { 2822, 10049, 2859, 10110, 0 }
            }
          },
          text = "Pickpocket or kill Berry for Eadgar's cell key, then pick it up.",
          highlights = {
            {
              kind = "npc",
              id = 1129,
              name = "Berry",
              coords = { 2833, 10083, 0 }
            }
          }
        }
      }
    },
    {
      number = 18,
      trackerValue = 30,
      rules = {
        {
          when = {
            {
              box = { 2822, 10049, 2859, 10110, 0 }
            },
            {
              has = 3137
            }
          },
          text = "Unlock Eadgar's cell.",
          highlights = {
            {
              kind = "object",
              id = 3765,
              name = "Cell door",
              coords = { 2832, 10082, 0 }
            }
          }
        }
      }
    },
    {
      number = 19,
      trackerValue = 40,
      text = "Talk to Dunstan in north-east Burthorpe to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 1082,
          name = "Dunstan",
          coords = { 2919, 3574, 0 }
        }
      }
    },
    {
      number = 20,
      trackerValue = 40,
      rules = {
        {
          when = {
            {
              box = { 2822, 10049, 2859, 10110, 0 }
            }
          },
          text = "Pickpocket or kill Twig for Godric's cell key, then pick it up.",
          highlights = {
            {
              kind = "npc",
              id = 1128,
              name = "Twig",
              coords = { 2833, 10079, 0 }
            }
          }
        }
      }
    },
    {
      number = 21,
      trackerValue = 40,
      rules = {
        {
          when = {
            {
              box = { 2822, 10049, 2859, 10110, 0 }
            },
            {
              has = 3136
            }
          },
          text = "Unlock Godric's cell.",
          highlights = {
            {
              kind = "object",
              id = 3767,
              name = "Cell door",
              coords = { 2832, 10078, 0 }
            }
          }
        }
      }
    },
    {
      number = 22,
      trackerValue = 40,
      rules = {
        {
          when = {
            {
              varbit = "TROLL_FREED_EADGAR",
              eq = 1
            },
            {
              var = 2347,
              eq = 40
            },
            {
              box = { 2900, 3560, 2934, 3585, 0 }
            }
          },
          text = "Talk to Dunstan in north-east Burthorpe to finish the quest.",
          highlights = {
            {
              kind = "npc",
              id = 1082,
              name = "Dunstan",
              coords = { 2919, 3574, 0 }
            }
          }
        }
      }
    }
  }
}
