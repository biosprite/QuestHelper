return {
  id = "tai_bwo_wannai_trio",
  title = "Tai Bwo Wannai Trio",
  series = "No Series",
  members = true,
  difficulty = "Intermediate",
  length = "Long",
  questPoints = 2,
  age = "Sixth Age",
  release = "2004-09-14",
  start = {
    text = "Talk to Timfraku upstairs in his house in Tai Bwo Wannai.",
    npc = {
      name = "Timfraku",
      id = 1162
    },
    coords = { 2782, 3087, 0 }
  },
  requirements = {
    quests = {
      {
        id = "jungle_potion",
        title = "Jungle Potion"
      }
    },
    skills = {
      {
        skill = "Firemaking",
        level = 30
      },
      {
        skill = "Cooking",
        level = 30
      },
      {
        skill = "Agility",
        level = 15
      },
      {
        skill = "Fishing",
        level = 5
      }
    },
    other = {
      {
        text = "65 Fishing to catch raw karambwan (ironman only, if you burn the one you are given).",
        ironman = true
      }
    }
  },
  recommended = {
    skills = {},
    items = {
      {
        name = "Jogre bones",
        id = 3125
      },
      {
        name = "Extra raw karambwan",
        id = 3142,
        note = "In case you burn the one you are given."
      },
      {
        name = "Antipoison"
      },
      {
        name = "Stamina potions"
      },
      {
        name = "Dramen staff",
        note = "For fairy ring access."
      },
      {
        name = "Food"
      }
    },
    other = {}
  },
  itemsRequired = {
    {
      name = "Coins",
      id = 995,
      quantity = 30
    },
    {
      name = "Hammer"
    },
    {
      name = "Small fishing net",
      id = 303
    },
    {
      name = "Pestle and mortar",
      id = 233
    },
    {
      name = "Iron spear or better",
      id = 1239,
      note = "You will lose the spear. Bone and black spears do not work."
    },
    {
      name = "Agility potion (4)",
      id = 3032
    },
    {
      name = "Ranged or Magic equipment",
      note = "To kill a level 3 monkey."
    },
    {
      name = "Tinderbox",
      id = 590
    },
    {
      name = "Sliced banana or a knife",
      id = 946
    },
    {
      name = "Any logs to make a fire"
    },
    {
      name = "Raw karambwan",
      id = 3142
    }
  },
  itemsOnQuest = {
    {
      name = "Raw karambwanji",
      id = 3150
    },
    {
      name = "Karambwan vessel",
      id = 3157
    },
    {
      name = "Karamjan rum",
      id = 431
    },
    {
      name = "Jogre bones",
      id = 3125
    },
    {
      name = "Seaweed",
      id = 401
    },
    {
      name = "Monkey corpse",
      id = 3166
    },
    {
      name = "Crafting manual",
      id = 3161
    }
  },
  enemies = {
    {
      name = "Jogre",
      note = "Killed for jogre bones, south of Tiadeche."
    },
    {
      name = "Monkey",
      level = 3,
      note = "Killed with Ranged or Magic for its corpse."
    }
  },
  rewards = {
    questPoints = 2,
    experience = {
      {
        skill = "Cooking",
        amount = 5000
      },
      {
        skill = "Fishing",
        amount = 5000
      },
      {
        skill = "Attack",
        amount = 2500
      },
      {
        skill = "Strength",
        amount = 2500
      }
    },
    items = {
      {
        name = "Coins",
        id = 995,
        quantity = 2000
      }
    },
    other = { "Ability to catch and cook karambwans.", "Ability to use Tai Bwo Wannai teleport scrolls.", "Ability to complete the Smithing section of Barbarian Training." }
  },
  tracker = {
    var = 2523,
    start = 2,
    complete = 6
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Climb the ladder to Timfraku's house in Tai Bwo Wannai.",
      highlights = {
        {
          kind = "object",
          id = 1747,
          name = "Ladder",
          coords = { 2782, 3087, 0 }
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
              box = { 2778, 3084, 2786, 3090, 1 }
            }
          },
          text = "Talk to Timfraku.",
          dialogue = { "Any option", "Trufitus sent me.", "Your gratitude is all I deserve.", "Accept Quest" },
          highlights = {
            {
              kind = "npc",
              id = 1162,
              name = "Timfraku",
              coords = { 2782, 3088, 1 }
            }
          }
        }
      }
    },
    {
      number = 3,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              has = 3159,
              quantity = 2
            },
            {
              has = 431
            }
          },
          text = "Slice a banana with a knife. Bananas grow in the plantation.",
          highlights = {
            {
              kind = "item",
              id = 946,
              name = "Knife"
            }
          }
        }
      }
    },
    {
      number = 4,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              has = 3159,
              quantity = 2
            }
          },
          text = "Buy some karamjan rum from Zembo at Musa Point.",
          highlights = {
            {
              kind = "npc",
              id = 31088,
              name = "Zembo",
              coords = { 2925, 3143, 0 }
            }
          }
        }
      }
    },
    {
      number = 5,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              has = 3157,
              quantity = 2
            }
          },
          text = "Use a karambwanji on each karambwan vessel to fill them.",
          highlights = {
            {
              kind = "item",
              id = 3157,
              name = "Karambwan vessel"
            }
          }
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
              any = {
                {
                  has = 3157
                },
                {
                  has = 3159
                }
              }
            }
          },
          text = "Get a second vessel from Lubufu: ask what he uses to catch them, drop the first, get another, then pick the first back up. You need two.",
          dialogue = { "I wasn't going anywhere..." },
          highlights = {
            {
              kind = "npc",
              id = 1171,
              name = "Lubufu",
              coords = { 2769, 3171, 0 }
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
              has = 3150,
              quantity = 23
            }
          },
          text = "Go to Brimhaven and talk to Lubufu. Ask what he does twice, then give him the karambwanji.",
          dialogue = { "Talk about him...", "What do you do?", "What do you use for bait?", "Talk about him...", "What do you do?", "I could help collect the bait.", "You sound like you could do with the help." },
          highlights = {
            {
              kind = "npc",
              id = 1171,
              name = "Lubufu",
              coords = { 2769, 3171, 0 }
            }
          }
        }
      }
    },
    {
      number = 8,
      trackerValue = 3,
      text = "Using a small fishing net, catch at least 23 raw karambwanji just south of Tai Bwo Wannai.",
      highlights = {
        {
          kind = "npc",
          id = 1174,
          name = "Karambwanji",
          coords = { 2791, 3019, 0 }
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
              has = 3159,
              quantity = 2
            },
            {
              has = 3159,
              quantity = 2
            },
            {
              has = 3164
            },
            {
              dialog = "What is it?"
            }
          },
          text = "Talk to Tiadeche again to be asked to research the vessel.",
          highlights = {
            {
              kind = "npc",
              id = 1163,
              name = "Tiadeche",
              coords = { 2912, 3116, 0 }
            }
          }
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
              has = 3159,
              quantity = 2
            },
            {
              has = 3159,
              quantity = 2
            },
            {
              has = 3164
            },
            {
              dialog = "I will return only when I have caught a Karambwan"
            }
          },
          text = "Use a filled vessel on Tiadeche, then finish the dialogue and accept the karambwan he offers.",
          dialogue = { "Is there anything I can do to help?" },
          highlights = {
            {
              kind = "npc",
              id = 1163,
              name = "Tiadeche",
              coords = { 2912, 3116, 0 }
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
              has = 3159,
              quantity = 2
            },
            {
              has = 3159,
              quantity = 2
            },
            {
              has = 3164
            }
          },
          text = "Talk to Tiadeche in east Karamja, near fairy ring DKP.",
          highlights = {
            {
              kind = "npc",
              id = 1163,
              name = "Tiadeche",
              coords = { 2912, 3116, 0 }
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
              has = 3159,
              quantity = 2
            },
            {
              has = 3159,
              quantity = 2
            },
            {
              has = 431
            },
            {
              has = 3162
            }
          },
          text = "Add the banana slices to the karamjan rum.",
          highlights = {
            {
              kind = "item",
              id = 431,
              name = "Karamjan rum"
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              any = {
                {
                  has = 3152
                },
                {
                  has = 3153
                },
                {
                  has = 3154
                }
              }
            }
          },
          text = "Use the karambwan paste on an iron or better spear.",
          highlights = {
            {
              kind = "item",
              id = 1239,
              name = "Spear"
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              has = 3146
            }
          },
          text = "Use a pestle and mortar on the poison karambwan.",
          highlights = {
            {
              kind = "item",
              id = 3146,
              name = "Poison karambwan"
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              any = {
                {
                  has = 3142
                },
                {
                  has = 3146
                }
              }
            }
          },
          text = "Cook the karambwan on a fire for a poison karambwan. You may fail and need to try again.",
          highlights = {
            {
              kind = "item",
              id = 3142,
              name = "Raw karambwan"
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              has = 3128
            },
            {
              any = {
                {
                  has = 3142
                },
                {
                  has = 3146
                }
              }
            }
          },
          text = "Right-click use the pasty jogre bones on a fire to cook them.",
          highlights = {
            {
              kind = "object",
              id = 2732,
              name = "Fire",
              coords = { 2790, 3048, 0 }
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              has = 3128
            }
          },
          text = "Fish a raw karambwan next to Tiadeche with a loaded vessel, or buy one.",
          highlights = {
            {
              kind = "npc",
              id = 1163,
              name = "Tiadeche",
              coords = { 2912, 3116, 0 }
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              has = 3127
            },
            {
              has = 3155
            }
          },
          text = "Use the karambwanji paste on the burnt jogre bones.",
          highlights = {
            {
              kind = "item",
              id = 3155,
              name = "Karambwanji paste"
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              has = 3127
            }
          },
          text = "Use a pestle and mortar on a karambwanji to make karambwanji paste.",
          highlights = {
            {
              kind = "item",
              id = 3150,
              name = "Raw karambwanji"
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              any = {
                {
                  has = 3125
                },
                {
                  has = 3128
                },
                {
                  has = 3130
                }
              }
            }
          },
          text = "Use a tinderbox on the jogre bones to burn them, then pick up the burnt bones.",
          highlights = {
            {
              kind = "item",
              id = 3125,
              name = "Jogre bones"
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              has = 401
            }
          },
          text = "Get some jogre bones by killing the jogres south of Tiadeche.",
          dialogue = { "Yes" },
          highlights = {
            {
              kind = "npc",
              id = 113,
              name = "Jogre",
              coords = { 2925, 3062, 0 }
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
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            },
            {
              dialog = "Take a Karambwan vessel to my brother Tinsay"
            }
          },
          text = "Pick up some seaweed from Karamja's coast.",
          highlights = {
            {
              kind = "item",
              id = 401,
              name = "Seaweed"
            }
          }
        }
      }
    },
    {
      number = 23,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              any = {
                {
                  has = 3168
                },
                {
                  dialog = "how necessary that was"
                }
              }
            },
            {
              any = {
                {
                  has = 3130
                },
                {
                  dialog = "A near lifetime of craving satisfied"
                }
              }
            },
            {
              any = {
                {
                  has = 3164
                },
                {
                  dialog = "Hits just the spot"
                }
              }
            }
          },
          text = "Talk to Tinsay on Cairn Isle, giving him the banana rum, marinated bones and seaweed sandwich he asks for.",
          dialogue = { "Yes." },
          highlights = {
            {
              kind = "npc",
              id = 1165,
              name = "Tinsay",
              coords = { 2764, 2975, 0 }
            }
          }
        }
      }
    },
    {
      number = 24,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              has = 3167
            }
          },
          text = "Use the seaweed on the monkey skin to make a seaweed sandwich.",
          highlights = {
            {
              kind = "item",
              id = 401,
              name = "Seaweed"
            }
          }
        }
      }
    },
    {
      number = 25,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              has = 3166
            }
          },
          text = "Use the monkey corpse on Tamayu to have him skin it.",
          highlights = {
            {
              kind = "npc",
              id = 1167,
              name = "Tamayu",
              coords = { 2845, 3041, 0 }
            }
          }
        }
      }
    },
    {
      number = 26,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              dialog = "slay the Shaikahan"
            }
          },
          text = "Kill a monkey with Ranged or Magic to get a monkey corpse.",
          highlights = {
            {
              kind = "npc",
              id = 132,
              name = "Monkey"
            }
          }
        }
      }
    },
    {
      number = 27,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              dialog = "hand over the agility potion to Tamayu"
            },
            {
              dialog = "hand the spear to Tamayu"
            }
          },
          text = "Go on a hunt with Tamayu.",
          dialogue = { "Take me on your next hunt for the Shaikahan." },
          highlights = {
            {
              kind = "npc",
              id = 1167,
              name = "Tamayu",
              coords = { 2845, 3041, 0 }
            }
          }
        }
      }
    },
    {
      number = 28,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              dialog = "hand over the agility potion to Tamayu"
            }
          },
          text = "Use the poisoned spear on Tamayu.",
          highlights = {
            {
              kind = "npc",
              id = 1167,
              name = "Tamayu",
              coords = { 2845, 3041, 0 }
            }
          }
        }
      }
    },
    {
      number = 29,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              dialog = "I cannot do enough damage with this spear"
            }
          },
          text = "Use an agility potion (4) on Tamayu.",
          highlights = {
            {
              kind = "npc",
              id = 1167,
              name = "Tamayu",
              coords = { 2845, 3041, 0 }
            }
          }
        }
      }
    },
    {
      number = 30,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            },
            {
              any = {
                {
                  has = 3171
                },
                {
                  has = 3172
                },
                {
                  has = 3173
                },
                {
                  has = 3174
                },
                {
                  has = 3175
                },
                {
                  has = 3176
                }
              }
            }
          },
          text = "Talk to Tamayu, north of Shilo Village near the mining sign.",
          dialogue = { "When will you succeed?", "Yes" },
          highlights = {
            {
              kind = "npc",
              id = 1167,
              name = "Tamayu",
              coords = { 2845, 3041, 0 }
            }
          }
        }
      }
    },
    {
      number = 31,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              has = 3161
            },
            {
              any = {
                {
                  has = 3161
                },
                {
                  dialog = "hand over the crafting manual to Tiadeche"
                }
              }
            }
          },
          text = "Use the crafting manual on Tiadeche, north of fairy ring DKP.",
          highlights = {
            {
              kind = "npc",
              id = 1163,
              name = "Tiadeche",
              coords = { 2912, 3116, 0 }
            }
          }
        }
      }
    },
    {
      number = 32,
      trackerValue = 3,
      rules = {
        {
          when = {
            {
              has = 3161
            },
            {
              dialog = "A near lifetime of craving satisfied"
            },
            {
              dialog = "slay the Shaikahan"
            }
          },
          text = "Use a karambwan vessel on Tinsay on Cairn Isle.",
          highlights = {
            {
              kind = "npc",
              id = 1165,
              name = "Tinsay",
              coords = { 2764, 2975, 0 }
            }
          }
        }
      }
    },
    {
      number = 33,
      trackerValue = 4,
      text = "Climb the ladder to Timfraku's house.",
      highlights = {
        {
          kind = "object",
          id = 1747,
          name = "Ladder",
          coords = { 2782, 3087, 0 }
        }
      }
    },
    {
      number = 34,
      trackerValue = 4,
      rules = {
        {
          when = {
            {
              box = { 2778, 3084, 2786, 3090, 1 }
            }
          },
          text = "Talk to Timfraku to end the quest. Afterwards, talk to each of the three brothers in Tai Bwo Wannai for the experience rewards and the ability to cook karambwans.",
          dialogue = { "Eternal gratitude accepted." },
          highlights = {
            {
              kind = "npc",
              id = 1162,
              name = "Timfraku",
              coords = { 2782, 3088, 1 }
            }
          }
        }
      }
    }
  }
}
