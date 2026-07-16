return {
  id = "the_fremennik_isles",
  title = "The Fremennik Isles",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "FRIS_R1" },
  requirements = {
    other = {
      { text = "(ComplexRequirement — unsupported)" },
      { text = "(ComplexRequirement — unsupported)" },
    },
    quests = {
      { title = "The Fremennik Trials" },
    },
    skills = {
      { boostable = true, level = 40, skill = "Agility" },
      { boostable = true, level = 20, skill = "Construction" },
    },
  },
  enemies = {
    { name = "10 Ice Trolls (level 74-82)" },
    { name = "Ice Troll King (level 122)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "5000 Construction XP",
      "5000 Crafting XP",
      "10000 Woodcutting XP",
      "2 x 10,000 Exp. Lamp (Combat)",
      "1 x Helm of Neitiznot",
      "1 x Jester Outfit",
      "1 x Around 20,000 coins in assorted rewards during quest",
    },
  },
  sections = {
    {
      requirements = {
        { id = 359, name = "Raw tuna" },
        { id = 447, name = "Mithril ore", quantity = 6 },
        { id = 453, name = "Coal", quantity = 7 },
        { id = 438, name = "Tin ore", quantity = 8 },
      },
      steps = { "talkToMord", "travelToJatizso" },
      name = "Travel to Jatizso",
    },
    { steps = { "talkToGjuki", "bringOreToGjuki", "getJesterOutfit" }, name = "Helping Gjuki" },
    { steps = { "talkToSlug", "goSpyOnMawnis", "tellSlugReport1" }, name = "Spy on Mawnis" },
    {
      steps = {
        "talkToGjukiToReport",
        "collectFromKeepa",
        "collectFromVanligga",
        "collectFromSkuli",
        "collectFromHring",
        "talkToGjukiAfterCollection1",
      },
      name = "Collecting window tax",
    },
    {
      steps = {
        "collectFromHringAgain",
        "collectFromRaum",
        "collectFromSkuliAgain",
        "collectFromKeepaAgain",
        "collectFromFlosi",
        "talkToGjukiAfterCollection2",
      },
      name = "Collecting beard tax",
    },
    {
      steps = { "talkToSlugToSpyAgain", "goSpyOnMawnisAgain", "reportBackToSlugAgain", "talkToGjukiAfterSpy2", "talkToMawnisWithDecree" },
      name = "Spy on Mawnis again",
    },
    {
      requirements = {
        { name = "Neitiznot shield" },
        { id = -1, name = "Melee gear", quantity = -1 },
        { name = "Food + potions", quantity = -1 },
      },
      steps = { "enterCave", "killTrolls", "enterKingRoom", "killKing", "decapitateKing", "finishQuest" },
      name = "Killing the king",
    },
  },
  stepDefs = {
    bringOreToGjuki = {
      id = "bringOreToGjuki",
      highlights = {
        { coords = { 2407, 3804, 0 }, kind = "npc", name = "FRIS_R_KING" },
      },
      requires = {
        { id = 447, name = "Mithril ore", quantity = 6 },
        { id = 453, name = "Coal", quantity = 7 },
        { id = 438, name = "Tin ore", quantity = 8 },
      },
      substeps = {
        { id = "talkToGjukiAfterOre" },
      },
      text = "Talk to King Gjuki Sorvott IV on Jatizso.",
    },
    collectFromFlosi = {
      id = "collectFromFlosi",
      dialog = { "But rules are rules. Pay up!" },
      highlights = {
        { coords = { 2418, 3813, 0 }, kind = "npc", name = "FRISD_FISHMERCHANT" },
      },
      text = "Collect tax from Flossi in north east Jatizso.",
    },
    collectFromHring = {
      id = "collectFromHring",
      dialog = { "But rules are rules. Pay up!" },
      highlights = {
        { coords = { 2397, 3797, 0 }, kind = "npc", name = "FRISD_OREMERCHANT" },
      },
      text = "Collect 8000 coins from Hring Hring in south west Jatizso.",
    },
    collectFromHringAgain = {
      id = "collectFromHringAgain",
      dialog = { "But rules are rules. Pay up!" },
      highlights = {
        { coords = { 2397, 3797, 0 }, kind = "npc", name = "FRISD_OREMERCHANT" },
      },
      text = "Collect tax from Hring Hring in south west Jatizso.",
    },
    collectFromKeepa = {
      id = "collectFromKeepa",
      dialog = { "But rules are rules. Pay up!" },
      highlights = {
        { coords = { 2417, 3816, 0 }, kind = "npc", name = "FRISD_COOK" },
      },
      text = "Collect 5000 coins from Keepa in north east Jatizso.",
    },
    collectFromKeepaAgain = {
      id = "collectFromKeepaAgain",
      dialog = { "But rules are rules. Pay up!" },
      highlights = {
        { coords = { 2417, 3816, 0 }, kind = "npc", name = "FRISD_COOK" },
      },
      text = "Collect tax from Keepa in north east Jatizso.",
    },
    collectFromRaum = {
      id = "collectFromRaum",
      dialog = { "But rules are rules. Pay up!" },
      highlights = {
        { coords = { 2395, 3797, 0 }, kind = "npc", name = "FRISD_ARMOURMERCHANT" },
      },
      text = "Collect tax from Raum in south west Jatizso.",
    },
    collectFromSkuli = {
      id = "collectFromSkuli",
      dialog = { "But, rules are rules. Pay up!" },
      highlights = {
        { coords = { 2395, 3804, 0 }, kind = "npc", name = "FRISD_WEAPONMERCHANT" },
      },
      text = "Collect 6000 coins from Skuli in north west Jatizso.",
    },
    collectFromSkuliAgain = {
      id = "collectFromSkuliAgain",
      dialog = { "But rules are rules. Pay up!" },
      highlights = {
        { coords = { 2395, 3804, 0 }, kind = "npc", name = "FRISD_WEAPONMERCHANT" },
      },
      text = "Collect tax from Skuli in north west Jatizso.",
    },
    collectFromVanligga = {
      id = "collectFromVanligga",
      dialog = { "But, rules are rules. Pay up!" },
      highlights = {
        { coords = { 2405, 3813, 0 }, kind = "npc", name = "FRISD_IZSO_LANDLADY" },
      },
      text = "Collect 5000 coins from Vanligga north of Gjuki's building.",
    },
    continueTalkingToGjuki = {
      id = "continueTalkingToGjuki",
      highlights = {
        { coords = { 2407, 3804, 0 }, kind = "npc", name = "FRIS_R_KING" },
      },
      text = "Talk to King Gjuki Sorvott IV on Jatizso.",
    },
    decapitateKing = {
      id = "decapitateKing",
      highlights = {
        { kind = "object", name = "FRIS_TROLL_KING_DEAD_HEAD" },
      },
      text = "Decapitate the king's head.",
    },
    enterCave = {
      id = "enterCave",
      highlights = {
        { coords = { 2402, 3890, 0 }, kind = "object", name = "FRIS_TROLL_TRAPDOOR_R2" },
      },
      requires = {
        { id = 10822, name = "Yak-hide armour (top)" },
        { name = "Yak-hide armour (bottom)" },
        { name = "Neitiznot shield" },
        { id = -1, name = "Melee gear", quantity = -1 },
        { name = "Food + potions", quantity = -1 },
      },
      text = "Enter the cave in the north east of the islands. Be prepared in your yak armour, Neitiznot shield, and a melee weapon.",
    },
    enterKingRoom = {
      id = "enterKingRoom",
      highlights = {
        { coords = { 2385, 10263, 1 }, kind = "object", name = "FRISB_BRIDGE_6_N" },
      },
      text = "Cross the rope bridge. Be prepared to fight the Ice Troll King. Use the Protect from Magic prayer for the fight.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
      },
      requires = {
        { name = "Decapitated head" },
      },
      substeps = {
        { id = "finishQuestGivenHead" },
      },
      text = "Talk to Mawnis with the Ice Troll King's head to complete the quest.",
    },
    finishQuestGivenHead = {
      id = "finishQuestGivenHead",
      highlights = {
        { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
      },
      text = "Talk to Mawnis to complete the quest.",
    },
    getJesterOutfit = {
      id = "getJesterOutfit",
      dialog = { "Take the jester's hat.", "Take the jester's top.", "Take the jester's tights.", "Take the jester's boots." },
      highlights = {
        { coords = { 2407, 3800, 0 }, kind = "object", name = "FRIS_CHEST_CLOSED" },
      },
      text = "Search the chest behind Gjuki's throne for a silly jester outfit.",
    },
    goSpyOnMawnis = {
      id = "goSpyOnMawnis",
      highlights = {
        { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
      },
      requires = {
        { id = 10836, name = "Silly jester hat" },
        { name = "Silly jester body" },
        { id = 10838, name = "Silly jester tights" },
        { id = 10839, name = "Silly jester boots" },
      },
      substeps = {
        { id = "performForMawnis" },
      },
      text = "Talk to Mawnis in Neitiznot to start spying on him.",
    },
    goSpyOnMawnisAgain = {
      id = "goSpyOnMawnisAgain",
      highlights = {
        { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
      },
      requires = {
        { id = 10836, name = "Silly jester hat" },
        { name = "Silly jester body" },
        { id = 10838, name = "Silly jester tights" },
        { id = 10839, name = "Silly jester boots" },
      },
      substeps = {
        { id = "performForMawnisAgain" },
      },
      text = "Talk to Mawnis to start spying on him.",
    },
    killKing = {
      id = "killKing",
      highlights = {
        { coords = { 2386, 10249, 1 }, kind = "npc", name = "FRIS_TROLL_KING_TRUE" },
      },
      text = "Kill the king. Use the Protect from Magic prayer for the fight.",
    },
    killTrolls = {
      id = "killTrolls",
      highlights = {
        { coords = { 2390, 10280, 1 }, kind = "npc", name = "FRIS_TROLLM_LOWXP" },
        { kind = "npc", name = "FRIS_TROLLM_PC" },
        { kind = "npc", name = "FRIS_TROLLF_LOWXP" },
        { kind = "npc", name = "FRIS_TROLLF_PC" },
        { kind = "npc", name = "FRIS_BABY_TROLL_LOWXP" },
        { kind = "npc", name = "FRIS_BABY_TROLL_PC" },
      },
      text = "Kill 10 ice trolls.",
    },
    leaveNeitiznotToReport = {
      id = "leaveNeitiznotToReport",
      highlights = {
        { coords = { 2311, 3781, 0 }, kind = "npc", name = "FRIS_R_FERRY_IZNOT" },
      },
      text = "Travel back to Rellekka with Maria.",
    },
    performForMawnis = { id = "performForMawnis", text = "Perform the actions that Mawnis requests of you." },
    performForMawnisAgain = { id = "performForMawnisAgain", text = "Perform the actions that Mawnis requests of you." },
    repairBridge2 = {
      id = "repairBridge2",
      highlights = {
        { coords = { 2355, 3840, 0 }, kind = "object", name = "FRISB_BRIDGE_4_S" },
      },
      requires = {
        { id = 10812, name = "Split log", quantity = 4 },
        { id = 954, name = "Rope", quantity = 4 },
        { id = 946, name = "Knife" },
      },
      text = "Right-click repair the bridges to the north of Neitiznot.",
    },
    reportBackToSlugAgain = {
      id = "reportBackToSlugAgain",
      dialog = {
        "Yes, I am.",
        "They are in a secluded bay, near Etceteria.",
        "They will be given some potions.",
        "I have been helping Neitiznot.",
      },
      highlights = {
        { coords = { 2335, 3811, 0 }, kind = "npc", name = "FRIS_SPYMASTER" },
      },
      text = "Report to Slug Hemligssen.",
    },
    returnToRellekkaFromJatizso = {
      id = "returnToRellekkaFromJatizso",
      dialog = { "Can you ferry me to Rellekka?" },
      highlights = {
        { coords = { 2420, 3781, 0 }, kind = "npc", name = "FRIS_R_FERRYMAN_IZSO" },
      },
      text = "Return to Rellekka with Mord.",
    },
    returnToRellekkaFromJatizsoAfterDecree = {
      id = "returnToRellekkaFromJatizsoAfterDecree",
      dialog = { "Can you ferry me to Rellekka?" },
      highlights = {
        { coords = { 2420, 3781, 0 }, kind = "npc", name = "FRIS_R_FERRYMAN_IZSO" },
      },
      text = "Return to Rellekka with Mord.",
    },
    returnToRellekkaFromJatizsoToSpyAgain = {
      id = "returnToRellekkaFromJatizsoToSpyAgain",
      dialog = { "Can you ferry me to Rellekka?" },
      highlights = {
        { coords = { 2420, 3781, 0 }, kind = "npc", name = "FRIS_R_FERRYMAN_IZSO" },
      },
      text = "Return to Rellekka with Mord.",
    },
    returnToRellekkaFromJatizsoWithDecree = {
      id = "returnToRellekkaFromJatizsoWithDecree",
      dialog = { "Can you ferry me to Rellekka?" },
      highlights = {
        { coords = { 2420, 3781, 0 }, kind = "npc", name = "FRIS_R_FERRYMAN_IZSO" },
      },
      requires = {
        { id = 10830, name = "Royal decree" },
      },
      text = "Return to Rellekka with Mord.",
    },
    returnToRellekkaFromNeitiznotAfterSpy2 = {
      id = "returnToRellekkaFromNeitiznotAfterSpy2",
      highlights = {
        { coords = { 2311, 3781, 0 }, kind = "npc", name = "FRIS_R_FERRY_IZNOT" },
      },
      text = "Travel back to Rellekka with Maria.",
    },
    talkToGjuki = {
      id = "talkToGjuki",
      highlights = {
        { coords = { 2407, 3804, 0 }, kind = "npc", name = "FRIS_R_KING" },
      },
      requires = {
        { id = 359, name = "Raw tuna" },
      },
      substeps = {
        { id = "continueTalkingToGjuki" },
      },
      text = "Talk to King Gjuki Sorvott IV on Jatizso.",
    },
    talkToGjukiAfterCollection1 = {
      id = "talkToGjukiAfterCollection1",
      highlights = {
        { coords = { 2407, 3804, 0 }, kind = "npc", name = "FRIS_R_KING" },
      },
      text = "Report back to King Gjuki Sorvott IV on Jatizso.",
    },
    talkToGjukiAfterCollection2 = {
      id = "talkToGjukiAfterCollection2",
      highlights = {
        { coords = { 2407, 3804, 0 }, kind = "npc", name = "FRIS_R_KING" },
      },
      text = "Report back to King Gjuki Sorvott IV on Jatizso.",
    },
    talkToGjukiAfterOre = {
      id = "talkToGjukiAfterOre",
      highlights = {
        { coords = { 2407, 3804, 0 }, kind = "npc", name = "FRIS_R_KING" },
      },
      text = "Talk to King Gjuki Sorvott IV on Jatizso.",
    },
    talkToGjukiAfterSpy2 = {
      id = "talkToGjukiAfterSpy2",
      highlights = {
        { coords = { 2407, 3804, 0 }, kind = "npc", name = "FRIS_R_KING" },
      },
      substeps = {
        { id = "returnToRellekkaFromNeitiznotAfterSpy2" },
        { id = "travelToJatizsoAfterSpy2" },
      },
      text = "Report back to King Gjuki Sorvott IV on Jatizso.",
    },
    talkToGjukiToReport = {
      id = "talkToGjukiToReport",
      highlights = {
        { coords = { 2407, 3804, 0 }, kind = "npc", name = "FRIS_R_KING" },
      },
      substeps = {
        { id = "travelToJatizsoToReport" },
        { id = "leaveNeitiznotToReport" },
      },
      text = "Report back to King Gjuki Sorvott IV on Jatizso.",
    },
    talkToMawnisAfterDecree = {
      id = "talkToMawnisAfterDecree",
      highlights = {
        { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
      },
      text = "Take off your jester outfit, and talk to Mawnis.",
    },
    talkToMawnisAfterItems = {
      id = "talkToMawnisAfterItems",
      highlights = {
        { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
      },
      text = "Talk to Mawnis.",
    },
    talkToMawnisAfterRepair = {
      id = "talkToMawnisAfterRepair",
      highlights = {
        { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
      },
      text = "Report back to Mawnis.",
    },
    talkToMawnisWithDecree = {
      id = "talkToMawnisWithDecree",
      highlights = {
        { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
      },
      requires = {
        { id = 10830, name = "Royal decree" },
      },
      substeps = {
        { id = "talkToMawnisAfterDecree" },
        { id = "returnToRellekkaFromJatizsoAfterDecree" },
        { id = "returnToRellekkaFromJatizsoWithDecree" },
        { id = "travelToNeitiznotWithDecree" },
        { id = "travelToNeitiznotAfterDecree" },
      },
      text = "Take off your jester outfit, and talk to Mawnis.",
    },
    talkToMord = {
      id = "talkToMord",
      highlights = {
        { coords = { 2644, 3709, 0 }, kind = "npc", name = "FRIS_R_FERRYMAN_RELLEKKA" },
      },
      text = "Talk to Mord Gunnars on a pier in north Rellekka.",
    },
    talkToSlug = {
      id = "talkToSlug",
      dialog = { "Free stuff please.", "I am ready." },
      highlights = {
        { coords = { 2335, 3811, 0 }, kind = "npc", name = "FRIS_SPYMASTER" },
      },
      requires = {
        { id = 10836, name = "Silly jester hat" },
        { name = "Silly jester body" },
        { id = 10838, name = "Silly jester tights" },
        { id = 10839, name = "Silly jester boots" },
      },
      substeps = {
        { id = "returnToRellekkaFromJatizso" },
        { id = "travelToNeitiznot" },
      },
      text = "Talk to Slug Hemligssen wearing nothing but your Silly Jester outfit.",
    },
    talkToSlugToSpyAgain = {
      id = "talkToSlugToSpyAgain",
      highlights = {
        { coords = { 2335, 3811, 0 }, kind = "npc", name = "FRIS_SPYMASTER" },
      },
      requires = {
        { id = 10836, name = "Silly jester hat" },
        { name = "Silly jester body" },
        { id = 10838, name = "Silly jester tights" },
        { id = 10839, name = "Silly jester boots" },
      },
      substeps = {
        { id = "travelToNeitiznotToSpyAgain" },
        { id = "returnToRellekkaFromJatizsoToSpyAgain" },
      },
      text = "Talk to Slug Hemligssen wearing nothing but your Silly Jester outfit.",
    },
    tellSlugReport1 = {
      id = "tellSlugReport1",
      dialog = {
        "Yes I have.",
        "They will be ready in two days.",
        "Seventeen militia have been trained.",
        "There are two bridges to repair.",
      },
      highlights = {
        { coords = { 2335, 3811, 0 }, kind = "npc", name = "FRIS_SPYMASTER" },
      },
      text = "Report back to Slug Hemligssen.",
    },
    travelToJatizso = {
      id = "travelToJatizso",
      dialog = { "Can you ferry me to Jatizso?" },
      highlights = {
        { coords = { 2644, 3709, 0 }, kind = "npc", name = "FRIS_R_FERRYMAN_RELLEKKA" },
      },
      text = "Travel to Jatizso with Mord.",
    },
    travelToJatizsoAfterSpy2 = {
      id = "travelToJatizsoAfterSpy2",
      highlights = {
        { coords = { 2644, 3709, 0 }, kind = "npc", name = "FRIS_R_FERRYMAN_RELLEKKA" },
      },
      text = "Travel to Jatizso with Mord.",
    },
    travelToJatizsoToReport = {
      id = "travelToJatizsoToReport",
      highlights = {
        { coords = { 2644, 3709, 0 }, kind = "npc", name = "FRIS_R_FERRYMAN_RELLEKKA" },
      },
      text = "Travel to Jatizso with Mord.",
    },
    travelToNeitiznot = {
      id = "travelToNeitiznot",
      highlights = {
        { coords = { 2644, 3710, 0 }, kind = "npc", name = "FRIS_R_FERRY_RELLIKKA" },
      },
      text = "Travel to Neitiznot with Maria Gunnars.",
    },
    travelToNeitiznotAfterDecree = {
      id = "travelToNeitiznotAfterDecree",
      highlights = {
        { coords = { 2644, 3710, 0 }, kind = "npc", name = "FRIS_R_FERRY_RELLIKKA" },
      },
      text = "Travel to Neitiznot with Maria Gunnars.",
    },
    travelToNeitiznotToSpyAgain = {
      id = "travelToNeitiznotToSpyAgain",
      highlights = {
        { coords = { 2644, 3710, 0 }, kind = "npc", name = "FRIS_R_FERRY_RELLIKKA" },
      },
      text = "Travel to Neitiznot with Maria Gunnars.",
    },
    travelToNeitiznotWithDecree = {
      id = "travelToNeitiznotWithDecree",
      highlights = {
        { coords = { 2644, 3710, 0 }, kind = "npc", name = "FRIS_R_FERRY_RELLIKKA" },
      },
      requires = {
        { id = 10830, name = "Royal decree" },
      },
      text = "Travel to Neitiznot with Maria Gunnars.",
    },
  },
  steps = {
    { id = "talkToMord", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToGjuki",
          when = {
            { box = { 2298, 3771, 2432, 3913, 0 } },
          },
        },
        { id = "travelToJatizso", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToGjuki",
          when = {
            { box = { 2298, 3771, 2432, 3913, 0 } },
          },
        },
        { id = "travelToJatizso", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "continueTalkingToGjuki",
          when = {
            { box = { 2298, 3771, 2432, 3913, 0 } },
          },
        },
        { id = "travelToJatizso", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "bringOreToGjuki",
          when = {
            { box = { 2298, 3771, 2432, 3913, 0 } },
          },
        },
        { id = "travelToJatizso", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToGjukiAfterOre",
          when = {
            { box = { 2298, 3771, 2432, 3913, 0 } },
          },
        },
        { id = "travelToJatizso", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "performForMawnis",
          when = {
            { eq = 2, varbit = "MINIMAP_STATE" },
          },
        },
        {
          id = "talkToSlug",
          when = {
            {
              all = {
                { has = 10839 },
                { has = 10836 },
                { has = 10838 },
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2368, 3823, 2383, 3842, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizso",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                    { box = { 2306, 3843, 2431, 3907, 0 } },
                  },
                },
                { has = 10839 },
                { has = 10836 },
                { has = 10838 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "travelToNeitiznot",
          when = {
            {
              all = {
                { has = 10839 },
                { has = 10836 },
                { has = 10838 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getJesterOutfit",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToJatizso", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "performForMawnis",
          when = {
            { eq = 2, varbit = "MINIMAP_STATE" },
          },
        },
        {
          id = "goSpyOnMawnis",
          when = {
            {
              all = {
                { has = 10839 },
                { has = 10836 },
                { has = 10838 },
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2368, 3823, 2383, 3842, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizso",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                    { box = { 2306, 3843, 2431, 3907, 0 } },
                  },
                },
                { has = 10839 },
                { has = 10836 },
                { has = 10838 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "travelToNeitiznot",
          when = {
            {
              all = {
                { has = 10839 },
                { has = 10836 },
                { has = 10838 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getJesterOutfit",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToJatizso", when = {} },
      },
      trackerValue = 55,
    },
    {
      rules = {
        {
          id = "tellSlugReport1",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2368, 3823, 2383, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "tellSlugReport1",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2368, 3823, 2383, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "tellSlugReport1",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2368, 3823, 2383, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
          },
          text = "Take off the jester outfit, and talk to Mawnis.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2368, 3823, 2383, 3842, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizso",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
          },
          requires = {
            { id = 10812, name = "Split log", quantity = 8 },
            { id = 954, name = "Rope", quantity = 8 },
            { id = 946, name = "Knife" },
          },
          substeps = {
            { id = "talkToMawnisAfterItems" },
          },
          text = "Bring Mawnis the 8 split logs, 8 rope, and a knife.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2368, 3823, 2383, 3842, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizso",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
          },
          requires = {
            { id = 10812, name = "Split log", quantity = 8 },
            { id = 954, name = "Rope", quantity = 8 },
            { id = 946, name = "Knife" },
          },
          substeps = {
            { id = "talkToMawnisAfterItems" },
          },
          text = "Bring Mawnis the 8 split logs, 8 rope, and a knife.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2368, 3823, 2383, 3842, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizso",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
          },
          requires = {
            { id = 10812, name = "Split log", quantity = 8 },
            { id = 954, name = "Rope", quantity = 8 },
            { id = 946, name = "Knife" },
          },
          substeps = {
            { id = "talkToMawnisAfterItems" },
          },
          text = "Bring Mawnis the 8 split logs, 8 rope, and a knife.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2368, 3823, 2383, 3842, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizso",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 120,
    },
    {
      rules = {
        {
          id = "talkToMawnisAfterItems",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2368, 3823, 2383, 3842, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizso",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 130,
    },
    {
      rules = {
        {
          id = "talkToMawnisAfterRepair",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2306, 3843, 2431, 3907, 0 } },
                  },
                },
                { eq = 1, varbit = "FRIS_M_B3" },
                { eq = 1, varbit = "FRIS_M_B4" },
              },
            },
          },
        },
        {
          id = "repairBridge2",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2306, 3843, 2431, 3907, 0 } },
                  },
                },
                { eq = 1, varbit = "FRIS_M_B3" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2314, 3840, 0 }, kind = "object", name = "FRISB_BRIDGE_3_S" },
          },
          requires = {
            { id = 10812, name = "Split log", quantity = 8 },
            { id = 954, name = "Rope", quantity = 8 },
            { id = 946, name = "Knife" },
          },
          substeps = {
            {
              highlights = {
                { coords = { 2314, 3840, 0 }, kind = "object", name = "FRISB_BRIDGE_3_S" },
              },
              requires = {
                { id = 10812, name = "Split log", quantity = 4 },
                { id = 954, name = "Rope", quantity = 4 },
                { id = 946, name = "Knife" },
              },
              text = "Right-click repair the bridges to the north of Neitiznot. Protect from Missiles before doing this as you'll automatically cross the aggressive trolls. Protect from Missiles before doing this as you'll automatically cross the aggressive trolls.",
            },
            { id = "repairBridge2" },
          },
          text = "Right-click repair the bridges to the north of Neitiznot. Protect from Missiles before doing this as you'll automatically cross the aggressive trolls.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2304, 3775, 2368, 3842, 0 } },
                    { box = { 2306, 3843, 2431, 3907, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizso",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 140,
    },
    {
      rules = {
        {
          id = "talkToMawnisAfterRepair",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizso",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznot", when = {} },
      },
      trackerValue = 150,
    },
    {
      rules = {
        {
          id = "leaveNeitiznotToReport",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "talkToGjukiToReport",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToJatizsoToReport", when = {} },
      },
      trackerValue = 160,
    },
    {
      rules = {
        {
          id = "leaveNeitiznotToReport",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "talkToGjukiToReport",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToJatizsoToReport", when = {} },
      },
      trackerValue = 170,
    },
    {
      rules = {
        {
          id = "leaveNeitiznotToReport",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "talkToGjukiToReport",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToJatizsoToReport", when = {} },
      },
      trackerValue = 180,
    },
    {
      rules = {
        {
          id = "leaveNeitiznotToReport",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "talkToGjukiToReport",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToJatizsoToReport", when = {} },
      },
      trackerValue = 190,
    },
    {
      rules = {
        {
          id = "talkToGjukiAfterCollection1",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
                { eq = 1, varbit = "FRISD_PUB_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_COOK_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_WEAPONMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_OREMERCHANT_TAXCOLLECTED" },
              },
            },
          },
        },
        {
          id = "collectFromHring",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
                { eq = 1, varbit = "FRISD_PUB_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_COOK_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_WEAPONMERCHANT_TAXCOLLECTED" },
              },
            },
          },
        },
        {
          id = "collectFromSkuli",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
                { eq = 1, varbit = "FRISD_PUB_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_COOK_TAXCOLLECTED" },
              },
            },
          },
        },
        {
          id = "collectFromVanligga",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
                { eq = 1, varbit = "FRISD_COOK_TAXCOLLECTED" },
              },
            },
          },
        },
        {
          id = "collectFromKeepa",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToJatizsoToReport", when = {} },
      },
      trackerValue = 200,
    },
    {
      rules = {
        {
          id = "talkToGjukiAfterCollection2",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
                { eq = 1, varbit = "FRISD_OREMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_ARMOURMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_WEAPONMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_COOK_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_FISHMONGER_TAXCOLLECTED" },
              },
            },
          },
        },
        {
          id = "collectFromFlosi",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
                { eq = 1, varbit = "FRISD_OREMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_ARMOURMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_WEAPONMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_COOK_TAXCOLLECTED" },
              },
            },
          },
        },
        {
          id = "collectFromKeepaAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
                { eq = 1, varbit = "FRISD_OREMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_ARMOURMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_WEAPONMERCHANT_TAXCOLLECTED" },
              },
            },
          },
        },
        {
          id = "collectFromSkuliAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
                { eq = 1, varbit = "FRISD_OREMERCHANT_TAXCOLLECTED" },
                { eq = 1, varbit = "FRISD_ARMOURMERCHANT_TAXCOLLECTED" },
              },
            },
          },
        },
        {
          id = "collectFromRaum",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 3777, 2432, 3825, 0 } },
                    { box = { 2402, 2825, 2434, 3842, 0 } },
                  },
                },
                { eq = 1, varbit = "FRISD_OREMERCHANT_TAXCOLLECTED" },
              },
            },
          },
        },
        {
          id = "collectFromHringAgain",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToJatizsoToReport", when = {} },
      },
      trackerValue = 210,
    },
    {
      rules = {
        {
          id = "talkToSlugToSpyAgain",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizsoToSpyAgain",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznotToSpyAgain", when = {} },
      },
      trackerValue = 230,
    },
    {
      rules = {
        {
          id = "performForMawnisAgain",
          when = {
            { eq = 2, varbit = "MINIMAP_STATE" },
          },
        },
        {
          id = "goSpyOnMawnisAgain",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizsoToSpyAgain",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznotToSpyAgain", when = {} },
      },
      trackerValue = 235,
    },
    {
      rules = {
        {
          id = "reportBackToSlugAgain",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizsoToSpyAgain",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznotToSpyAgain", when = {} },
      },
      trackerValue = 240,
    },
    {
      rules = {
        {
          id = "reportBackToSlugAgain",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizsoToSpyAgain",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznotToSpyAgain", when = {} },
      },
      trackerValue = 250,
    },
    {
      rules = {
        {
          id = "talkToGjukiAfterSpy2",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromNeitiznotAfterSpy2",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        { id = "travelToJatizsoAfterSpy2", when = {} },
      },
      trackerValue = 260,
    },
    {
      rules = {
        {
          id = "talkToMawnisWithDecree",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizsoWithDecree",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznotWithDecree", when = {} },
      },
      trackerValue = 270,
    },
    {
      rules = {
        {
          id = "talkToMawnisAfterDecree",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizsoAfterDecree",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznotAfterDecree", when = {} },
      },
      trackerValue = 275,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
          },
          requires = {
            { id = 10822, name = "Yak-hide armour (top)" },
            { name = "Yak-hide armour (bottom)" },
          },
          text = "Talk to Mawnis with full yak-hide armour.",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizsoAfterDecree",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznotAfterDecree", when = {} },
      },
      trackerValue = 280,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2335, 3800, 0 }, kind = "npc", name = "FRIS_R_BURGHER_CROWN" },
          },
          requires = {
            { name = "Neitiznot shield" },
          },
          text = "Talk to Mawnis with a Neitiznot Shield.",
          when = {
            {
              any = {
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2304, 3775, 2368, 3842, 0 } },
                { box = { 2306, 3843, 2431, 3907, 0 } },
              },
            },
          },
        },
        {
          id = "returnToRellekkaFromJatizsoAfterDecree",
          when = {
            {
              any = {
                { box = { 2369, 3777, 2432, 3825, 0 } },
                { box = { 2402, 2825, 2434, 3842, 0 } },
              },
            },
          },
        },
        { id = "travelToNeitiznotAfterDecree", when = {} },
      },
      trackerValue = 290,
    },
    {
      rules = {
        {
          id = "killKing",
          when = {
            {
              all = {
                { box = { 2374, 10242, 2396, 10261, 1 } },
              },
            },
          },
        },
        {
          id = "enterKingRoom",
          when = {
            {
              all = {
                { box = { 2373, 10263, 2412, 10300, 1 } },
                { eq = 0, varbit = "FRIS_TASK" },
              },
            },
          },
        },
        {
          id = "killTrolls",
          when = {
            { box = { 2373, 10263, 2412, 10300, 1 } },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 2298, 3771, 2432, 3913, 0 } },
          },
        },
        { id = "travelToNeitiznotAfterDecree", when = {} },
      },
      trackerValue = 300,
    },
    {
      rules = {
        {
          id = "killKing",
          when = {
            {
              all = {
                { box = { 2374, 10242, 2396, 10261, 1 } },
              },
            },
          },
        },
        {
          id = "enterKingRoom",
          when = {
            {
              all = {
                { box = { 2373, 10263, 2412, 10300, 1 } },
                { eq = 0, varbit = "FRIS_TASK" },
              },
            },
          },
        },
        {
          id = "killTrolls",
          when = {
            { box = { 2373, 10263, 2412, 10300, 1 } },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 2298, 3771, 2432, 3913, 0 } },
          },
        },
        { id = "travelToNeitiznotAfterDecree", when = {} },
      },
      trackerValue = 310,
    },
    {
      rules = {
        {
          id = "decapitateKing",
          when = {
            {
              all = {
                { box = { 2374, 10242, 2396, 10261, 1 } },
              },
            },
          },
        },
        {
          id = "enterKingRoom",
          when = {
            {
              all = {
                { box = { 2373, 10263, 2412, 10300, 1 } },
                { eq = 0, varbit = "FRIS_TASK" },
              },
            },
          },
        },
        {
          id = "killTrolls",
          when = {
            { box = { 2373, 10263, 2412, 10300, 1 } },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 2298, 3771, 2432, 3913, 0 } },
          },
        },
        { id = "travelToNeitiznotAfterDecree", when = {} },
      },
      trackerValue = 320,
    },
    { id = "finishQuest", trackerValue = 325 },
    { id = "finishQuestGivenHead", trackerValue = 330 },
    { id = "finishQuestGivenHead", trackerValue = 331 },
    { id = "finishQuestGivenHead", trackerValue = 332 },
  },
  spec = "1.0",
}
