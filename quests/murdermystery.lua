return {
  id = "murder_mystery",
  title = "Murder Mystery",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MURDERQUEST" },
  itemsRequired = {
    { id = 1931, name = "Pot" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "3 Quest Points", "1406 Crafting XP", "2000 x Coins" },
  },
  sections = {
    {
      requirements = {
        { id = 1931, name = "Pot" },
      },
      steps = { "talkToGuard" },
      name = "Go to the Sinclair Manor",
    },
    {
      steps = { "searchWindowForThread", "pickUpPungentPot", "pickUpDagger" },
      name = "Collect evidence",
    },
    {
      steps = {
        "collectTwoFlypaper",
        "searchBarrel",
        "fillPotWithFlour",
        "useFlourOnDagger",
        "useFlypaperOnDagger",
        "fillPotWithFlourForSilver",
        "useFlour",
        "useFlypaper",
        "comparePrints",
      },
      name = "Collect fingerprints",
    },
    {
      steps = { "talkToGossip", "talkToPoisonSalesman", "talkToPoisonSalesman2", "talkToSuspect", "searchSuspectItem", "finishQuest" },
      name = "Finishing off",
    },
  },
  shared = {
    checkingPrintSteps = {
      rules = {
        {
          ["goto"] = "comparePrints",
          when = {
            {
              all = {
                { has = 1822 },
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MURDERSUS" },
                        { has = 1816 },
                      },
                    },
                    {
                      all = {
                        { eq = 2, varbit = "MURDERSUS" },
                        { has = 1817 },
                      },
                    },
                    {
                      all = {
                        { eq = 3, varbit = "MURDERSUS" },
                        { has = 1818 },
                      },
                    },
                    {
                      all = {
                        { eq = 4, varbit = "MURDERSUS" },
                        { has = 1819 },
                      },
                    },
                    {
                      all = {
                        { eq = 5, varbit = "MURDERSUS" },
                        { has = 1820 },
                      },
                    },
                    {
                      all = {
                        { eq = 6, varbit = "MURDERSUS" },
                        { has = 1821 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "useFlypaper",
          when = {
            {
              all = {
                { has = 1822 },
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MURDERSUS" },
                        { has = 1796 },
                      },
                    },
                    {
                      all = {
                        { eq = 2, varbit = "MURDERSUS" },
                        { has = 1798 },
                      },
                    },
                    {
                      all = {
                        { eq = 3, varbit = "MURDERSUS" },
                        { has = 1800 },
                      },
                    },
                    {
                      all = {
                        { eq = 4, varbit = "MURDERSUS" },
                        { has = 1802 },
                      },
                    },
                    {
                      all = {
                        { eq = 5, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                    {
                      all = {
                        { eq = 6, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                  },
                },
                { has = 1811 },
              },
            },
          },
        },
        {
          ["goto"] = "useFlour",
          when = {
            {
              all = {
                { has = 1822 },
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MURDERSUS" },
                        { has = 1796 },
                      },
                    },
                    {
                      all = {
                        { eq = 2, varbit = "MURDERSUS" },
                        { has = 1798 },
                      },
                    },
                    {
                      all = {
                        { eq = 3, varbit = "MURDERSUS" },
                        { has = 1800 },
                      },
                    },
                    {
                      all = {
                        { eq = 4, varbit = "MURDERSUS" },
                        { has = 1802 },
                      },
                    },
                    {
                      all = {
                        { eq = 5, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                    {
                      all = {
                        { eq = 6, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                  },
                },
                { has = 1811 },
                { has = 1933 },
              },
            },
          },
        },
        {
          id = "fillPotWithFlourForSilver",
          when = {
            {
              all = {
                { has = 1822 },
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MURDERSUS" },
                        { has = 1796 },
                      },
                    },
                    {
                      all = {
                        { eq = 2, varbit = "MURDERSUS" },
                        { has = 1798 },
                      },
                    },
                    {
                      all = {
                        { eq = 3, varbit = "MURDERSUS" },
                        { has = 1800 },
                      },
                    },
                    {
                      all = {
                        { eq = 4, varbit = "MURDERSUS" },
                        { has = 1802 },
                      },
                    },
                    {
                      all = {
                        { eq = 5, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                    {
                      all = {
                        { eq = 6, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                  },
                },
                { has = 1811 },
              },
            },
          },
        },
        {
          id = "collectFlypaper",
          when = {
            {
              all = {
                { has = 1822 },
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MURDERSUS" },
                        { has = 1796 },
                      },
                    },
                    {
                      all = {
                        { eq = 2, varbit = "MURDERSUS" },
                        { has = 1798 },
                      },
                    },
                    {
                      all = {
                        { eq = 3, varbit = "MURDERSUS" },
                        { has = 1800 },
                      },
                    },
                    {
                      all = {
                        { eq = 4, varbit = "MURDERSUS" },
                        { has = 1802 },
                      },
                    },
                    {
                      all = {
                        { eq = 5, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                    {
                      all = {
                        { eq = 6, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "useFlypaperOnDagger",
          when = {
            {
              all = {
                { has = 1813 },
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MURDERSUS" },
                        { has = 1796 },
                      },
                    },
                    {
                      all = {
                        { eq = 2, varbit = "MURDERSUS" },
                        { has = 1798 },
                      },
                    },
                    {
                      all = {
                        { eq = 3, varbit = "MURDERSUS" },
                        { has = 1800 },
                      },
                    },
                    {
                      all = {
                        { eq = 4, varbit = "MURDERSUS" },
                        { has = 1802 },
                      },
                    },
                    {
                      all = {
                        { eq = 5, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                    {
                      all = {
                        { eq = 6, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "useFlourOnDagger",
          when = {
            {
              all = {
                { has = { 1813, 1813, 1815 } },
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MURDERSUS" },
                        { has = 1796 },
                      },
                    },
                    {
                      all = {
                        { eq = 2, varbit = "MURDERSUS" },
                        { has = 1798 },
                      },
                    },
                    {
                      all = {
                        { eq = 3, varbit = "MURDERSUS" },
                        { has = 1800 },
                      },
                    },
                    {
                      all = {
                        { eq = 4, varbit = "MURDERSUS" },
                        { has = 1802 },
                      },
                    },
                    {
                      all = {
                        { eq = 5, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                    {
                      all = {
                        { eq = 6, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                  },
                },
                { has = 1933 },
              },
            },
          },
        },
        {
          ["goto"] = "fillPotWithFlour",
          when = {
            {
              all = {
                { has = { 1813, 1813, 1815 } },
                {
                  any = {
                    { has = 1811, quantity = 2 },
                    {
                      all = {
                        { has = 1811 },
                        { has = 1822 },
                      },
                    },
                  },
                },
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MURDERSUS" },
                        { has = 1796 },
                      },
                    },
                    {
                      all = {
                        { eq = 2, varbit = "MURDERSUS" },
                        { has = 1798 },
                      },
                    },
                    {
                      all = {
                        { eq = 3, varbit = "MURDERSUS" },
                        { has = 1800 },
                      },
                    },
                    {
                      all = {
                        { eq = 4, varbit = "MURDERSUS" },
                        { has = 1802 },
                      },
                    },
                    {
                      all = {
                        { eq = 5, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                    {
                      all = {
                        { eq = 6, varbit = "MURDERSUS" },
                        { has = 1804 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "searchBarrel",
          when = {
            {
              all = {
                { has = { 1813, 1813, 1815 } },
                {
                  any = {
                    { has = 1811, quantity = 2 },
                    {
                      all = {
                        { has = 1811 },
                        { has = 1822 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectTwoFlypaper",
          when = {
            { has = { 1813, 1813, 1815 } },
          },
        },
        { id = "pickUpDagger", when = {} },
      },
    },
    comparePrints = {
      rules = {
        {
          requires = {
            { id = 1822, name = "Unknown print" },
            { id = 1816, name = "Anna's print" },
          },
          text = "Use Anna's prints on the killer's print to compare them.",
          when = {
            { eq = 1, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1822, name = "Unknown print" },
            { id = 1817, name = "Bob's print" },
          },
          text = "Use Bob's prints on the killer's print to compare them.",
          when = {
            { eq = 2, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1822, name = "Unknown print" },
            { id = 1818, name = "Carol's print" },
          },
          text = "Use Carol's prints on the killer's print to compare them.",
          when = {
            { eq = 3, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1822, name = "Unknown print" },
            { id = 1819, name = "David's print" },
          },
          text = "Use David's prints on the killer's print to compare them.",
          when = {
            { eq = 4, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1822, name = "Unknown print" },
            { id = 1820, name = "Elizabeth's print" },
          },
          text = "Use Elizabeth's prints on the killer's print to compare them.",
          when = {
            { eq = 5, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1822, name = "Unknown print" },
            { id = 1821, name = "Frank's print" },
          },
          text = "Use Frank's prints on the killer's print to compare them.",
          when = {
            { eq = 6, varbit = "MURDERSUS" },
          },
        },
        { text = "Compare prints with the suspect.", when = {} },
      },
    },
    fillPotWithFlour = {
      rules = {
        {
          highlights = {
            { coords = { 2736, 3581, 1 }, kind = "object", name = "MURDER_QIP_SPIRALSTAIRSTOP" },
          },
          text = "Head downstairs to the ground floor.",
          when = {
            { box = { 2727, 3571, 2752, 3585, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2733, 3582, 0 }, kind = "object", name = "FLOURBARREL" },
          },
          requires = {
            { id = 1931, name = "Pot" },
          },
          text = "",
          when = {},
        },
      },
      text = "Fill your pot with flour from the barrel in the mansion's kitchen.",
    },
    searchBarrel = {
      rules = {
        {
          ["goto"] = "searchElizabethsBarrel",
          when = {
            { eq = 5, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2733, 3575, 0 }, kind = "object", name = "MURDERBARRELA" },
          },
          text = "Search Anna's barrel on the ground floor.",
          when = {
            { eq = 1, varbit = "MURDERSUS" },
          },
        },
        {
          ["goto"] = "searchCarolsBarrel",
          when = {
            { eq = 3, varbit = "MURDERSUS" },
          },
        },
        {
          ["goto"] = "searchDavidsBarrel",
          when = {
            { eq = 4, varbit = "MURDERSUS" },
          },
        },
        {
          ["goto"] = "searchFranksBarrel",
          when = {
            { eq = 6, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2735, 3579, 0 }, kind = "object", name = "MURDERBARRELB" },
          },
          text = "Search Bob's barrel on the ground floor.",
          when = {
            { eq = 2, varbit = "MURDERSUS" },
          },
        },
        { text = "Search the suspect's barrel.", when = {} },
      },
    },
    searchCarolsBarrel = {
      rules = {
        {
          highlights = {
            { coords = { 2733, 3580, 1 }, kind = "object", name = "MURDERBARRELC" },
          },
          text = "",
          when = {
            { box = { 2727, 3571, 2752, 3585, 1 } },
          },
        },
        { id = "goUpstairs", when = {} },
      },
      text = "Search Carol's barrel upstairs.",
    },
    searchDavid = {
      rules = {
        {
          highlights = {
            { coords = { 2740, 3574, 1 }, kind = "object", name = "MURDERWEB" },
          },
          text = "",
          when = {
            { box = { 2727, 3571, 2752, 3585, 1 } },
          },
        },
        { id = "goUpstairs", when = {} },
      },
      text = "Search the spider's nest, upstairs in the mansion to the south. If a dialog box doesn't come up, go back to David to ask about poison, and COMPLETE THE DIALOG.",
    },
    searchDavidsBarrel = {
      rules = {
        {
          highlights = {
            { coords = { 2733, 3577, 1 }, kind = "object", name = "MURDERBARRELD" },
          },
          text = "",
          when = {
            { box = { 2727, 3571, 2752, 3585, 1 } },
          },
        },
        { id = "goUpstairs", when = {} },
      },
      text = "Search David's barrel upstairs.",
    },
    searchElizabethsBarrel = {
      rules = {
        {
          highlights = {
            { coords = { 2747, 3581, 1 }, kind = "object", name = "MURDERBARRELE" },
          },
          text = "",
          when = {
            { box = { 2727, 3571, 2752, 3585, 1 } },
          },
        },
        { id = "goUpstairs", when = {} },
      },
      text = "Search Elizabeth's barrel upstairs.",
    },
    searchFranksBarrel = {
      rules = {
        {
          highlights = {
            { coords = { 2747, 3577, 1 }, kind = "object", name = "MURDERBARRELF" },
          },
          text = "",
          when = {
            { box = { 2727, 3571, 2752, 3585, 1 } },
          },
        },
        { id = "goUpstairs", when = {} },
      },
      text = "Search Frank's barrel upstairs.",
    },
    searchSuspectItem = {
      rules = {
        {
          highlights = {
            { coords = { 2747, 3563, 0 }, kind = "object", name = "MURDERFOUNTAIN" },
          },
          text = "Search the fountain south east of the mansion. If a dialog box doesn't come up, go back to Elizabeth to ask about poison, and COMPLETE THE DIALOG.",
          when = {
            { eq = 5, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2736, 3573, 0 }, kind = "object", name = "MURDERDRAIN" },
          },
          text = "Search the drain south of the mansion. If a dialog box doesn't come up, go back to Carol to ask about poison, and COMPLETE THE DIALOG.",
          when = {
            { eq = 3, varbit = "MURDERSUS" },
          },
        },
        {
          ["goto"] = "searchDavid",
          when = {
            { eq = 4, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2746, 3573, 0 }, kind = "object", name = "MURDERSIGN" },
          },
          text = "Search the family crest attached to the south side of the mansion to the east. If a dialog box doesn't come up, go back to Frank to ask about poison, and COMPLETE THE DIALOG.",
          when = {
            { eq = 6, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2730, 3559, 0 }, kind = "object", name = "MURDERHIVE" },
          },
          text = "Search the beehive south west of the mansion. If a dialog box doesn't come up, go back to Bob to ask about poison, and COMPLETE THE DIALOG.",
          when = {
            { eq = 2, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2730, 3572, 0 }, kind = "object", name = "MURDERCOMPOST" },
          },
          text = "Search the compost heap south west of the mansion. If a dialog box doesn't come up, go back to Anna to ask about poison, and COMPLETE THE DIALOG.",
          when = {
            { eq = 1, varbit = "MURDERSUS" },
          },
        },
        {
          text = "Disprove the suspect's alibi by checking the thing they claimed to clean.",
          when = {},
        },
      },
    },
    talkToCarol = {
      rules = {
        {
          highlights = {
            { coords = { 2734, 3581, 1 }, kind = "npc", name = "CAROL_SINCLAIR" },
          },
          text = "",
          when = {
            { box = { 2727, 3571, 2752, 3585, 1 } },
          },
        },
        { id = "goUpstairs", when = {} },
      },
      text = "Talk to Carol upstairs in the mansion about what she used her poison for. Make sure to finish the dialog.",
    },
    talkToElizabeth = {
      rules = {
        {
          highlights = {
            { coords = { 2746, 3581, 1 }, kind = "npc", name = "ELIZABETH_SINCLAIR" },
          },
          text = "",
          when = {
            { box = { 2727, 3571, 2752, 3585, 1 } },
          },
        },
        { id = "goUpstairs", when = {} },
      },
      text = "Talk to Elizabeth upstairs in the mansion about what she used her poison for.",
    },
    talkToSuspect = {
      dialog = { "Why'd you buy poison the other day?" },
      rules = {
        {
          ["goto"] = "talkToElizabeth",
          when = {
            { eq = 5, varbit = "MURDERSUS" },
          },
        },
        {
          ["goto"] = "talkToCarol",
          when = {
            { eq = 3, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2739, 3581, 0 }, kind = "npc", name = "DAVID_SINCLAIR" },
          },
          text = "Talk to David in the mansion about what he used the poison for. Make sure to finish the dialog.",
          when = {
            { eq = 4, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2742, 3577, 0 }, kind = "npc", name = "FRANK_SINCLAIR" },
          },
          text = "Talk to Frank in the mansion about what he used the poison for. Make sure to finish the dialog.",
          when = {
            { eq = 6, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2748, 3559, 0 }, kind = "npc", name = "BOB_SINCLAIR" },
          },
          text = "Talk to Bob south of the mansion about what he used the poison for. Make sure to finish the dialog.",
          when = {
            { eq = 2, varbit = "MURDERSUS" },
          },
        },
        {
          highlights = {
            { coords = { 2734, 3575, 0 }, kind = "npc", name = "ANNA_SINCLAIR" },
          },
          text = "Talk to Anna in the mansion about what she used the poison for. Make sure to finish the dialog.",
          when = {
            { eq = 1, varbit = "MURDERSUS" },
          },
        },
        { text = "Talk to the suspect.", when = {} },
      },
    },
    useFlour = {
      rules = {
        {
          requires = {
            { id = 1804, name = "Silver needle" },
            { id = 1933, name = "Pot of flour" },
          },
          text = "Use flour on the silver needle.",
          when = {
            { eq = 5, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1796, name = "Silver necklace" },
            { id = 1933, name = "Pot of flour" },
          },
          text = "Use flour on the silver necklace.",
          when = {
            { eq = 1, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1800, name = "Silver bottle" },
            { id = 1933, name = "Pot of flour" },
          },
          text = "Use flour on the silver bottle.",
          when = {
            { eq = 3, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1802, name = "Silver book" },
            { id = 1933, name = "Pot of flour" },
          },
          text = "Use flour on the silver book.",
          when = {
            { eq = 4, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1804, name = "Silver needle" },
            { id = 1933, name = "Pot of flour" },
          },
          text = "Use flour on the silver pot.",
          when = {
            { eq = 6, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1798, name = "Silver cup" },
            { id = 1933, name = "Pot of flour" },
          },
          text = "Use flour on the silver cup.",
          when = {
            { eq = 2, varbit = "MURDERSUS" },
          },
        },
        { text = "Use flour on the suspect's item.", when = {} },
      },
    },
    useFlypaper = {
      rules = {
        {
          requires = {
            { id = 1804, name = "Silver needle" },
            { id = 1811, name = "Flypaper" },
          },
          text = "Use flypaper on the silver needle.",
          when = {
            { eq = 5, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1796, name = "Silver necklace" },
            { id = 1811, name = "Flypaper" },
          },
          text = "Use flypaper on the silver necklace.",
          when = {
            { eq = 1, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1800, name = "Silver bottle" },
            { id = 1811, name = "Flypaper" },
          },
          text = "Use flypaper on the silver bottle.",
          when = {
            { eq = 3, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1802, name = "Silver book" },
            { id = 1811, name = "Flypaper" },
          },
          text = "Use flypaper on the silver book.",
          when = {
            { eq = 4, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1804, name = "Silver needle" },
            { id = 1811, name = "Flypaper" },
          },
          text = "Use flypaper on the silver pot.",
          when = {
            { eq = 6, varbit = "MURDERSUS" },
          },
        },
        {
          requires = {
            { id = 1798, name = "Silver cup" },
            { id = 1811, name = "Flypaper" },
          },
          text = "Use flypaper on the silver cup.",
          when = {
            { eq = 2, varbit = "MURDERSUS" },
          },
        },
        { text = "Use flypaper on the suspect's item.", when = {} },
      },
    },
  },
  stepDefs = {
    collectFlypaper = {
      id = "collectFlypaper",
      dialog = { "Yes, it might be useful." },
      highlights = {
        { coords = { 2731, 3582, 0 }, kind = "object", name = "MURDERSACKS" },
      },
      requires = {
        { id = 1811, name = "Flypaper" },
      },
      text = "Investigate the sacks in the shed for 1 flypaper.",
    },
    collectTwoFlypaper = {
      id = "collectTwoFlypaper",
      dialog = { "Yes, it might be useful." },
      highlights = {
        { coords = { 2731, 3582, 0 }, kind = "object", name = "MURDERSACKS" },
      },
      requires = {
        { id = 1811, name = "Flypaper", quantity = 2 },
      },
      text = "Investigate the sacks in the shed for flypaper. Get 2 pieces.",
    },
    fillPotWithFlourForSilver = {
      id = "fillPotWithFlourForSilver",
      highlights = {
        { coords = { 2733, 3582, 0 }, kind = "object", name = "FLOURBARREL" },
      },
      requires = {
        { id = 1931, name = "Pot" },
      },
      substeps = {
        { id = "collectFlypaper" },
      },
      text = "Fill your pot with flour from the barrel in the mansion's kitchen.",
    },
    finishQuest = {
      id = "finishQuest",
      dialog = { "I know who did it!" },
      highlights = {
        { coords = { 2741, 3561, 0 }, kind = "npc", name = "MURDERGUARD" },
      },
      text = "Return to the guard outside the Sinclair Mansion and tell him your findings.",
    },
    goUpstairs = {
      id = "goUpstairs",
      highlights = {
        { coords = { 2736, 3581, 0 }, kind = "object", name = "MURDER_QIP_SPIRALSTAIRS" },
      },
      text = "Climb up the mansion staircase.",
    },
    pickUpDagger = {
      id = "pickUpDagger",
      highlights = {
        { coords = { 2746, 3578, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1813, name = "Criminal's dagger" },
      },
      text = "Pick up the criminal's dagger.",
    },
    pickUpPungentPot = {
      id = "pickUpPungentPot",
      highlights = {
        { coords = { 2747, 3579, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1812, name = "Pungent pot" },
      },
      text = "Enter the mansion and pick up the pungent pot inside the east room.",
    },
    searchWindowForThread = {
      id = "searchWindowForThread",
      highlights = {
        { coords = { 2748, 3577, 0 }, kind = "object", name = "MURDERWINDOW" },
      },
      requires = {
        { name = "Criminal's thread" },
      },
      text = "Search the window for a clothing thread. The colour of the thread will match the killer's trousers.",
    },
    talkToGossip = {
      id = "talkToGossip",
      dialog = { "Who do you think was responsible?" },
      highlights = {
        { coords = { 2741, 3557, 0 }, kind = "npc", name = "GOSSIPY_MAN" },
      },
      text = "Talk to Gossip, just south of the Sinclair Mansion.",
    },
    talkToGuard = {
      id = "talkToGuard",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2741, 3561, 0 }, kind = "npc", name = "MURDERGUARD" },
      },
      text = "Talk to the Guard in the Sinclair Manor north of Camelot.",
    },
    talkToPoisonSalesman = {
      id = "talkToPoisonSalesman",
      dialog = { "Who did you sell Poison to at the house?", "Talk about the Murder Mystery Quest" },
      highlights = {
        { coords = { 2694, 3493, 0 }, kind = "npc", name = "POISON_SALESMAN" },
      },
      text = "Talk to the Poison Salesman in the Seers' Village pub about his customers.",
    },
    talkToPoisonSalesman2 = {
      id = "talkToPoisonSalesman2",
      dialog = { "I have this pot I found at the murder scene...", "Talk about the Murder Mystery Quest" },
      highlights = {
        { coords = { 2694, 3493, 0 }, kind = "npc", name = "POISON_SALESMAN" },
      },
      requires = {
        { id = 1812, name = "Pungent pot" },
      },
      text = "Talk to the Poison Salesman in the Seers' Village pub about the pungent pot.",
    },
    useFlourOnDagger = {
      id = "useFlourOnDagger",
      requires = {
        { id = 1933, name = "Pot of flour" },
        { id = 1813, name = "Criminal's dagger" },
      },
      text = "Use the pot of flour on the Criminal's dagger.",
    },
    useFlypaperOnDagger = {
      id = "useFlypaperOnDagger",
      requires = {
        { id = 1811, name = "Flypaper" },
        { id = 1813, name = "Criminal's dagger" },
      },
      text = "Use the flypaper on the dagger.",
    },
  },
  steps = {
    { id = "talkToGuard", trackerValue = 0 },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "searchSuspectItem",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "talkToSuspect",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  any = {
                    { UNSUPPORTED = true },
                    {
                      ["not"] = { has = 1812 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToPoisonSalesman",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  ["not"] = { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          id = "talkToPoisonSalesman2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  ["not"] = { UNSUPPORTED = true },
                },
                { has = 1812 },
              },
            },
          },
        },
        {
          id = "talkToPoisonSalesman",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToGossip",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "checkingPrintSteps",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpPungentPot",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "searchWindowForThread", when = {} },
      },
      trackerValue = 1,
    },
  },
  spec = "1.0",
}
