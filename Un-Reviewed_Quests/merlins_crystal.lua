return {
  id = "merlins_crystal",
  title = "Merlin's Crystal",
  series = "Camelot",
  members = true,
  difficulty = "Intermediate",
  length = "Medium",
  questPoints = 6,
  age = "Fifth Age",
  release = "2002-02-27",
  start = {
    text = "Talk to King Arthur in Camelot Castle.",
    npc = {
      name = "King Arthur",
      id = 251
    },
    coords = { 2763, 3513, 0 }
  },
  requirements = {
    quests = {},
    skills = {},
    other = {
      {
        text = "Able to defeat Sir Mordred (level 39)."
      }
    }
  },
  recommended = {
    skills = {},
    items = {
      {
        name = "Varrock teleport",
        id = 8007
      },
      {
        name = "Camelot teleport",
        id = 8010
      },
      {
        name = "Falador teleport",
        id = 8009,
        quantity = 2
      }
    },
    other = {}
  },
  itemsRequired = {
    {
      name = "Combat gear and food",
      note = "For Sir Mordred (level 39)."
    },
    {
      name = "Bread",
      id = 2309
    },
    {
      name = "Tinderbox",
      id = 590
    },
    {
      name = "Bucket of wax",
      id = 30,
      note = "Can be obtained during the quest."
    },
    {
      name = "Bat bones",
      id = 530,
      note = "Can be obtained during the quest."
    }
  },
  itemsOnQuest = {
    {
      name = "Bucket",
      id = 1925
    },
    {
      name = "Insect repellent",
      id = 28
    },
    {
      name = "Black candle",
      id = 38
    },
    {
      name = "Lit black candle",
      id = 32
    },
    {
      name = "Excalibur",
      id = 35
    }
  },
  enemies = {
    {
      name = "Sir Mordred",
      level = 39
    },
    {
      name = "Giant bat",
      note = "Killed for bat bones."
    }
  },
  rewards = {
    questPoints = 6,
    experience = {},
    items = {
      {
        name = "Excalibur",
        id = 35,
        quantity = 1
      }
    },
    other = {}
  },
  tracker = {
    var = 2178,
    start = 1,
    complete = 7
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to King Arthur in Camelot Castle to start.",
      highlights = {
        {
          kind = "npc",
          id = 251,
          name = "King Arthur",
          coords = { 2763, 3513, 0 }
        }
      },
      dialogue = { "I want to become a knight of the round table!", "[Accept Quest]" }
    },
    {
      number = 2,
      trackerValue = 1,
      text = "Talk to Sir Gawain about how Merlin got trapped.",
      highlights = {
        {
          kind = "npc",
          id = 240,
          name = "Sir Gawain",
          coords = { 2758, 3504, 0 }
        }
      },
      dialogue = { "Do you know how Merlin got trapped?", "Thank you for the information!" }
    },
    {
      number = 3,
      trackerValue = 2,
      text = "Go upstairs to talk to Lancelot.",
      highlights = {
        {
          kind = "object",
          id = 26106,
          name = "Staircase",
          coords = { 2751, 3511, 0 }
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
              box = { 2744, 3483, 2769, 3517, 1 }
            }
          },
          text = "Talk to Sir Lancelot about getting into Morgan Le Faye's stronghold.",
          dialogue = { "Any ideas on how to get into Morgan Le Faye's stronghold?" },
          highlights = {
            {
              kind = "npc",
              id = 239,
              name = "Sir Lancelot",
              coords = { 2760, 3511, 1 }
            }
          }
        }
      }
    },
    {
      number = 5,
      trackerValue = 3,
      text = "Hide in Arhein's crate behind the Candle Maker's shop in Catherby. Once inside the keep, attack Sir Mordred to make Morgan Le Faye appear.",
      highlights = {
        {
          kind = "object",
          id = 63,
          name = "Crate",
          coords = { 2801, 3442, 0 }
        }
      }
    },
    {
      number = 6,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2744, 3483, 2769, 3517, 1 }
            }
          },
          text = "Go back downstairs, then hide in Arhein's crate in Catherby.",
          highlights = {
            {
              kind = "object",
              id = 25604,
              name = "Staircase",
              coords = { 2751, 3512, 1 }
            }
          }
        }
      }
    },
    {
      number = 7,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2764, 3395, 2781, 3410, 0 }
            }
          },
          text = "Go up the stairs in the fortress.",
          highlights = {
            {
              kind = "object",
              id = 1722,
              name = "Stairs",
              coords = { 2770, 3405, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2764, 3395, 2781, 3410, 1 }
            }
          },
          text = "Go up another floor.",
          highlights = {
            {
              kind = "object",
              id = 1722,
              name = "Stairs",
              coords = { 2770, 3399, 1 }
            }
          }
        }
      }
    },
    {
      number = 9,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2764, 3395, 2781, 3410, 2 }
            }
          },
          text = "Go through Morgan Le Faye's dialogue. If you exit the dialogue you will have to fight Mordred again.",
          highlights = {
            {
              kind = "npc",
              id = 248,
              name = "Morgan Le Faye",
              coords = { 2770, 3403, 2 }
            }
          }
        }
      }
    },
    {
      number = 10,
      trackerValue = 4,
      text = "If you still need wax, grab the insect repellent from a house in north Catherby.",
      highlights = {
        {
          kind = "item",
          id = 28,
          name = "Insect repellent",
          coords = { 2807, 3450, 0 }
        }
      }
    },
    {
      number = 11,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              has = 28
            }
          },
          text = "Grab the bucket in the bee field west of Catherby.",
          highlights = {
            {
              kind = "item",
              id = 1925,
              name = "Bucket",
              coords = { 2766, 3441, 0 }
            }
          }
        }
      }
    },
    {
      number = 12,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              has = 28
            },
            {
              has = 1925
            }
          },
          text = "Use the insect repellent on a bee hive, then take some wax with the bucket.",
          highlights = {
            {
              kind = "object",
              id = 68,
              name = "Bee hive",
              coords = { 2762, 3443, 0 }
            }
          }
        }
      }
    },
    {
      number = 13,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              has = 30
            }
          },
          text = "Talk to the Candle Maker in Catherby twice until he gives you a black candle.",
          dialogue = { "Have you got any black candles?" },
          highlights = {
            {
              kind = "npc",
              id = 562,
              name = "Candle Maker",
              coords = { 2797, 3440, 0 }
            }
          }
        }
      }
    },
    {
      number = 14,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              any = {
                {
                  box = { 2764, 3395, 2781, 3410, 0 }
                },
                {
                  box = { 2764, 3395, 2781, 3410, 1 }
                },
                {
                  box = { 2764, 3395, 2781, 3410, 2 }
                }
              }
            }
          },
          text = "Return to Catherby.",
          highlights = {}
        }
      }
    },
    {
      number = 15,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 38
                },
                {
                  has = 32
                }
              }
            }
          },
          text = "Talk to the Lady of the Lake in Taverley to seek Excalibur.",
          dialogue = { "I seek the sword Excalibur." },
          highlights = {
            {
              kind = "npc",
              id = 250,
              name = "Lady of the Lake",
              coords = { 2924, 3404, 0 }
            }
          }
        }
      }
    },
    {
      number = 16,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 38
                },
                {
                  has = 32
                }
              }
            },
            {
              dialog = "That seems easy enough"
            }
          },
          text = "Attempt to enter the jewellery store in Port Sarim, then give bread to the beggar who appears.",
          highlights = {
            {
              kind = "object",
              id = 59,
              name = "Door",
              coords = { 3016, 3246, 0 }
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 38
                },
                {
                  has = 32
                }
              }
            },
            {
              has = 35
            }
          },
          text = "Read the altar in the Zamorak Temple in south-east Varrock to learn the magic words.",
          highlights = {
            {
              kind = "object",
              id = 61,
              name = "Altar",
              coords = { 3260, 3381, 0 }
            }
          }
        }
      }
    },
    {
      number = 18,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 38
                },
                {
                  has = 32
                }
              }
            },
            {
              has = 35
            },
            {
              dialog = "You find a small inscription"
            }
          },
          text = "Enter the gate towards Camelot Castle with Excalibur, the black candle, bat bones and a tinderbox.",
          highlights = {
            {
              kind = "object",
              id = 26082,
              name = "Gate",
              coords = { 2758, 3482, 0 }
            }
          }
        }
      }
    },
    {
      number = 19,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 38
                },
                {
                  has = 32
                }
              }
            },
            {
              has = 35
            },
            {
              dialog = "You find a small inscription"
            },
            {
              any = {
                {
                  box = { 2744, 3483, 2774, 3517, 0 }
                },
                {
                  box = { 2775, 3511, 2783, 3517, 0 }
                },
                {
                  box = { 2774, 3505, 2776, 3511, 0 }
                }
              }
            }
          },
          text = "Stand in the star symbol north-east of Camelot Castle.",
          highlights = {
            {
              kind = "object",
              id = 62,
              name = "Star",
              coords = { 2780, 3515, 0 }
            }
          }
        }
      }
    },
    {
      number = 20,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 38
                },
                {
                  has = 32
                }
              }
            },
            {
              has = 35
            },
            {
              dialog = "You find a small inscription"
            },
            {
              box = { 2780, 3515, 2780, 3515, 0 }
            }
          },
          text = "Light the black candle with your tinderbox.",
          highlights = {
            {
              kind = "item",
              id = 38,
              name = "Black candle"
            }
          }
        }
      }
    },
    {
      number = 21,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 38
                },
                {
                  has = 32
                }
              }
            },
            {
              has = 35
            },
            {
              dialog = "You find a small inscription"
            },
            {
              box = { 2780, 3515, 2780, 3515, 0 }
            },
            {
              has = 32
            }
          },
          text = "Right-click drop the bat bones in the star, then say the spell 'Snarthon Candtrick Termanto'.",
          highlights = {
            {
              kind = "item",
              id = 530,
              name = "Bat bones"
            }
          }
        }
      }
    },
    {
      number = 22,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              ["not"] = {
                has = 530
              }
            }
          },
          text = "Kill a Giant bat outside Keep Le Faye for some bat bones.",
          highlights = {
            {
              kind = "npc",
              id = 78,
              name = "Giant bat",
              coords = { 2757, 3401, 0 }
            }
          }
        }
      }
    },
    {
      number = 23,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              ["not"] = {
                has = 530
              }
            },
            {
              box = { 2764, 3395, 2781, 3410, 1 }
            }
          },
          text = "Climb down from Keep Le Faye.",
          highlights = {
            {
              kind = "object",
              id = 1723,
              name = "Stairs",
              coords = { 2769, 3405, 1 }
            }
          }
        }
      }
    },
    {
      number = 24,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              ["not"] = {
                has = 530
              }
            },
            {
              box = { 2764, 3395, 2781, 3410, 2 }
            }
          },
          text = "Climb down from Keep Le Faye.",
          highlights = {
            {
              kind = "object",
              id = 1723,
              name = "Stairs",
              coords = { 2769, 3399, 2 }
            }
          }
        }
      }
    },
    {
      number = 25,
      trackerValue = 5,
      text = "Go up the ladder in the south-east of Camelot Castle with Excalibur equipped.",
      highlights = {
        {
          kind = "object",
          id = 26107,
          name = "Ladder",
          coords = { 2769, 3493, 0 }
        }
      }
    },
    {
      number = 26,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              box = { 2765, 3490, 2770, 3495, 1 }
            }
          },
          text = "Go up the next ladder.",
          highlights = {
            {
              kind = "object",
              id = 26107,
              name = "Ladder",
              coords = { 2767, 3491, 1 }
            }
          }
        }
      }
    },
    {
      number = 27,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              box = { 2765, 3490, 2770, 3494, 2 }
            }
          },
          text = "Smash the giant crystal with Excalibur equipped.",
          highlights = {
            {
              kind = "object",
              id = 62,
              name = "Giant crystal",
              coords = { 2768, 3494, 2 }
            }
          }
        }
      }
    },
    {
      number = 28,
      trackerValue = 6,
      text = "Tell King Arthur you have freed Merlin.",
      highlights = {
        {
          kind = "npc",
          id = 251,
          name = "King Arthur",
          coords = { 2763, 3513, 0 }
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
              box = { 2765, 3490, 2770, 3495, 1 }
            }
          },
          text = "Climb down the ladder.",
          highlights = {
            {
              kind = "object",
              id = 25606,
              name = "Ladder",
              coords = { 2769, 3493, 1 }
            }
          }
        }
      }
    },
    {
      number = 30,
      trackerValue = 6,
      rules = {
        {
          when = {
            {
              box = { 2765, 3490, 2770, 3494, 2 }
            }
          },
          text = "Climb down the ladder.",
          highlights = {
            {
              kind = "object",
              id = 25606,
              name = "Ladder",
              coords = { 2767, 3491, 2 }
            }
          }
        }
      }
    }
  }
}
