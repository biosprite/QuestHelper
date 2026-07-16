return {
  id = "one_small_favour",
  title = "One Small Favour",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ONESMALLFAVOUR" },
  requirements = {
    quests = {
      { title = "Rune Mysteries" },
      { title = "Druidic Ritual" },
      { title = "Shilo Village" },
    },
    skills = {
      { boostable = true, level = 36, skill = "Agility" },
      { boostable = true, level = 25, skill = "Crafting" },
      { boostable = true, level = 18, skill = "Herblore" },
      { boostable = true, level = 30, skill = "Smithing" },
    },
  },
  itemsRequired = {
    { id = 2353, name = "Steel bar", quantity = 4 },
    { id = 2349, name = "Bronze bar" },
    { id = 2351, name = "Iron bar" },
    { id = 1755, name = "Chisel" },
    { id = 249, name = "Guam leaf", quantity = 2 },
    { name = "Marrentill" },
    { name = "Harralander" },
    { id = 2347, name = "Hammer" },
    { id = 1980, name = "Empty cup" },
    { id = 1931, name = "Pot" },
    { id = 4456, name = "Bowl of hot water" },
  },
  recommended = {
    items = {
      { name = "Draynor Teleport with glory, 2 or more charges" },
      { name = "Teleports to Lumbridge", quantity = 4 },
      { id = 14753, name = "Teleports to Varrock", quantity = 2 },
      { id = 11762, name = "Teleports to Taverley or Falador", quantity = 2 },
      { id = 14763, name = "Teleports to Camelot or Catherby", quantity = 2 },
      {
        name = "Fishing and Mining Guild Teleport for Dwarven Mine with skills necklace, 4 or more charges",
      },
      { id = 14768, name = "Teleports to Ardougne", quantity = 2 },
      { name = "Teleports to Port Khazard", quantity = 2 },
      { name = "Teleports to Feldip Hills", quantity = 2 },
      { id = 1609, name = "Opal", quantity = 2 },
      { id = 1611, name = "Jade", quantity = 2 },
      { id = 1613, name = "Red topaz", quantity = 2 },
      { id = 995, name = "Coins", quantity = 3000 },
      {
        name = "Any pickaxe to kill Slagilith",
        oneOf = {
          { id = 1265, name = "Bronze pickaxe" },
          { id = 1267, name = "Iron pickaxe" },
          { id = 45467, name = "Steel pickaxe" },
          { id = 45494, name = "Mithril pickaxe" },
          { id = 45521, name = "Adamant pickaxe" },
          { id = 45548, name = "Rune pickaxe" },
          { id = 15259, name = "Dragon pickaxe" },
          { id = 32646, name = "Crystal pickaxe" },
          { id = 29522, name = "Imcando pickaxe" },
          { id = 14107, name = "Sacred clay pickaxe" },
          { id = 14099, name = "Volatile clay pickaxe" },
        },
      },
    },
  },
  enemies = {
    { name = "Slagilith (level 92)" },
    { name = "3x Dwarf gang members (level 44)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "2 x 10,000 Experience Lamps (Any skill over level 30)",
      "1 x A Steel Keyring",
      "The ability to make Guthix Rest tea.",
      "Gnome Glider in Feldip Hills.",
    },
  },
  sections = {
    { steps = { "talkToYanni" }, name = "Starting off" },
    {
      requirements = {
        { id = 1755, name = "Chisel" },
        { id = 2353, name = "Steel bar", quantity = 3 },
        { id = 1980, name = "Empty cup" },
        { id = 4456, name = "Bowl of hot water" },
        { id = 249, name = "Guam leaf", quantity = 2 },
        { name = "Marrentill" },
        { name = "Harralander" },
      },
      recommended = {
        { id = 1609, name = "Opal", quantity = 2 },
        { id = 1611, name = "Jade", quantity = 2 },
        { id = 1613, name = "Red topaz", quantity = 2 },
        { id = 995, name = "Coins", quantity = 3000 },
      },
      steps = {
        "talkToJungleForester",
        "talkToBrian",
        "talkToAggie",
        "talkToJohanhus",
        "talkToFred",
        "talkToSeth",
        "talkToHorvik",
        "talkToApoth",
        "talkToTassie",
        "talkToHammerspike",
        "talkToSanfew",
        "makeGuthixRest",
        "talkToBleemadge",
        "talkToArhein",
        "talkToPhantuwti",
        "enterGoblinCave",
        "searchWall",
        "talkToCromperty",
        "talkToTindel",
        "talkToRantz",
        "talkToGnormadium",
        "fixAllLamps",
      },
      name = "A few small favours",
    },
    {
      requirements = {
        { id = 2349, name = "Bronze bar" },
        { id = 2351, name = "Iron bar" },
        { id = 2353, name = "Steel bar" },
        { id = 2347, name = "Hammer" },
        { id = 1931, name = "Pot" },
      },
      recommended = {
        { id = -1, name = "Combat gear to fight Slagilith and the dwarf gang members", quantity = -1 },
        { name = "Any pickaxe to kill Slagilith" },
      },
      steps = {
        "talkToGnormadiumAgain",
        "returnToRantz",
        "returnToTindel",
        "returnToCromperty",
        "getPigeonCages",
        "enterGoblinCaveAgain",
        "standNextToSculpture",
        "killSlagilith",
        "readScrollAgain",
        "talkToPetra",
        "returnToPhantuwti",
        "searchVane",
        "useHammerOnVane",
        "searchVaneAgain",
        "useVane123OnAnvil",
        "goBackUpLadder",
        "finishWithPhantuwti",
        "returnToArhein",
        "returnToBleemadge",
        "returnToSanfew",
        "returnToHammerspike",
        "killGangMembers",
        "talkToHammerspikeFinal",
        "returnToTassie",
        "spinPotLid",
        "firePotLid",
        "pickUpPot",
        "usePotLidOnPot",
        "returnToApothecary",
        "returnToHorvik",
        "talkToHorvikFinal",
        "returnToSeth",
        "returnToJohnahus",
        "returnToAggie",
        "returnToBrian",
        "returnToForester",
        "returnToYanni",
      },
      name = "Completing the favours",
    },
  },
  stepDefs = {
    cutJade = {
      id = "cutJade",
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 1627, name = "Uncut jade" },
      },
      text = "Cut the uncut jade.",
    },
    cutOpal = {
      id = "cutOpal",
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 1625, name = "Uncut opal" },
      },
      text = "Cut the uncut opal.",
    },
    cutSaph = {
      id = "cutSaph",
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 1623, name = "Uncut sapphire" },
      },
      text = "Cut the uncut sapphire.",
    },
    cutTopaz = {
      id = "cutTopaz",
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 1629, name = "Uncut red topaz" },
      },
      text = "Cut the uncut red topaz.",
    },
    enterGoblinCave = {
      id = "enterGoblinCave",
      highlights = {
        { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
      },
      text = "Enter the cave south east of the Fishing Guild.",
    },
    enterGoblinCaveAgain = {
      id = "enterGoblinCaveAgain",
      highlights = {
        { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
      },
      requires = {
        { name = "Pigeon cages", quantity = 5 },
        { id = 4428, name = "Animate rock scroll" },
        { name = "Any pickaxe to kill Slagilith" },
      },
      text = "Enter the cave south east of the Fishing Guild. Be prepared to fight the Slagilith(level 92, takes reduced damage from anything other than pickaxes).",
    },
    finishWithPhantuwti = {
      id = "finishWithPhantuwti",
      dialog = { "I've fixed the weather vane!" },
      highlights = {
        { coords = { 2702, 3473, 0 }, kind = "npc", name = "FAVOUR_PHANTUWTI_FARSIGHT" },
      },
      substeps = {
        { id = "goFromRoofToPhantuwti" },
        { id = "goDownLadderToPhantuwti" },
      },
      text = "Return to Phantuwti in the south west house of Seers' Village.",
    },
    firePotLid = {
      id = "firePotLid",
      highlights = {
        { coords = { 3085, 3407, 0 }, kind = "object", name = "FAI_BARBARIAN_POTTERY_OVEN" },
      },
      requires = {
        { id = 4438, name = "Unfired pot lid" },
      },
      text = "Fire the unfired pot lid.",
    },
    fixAllLamps = {
      id = "fixAllLamps",
      substeps = {
        { id = "cutJade" },
        { id = "cutOpal" },
        { id = "cutSaph" },
        { id = "cutTopaz" },
        {
          highlights = {
            { coords = { 2554, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_JADE_1" },
            { id = 1611, kind = "item" },
          },
          requires = {
            { id = 1611, name = "Jade" },
          },
          text = "Put a jade into the north east landing light.",
        },
        {
          highlights = {
            { coords = { 2551, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_REDTOPAZ_1" },
            { id = 1613, kind = "item" },
          },
          requires = {
            { id = 1613, name = "Red topaz" },
          },
          text = "Put a red topaz into the landing light.",
        },
        {
          highlights = {
            { coords = { 2548, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_OPAL_1" },
            { id = 1609, kind = "item" },
          },
          requires = {
            { id = 1609, name = "Opal" },
          },
          text = "Put an opal into the landing light.",
        },
        {
          highlights = {
            { coords = { 2545, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_SAPPHIRE_1" },
            { id = 1607, kind = "item" },
          },
          requires = {
            { id = 1607, name = "Sapphire" },
          },
          text = "Put a sapphire into the landing light.",
        },
        {
          highlights = {
            { coords = { 2554, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_JADE_1" },
            { id = 1611, kind = "item" },
          },
          requires = {
            { id = 1611, name = "Jade" },
          },
          text = "Put a jade into the landing light.",
        },
        {
          highlights = {
            { coords = { 2551, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_REDTOPAZ_1" },
            { id = 1613, kind = "item" },
          },
          requires = {
            { id = 1613, name = "Red topaz" },
          },
          text = "Put a red topaz into the landing light.",
        },
        {
          highlights = {
            { coords = { 2548, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_OPAL_1" },
            { id = 1609, kind = "item" },
          },
          requires = {
            { id = 1609, name = "Opal" },
          },
          text = "Put an opal into the landing light.",
        },
        {
          highlights = {
            { coords = { 2545, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_SAPPHIRE_1" },
            { id = 1607, kind = "item" },
          },
          requires = {
            { id = 1607, name = "Sapphire" },
          },
          text = "Put a sapphire into the landing light.",
        },
        {
          highlights = {
            { coords = { 2554, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_JADE_1" },
          },
          text = "Take a jade from the north east landing light.",
        },
        {
          highlights = {
            { coords = { 2551, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_REDTOPAZ_1" },
          },
          text = "Take a red topaz from the landing light.",
        },
        {
          highlights = {
            { coords = { 2548, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_OPAL_1" },
          },
          text = "Take an opal from the landing light.",
        },
        {
          highlights = {
            { coords = { 2545, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_SAPPHIRE_1" },
          },
          text = "Take a sapphire from the landing light.",
        },
        {
          highlights = {
            { coords = { 2554, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_JADE_1" },
          },
          text = "Take a jade from the landing light.",
        },
        {
          highlights = {
            { coords = { 2551, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_REDTOPAZ_1" },
          },
          text = "Take a red topaz from the landing light.",
        },
        {
          highlights = {
            { coords = { 2548, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_OPAL_1" },
          },
          text = "Take an opal from the landing light.",
        },
        {
          highlights = {
            { coords = { 2545, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_SAPPHIRE_1" },
          },
          text = "Take a sapphire from the landing light.",
        },
      },
      text = "Take the gems out of each of the gnome lamps, cut them, then put back in the cut gem.",
    },
    getPigeonCages = {
      id = "getPigeonCages",
      highlights = {
        { coords = { 2618, 3325, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Pigeon cages", quantity = 5 },
      },
      text = "Get 5 pigeon cages from behind Jerico's house in central East Ardougne.",
    },
    goBackUpLadder = {
      id = "goBackUpLadder",
      highlights = {
        { coords = { 2699, 3476, 0 }, kind = "object", name = "KR_LADDER_DIRECTIONAL" },
      },
      substeps = {
        { id = "goBackUpToRoof" },
        { id = "useVane1" },
        { id = "useVane2" },
        { id = "useVane3" },
      },
      text = "Go back up to the Seers' roof and fix the vane.",
    },
    goBackUpToRoof = {
      id = "goBackUpToRoof",
      highlights = {
        { coords = { 2715, 3472, 1 }, kind = "object", name = "FAVOUR_SEER_LADDER" },
      },
      text = "Go back up to the Seers' roof and fix the vane.",
    },
    goDownFromRoof = {
      id = "goDownFromRoof",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2715, 3472, 3 }, kind = "object", name = "FAVOUR_ROOF_TRAPDOOR" },
      },
      text = "Climb down from the roof.",
    },
    goDownLadderToPhantuwti = {
      id = "goDownLadderToPhantuwti",
      highlights = {
        { coords = { 2699, 3476, 1 }, kind = "object", name = "KR_LADDERTOP_DIRECTIONAL" },
      },
      text = "Return to Phantuwti.",
    },
    goDownLadderToSeers = {
      id = "goDownLadderToSeers",
      highlights = {
        { coords = { 2715, 3470, 1 }, kind = "object", name = "KR_LADDERTOP" },
      },
      text = "Repair the vane parts on the anvil in north Seers' Village.",
    },
    goDownToHammerspike = {
      id = "goDownToHammerspike",
      highlights = {
        { coords = { 3019, 3450, 0 }, kind = "object", name = "FAI_DWARF_TRAPDOOR_DOWN" },
      },
      text = "Go into the Dwarven Mine and talk to Hammerspike Stoutbeard in the west side.",
    },
    goDownToHammerspikeAgain = {
      id = "goDownToHammerspikeAgain",
      highlights = {
        { coords = { 3019, 3450, 0 }, kind = "object", name = "FAI_DWARF_TRAPDOOR_DOWN" },
      },
      text = "Return to the Dwarven Mine and talk to Hammerspike Stoutbeard in the west side.",
    },
    goDownToJohanhus = {
      id = "goDownToJohanhus",
      highlights = {
        { coords = { 3166, 3252, 0 }, kind = "object", name = "HAM_MULTI_TRAPDOOR" },
      },
      text = "Enter the H.A.M hideout west of Lumbridge and talk to Johanhus Ulsbrecht in there.",
    },
    goFromRoofToPhantuwti = {
      id = "goFromRoofToPhantuwti",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2715, 3472, 3 }, kind = "object", name = "FAVOUR_ROOF_TRAPDOOR" },
      },
      text = "Return to Phantuwti.",
    },
    goUpLadder = {
      id = "goUpLadder",
      highlights = {
        { coords = { 2699, 3476, 0 }, kind = "object", name = "KR_LADDER_DIRECTIONAL" },
      },
      text = "Go up the ladder nearby.",
    },
    goUpToRoof = {
      id = "goUpToRoof",
      highlights = {
        { coords = { 2715, 3472, 1 }, kind = "object", name = "FAVOUR_SEER_LADDER" },
      },
      text = "Go up to the roof.",
    },
    goUpToSanfew = {
      id = "goUpToSanfew",
      highlights = {
        { coords = { 2899, 3429, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Talk to Sanfew upstairs in the Taverley herblore store.",
    },
    killGangMembers = {
      id = "killGangMembers",
      highlights = {
        { coords = { 2968, 9811, 0 }, kind = "npc", name = "FAVOUR_GANGSTER_DWARF" },
        { kind = "npc", name = "FAVOUR_GANGSTER_DWARF_2" },
        { kind = "npc", name = "FAVOUR_GANGSTER_DWARF_3" },
      },
      text = "Kill 3 dwarf gang members until Hammerspike gives in. One dwarf gang member should appear after each kill.",
    },
    killSlagilith = {
      id = "killSlagilith",
      recommended = {
        { name = "Any pickaxe to kill Slagilith" },
      },
      highlights = {
        { coords = { 2617, 9837, 0 }, kind = "npc", name = "SLAGILITH" },
      },
      text = "Kill the Slagilith. They take reduced damage from anything other than a pickaxe.",
    },
    makeGuthixRest = {
      id = "makeGuthixRest",
      requires = {
        { id = 1980, name = "Empty cup" },
        { id = 4456, name = "Bowl of hot water" },
        { id = 249, name = "Guam leaf", quantity = 2 },
        { name = "Marrentill" },
        { name = "Harralander" },
      },
      substeps = {
        {
          requires = {
            { id = 4456, name = "Bowl of hot water" },
            { id = 1980, name = "Empty cup" },
          },
          text = "Use a bowl of hot water on an empty cup.",
        },
        {
          requires = {
            { id = 249, name = "Guam leaf", quantity = 2 },
            { id = 249, name = "Guam leaf" },
            { name = "Marrentill" },
            { name = "Harralander" },
            { id = 4460, name = "Cup of hot water" },
            { id = 4464, name = "Herb tea mix" },
          },
          text = "Use 2 guams, a marrentill and a harralander on the cup.",
        },
      },
      text = "Make Guthix rest by adding a harralander to a vial of water, then adding a marrentill.",
    },
    pickUpPot = {
      id = "pickUpPot",
      requires = {
        { id = 1931, name = "Pot" },
      },
      text = "Get a pot to put your lid on. There's one in the Barbarian Village helmet shop.",
    },
    readScroll = {
      id = "readScroll",
      requires = {
        { id = 4428, name = "Animate rock scroll" },
      },
      text = "Read the animate rock scroll.",
    },
    readScrollAgain = {
      id = "readScrollAgain",
      requires = {
        { id = 4428, name = "Animate rock scroll" },
      },
      text = "Read the animate rock scroll again.",
    },
    returnDownToJohnahus = {
      id = "returnDownToJohnahus",
      highlights = {
        { coords = { 3166, 3252, 0 }, kind = "object", name = "HAM_MULTI_TRAPDOOR" },
      },
      text = "Enter the H.A.M hideout west of Lumbridge and talk to Johanhus Ulsbrecht in there.",
    },
    returnToAggie = {
      id = "returnToAggie",
      dialog = { "Good news! Jimmy has been released!" },
      highlights = {
        { coords = { 3086, 3258, 0 }, kind = "npc", name = "AGGIE" },
      },
      text = "Return to Aggie in Draynor Village.",
    },
    returnToApothecary = {
      id = "returnToApothecary",
      dialog = { "Talk about One Small Favour." },
      highlights = {
        { coords = { 3196, 3404, 0 }, kind = "npc", name = "APOTHECARY" },
      },
      requires = {
        { id = 4436, name = "Airtight pot" },
      },
      text = "Return to the Apothecary in west Varrock.",
    },
    returnToArhein = {
      id = "returnToArhein",
      dialog = { "What did you want me to do again?", "I have the weather report for you." },
      highlights = {
        { coords = { 2804, 3432, 0 }, kind = "npc", name = "ARHEIN" },
      },
      requires = {
        { id = 4435, name = "Weather report" },
      },
      text = "Talk to Arhein in Catherby.",
    },
    returnToBleemadge = {
      id = "returnToBleemadge",
      dialog = { "Hey there, did you get your T.R.A.S.H?" },
      highlights = {
        { coords = { 2847, 3498, 0 }, kind = "tile" },
      },
      text = "Right-click talk to Captain Bleemadge on White Wolf Mountain.",
    },
    returnToBrian = {
      id = "returnToBrian",
      dialog = { "I've returned with good news." },
      highlights = {
        { coords = { 3027, 3249, 0 }, kind = "npc", name = "BRIAN" },
      },
      text = "Return to Brian in the Port Sarim axe shop.",
    },
    returnToCromperty = {
      id = "returnToCromperty",
      dialog = { "Chat.", "I have that iron oxide you asked for!" },
      highlights = {
        { coords = { 2684, 3323, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4427, name = "Iron oxide" },
      },
      text = "Return to Wizard Cromperty in north east Ardougne.",
    },
    returnToForester = {
      id = "returnToForester",
      dialog = { "Good news, I have your sharpened axe!" },
      highlights = {
        { coords = { 2861, 2942, 0 }, kind = "npc", name = "JUNGLEFORESTER_F" },
        { kind = "npc", name = "JUNGLEFORESTER_M" },
      },
      requires = {
        { id = 4444, name = "Sharpened axe" },
      },
      text = "Return to a Jungle Forester south of Shilo Village. CKR fairy ring or take cart from Brimhaven.",
    },
    returnToHammerspike = {
      id = "returnToHammerspike",
      highlights = {
        { coords = { 2968, 9811, 0 }, kind = "npc", name = "FAVOUR_HAMMERSPIKE_STOUTBEARD" },
      },
      substeps = {
        { id = "goDownToHammerspikeAgain" },
      },
      text = "Return to Hammerspike Stoutbeard in the west cavern of the Dwarven Mine.",
    },
    returnToHorvik = {
      id = "returnToHorvik",
      dialog = { "I have the tincture and the breathing salts." },
      highlights = {
        { coords = { 3229, 3437, 0 }, kind = "npc", name = "HORVIK_THE_ARMOURER" },
      },
      requires = {
        { name = "Pigeon cages", quantity = 5 },
        { id = 4442, name = "Breathing salts" },
        { id = 4416, name = "Herbal tincture" },
      },
      text = "Return to Horvik in the armour shop north east of the Varrock square.",
    },
    returnToJohnahus = {
      id = "returnToJohnahus",
      dialog = { "You're in luck, I've managed to swing that chicken deal for you." },
      highlights = {
        { coords = { 3171, 9619, 0 }, kind = "npc", name = "FAVOUR_JOHANHUS_ULSBRECHT" },
      },
      substeps = {
        { id = "returnDownToJohnahus" },
      },
      text = "Return to Johanhus Ulsbrecht in the south of the H.A.M hideout.",
    },
    returnToPhantuwti = {
      id = "returnToPhantuwti",
      dialog = {
        "I've released Petra, she should have returned.",
        "I'll run you through if you don't give me that weather report.",
        "Why can't you get a clear picture?",
      },
      highlights = {
        { coords = { 2702, 3473, 0 }, kind = "npc", name = "FAVOUR_PHANTUWTI_FARSIGHT" },
      },
      substeps = {
        { id = "returnToPhantuwti2" },
      },
      text = "Return to Phantuwti in the south west house of Seers' Village.",
    },
    returnToPhantuwti2 = {
      id = "returnToPhantuwti2",
      dialog = {
        "I'll run you through if you don't give me that weather report.",
        "Why can't you get a clear picture?",
        "Which special Seers tools do you mean?",
        "What do you mean, 'special combination of items'?",
      },
      highlights = {
        { coords = { 2702, 3473, 0 }, kind = "npc", name = "FAVOUR_PHANTUWTI_FARSIGHT" },
      },
      text = "Return to Phantuwti in the south west house of Seers' Village.",
    },
    returnToRantz = {
      id = "returnToRantz",
      dialog = { "Ok, I've helped that Gnome, he shouldn't bother you anymore." },
      highlights = {
        { coords = { 2631, 2975, 0 }, kind = "npc", name = "RANTZ" },
      },
      requires = {
        { id = 4425, name = "Stodgy mattress" },
      },
      text = "Return to Rantz in the Feldip Hills. AKS fairy ring or Feldip Hills Teleport.",
    },
    returnToSanfew = {
      id = "returnToSanfew",
      dialog = { "Hi there, the Gnome Pilot has agreed to take you to see the ogres!" },
      highlights = {
        { coords = { 2899, 3429, 1 }, kind = "npc", name = "SANFEW" },
      },
      substeps = {
        { id = "returnUpToSanfew" },
      },
      text = "Return to Sanfew upstairs in the Taverley herblore store.",
    },
    returnToSeth = {
      id = "returnToSeth",
      highlights = {
        { coords = { 3228, 3291, 0 }, kind = "npc", name = "FAVOUR_SETH_GROATS" },
      },
      requires = {
        { id = 4443, name = "Chicken cage", quantity = 5 },
      },
      text = "Return to Seth Groats in the farm north east of Lumbridge, across the river.",
    },
    returnToTassie = {
      id = "returnToTassie",
      highlights = {
        { coords = { 3085, 3409, 0 }, kind = "npc", name = "FAVOUR_TASSIE_SLIPCAST" },
      },
      text = "Return to Tassie Slipcast in the Barbarian Village pottery building.",
    },
    returnToTindel = {
      id = "returnToTindel",
      dialog = { "I have the mattress." },
      highlights = {
        { coords = { 2678, 3153, 0 }, kind = "npc", name = "TINDEL_MARCHANT" },
      },
      requires = {
        { id = 4426, name = "Comfy mattress" },
      },
      text = "Return to Tindel Marchant in Port Khazard.",
    },
    returnToYanni = {
      id = "returnToYanni",
      dialog = { "Here's the red mahogany you asked for." },
      highlights = {
        { coords = { 2836, 2983, 0 }, kind = "npc", name = "SHILOANTIQUES" },
      },
      requires = {
        { id = 4445, name = "Red mahogany log" },
      },
      text = "Return to Yanni Salika in Shilo Village.",
    },
    returnUpToSanfew = {
      id = "returnUpToSanfew",
      highlights = {
        { coords = { 2899, 3429, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Return to Sanfew upstairs in the Taverley herblore store.",
    },
    searchVane = {
      id = "searchVane",
      highlights = {
        { coords = { 2702, 3476, 3 }, kind = "object", name = "OSF_WEATHERVANE" },
      },
      substeps = {
        { id = "goUpLadder" },
        { id = "goUpToRoof" },
      },
      text = "Right-click search the weathervane on top of the Seers' building.",
    },
    searchVaneAgain = {
      id = "searchVaneAgain",
      highlights = {
        { coords = { 2702, 3476, 3 }, kind = "object", name = "OSF_WEATHERVANE" },
      },
      text = "Right-click search the weathervane on top of the Seers' building again.",
    },
    searchWall = {
      id = "searchWall",
      highlights = {
        { coords = { 2621, 9835, 0 }, kind = "object", name = "FAVOUR_LADY_IN_WALL" },
      },
      text = "Right-click search the sculpture in the wall in the north east corner of the cave.",
    },
    spinPotLid = {
      id = "spinPotLid",
      highlights = {
        { coords = { 3087, 3409, 0 }, kind = "object", name = "POTTERYWHEEL" },
      },
      requires = {
        { id = 1761, name = "Soft clay" },
      },
      text = "Spin the clay into a pot lid.",
    },
    standNextToSculpture = {
      id = "standNextToSculpture",
      highlights = {
        { coords = { 2616, 9835, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4428, name = "Animate rock scroll" },
      },
      substeps = {
        { id = "readScroll" },
      },
      text = "Use the animate rock scroll next to the sculpture in the north east cavern.",
    },
    talkToAggie = {
      id = "talkToAggie",
      dialog = {
        "Could I ask you about being a character witness?",
        "Let me guess, you're going to ask me to do you a favour?",
        "Oh, okay, I'll see if I can find Jimmy.",
      },
      highlights = {
        { coords = { 3086, 3258, 0 }, kind = "npc", name = "AGGIE" },
      },
      text = "Talk to Aggie in Draynor Village.",
    },
    talkToApoth = {
      id = "talkToApoth",
      dialog = {
        "Talk about One Small Favour.",
        "Oh, ok, I guess it's not that far to the Barbarian Village.",
        "I guess I can go to the Barbarian Village.",
      },
      highlights = {
        { coords = { 3196, 3404, 0 }, kind = "npc", name = "APOTHECARY" },
      },
      text = "Talk to the Apothecary in west Varrock.",
    },
    talkToArhein = {
      id = "talkToArhein",
      dialog = { "I need to talk T.R.A.S.H. to you.", "Yes, Ok, I'll do it!" },
      highlights = {
        { coords = { 2804, 3432, 0 }, kind = "npc", name = "ARHEIN" },
      },
      text = "Talk to Arhein in Catherby.",
    },
    talkToBleemadge = {
      id = "talkToBleemadge",
      dialog = { "I have a special tea here for you from Sanfew!" },
      highlights = {
        { coords = { 2847, 3498, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4423, name = "Guthix rest(3)" },
      },
      substeps = {
        { id = "talkToBleemadgeNoTea" },
      },
      text = "Right-click talk to Captain Bleemadge on White Wolf Mountain.",
    },
    talkToBleemadgeNoTea = {
      id = "talkToBleemadgeNoTea",
      dialog = { "How was that tea?", "Ok, I'll go and get you some T.R.A.S.H." },
      highlights = {
        { coords = { 2847, 3498, 0 }, kind = "tile" },
      },
      text = "Right-click talk to Captain Bleemadge on White Wolf Mountain.",
    },
    talkToBrian = {
      id = "talkToBrian",
      dialog = { "Do you sharpen axes?", "Look, can you sharpen this cursed axe or what?", "Ok, ok, I'll do it! I'll go and see Aggie." },
      highlights = {
        { coords = { 3027, 3249, 0 }, kind = "npc", name = "BRIAN" },
      },
      requires = {
        { id = 4415, name = "Blunt axe" },
      },
      text = "Talk to Brian in the Port Sarim axe shop.",
    },
    talkToCromperty = {
      id = "talkToCromperty",
      dialog = {
        "Chat.",
        "I need to talk to you about a girl stuck in some rock!",
        "Oh! Ok, one more 'small favour' isn't going to kill me...I hope!",
      },
      highlights = {
        { coords = { 2684, 3323, 0 }, kind = "tile" },
      },
      text = "Talk to Wizard Cromperty in north east Ardougne.",
    },
    talkToFred = {
      id = "talkToFred",
      dialog = { "I need to talk to you about Jimmy." },
      highlights = {
        { coords = { 3190, 3273, 0 }, kind = "npc", name = "FRED_THE_FARMER" },
      },
      text = "Talk to Fred the Farmer north of Lumbridge.",
    },
    talkToGnormadium = {
      id = "talkToGnormadium",
      dialog = { "Rantz said I should help you finish this project.", "Yes, I'll take a look at them." },
      highlights = {
        { coords = { 2542, 2968, 0 }, kind = "npc", name = "GNORMADIUM_AVLAFRIM_TALK" },
      },
      text = "Talk to Gnormadium Avlafrim west of Rantz.",
    },
    talkToGnormadiumAgain = {
      id = "talkToGnormadiumAgain",
      dialog = { "I've fixed all the lights!" },
      highlights = {
        { coords = { 2542, 2968, 0 }, kind = "npc", name = "GNORMADIUM_AVLAFRIM_TALK" },
      },
      text = "Talk to Gnormadium Avlafrim again.",
    },
    talkToHammerspike = {
      id = "talkToHammerspike",
      dialog = { "Have you always been a gangster?", "Ok, another favour...I think I can manage that." },
      highlights = {
        { coords = { 2968, 9811, 0 }, kind = "npc", name = "FAVOUR_HAMMERSPIKE_STOUTBEARD" },
      },
      substeps = {
        { id = "goDownToHammerspike" },
      },
      text = "Talk to Hammerspike Stoutbeard in the west cavern of the Dwarven Mine.",
    },
    talkToHammerspikeFinal = {
      id = "talkToHammerspikeFinal",
      highlights = {
        { coords = { 2968, 9811, 0 }, kind = "npc", name = "FAVOUR_HAMMERSPIKE_STOUTBEARD" },
      },
      text = "Return to Hammerspike Stoutbeard in the west cavern of the Dwarven Mine after killing his dwarf gang members.",
    },
    talkToHorvik = {
      id = "talkToHorvik",
      dialog = { "Hi, I need to talk to you about chicken cages!", "Ok, I guess one good turn deserves another." },
      highlights = {
        { coords = { 3229, 3437, 0 }, kind = "npc", name = "HORVIK_THE_ARMOURER" },
      },
      requires = {
        { id = 2353, name = "Steel bar", quantity = 3 },
      },
      text = "Talk to Horvik in the armour shop north east of the Varrock square.",
    },
    talkToHorvikFinal = {
      id = "talkToHorvikFinal",
      dialog = { "I have the five pigeon cages you asked for!" },
      highlights = {
        { coords = { 3229, 3437, 0 }, kind = "npc", name = "HORVIK_THE_ARMOURER" },
      },
      requires = {
        { name = "Pigeon cages", quantity = 5 },
      },
      text = "Talk to Horvik once more in the armour shop north east of the Varrock square.",
    },
    talkToJohanhus = {
      id = "talkToJohanhus",
      dialog = {
        "I'm looking for Jimmy the Chisel.",
        "And I suppose you need me to do you a favour?",
        "Ok, Jimmy has to be worth more than a few scrawny chickens!",
      },
      highlights = {
        { coords = { 3171, 9619, 0 }, kind = "npc", name = "FAVOUR_JOHANHUS_ULSBRECHT" },
      },
      substeps = {
        { id = "goDownToJohanhus" },
      },
      text = "Talk to Johanhus Ulsbrecht in the south of the H.A.M hideout.",
    },
    talkToJungleForester = {
      id = "talkToJungleForester",
      dialog = { "I need to talk to you about red mahogany.", "Okay, I'll take your axe to get it sharpened." },
      highlights = {
        { coords = { 2861, 2942, 0 }, kind = "npc", name = "JUNGLEFORESTER_F" },
        { kind = "npc", name = "JUNGLEFORESTER_M" },
      },
      text = "Talk to a Jungle Forester south of Shilo Village.",
    },
    talkToPetra = {
      id = "talkToPetra",
      highlights = {
        { coords = { 2617, 9837, 0 }, kind = "npc", name = "FAVOUR_PETRA" },
      },
      text = "Talk to Petra Fiyed.",
    },
    talkToPhantuwti = {
      id = "talkToPhantuwti",
      dialog = { "Hi, can you give me a weather forecast?", "What can I do to help?", "Yes, Ok, I'll do it." },
      highlights = {
        { coords = { 2702, 3473, 0 }, kind = "npc", name = "FAVOUR_PHANTUWTI_FARSIGHT" },
      },
      text = "Talk to Phantuwti in the south west house of Seers' Village.",
    },
    talkToRantz = {
      id = "talkToRantz",
      dialog = { "I need to talk to you about a mattress.", "Ok, I'll see what I can do." },
      highlights = {
        { coords = { 2631, 2969, 0 }, kind = "npc", name = "RANTZ" },
      },
      text = "Talk to Rantz in the Feldip Hills. AKS fairy ring or Feldip Hills Teleport.",
    },
    talkToSanfew = {
      id = "talkToSanfew",
      dialog = { "Do you accept dwarves?", "A dwarf I know wants to become an initiate.", "Yep, it's a deal." },
      highlights = {
        { coords = { 2899, 3429, 1 }, kind = "npc", name = "SANFEW" },
      },
      substeps = {
        { id = "goUpToSanfew" },
      },
      text = "Talk to Sanfew upstairs in the Taverley herblore store.",
    },
    talkToSeth = {
      id = "talkToSeth",
      dialog = { "Oh, ok! I guess it's not that much further to Varrock!" },
      highlights = {
        { coords = { 3228, 3291, 0 }, kind = "npc", name = "FAVOUR_SETH_GROATS" },
      },
      text = "Talk to Seth Groats in the farm north east of Lumbridge, across the river.",
    },
    talkToTassie = {
      id = "talkToTassie",
      dialog = { "Ok, I'll deal with Hammerspike!" },
      highlights = {
        { coords = { 3085, 3409, 0 }, kind = "npc", name = "FAVOUR_TASSIE_SLIPCAST" },
      },
      text = "Talk to Tassie Slipcast in the Barbarian Village pottery building.",
    },
    talkToTindel = {
      id = "talkToTindel",
      dialog = { "Wizard Cromperty sent me to get some iron oxide.", "Ask about iron oxide.", "Okay, I'll do it!" },
      highlights = {
        { coords = { 2678, 3153, 0 }, kind = "npc", name = "TINDEL_MARCHANT" },
      },
      text = "Talk to Tindel Marchant in Port Khazard.",
    },
    talkToYanni = {
      id = "talkToYanni",
      dialog = { "Is there anything else interesting to do around here?", "Yes." },
      highlights = {
        { coords = { 2836, 2983, 0 }, kind = "npc", name = "SHILOANTIQUES" },
      },
      text = "Talk to Yanni Salika in Shilo Village. CKR fairy ring or take cart from Brimhaven.",
    },
    useHammerOnVane = {
      id = "useHammerOnVane",
      highlights = {
        { coords = { 2702, 3476, 3 }, kind = "object", name = "OSF_WEATHERVANE" },
        { id = 2347, kind = "item" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
      },
      text = "Use a hammer on the weathervane.",
    },
    usePotLidOnPot = {
      id = "usePotLidOnPot",
      requires = {
        { id = 1931, name = "Pot" },
        { id = 4440, name = "Pot lid" },
      },
      text = "Use the pot lid on a pot.",
    },
    useVane1 = {
      id = "useVane1",
      highlights = {
        { coords = { 2702, 3476, 3 }, kind = "object", name = "OSF_WEATHERVANE" },
      },
      requires = {
        { id = 4432, name = "Ornament" },
      },
      text = "Use the ornament on the weathervane.",
    },
    useVane123OnAnvil = {
      id = "useVane123OnAnvil",
      highlights = {
        { coords = { 2712, 3495, 0 }, kind = "object", name = "ANVIL" },
      },
      requires = {
        { name = "Broken vane part" },
        { name = "Broken vane part" },
        { name = "Broken vane part" },
        { id = 2347, name = "Hammer" },
        { id = 2353, name = "Steel bar" },
        { id = 2351, name = "Iron bar" },
        { id = 2349, name = "Bronze bar" },
      },
      substeps = {
        { id = "goDownFromRoof" },
        { id = "goDownLadderToSeers" },
        { id = "useVane1OnAnvil" },
        { id = "useVane2OnAnvil" },
        { id = "useVane3OnAnvil" },
        { id = "useVane12OnAnvil" },
        { id = "useVane13OnAnvil" },
        { id = "useVane23OnAnvil" },
      },
      text = "Repair the vane parts on an anvil. You can find one in the north of Seers' Village.",
    },
    useVane12OnAnvil = {
      id = "useVane12OnAnvil",
      highlights = {
        { coords = { 2712, 3495, 0 }, kind = "object", name = "ANVIL" },
      },
      requires = {
        { name = "Broken vane part" },
        { name = "Broken vane part" },
        { id = 2347, name = "Hammer" },
        { id = 2353, name = "Steel bar" },
        { id = 2349, name = "Bronze bar" },
      },
      text = "Repair the vane parts on an anvil. You can find one in the north of Seers' Village.",
    },
    useVane13OnAnvil = {
      id = "useVane13OnAnvil",
      highlights = {
        { coords = { 2712, 3495, 0 }, kind = "object", name = "ANVIL" },
      },
      requires = {
        { name = "Broken vane part" },
        { name = "Broken vane part" },
        { id = 2347, name = "Hammer" },
        { id = 2351, name = "Iron bar" },
        { id = 2349, name = "Bronze bar" },
      },
      text = "Repair the vane parts on an anvil. You can find one in the north of Seers' Village.",
    },
    useVane1OnAnvil = {
      id = "useVane1OnAnvil",
      highlights = {
        { coords = { 2712, 3495, 0 }, kind = "object", name = "ANVIL" },
      },
      requires = {
        { name = "Broken vane part" },
        { id = 2347, name = "Hammer" },
        { id = 2353, name = "Steel bar" },
      },
      text = "Repair the vane parts on an anvil. You can find one in the north of Seers' Village.",
    },
    useVane2 = {
      id = "useVane2",
      highlights = {
        { coords = { 2702, 3476, 3 }, kind = "object", name = "OSF_WEATHERVANE" },
      },
      requires = {
        { id = 4430, name = "Directionals" },
      },
      text = "Use the directionals on the weathervane.",
    },
    useVane23OnAnvil = {
      id = "useVane23OnAnvil",
      highlights = {
        { coords = { 2712, 3495, 0 }, kind = "object", name = "ANVIL" },
      },
      requires = {
        { name = "Broken vane part" },
        { name = "Broken vane part" },
        { id = 2347, name = "Hammer" },
        { id = 2351, name = "Iron bar" },
        { id = 2349, name = "Bronze bar" },
      },
      text = "Repair the vane parts on an anvil. You can find one in the north of Seers' Village.",
    },
    useVane2OnAnvil = {
      id = "useVane2OnAnvil",
      highlights = {
        { coords = { 2712, 3495, 0 }, kind = "object", name = "ANVIL" },
      },
      requires = {
        { name = "Broken vane part" },
        { id = 2347, name = "Hammer" },
        { id = 2349, name = "Bronze bar" },
      },
      text = "Repair the vane parts on an anvil. You can find one in the north of Seers' Village.",
    },
    useVane3 = {
      id = "useVane3",
      highlights = {
        { coords = { 2702, 3476, 3 }, kind = "object", name = "OSF_WEATHERVANE" },
      },
      requires = {
        { id = 4434, name = "Weathervane pillar" },
      },
      text = "Use the weathervane pillar on the weathervane.",
    },
    useVane3OnAnvil = {
      id = "useVane3OnAnvil",
      highlights = {
        { coords = { 2712, 3495, 0 }, kind = "object", name = "ANVIL" },
      },
      requires = {
        { name = "Broken vane part" },
        { id = 2347, name = "Hammer" },
        { id = 2351, name = "Iron bar" },
      },
      text = "Repair the vane parts on an anvil. You can find one in the north of Seers' Village.",
    },
  },
  steps = {
    { id = "talkToYanni", trackerValue = 0 },
    { id = "talkToJungleForester", trackerValue = 5 },
    { id = "talkToBrian", trackerValue = 10 },
    { id = "talkToBrian", trackerValue = 15 },
    { id = "talkToAggie", trackerValue = 20 },
    {
      rules = {
        {
          id = "talkToJohanhus",
          when = {
            { box = { 3140, 9600, 3190, 9655, 0 } },
          },
        },
        { id = "goDownToJohanhus", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "talkToJohanhus",
          when = {
            { box = { 3140, 9600, 3190, 9655, 0 } },
          },
        },
        { id = "goDownToJohanhus", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToJohanhus",
          when = {
            { box = { 3140, 9600, 3190, 9655, 0 } },
          },
        },
        { id = "goDownToJohanhus", when = {} },
      },
      trackerValue = 35,
    },
    {
      rules = {
        {
          id = "talkToJohanhus",
          when = {
            { box = { 3140, 9600, 3190, 9655, 0 } },
          },
        },
        { id = "goDownToJohanhus", when = {} },
      },
      trackerValue = 40,
    },
    { id = "talkToFred", trackerValue = 45 },
    { id = "talkToSeth", trackerValue = 50 },
    { id = "talkToHorvik", trackerValue = 55 },
    { id = "talkToApoth", trackerValue = 60 },
    { id = "talkToApoth", trackerValue = 62 },
    { id = "talkToApoth", trackerValue = 63 },
    { id = "talkToTassie", trackerValue = 65 },
    {
      rules = {
        {
          id = "talkToHammerspike",
          when = {
            { box = { 2960, 9696, 3062, 9854, 0 } },
          },
        },
        { id = "goDownToHammerspike", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "talkToSanfew",
          when = {
            { box = { 2893, 3423, 2903, 3433, 1 } },
          },
        },
        { id = "goUpToSanfew", when = {} },
      },
      trackerValue = 75,
    },
    {
      rules = {
        {
          id = "talkToBleemadge",
          when = {
            { has = 4423 },
          },
        },
        {
          requires = {
            { id = 249, name = "Guam leaf", quantity = 2 },
            { id = 249, name = "Guam leaf" },
            { name = "Marrentill" },
            { name = "Harralander" },
            { id = 4460, name = "Cup of hot water" },
            { id = 4464, name = "Herb tea mix" },
          },
          text = "Use 2 guams, a marrentill and a harralander on the cup.",
          when = {
            {
              any = {
                { has = { 4464, 4466, 4468 } },
                { has = 4460 },
              },
            },
          },
        },
        {
          requires = {
            { id = 4456, name = "Bowl of hot water" },
            { id = 1980, name = "Empty cup" },
          },
          text = "Use a bowl of hot water on an empty cup.",
          when = {},
        },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "talkToBleemadge",
          when = {
            { has = 4423 },
          },
        },
        {
          requires = {
            { id = 249, name = "Guam leaf", quantity = 2 },
            { id = 249, name = "Guam leaf" },
            { name = "Marrentill" },
            { name = "Harralander" },
            { id = 4460, name = "Cup of hot water" },
            { id = 4464, name = "Herb tea mix" },
          },
          text = "Use 2 guams, a marrentill and a harralander on the cup.",
          when = {
            {
              any = {
                { has = { 4464, 4466, 4468 } },
                { has = 4460 },
              },
            },
          },
        },
        {
          requires = {
            { id = 4456, name = "Bowl of hot water" },
            { id = 1980, name = "Empty cup" },
          },
          text = "Use a bowl of hot water on an empty cup.",
          when = {},
        },
      },
      trackerValue = 81,
    },
    {
      rules = {
        {
          id = "talkToBleemadge",
          when = {
            { has = 4423 },
          },
        },
        {
          requires = {
            { id = 249, name = "Guam leaf", quantity = 2 },
            { id = 249, name = "Guam leaf" },
            { name = "Marrentill" },
            { name = "Harralander" },
            { id = 4460, name = "Cup of hot water" },
            { id = 4464, name = "Herb tea mix" },
          },
          text = "Use 2 guams, a marrentill and a harralander on the cup.",
          when = {
            {
              any = {
                { has = { 4464, 4466, 4468 } },
                { has = 4460 },
              },
            },
          },
        },
        {
          requires = {
            { id = 4456, name = "Bowl of hot water" },
            { id = 1980, name = "Empty cup" },
          },
          text = "Use a bowl of hot water on an empty cup.",
          when = {},
        },
      },
      trackerValue = 82,
    },
    {
      rules = {
        {
          id = "talkToBleemadge",
          when = {
            { has = 4423 },
          },
        },
        {
          requires = {
            { id = 249, name = "Guam leaf", quantity = 2 },
            { id = 249, name = "Guam leaf" },
            { name = "Marrentill" },
            { name = "Harralander" },
            { id = 4460, name = "Cup of hot water" },
            { id = 4464, name = "Herb tea mix" },
          },
          text = "Use 2 guams, a marrentill and a harralander on the cup.",
          when = {
            {
              any = {
                { has = { 4464, 4466, 4468 } },
                { has = 4460 },
              },
            },
          },
        },
        {
          requires = {
            { id = 4456, name = "Bowl of hot water" },
            { id = 1980, name = "Empty cup" },
          },
          text = "Use a bowl of hot water on an empty cup.",
          when = {},
        },
      },
      trackerValue = 83,
    },
    {
      rules = {
        {
          id = "talkToBleemadge",
          when = {
            { has = 4423 },
          },
        },
        {
          requires = {
            { id = 249, name = "Guam leaf", quantity = 2 },
            { id = 249, name = "Guam leaf" },
            { name = "Marrentill" },
            { name = "Harralander" },
            { id = 4460, name = "Cup of hot water" },
            { id = 4464, name = "Herb tea mix" },
          },
          text = "Use 2 guams, a marrentill and a harralander on the cup.",
          when = {
            {
              any = {
                { has = { 4464, 4466, 4468 } },
                { has = 4460 },
              },
            },
          },
        },
        {
          requires = {
            { id = 4456, name = "Bowl of hot water" },
            { id = 1980, name = "Empty cup" },
          },
          text = "Use a bowl of hot water on an empty cup.",
          when = {},
        },
      },
      trackerValue = 84,
    },
    { id = "talkToBleemadgeNoTea", trackerValue = 86 },
    { id = "talkToArhein", trackerValue = 88 },
    { id = "talkToPhantuwti", trackerValue = 90 },
    {
      rules = {
        {
          id = "searchWall",
          when = {
            { box = { 2560, 9792, 2623, 9855, 0 } },
          },
        },
        { id = "enterGoblinCave", when = {} },
      },
      trackerValue = 95,
    },
    { id = "talkToCromperty", trackerValue = 100 },
    { id = "talkToTindel", trackerValue = 105 },
    { id = "talkToRantz", trackerValue = 110 },
    { id = "talkToGnormadium", trackerValue = 115 },
    {
      rules = {
        {
          id = "talkToGnormadiumAgain",
          when = {
            { eq = 255, varbit = "FIXEDLANDINGLIGHTS" },
          },
        },
        {
          highlights = {
            { coords = { 2545, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_SAPPHIRE_1" },
            { id = 1607, kind = "item" },
          },
          requires = {
            { id = 1607, name = "Sapphire" },
          },
          text = "Put a sapphire into the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT2_FIXED" },
                { eq = 1, varbit = "OPALLIGHT2_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT2_TAKEN" },
                { has = 1607 },
              },
            },
          },
        },
        {
          id = "cutSaph",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT2_FIXED" },
                { eq = 1, varbit = "OPALLIGHT2_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT2_TAKEN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2545, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_SAPPHIRE_1" },
          },
          text = "Take a sapphire from the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT2_FIXED" },
                { eq = 1, varbit = "OPALLIGHT2_FIXED" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2548, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_OPAL_1" },
            { id = 1609, kind = "item" },
          },
          requires = {
            { id = 1609, name = "Opal" },
          },
          text = "Put an opal into the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT2_FIXED" },
                { eq = 1, varbit = "OPALLIGHT2_TAKEN" },
                { has = 1609 },
              },
            },
          },
        },
        {
          id = "cutOpal",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT2_FIXED" },
                { eq = 1, varbit = "OPALLIGHT2_TAKEN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2548, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_OPAL_1" },
          },
          text = "Take an opal from the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT2_FIXED" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2551, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_REDTOPAZ_1" },
            { id = 1613, kind = "item" },
          },
          requires = {
            { id = 1613, name = "Red topaz" },
          },
          text = "Put a red topaz into the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT2_TAKEN" },
                { has = 1613 },
              },
            },
          },
        },
        {
          id = "cutTopaz",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT2_TAKEN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2551, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_REDTOPAZ_1" },
          },
          text = "Take a red topaz from the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_FIXED" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2554, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_JADE_1" },
            { id = 1611, kind = "item" },
          },
          requires = {
            { id = 1611, name = "Jade" },
          },
          text = "Put a jade into the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_TAKEN" },
                { has = 1611 },
              },
            },
          },
        },
        {
          id = "cutJade",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
                { eq = 1, varbit = "JADELIGHT2_TAKEN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2554, 2969, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_JADE_1" },
          },
          text = "Take a jade from the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_FIXED" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2545, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_SAPPHIRE_1" },
            { id = 1607, kind = "item" },
          },
          requires = {
            { id = 1607, name = "Sapphire" },
          },
          text = "Put a sapphire into the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_TAKEN" },
                { has = 1607 },
              },
            },
          },
        },
        {
          id = "cutSaph",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
                { eq = 1, varbit = "SAPPHIRELIGHT1_TAKEN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2545, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_SAPPHIRE_1" },
          },
          text = "Take a sapphire from the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_FIXED" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2548, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_OPAL_1" },
            { id = 1609, kind = "item" },
          },
          requires = {
            { id = 1609, name = "Opal" },
          },
          text = "Put an opal into the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_TAKEN" },
                { has = 1609 },
              },
            },
          },
        },
        {
          id = "cutOpal",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
                { eq = 1, varbit = "OPALLIGHT1_TAKEN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2548, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_OPAL_1" },
          },
          text = "Take an opal from the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_FIXED" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2551, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_REDTOPAZ_1" },
            { id = 1613, kind = "item" },
          },
          requires = {
            { id = 1613, name = "Red topaz" },
          },
          text = "Put a red topaz into the landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_TAKEN" },
                { has = 1613 },
              },
            },
          },
        },
        {
          id = "cutTopaz",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_FIXED" },
                { eq = 1, varbit = "TOPAZLIGHT1_TAKEN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2551, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_REDTOPAZ_1" },
          },
          text = "Take a red topaz from the landing light.",
          when = {
            { eq = 1, varbit = "JADELIGHT1_FIXED" },
          },
        },
        {
          highlights = {
            { coords = { 2554, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_JADE_1" },
            { id = 1611, kind = "item" },
          },
          requires = {
            { id = 1611, name = "Jade" },
          },
          text = "Put a jade into the north east landing light.",
          when = {
            {
              all = {
                { eq = 1, varbit = "JADELIGHT1_TAKEN" },
                { has = 1611 },
              },
            },
          },
        },
        {
          id = "cutJade",
          when = {
            { eq = 1, varbit = "JADELIGHT1_TAKEN" },
          },
        },
        {
          highlights = {
            { coords = { 2554, 2974, 0 }, kind = "object", name = "OSF_MULTI_LANDINGLIGHT_JADE_1" },
          },
          text = "Take a jade from the north east landing light.",
          when = {},
        },
      },
      trackerValue = 120,
    },
    { id = "talkToGnormadiumAgain", trackerValue = 125 },
    { id = "returnToRantz", trackerValue = 130 },
    { id = "returnToTindel", trackerValue = 135 },
    { id = "returnToCromperty", trackerValue = 140 },
    {
      rules = {
        {
          id = "killSlagilith",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "readScroll",
          when = {
            { box = { 2616, 9835, 2619, 9835, 0 } },
          },
        },
        {
          id = "standNextToSculpture",
          when = {
            { box = { 2560, 9792, 2623, 9855, 0 } },
          },
        },
        {
          id = "enterGoblinCaveAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getPigeonCages", when = {} },
      },
      trackerValue = 145,
    },
    {
      rules = {
        {
          id = "killSlagilith",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "readScroll",
          when = {
            { box = { 2616, 9835, 2619, 9835, 0 } },
          },
        },
        {
          id = "standNextToSculpture",
          when = {
            { box = { 2560, 9792, 2623, 9855, 0 } },
          },
        },
        {
          id = "enterGoblinCaveAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getPigeonCages", when = {} },
      },
      trackerValue = 150,
    },
    {
      rules = {
        {
          id = "talkToPetra",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "readScrollAgain",
          when = {
            { box = { 2616, 9835, 2619, 9835, 0 } },
          },
        },
        {
          id = "standNextToSculpture",
          when = {
            { box = { 2560, 9792, 2623, 9855, 0 } },
          },
        },
        {
          id = "enterGoblinCaveAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getPigeonCages", when = {} },
      },
      trackerValue = 152,
    },
    {
      rules = {
        {
          id = "talkToPetra",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "readScrollAgain",
          when = {
            { box = { 2616, 9835, 2619, 9835, 0 } },
          },
        },
        {
          id = "standNextToSculpture",
          when = {
            { box = { 2560, 9792, 2623, 9855, 0 } },
          },
        },
        {
          id = "enterGoblinCaveAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getPigeonCages", when = {} },
      },
      trackerValue = 155,
    },
    { id = "returnToPhantuwti", trackerValue = 160 },
    { id = "returnToPhantuwti2", trackerValue = 165 },
    { id = "returnToPhantuwti2", trackerValue = 170 },
    {
      rules = {
        {
          id = "searchVane",
          when = {
            { box = { 2695, 3469, 2716, 3476, 3 } },
          },
        },
        {
          id = "goUpToRoof",
          when = {
            { box = { 2698, 3468, 2717, 3476, 1 } },
          },
        },
        { id = "goUpLadder", when = {} },
      },
      trackerValue = 175,
    },
    {
      rules = {
        {
          id = "useHammerOnVane",
          when = {
            { box = { 2695, 3469, 2716, 3476, 3 } },
          },
        },
        {
          id = "goUpToRoof",
          when = {
            { box = { 2698, 3468, 2717, 3476, 1 } },
          },
        },
        { id = "goUpLadder", when = {} },
      },
      trackerValue = 176,
    },
    {
      rules = {
        {
          id = "searchVaneAgain",
          when = {
            { box = { 2695, 3469, 2716, 3476, 3 } },
          },
        },
        {
          id = "goUpToRoof",
          when = {
            { box = { 2698, 3468, 2717, 3476, 1 } },
          },
        },
        { id = "goUpLadder", when = {} },
      },
      trackerValue = 177,
    },
    {
      rules = {
        {
          id = "useVane3",
          when = {
            {
              all = {
                { eq = 1, varbit = "ORNAMENTFIXED" },
                { eq = 1, varbit = "DIRECTIONALSFIXED" },
                { has = 4434 },
                { box = { 2695, 3469, 2716, 3476, 3 } },
              },
            },
          },
        },
        {
          id = "useVane2",
          when = {
            {
              all = {
                { eq = 1, varbit = "ORNAMENTFIXED" },
                { has = 4430 },
                { box = { 2695, 3469, 2716, 3476, 3 } },
              },
            },
          },
        },
        {
          id = "useVane1",
          when = {
            {
              all = {
                { has = 4432 },
                { box = { 2695, 3469, 2716, 3476, 3 } },
              },
            },
          },
        },
        {
          id = "goDownFromRoof",
          when = {
            { box = { 2695, 3469, 2716, 3476, 3 } },
          },
        },
        {
          id = "goBackUpToRoof",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "DIRECTIONALSFIXED" },
                    { has = 4430 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "ORNAMENTFIXED" },
                    { has = 4432 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "ROTATINGPILLARFIXED" },
                    { has = 4434 },
                  },
                },
                { box = { 2698, 3468, 2717, 3476, 1 } },
              },
            },
          },
        },
        {
          id = "goDownLadderToSeers",
          when = {
            { box = { 2698, 3468, 2717, 3476, 1 } },
          },
        },
        {
          id = "goBackUpLadder",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "DIRECTIONALSFIXED" },
                    { has = 4430 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "ORNAMENTFIXED" },
                    { has = 4432 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "ROTATINGPILLARFIXED" },
                    { has = 4434 },
                  },
                },
              },
            },
          },
        },
        {
          id = "useVane3OnAnvil",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "DIRECTIONALSFIXED" },
                    { has = 4430 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "ORNAMENTFIXED" },
                    { has = 4432 },
                  },
                },
              },
            },
          },
        },
        {
          id = "useVane1OnAnvil",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "ORNAMENTFIXED" },
                    { has = 4432 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "ROTATINGPILLARFIXED" },
                    { has = 4434 },
                  },
                },
              },
            },
          },
        },
        {
          id = "useVane2OnAnvil",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "DIRECTIONALSFIXED" },
                    { has = 4430 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "ROTATINGPILLARFIXED" },
                    { has = 4434 },
                  },
                },
              },
            },
          },
        },
        {
          id = "useVane13OnAnvil",
          when = {
            {
              any = {
                { eq = 1, varbit = "ORNAMENTFIXED" },
                { has = 4432 },
              },
            },
          },
        },
        {
          id = "useVane12OnAnvil",
          when = {
            {
              any = {
                { eq = 1, varbit = "ROTATINGPILLARFIXED" },
                { has = 4434 },
              },
            },
          },
        },
        {
          id = "useVane23OnAnvil",
          when = {
            {
              any = {
                { eq = 1, varbit = "DIRECTIONALSFIXED" },
                { has = 4430 },
              },
            },
          },
        },
        { id = "useVane123OnAnvil", when = {} },
      },
      trackerValue = 180,
    },
    {
      rules = {
        {
          id = "goDownLadderToPhantuwti",
          when = {
            { box = { 2698, 3468, 2717, 3476, 1 } },
          },
        },
        {
          id = "goFromRoofToPhantuwti",
          when = {
            { box = { 2695, 3469, 2716, 3476, 3 } },
          },
        },
        { id = "finishWithPhantuwti", when = {} },
      },
      trackerValue = 185,
    },
    { id = "returnToArhein", trackerValue = 190 },
    { id = "returnToBleemadge", trackerValue = 195 },
    {
      rules = {
        {
          id = "returnToSanfew",
          when = {
            { box = { 2893, 3423, 2903, 3433, 1 } },
          },
        },
        { id = "returnUpToSanfew", when = {} },
      },
      trackerValue = 200,
    },
    {
      rules = {
        {
          id = "returnToHammerspike",
          when = {
            { box = { 2960, 9696, 3062, 9854, 0 } },
          },
        },
        { id = "goDownToHammerspikeAgain", when = {} },
      },
      trackerValue = 205,
    },
    {
      rules = {
        {
          id = "killGangMembers",
          when = {
            { box = { 2960, 9696, 3062, 9854, 0 } },
          },
        },
        { id = "goDownToHammerspikeAgain", when = {} },
      },
      trackerValue = 210,
    },
    {
      rules = {
        {
          id = "killGangMembers",
          when = {
            { box = { 2960, 9696, 3062, 9854, 0 } },
          },
        },
        { id = "goDownToHammerspikeAgain", when = {} },
      },
      trackerValue = 215,
    },
    {
      rules = {
        {
          id = "killGangMembers",
          when = {
            { box = { 2960, 9696, 3062, 9854, 0 } },
          },
        },
        { id = "goDownToHammerspikeAgain", when = {} },
      },
      trackerValue = 220,
    },
    {
      rules = {
        {
          id = "talkToHammerspikeFinal",
          when = {
            { box = { 2960, 9696, 3062, 9854, 0 } },
          },
        },
        { id = "goDownToHammerspikeAgain", when = {} },
      },
      trackerValue = 225,
    },
    { id = "returnToTassie", trackerValue = 230 },
    {
      rules = {
        {
          id = "returnToApothecary",
          when = {
            { has = 4436 },
          },
        },
        {
          id = "usePotLidOnPot",
          when = {
            {
              all = {
                { has = 4440 },
                { has = 1931 },
              },
            },
          },
        },
        {
          id = "pickUpPot",
          when = {
            { has = 4440 },
          },
        },
        {
          id = "firePotLid",
          when = {
            { has = 4438 },
          },
        },
        { id = "spinPotLid", when = {} },
      },
      trackerValue = 235,
    },
    { id = "returnToHorvik", trackerValue = 240 },
    { id = "talkToHorvikFinal", trackerValue = 245 },
    { id = "returnToSeth", trackerValue = 250 },
    {
      rules = {
        {
          id = "returnToJohnahus",
          when = {
            { box = { 3140, 9600, 3190, 9655, 0 } },
          },
        },
        { id = "returnDownToJohnahus", when = {} },
      },
      trackerValue = 255,
    },
    { id = "returnToAggie", trackerValue = 260 },
    { id = "returnToBrian", trackerValue = 265 },
    { id = "returnToForester", trackerValue = 270 },
    { id = "returnToYanni", trackerValue = 275 },
  },
  spec = "1.0",
}
