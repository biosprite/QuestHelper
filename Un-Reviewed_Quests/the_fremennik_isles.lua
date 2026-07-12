return {
  id = "the_fremennik_isles",
  title = "The Fremennik Isles",
  series = "Fremennik",
  members = true,
  difficulty = "Experienced",
  length = "Long",
  questPoints = 1,
  age = "Fifth Age",
  release = "2007-02-06",
  start = {
    text = "Talk to Mord Gunnars on the docks at the east of Rellekka.",
    npc = {
      name = "Mord Gunnars",
      id = 5481
    },
    coords = { 2644, 3709, 0 }
  },
  requirements = {
    quests = {
      {
        id = "the_fremennik_trials",
        title = "The Fremennik Trials"
      }
    },
    skills = {
      {
        skill = "Agility",
        level = 40,
        boostable = true
      },
      {
        skill = "Construction",
        level = 20,
        boostable = true
      },
      {
        skill = "Woodcutting",
        level = 56,
        boostable = true
      },
      {
        skill = "Crafting",
        level = 46,
        boostable = true
      }
    },
    other = {
      {
        text = "Able to defeat the Troll King (level 121) and survive the troll invasion."
      }
    }
  },
  recommended = {
    skills = {},
    items = {},
    other = {}
  },
  itemsRequired = {
    {
      name = "Knife",
      id = 946
    },
    {
      name = "Needle",
      id = 1733
    },
    {
      name = "Thread",
      id = 1734
    },
    {
      name = "Rope",
      id = 954
    },
    {
      name = "Bronze nails",
      id = 4819
    }
  },
  itemsOnQuest = {
    {
      name = "Arctic pine logs",
      id = 10810
    },
    {
      name = "Yak-hide armour (body)",
      id = 10822
    },
    {
      name = "Yak-hide armour (legs)",
      id = 10824
    },
    {
      name = "Fremennik round shield",
      id = 10826
    },
    {
      name = "Kingly helm",
      id = 10828
    },
    {
      name = "Troll king's head",
      id = 10842
    }
  },
  enemies = {
    {
      name = "Troll King",
      level = 121
    },
    {
      name = "Invading trolls",
      note = "Defended against during the invasion of Neitiznot."
    }
  },
  rewards = {
    questPoints = 1,
    experience = {
      {
        skill = "Construction",
        amount = 5000
      }
    },
    items = {
      {
        name = "Experience lamp",
        id = 4447,
        quantity = 1
      }
    },
    other = { "Access to Jatizso and Neitiznot.", "Ability to make and wear yak-hide armour and hunt for the kingly helm." }
  },
  tracker = {
    var = 13178,
    start = 5,
    complete = 340
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Mord Gunnars on the docks east of Rellekka and sail to the Fremennik Isles.",
      highlights = {
        {
          kind = "npc",
          id = 5481,
          name = "Mord Gunnars",
          coords = { 2644, 3709, 0 }
        }
      },
      dialogue = { "Accept Quest", "Tell me more about Jatizso's history.", "Can you ferry me to Jatizso?" }
    },
    {
      number = 2,
      trackerValue = 5,
      text = "Talk to King Gjuki Sorvott IV in the castle on Jatizso.",
      highlights = {
        {
          kind = "npc",
          id = 5478,
          name = "King Sorvott IV",
          coords = { 2417, 3801, 0 }
        }
      }
    },
    {
      number = 3,
      trackerValue = 30,
      text = "Mine some mithril ore in the Jatizso mine.",
      highlights = {
        {
          kind = "item",
          id = 447,
          name = "Mithril ore"
        }
      }
    },
    {
      number = 4,
      trackerValue = 40,
      text = "Return to King Sorvott IV with the mithril ore.",
      highlights = {
        {
          kind = "npc",
          id = 5478,
          name = "King Sorvott IV",
          coords = { 2417, 3801, 0 }
        }
      }
    },
    {
      number = 5,
      trackerValue = 50,
      text = "Cross to Neitiznot and spy on Burgher Mawnis Burowgar.",
      highlights = {
        {
          kind = "npc",
          id = 5503,
          name = "Mawnis Burowgar",
          coords = { 2335, 3800, 0 }
        }
      }
    },
    {
      number = 6,
      trackerValue = 60,
      text = "Report what you learned to Slug Hemligssen, the spymaster on Jatizso.",
      highlights = {
        {
          kind = "npc",
          id = 5520,
          name = "Slug Hemligssen",
          coords = { 2413, 3785, 0 }
        }
      },
      dialogue = { "Free stuff please.", "I am ready." }
    },
    {
      number = 7,
      trackerValue = 90,
      text = "Talk to Mawnis Burowgar on Neitiznot and offer to help.",
      highlights = {
        {
          kind = "npc",
          id = 5503,
          name = "Mawnis Burowgar",
          coords = { 2335, 3800, 0 }
        }
      }
    },
    {
      number = 8,
      trackerValue = 100,
      text = "Bring Mawnis the items he asks for.",
      highlights = {
        {
          kind = "npc",
          id = 5503,
          name = "Mawnis Burowgar",
          coords = { 2335, 3800, 0 }
        }
      }
    },
    {
      number = 9,
      trackerValue = 130,
      text = "Talk to Mawnis again after delivering the items.",
      highlights = {
        {
          kind = "npc",
          id = 5503,
          name = "Mawnis Burowgar",
          coords = { 2335, 3800, 0 }
        }
      }
    },
    {
      number = 10,
      trackerValue = 140,
      text = "Repair the broken bridges around Neitiznot with arctic pine logs, a hammer and nails.",
      highlights = {
        {
          kind = "object",
          id = 21310,
          name = "Broken bridge",
          coords = { 2311, 3810, 0 }
        }
      }
    },
    {
      number = 11,
      trackerValue = 150,
      text = "Report back to Mawnis after repairing the bridges.",
      highlights = {
        {
          kind = "npc",
          id = 5503,
          name = "Mawnis Burowgar",
          coords = { 2335, 3800, 0 }
        }
      }
    },
    {
      number = 12,
      trackerValue = 160,
      text = "Report back to King Sorvott IV on Jatizso.",
      highlights = {
        {
          kind = "npc",
          id = 5478,
          name = "King Sorvott IV",
          coords = { 2417, 3801, 0 }
        }
      }
    },
    {
      number = 13,
      trackerValue = 200,
      text = "Collect the King's new taxes from the citizens of Jatizso.",
      highlights = {
        {
          kind = "npc",
          id = 5484,
          name = "Fish merchant",
          coords = { 2409, 3799, 0 }
        }
      },
      dialogue = { "But rules are rules. Pay up!" }
    },
    {
      number = 14,
      trackerValue = 210,
      text = "Collect the beard tax from the citizens of Jatizso.",
      highlights = {
        {
          kind = "npc",
          id = 5483,
          name = "Ore merchant",
          coords = { 2409, 3805, 0 }
        }
      },
      dialogue = { "But rules are rules. Pay up!" }
    },
    {
      number = 15,
      trackerValue = 230,
      text = "Spy on Mawnis again on Neitiznot.",
      highlights = {
        {
          kind = "npc",
          id = 5503,
          name = "Mawnis Burowgar",
          coords = { 2335, 3800, 0 }
        }
      }
    },
    {
      number = 16,
      trackerValue = 240,
      text = "Report back to Slug Hemligssen on Jatizso.",
      highlights = {
        {
          kind = "npc",
          id = 5520,
          name = "Slug Hemligssen",
          coords = { 2413, 3785, 0 }
        }
      },
      dialogue = { "Yes I have.", "They will be ready in two days.", "Seventeen militia have been trained.", "There are two bridges to repair." }
    },
    {
      number = 17,
      trackerValue = 260,
      text = "Report back to King Sorvott IV.",
      highlights = {
        {
          kind = "npc",
          id = 5478,
          name = "King Sorvott IV",
          coords = { 2417, 3801, 0 }
        }
      }
    },
    {
      number = 18,
      trackerValue = 270,
      text = "Take the King's decree to Mawnis Burowgar on Neitiznot.",
      highlights = {
        {
          kind = "npc",
          id = 5503,
          name = "Mawnis Burowgar",
          coords = { 2335, 3800, 0 }
        }
      }
    },
    {
      number = 19,
      trackerValue = 280,
      text = "Make a set of yak-hide armour for the coming battle.",
      highlights = {
        {
          kind = "item",
          id = 10822,
          name = "Yak-hide armour"
        }
      }
    },
    {
      number = 20,
      trackerValue = 290,
      text = "Have Mawnis make you a Fremennik round shield, then prepare for the troll invasion.",
      highlights = {
        {
          kind = "npc",
          id = 5503,
          name = "Mawnis Burowgar",
          coords = { 2335, 3800, 0 }
        }
      }
    },
    {
      number = 21,
      trackerValue = 300,
      text = "Defend Neitiznot from the invading trolls, then descend the trapdoor and kill the Troll King.",
      highlights = {
        {
          kind = "npc",
          id = 5472,
          name = "Troll King",
          coords = { 2340, 10165, 0 }
        }
      }
    },
    {
      number = 22,
      trackerValue = 320,
      text = "Remove the Troll King's head.",
      highlights = {
        {
          kind = "object",
          id = 21622,
          name = "Troll King's head",
          coords = { 2340, 10165, 0 }
        }
      }
    },
    {
      number = 23,
      trackerValue = 325,
      text = "Return to Mawnis Burowgar on Neitiznot with the head to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 5503,
          name = "Mawnis Burowgar",
          coords = { 2335, 3800, 0 }
        }
      }
    }
  }
}
