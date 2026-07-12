return {
  id = "murder_mystery",
  title = "Murder Mystery",
  series = "No Series",
  members = true,
  difficulty = "Novice",
  length = "Medium",
  questPoints = 3,
  age = "Fifth Age",
  release = "2003-06-09",
  start = {
    text = "Talk to the Guard investigating the murder in the garden of Sinclair Mansion, north of Seers' Village.",
    npc = {
      name = "Guard",
      id = 812
    },
    coords = { 2741, 3561, 0 }
  },
  requirements = {
    quests = {},
    skills = {},
    other = {}
  },
  recommended = {
    skills = {},
    items = {},
    other = { "The culprit, murder weapon, thread colour and poison are randomised per player, so the deduction steps depend on your own evidence." }
  },
  itemsRequired = {},
  itemsOnQuest = {
    {
      name = "Criminal's thread",
      id = 1808
    },
    {
      name = "Pungent pot",
      id = 1812
    },
    {
      name = "Murderer's dagger",
      id = 1813
    },
    {
      name = "Flypaper",
      id = 1811
    },
    {
      name = "Pot of flour",
      id = 1933
    },
    {
      name = "Unidentified fingerprints",
      id = 1815
    }
  },
  enemies = {},
  rewards = {
    questPoints = 3,
    experience = {
      {
        skill = "Crafting",
        amount = 1406
      }
    },
    items = {
      {
        name = "Coins",
        id = 995,
        quantity = 2000
      }
    },
    other = {}
  },
  tracker = {
    var = 2364,
    start = 1,
    complete = 2
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to the Guard in the garden of Sinclair Mansion to start the investigation.",
      highlights = {
        {
          kind = "npc",
          id = 812,
          name = "Guard",
          coords = { 2741, 3561, 0 }
        }
      },
      dialogue = { "[Accept Quest]" }
    },
    {
      number = 2,
      trackerValue = 1,
      text = "Search the window of the murder room for a piece of thread from the killer's clothing.",
      highlights = {
        {
          kind = "object",
          id = 26123,
          name = "Window",
          coords = { 2748, 3577, 0 }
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
              any = {
                {
                  has = 1808
                },
                {
                  has = 1809
                },
                {
                  has = 1810
                }
              }
            }
          },
          text = "Pick up the pungent pot near the body.",
          highlights = {
            {
              kind = "item",
              id = 1812,
              name = "Pungent pot",
              coords = { 2747, 3579, 0 }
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
              has = 1812
            }
          },
          text = "Pick up the murderer's dagger by the body.",
          highlights = {
            {
              kind = "item",
              id = 1813,
              name = "Murderer's dagger",
              coords = { 2746, 3578, 0 }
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
              has = 1812
            },
            {
              any = {
                {
                  has = 1813
                },
                {
                  has = 1814
                }
              }
            }
          },
          text = "Collect flypaper from the sacks in the flour mill.",
          highlights = {
            {
              kind = "object",
              id = 2663,
              name = "Sacks",
              coords = { 2731, 3582, 0 }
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
              has = 1812
            },
            {
              has = 1811
            },
            {
              any = {
                {
                  has = 1813
                },
                {
                  has = 1814
                }
              }
            }
          },
          text = "Fill a pot with flour from the flour barrel in the mill.",
          highlights = {
            {
              kind = "object",
              id = 26122,
              name = "Flour barrel",
              coords = { 2733, 3582, 0 }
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
              has = 1812
            },
            {
              has = 1811
            },
            {
              has = 1933
            },
            {
              any = {
                {
                  has = 1813
                },
                {
                  has = 1814
                }
              }
            }
          },
          text = "Use the flour on the dagger, then use the flypaper on it to lift the fingerprint.",
          highlights = {
            {
              kind = "item",
              id = 1814,
              name = "Murderer's dagger"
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
              has = 1815
            }
          },
          text = "Talk to the gossip near the mansion gate for a lead on the suspects.",
          dialogue = { "Who do you think was responsible?" },
          highlights = {
            {
              kind = "npc",
              id = 813,
              name = "Gossip",
              coords = { 2741, 3557, 0 }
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
              has = 1815
            },
            {
              dialog = "poison"
            }
          },
          text = "Talk to the poison salesman south of the mansion to find who bought poison.",
          dialogue = { "Who did you sell Poison to at the house?" },
          highlights = {
            {
              kind = "npc",
              id = 820,
              name = "Poison salesman",
              coords = { 2694, 3493, 0 }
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
              has = 1815
            },
            {
              dialog = "silver"
            }
          },
          text = "Get the suspect's silver item, dust it with flour and lift its print with flypaper, then compare it to the murderer's print to confirm the killer.",
          highlights = {
            {
              kind = "item",
              id = 1815,
              name = "Unidentified fingerprints"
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
              has = 1815
            },
            {
              any = {
                {
                  has = 1816
                },
                {
                  has = 1817
                },
                {
                  has = 1818
                },
                {
                  has = 1819
                },
                {
                  has = 1820
                },
                {
                  has = 1821
                }
              }
            }
          },
          text = "Report the murderer to the Guard to finish the quest.",
          dialogue = { "I know who did it!" },
          highlights = {
            {
              kind = "npc",
              id = 812,
              name = "Guard",
              coords = { 2741, 3561, 0 }
            }
          }
        }
      }
    }
  }
}
