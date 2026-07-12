return {
  id = "witchs_house",
  title = "Witch's House",
  series = "No Series",
  members = false,
  difficulty = "Novice",
  length = "Short",
  questPoints = 4,
  age = "Fifth Age",
  release = "2002-02-27",
  start = {
    text = "Talk to the Boy in Taverley to start the quest.",
    npc = {
      name = "Boy",
      id = 895
    },
    coords = { 2928, 3456, 0 }
  },
  requirements = {
    quests = {},
    skills = {},
    other = {
      {
        text = "Able to defeat the Witch's experiment (levels 19, 30, 42 and 53)."
      }
    }
  },
  recommended = {
    skills = {},
    items = {},
    other = { "At least 2 free inventory slots." }
  },
  itemsRequired = {
    {
      name = "Cheese",
      id = 1985,
      note = "Bring spares in case you mess up."
    },
    {
      name = "Leather gloves",
      id = 1059,
      note = "Can be obtained during the quest."
    },
    {
      name = "Combat gear and food for monsters up to level 53"
    }
  },
  itemsOnQuest = {
    {
      name = "Door key",
      id = 2409
    },
    {
      name = "Magnet",
      id = 2410
    },
    {
      name = "Witch's diary",
      id = 2408
    },
    {
      name = "Key",
      id = 2411
    },
    {
      name = "Ball",
      id = 2407
    }
  },
  enemies = {
    {
      name = "Witch's experiment",
      note = "Four forms, levels 19, 30, 42 and 53. The last two forms can be safe-spotted from the crate in the south of the shed."
    }
  },
  rewards = {
    questPoints = 4,
    experience = {
      {
        skill = "Constitution",
        amount = 6325
      }
    },
    items = {},
    other = {}
  },
  tracker = {
    var = 2276,
    start = 1,
    complete = 7
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to the Boy in Taverley to start the quest.",
      highlights = {
        {
          kind = "npc",
          id = 895,
          name = "Boy",
          coords = { 2928, 3456, 0 }
        }
      },
      dialogue = { "What's the matter?", "Ok, I'll see what I can do.", "Yes." }
    },
    {
      number = 2,
      trackerValue = 1,
      text = "Look under the potted plant just outside the witch's house for the door key.",
      highlights = {
        {
          kind = "object",
          id = 2867,
          name = "Potted plant",
          coords = { 2900, 3474, 0 }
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
              has = 2409
            }
          },
          text = "Enter the witch's house.",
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
      number = 4,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2900, 3466, 2907, 3476, 1 }
            }
          },
          text = "Go back downstairs.",
          highlights = {
            {
              kind = "object",
              id = 24673,
              name = "Stairs",
              coords = { 2907, 3471, 1 }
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
              box = { 2901, 3466, 2907, 3476, 0 }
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
      number = 6,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2903, 9870, 2909, 9878, 0 }
            }
          },
          text = "Go through the gate while wearing leather gloves. If you have none, search the nearby boxes for a pair.",
          highlights = {
            {
              kind = "object",
              id = 2866,
              name = "Gate",
              coords = { 2902, 9873, 0 }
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
              box = { 2897, 9870, 2902, 9878, 0 }
            }
          },
          text = "Open the cupboard and take the magnet from it.",
          highlights = {
            {
              kind = "object",
              id = 2868,
              name = "Cupboard",
              coords = { 2898, 9874, 0 }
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
              any = {
                {
                  box = { 2897, 9870, 2902, 9878, 0 }
                },
                {
                  box = { 2903, 9870, 2909, 9878, 0 }
                }
              }
            },
            {
              has = 2410
            }
          },
          text = "Climb back up the ladder.",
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
      number = 9,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              box = { 2901, 3466, 2907, 3476, 0 }
            },
            {
              has = 2410
            }
          },
          text = "Use the cheese on the mouse hole in the south room, then use the magnet on the mouse that emerges.",
          highlights = {
            {
              kind = "object",
              id = 2870,
              name = "Mouse hole",
              coords = { 2903, 3466, 0 }
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 3,
      text = "Look under the potted plant for the door key.",
      highlights = {
        {
          kind = "object",
          id = 2867,
          name = "Potted plant",
          coords = { 2900, 3474, 0 }
        }
      }
    },
    {
      number = 11,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              has = 2409
            }
          },
          text = "Enter the witch's house.",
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
      number = 12,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2900, 3466, 2907, 3476, 1 }
            }
          },
          text = "Go back downstairs.",
          highlights = {
            {
              kind = "object",
              id = 24673,
              name = "Stairs",
              coords = { 2907, 3471, 1 }
            }
          }
        }
      }
    },
    {
      number = 13,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2901, 3466, 2907, 3476, 0 }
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
      number = 14,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2903, 9870, 2909, 9878, 0 }
            }
          },
          text = "Go through the gate while wearing leather gloves.",
          highlights = {
            {
              kind = "object",
              id = 2866,
              name = "Gate",
              coords = { 2902, 9873, 0 }
            }
          }
        }
      }
    },
    {
      number = 15,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2897, 9870, 2902, 9878, 0 }
            }
          },
          text = "Open the cupboard and take the magnet from it.",
          highlights = {
            {
              kind = "object",
              id = 2868,
              name = "Cupboard",
              coords = { 2898, 9874, 0 }
            }
          }
        }
      }
    },
    {
      number = 16,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2897, 9870, 2902, 9878, 0 }
                },
                {
                  box = { 2903, 9870, 2909, 9878, 0 }
                }
              }
            },
            {
              has = 2410
            }
          },
          text = "Climb back up the ladder.",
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
      number = 17,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2901, 3466, 2907, 3476, 0 }
            },
            {
              has = 2410
            }
          },
          text = "Use the cheese on the mouse hole, then use the magnet on the mouse.",
          highlights = {
            {
              kind = "object",
              id = 2870,
              name = "Mouse hole",
              coords = { 2903, 3466, 0 }
            }
          }
        }
      }
    },
    {
      number = 18,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              var = 2276,
              gte = 3
            },
            {
              any = {
                {
                  box = { 2897, 9870, 2902, 9878, 0 }
                },
                {
                  box = { 2903, 9870, 2909, 9878, 0 }
                }
              }
            }
          },
          text = "Climb back up the ladder.",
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
      number = 19,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              var = 2276,
              gte = 3
            },
            {
              any = {
                {
                  box = { 2901, 3466, 2907, 3476, 0 }
                },
                {
                  box = { 2900, 3459, 2933, 3465, 0 }
                },
                {
                  box = { 2908, 3466, 2933, 3467, 0 }
                },
                {
                  box = { 2908, 3467, 2912, 3475, 0 }
                }
              }
            }
          },
          text = "Enter the garden and sneak around the perimeter to search the fountain for the shed key. If the witch spots you, you'll be teleported outside.",
          highlights = {
            {
              kind = "object",
              id = 2864,
              name = "Fountain",
              coords = { 2910, 3471, 0 }
            }
          }
        }
      }
    },
    {
      number = 20,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              var = 2276,
              gte = 3
            },
            {
              any = {
                {
                  box = { 2901, 3466, 2907, 3476, 0 }
                },
                {
                  box = { 2900, 3459, 2933, 3465, 0 }
                },
                {
                  box = { 2908, 3466, 2933, 3467, 0 }
                },
                {
                  box = { 2908, 3467, 2912, 3475, 0 }
                }
              }
            },
            {
              has = 2411
            }
          },
          text = "Use the shed key on the shed door to enter.",
          highlights = {
            {
              kind = "object",
              id = 2863,
              name = "Shed door",
              coords = { 2934, 3463, 0 }
            }
          }
        }
      }
    },
    {
      number = 21,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2934, 3459, 2937, 3467, 0 }
            }
          },
          text = "Kill all four forms of the Witch's experiment (levels 19, 30, 42 and 53), then pick up the ball.",
          highlights = {
            {
              kind = "npc",
              id = 897,
              name = "Witch's experiment",
              coords = { 2935, 3463, 0 }
            }
          }
        }
      }
    },
    {
      number = 22,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              ["not"] = {
                var = 2276,
                gte = 5
              }
            }
          },
          text = "Pick up the witch's diary from the table and read it so the door stays unlocked.",
          highlights = {
            {
              kind = "item",
              id = 2408,
              name = "Witch's diary"
            }
          }
        }
      }
    },
    {
      number = 23,
      trackerValue = 6,
      text = "Look under the potted plant for the door key.",
      highlights = {
        {
          kind = "object",
          id = 2867,
          name = "Potted plant",
          coords = { 2900, 3474, 0 }
        }
      }
    },
    {
      number = 24,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              box = { 2900, 3466, 2907, 3476, 1 }
            }
          },
          text = "Go back downstairs.",
          highlights = {
            {
              kind = "object",
              id = 24673,
              name = "Stairs",
              coords = { 2907, 3471, 1 }
            }
          }
        }
      }
    },
    {
      number = 25,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2897, 9870, 2902, 9878, 0 }
                },
                {
                  box = { 2903, 9870, 2909, 9878, 0 }
                }
              }
            }
          },
          text = "Climb back up the ladder.",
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
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              has = 2409
            }
          },
          text = "Enter the witch's house.",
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
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2901, 3466, 2907, 3476, 0 }
                },
                {
                  box = { 2900, 3459, 2933, 3465, 0 }
                },
                {
                  box = { 2908, 3466, 2933, 3467, 0 }
                },
                {
                  box = { 2908, 3467, 2912, 3475, 0 }
                }
              }
            }
          },
          text = "Enter the shed. If the door doesn't open, get the shed key from the fountain again.",
          highlights = {
            {
              kind = "object",
              id = 2863,
              name = "Shed door",
              coords = { 2934, 3463, 0 }
            }
          }
        }
      }
    },
    {
      number = 28,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              box = { 2934, 3459, 2937, 3467, 0 }
            }
          },
          text = "Pick up the ball.",
          highlights = {
            {
              kind = "item",
              id = 2407,
              name = "Ball",
              coords = { 2935, 3460, 0 }
            }
          }
        }
      }
    },
    {
      number = 29,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              has = 2407
            }
          },
          text = "Return the ball to the Boy. Make sure the witch doesn't spot you, or you'll have to fetch it again.",
          highlights = {
            {
              kind = "npc",
              id = 895,
              name = "Boy",
              coords = { 2928, 3456, 0 }
            }
          }
        }
      }
    }
  }
}
