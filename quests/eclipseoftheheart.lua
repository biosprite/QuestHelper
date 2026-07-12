return {
  id = "eclipseoftheheart",
  title = "Eclipse of the Heart",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Agility", level = 65, text = "65 Agility" },
      { skill = "Necromancy", level = 90, text = "90 Necromancy" }
    },
    quests = {
      { title = "Pharaoh's Folly" }
    }
  },
  itemsRequired = {
    { name = "A cat or kitten" },
    { oneOf = { { id = 4677, name = "catspeak amulet" }, { id = 20064, name = "cramulet" } }, name = "A catspeak amulet or cramulet" },
    { oneOf = { { id = 4021, name = "monkeyspeak amulet" }, { id = 20064, name = "cramulet" } }, name = "A monkeyspeak amulet or cramulet" },
    { name = "Ink and candles for two level 90 Necromancy rituals" }
  },
  recommended = {
    items = {
      { name = "Food and combat equipment" },
      { name = "Bandit Camp lodestone activated" },
      {
        name = "Ring of duelling for teleports to Het's Oasis or wicked hood for teleports to fire altar"
      },
      { id = 55676,
        name = "Underworld Grimoire 2 or better, or runes for the Ungael Teleport necromancy incantation"
      },
      { name = "Coins for the magic carpet" },
      { name = "Pollnivneach Teleport scrolls" },
      { id = 27094, name = "Desert amulet 2 or better for teleports to Nardah" }
    }
  },
  enemies = {
    { name = "Amascut, the Devourer (level 5,000)" },
    { name = "Human akh" },
    { name = "Feline akh" },
    { name = "Salawa akh" },
    { name = "Imperial warrior" },
    { name = "Imperial ranger" },
    { name = "Imperial mage akh" },
    { name = "Mizaru" },
    { name = "Iwazaru" },
    { name = "Kikazaru" },
    { name = "Lesser demon × 6" }
  },
  rewards = {
    other = {
      "Sun-touched lamp (yields 250,000 experience; requires level 85)",
      "Moon-touched lamp (yields 250,000 experience; requires level 85)",
      "Life-touched lamp (yields 250,000 experience; requires level 85)",
      "Death-touched lamp (yields 250,000 experience; requires level 85)",
      "Access to Amascut, the Devourer boss fight",
      "You may also replay the version of the fight from the quest by speaking with Icthlarin in the Imperial District afterwards.",
      "Title [Name], Chosen of Tumeken",
      "Amascut's Eye skybox",
      "Desert outfit for the Lorehound pet",
      "Improved experience from divine carpet dust",
      "Access to the fourth room in the Sunken Pyramid (can be purchased from any Slayer Master for 3,000 slayer points)",
      "Boon of Het: Increases life points by 5% base life points",
      "Boon of Apmeken: Gives any nearby players a 1% experience boost for one hour via any emote",
      "Boon of Crondis: 2% chance of gathering an additional material while skilling",
      "Boon of Scabaras: Completing any clue scroll gives a 1% chance of finishing the trail",
      "2 Treasure Hunter keys (Ironman accounts will not receive these)"
    }
  },
  steps = {
    {
      id = "s92",
      highlights = {
        { coords = { 3157, 2729, 0 }, kind = "tile" }
      },
      text = "Enter the Golden Palace in Menaphos. (Chat 1)",
      trackerValue = 0
    },
    { id = "s93", text = "Speak with Leela inside the pyramid. (Chat OK)", trackerValue = 1 },
    {
      id = "s94",
      highlights = {
        { id = 32089, coords = { 3195, 2729, 0 }, kind = "npc", name = "Pharaoh Leela" }
      },
      text = "Speak with Leela outside the pyramid.",
      trackerValue = 2
    },
    {
      id = "s95",
      dialog = { "Yes.", "[Any option]" },
      highlights = {
        { id = 32098, coords = { 3281, 2729, 0 }, kind = "npc", name = "Ozan" }
      },
      text = "Cross the bridge to Sophanem and speak with Ozan. (Chat 1-~)",
      trackerValue = 3
    },
    {
      id = "s96",
      highlights = {
        { id = 32096, kind = "npc", name = "Sphinx" },
        { id = 32099, kind = "npc", name = "Jex" },
        { id = 32100, kind = "npc", name = "Raetul" },
        { id = 32101, kind = "npc", name = "Urbi" },
        { id = 32102, kind = "npc", name = "Nathifa" }
      },
      text = "Speak with the following citizens. *If you leave to bank just talk to Ozan again.*",
      trackerValue = 4
    },
    {
      id = "s97",
      text = "The Sphinx (west of larger pyramid, cat is required but catspeak amulet is not required to proceed the quest)",
      trackerValue = 5
    },
    { id = "s98", text = "Jex (inside the north-east temple)", trackerValue = 6 },
    { id = "s99", text = "Raetul (north-east of larger pyramid; by silk stall)", trackerValue = 7 },
    { id = "s100", text = "Urbi (south of the larger pyramid)", trackerValue = 8 },
    {
      id = "s101",
      dialog = { "What proposition? (Continue quest)", "Meow!" },
      text = "Nathifa, south of the Temple of Icthlarin *(must speak to the other 4 before Nathifa dialogue progresses)* (Chat 3-~)",
      trackerValue = 9
    },
    {
      id = "s102",
      text = "Speak to Ozan and prepare well for an intense battle which includes four waves of multiple heavy hitting enemies and stuns. Death is unsafe here.",
      trackerValue = 10
    },
    {
      id = "s103",
      info = { "If this option does not appear, speak to Ozan again." },
      text = "Go to the Sophanem Slayer Dungeon and inspect the dungeon entrance.",
      trackerValue = 11
    },
    {
      id = "s104",
      text = "Kill the waves of soul devourers. You may need to speak to Het or Apmeken to continue receiving waves.",
      trackerValue = 12
    },
    { id = "s105", text = "Talk to Het or Apmeken and finish the dialogue.", trackerValue = 13 },
    { id = "s106", text = "Return to Ozan.", trackerValue = 14 },
    {
      id = "s107",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3316, 2992, 0 }, kind = "tile" },
        { coords = { 3316, 2991, 0 }, kind = "tile" }
      },
      text = "Head to the north of Pollnivneach in the Scabarite Cavern and then take the old boat. (Chat 1)",
      trackerValue = 15
    },
    {
      id = "s108",
      dialog = { "Where can I find your siblings? (Continue quest)" },
      text = "Speak to Scabaras in the Temple of Isolation with at least 1 backpack space. (Chat 3)",
      trackerValue = 16
    },
    {
      id = "s109",
      dialog = { "Yes." },
      highlights = {
        { id = 50000, coords = { 3320, 3233, 0 }, kind = "npc", name = "Het (Eclipse of the Heart)" }
      },
      info = { "There is a possible graphical bug. After talking to Het to continue the quest, your screen will remain black. Re-log and talk to Het again to fix." },
      text = "Head to Het's Oasis and speak to Het *(outside west entrance)* (Chat 1). Talk to him again after being transported.",
      trackerValue = 17
    },
    {
      id = "s110",
      text = "Complete 1 lap of the agility course from your current location by climbing the rope ladder.",
      trackerValue = 18
    },
    { id = "s111", text = "Return to Het.", trackerValue = 19 },
    {
      id = "s112",
      info = { "Perfect iris bush (north-east)", "Perfect rose bush (north)", "Perfect hollyhock bush (south)", "Perfect hydrangea bush (south-east)" },
      text = "Gather 1 of each flower from the perfect flower bushes in each corner of Het's Oasis. Each one will be marked with a light beam. The Locations are in Additional Information.",
      trackerValue = 20
    },
    { id = "s113", text = "Return to Crondis.", trackerValue = 21 },
    {
      id = "s114",
      highlights = {
        {
          id = 50000,
          coords = { 3225, 2984, 0 },
          kind = "npc",
          name = "Apmeken (Eclipse of the Heart)"
        }
      },
      text = "Go to the monkey colony near the Bandit Camp and talk to Apmeken with a monkeyspeak amulet or cramulet equipped.",
      trackerValue = 22
    },
    {
      id = "s115",
      dialog = { "Talk above 'Eclipse of the Heart'.", "[Any option]", "We could go get a chimp ice? (Continue quest)" },
      highlights = {
        {
          id = 50000,
          coords = { 3221, 3014, 0 },
          kind = "npc",
          name = "Apmeken (Eclipse of the Heart)"
        },
        { coords = { 3222, 3014, 0 }, kind = "tile" }
      },
      text = "Run slightly north (somewhere quieter) and talk to Apmeken again (Chat 1-~-3).",
      trackerValue = 23
    },
    {
      id = "s116",
      highlights = {
        { id = 13180, coords = { 3429, 2914, 0 }, kind = "npc", name = "Rokuh" }
      },
      info = { "You may teleport to Nardah using a desert amulet 2 or higher.", "You can eat your choc ice here.", "Buying choc Ice without speaking to him will not progress the quest." },
      text = "Head to choc ice stall in Nardah and speak to Rokuh.",
      trackerValue = 24
    },
    {
      id = "s117",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3223, 2988, 0 }, kind = "tile" }
      },
      info = { "You do not require the Choc ice anymore." },
      text = "Head back to the monkey colony and continue quest (Chat 1).",
      trackerValue = 25
    },
    {
      id = "s118",
      info = { "You must kill the demons spawned before Kikazaru can be damaged further.", "Beware Iwazaru can unequip your helmet to the backpack." },
      text = "Kill Mizaru, Kikazaru and Iwazaru.",
      trackerValue = 26
    },
    {
      id = "s119",
      highlights = {
        {
          id = 50000,
          coords = { 3225, 2984, 0 },
          kind = "npc",
          name = "Apmeken (Eclipse of the Heart)"
        }
      },
      text = "Speak to Apmeken in the Monkey Colony to receive Apmeken's Favor.",
      trackerValue = 27
    },
    {
      id = "s120",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3316, 2992, 0 }, kind = "tile" },
        { coords = { 3316, 2991, 0 }, kind = "tile" },
        { coords = { 3311, 7565, 0 }, kind = "tile" }
      },
      text = "Return to Scabaras in the Temple of Isolation. (Chat 1)",
      trackerValue = 28
    },
    {
      id = "s121",
      info = { "Opening the Customization *Animations* Menu^([F2]) and moving the popup will make it so your character will not move around.", "Players will continue from the puzzle they started prior to leaving." },
      text = "For the puzzles, you must click the desired plinth then \"move here tile\" on the lighter grey spots. *Puzzles may be reset by lobbying or teleporting away and re-entering*.",
      trackerValue = 29
    },
    {
      id = "s122",
      info = {
        "Het northeast once, then north once",
        "Scabaras north once, then northeast once",
        "Elidinis west once",
        "Apmeken west once",
        "Scabaras southeast once",
        "Elidinis northeast once",
        "Apmeken west once, south once",
        "Scabaras west twice",
        "Crondis north once, west once",
        "Elidinis southeast once, then south once",
        "Het south once, then southeast once",
        "Scabaras northeast once, then north once",
        "Crondis west once",
        "Het north once",
        "Elidinis north once, west once",
        "Het southeast once, south once",
        "Scabaras south once, southeast once"
      },
      text = "Steps to Puzzle Solution in Additional Information. After you are finished talk to memory of Tumeken.",
      trackerValue = 30
    },
    {
      id = "s123",
      info = {
        "Icthlarin north west",
        "Scabaras west",
        "Het north east, then north west",
        "Amascut north west, then north east",
        "Apmeken east",
        "Crondis south east",
        "Scabaras south west",
        "*Take a breather* ^(*We're just getting started.*)",
        "Het west",
        "Amascut north west",
        "Apmeken north east",
        "Crondis east then south east",
        "Apmeken south west",
        "Amascut south east",
        "Het east",
        "*Take a breather*",
        "Icthlarin south east",
        "Apmeken west",
        "Amascut south west",
        "Het south east",
        "Icthlarin east",
        "Scabaras north east",
        "*Take a breather*",
        "Apmeken north west",
        "Amascut west",
        "Het south west",
        "Icthlarin south east",
        "Scabaras east",
        "Apmeken north east, then north west",
        "*Take a breather* ^(*Well done so far.*)",
        "Scabaras west, then south west",
        "Icthlarin north west, then west",
        "Het north east, then north west",
        "Amascut east, then north east",
        "Scabaras south east, then east",
        "Icthlarin south west, then south east",
        "Apmeken south east, then south west",
        "*Take a breather* ^(*Just a few more...*)",
        "Het west",
        "Amascut north west",
        "Scabaras north east",
        "Icthlarin east",
        "Apmeken south east",
        "Het south west",
        "Amascut west then north west",
        "*Take a breather* ^(*Almost done...*)",
        "Het north east, then east",
        "Apmeken north west, then north east",
        "Icthlarin west, then north west",
        "Scabaras south west, then west",
        "Het south east",
        "Apmeken east"
      },
      text = "Go through the gate. The solution to the second puzzle is in Additional Information.^(It's quite long so there are added breather moments) After the puzzle is complete talk to memory of Tumeken and go through the gate",
      trackerValue = 31
    },
    {
      id = "s124",
      info = {
        "Elidinis north",
        "Icthlarin west",
        "Crondis north",
        "Apmeken east",
        "Scabaras east",
        "Het south",
        "Amascut west",
        "*Take a breather*",
        "Elidinis south",
        "Icthlarin north",
        "Crondis west",
        "Apmeken north",
        "Scabaras east",
        "Elidinis south",
        "Amascut east",
        "*Take a breather*",
        "Het north",
        "Elidinis west",
        "Amascut south",
        "Icthlarin south",
        "Crondis north",
        "Apmeken west",
        "Scabaras north",
        "*Take a breather*",
        "Amascut east",
        "Icthlarin south",
        "Het east",
        "Elidinis north",
        "Icthlarin west",
        "Het south",
        "Crondis south",
        "*Take a breather*",
        "Apmeken north",
        "Het north",
        "Crondis south",
        "Apmeken south",
        "Het north",
        "Crondis north",
        "Icthlarin east",
        "Take a breath",
        "Elidinis south",
        "Apmeken west",
        "Icthlarin north",
        "Crondis south",
        "Het south",
        "Icthlarin north",
        "Crondis north (this opens the other pillar space)",
        "*Take a breather*",
        "Het south",
        "Icthlarin south",
        "Crondis north twice",
        "Icthlarin north then south",
        "Het north twice",
        "Take a breath",
        "Elidinis east then north",
        "Icthlarin south then west",
        "Elidinis south",
        "Het south-east",
        "Crondis south twice"
      },
      text = "Solution to Puzzle 3 is in the Additional Information Section. Once your finished go through the gate.",
      trackerValue = 32
    },
    {
      id = "s125",
      text = "Open sarcophagus then talk to the memory of Tumeken.",
      trackerValue = 33
    },
    {
      id = "s126",
      text = "Talk to Scabaras who down the first set of stairs to the south.",
      trackerValue = 34
    },
    {
      id = "s127",
      highlights = {
        { id = 32089, coords = { 3195, 2729, 0 }, kind = "npc", name = "Pharaoh Leela" }
      },
      text = "Head to Menaphos and speak to Pharaoh Leela at the top of the stairs north-west of the Menaphos lodestone, not inside the throne room.",
      trackerValue = 35
    },
    {
      id = "s128",
      dialog = { "Yes." },
      highlights = {
        { id = 32089, coords = { 3195, 2729, 0 }, kind = "npc", name = "Pharaoh Leela" }
      },
      text = "Speak to Pharaoh Leela. (Chat 1)",
      trackerValue = 36
    },
    {
      id = "s129",
      text = "Speak to Urluk and the council north of shifting tombs.",
      trackerValue = 37
    },
    {
      id = "s130",
      text = "Speak to the four aspects (Het, Apmeken, Scabaras, and Crondis), then Commander Akhomet.",
      trackerValue = 38
    },
    {
      id = "s131",
      dialog = { "I am", "Akhomet's forces", "Apmeken's forces", "Het's forces", "Scarabas' forces" },
      info = { "Main gate -> Akhomet", "Supporting main gate and flank the enemy -> Apmeken", "East Gate -> Het", "Entrances to the tombs and caverns -> Scabaras", "Healers -> Crondis" },
      text = "Speak to Leela and assign (Chat 1-5-1-2-2)",
      trackerValue = 39
    },
    {
      id = "s132",
      dialog = { "Continue Quest." },
      info = { "4x speed III glyphs - bring the extra items" },
      text = "Speak to Icthlarin. (Chat 5)",
      trackerValue = 40
    },
    {
      id = "s133",
      highlights = {
        { coords = { 5810, 6456, 0 }, kind = "tile" },
        { coords = { 5810, 6455, 0 }, kind = "tile" }
      },
      text = "Go to Ungael Ritual Site.",
      trackerValue = 41
    },
    {
      id = "s134",
      dialog = { "Yes." },
      highlights = {
        { coords = { 5810, 6456, 0 }, kind = "tile" },
        { coords = { 5810, 6455, 0 }, kind = "tile" }
      },
      text = "Take the soul beacon north of archivist. (Chat 1)",
      trackerValue = 42
    },
    {
      id = "s135",
      text = "Place the Soul Beacon as a focus on the pedestal. Draw the glyphs for the ensoul beacon ritual.",
      trackerValue = 43
    },
    {
      id = "s136",
      info = { "If unable to start the ritual, attempt take the soul beacon again and confirm with yes." },
      text = "Perform ritual, close shadow rifts as they spawn.",
      trackerValue = 44
    },
    {
      id = "s137",
      highlights = {
        { coords = { 5760, 6448, 0 }, kind = "tile" }
      },
      text = "Interact with the beacon west of the ritual site.",
      trackerValue = 45
    },
    {
      id = "s138",
      dialog = { "Yes." },
      highlights = {
        { coords = { 1037, 1768, 0 }, kind = "tile" }
      },
      text = "Teleport to Um Ritual Site and continue quest at marker. (Chat 1)",
      trackerValue = 46
    },
    { id = "s139", text = "Speak with Vorkath then Icthlarin.", trackerValue = 47 },
    {
      id = "s140",
      text = "Place the beacon on the pedestal and perform the powerful ritual of severance. Vorkath and Icthlarin will deal with the devourers.",
      trackerValue = 48
    },
    {
      id = "s141",
      dialog = { "Yes." },
      text = "Prepare for the encounter of Amascut, the Devourer. When you're ready, return to the Um Ritual Site and speak to Icthlarin to continue. (Chat 1)",
      trackerValue = 49
    },
    {
      id = "s13201",
      text = "Run through the city to the Great Pyramid and speak to any of the lesser gods for a cutscene.",
      trackerValue = 50
    },
    {
      id = "s13202",
      dialog = { "What are you?", "Why is everyone frozen?", "Why are you speaking to me?", "Continue." },
      text = "Speak to Tumeken, click through all the chat options to continue. (Chat 1-2-3-4)",
      trackerValue = 51
    },
    {
      id = "s13203",
      info = { "Attack the soul obelisks, she switches between magic, ranged, and melee attacks.", "During the last phase, you will be teleported onto a platform." },
      text = "The fight then begins with Amascut.",
      trackerValue = 52
    },
    {
      id = "s13204",
      dialog = { "[Any option]" },
      text = "After the fight, go through the dialogue. (Chat ~)",
      trackerValue = 53
    },
    {
      id = "s13205",
      dialog = { "[Any option]" },
      text = "Speak to Icthlarin to leave the instance, go through the dialogue to end the quest. (Chat ~)",
      trackerValue = 54
    },
    { id = "s13256", text = "Quest Complete!", trackerValue = 55 }
  },
  spec = "1.0"
}
