return {
  id = "goblin_diplomacy",
  title = "Goblin Diplomacy",
  series = "No Series",
  members = false,
  difficulty = "Novice",
  length = "Short",
  questPoints = 5,
  age = "Fifth Age",
  release = "2001-05-08",
  start = {
    text = "Talk to General Wartface or General Bentnoze in Goblin Village.",
    npc = {
      name = "General Bentnoze",
      id = 4493
    },
    coords = { 2958, 3512, 0 }
  },
  requirements = {
    quests = {},
    skills = {},
    other = {}
  },
  recommended = {
    skills = {},
    items = {},
    other = {}
  },
  itemsRequired = {
    {
      name = "Blue dye",
      id = 1767,
      quantity = 1,
      note = "You can have Aggie in Draynor Village make you some for 2 woad leaves (bought from Wyson in Falador Park for 20 coins) and 5 coins."
    },
    {
      name = "Orange dye",
      id = 1769,
      quantity = 1,
      note = "This is made from red dye and yellow dye. Bring Aggie in Draynor Village 3 redberries and 5 coins for red dye, then 2 onions and 5 coins for yellow dye."
    },
    {
      name = "Goblin mail",
      id = 288,
      quantity = 3
    }
  },
  itemsOnQuest = {
    {
      name = "Blue goblin mail",
      id = 287
    },
    {
      name = "Orange goblin mail",
      id = 286
    }
  },
  enemies = {},
  rewards = {
    questPoints = 5,
    experience = {
      {
        skill = "Crafting",
        amount = 200
      }
    },
    items = {
      {
        name = "A Gold Bar",
        id = 2357,
        quantity = 1
      }
    },
    other = {}
  },
  tracker = {
    var = 2137,
    start = 1,
    complete = 6
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "You need three goblin mails, which you can find around the Goblin Village. The first is up the ladder in a crate in the south of the village.",
      highlights = {
        {
          kind = "object",
          id = 16450,
          name = "Ladder",
          coords = { 2954, 3497, 0 }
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
              box = { 2952, 3495, 2959, 3498, 2 }
            }
          },
          text = "Search the crate up the ladder.",
          highlights = {
            {
              kind = "object",
              id = 16561,
              name = "Large crate",
              coords = { 2955, 3498, 2 }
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
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            }
          },
          text = "Search the crate in the west of Goblin Village for goblin mail.",
          highlights = {
            {
              kind = "object",
              id = 16560,
              name = "Large crate",
              coords = { 2951, 3508, 0 }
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
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            },
            {
              varbit = "GOBDIP_CRATE2_SEARCHED",
              eq = 1
            }
          },
          text = "Search the crate north of the generals' hut in Goblin Village.",
          highlights = {
            {
              kind = "object",
              id = 16559,
              name = "Large crate",
              coords = { 2959, 3514, 0 }
            }
          }
        }
      }
    },
    {
      number = 5,
      trackerValue = 0,
      rules = {
        {
          when = {
            {
              box = { 2952, 3495, 2959, 3498, 2 }
            },
            {
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            }
          },
          text = "Go back down the ladder.",
          highlights = {
            {
              kind = "object",
              id = 16556,
              name = "Ladder",
              coords = { 2954, 3497, 2 }
            }
          }
        }
      }
    },
    {
      number = 6,
      trackerValue = 0,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 288,
                  quantity = 3
                },
                {
                  all = {
                    {
                      varbit = "GOBDIP_CRATE3_SEARCHED",
                      eq = 1
                    },
                    {
                      varbit = "GOBDIP_CRATE2_SEARCHED",
                      eq = 1
                    },
                    {
                      varbit = "GOBDIP_CRATE1_SEARCHED",
                      eq = 1
                    }
                  }
                }
              }
            }
          },
          text = "Use the blue dye on one of the goblin mail.",
          highlights = {
            {
              kind = "item",
              id = 1767,
              name = "Blue dye"
            },
            {
              kind = "item",
              id = 288,
              name = "Goblin mail"
            }
          }
        }
      }
    },
    {
      number = 7,
      trackerValue = 0,
      rules = {
        {
          when = {
            {
              has = 288
            },
            {
              has = 287
            }
          },
          text = "Use the orange dye on one of the goblin mail.",
          highlights = {
            {
              kind = "item",
              id = 1769,
              name = "Orange dye"
            },
            {
              kind = "item",
              id = 288,
              name = "Goblin mail"
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 0,
      rules = {
        {
          when = {
            {
              has = 288
            },
            {
              has = 287
            },
            {
              has = 286
            }
          },
          text = "Talk to one of the Goblin Generals in Goblin Village.",
          dialogue = { "So how is life for the goblins?", "Wouldn't you prefer peace?", "Do you want me to pick an armour colour for you?" },
          highlights = {
            {
              kind = "npc",
              id = 4493,
              name = "General Bentnoze",
              coords = { 2958, 3512, 0 }
            },
            {
              kind = "item",
              id = 286,
              name = "Orange goblin mail"
            }
          }
        }
      }
    },
    {
      number = 9,
      trackerValue = 3,
      text = "You need three goblin mails, which you can find around the Goblin Village. The first is up the ladder in a crate in the south of the village.",
      highlights = {
        {
          kind = "object",
          id = 16450,
          name = "Ladder",
          coords = { 2954, 3497, 0 }
        }
      }
    },
    {
      number = 10,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              box = { 2952, 3495, 2959, 3498, 2 }
            }
          },
          text = "Search the crate up the ladder.",
          highlights = {
            {
              kind = "object",
              id = 16561,
              name = "Large crate",
              coords = { 2955, 3498, 2 }
            }
          }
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
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            }
          },
          text = "Search the crate in the west of Goblin Village for goblin mail.",
          highlights = {
            {
              kind = "object",
              id = 16560,
              name = "Large crate",
              coords = { 2951, 3508, 0 }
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
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            },
            {
              varbit = "GOBDIP_CRATE2_SEARCHED",
              eq = 1
            }
          },
          text = "Search the crate north of the generals' hut in Goblin Village.",
          highlights = {
            {
              kind = "object",
              id = 16559,
              name = "Large crate",
              coords = { 2959, 3514, 0 }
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
              box = { 2952, 3495, 2959, 3498, 2 }
            },
            {
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            }
          },
          text = "Go back down the ladder.",
          highlights = {
            {
              kind = "object",
              id = 16556,
              name = "Ladder",
              coords = { 2954, 3497, 2 }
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
              any = {
                {
                  has = 288,
                  quantity = 3
                },
                {
                  all = {
                    {
                      varbit = "GOBDIP_CRATE3_SEARCHED",
                      eq = 1
                    },
                    {
                      varbit = "GOBDIP_CRATE2_SEARCHED",
                      eq = 1
                    },
                    {
                      varbit = "GOBDIP_CRATE1_SEARCHED",
                      eq = 1
                    }
                  }
                }
              }
            }
          },
          text = "Use the blue dye on one of the goblin mail.",
          highlights = {
            {
              kind = "item",
              id = 1767,
              name = "Blue dye"
            },
            {
              kind = "item",
              id = 288,
              name = "Goblin mail"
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
              has = 288
            },
            {
              has = 287
            }
          },
          text = "Use the orange dye on one of the goblin mail.",
          highlights = {
            {
              kind = "item",
              id = 1769,
              name = "Orange dye"
            },
            {
              kind = "item",
              id = 288,
              name = "Goblin mail"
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
              has = 288
            },
            {
              has = 287
            },
            {
              has = 286
            }
          },
          text = "Talk to one of the Goblin Generals in Goblin Village.",
          highlights = {
            {
              kind = "npc",
              id = 4493,
              name = "General Bentnoze",
              coords = { 2958, 3512, 0 }
            },
            {
              kind = "item",
              id = 286,
              name = "Orange goblin mail"
            }
          }
        }
      }
    },
    {
      number = 17,
      trackerValue = 4,
      text = "You need three goblin mails, which you can find around the Goblin Village. The first is up the ladder in a crate in the south of the village.",
      highlights = {
        {
          kind = "object",
          id = 16450,
          name = "Ladder",
          coords = { 2954, 3497, 0 }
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
              box = { 2952, 3495, 2959, 3498, 2 }
            }
          },
          text = "Search the crate up the ladder.",
          highlights = {
            {
              kind = "object",
              id = 16561,
              name = "Large crate",
              coords = { 2955, 3498, 2 }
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
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            }
          },
          text = "Search the crate in the west of Goblin Village for goblin mail.",
          highlights = {
            {
              kind = "object",
              id = 16560,
              name = "Large crate",
              coords = { 2951, 3508, 0 }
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
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            },
            {
              varbit = "GOBDIP_CRATE2_SEARCHED",
              eq = 1
            }
          },
          text = "Search the crate north of the generals' hut in Goblin Village.",
          highlights = {
            {
              kind = "object",
              id = 16559,
              name = "Large crate",
              coords = { 2959, 3514, 0 }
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
              box = { 2952, 3495, 2959, 3498, 2 }
            },
            {
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            }
          },
          text = "Go back down the ladder.",
          highlights = {
            {
              kind = "object",
              id = 16556,
              name = "Ladder",
              coords = { 2954, 3497, 2 }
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
              any = {
                {
                  has = 288,
                  quantity = 2
                },
                {
                  all = {
                    {
                      varbit = "GOBDIP_CRATE3_SEARCHED",
                      eq = 1
                    },
                    {
                      varbit = "GOBDIP_CRATE2_SEARCHED",
                      eq = 1
                    },
                    {
                      varbit = "GOBDIP_CRATE1_SEARCHED",
                      eq = 1
                    }
                  }
                }
              }
            }
          },
          text = "Use the blue dye on one of the goblin mail.",
          highlights = {
            {
              kind = "item",
              id = 1767,
              name = "Blue dye"
            },
            {
              kind = "item",
              id = 288,
              name = "Goblin mail"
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
              has = 287
            }
          },
          text = "Talk to one of the Goblin Generals in Goblin Village again.",
          dialogue = { "What about a different colour?", "[Accept Quest]" },
          highlights = {
            {
              kind = "npc",
              id = 4493,
              name = "General Bentnoze",
              coords = { 2958, 3512, 0 }
            },
            {
              kind = "item",
              id = 287,
              name = "Blue goblin mail"
            }
          }
        }
      }
    },
    {
      number = 24,
      trackerValue = 5,
      text = "You need three goblin mails, which you can find around the Goblin Village. The first is up the ladder in a crate in the south of the village.",
      highlights = {
        {
          kind = "object",
          id = 16450,
          name = "Ladder",
          coords = { 2954, 3497, 0 }
        }
      }
    },
    {
      number = 25,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              box = { 2952, 3495, 2959, 3498, 2 }
            }
          },
          text = "Search the crate up the ladder.",
          highlights = {
            {
              kind = "object",
              id = 16561,
              name = "Large crate",
              coords = { 2955, 3498, 2 }
            }
          }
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
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            }
          },
          text = "Search the crate in the west of Goblin Village for goblin mail.",
          highlights = {
            {
              kind = "object",
              id = 16560,
              name = "Large crate",
              coords = { 2951, 3508, 0 }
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
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            },
            {
              varbit = "GOBDIP_CRATE2_SEARCHED",
              eq = 1
            }
          },
          text = "Search the crate north of the generals' hut in Goblin Village.",
          highlights = {
            {
              kind = "object",
              id = 16559,
              name = "Large crate",
              coords = { 2959, 3514, 0 }
            }
          }
        }
      }
    },
    {
      number = 28,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              box = { 2952, 3495, 2959, 3498, 2 }
            },
            {
              varbit = "GOBDIP_CRATE3_SEARCHED",
              eq = 1
            }
          },
          text = "Go back down the ladder.",
          highlights = {
            {
              kind = "object",
              id = 16556,
              name = "Ladder",
              coords = { 2954, 3497, 2 }
            }
          }
        }
      }
    },
    {
      number = 29,
      trackerValue = 5,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 288
                },
                {
                  all = {
                    {
                      varbit = "GOBDIP_CRATE3_SEARCHED",
                      eq = 1
                    },
                    {
                      varbit = "GOBDIP_CRATE2_SEARCHED",
                      eq = 1
                    },
                    {
                      varbit = "GOBDIP_CRATE1_SEARCHED",
                      eq = 1
                    }
                  }
                }
              }
            }
          },
          text = "Talk to one of the Goblin Generals in Goblin Village once more.",
          dialogue = { "So how is life for the goblins?", "Yes, Wartface looks fat", "I have some brown armour here." },
          highlights = {
            {
              kind = "npc",
              id = 4493,
              name = "General Bentnoze",
              coords = { 2958, 3512, 0 }
            },
            {
              kind = "item",
              id = 288,
              name = "Goblin mail"
            }
          }
        }
      }
    }
  }
}
