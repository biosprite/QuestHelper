return {
  id = "pirates_treasure",
  title = "Pirates Treasure",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "_100_PIRATE_QUEST" },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 60 },
    { id = 952, name = "Spade" },
    { id = 1963, name = "Bananas", quantity = 10 },
  },
  recommended = {
    items = {
      { id = 14753, name = "A teleport to Varrock" },
      { id = 14759, name = "A teleport to Falador" },
    },
  },
  enemies = {
    { name = "Gardener (level 4)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "1 x A Gold Ring", "1 x An Emerald", "450 x Coins" },
  },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 60 },
      },
      steps = { "speakToRedbeard" },
      name = "Talk to Redbeard Frank",
    },
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 60 },
        { id = 1963, name = "Bananas", quantity = 10 },
      },
      steps = {
        "syncStep",
        "goToKaramja",
        "talkToZambo",
        "talkToLuthas",
        "addRumToCrate",
        "addBananasToCrate",
        "talkToLuthasAgain",
      },
      name = "Rum smuggling",
    },
    {
      steps = { "talkToCustomsOfficer", "getWhiteApron", "getRumFromCrate", "bringRumToRedbeard" },
      name = "Back to Port Sarim",
    },
    {
      requirements = {
        { id = 952, name = "Spade" },
      },
      steps = { "climbStairs", "openChest", "readPirateMessage", "digUpTreasure" },
      name = "Discover the treasure",
    },
  },
  stepDefs = {
    addBananasToCrate = {
      id = "addBananasToCrate",
      highlights = {
        { coords = { 2939, 3149, 0 }, kind = "object", name = "BANANACRATE" },
      },
      requires = {
        { id = 1963, name = "Bananas", quantity = 10 },
      },
      text = "Right-click fill the rest of the crate with bananas, then talk to Luthas.",
    },
    addRumToCrate = {
      id = "addRumToCrate",
      highlights = {
        { coords = { 2939, 3149, 0 }, kind = "object", name = "BANANACRATE" },
        { id = 431, kind = "item" },
      },
      requires = {
        { id = 431, name = "Karamjan rum" },
        { id = 1963, name = "Bananas", quantity = 10 },
      },
      text = "Put the Karamjan rum into the crate.",
    },
    bringRumToRedbeard = {
      id = "bringRumToRedbeard",
      highlights = {
        { coords = { 3053, 3251, 0 }, kind = "npc", name = "REDBEARD_FRANK" },
      },
      requires = {
        { id = 431, name = "Karamjan rum" },
      },
      text = "Bring the Karamjan rum to Redbeard Frank in Port Sarim.",
    },
    climbStairs = {
      id = "climbStairs",
      highlights = {
        { coords = { 3228, 3393, 0 }, kind = "object", name = "FAI_VARROCK_STAIRS" },
      },
      requires = {
        { name = "Chest key" },
      },
      text = "Climb up the stairs in The Blue Moon Inn in Varrock.",
    },
    digUpTreasure = {
      id = "digUpTreasure",
      highlights = {
        { coords = { 2999, 3383, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "killGardener" },
      },
      text = "Dig in the middle of the cross in Falador Park, and kill the Gardener (level 4) who appears. Once killed, dig again.",
    },
    getRumFromCrate = {
      id = "getRumFromCrate",
      dialog = { "Well, can I get a job here?" },
      highlights = {
        { coords = { 3009, 3207, 0 }, kind = "object", name = "GROCERYCRATE" },
      },
      requires = {
        { name = "White apron" },
      },
      text = "Search the crate in the back room of the Port Sarim food shop. Make sure you're wearing your white apron.",
    },
    getWhiteApron = {
      id = "getWhiteApron",
      highlights = {
        { coords = { 3016, 3229, 0 }, kind = "tile" },
      },
      requires = {
        { name = "White apron" },
      },
      text = "Grab the white apron from the Fishing Shop.",
    },
    goToKaramja = {
      id = "goToKaramja",
      dialog = { "Yes please." },
      highlights = {
        { coords = { 3027, 3222, 0 }, kind = "npc", name = "CAPTAIN_LORRIS" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 60 },
      },
      text = "Talk to one of the Seamen on the docks in Port Sarim to go to Musa Point.",
    },
    killGardener = {
      id = "killGardener",
      highlights = {
        { coords = { 2999, 3383, 0 }, kind = "npc", name = "PIRATE_IRATE_GARDENER" },
      },
      text = "Kill the Gardener (level 4).",
    },
    openChest = {
      id = "openChest",
      dialog = { "Ok thanks, I'll go and get it." },
      highlights = {
        { coords = { 3219, 3396, 1 }, kind = "object", name = "PIRATECHEST" },
      },
      requires = {
        { name = "Chest key" },
      },
      text = "Open the chest by using the key on it.",
    },
    readPirateMessage = {
      id = "readPirateMessage",
      requires = {
        { id = 433, name = "Pirate message" },
      },
      text = "Read the Pirate message.",
    },
    speakToRedbeard = {
      id = "speakToRedbeard",
      dialog = { "I'm in search of treasure.", "Yes." },
      highlights = {
        { coords = { 3049, 3253, 0 }, kind = "npc", name = "REDBEARD_FRANK" },
      },
      text = "Talk to Redbeard Frank in Port Sarim.",
    },
    syncStep = {
      id = "syncStep",
      text = "Please open Pirate's Treasure's Quest Journal to sync the current quest state.",
    },
    talkToCustomsOfficer = {
      id = "talkToCustomsOfficer",
      dialog = {
        "Thank you, I'll be on my way",
        "Can I journey on this ship?",
        "Search away, I have nothing to hide.",
        "Ok.",
        "Search away. I have nothing to hide.",
        "Okay.",
      },
      highlights = {
        { coords = { 2955, 3146, 0 }, kind = "npc", name = "CUSTOMS_OFFICER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 30 },
      },
      text = "Head back to Port Sarim. Pay the Customs Officer to sail there.",
    },
    talkToLuthas = {
      id = "talkToLuthas",
      dialog = { "Could you offer me employment on your plantation?", "Will you pay me for another crate full?" },
      highlights = {
        { coords = { 2938, 3154, 0 }, kind = "npc", name = "LUTHAS" },
      },
      requires = {
        { id = 431, name = "Karamjan rum" },
        { id = 1963, name = "Bananas", quantity = 10 },
      },
      text = "Pick 10 bananas nearby, and then talk to Luthas about working for him.",
    },
    talkToLuthasAgain = {
      id = "talkToLuthasAgain",
      highlights = {
        { coords = { 2938, 3154, 0 }, kind = "npc", name = "LUTHAS" },
      },
      text = "Talk to Luthas and tell him you finished filling the crate.",
    },
    talkToZambo = {
      id = "talkToZambo",
      dialog = { "Yes please." },
      highlights = {
        { coords = { 2929, 3145, 0 }, kind = "npc", name = "ZEMBO" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 30 },
      },
      text = "Talk to Zembo in the Karamja Wines, Spirits and Beers bar. Buy one Karamjan rum.",
    },
  },
  steps = {
    { id = "speakToRedbeard", trackerValue = 0 },
    {
      rules = {
        {
          id = "bringRumToRedbeard",
          when = {
            {
              all = {
                { has = 431 },
                {
                  ["not"] = {
                    any = {
                      { box = { 2688, 2879, 2903, 3235, 0 } },
                      { box = { 2903, 2879, 2964, 3187, 0 } },
                      { box = { 2951, 3138, 2964, 3144, 0 } },
                      { box = { 2951, 3138, 2964, 3144, 1 } },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToCustomsOfficer",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      any = {
                        { dialog = "Ok, I will bring you some rum." },
                        { widget = { "i need to go to" } },
                        { widget = { "i seem to have lost it." } },
                        {
                          all = {
                            { has = 431 },
                            {
                              ["not"] = {
                                any = {
                                  { box = { 2688, 2879, 2903, 3235, 0 } },
                                  { box = { 2903, 2879, 2964, 3187, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 1 } },
                                },
                              },
                            },
                          },
                          once = true,
                        },
                        { widget = { "i should take it to" } },
                      },
                      once = true,
                    },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                    { widget = { "i have hidden my" } },
                    { widget = { "the crate has been shipped" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "the crate has been shipped" } },
                    {
                      all = {
                        {
                          any = {
                            { widget = { "you stash the rum in the crate." } },
                            { widget = { "i have hidden my" } },
                            { dialog = "There is also some rum stashed in here too." },
                            { dialog = "There's already some rum in here..." },
                            {
                              dialog = "There is some rum in here, although with no bananas to cover it. It is a little obvious.",
                            },
                            { widget = { "i have taken a job at" } },
                          },
                          once = true,
                        },
                        { dialog = "Luthas hands you 30 coins." },
                      },
                    },
                    { dialog = "There is already some rum in Wydin's store, I should go and get that first." },
                  },
                  once = true,
                },
                {
                  any = {
                    { box = { 2688, 2879, 2903, 3235, 0 } },
                    { box = { 2903, 2879, 2964, 3187, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "getRumFromCrate",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      any = {
                        { dialog = "Ok, I will bring you some rum." },
                        { widget = { "i need to go to" } },
                        { widget = { "i seem to have lost it." } },
                        {
                          all = {
                            { has = 431 },
                            {
                              ["not"] = {
                                any = {
                                  { box = { 2688, 2879, 2903, 3235, 0 } },
                                  { box = { 2903, 2879, 2964, 3187, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 1 } },
                                },
                              },
                            },
                          },
                          once = true,
                        },
                        { widget = { "i should take it to" } },
                      },
                      once = true,
                    },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                    { widget = { "i have hidden my" } },
                    { widget = { "the crate has been shipped" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "the crate has been shipped" } },
                    {
                      all = {
                        {
                          any = {
                            { widget = { "you stash the rum in the crate." } },
                            { widget = { "i have hidden my" } },
                            { dialog = "There is also some rum stashed in here too." },
                            { dialog = "There's already some rum in here..." },
                            {
                              dialog = "There is some rum in here, although with no bananas to cover it. It is a little obvious.",
                            },
                            { widget = { "i have taken a job at" } },
                          },
                          once = true,
                        },
                        { dialog = "Luthas hands you 30 coins." },
                      },
                    },
                    { dialog = "There is already some rum in Wydin's store, I should go and get that first." },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getWhiteApron",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      any = {
                        { dialog = "Ok, I will bring you some rum." },
                        { widget = { "i need to go to" } },
                        { widget = { "i seem to have lost it." } },
                        {
                          all = {
                            { has = 431 },
                            {
                              ["not"] = {
                                any = {
                                  { box = { 2688, 2879, 2903, 3235, 0 } },
                                  { box = { 2903, 2879, 2964, 3187, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 1 } },
                                },
                              },
                            },
                          },
                          once = true,
                        },
                        { widget = { "i should take it to" } },
                      },
                      once = true,
                    },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                    { widget = { "i have hidden my" } },
                    { widget = { "the crate has been shipped" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "the crate has been shipped" } },
                    {
                      all = {
                        {
                          any = {
                            { widget = { "you stash the rum in the crate." } },
                            { widget = { "i have hidden my" } },
                            { dialog = "There is also some rum stashed in here too." },
                            { dialog = "There's already some rum in here..." },
                            {
                              dialog = "There is some rum in here, although with no bananas to cover it. It is a little obvious.",
                            },
                            { widget = { "i have taken a job at" } },
                          },
                          once = true,
                        },
                        { dialog = "Luthas hands you 30 coins." },
                      },
                    },
                    { dialog = "There is already some rum in Wydin's store, I should go and get that first." },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToLuthasAgain",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      any = {
                        { dialog = "Ok, I will bring you some rum." },
                        { widget = { "i need to go to" } },
                        { widget = { "i seem to have lost it." } },
                        {
                          all = {
                            { has = 431 },
                            {
                              ["not"] = {
                                any = {
                                  { box = { 2688, 2879, 2903, 3235, 0 } },
                                  { box = { 2903, 2879, 2964, 3187, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 1 } },
                                },
                              },
                            },
                          },
                          once = true,
                        },
                        { widget = { "i should take it to" } },
                      },
                      once = true,
                    },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                    { widget = { "i have hidden my" } },
                    { widget = { "the crate has been shipped" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  all = {
                    {
                      any = {
                        { dialog = "The crate is full of bananas." },
                        { dialog = "The crate is already full." },
                        { widget = { "you fill the crate with bananas.", "you pack all your bananas into the crate." } },
                        { widget = { "in the crate and filled it with" } },
                      },
                    },
                    {
                      any = {
                        { widget = { "you stash the rum in the crate." } },
                        { widget = { "i have hidden my" } },
                        { dialog = "There is also some rum stashed in here too." },
                        { dialog = "There's already some rum in here..." },
                        {
                          dialog = "There is some rum in here, although with no bananas to cover it. It is a little obvious.",
                        },
                        { widget = { "i have taken a job at" } },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
                {
                  any = {
                    { box = { 2688, 2879, 2903, 3235, 0 } },
                    { box = { 2903, 2879, 2964, 3187, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "addBananasToCrate",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      any = {
                        { dialog = "Ok, I will bring you some rum." },
                        { widget = { "i need to go to" } },
                        { widget = { "i seem to have lost it." } },
                        {
                          all = {
                            { has = 431 },
                            {
                              ["not"] = {
                                any = {
                                  { box = { 2688, 2879, 2903, 3235, 0 } },
                                  { box = { 2903, 2879, 2964, 3187, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 1 } },
                                },
                              },
                            },
                          },
                          once = true,
                        },
                        { widget = { "i should take it to" } },
                      },
                      once = true,
                    },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                    { widget = { "i have hidden my" } },
                    { widget = { "the crate has been shipped" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "you stash the rum in the crate." } },
                    { widget = { "i have hidden my" } },
                    { dialog = "There is also some rum stashed in here too." },
                    { dialog = "There's already some rum in here..." },
                    {
                      dialog = "There is some rum in here, although with no bananas to cover it. It is a little obvious.",
                    },
                    { widget = { "i have taken a job at" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { box = { 2688, 2879, 2903, 3235, 0 } },
                    { box = { 2903, 2879, 2964, 3187, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "addRumToCrate",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      any = {
                        { dialog = "Ok, I will bring you some rum." },
                        { widget = { "i need to go to" } },
                        { widget = { "i seem to have lost it." } },
                        {
                          all = {
                            { has = 431 },
                            {
                              ["not"] = {
                                any = {
                                  { box = { 2688, 2879, 2903, 3235, 0 } },
                                  { box = { 2903, 2879, 2964, 3187, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 1 } },
                                },
                              },
                            },
                          },
                          once = true,
                        },
                        { widget = { "i should take it to" } },
                      },
                      once = true,
                    },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                    { widget = { "i have hidden my" } },
                    { widget = { "the crate has been shipped" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "If you could fill it up with bananas, I'll pay you 30 gold." },
                    { dialog = "Have you completed your task yet?" },
                    { dialog = "you should see the old crate" },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                  },
                  once = true,
                },
                { has = 431 },
                {
                  any = {
                    { box = { 2688, 2879, 2903, 3235, 0 } },
                    { box = { 2903, 2879, 2964, 3187, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToZambo",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      any = {
                        { dialog = "Ok, I will bring you some rum." },
                        { widget = { "i need to go to" } },
                        { widget = { "i seem to have lost it." } },
                        {
                          all = {
                            { has = 431 },
                            {
                              ["not"] = {
                                any = {
                                  { box = { 2688, 2879, 2903, 3235, 0 } },
                                  { box = { 2903, 2879, 2964, 3187, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 1 } },
                                },
                              },
                            },
                          },
                          once = true,
                        },
                        { widget = { "i should take it to" } },
                      },
                      once = true,
                    },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                    { widget = { "i have hidden my" } },
                    { widget = { "the crate has been shipped" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "If you could fill it up with bananas, I'll pay you 30 gold." },
                    { dialog = "Have you completed your task yet?" },
                    { dialog = "you should see the old crate" },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { box = { 2688, 2879, 2903, 3235, 0 } },
                    { box = { 2903, 2879, 2964, 3187, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToLuthas",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      any = {
                        { dialog = "Ok, I will bring you some rum." },
                        { widget = { "i need to go to" } },
                        { widget = { "i seem to have lost it." } },
                        {
                          all = {
                            { has = 431 },
                            {
                              ["not"] = {
                                any = {
                                  { box = { 2688, 2879, 2903, 3235, 0 } },
                                  { box = { 2903, 2879, 2964, 3187, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 1 } },
                                },
                              },
                            },
                          },
                          once = true,
                        },
                        { widget = { "i should take it to" } },
                      },
                      once = true,
                    },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                    { widget = { "i have hidden my" } },
                    { widget = { "the crate has been shipped" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Ok, I will bring you some rum." },
                    { widget = { "i need to go to" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                { has = 431 },
                {
                  any = {
                    { box = { 2688, 2879, 2903, 3235, 0 } },
                    { box = { 2903, 2879, 2964, 3187, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToZambo",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      any = {
                        { dialog = "Ok, I will bring you some rum." },
                        { widget = { "i need to go to" } },
                        { widget = { "i seem to have lost it." } },
                        {
                          all = {
                            { has = 431 },
                            {
                              ["not"] = {
                                any = {
                                  { box = { 2688, 2879, 2903, 3235, 0 } },
                                  { box = { 2903, 2879, 2964, 3187, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 0 } },
                                  { box = { 2951, 3138, 2964, 3144, 1 } },
                                },
                              },
                            },
                          },
                          once = true,
                        },
                        { widget = { "i should take it to" } },
                      },
                      once = true,
                    },
                    { widget = { "i have taken employment" } },
                    { widget = { "i have taken a job at" } },
                    { widget = { "i have hidden my" } },
                    { widget = { "the crate has been shipped" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Ok, I will bring you some rum." },
                    { widget = { "i need to go to" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { box = { 2688, 2879, 2903, 3235, 0 } },
                    { box = { 2903, 2879, 2964, 3187, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 0 } },
                    { box = { 2951, 3138, 2964, 3144, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToKaramja",
          when = {
            {
              any = {
                {
                  any = {
                    { dialog = "Ok, I will bring you some rum." },
                    { widget = { "i need to go to" } },
                    { widget = { "i seem to have lost it." } },
                    {
                      all = {
                        { has = 431 },
                        {
                          ["not"] = {
                            any = {
                              { box = { 2688, 2879, 2903, 3235, 0 } },
                              { box = { 2903, 2879, 2964, 3187, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 0 } },
                              { box = { 2951, 3138, 2964, 3144, 1 } },
                            },
                          },
                        },
                      },
                      once = true,
                    },
                    { widget = { "i should take it to" } },
                  },
                  once = true,
                },
                { widget = { "i have taken employment" } },
                { widget = { "i have taken a job at" } },
                { widget = { "i have hidden my" } },
                { widget = { "the crate has been shipped" } },
                { widget = { "i seem to have lost it." } },
                {
                  all = {
                    { has = 431 },
                    {
                      ["not"] = {
                        any = {
                          { box = { 2688, 2879, 2903, 3235, 0 } },
                          { box = { 2903, 2879, 2964, 3187, 0 } },
                          { box = { 2951, 3138, 2964, 3144, 0 } },
                          { box = { 2951, 3138, 2964, 3144, 1 } },
                        },
                      },
                    },
                  },
                  once = true,
                },
                { widget = { "i should take it to" } },
              },
              once = true,
            },
          },
        },
        { id = "syncStep", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "readPirateMessage",
          when = {
            { has = 433 },
          },
        },
        {
          id = "openChest",
          when = {
            { box = { 3213, 3391, 3234, 3405, 1 } },
          },
        },
        { id = "climbStairs", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "killGardener",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "digUpTreasure", when = {} },
      },
      trackerValue = 3,
    },
  },
  spec = "1.0",
}
