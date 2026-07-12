return {
  id = "haunted_mine",
  title = "Haunted Mine",
  series = "No Series",
  members = true,
  difficulty = "Experienced",
  length = "Long",
  questPoints = 2,
  age = "Sixth Age",
  release = "2004-12-21",
  start = {
    text = "Talk to the Zealot outside the Abandoned Mine in south-west Morytania.",
    npc = {
      name = "Zealot",
      id = 1528
    },
    coords = { 3443, 3258, 0 }
  },
  requirements = {
    quests = {
      {
        id = "priest_in_peril",
        title = "Priest in Peril"
      }
    },
    skills = {
      {
        skill = "Crafting",
        level = 35,
        boostable = false
      }
    },
    other = {
      {
        text = "Able to defeat Treus Dayth (level 95)."
      }
    }
  },
  recommended = {
    skills = {},
    items = {
      {
        name = "Food"
      }
    },
    other = { "At least 3 free inventory spaces" }
  },
  itemsRequired = {
    {
      name = "Combat gear"
    }
  },
  itemsOnQuest = {
    {
      name = "Zealot's key",
      id = 4078
    },
    {
      name = "Chisel",
      id = 1755
    },
    {
      name = "Glowing fungus",
      id = 4075
    },
    {
      name = "Crystal-mine key",
      id = 4077
    }
  },
  enemies = {
    {
      name = "Treus Dayth",
      level = 95
    }
  },
  rewards = {
    questPoints = 2,
    experience = {
      {
        skill = "Strength",
        amount = 22000
      }
    },
    items = {},
    other = { "Ability to create the Salve Amulet", "Ability to access Tarn's Lair" }
  },
  tracker = {
    var = 2201,
    start = 1,
    complete = 11
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to the Zealot outside the Abandoned Mine in south-west Morytania to start the quest.",
      highlights = {
        {
          kind = "npc",
          id = 1528,
          name = "Zealot",
          coords = { 3443, 3258, 0 }
        }
      },
      dialogue = { "I follow the path of Saradomin.", "I come seeking challenges and quests.", "[Accept Quest]", "Is there any other way into the mines?", "Can I borrow your key?" }
    },
    {
      number = 2,
      trackerValue = 1,
      text = "Pickpocket the Zealot to get the Zealot's key.",
      highlights = {
        {
          kind = "npc",
          id = 1528,
          name = "Zealot",
          coords = { 3443, 3258, 0 }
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
              has = 4078
            }
          },
          text = "Enter the mine through the south cart tunnel around the back of the mine.",
          highlights = {
            {
              kind = "object",
              id = 4915,
              name = "Cart tunnel",
              coords = { 3429, 3225, 0 }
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
              has = 4078
            },
            {
              any = {
                {
                  box = { 2725, 4485, 2741, 4517, 0 }
                },
                {
                  box = { 2718, 4484, 2729, 4490, 0 }
                },
                {
                  box = { 2710, 4491, 2718, 4495, 0 }
                }
              }
            }
          },
          text = "Go down the ladder to the south, avoiding the moving mine cart.",
          highlights = {
            {
              kind = "object",
              id = 4967,
              name = "Ladder",
              coords = { 2725, 4486, 0 }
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
              has = 4078
            },
            {
              box = { 2780, 4558, 2815, 4576, 0 }
            }
          },
          text = "Climb down another ladder to the east.",
          highlights = {
            {
              kind = "object",
              id = 4969,
              name = "Ladder",
              coords = { 2798, 4567, 0 }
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
              has = 4078
            },
            {
              box = { 3409, 9616, 3431, 9627, 0 }
            }
          },
          text = "Climb down the ladder to the east.",
          highlights = {
            {
              kind = "object",
              id = 4965,
              name = "Ladder",
              coords = { 3422, 9625, 0 }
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
              has = 4078
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            }
          },
          text = "Pick a glowing fungus.",
          highlights = {
            {
              kind = "object",
              id = 4933,
              name = "Glowing fungus",
              coords = { 2793, 4493, 0 }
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
              has = 4078
            },
            {
              has = 4075
            }
          },
          text = "Return to the cart room in the mine.",
          highlights = {
            {
              kind = "object",
              id = 4915,
              name = "Cart tunnel",
              coords = { 3429, 3225, 0 }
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
              has = 4078
            },
            {
              has = 4075
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            }
          },
          text = "Put the glowing fungus into the mine cart north-west of the ladder.",
          highlights = {
            {
              kind = "object",
              id = 4974,
              name = "Mine cart",
              coords = { 2778, 4506, 0 }
            },
            {
              kind = "item",
              id = 4075,
              name = "Glowing fungus"
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            }
          },
          text = "Return to the cart room in the mine.",
          highlights = {
            {
              kind = "object",
              id = 4915,
              name = "Cart tunnel",
              coords = { 3429, 3225, 0 }
            }
          }
        }
      }
    },
    {
      number = 11,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            }
          },
          text = "Check the Points Settings panel in the centre of the room and press 'Start', then line the tracks up to send the cart to the north-west corner (north points right on the panel's map).",
          highlights = {
            {
              kind = "object",
              id = 4949,
              name = "Points Settings panel",
              coords = { 2770, 4522, 0 }
            }
          }
        }
      }
    },
    {
      number = 12,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            },
            {
              varbit = "HAUNTEDMINE_LEVER_K",
              eq = 1
            }
          },
          text = "Pull the marked lever to line up the cart tracks.",
          highlights = {
            {
              kind = "object",
              id = 4957,
              name = "Lever",
              coords = { 2770, 4533, 0 }
            }
          }
        }
      }
    },
    {
      number = 13,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            },
            {
              varbit = "HAUNTEDMINE_LEVER_J",
              eq = 1
            }
          },
          text = "Pull the marked lever to line up the cart tracks.",
          highlights = {
            {
              kind = "object",
              id = 4956,
              name = "Lever",
              coords = { 2769, 4533, 0 }
            }
          }
        }
      }
    },
    {
      number = 14,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            },
            {
              varbit = "HAUNTEDMINE_LEVER_I",
              eq = 0
            }
          },
          text = "Pull the marked lever to line up the cart tracks.",
          highlights = {
            {
              kind = "object",
              id = 4955,
              name = "Lever",
              coords = { 2768, 4533, 0 }
            }
          }
        }
      }
    },
    {
      number = 15,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            },
            {
              varbit = "HAUNTEDMINE_LEVER_E",
              eq = 0
            }
          },
          text = "Pull the marked lever to line up the cart tracks.",
          highlights = {
            {
              kind = "object",
              id = 4954,
              name = "Lever",
              coords = { 2785, 4515, 0 }
            }
          }
        }
      }
    },
    {
      number = 16,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            },
            {
              varbit = "HAUNTEDMINE_LEVER_D",
              eq = 1
            }
          },
          text = "Pull the marked lever to line up the cart tracks.",
          highlights = {
            {
              kind = "object",
              id = 4953,
              name = "Lever",
              coords = { 2786, 4515, 0 }
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            },
            {
              varbit = "HAUNTEDMINE_LEVER_C",
              eq = 1
            }
          },
          text = "Pull the marked lever to line up the cart tracks.",
          highlights = {
            {
              kind = "object",
              id = 4952,
              name = "Lever",
              coords = { 2786, 4517, 0 }
            }
          }
        }
      }
    },
    {
      number = 18,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            },
            {
              varbit = "HAUNTEDMINE_LEVER_A",
              eq = 0
            }
          },
          text = "Pull the marked lever to line up the cart tracks.",
          highlights = {
            {
              kind = "object",
              id = 4951,
              name = "Lever",
              coords = { 2784, 4517, 0 }
            }
          }
        }
      }
    },
    {
      number = 19,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_BEGINCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2757, 4483, 2795, 4545, 0 }
            },
            {
              varbit = "HAUNTEDMINE_LEVER_B",
              eq = 0
            }
          },
          text = "Pull the marked lever to line up the cart tracks.",
          highlights = {
            {
              kind = "object",
              id = 4950,
              name = "Lever",
              coords = { 2785, 4517, 0 }
            }
          }
        }
      }
    },
    {
      number = 20,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_ENDCART_FUNGUS",
              eq = 1
            }
          },
          text = "Make your way to the north-west corner of the cart room.",
          highlights = {
            {
              kind = "object",
              id = 4915,
              name = "Cart tunnel",
              coords = { 3429, 3225, 0 }
            }
          }
        }
      }
    },
    {
      number = 21,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_ENDCART_FUNGUS",
              eq = 1
            },
            {
              any = {
                {
                  box = { 2709, 4518, 2744, 4543, 0 }
                },
                {
                  box = { 2693, 4496, 2724, 4517, 0 }
                }
              }
            }
          },
          text = "Go down the north-west ladder to reach the cart.",
          highlights = {
            {
              kind = "object",
              id = 4967,
              name = "Ladder",
              coords = { 2710, 4540, 0 }
            }
          }
        }
      }
    },
    {
      number = 22,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_ENDCART_FUNGUS",
              eq = 1
            },
            {
              box = { 2772, 4535, 2776, 4542, 0 }
            }
          },
          text = "Search the mine cart for the glowing fungus.",
          highlights = {
            {
              kind = "object",
              id = 4974,
              name = "Mine cart",
              coords = { 2774, 4537, 0 }
            }
          }
        }
      }
    },
    {
      number = 23,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_ENDCART_FUNGUS",
              eq = 1
            },
            {
              has = 4075
            }
          },
          text = "Make your way to the lift room with the glowing fungus.",
          highlights = {
            {
              kind = "object",
              id = 4938,
              name = "Lift",
              coords = { 2807, 4492, 0 }
            }
          }
        }
      }
    },
    {
      number = 24,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_ENDCART_FUNGUS",
              eq = 1
            },
            {
              has = 4075
            },
            {
              any = {
                {
                  box = { 2798, 4489, 2812, 4532, 0 }
                },
                {
                  box = { 2794, 4524, 2797, 4532, 0 }
                }
              }
            },
            {
              any = {
                {
                  has = 4078
                },
                {
                  varbit = "HAUNTEDMINE_LIFTPOWEREDONCE",
                  eq = 1
                }
              }
            }
          },
          text = "Pick up the chisel nearby.",
          highlights = {
            {
              kind = "item",
              id = 1755,
              name = "Chisel",
              coords = { 2800, 4500, 0 }
            }
          }
        }
      }
    },
    {
      number = 25,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_ENDCART_FUNGUS",
              eq = 1
            },
            {
              has = 4075
            },
            {
              any = {
                {
                  box = { 2798, 4489, 2812, 4532, 0 }
                },
                {
                  box = { 2794, 4524, 2797, 4532, 0 }
                }
              }
            },
            {
              has = 4078
            },
            {
              has = 1755
            }
          },
          text = "Use the Zealot's key on the water valve. Keep some run energy for the race to the lift.",
          highlights = {
            {
              kind = "object",
              id = 4924,
              name = "Water valve",
              coords = { 2808, 4496, 0 }
            },
            {
              kind = "item",
              id = 4078,
              name = "Zealot's key"
            }
          }
        }
      }
    },
    {
      number = 26,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_ENDCART_FUNGUS",
              eq = 1
            },
            {
              has = 4075
            },
            {
              any = {
                {
                  box = { 2798, 4489, 2812, 4532, 0 }
                },
                {
                  box = { 2794, 4524, 2797, 4532, 0 }
                }
              }
            },
            {
              varbit = "HAUNTEDMINE_LIFTPOWEREDNOW",
              eq = 1
            },
            {
              has = 1755
            }
          },
          text = "Race to the lift before the ghost turns the valve off.",
          highlights = {
            {
              kind = "object",
              id = 4938,
              name = "Lift",
              coords = { 2807, 4492, 0 }
            }
          }
        }
      }
    },
    {
      number = 27,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_LIFTPOWEREDONCE",
              eq = 1
            }
          },
          text = "Ride the lift down to the flooded area.",
          highlights = {
            {
              kind = "object",
              id = 4938,
              name = "Lift",
              coords = { 2807, 4492, 0 }
            }
          }
        }
      }
    },
    {
      number = 28,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_LIFTPOWEREDONCE",
              eq = 1
            },
            {
              box = { 2688, 4432, 2753, 4472, 0 }
            }
          },
          text = "Go down the east stairs towards Treus Dayth.",
          highlights = {
            {
              kind = "object",
              id = 4971,
              name = "Stairs",
              coords = { 2748, 4437, 0 }
            }
          }
        }
      }
    },
    {
      number = 29,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_LIFTPOWEREDONCE",
              eq = 1
            },
            {
              any = {
                {
                  box = { 2779, 4441, 2815, 4474, 0 }
                },
                {
                  box = { 2774, 4457, 2779, 4465, 0 }
                }
              }
            }
          },
          text = "Attempt to pick up the innocent-looking key. Treus Dayth (level 95) will spawn, so kill him.",
          highlights = {
            {
              kind = "npc",
              id = 1543,
              name = "Innocent-looking key",
              coords = { 2788, 4455, 0 }
            }
          }
        }
      }
    },
    {
      number = 30,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_LIFTPOWEREDONCE",
              eq = 1
            },
            {
              near = { 2788, 4450, 0, 8 }
            }
          },
          text = "Kill Treus Dayth.",
          highlights = {
            {
              kind = "npc",
              id = 1540,
              name = "Treus Dayth",
              coords = { 2788, 4450, 0 }
            }
          }
        }
      }
    },
    {
      number = 31,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              varbit = "HAUNTEDMINE_LIFTPOWEREDONCE",
              eq = 1
            },
            {
              any = {
                {
                  box = { 2779, 4441, 2815, 4474, 0 }
                },
                {
                  box = { 2774, 4457, 2779, 4465, 0 }
                }
              }
            },
            {
              var = 2201,
              gte = 9
            }
          },
          text = "Pick up the innocent-looking key.",
          highlights = {
            {
              kind = "npc",
              id = 1543,
              name = "Innocent-looking key",
              coords = { 2788, 4455, 0 }
            }
          }
        }
      }
    },
    {
      number = 32,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              has = 4077
            }
          },
          text = "Return to the flooded area and head to the crystal room.",
          highlights = {
            {
              kind = "object",
              id = 4938,
              name = "Lift",
              coords = { 2807, 4492, 0 }
            }
          }
        }
      }
    },
    {
      number = 33,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              has = 4077
            },
            {
              box = { 2688, 4432, 2753, 4472, 0 }
            }
          },
          text = "Go back up the lift to fetch a chisel first.",
          highlights = {
            {
              kind = "object",
              id = 4942,
              name = "Lift",
              coords = { 2726, 4456, 0 }
            }
          }
        }
      }
    },
    {
      number = 34,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              has = 4077
            },
            {
              box = { 2688, 4432, 2753, 4472, 0 }
            },
            {
              has = 1755
            }
          },
          text = "Go down the west stairs to the crystal room.",
          highlights = {
            {
              kind = "object",
              id = 4971,
              name = "Stairs",
              coords = { 2694, 4437, 0 }
            }
          }
        }
      }
    },
    {
      number = 35,
      trackerValue = 1,
      rules = {
        {
          when = {
            {
              has = 4077
            },
            {
              any = {
                {
                  box = { 2762, 4418, 2780, 4449, 0 }
                },
                {
                  box = { 2762, 4421, 2810, 4439, 0 }
                },
                {
                  box = { 2797, 4440, 2808, 4450, 0 }
                }
              }
            }
          },
          text = "Cut the salve crystals from a crystal outcrop with your chisel to finish the quest.",
          highlights = {
            {
              kind = "object",
              id = 4926,
              name = "Crystal outcrop",
              coords = { 2787, 4428, 0 }
            },
            {
              kind = "item",
              id = 1755,
              name = "Chisel"
            }
          }
        }
      }
    }
  }
}
