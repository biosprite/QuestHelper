return {
  id = "eagles_peak",
  title = "Eagles' Peak",
  series = "No Series",
  members = true,
  difficulty = "Intermediate",
  length = "Medium",
  questPoints = 2,
  age = "Sixth Age",
  release = "2006-11-28",
  start = {
    text = "Talk to Charlie in the Ardougne Zoo.",
    npc = {
      name = "Charlie",
      id = 5138
    },
    coords = { 2607, 3264, 0 }
  },
  requirements = {
    quests = {},
    skills = {
      {
        skill = "Hunter",
        level = 27,
        boostable = true
      }
    },
    other = {}
  },
  recommended = {
    skills = {},
    items = {
      {
        name = "Fairy ring or Necklace of passage",
        note = "For quick access to Eagles' Peak (AKQ / The Outpost)."
      },
      {
        name = "Varrock teleport",
        id = 8007
      },
      {
        name = "Ardougne teleport",
        id = 8011,
        quantity = 2
      }
    },
    other = {}
  },
  itemsRequired = {
    {
      name = "Yellow dye",
      id = 1765
    },
    {
      name = "Coins",
      id = 995,
      quantity = 50
    },
    {
      name = "Swamp tar",
      id = 1939
    }
  },
  itemsOnQuest = {
    {
      name = "Metal feather",
      id = 10174
    },
    {
      name = "Bird book",
      id = 10173
    },
    {
      name = "Eagle feather",
      id = 10167
    },
    {
      name = "Fake beak",
      id = 10172
    },
    {
      name = "Eagle cape",
      id = 10171
    },
    {
      name = "Bronze feather",
      id = 10177
    },
    {
      name = "Silver feather",
      id = 10176
    },
    {
      name = "Golden feather",
      id = 10175
    },
    {
      name = "Ferret",
      id = 10092
    }
  },
  enemies = {},
  rewards = {
    questPoints = 2,
    experience = {
      {
        skill = "Hunter",
        amount = 2500
      }
    },
    items = {},
    other = { "Ability to use box traps.", "Ability to use the Eagle Transport System.", "Ability to hunt rabbits." }
  },
  tracker = {
    var = 13931,
    start = 5,
    complete = 40
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Charlie in the Ardougne Zoo.",
      highlights = {
        {
          kind = "npc",
          id = 5138,
          name = "Charlie",
          coords = { 2607, 3264, 0 }
        }
      },
      dialogue = { "Ah, you sound like someone who needs a quest doing!" }
    },
    {
      number = 2,
      trackerValue = 5,
      text = "Search the pile of books in the camp north of Eagles' Peak.",
      highlights = {
        {
          kind = "object",
          id = 19787,
          name = "Books",
          coords = { 2319, 3506, 0 }
        }
      }
    },
    {
      number = 3,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              has = 10173
            }
          },
          text = "Read the bird book for a metal feather.",
          highlights = {
            {
              kind = "item",
              id = 10173,
              name = "Bird book"
            }
          }
        }
      }
    },
    {
      number = 4,
      trackerValue = 10,
      text = "Search the pile of books in the camp to get the metal feather back.",
      highlights = {
        {
          kind = "object",
          id = 19886,
          name = "Books",
          coords = { 2319, 3506, 0 }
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
              has = 10174
            }
          },
          text = "Use the metal feather on the rocky outcrop on Eagles' Peak.",
          highlights = {
            {
              kind = "object",
              id = 19790,
              name = "Rocky outcrop",
              coords = { 2329, 3495, 0 }
            }
          }
        }
      }
    },
    {
      number = 6,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              varbit = "EAGLEPEAK_NICKOLAUS_CHAT",
              eq = 5
            }
          },
          text = "Return to Eagles' Peak through the rocky outcrop, wearing your eagle disguise.",
          highlights = {
            {
              kind = "object",
              id = 19790,
              name = "Rocky outcrop",
              coords = { 2329, 3495, 0 }
            }
          }
        }
      }
    },
    {
      number = 7,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              varbit = "EAGLEPEAK_NICKOLAUS_CHAT",
              eq = 4
            },
            {
              has = 10167
            }
          },
          text = "Speak to Asyff again in south-east Varrock, giving him the feathers and materials.",
          dialogue = { "I've got the feathers and materials you requested.", "Okay, here are the materials. Eagle me up." },
          highlights = {
            {
              kind = "npc",
              id = 554,
              name = "Asyff",
              coords = { 3281, 3398, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              varbit = "EAGLEPEAK_NICKOLAUS_CHAT",
              eq = 3
            },
            {
              has = 10167
            }
          },
          text = "Take the feathers, yellow dye, swamp tar and coins to Asyff in south-east Varrock to have a disguise made.",
          dialogue = { "Well, specifically I'm after a couple of bird costumes." },
          highlights = {
            {
              kind = "npc",
              id = 554,
              name = "Asyff",
              coords = { 3281, 3398, 0 }
            }
          }
        }
      }
    },
    {
      number = 9,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              varbit = "EAGLEPEAK_NICKOLAUS_CHAT",
              eq = 3
            },
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            }
          },
          text = "Pick up 10 eagle feathers from the piles in the main cavern.",
          highlights = {
            {
              kind = "object",
              id = 19922,
              name = "Feather pile",
              coords = { 2005, 4972, 3 }
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            }
          },
          text = "Shout to Nickolaus from across the chasm.",
          dialogue = { "The Ardougne zookeeper sent me to find you.", "So it's not that you're trapped then?", "Could I help at all?" },
          highlights = {
            {
              kind = "npc",
              id = 5127,
              name = "Nickolaus",
              coords = { 2006, 4960, 3 }
            }
          }
        }
      }
    },
    {
      number = 11,
      trackerValue = 15,
      text = "Enter Eagles' Peak through the rocky outcrop.",
      highlights = {
        {
          kind = "object",
          id = 19790,
          name = "Rocky outcrop",
          coords = { 2329, 3495, 0 }
        }
      }
    },
    {
      number = 12,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              varbit = "EAGLEPEAK_NICKOLAUS_CHAT",
              eq = 5
            },
            {
              box = { 1974, 4900, 1980, 4920, 2 }
            },
            {
              varbit = "EAGLEPEAK_PUZZLE3_NETTRAP",
              eq = 0
            }
          },
          text = "Take the bronze feather from the pedestal, then return to the main cavern.",
          highlights = {
            {
              kind = "object",
              id = 19984,
              name = "Pedestal",
              coords = { 1974, 4915, 2 }
            }
          }
        }
      }
    },
    {
      number = 13,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              varbit = "EAGLEPEAK_NICKOLAUS_CHAT",
              eq = 5
            },
            {
              box = { 1974, 4900, 1980, 4920, 2 }
            }
          },
          text = "Try to take the feather, then use the four winches in the corners of the room to lower the net, and take the bronze feather.",
          highlights = {
            {
              kind = "object",
              id = 19976,
              name = "Winch",
              coords = { 1970, 4919, 2 }
            }
          }
        }
      }
    },
    {
      number = 14,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              varbit = "EAGLEPEAK_NICKOLAUS_CHAT",
              eq = 5
            },
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            },
            {
              varbit = "EAGLEPEAK_NICKOLAUS_CHAT",
              eq = 5
            }
          },
          text = "Enter the south-western tunnel to the bronze room.",
          highlights = {
            {
              kind = "object",
              id = 19909,
              name = "Tunnel",
              coords = { 1986, 4949, 3 }
            }
          }
        }
      }
    },
    {
      number = 15,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10177
            },
            {
              box = { 1925, 4863, 1976, 4885, 2 }
            },
            {
              varbit = "EAGLEPEAK_PUZZLE2_TRACKING",
              eq = 6
            }
          },
          text = "Return to the main cavern.",
          highlights = {
            {
              kind = "object",
              id = 19900,
              name = "Exit",
              coords = { 1947, 4867, 2 }
            }
          }
        }
      }
    },
    {
      number = 16,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10177
            },
            {
              box = { 1925, 4863, 1976, 4885, 2 }
            },
            {
              varbit = "EAGLEPEAK_PUZZLE2_TRACKING",
              eq = 5
            }
          },
          text = "Pick up the silver feather.",
          highlights = {
            {
              kind = "object",
              id = 11385,
              name = "Opening",
              coords = { 1971, 4886, 2 }
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10177
            },
            {
              box = { 1925, 4863, 1976, 4885, 2 }
            },
            {
              varbit = "EAGLEPEAK_PUZZLE2_TRACKING",
              eq = 4
            }
          },
          text = "Right-click threaten the kebbit that appears.",
          dialogue = { "Taunt the kebbit." },
          highlights = {
            {
              kind = "npc",
              id = 5137,
              name = "Kebbit",
              coords = { 1971, 4880, 2 }
            }
          }
        }
      }
    },
    {
      number = 18,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10177
            },
            {
              box = { 1925, 4863, 1976, 4885, 2 }
            },
            {
              varbit = "EAGLEPEAK_PUZZLE2_TRACKING",
              eq = 3
            }
          },
          text = "Inspect the opening north of the second rock.",
          highlights = {
            {
              kind = "object",
              id = 11385,
              name = "Opening",
              coords = { 1971, 4886, 2 }
            }
          }
        }
      }
    },
    {
      number = 19,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10177
            },
            {
              box = { 1925, 4863, 1976, 4885, 2 }
            },
            {
              varbit = "EAGLEPEAK_PUZZLE2_TRACKING",
              eq = 2
            }
          },
          text = "Inspect the rocks north-east of the last rock.",
          highlights = {
            {
              kind = "object",
              id = 19970,
              name = "Rocks",
              coords = { 1967, 4879, 2 }
            }
          }
        }
      }
    },
    {
      number = 20,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10177
            },
            {
              box = { 1925, 4863, 1976, 4885, 2 }
            },
            {
              varbit = "EAGLEPEAK_PUZZLE2_TRACKING",
              eq = 1
            }
          },
          text = "Inspect the rocks east of the pedestal.",
          highlights = {
            {
              kind = "object",
              id = 19969,
              name = "Rocks",
              coords = { 1961, 4875, 2 }
            }
          }
        }
      }
    },
    {
      number = 21,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10177
            },
            {
              box = { 1925, 4863, 1976, 4885, 2 }
            }
          },
          text = "Inspect the stone pedestal to start the tracking puzzle.",
          highlights = {
            {
              kind = "object",
              id = 19974,
              name = "Stone pedestal",
              coords = { 1947, 4873, 2 }
            }
          }
        }
      }
    },
    {
      number = 22,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10177
            },
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            },
            {
              has = 10177
            }
          },
          text = "Enter the north-western tunnel to the silver room.",
          highlights = {
            {
              kind = "object",
              id = 19903,
              name = "Tunnel",
              coords = { 1986, 4972, 3 }
            }
          }
        }
      }
    },
    {
      number = 23,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10176
            },
            {
              any = {
                {
                  box = { 1924, 4890, 1959, 4921, 2 }
                },
                {
                  box = { 1959, 4890, 1985, 4901, 2 }
                }
              }
            },
            {
              varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD3",
              eq = 1
            }
          },
          text = "Grab the golden feather from the pedestal.",
          highlights = {
            {
              kind = "object",
              id = 19950,
              name = "Pedestal",
              coords = { 1928, 4907, 2 }
            }
          }
        }
      }
    },
    {
      number = 24,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10176
            },
            {
              any = {
                {
                  box = { 1924, 4890, 1959, 4921, 2 }
                },
                {
                  box = { 1959, 4890, 1985, 4901, 2 }
                }
              }
            },
            {
              has = 10178
            }
          },
          text = "Solve the bird-feeder puzzle: pull the levers and fill the marked feeders in turn to guide the mechanical bird to the pressure plate.",
          highlights = {
            {
              kind = "object",
              id = 19946,
              name = "Lever",
              coords = { 1935, 4902, 2 }
            }
          }
        }
      }
    },
    {
      number = 25,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10176
            },
            {
              any = {
                {
                  box = { 1924, 4890, 1959, 4921, 2 }
                },
                {
                  box = { 1959, 4890, 1985, 4901, 2 }
                }
              }
            }
          },
          text = "Collect 6 odd bird seed from the birdseed dispenser.",
          highlights = {
            {
              kind = "object",
              id = 19919,
              name = "Birdseed dispenser",
              coords = { 1958, 4906, 2 }
            }
          }
        }
      }
    },
    {
      number = 26,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10176
            },
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            },
            {
              has = 10177
            },
            {
              varbit = "EAGLEPEAK_PUZZLE2_TRACKING",
              eq = 6
            }
          },
          text = "Enter the north-east tunnel to the gold room.",
          highlights = {
            {
              kind = "object",
              id = 19897,
              name = "Tunnel",
              coords = { 2023, 4982, 3 }
            }
          }
        }
      }
    },
    {
      number = 27,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10175
            },
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            },
            {
              has = 10175
            },
            {
              has = 10176
            },
            {
              has = 10177
            }
          },
          text = "Use all three crystal feathers on the stone door in the main cavern.",
          highlights = {
            {
              kind = "object",
              id = 19991,
              name = "Stone door",
              coords = { 2003, 4948, 3 }
            }
          }
        }
      }
    },
    {
      number = 28,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10175
            },
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            },
            {
              has = 10175
            }
          },
          text = "Use the golden feather on the stone door.",
          highlights = {
            {
              kind = "object",
              id = 19991,
              name = "Stone door",
              coords = { 2003, 4948, 3 }
            }
          }
        }
      }
    },
    {
      number = 29,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10175
            },
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            },
            {
              has = 10176
            }
          },
          text = "Use the silver feather on the stone door.",
          highlights = {
            {
              kind = "object",
              id = 19991,
              name = "Stone door",
              coords = { 2003, 4948, 3 }
            }
          }
        }
      }
    },
    {
      number = 30,
      trackerValue = 15,
      rules = {
        {
          when = {
            {
              has = 10175
            },
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            },
            {
              has = 10177
            }
          },
          text = "Use the bronze feather on the stone door.",
          highlights = {
            {
              kind = "object",
              id = 19991,
              name = "Stone door",
              coords = { 2003, 4948, 3 }
            }
          }
        }
      }
    },
    {
      number = 31,
      trackerValue = 20,
      text = "Enter Eagles' Peak through the rocky outcrop.",
      highlights = {
        {
          kind = "object",
          id = 19790,
          name = "Rocky outcrop",
          coords = { 2329, 3495, 0 }
        }
      }
    },
    {
      number = 32,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            }
          },
          text = "Go through the feather door and sneak past the eagle while wearing your eagle disguise.",
          highlights = {
            {
              kind = "npc",
              id = 5133,
              name = "Eagle",
              coords = { 2008, 4955, 3 }
            }
          }
        }
      }
    },
    {
      number = 33,
      trackerValue = 20,
      rules = {
        {
          when = {
            {
              box = { 2002, 4956, 2010, 4962, 3 }
            }
          },
          text = "Speak to Nickolaus.",
          highlights = {
            {
              kind = "npc",
              id = 5128,
              name = "Nickolaus",
              coords = { 2006, 4960, 3 }
            }
          }
        }
      }
    },
    {
      number = 34,
      trackerValue = 25,
      text = "Speak to Nickolaus in his camp north of Eagles' Peak.",
      highlights = {
        {
          kind = "npc",
          id = 5128,
          name = "Nickolaus",
          coords = { 2317, 3504, 0 }
        }
      },
      dialogue = { "Well I was originally sent to find you because of a ferret.", "That sounds good to me." }
    },
    {
      number = 35,
      trackerValue = 25,
      rules = {
        {
          when = {
            {
              box = { 1983, 4940, 2035, 4987, 3 }
            }
          },
          text = "Leave the peak.",
          highlights = {
            {
              kind = "object",
              id = 19891,
              name = "Exit",
              coords = { 1993, 4983, 3 }
            }
          }
        }
      }
    },
    {
      number = 36,
      trackerValue = 35,
      text = "Bring the ferret back to Charlie in the Ardougne Zoo to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 5138,
          name = "Charlie",
          coords = { 2607, 3264, 0 }
        }
      }
    }
  }
}
