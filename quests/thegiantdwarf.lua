return {
  id = "the_giant_dwarf",
  title = "The Giant Dwarf",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "GIANTDWARF_MAIN" },
  requirements = {
    other = {
      { text = "(SpellbookRequirement — unsupported)" },
    },
    skills = {
      { level = 12, skill = "Crafting" },
      { level = 16, skill = "Firemaking" },
      { boostable = true, level = 33, skill = "Magic" },
      { boostable = true, level = 14, skill = "Thieving" },
    },
  },
  itemsRequired = {
    { id = 995, name = "coins", quantity = 2500 },
    { id = 1511, name = "Logs" },
    { id = 590, name = "Tinderbox" },
    { id = 453, name = "Coal" },
    { id = 2351, name = "Iron bar" },
    { id = 563, name = "Law rune" },
    { id = 556, name = "Air rune" },
    { id = 1607, name = "Cut sapphires", quantity = 3 },
    { id = -1, name = "Various ores and bars", quantity = -1 },
    { id = 2325, name = "Redberry pie" },
  },
  recommended = {
    items = {
      {
        id = -1,
        name = "A house teleport if your house is in Rimmington and if you have no faster way to Mudskipper Point",
        quantity = -1,
      },
      { name = "A Camelot/Rellekka teleport (for starting the quest)" },
      { id = -1, name = "Access to fairy rings", quantity = -1 },
      { id = 48227, name = "Some stamina potions (when collecting the ores)" },
      { id = 14753, name = "A ring of wealth/amulet of glory/Varrock teleport" },
      { id = 434, name = "Clay", quantity = 10 },
      { id = 436, name = "Copper ore", quantity = 10 },
      { id = 438, name = "Tin ore", quantity = 10 },
      { id = 440, name = "Iron ore", quantity = 10 },
      { id = 453, name = "Coal", quantity = 10 },
      { id = 442, name = "Silver ore", quantity = 10 },
      { id = 444, name = "Gold ore", quantity = 10 },
      { id = 447, name = "Mithril ore", quantity = 10 },
      { id = 2349, name = "Bronze bar", quantity = 10 },
      { id = 2351, name = "Iron bar", quantity = 10 },
      { id = 2355, name = "Silver bar", quantity = 10 },
      { id = 2357, name = "Gold bar", quantity = 10 },
      { id = 2353, name = "Steel bar", quantity = 10 },
      { id = 2359, name = "Mithril bar", quantity = 10 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "2500 Mining XP",
      "2500 Smithing XP",
      "2500 Crafting XP",
      "1500 Magic XP",
      "1500 Thieving XP",
      "1500 Firemaking XP",
    },
  },
  sections = {
    { steps = { "talkToBoatman", "talkToVeldaban", "talkToBlasidar" }, name = "Starting out" },
    {
      requirements = {
        { id = -1, name = "Weight below 30 kg", quantity = -1 },
        { id = 1511, name = "Logs" },
        { id = 453, name = "Coal" },
        { id = 590, name = "Tinderbox" },
        { id = 995, name = "coins", quantity = 2500 },
        { id = -1, name = "Free inventory slot" },
      },
      steps = {
        "talkToVermundi",
        "talkToLibrarian",
        "climbBookcase",
        "talkToVermundiWithBook",
        "useCoalOnMachine",
        "startMachine",
        "talkToVermundiWithMachine",
      },
      name = "Clothes fit for a king",
    },
    {
      requirements = {
        { id = 563, name = "Law rune" },
        { id = 556, name = "Air rune" },
      },
      steps = { "talkToSaro", "talkToDromund", "takeLeftBoot", "takeRightBoot" },
      name = "Boots fit for a king",
    },
    {
      requirements = {
        { id = 1607, name = "Cut sapphires", quantity = 3 },
        { id = 2351, name = "Iron bar" },
        { id = 2325, name = "Redberry pie" },
      },
      steps = { "talkToSantiri", "useSapphires", "talkToLibrarianAboutImcando", "talkToReldo", "talkToThurgo" },
      name = "An axe fit for a king",
    },
    {
      requirements = {
        { id = 5067, name = "Exquisite clothes" },
        { id = 5064, name = "Exquisite boots" },
        { name = "Dwarven battleaxe" },
      },
      steps = { "giveItemsToRiki", "talkToBlasidarAfterItems" },
      name = "Halfway there",
    },
    {
      requirements = {
        { id = -1, name = "Various ores and bars", quantity = -1 },
        { id = 48227, name = "Some stamina potions (when collecting the ores)" },
      },
      steps = {
        "enterConsortium",
        "talkToSecretary",
        "talkToDirector",
        "joinCompany",
        "talkToDirectorAfterJoining",
        "talkToVeldabanAfterJoining",
      },
      name = "Joining the consortium",
    },
  },
  shared = {
    getDwarvenBattleaxe = {
      rules = {
        {
          dialog = {
            "Something else.",
            "Can you help me with this ancient axe?",
            "Can you repair that axe now?",
            "Return to Keldagrim immediately.",
          },
          highlights = {
            { coords = { 3001, 3144, 0 }, kind = "npc", name = "THURGO" },
          },
          requires = {
            { id = 2351, name = "Iron bar" },
            { name = "Dwarven battleaxe" },
          },
          text = "Talk to Thurgo at Mudskipper Point.",
          when = {
            {
              all = {
                { eq = 1, varbit = "GIANTDWARF_PIE_GIVEN" },
                {
                  any = {
                    { dialog = "Great, all it needs now is a little sharpening!" },
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToThurgo",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { dialog = "Great, all it needs now is a little sharpening!" },
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToReldo",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "I suppose you could try Reldo" },
                    { dialog = "Do you think he can help me?" },
                    { dialog = "He lives quite a good deal closer" },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Great, all it needs now is a little sharpening!" },
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToLibrarianAboutImcando",
          when = {
            {
              any = {
                { dialog = "Great, all it needs now is a little sharpening!" },
                { UNSUPPORTED = true },
              },
              once = true,
            },
          },
        },
        {
          id = "useSapphires",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
              once = true,
            },
          },
        },
        { id = "talkToSantiri", when = {} },
      },
    },
    getExquisiteBoots = {
      rules = {
        {
          id = "takeRightBoot",
          when = {
            {
              any = {
                { has = 5062 },
                { widget = { "i have sneakily stolen one boots from the old dwarf." } },
              },
              once = true,
            },
          },
        },
        {
          id = "takeLeftBoot",
          when = {
            {
              any = {
                { dialog = "Get out you pesky human! The boots are mine and" },
                { widget = { "i must find some way to get the pair of boots from the" } },
                { dialog = "Are you sure you don't want to give me those boots?" },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToDromund",
          when = {
            {
              any = {
                { dialog = "Thanks!" },
                { widget = { "i should seek out the eccentric old dwarf in keldagrim-" } },
                { dialog = "I thought I already told you where to get them?" },
              },
              once = true,
            },
          },
        },
        { id = "talkToSaro", when = {} },
      },
    },
    getExquisiteClothes = {
      rules = {
        {
          id = "talkToVermundiWithMachine",
          when = {
            {
              any = {
                { dialog = "...and successfully start the engine!" },
                { widget = { "i should ask vermundi , the owner of the clothes stall in the" } },
              },
              once = true,
            },
          },
        },
        {
          id = "startMachine",
          when = {
            {
              any = {
                { dialog = "it needs to be powered up." },
                { dialog = "You load the spinning machine with coal and logs." },
                { widget = { "i have to start up the dwarven spinning machine in the" } },
              },
              once = true,
            },
          },
        },
        {
          id = "useCoalOnMachine",
          when = {
            {
              any = {
                {
                  dialog = { "", "Don't worry, I'll get them for you. Let's see... some coal and some logs. Shouldn't be too hard.", "" },
                },
                { dialog = "Well, like I said, I can't do anything really without my spinning machine." },
                { widget = { "i must get coal and logs ." } },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToVermundiAfterBook",
          when = {
            { eq = 1, varbit = "GIANTDWARF_VERMUNDI_GIVENBOOK" },
          },
        },
        {
          id = "talkToVermundiWithBook",
          when = {
            {
              any = {
                { has = 5065 },
                { widget = { "with the book on dwarven costumes that i got from the" } },
              },
              once = true,
            },
          },
        },
        {
          id = "climbBookcase",
          when = {
            {
              any = {
                {
                  widget = {
                    "let me think... i believe it is on the top shelf of one of the bookcases in the library, because it is such an old book.",
                    "well, thanks, i'll have a look.",
                  },
                },
                { widget = { "library of keldagrim-west. i should" } },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToLibrarian",
          when = {
            {
              any = {
                { dialog = "Great, thanks a lot, I'll check out the library!" },
                { widget = { "i should speak to the librarian in keldagrim-west. he" } },
                { widget = { "yes, about those special clothes again..." } },
              },
              once = true,
            },
          },
        },
        { id = "talkToVermundi", when = {} },
      },
    },
  },
  stepDefs = {
    climbBookcase = {
      id = "climbBookcase",
      highlights = {
        { coords = { 2859, 10228, 0 }, kind = "object", name = "DWARF_KELDAGRIM_BOOKCASE_LADDER" },
      },
      text = "Climb any bookcase to find a book on costumes.",
    },
    enterConsortium = {
      id = "enterConsortium",
      highlights = {
        { coords = { 2895, 10210, 0 }, kind = "object", name = "DWARF_KELDAGRIM_WIDE_STAIRS_LOWER" },
      },
      text = "Go to the upper floor of the market.",
    },
    enterDwarfCave = {
      id = "enterDwarfCave",
      highlights = {
        { coords = { 2732, 3713, 0 }, kind = "object", name = "TROLLROMANCE_STRONGHOLD_EXIT_TUNNEL" },
      },
      text = "Speak to the Dwarven Boatman.",
    },
    enterDwarfCave2 = {
      id = "enterDwarfCave2",
      highlights = {
        { coords = { 2781, 10161, 0 }, kind = "object", name = "DWARF_CAVEWALL_TUNNEL" },
      },
      text = "Speak to the Dwarven Boatman.",
    },
    giveItemsToRiki = {
      id = "giveItemsToRiki",
      dialog = { "Return to Keldagrim immediately." },
      highlights = {
        { coords = { 2904, 10207, 0 }, kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE_MODEL" },
        { kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE_MODEL_BOOTS" },
        { kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE_MODEL_TORSO" },
        { kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE_MODEL_AXE" },
        { kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE_MODEL_BOOTS_AND_TORSO" },
        { kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE_MODEL_BOOTS_AND_AXE" },
        { kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE_MODEL_TORSO_AND_AXE" },
        { kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE_MODEL_FINISHED" },
      },
      requires = {
        { id = 5067, name = "Exquisite clothes" },
        { id = 5064, name = "Exquisite boots" },
        { name = "Dwarven battleaxe" },
      },
      text = "Talk to Riki the sculptor's model to give him the clothes, axe and boots.",
    },
    joinCompany = {
      id = "joinCompany",
      dialog = { "I'd like to officially join your company." },
      highlights = {
        { coords = { 2879, 10199, 1 }, kind = "npc", name = "DWARF_CITY_DIRECTOR_BLUE_OPAL" },
        { kind = "npc", name = "DWARF_CITY_DIRECTOR_BLUE_OPAL_CUTSCENE" },
      },
      text = "Talk to the director to join the company.",
    },
    leaveConsortium = {
      id = "leaveConsortium",
      highlights = {
        { coords = { 2863, 10210, 1 }, kind = "object", name = "DWARF_KELDAGRIM_WIDE_STAIRS_UPPER" },
      },
      text = "Go down the stairs.",
    },
    startMachine = {
      id = "startMachine",
      highlights = {
        { coords = { 2885, 10189, 0 }, kind = "object", name = "DWARF_KELDAGRIM_SPINNING_MACHINE" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Start the spinning machine with a tinderbox.",
    },
    takeLeftBoot = {
      id = "takeLeftBoot",
      highlights = {
        { coords = { 2838, 10220, 0 }, kind = "tile" },
      },
      text = "Take the Left boot when Dromund isn't looking.",
    },
    takeRightBoot = {
      id = "takeRightBoot",
      highlights = {
        { coords = { 2836, 10226, 0 }, kind = "tile" },
      },
      requires = {
        { id = 563, name = "Law rune" },
        { id = 556, name = "Air rune" },
      },
      text = "Take the Right boot from outside his window when he isn't looking using Telekinetic Grab.",
    },
    talkToBlasidar = {
      id = "talkToBlasidar",
      dialog = { "Yes, I will do this." },
      highlights = {
        { coords = { 2907, 10205, 0 }, kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE" },
      },
      text = "Talk to Blasidar the sculptor in the east of Keldagrim.",
    },
    talkToBlasidarAfterItems = {
      id = "talkToBlasidarAfterItems",
      highlights = {
        { coords = { 2907, 10205, 0 }, kind = "npc", name = "DWARF_CITY_SHOP_SCULPTURE" },
      },
      text = "Talk to Blasidar the sculptor.",
    },
    talkToBoatman = {
      id = "talkToBoatman",
      dialog = { "That's a deal!", "Yes, I'm ready and don't mind it taking a few minutes.", "Yes." },
      highlights = {
        { coords = { 2829, 10129, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "enterDwarfCave" },
        { id = "enterDwarfCave2" },
      },
      text = "Speak to the Dwarven Boatman.",
    },
    talkToDirector = {
      id = "talkToDirector",
      dialog = { "Do you have any more tasks for me?", "I'll take it." },
      highlights = {
        { coords = { 2879, 10199, 1 }, kind = "npc", name = "DWARF_CITY_DIRECTOR_BLUE_OPAL" },
        { kind = "npc", name = "DWARF_CITY_DIRECTOR_BLUE_OPAL_CUTSCENE" },
      },
      text = "Keep talking to the director of the same secretary and complete the tasks given. If you don't want to do one of the task, just talk to them again for a different one.",
    },
    talkToDirectorAfterJoining = {
      id = "talkToDirectorAfterJoining",
      dialog = { "Blasidar the sculptor has sent me.", "I would support you.", "Yes! Long live the Blue Opal!" },
      highlights = {
        { coords = { 2879, 10199, 1 }, kind = "npc", name = "DWARF_CITY_DIRECTOR_BLUE_OPAL" },
        { kind = "npc", name = "DWARF_CITY_DIRECTOR_BLUE_OPAL_CUTSCENE" },
      },
      text = "Talk to the director after joining the company.",
    },
    talkToDromund = {
      id = "talkToDromund",
      highlights = {
        { coords = { 2838, 10224, 0 }, kind = "npc", name = "DWARF_CITY_EXCENTRIC_DWARF" },
      },
      text = "Talk to Dromund.",
    },
    talkToLibrarian = {
      id = "talkToLibrarian",
      dialog = { "Do you know anything about King Alvis' clothes?" },
      highlights = {
        { coords = { 2861, 10226, 0 }, kind = "npc", name = "DWARF_CITY_LIBRARIAN" },
      },
      text = "Talk to the Librarian.",
    },
    talkToLibrarianAboutImcando = {
      id = "talkToLibrarianAboutImcando",
      dialog = { "Can you help me find an Imcando dwarf?" },
      highlights = {
        { coords = { 2861, 10226, 0 }, kind = "npc", name = "DWARF_CITY_LIBRARIAN" },
      },
      text = "Talk to the Librarian about Imcando Dwarves. If you already have and no option appears for this, go talk to Reldo in Varrock Castle.",
    },
    talkToReldo = {
      id = "talkToReldo",
      dialog = { "Ask about Imcando dwarves." },
      highlights = {
        { coords = { 3211, 3494, 0 }, kind = "npc", name = "RELDO_NORMAL" },
      },
      text = "Talk to Reldo in Varrock Castle's library.",
    },
    talkToSantiri = {
      id = "talkToSantiri",
      dialog = {
        "Yes, I'm looking for a particular battleaxe.",
        "Blasidar the sculptor needs it for his statue.",
        "Perhaps I can repair the axe?",
      },
      highlights = {
        { coords = { 2828, 10231, 0 }, kind = "npc", name = "DWARF_CITY_SHOP_WEAPONS" },
      },
      text = "Talk to Santiri.",
    },
    talkToSaro = {
      id = "talkToSaro",
      dialog = { "Yes, I'm looking for a pair of special boots." },
      highlights = {
        { coords = { 2827, 10198, 0 }, kind = "npc", name = "DWARF_CITY_SHOP_ARMOUR" },
      },
      text = "Talk to Saro in West Keldagrim.",
    },
    talkToSecretary = {
      id = "talkToSecretary",
      dialog = { "Is there anything I can help you with?", "I'll take it.", "Do you have another task for me?" },
      highlights = {
        { coords = { 2869, 10205, 1 }, kind = "npc", name = "DWARF_CITY_SECRETARY_BLUE_OPAL" },
      },
      text = "Keep talking to the same secretary and complete the tasks given. If you don't want to do one of the tasks, just talk to them again for a different one.",
    },
    talkToThurgo = {
      id = "talkToThurgo",
      dialog = {
        "Something else.",
        2,
        "Would you like a redberry pie?",
        3,
        "Would you like a redberry pie?",
        "Return to Keldagrim immediately.",
      },
      highlights = {
        { coords = { 3001, 3144, 0 }, kind = "npc", name = "THURGO" },
      },
      requires = {
        { id = 2325, name = "Redberry pie" },
        { id = 2351, name = "Iron bar" },
        { name = "Dwarven battleaxe" },
      },
      text = "Talk to Thurgo at Mudskipper Point.",
    },
    talkToVeldaban = {
      id = "talkToVeldaban",
      dialog = { "Yes, I will do this." },
      highlights = {
        { coords = { 2827, 10214, 0 }, kind = "npc", name = "DWARF_CITY_BLACK_GUARD_LEADER" },
      },
      text = "Finish speaking to Commander Veldaban.",
    },
    talkToVeldabanAfterJoining = {
      id = "talkToVeldabanAfterJoining",
      dialog = { "I'm ready." },
      highlights = {
        { coords = { 2827, 10214, 0 }, kind = "npc", name = "DWARF_CITY_BLACK_GUARD_LEADER" },
      },
      substeps = {
        { id = "leaveConsortium" },
      },
      text = "Talk to Commander Veldaban.",
    },
    talkToVermundi = {
      id = "talkToVermundi",
      dialog = { "Yes, I'm looking for some special clothes." },
      highlights = {
        { coords = { 2887, 10188, 0 }, kind = "npc", name = "DWARF_CITY_SHOP_CLOTH_POOR" },
      },
      text = "Talk to Vermundi west of Blasidar. If you already have, open the Quest Journal to re-sync.",
    },
    talkToVermundiAfterBook = {
      id = "talkToVermundiAfterBook",
      dialog = { "Yes, about those special clothes again..." },
      highlights = {
        { coords = { 2887, 10188, 0 }, kind = "npc", name = "DWARF_CITY_SHOP_CLOTH_POOR" },
      },
      text = "Talk to Vermundi again.",
    },
    talkToVermundiWithBook = {
      id = "talkToVermundiWithBook",
      dialog = { "Yes, about those special clothes again..." },
      highlights = {
        { coords = { 2887, 10188, 0 }, kind = "npc", name = "DWARF_CITY_SHOP_CLOTH_POOR" },
      },
      requires = {
        { id = 5065, name = "Book on costumes" },
      },
      substeps = {
        { id = "talkToVermundiAfterBook" },
      },
      text = "Talk to Vermundi with the book on costumes.",
    },
    talkToVermundiWithMachine = {
      id = "talkToVermundiWithMachine",
      dialog = { "Yes, about those special clothes again...", "I'll pay." },
      highlights = {
        { coords = { 2887, 10188, 0 }, kind = "npc", name = "DWARF_CITY_SHOP_CLOTH_POOR" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 200 },
      },
      text = "Talk to Vermundi again and pay 200gp.",
    },
    useCoalOnMachine = {
      id = "useCoalOnMachine",
      highlights = {
        { coords = { 2885, 10189, 0 }, kind = "object", name = "DWARF_KELDAGRIM_SPINNING_MACHINE" },
        { id = 453, kind = "item" },
      },
      requires = {
        { id = 453, name = "Coal" },
        { id = 1511, name = "Logs" },
      },
      text = "Use your coal on the spinning machine light it with a tinderbox.",
    },
    useSapphires = {
      id = "useSapphires",
      requires = {
        { name = "Dwarven battleaxe" },
        { id = 1607, name = "Cut sapphires", quantity = 3 },
      },
      text = "Use the 3 sapphires on the axe.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "enterDwarfCave2",
          when = {
            { box = { 2762, 10123, 2804, 10164, 0 } },
          },
        },
        {
          id = "talkToBoatman",
          when = {
            { box = { 2814, 10121, 2884, 10139, 0 } },
          },
        },
        { id = "enterDwarfCave", when = {} },
      },
      trackerValue = 0,
    },
    { id = "talkToVeldaban", trackerValue = 5 },
    { id = "talkToBlasidar", trackerValue = 10 },
    {
      rules = {
        {
          id = "talkToBlasidarAfterItems",
          when = {
            {
              all = {
                {
                  all = {
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "giveItemsToRiki",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                    { has = 5067 },
                    { widget = { "i have the exquisite clothes that the sculptor needs. now i" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 5064 },
                    { widget = { "i have the exquisite pair of boots that the sculptor needs." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { widget = { "i must give the restored battleaxe to riki , the sculptor's" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getDwarvenBattleaxe",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                    { has = 5067 },
                    { widget = { "i have the exquisite clothes that the sculptor needs. now i" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 5064 },
                    { widget = { "i have the exquisite pair of boots that the sculptor needs." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getExquisiteBoots",
          when = {
            {
              any = {
                {
                  all = {
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
                { has = 5067 },
                { widget = { "i have the exquisite clothes that the sculptor needs. now i" } },
              },
              once = true,
            },
          },
        },
        { ["goto"] = "getExquisiteClothes", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToDirectorAfterJoining",
          when = {
            {
              all = {
                { eq = 1, varbit = "GIANTDWARF_CURRENT_COMPANY" },
                { box = { 2861, 10186, 2897, 10212, 1 } },
              },
            },
          },
        },
        {
          id = "joinCompany",
          when = {
            {
              all = {
                {
                  all = {
                    { dialog = "Have you ever considered joining" },
                  },
                  once = true,
                },
                { box = { 2861, 10186, 2897, 10212, 1 } },
              },
            },
          },
        },
        {
          id = "talkToDirector",
          when = {
            {
              all = {
                {
                  all = {
                    {
                      dialog = { "I'm afraid I have no more work to offer you", "You should speak directly to the director." },
                    },
                  },
                  once = true,
                },
                { box = { 2861, 10186, 2897, 10212, 1 } },
              },
            },
          },
        },
        {
          id = "talkToSecretary",
          when = {
            { box = { 2861, 10186, 2897, 10212, 1 } },
          },
        },
        { id = "enterConsortium", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "leaveConsortium",
          when = {
            { box = { 2861, 10186, 2897, 10212, 1 } },
          },
        },
        { id = "talkToVeldabanAfterJoining", when = {} },
      },
      trackerValue = 40,
    },
  },
  spec = "1.0",
}
