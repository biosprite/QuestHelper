return {
  id = "scorpion_catcher",
  title = "Scorpion Catcher",
  series = "No Series",
  members = true,
  difficulty = "Intermediate",
  length = "Short",
  questPoints = 1,
  age = "Sixth Age",
  release = "2002-03-25",
  start = {
    text = "Speak to Thormac on the top floor of the Sorcerer's Tower, south of Seers' Village.",
    npc = {
      name = "Thormac",
      id = 389
    },
    coords = { 2702, 3405, 3 }
  },
  requirements = {
    quests = {
      {
        id = "alfred_grimhands_barcrawl",
        title = "Alfred Grimhand's Barcrawl"
      }
    },
    skills = {
      {
        skill = "Prayer",
        level = 31
      }
    },
    other = {
      {
        text = "The ability to run past level 172 black demons and level 64 poison spiders."
      }
    }
  },
  recommended = {
    skills = {
      {
        skill = "Agility",
        level = 70
      }
    },
    items = {
      {
        name = "Anti-dragon shield or dragonfire shield"
      },
      {
        name = "Antipoison"
      },
      {
        name = "Food"
      },
      {
        name = "Falador teleport",
        id = 8009
      },
      {
        name = "Camelot teleport",
        id = 8010
      },
      {
        name = "Games necklace"
      },
      {
        name = "Charged glory or combat bracelet"
      }
    },
    other = {}
  },
  itemsRequired = {
    {
      name = "Dusty key",
      note = "Not needed with level 70 Agility; can be obtained during the quest."
    }
  },
  itemsOnQuest = {
    {
      name = "Scorpion cage",
      id = 456
    },
    {
      name = "Jail key",
      id = 1591
    }
  },
  enemies = {
    {
      name = "Jailer",
      note = "Killed for the jail key."
    }
  },
  rewards = {
    questPoints = 1,
    experience = {
      {
        skill = "Strength",
        amount = 6625
      }
    },
    items = {},
    other = { "Ability to have Thormac turn a battlestaff into a mystic staff for 40,000 coins." }
  },
  tracker = {
    var = 2747,
    start = 1,
    complete = 6
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Climb to the top of the Sorcerer's Tower, south of Seers' Village.",
      highlights = {
        {
          kind = "object",
          id = 1747,
          name = "Ladder",
          coords = { 2701, 3408, 0 }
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
              box = { 2699, 3402, 2705, 3408, 1 }
            }
          },
          text = "Climb the ladder.",
          highlights = {
            {
              kind = "object",
              id = 1747,
              name = "Ladder",
              coords = { 2704, 3403, 1 }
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
              box = { 2699, 3402, 2705, 3408, 2 }
            }
          },
          text = "Climb the ladder to the top floor.",
          highlights = {
            {
              kind = "object",
              id = 1747,
              name = "Ladder",
              coords = { 2699, 3405, 2 }
            }
          }
        }
      }
    },
    {
      number = 4,
      trackerValue = 0,
      rules = {
        {
          when = {
            {
              box = { 2699, 3402, 2705, 3408, 3 }
            }
          },
          text = "Speak to Thormac.",
          dialogue = { "[Accept Quest]" },
          highlights = {
            {
              kind = "npc",
              id = 389,
              name = "Thormac",
              coords = { 2702, 3405, 3 }
            }
          }
        }
      }
    },
    {
      number = 5,
      trackerValue = 1,
      text = "Speak to a Seer in Seers' Village.",
      highlights = {
        {
          kind = "npc",
          id = 388,
          name = "Seer",
          coords = { 2710, 3484, 0 }
        }
      },
      dialogue = { "Talk about Scorpion Catcher", "Your friend Thormac sent me to speak to you." }
    },
    {
      number = 6,
      trackerValue = 2,
      text = "Return to Thormac at the top of the Sorcerer's Tower to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 389,
          name = "Thormac",
          coords = { 2702, 3405, 3 }
        }
      }
    },
    {
      number = 7,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              has = 459
            }
          },
          text = "Enter the Barbarian Outpost.",
          highlights = {
            {
              kind = "object",
              id = 2115,
              name = "Gate",
              coords = { 2545, 3570, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              has = 459
            },
            {
              box = { 2546, 3560, 2555, 3573, 0 }
            }
          },
          text = "Use the scorpion cage on the scorpion.",
          highlights = {
            {
              kind = "npc",
              id = 386,
              name = "Scorpion",
              coords = { 2553, 3570, 0 }
            }
          }
        }
      }
    },
    {
      number = 9,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 457
                },
                {
                  has = 458
                }
              }
            }
          },
          text = "Enter the Edgeville Monastery and go upstairs.",
          highlights = {
            {
              kind = "object",
              id = 2641,
              name = "Ladder",
              coords = { 3057, 3483, 0 }
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 457
                },
                {
                  has = 458
                }
              }
            },
            {
              box = { 3043, 3481, 3060, 3499, 1 }
            }
          },
          text = "Use the scorpion cage on the scorpion.",
          highlights = {
            {
              kind = "npc",
              id = 387,
              name = "Scorpion",
              coords = { 3049, 3485, 1 }
            }
          }
        }
      }
    },
    {
      number = 11,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 456
                },
                {
                  has = 460
                },
                {
                  has = 461
                },
                {
                  has = 462
                }
              }
            }
          },
          text = "Go to Taverley Dungeon. The gate to the deeper dungeon needs the dusty key.",
          highlights = {
            {
              kind = "object",
              id = 20987,
              name = "Ladder",
              coords = { 2884, 3397, 0 }
            }
          }
        }
      }
    },
    {
      number = 12,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 456
                },
                {
                  has = 460
                },
                {
                  has = 461
                },
                {
                  has = 462
                }
              }
            },
            {
              box = { 2816, 9668, 2973, 9855, 0 }
            }
          },
          text = "Reach the Black Knights' base and kill the Jailer on the east side for a jail key.",
          highlights = {
            {
              kind = "npc",
              id = 201,
              name = "Jailer",
              coords = { 2930, 9692, 0 }
            }
          }
        }
      }
    },
    {
      number = 13,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 456
                },
                {
                  has = 460
                },
                {
                  has = 461
                },
                {
                  has = 462
                }
              }
            },
            {
              box = { 2816, 9668, 2973, 9855, 0 }
            },
            {
              has = 1591
            }
          },
          text = "Use the jail key on the south door and talk to Velrak the Explorer for a dusty key, then open the gate to the deeper dungeon.",
          dialogue = { "So... do you know anywhere good to explore?", "Yes please!" },
          highlights = {
            {
              kind = "npc",
              id = 798,
              name = "Velrak the Explorer",
              coords = { 2930, 9685, 0 }
            }
          }
        }
      }
    },
    {
      number = 14,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 456
                },
                {
                  has = 460
                },
                {
                  has = 461
                },
                {
                  has = 462
                }
              }
            },
            {
              box = { 2816, 9668, 2973, 9855, 0 }
            },
            {
              skill = "Agility",
              gte = 70
            }
          },
          text = "Squeeze through the obstacle pipe.",
          highlights = {
            {
              kind = "object",
              id = 9293,
              name = "Obstacle pipe",
              coords = { 2888, 9799, 0 }
            }
          }
        }
      }
    },
    {
      number = 15,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 456
                },
                {
                  has = 460
                },
                {
                  has = 461
                },
                {
                  has = 462
                }
              }
            },
            {
              box = { 2816, 9668, 2973, 9855, 0 }
            },
            {
              skill = "Agility",
              gte = 80
            }
          },
          text = "Cross the strange floor.",
          highlights = {
            {
              kind = "object",
              id = 9294,
              name = "Strange floor",
              coords = { 2879, 9813, 0 }
            }
          }
        }
      }
    },
    {
      number = 16,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 456
                },
                {
                  has = 460
                },
                {
                  has = 461
                },
                {
                  has = 462
                }
              }
            },
            {
              box = { 2816, 9760, 2928, 9856, 0 }
            }
          },
          text = "Search the old wall.",
          highlights = {
            {
              kind = "object",
              id = 2117,
              name = "Old wall",
              coords = { 2875, 9799, 0 }
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 456
                },
                {
                  has = 460
                },
                {
                  has = 461
                },
                {
                  has = 462
                }
              }
            },
            {
              box = { 2874, 9793, 2880, 9798, 0 }
            }
          },
          text = "Use the scorpion cage on the scorpion.",
          highlights = {
            {
              kind = "npc",
              id = 385,
              name = "Scorpion",
              coords = { 2875, 9796, 0 }
            }
          }
        }
      }
    }
  }
}
