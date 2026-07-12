return {
  id = "plague_city",
  title = "Plague City",
  series = "Elf (Prifddinas)",
  members = true,
  difficulty = "Novice",
  length = "Medium",
  questPoints = 1,
  age = "Fifth Age",
  release = "2002-08-27",
  start = {
    text = "Talk to Edmond in the north-west corner of East Ardougne.",
    npc = {
      name = "Edmond",
      id = 714
    },
    coords = { 2568, 3333, 0 }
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
        name = "Bucket of water",
        id = 1929,
        quantity = 4,
        note = "Can be filled at the sink in Edmond's house."
      }
    },
    other = {}
  },
  itemsRequired = {
    {
      name = "Spade",
      id = 952,
      note = "A spawn is in Edmond's garden."
    },
    {
      name = "Dwellberries",
      id = 2126,
      note = "From McGrubor's Wood, west of Seers' Village."
    },
    {
      name = "Rope",
      id = 954
    },
    {
      name = "Bucket of milk",
      id = 1927
    },
    {
      name = "Chocolate dust",
      id = 1975
    },
    {
      name = "Snape grass",
      id = 231
    }
  },
  itemsOnQuest = {
    {
      name = "Picture",
      id = 1510
    },
    {
      name = "Gas mask",
      id = 1506
    },
    {
      name = "Book",
      id = 1509
    },
    {
      name = "Chocolatey milk",
      id = 1977
    },
    {
      name = "Hangover cure",
      id = 1504
    },
    {
      name = "Warrant",
      id = 1503
    },
    {
      name = "A small key",
      id = 1507
    }
  },
  enemies = {},
  rewards = {
    questPoints = 1,
    experience = {
      {
        skill = "Mining",
        amount = 2425
      }
    },
    items = {},
    other = { "Access to West Ardougne.", "Ability to use the Ardougne Teleport spell (after reading the scroll from Elena)." }
  },
  tracker = {
    var = 2386,
    start = 1,
    complete = 29
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Edmond in the north-west corner of East Ardougne.",
      highlights = {
        {
          kind = "npc",
          id = 714,
          name = "Edmond",
          coords = { 2568, 3333, 0 }
        }
      },
      dialogue = { "What's happened to her?", "[Accept Quest]" }
    },
    {
      number = 2,
      trackerValue = 1,
      text = "Talk to Alrena and give her the dwellberries.",
      highlights = {
        {
          kind = "npc",
          id = 710,
          name = "Alrena",
          coords = { 2573, 3333, 0 }
        }
      }
    },
    {
      number = 3,
      trackerValue = 2,
      text = "Grab the picture from Edmond's house.",
      highlights = {
        {
          kind = "item",
          id = 1510,
          name = "Picture",
          coords = { 2576, 3334, 0 }
        }
      }
    },
    {
      number = 4,
      trackerValue = 2,
      rules = {
        {
          when = {
            {
              has = 1510
            }
          },
          text = "Talk to Edmond again.",
          highlights = {
            {
              kind = "npc",
              id = 714,
              name = "Edmond",
              coords = { 2568, 3332, 0 }
            }
          }
        }
      }
    },
    {
      number = 5,
      trackerValue = 3,
      text = "Use four buckets of water on the mud patch in Edmond's garden.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Mud patch",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 6,
      trackerValue = 7,
      text = "Grab the picture from Edmond's house first.",
      highlights = {
        {
          kind = "item",
          id = 1510,
          name = "Picture",
          coords = { 2576, 3334, 0 }
        }
      }
    },
    {
      number = 7,
      trackerValue = 7,
      rules = {
        {
          when = {
            {
              has = 1510
            }
          },
          text = "Use a spade on the mud patch.",
          highlights = {
            {
              kind = "object",
              id = 2532,
              name = "Mud patch",
              coords = { 2566, 3332, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 8,
      text = "Go down the hole.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 9,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Climb the mud pile to grab the picture.",
          highlights = {
            {
              kind = "object",
              id = 2533,
              name = "Mud pile",
              coords = { 2519, 9760, 0 }
            }
          }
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
              box = { 2506, 9737, 2532, 9781, 0 }
            },
            {
              has = 1510
            }
          },
          text = "Attempt to pull the grill in the south of the sewer.",
          highlights = {
            {
              kind = "object",
              id = 11422,
              name = "Grill",
              coords = { 2514, 9739, 0 }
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
              varbit = "PLAGUECITY_CHECKED_GRILL",
              eq = 1
            },
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            },
            {
              has = 1510
            }
          },
          text = "Use a rope on the grill.",
          highlights = {
            {
              kind = "object",
              id = 11422,
              name = "Grill",
              coords = { 2514, 9739, 0 }
            }
          }
        }
      }
    },
    {
      number = 12,
      trackerValue = 9,
      text = "Go down the hole.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 13,
      trackerValue = 9,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Climb the mud pile to grab the picture.",
          highlights = {
            {
              kind = "object",
              id = 2533,
              name = "Mud pile",
              coords = { 2519, 9760, 0 }
            }
          }
        }
      }
    },
    {
      number = 14,
      trackerValue = 9,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            },
            {
              has = 1510
            }
          },
          text = "Talk to Edmond and ask him to help you pull off the grill.",
          highlights = {
            {
              kind = "npc",
              id = 714,
              name = "Edmond",
              coords = { 2517, 9753, 0 }
            }
          }
        }
      }
    },
    {
      number = 15,
      trackerValue = 10,
      text = "Go down the hole.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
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
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Climb the mud pile to grab the picture.",
          highlights = {
            {
              kind = "object",
              id = 2533,
              name = "Mud pile",
              coords = { 2519, 9760, 0 }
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
              box = { 2506, 9737, 2532, 9781, 0 }
            },
            {
              has = 1510
            }
          },
          text = "Equip the gas mask and climb through the pipe.",
          highlights = {
            {
              kind = "object",
              id = 2542,
              name = "Pipe",
              coords = { 2514, 9738, 0 }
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
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            },
            {
              has = 1510
            }
          },
          text = "Talk to Jethick east of where you emerge, and offer to return his picture.",
          dialogue = { "Yes, I'll return it for you" },
          highlights = {
            {
              kind = "npc",
              id = 19644,
              name = "Jethick",
              coords = { 2540, 3305, 0 }
            }
          }
        }
      }
    },
    {
      number = 19,
      trackerValue = 20,
      text = "Go down the hole in Edmond's garden.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 20,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Equip the gas mask and climb through the pipe.",
          highlights = {
            {
              kind = "object",
              id = 2542,
              name = "Pipe",
              coords = { 2514, 9738, 0 }
            }
          }
        }
      }
    },
    {
      number = 21,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            }
          },
          text = "Talk to Jethick to return his picture and receive a book.",
          highlights = {
            {
              kind = "npc",
              id = 19644,
              name = "Jethick",
              coords = { 2540, 3305, 0 }
            }
          }
        }
      }
    },
    {
      number = 22,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            },
            {
              has = 1509
            }
          },
          text = "Enter the tall house in north West Ardougne.",
          highlights = {
            {
              kind = "object",
              id = 2537,
              name = "Door",
              coords = { 2531, 3328, 0 }
            }
          }
        }
      }
    },
    {
      number = 23,
      trackerValue = 21,
      text = "Go down the hole in Edmond's garden.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 24,
      trackerValue = 21,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Equip the gas mask and climb through the pipe.",
          highlights = {
            {
              kind = "object",
              id = 2542,
              name = "Pipe",
              coords = { 2514, 9738, 0 }
            }
          }
        }
      }
    },
    {
      number = 25,
      trackerValue = 21,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            }
          },
          text = "Talk to Martha or Ted Rehnison.",
          highlights = {
            {
              kind = "npc",
              id = 722,
              name = "Martha Rehnison",
              coords = { 2531, 3331, 0 }
            }
          }
        }
      }
    },
    {
      number = 26,
      trackerValue = 22,
      text = "Go down the hole in Edmond's garden.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 27,
      trackerValue = 22,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Equip the gas mask and climb through the pipe.",
          highlights = {
            {
              kind = "object",
              id = 2542,
              name = "Pipe",
              coords = { 2514, 9738, 0 }
            }
          }
        }
      }
    },
    {
      number = 28,
      trackerValue = 22,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            }
          },
          text = "Go upstairs to talk to Milli.",
          highlights = {
            {
              kind = "object",
              id = 2539,
              name = "Stairs",
              coords = { 2528, 3333, 0 }
            }
          }
        }
      }
    },
    {
      number = 29,
      trackerValue = 22,
      rules = {
        {
          when = {
            {
              box = { 2527, 3329, 2533, 3333, 1 }
            }
          },
          text = "Talk to Milli.",
          highlights = {
            {
              kind = "npc",
              id = 724,
              name = "Milli",
              coords = { 2531, 3331, 1 }
            }
          }
        }
      }
    },
    {
      number = 30,
      trackerValue = 23,
      text = "Go down the hole in Edmond's garden.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 31,
      trackerValue = 23,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Equip the gas mask and climb through the pipe.",
          highlights = {
            {
              kind = "object",
              id = 2542,
              name = "Pipe",
              coords = { 2514, 9738, 0 }
            }
          }
        }
      }
    },
    {
      number = 32,
      trackerValue = 23,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            }
          },
          text = "Try to enter the house in the south-east corner of West Ardougne.",
          highlights = {
            {
              kind = "object",
              id = 35991,
              name = "Door",
              coords = { 2540, 3273, 0 }
            }
          }
        }
      }
    },
    {
      number = 33,
      trackerValue = 24,
      text = "Go down the hole in Edmond's garden.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 34,
      trackerValue = 24,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Equip the gas mask and climb through the pipe.",
          highlights = {
            {
              kind = "object",
              id = 2542,
              name = "Pipe",
              coords = { 2514, 9738, 0 }
            }
          }
        }
      }
    },
    {
      number = 35,
      trackerValue = 24,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            }
          },
          text = "Talk to the Clerk in the large building north of the manhole.",
          dialogue = { "Who is through that door?", "This is urgent though!" },
          highlights = {
            {
              kind = "npc",
              id = 713,
              name = "Clerk",
              coords = { 2528, 3317, 0 }
            }
          }
        }
      }
    },
    {
      number = 36,
      trackerValue = 25,
      text = "Go down the hole in Edmond's garden.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 37,
      trackerValue = 25,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Equip the gas mask and climb through the pipe.",
          highlights = {
            {
              kind = "object",
              id = 2542,
              name = "Pipe",
              coords = { 2514, 9738, 0 }
            }
          }
        }
      }
    },
    {
      number = 38,
      trackerValue = 25,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            }
          },
          text = "Talk to Bravek in the room to the east.",
          dialogue = { "This is really important though!", "Do you know what's in the cure?" },
          highlights = {
            {
              kind = "npc",
              id = 711,
              name = "Bravek",
              coords = { 2534, 3314, 0 }
            }
          }
        }
      }
    },
    {
      number = 39,
      trackerValue = 26,
      text = "Use your chocolate dust on the bucket of milk.",
      highlights = {
        {
          kind = "item",
          id = 1975,
          name = "Chocolate dust"
        }
      }
    },
    {
      number = 40,
      trackerValue = 26,
      rules = {
        {
          when = {
            {
              has = 1977
            }
          },
          text = "Use the snape grass on the chocolatey milk.",
          highlights = {
            {
              kind = "item",
              id = 231,
              name = "Snape grass"
            }
          }
        }
      }
    },
    {
      number = 41,
      trackerValue = 26,
      rules = {
        {
          when = {
            {
              has = 1504
            }
          },
          text = "Go down the hole in Edmond's garden.",
          highlights = {
            {
              kind = "object",
              id = 2532,
              name = "Hole",
              coords = { 2566, 3332, 0 }
            }
          }
        }
      }
    },
    {
      number = 42,
      trackerValue = 26,
      rules = {
        {
          when = {
            {
              has = 1504
            },
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Equip the gas mask and climb through the pipe.",
          highlights = {
            {
              kind = "object",
              id = 2542,
              name = "Pipe",
              coords = { 2514, 9738, 0 }
            }
          }
        }
      }
    },
    {
      number = 43,
      trackerValue = 26,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            },
            {
              has = 1504
            }
          },
          text = "Give the hangover cure to Bravek.",
          highlights = {
            {
              kind = "npc",
              id = 711,
              name = "Bravek",
              coords = { 2534, 3314, 0 }
            }
          }
        }
      }
    },
    {
      number = 44,
      trackerValue = 27,
      text = "Go down the hole in Edmond's garden.",
      highlights = {
        {
          kind = "object",
          id = 2532,
          name = "Hole",
          coords = { 2566, 3332, 0 }
        }
      }
    },
    {
      number = 45,
      trackerValue = 27,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Equip the gas mask and climb through the pipe.",
          highlights = {
            {
              kind = "object",
              id = 2542,
              name = "Pipe",
              coords = { 2514, 9738, 0 }
            }
          }
        }
      }
    },
    {
      number = 46,
      trackerValue = 27,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            }
          },
          text = "Talk to Bravek to receive the warrant.",
          dialogue = { "They won't listen to me!" },
          highlights = {
            {
              kind = "npc",
              id = 711,
              name = "Bravek",
              coords = { 2534, 3314, 0 }
            }
          }
        }
      }
    },
    {
      number = 47,
      trackerValue = 27,
      rules = {
        {
          when = {
            {
              has = 1503
            },
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            }
          },
          text = "Try to enter the plague house again with the warrant.",
          highlights = {
            {
              kind = "object",
              id = 35991,
              name = "Door",
              coords = { 2540, 3273, 0 }
            }
          }
        }
      }
    },
    {
      number = 48,
      trackerValue = 27,
      rules = {
        {
          when = {
            {
              box = { 2535, 9670, 2542, 9673, 0 }
            }
          },
          text = "Go back upstairs to get the key for Elena's cell.",
          highlights = {
            {
              kind = "object",
              id = 2523,
              name = "Stairs",
              coords = { 2537, 9672, 0 }
            }
          }
        }
      }
    },
    {
      number = 49,
      trackerValue = 27,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2532, 3268, 2541, 3271, 0 }
                },
                {
                  box = { 2535, 3272, 2541, 3272, 0 }
                }
              }
            }
          },
          text = "Search the barrel in the room for a small key.",
          highlights = {
            {
              kind = "object",
              id = 2530,
              name = "Barrel",
              coords = { 2534, 3268, 0 }
            }
          }
        }
      }
    },
    {
      number = 50,
      trackerValue = 27,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2532, 3268, 2541, 3271, 0 }
                },
                {
                  box = { 2535, 3272, 2541, 3272, 0 }
                }
              }
            },
            {
              has = 1507
            }
          },
          text = "Go downstairs in the plague house.",
          highlights = {
            {
              kind = "object",
              id = 2522,
              name = "Stairs",
              coords = { 2537, 3269, 0 }
            }
          }
        }
      }
    },
    {
      number = 51,
      trackerValue = 27,
      rules = {
        {
          when = {
            {
              box = { 2535, 9670, 2542, 9673, 0 }
            },
            {
              has = 1507
            }
          },
          text = "Enter the jail and talk to Elena.",
          highlights = {
            {
              kind = "npc",
              id = 3215,
              name = "Elena",
              coords = { 2541, 9671, 0 }
            }
          }
        }
      }
    },
    {
      number = 52,
      trackerValue = 28,
      text = "Return to Edmond to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 714,
          name = "Edmond",
          coords = { 2568, 3333, 0 }
        }
      }
    },
    {
      number = 53,
      trackerValue = 28,
      rules = {
        {
          when = {
            {
              box = { 2506, 9737, 2532, 9781, 0 }
            }
          },
          text = "Climb the mud pile to return to Edmond.",
          highlights = {
            {
              kind = "object",
              id = 2533,
              name = "Mud pile",
              coords = { 2519, 9760, 0 }
            }
          }
        }
      }
    },
    {
      number = 54,
      trackerValue = 28,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2460, 3279, 2556, 3334, 0 }
                },
                {
                  box = { 2434, 3305, 2464, 3323, 0 }
                },
                {
                  box = { 2510, 3265, 2556, 3280, 0 }
                }
              }
            }
          },
          text = "Go back down the manhole to return to Edmond.",
          highlights = {
            {
              kind = "object",
              id = 2544,
              name = "Manhole",
              coords = { 2529, 3303, 0 }
            }
          }
        }
      }
    },
    {
      number = 55,
      trackerValue = 28,
      rules = {
        {
          when = {
            {
              box = { 2535, 9670, 2542, 9673, 0 }
            }
          },
          text = "Go back upstairs and return to Edmond.",
          highlights = {
            {
              kind = "object",
              id = 2523,
              name = "Stairs",
              coords = { 2537, 9672, 0 }
            }
          }
        }
      }
    }
  }
}
