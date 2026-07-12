return {
  id = "my_arms_big_adventure",
  title = "My Arm's Big Adventure",
  series = "Troll",
  members = true,
  difficulty = "Intermediate",
  length = "Medium",
  questPoints = 1,
  age = "Sixth Age",
  release = "2006-10-23",
  start = {
    text = "Talk to My Arm on the roof of the Troll Stronghold.",
    npc = {
      name = "My Arm",
      id = 4949
    },
    coords = { 2829, 3695, 1 }
  },
  requirements = {
    quests = {
      {
        id = "eadgars_ruse",
        title = "Eadgar's Ruse"
      },
      {
        id = "the_feud",
        title = "The Feud"
      },
      {
        id = "jungle_potion",
        title = "Jungle Potion"
      }
    },
    skills = {
      {
        skill = "Woodcutting",
        level = 10
      },
      {
        skill = "Farming",
        level = 29,
        boostable = true
      }
    },
    other = {}
  },
  recommended = {
    skills = {},
    items = {},
    other = {}
  },
  itemsRequired = {
    {
      name = "Spade",
      id = 952
    },
    {
      name = "Rake",
      id = 5341
    },
    {
      name = "Seed dibber",
      id = 5343
    },
    {
      name = "Bucket of ugthanki dung",
      id = 4601
    },
    {
      name = "Supercompost",
      id = 6034
    }
  },
  itemsOnQuest = {
    {
      name = "Farming manual",
      id = 9903
    },
    {
      name = "Hardy gout tubers",
      id = 9902
    },
    {
      name = "Goutweed lump",
      id = 9901
    }
  },
  enemies = {
    {
      name = "Baby roc",
      note = "Handled to protect the plant."
    },
    {
      name = "Giant roc",
      note = "Handled to protect the plant."
    }
  },
  rewards = {
    questPoints = 1,
    experience = {
      {
        skill = "Herblore",
        amount = 10000
      },
      {
        skill = "Farming",
        amount = 5000
      }
    },
    items = {},
    other = { "Ability to grow goutweed at the fake farming patch." }
  },
  tracker = {
    var = 9987,
    start = 10,
    complete = 320
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to My Arm on the roof of the Troll Stronghold and agree to help him grow a plant.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2829, 3695, 1 }
        }
      },
      dialogue = { "This is My Arm. We'd like to go to Karamja." }
    },
    {
      number = 2,
      trackerValue = 40,
      text = "Talk to Burntmeat, the troll cook, in the Troll Stronghold kitchen.",
      highlights = {
        {
          kind = "npc",
          id = 1151,
          name = "Burntmeat",
          coords = { 2836, 10022, 0 }
        }
      },
      dialogue = { "What do you want now?" }
    },
    {
      number = 3,
      trackerValue = 60,
      text = "Get some goutweed and make it into a goutweed lump.",
      highlights = {
        {
          kind = "item",
          id = 9901,
          name = "Goutweed lump"
        }
      }
    },
    {
      number = 4,
      trackerValue = 70,
      text = "Talk to My Arm again after making the lump.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2829, 3695, 1 }
        }
      }
    },
    {
      number = 5,
      trackerValue = 80,
      text = "Talk to My Arm on the Troll Stronghold roof.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2829, 3695, 1 }
        }
      }
    },
    {
      number = 6,
      trackerValue = 90,
      text = "Read the farming manual.",
      highlights = {
        {
          kind = "item",
          id = 9903,
          name = "Farming manual"
        }
      }
    },
    {
      number = 7,
      trackerValue = 100,
      text = "Talk to My Arm and read the manual to him.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2829, 3695, 1 }
        }
      }
    },
    {
      number = 8,
      trackerValue = 110,
      text = "Treat the fake farming patch with supercompost and ugthanki dung.",
      highlights = {
        {
          kind = "object",
          id = 18867,
          name = "Fake farming patch",
          coords = { 2829, 3697, 1 }
        }
      }
    },
    {
      number = 9,
      trackerValue = 120,
      text = "Talk to My Arm after treating the patch.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2829, 3695, 1 }
        }
      }
    },
    {
      number = 10,
      trackerValue = 150,
      text = "Talk to Barnaby to arrange a boat to Karamja.",
      highlights = {
        {
          kind = "npc",
          id = 4962,
          name = "Barnaby",
          coords = { 2683, 3275, 0 }
        }
      },
      dialogue = { "This is My Arm. We'd like to go to Karamja." }
    },
    {
      number = 11,
      trackerValue = 160,
      text = "Talk to My Arm after the boat trip.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2772, 3223, 0 }
        }
      }
    },
    {
      number = 12,
      trackerValue = 170,
      text = "Talk to My Arm at Tai Bwo Wannai.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2781, 3123, 0 }
        }
      }
    },
    {
      number = 13,
      trackerValue = 180,
      text = "Talk to Murcaily, south of Tai Bwo Wannai.",
      highlights = {
        {
          kind = "npc",
          id = 2529,
          name = "Murcaily",
          coords = { 2815, 3083, 0 }
        }
      },
      dialogue = { "A troll called My Arm wants a favour..." }
    },
    {
      number = 14,
      trackerValue = 210,
      text = "Talk to My Arm again after Murcaily.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2781, 3123, 0 }
        }
      }
    },
    {
      number = 15,
      trackerValue = 220,
      text = "Prepare to defend the growing plant from the rocs.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2781, 3123, 0 }
        }
      }
    },
    {
      number = 16,
      trackerValue = 240,
      text = "Grow the special goutweed at the farming patch.",
      highlights = {
        {
          kind = "object",
          id = 18867,
          name = "Farming patch",
          coords = { 2829, 3697, 1 }
        }
      }
    },
    {
      number = 17,
      trackerValue = 250,
      text = "Deal with the baby roc that comes for the plant.",
      highlights = {
        {
          kind = "npc",
          id = 4971,
          name = "Baby roc",
          coords = { 2829, 3697, 1 }
        }
      }
    },
    {
      number = 18,
      trackerValue = 260,
      text = "Deal with the giant roc that comes for the plant.",
      highlights = {
        {
          kind = "npc",
          id = 4972,
          name = "Giant roc",
          coords = { 2829, 3697, 1 }
        }
      }
    },
    {
      number = 19,
      trackerValue = 270,
      text = "Give the spade to My Arm to harvest the goutweed.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2829, 3695, 1 }
        }
      }
    },
    {
      number = 20,
      trackerValue = 280,
      text = "Talk to My Arm after the harvest.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2829, 3695, 1 }
        }
      }
    },
    {
      number = 21,
      trackerValue = 290,
      text = "Talk to Burntmeat in the Troll Stronghold kitchen.",
      highlights = {
        {
          kind = "npc",
          id = 1151,
          name = "Burntmeat",
          coords = { 2836, 10022, 0 }
        }
      }
    },
    {
      number = 22,
      trackerValue = 310,
      text = "Talk to My Arm to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 4949,
          name = "My Arm",
          coords = { 2829, 3695, 1 }
        }
      }
    }
  }
}
