return {
  id = "the_tourist_trap",
  title = "The Tourist Trap",
  series = "No Series",
  members = true,
  difficulty = "Intermediate",
  length = "Medium",
  questPoints = 2,
  age = "Fifth Age",
  release = "2003-04-14",
  start = {
    text = "Talk to Irena south of the Shantay Pass.",
    npc = {
      name = "Irena",
      id = 835
    },
    coords = { 3304, 3112, 0 }
  },
  requirements = {
    quests = {},
    skills = {
      {
        skill = "Fletching",
        level = 10,
        boostable = true
      },
      {
        skill = "Smithing",
        level = 20,
        boostable = true
      }
    },
    other = {
      {
        text = "Able to defeat the Mercenary Captain (level 47)."
      }
    }
  },
  recommended = {
    skills = {},
    items = {
      {
        name = "Combat gear"
      },
      {
        name = "Waterskins",
        id = 1823
      },
      {
        name = "Knife",
        id = 946
      },
      {
        name = "Any pickaxe"
      },
      {
        name = "Coins",
        id = 995,
        quantity = 100
      }
    },
    other = { "Almost any deviation from the steps will get you thrown into jail or moved elsewhere; follow the guide closely." }
  },
  itemsRequired = {
    {
      name = "Desert shirt",
      id = 1833
    },
    {
      name = "Desert robe",
      id = 1835
    },
    {
      name = "Desert boots",
      id = 1837
    },
    {
      name = "Bronze bar",
      id = 2349,
      quantity = 3
    },
    {
      name = "Hammer"
    },
    {
      name = "Feather",
      id = 314,
      quantity = 50
    }
  },
  itemsOnQuest = {
    {
      name = "Slave shirt",
      id = 1844
    },
    {
      name = "Slave robe",
      id = 1845
    },
    {
      name = "Slave boots",
      id = 1846
    },
    {
      name = "Bedabin key",
      id = 1852
    },
    {
      name = "Technical plans",
      id = 1850
    },
    {
      name = "Prototype dart",
      id = 1849
    },
    {
      name = "Tenti pineapple",
      id = 1851
    },
    {
      name = "Barrel",
      id = 1841
    },
    {
      name = "Ana in a barrel",
      id = 1842
    }
  },
  enemies = {
    {
      name = "Mercenary Captain",
      level = 47,
      note = "Killed for a metal key."
    }
  },
  rewards = {
    questPoints = 2,
    experience = {},
    items = {
      {
        name = "4,650 xp lamp (Agility, Fletching, Smithing or Thieving)",
        id = 4447,
        quantity = 2
      }
    },
    other = { "Ability to smith darts." }
  },
  tracker = {
    var = 2501,
    start = 1,
    complete = 30
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Irena south of the Shantay Pass.",
      highlights = {
        {
          kind = "npc",
          id = 835,
          name = "Irena",
          coords = { 3304, 3112, 0 }
        }
      },
      dialogue = { "What's the matter?", "When did she go into the desert?", "I'll look for your daughter.", "Okay Irena, calm down. I'll get your daughter back for you." }
    },
    {
      number = 2,
      trackerValue = 1,
      text = "Talk to the Mercenary Captain outside the Desert Mining Camp. When he attacks, kill him for a metal key.",
      highlights = {
        {
          kind = "npc",
          id = 830,
          name = "Mercenary Captain",
          coords = { 3271, 3029, 0 }
        }
      },
      dialogue = { "Wow! A real captain!", "I'd love to work for a tough guy like you!", "Can't I do something for a strong Captain like you?", "Sorry Sir, I don't think I can do that.", "It's a funny captain who can't fight his own battles!" }
    },
    {
      number = 3,
      trackerValue = 4,
      text = "Unequip all combat gear and enter the camp.",
      highlights = {
        {
          kind = "object",
          id = 2673,
          name = "Gate",
          coords = { 3273, 3029, 0 }
        }
      }
    },
    {
      number = 4,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              box = { 3274, 3014, 3305, 3037, 0 }
            }
          },
          text = "Talk to the Male Slave in the east to trade your desert robes for slave robes.",
          dialogue = { "I've just arrived.", "Oh yes, that sounds interesting.", "What's that then?", "I can try to undo them for you.", "It's funny you should say that...", "Yeah, okay, let's give it a go.", "Yes, I'll trade." },
          highlights = {
            {
              kind = "npc",
              id = 825,
              name = "Male Slave",
              coords = { 3302, 3027, 0 }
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
              any = {
                {
                  box = { 3284, 3031, 3287, 3037, 0 }
                },
                {
                  box = { 3282, 3032, 3283, 3037, 0 }
                },
                {
                  box = { 3279, 3037, 3281, 3038, 0 }
                },
                {
                  box = { 3273, 3035, 3278, 3039, 0 }
                }
              }
            }
          },
          text = "Escape the jail: bend the cell window, then climb the rocks and cliffs back down to the camp.",
          highlights = {
            {
              kind = "object",
              id = 2679,
              name = "Cell window",
              coords = { 3283, 3034, 0 }
            }
          }
        }
      }
    },
    {
      number = 6,
      trackerValue = 8,
      text = "Unequip all combat gear and enter the camp.",
      highlights = {
        {
          kind = "object",
          id = 2673,
          name = "Gate",
          coords = { 3273, 3029, 0 }
        }
      }
    },
    {
      number = 7,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              box = { 3274, 3014, 3305, 3037, 0 }
            }
          },
          text = "Equip the slave clothes and enter the mine door in the north-east of the camp.",
          highlights = {
            {
              kind = "object",
              id = 2675,
              name = "Mine door",
              coords = { 3301, 3036, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 8,
      rules = {
        {
          when = {
            {
              box = { 3266, 9410, 3282, 9466, 0 }
            }
          },
          text = "Follow the cave around and talk to the guard guarding the deeper cave.",
          dialogue = { "I'd like to mine in a different area.", "Yes sir, you're quite right sir.", "Yes sir, we understand each other perfectly." },
          highlights = {
            {
              kind = "npc",
              id = 5000,
              name = "Guard",
              coords = { 3278, 9415, 0 }
            }
          }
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
              any = {
                {
                  box = { 3284, 3031, 3287, 3037, 0 }
                },
                {
                  box = { 3282, 3032, 3283, 3037, 0 }
                },
                {
                  box = { 3279, 3037, 3281, 3038, 0 }
                },
                {
                  box = { 3273, 3035, 3278, 3039, 0 }
                }
              }
            }
          },
          text = "Escape the jail: bend the cell window, then climb the rocks and cliffs back down to the camp.",
          highlights = {
            {
              kind = "object",
              id = 2679,
              name = "Cell window",
              coords = { 3283, 3034, 0 }
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 10,
      text = "Talk to Al Shabim in the Bedabin Camp.",
      highlights = {
        {
          kind = "npc",
          id = 832,
          name = "Al Shabim",
          coords = { 3171, 3028, 0 }
        }
      },
      dialogue = { "I am looking for a pineapple.", "Yes, I'm interested." }
    },
    {
      number = 11,
      trackerValue = 10,
      rules = {
        {
          when = {
            {
              box = { 3266, 9410, 3282, 9466, 0 }
            }
          },
          text = "Return to the surface.",
          highlights = {
            {
              kind = "object",
              id = 2690,
              name = "Mine exit",
              coords = { 3278, 9426, 0 }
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
              box = { 3274, 3014, 3305, 3037, 0 }
            }
          },
          text = "Unequip the slave clothes and leave the camp.",
          highlights = {
            {
              kind = "object",
              id = 2673,
              name = "Gate",
              coords = { 3273, 3029, 0 }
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
              any = {
                {
                  box = { 3284, 3031, 3287, 3037, 0 }
                },
                {
                  box = { 3282, 3032, 3283, 3037, 0 }
                },
                {
                  box = { 3279, 3037, 3281, 3038, 0 }
                },
                {
                  box = { 3273, 3035, 3278, 3039, 0 }
                }
              }
            }
          },
          text = "Escape the jail: bend the cell window, then climb the rocks and cliffs back down to the camp.",
          highlights = {
            {
              kind = "object",
              id = 2679,
              name = "Cell window",
              coords = { 3283, 3034, 0 }
            }
          }
        }
      }
    },
    {
      number = 14,
      trackerValue = 11,
      text = "Unequip all combat gear and enter the camp.",
      highlights = {
        {
          kind = "object",
          id = 2673,
          name = "Gate",
          coords = { 3273, 3029, 0 }
        }
      }
    },
    {
      number = 15,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              box = { 3266, 9410, 3282, 9466, 0 }
            }
          },
          text = "Return to the surface.",
          highlights = {
            {
              kind = "object",
              id = 2690,
              name = "Mine exit",
              coords = { 3278, 9426, 0 }
            }
          }
        }
      }
    },
    {
      number = 16,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              box = { 3274, 3014, 3305, 3037, 0 }
            }
          },
          text = "Climb up the ladder in the building in the camp.",
          highlights = {
            {
              kind = "object",
              id = 18903,
              name = "Ladder",
              coords = { 3290, 3036, 0 }
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              box = { 3284, 3031, 3293, 3037, 1 }
            }
          },
          text = "Search the south-west bookcase.",
          highlights = {
            {
              kind = "object",
              id = 2678,
              name = "Bookcase",
              coords = { 3284, 3033, 1 }
            }
          }
        }
      }
    },
    {
      number = 18,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              box = { 3284, 3031, 3293, 3037, 1 }
            },
            {
              dialog = "several books on the subject of sailing"
            }
          },
          text = "Talk to Captain Siad about sailing to distract him.",
          dialogue = { "I wanted to have a chat?", "You seem to have a lot of books!", "So, you're interested in sailing?", "I could tell by the cut of your jib." },
          highlights = {
            {
              kind = "npc",
              id = 831,
              name = "Captain Siad",
              coords = { 3292, 3032, 1 }
            }
          }
        }
      }
    },
    {
      number = 19,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              box = { 3284, 3031, 3293, 3037, 1 }
            },
            {
              dialog = "looks quite distracted"
            }
          },
          text = "Search the chest for the technical plans.",
          highlights = {
            {
              kind = "object",
              id = 2677,
              name = "Chest",
              coords = { 3292, 3033, 1 }
            }
          }
        }
      }
    },
    {
      number = 20,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              has = 1850
            }
          },
          text = "Return to Al Shabim in the Bedabin Camp with the technical plans.",
          dialogue = { "Yes, I'm very interested.", "Yes, I'm kind of curious." },
          highlights = {
            {
              kind = "npc",
              id = 832,
              name = "Al Shabim",
              coords = { 3171, 3028, 0 }
            }
          }
        }
      }
    },
    {
      number = 21,
      trackerValue = 11,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 3284, 3031, 3287, 3037, 0 }
                },
                {
                  box = { 3282, 3032, 3283, 3037, 0 }
                },
                {
                  box = { 3279, 3037, 3281, 3038, 0 }
                },
                {
                  box = { 3273, 3035, 3278, 3039, 0 }
                }
              }
            }
          },
          text = "Escape the jail: bend the cell window, then climb the rocks and cliffs back down to the camp.",
          highlights = {
            {
              kind = "object",
              id = 2679,
              name = "Cell window",
              coords = { 3283, 3034, 0 }
            }
          }
        }
      }
    },
    {
      number = 22,
      trackerValue = 13,
      text = "Enter the north tent and use the experimental anvil to make a prototype dart tip. Bring all 3 bronze bars.",
      highlights = {
        {
          kind = "object",
          id = 2672,
          name = "Experimental anvil",
          coords = { 3171, 3048, 0 }
        }
      }
    },
    {
      number = 23,
      trackerValue = 13,
      rules = {
        {
          when = {
            {
              has = 1853
            }
          },
          text = "Add 10 feathers to the prototype dart tip.",
          highlights = {
            {
              kind = "item",
              id = 314,
              name = "Feather"
            }
          }
        }
      }
    },
    {
      number = 24,
      trackerValue = 13,
      rules = {
        {
          when = {
            {
              has = 1849
            }
          },
          text = "Bring the prototype dart to Al Shabim.",
          highlights = {
            {
              kind = "npc",
              id = 832,
              name = "Al Shabim",
              coords = { 3171, 3028, 0 }
            }
          }
        }
      }
    },
    {
      number = 25,
      trackerValue = 13,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 3284, 3031, 3287, 3037, 0 }
                },
                {
                  box = { 3282, 3032, 3283, 3037, 0 }
                },
                {
                  box = { 3279, 3037, 3281, 3038, 0 }
                },
                {
                  box = { 3273, 3035, 3278, 3039, 0 }
                }
              }
            }
          },
          text = "Escape the jail: bend the cell window, then climb the rocks and cliffs back down to the camp.",
          highlights = {
            {
              kind = "object",
              id = 2679,
              name = "Cell window",
              coords = { 3283, 3034, 0 }
            }
          }
        }
      }
    },
    {
      number = 26,
      trackerValue = 16,
      text = "Unequip all combat gear and enter the camp with the tenti pineapple.",
      highlights = {
        {
          kind = "object",
          id = 2673,
          name = "Gate",
          coords = { 3273, 3029, 0 }
        }
      }
    },
    {
      number = 27,
      trackerValue = 16,
      rules = {
        {
          when = {
            {
              box = { 3274, 3014, 3305, 3037, 0 }
            }
          },
          text = "Equip the slave clothes and enter the mine door.",
          highlights = {
            {
              kind = "object",
              id = 2675,
              name = "Mine door",
              coords = { 3301, 3036, 0 }
            }
          }
        }
      }
    },
    {
      number = 28,
      trackerValue = 16,
      rules = {
        {
          when = {
            {
              box = { 3266, 9410, 3282, 9466, 0 }
            }
          },
          text = "Talk to the guard guarding the deeper cave.",
          highlights = {
            {
              kind = "npc",
              id = 5000,
              name = "Guard",
              coords = { 3278, 9415, 0 }
            }
          }
        }
      }
    },
    {
      number = 29,
      trackerValue = 16,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 3284, 3031, 3287, 3037, 0 }
                },
                {
                  box = { 3282, 3032, 3283, 3037, 0 }
                },
                {
                  box = { 3279, 3037, 3281, 3038, 0 }
                },
                {
                  box = { 3273, 3035, 3278, 3039, 0 }
                }
              }
            }
          },
          text = "Escape the jail: bend the cell window, then climb the rocks and cliffs back down to the camp.",
          highlights = {
            {
              kind = "object",
              id = 2679,
              name = "Cell window",
              coords = { 3283, 3034, 0 }
            }
          }
        }
      }
    },
    {
      number = 30,
      trackerValue = 17,
      text = "Unequip all combat gear and enter the camp.",
      highlights = {
        {
          kind = "object",
          id = 2673,
          name = "Gate",
          coords = { 3273, 3029, 0 }
        }
      }
    },
    {
      number = 31,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3266, 9410, 3282, 9466, 0 }
            }
          },
          text = "Enter the deeper mines.",
          highlights = {
            {
              kind = "object",
              id = 2698,
              name = "Cave",
              coords = { 3281, 9414, 0 }
            }
          }
        }
      }
    },
    {
      number = 32,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3282, 9408, 3326, 9470, 0 }
            }
          },
          text = "Search the barrel next to the mine cart for an empty barrel.",
          highlights = {
            {
              kind = "object",
              id = 1841,
              name = "Barrel",
              coords = { 3303, 9418, 0 }
            }
          }
        }
      }
    },
    {
      number = 33,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              has = 1842
            }
          },
          text = "Bring Ana to Irena south of the Shantay Pass.",
          highlights = {
            {
              kind = "npc",
              id = 835,
              name = "Irena",
              coords = { 3304, 3112, 0 }
            }
          }
        }
      }
    },
    {
      number = 34,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3283, 9427, 3292, 9454, 0 }
            }
          },
          text = "Mine 15 rocks to be able to leave.",
          highlights = {}
        }
      }
    },
    {
      number = 35,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3283, 9409, 3314, 9427, 0 }
            },
            {
              has = 1841
            }
          },
          text = "Search the mine cart to ride it to the next room.",
          highlights = {
            {
              kind = "object",
              id = 2684,
              name = "Mine cart",
              coords = { 3303, 9417, 0 }
            }
          }
        }
      }
    },
    {
      number = 36,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 3315, 9416, 3326, 9470, 0 }
                },
                {
                  box = { 3293, 9429, 3314, 9470, 0 }
                }
              }
            },
            {
              has = 1841
            }
          },
          text = "Follow the path west then north to find Ana, and use the barrel on her.",
          highlights = {
            {
              kind = "npc",
              id = 822,
              name = "Ana",
              coords = { 3297, 9464, 0 }
            }
          }
        }
      }
    },
    {
      number = 37,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 3315, 9416, 3326, 9470, 0 }
                },
                {
                  box = { 3293, 9429, 3314, 9470, 0 }
                }
              }
            },
            {
              varbit = "TOURTRAP_QIP_ANA_STATE",
              eq = 1
            }
          },
          text = "Return in the mine cart you came in on.",
          highlights = {
            {
              kind = "object",
              id = 2684,
              name = "Mine cart",
              coords = { 3318, 9430, 0 }
            }
          }
        }
      }
    },
    {
      number = 38,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 3315, 9416, 3326, 9470, 0 }
                },
                {
                  box = { 3293, 9429, 3314, 9470, 0 }
                }
              }
            },
            {
              has = 1842
            }
          },
          text = "Use Ana on the mine cart you came in on.",
          highlights = {
            {
              kind = "object",
              id = 2684,
              name = "Mine cart",
              coords = { 3318, 9430, 0 }
            }
          }
        }
      }
    },
    {
      number = 39,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3283, 9409, 3314, 9427, 0 }
            },
            {
              varbit = "TOURTRAP_QIP_ANA_STATE",
              eq = 1
            }
          },
          text = "Search the barrel next to the mine cart for Ana.",
          highlights = {
            {
              kind = "object",
              id = 1841,
              name = "Barrel",
              coords = { 3303, 9418, 0 }
            }
          }
        }
      }
    },
    {
      number = 40,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3283, 9409, 3314, 9427, 0 }
            },
            {
              var = 2501,
              gte = 22
            },
            {
              varbit = "TOURTRAP_QIP_ANA_STATE",
              eq = 1
            }
          },
          text = "Return to the surface.",
          highlights = {
            {
              kind = "object",
              id = 2698,
              name = "Cave",
              coords = { 3283, 9415, 0 }
            }
          }
        }
      }
    },
    {
      number = 41,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3283, 9409, 3314, 9427, 0 }
            },
            {
              has = 1842
            }
          },
          text = "Use the winch bucket to send Ana to the surface.",
          highlights = {
            {
              kind = "object",
              id = 18951,
              name = "Winch bucket",
              coords = { 3292, 9423, 0 }
            }
          }
        }
      }
    },
    {
      number = 42,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3266, 9410, 3282, 9466, 0 }
            },
            {
              var = 2501,
              gte = 22
            },
            {
              varbit = "TOURTRAP_QIP_ANA_STATE",
              eq = 1
            }
          },
          text = "Return to the surface.",
          highlights = {
            {
              kind = "object",
              id = 2690,
              name = "Mine exit",
              coords = { 3278, 9426, 0 }
            }
          }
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
              box = { 3274, 3014, 3305, 3037, 0 }
            },
            {
              var = 2501,
              gte = 22
            },
            {
              varbit = "TOURTRAP_QIP_ANA_STATE",
              eq = 1
            }
          },
          text = "Operate the winch in the south-west of the camp.",
          highlights = {
            {
              kind = "object",
              id = 18888,
              name = "Winch",
              coords = { 3279, 3018, 0 }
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
              box = { 3274, 3014, 3305, 3037, 0 }
            },
            {
              varbit = "TOURTRAP_QIP_ANA_STATE",
              eq = 1
            },
            {
              varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL",
              eq = 1
            }
          },
          text = "Search the barrel west of the winch for Ana. If it is empty, operate the winch again.",
          highlights = {
            {
              kind = "object",
              id = 18963,
              name = "Barrel",
              coords = { 3278, 3017, 0 }
            }
          }
        }
      }
    },
    {
      number = 45,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3274, 3014, 3305, 3037, 0 }
            },
            {
              has = 1842
            }
          },
          text = "Use Ana on the flatback cart in the middle of the camp.",
          highlights = {
            {
              kind = "object",
              id = 2682,
              name = "Flatback cart",
              coords = { 3288, 3024, 0 }
            }
          }
        }
      }
    },
    {
      number = 46,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              box = { 3274, 3014, 3305, 3037, 0 }
            },
            {
              varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA",
              eq = 1
            }
          },
          text = "Talk to the Mine Cart Driver to escape, then search the wooden cart.",
          dialogue = { "Nice cart.", "One wagon wheel says to the other, 'I'll see you around'.", "'One good turn deserves another'", "Fired... no, shot perhaps!", "In for a penny in for a pound.", "Well, you see, it's like this...", "Prison riot in ten minutes, get your cart out of here!", "You can't leave me here, I'll get killed!" },
          highlights = {
            {
              kind = "npc",
              id = 841,
              name = "Mine Cart Driver",
              coords = { 3287, 3021, 0 }
            }
          }
        }
      }
    },
    {
      number = 47,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS",
              eq = 1
            }
          },
          text = "Talk to Ana outside the Shantay Pass.",
          highlights = {
            {
              kind = "npc",
              id = 822,
              name = "Ana",
              coords = { 3302, 3110, 0 }
            }
          }
        }
      }
    },
    {
      number = 48,
      trackerValue = 17,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 3284, 3031, 3287, 3037, 0 }
                },
                {
                  box = { 3282, 3032, 3283, 3037, 0 }
                },
                {
                  box = { 3279, 3037, 3281, 3038, 0 }
                },
                {
                  box = { 3273, 3035, 3278, 3039, 0 }
                }
              }
            }
          },
          text = "Escape the jail: bend the cell window, then climb the rocks and cliffs back down to the camp.",
          highlights = {
            {
              kind = "object",
              id = 2679,
              name = "Cell window",
              coords = { 3283, 3034, 0 }
            }
          }
        }
      }
    },
    {
      number = 49,
      trackerValue = 27,
      text = "Talk to Irena south of the Shantay Pass to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 4988,
          name = "Irena",
          coords = { 3304, 3112, 0 }
        }
      }
    }
  }
}
