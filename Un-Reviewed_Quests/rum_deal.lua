return {
  id = "rum_deal",
  title = "Rum Deal",
  series = "Pirate",
  members = true,
  difficulty = "Experienced",
  length = "Medium",
  questPoints = 2,
  age = "Fifth Age",
  release = "2005-10-31",
  start = {
    text = "Talk to Pete on the pier at Port Phasmatys.",
    npc = {
      name = "Pete",
      id = 2825
    },
    coords = { 3680, 3537, 0 }
  },
  requirements = {
    quests = {
      {
        id = "zogre_flesh_eaters",
        title = "Zogre Flesh Eaters"
      },
      {
        id = "priest_in_peril",
        title = "Priest in Peril"
      }
    },
    skills = {
      {
        skill = "Crafting",
        level = 42,
        boostable = true
      },
      {
        skill = "Fishing",
        level = 50,
        boostable = true
      }
    },
    other = {
      {
        text = "Able to defeat the evil spirit and fever spiders."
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
      name = "Rake",
      id = 5341
    },
    {
      name = "Seed dibber",
      id = 5343
    },
    {
      name = "Bucket",
      id = 1925
    },
    {
      name = "Fishbowl and net",
      id = 6673
    }
  },
  itemsOnQuest = {
    {
      name = "Blindweed seed",
      id = 6710
    },
    {
      name = "Bucket of stagnant water",
      id = 6712
    },
    {
      name = "Karamthulhu",
      id = 6716
    },
    {
      name = "Slugling",
      id = 6715
    },
    {
      name = "Wrench",
      id = 6713
    },
    {
      name = "Spider body",
      id = 6718
    },
    {
      name = "Bucket of swill",
      id = 6719
    }
  },
  enemies = {
    {
      name = "Evil spirit",
      note = "Trapped in the brewing machinery."
    },
    {
      name = "Fever spider",
      note = "Handle with slayer gloves."
    }
  },
  rewards = {
    questPoints = 2,
    experience = {
      {
        skill = "Fishing",
        amount = 7000
      },
      {
        skill = "Prayer",
        amount = 7000
      },
      {
        skill = "Farming",
        amount = 7000
      }
    },
    items = {},
    other = { "Access to Braindeath's Island and the ability to make Braindeath 'rum'." }
  },
  tracker = {
    var = 2100,
    start = 1,
    complete = 19
  },
  steps = {
    {
      number = 1,
      trackerValue = 0,
      text = "Talk to Pete on the pier at Port Phasmatys to sail to Braindeath's Island.",
      highlights = {
        {
          kind = "npc",
          id = 2825,
          name = "Pete",
          coords = { 3680, 3537, 0 }
        }
      },
      dialogue = { "Accept Quest", "Of course, I fear no demon!", "Nonsense! Keep the money!" }
    },
    {
      number = 2,
      trackerValue = 2,
      text = "Talk to Captain Braindeath on the middle floor of the distillery.",
      highlights = {
        {
          kind = "npc",
          id = 2827,
          name = "Captain Braindeath",
          coords = { 2145, 5108, 1 }
        }
      }
    },
    {
      number = 3,
      trackerValue = 3,
      text = "Rake the weeds from the patch on the ground floor, plant a blindweed seed, wait for it to grow, then pick it.",
      highlights = {
        {
          kind = "object",
          id = 6711,
          name = "Blindweed patch",
          coords = { 2163, 5070, 0 }
        }
      }
    },
    {
      number = 4,
      trackerValue = 5,
      text = "Bring the blindweed to Captain Braindeath.",
      highlights = {
        {
          kind = "npc",
          id = 2827,
          name = "Captain Braindeath",
          coords = { 2145, 5108, 1 }
        }
      }
    },
    {
      number = 5,
      trackerValue = 6,
      text = "Go up to the top floor and put the blindweed into the hopper.",
      highlights = {
        {
          kind = "object",
          id = 10170,
          name = "Hopper",
          coords = { 2142, 5102, 2 }
        }
      }
    },
    {
      number = 6,
      trackerValue = 7,
      text = "Talk to Captain Braindeath after adding the blindweed.",
      highlights = {
        {
          kind = "npc",
          id = 2827,
          name = "Captain Braindeath",
          coords = { 2145, 5108, 1 }
        }
      }
    },
    {
      number = 7,
      trackerValue = 8,
      text = "Open the gate on the ground floor, go to the north island, and fill a bucket with stagnant water.",
      highlights = {
        {
          kind = "object",
          id = 10105,
          name = "Stagnant water",
          coords = { 2135, 5161, 0 }
        }
      }
    },
    {
      number = 8,
      trackerValue = 9,
      text = "Put the stagnant water into the hopper on the top floor.",
      highlights = {
        {
          kind = "object",
          id = 10170,
          name = "Hopper",
          coords = { 2142, 5102, 2 }
        }
      }
    },
    {
      number = 9,
      trackerValue = 10,
      text = "Talk to Captain Braindeath about the slugs.",
      highlights = {
        {
          kind = "npc",
          id = 2827,
          name = "Captain Braindeath",
          coords = { 2145, 5108, 1 }
        }
      }
    },
    {
      number = 10,
      trackerValue = 11,
      text = "Catch a karamthulhu and grow sluglings, then add them to the brew.",
      highlights = {
        {
          kind = "item",
          id = 6716,
          name = "Karamthulhu"
        }
      }
    },
    {
      number = 11,
      trackerValue = 12,
      text = "Talk to Captain Braindeath about the evil spirit.",
      highlights = {
        {
          kind = "npc",
          id = 2827,
          name = "Captain Braindeath",
          coords = { 2145, 5108, 1 }
        }
      }
    },
    {
      number = 12,
      trackerValue = 13,
      text = "Talk to Davey, use the wrench on the control panel, and defeat the evil spirit in the machinery.",
      highlights = {
        {
          kind = "object",
          id = 10104,
          name = "Control panel",
          coords = { 2144, 5101, 1 }
        }
      }
    },
    {
      number = 13,
      trackerValue = 14,
      text = "Talk to Captain Braindeath about the spiders.",
      highlights = {
        {
          kind = "npc",
          id = 2827,
          name = "Captain Braindeath",
          coords = { 2145, 5108, 1 }
        }
      }
    },
    {
      number = 14,
      trackerValue = 15,
      text = "Deal with the fever spiders using slayer gloves and add a spider body to the brew.",
      highlights = {
        {
          kind = "npc",
          id = 2850,
          name = "Fever spider",
          coords = { 2145, 5100, 0 }
        }
      }
    },
    {
      number = 15,
      trackerValue = 16,
      text = "Talk to Captain Braindeath to brew the rum for Donnie.",
      highlights = {
        {
          kind = "npc",
          id = 2827,
          name = "Captain Braindeath",
          coords = { 2145, 5108, 1 }
        }
      }
    },
    {
      number = 16,
      trackerValue = 17,
      text = "Give the bucket of swill to Captain Donnie.",
      highlights = {
        {
          kind = "npc",
          id = 2830,
          name = "Captain Donnie",
          coords = { 2145, 5108, 1 }
        }
      }
    },
    {
      number = 17,
      trackerValue = 18,
      text = "Talk to Captain Braindeath to finish the quest.",
      highlights = {
        {
          kind = "npc",
          id = 2827,
          name = "Captain Braindeath",
          coords = { 2145, 5108, 1 }
        }
      }
    }
  }
}
