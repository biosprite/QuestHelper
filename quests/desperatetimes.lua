return {
  id = "desperatetimes",
  title = "Desperate Times",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Divination", level = 50, text = "50 Divination" },
      { skill = "Mining", level = 50, text = "50 Mining" },
      { skill = "Smithing", level = 50, text = "50 Smithing" }
    },
    quests = {
      { title = "The Needle Skips" },
      { title = "You Are It" }
    }
  },
  itemsRequired = {
    { id = 2363, name = "3 rune bars" },
    { id = 44808, name = "2 runite stone spirits" },
    { id = 558, name = "10 mind runes" },
    { id = 29318, name = "10 gleaming energy" },
    { oneOf = { { id = 42682, name = "Old necklace" }, { id = 42683, name = "necklace of Charos" } }, name = "Old necklace or necklace of Charos" },
    { id = 28927, name = "Access equipment for Black Knights' Fortress or Skull of Remembrance" }
  },
  recommended = {
    items = {
      { name = "Access to fairy rings" },
      { id = 41076, name = "Portable fairy ring or Tokkul-Zo" },
      { id = 49429, name = "Dig Site pendant or Archaeology journal" },
      { name = "Two Phoenix lair teleports" },
      { name = "Two teleports to Varrock" }
    }
  },
  enemies = {
    { name = "Ability to defeat five level 50 opponents" }
  },
  rewards = { other = { "1 Huge XP Lamp.", "Charos' clue carrier.", "1 Master clue scroll." } },
  steps = {
    {
      id = "s1965",
      highlights = {
        { id = 29864, coords = { 2891, 3567, 1 }, kind = "npc", name = "Seren" }
      },
      text = "Talk to Seren) on the 2nd floor^([US]) of Burthorpe Castle. (Chat OK)",
      trackerValue = 0
    },
    {
      id = "s1966",
      highlights = {
        { id = 27676, coords = { 2897, 3572, 1 }, kind = "npc", name = "Osman" }
      },
      text = "Talk to Osman for a location. (north-east of the table next to Garlandia) (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s1967",
      highlights = {
        { id = 29769, coords = { 2893, 3570, 1 }, kind = "npc", name = "Sir Amik Varze" }
      },
      text = "Talk to Sir Amik Varze for a workforce. (Directly north of the table) (Chat 2)",
      trackerValue = 2
    },
    {
      id = "s1968",
      highlights = {
        { id = 23746, coords = { 2889, 3570, 1 }, kind = "npc", name = "Azzanadra" }
      },
      text = "Talk to Azzanadra for seeds. (North-west of the table, next to Commander Zilyana) (Chat 1-3-1)",
      trackerValue = 3
    },
    {
      id = "s1969",
      highlights = {
        { id = 27675, coords = { 2899, 3570, 1 }, kind = "npc", name = "Vanescula Drakan" }
      },
      text = "Talk to Vanescula Drakan for a location. (By the staircase) (Chat 1-1-1)",
      trackerValue = 4
    },
    {
      id = "s1970",
      highlights = {
        { id = 28447, coords = { 2890, 3561, 1 }, kind = "npc", name = "Zarador" }
      },
      text = "Talk to Zarador for a location. (South-western corner of the room) (Chat 1-1-1)",
      trackerValue = 5
    },
    {
      id = "s1971",
      highlights = {
        { id = 29864, coords = { 2891, 3567, 1 }, kind = "npc", name = "Seren" }
      },
      text = "Talk to Seren. (Chat ~)",
      trackerValue = 6
    },
    {
      id = "s1972",
      text = "Kerapac will appear. Complete the dialogue and proceed to The Needle.",
      trackerValue = 7
    },
    {
      id = "s1973",
      highlights = {
        { id = 28077, coords = { 2224, 3656, 0 }, kind = "npc", name = "Kerapac" }
      },
      info = { "Phoenix Lair Teleport", "fairy ring AKQ", "Sixth-Age circuit teleport to Guthix memorial", "memory strands within the currency pouch" },
      text = "Travel west of Piscatoris Fishing Colony to The Needle and talk to Kerapac. (Chat ~-~-1)",
      trackerValue = 8
    },
    {
      id = "s1974",
      info = { "2 on the path from the needle to the house", "1 inside the courtyard of the house", "2 upstairs in the house" },
      text = "Close the 5 temporal instabilities.",
      trackerValue = 9
    },
    { id = "s1975", text = "Talk to Kerapac again.", trackerValue = 10 },
    {
      id = "s1976",
      info = { "fairy ring ALS", "Seers' Village lodestone and go west around the fence" },
      text = "Go to McGrubor's Wood. Descend into the mysterious hole just south of the house. (Chat 1)",
      trackerValue = 11
    },
    { id = "s1977", text = "Run through and investigate the coffin.", trackerValue = 12 },
    {
      id = "s1978",
      highlights = {
        { coords = { 3588, 3360, 1 }, kind = "tile" },
        { coords = { 3549, 3558, 1 }, kind = "tile" },
        { coords = { 3406, 3464, 1 }, kind = "tile" },
        { coords = { 3084, 3264, 1 }, kind = "tile" },
        { coords = { 2838, 3437, 1 }, kind = "tile" }
      },
      info = { "Gather all trinkets from 5 different locations to use on the Old Necklace." },
      text = "Read the Letter from Charos.",
      trackerValue = 13
    },
    {
      id = "s1979",
      info = { "The Necklace of Charos must be worn.", "The location of each key is the same for everyone and the puzzle is the same for each key. However, the puzzles are random for each player." },
      text = "Go to the Varrock Dig Site and step on the strange portal near the entrance to the Empty Throne Room. It is found north of the screening station.",
      trackerValue = 14
    },
    {
      id = "s1980",
      text = "Step on the portals until a room with a chest unlocks.",
      trackerValue = 15
    },
    {
      id = "s1981",
      info = {
        "Note: Roman numerals for some of the steps below: 1=I, 5=V, 10=X, 50=L, 100=C, 500=D, 1,000=M.",
        "If the room has a note on a recipe: If the amount of each & every ingredient can be represented with a single Roman numeral (i.e. 1000g of Bacon = \"M\"), those are the code.",
        "If not, the code is the first letter of each ingredient.",
        "If the room has items on the ground that can't be picked up, the code is the first letter of each item (i.e. Plank, Jute Fibres, Catfish and Diamond Bolt). Start from the furthest item away from the chest, with the next item the next closest. If this doesn't work, try the letters in the opposite order.",
        "If the room has coins on the ground examine each pile, the code is the number of coins in each pile. Go clockwise, as represented in Roman numerals (i.e. 500 coins = \"D\").",
        "If there is a plaque next to the room's door, the code is the first letter of each lodestone name depicted (i.e. Lumbridge, Falador, Draynor Village and Varrock).",
        "If the room has only one item on the ground with a four-letter word in its name, the combination is those four letters. (e.g. Beer = BEER or Swordfish = FISH).",
        "If the room has a clean herb on the ground, the combination is HERB.",
        "Note the order of the icons revealed after opening each chest."
      },
      text = "Instructions for opening the chests in Additional notes",
      trackerValue = 16
    },
    {
      id = "s1982",
      info = {
        "Note: Roman numerals for some of the steps below: 1=I, 5=V, 10=X, 50=L, 100=C, 500=D, 1,000=M.",
        "If the room has a note on a recipe: If the amount of each & every ingredient can be represented with a single Roman numeral (i.e. 1000g of Bacon = \"M\"), those are the code.",
        "If not, the code is the first letter of each ingredient.",
        "If the room has items on the ground that can't be picked up, the code is the first letter of each item (i.e. Plank, Jute Fibres, Catfish and Diamond Bolt). Start from the furthest item away from the chest, with the next item the next closest. If this doesn't work, try the letters in the opposite order.",
        "If the room has coins on the ground examine each pile, the code is the number of coins in each pile. Go clockwise, as represented in Roman numerals (i.e. 500 coins = \"D\").",
        "If there is a plaque next to the room's door, the code is the first letter of each lodestone name depicted (i.e. Lumbridge, Falador, Draynor Village and Varrock).",
        "If the room has only one item on the ground with a four-letter word in its name, the combination is those four letters. (e.g. Beer = BEER or Swordfish = FISH).",
        "If the room has a clean herb on the ground, the combination is HERB.",
        "Note the order of the icons revealed after opening each chest."
      },
      text = "Open all chests in the room.",
      trackerValue = 17
    },
    {
      id = "s1983",
      text = "Rearrange the slide puzzle in the middle to match the icons seen from the chests. (North side is up.)",
      trackerValue = 18
    },
    { id = "s1984", text = "Step on the exit portal to the west.", trackerValue = 19 },
    {
      id = "s1985",
      info = { "Skull of rememberance teleports you to the 3rd floor" },
      text = "Enter the Black Knights' Fortress, and step on the portal on the 1st floor^([US]) of the Black Knights' Fortress in the south-east room near the entrance to the fortress.",
      trackerValue = 20
    },
    {
      id = "s1986",
      info = {
        "Note: Roman numerals for some of the steps below: 1=I, 5=V, 10=X, 50=L, 100=C, 500=D, 1,000=M.",
        "If the room has a note on a recipe: If the amount of each & every ingredient can be represented with a single Roman numeral (i.e. 1000g of Bacon = \"M\"), those are the code.",
        "If not, the code is the first letter of each ingredient.",
        "If the room has items on the ground that can't be picked up, the code is the first letter of each item (i.e. Plank, Jute Fibres, Catfish and Diamond Bolt). Start from the furthest item away from the chest, with the next item the next closest. If this doesn't work, try the letters in the opposite order.",
        "If the room has coins on the ground examine each pile, the code is the number of coins in each pile. Go clockwise, as represented in Roman numerals (i.e. 500 coins = \"D\").",
        "If there is a plaque next to the room's door, the code is the first letter of each lodestone name depicted (i.e. Lumbridge, Falador, Draynor Village and Varrock).",
        "If the room has only one item on the ground with a four-letter word in its name, the combination is those four letters. (e.g. Beer = BEER or Swordfish = FISH).",
        "If the room has a clean herb on the ground, the combination is HERB.",
        "Note the order of the icons revealed after opening each chest."
      },
      text = "Follow the chest rules again.",
      trackerValue = 21
    },
    { id = "s1987", text = "Step on the exit portal to the west.", trackerValue = 22 },
    {
      id = "s1988",
      info = { "The portal is hidden behind the eastern bath screen" },
      text = "Step on the portal in the south-east room on the 2nd floor^([US]) of Varrock Castle.",
      trackerValue = 23
    },
    {
      id = "s1989",
      info = {
        "Note: Roman numerals for some of the steps below: 1=I, 5=V, 10=X, 50=L, 100=C, 500=D, 1,000=M.",
        "If the room has a note on a recipe: If the amount of each & every ingredient can be represented with a single Roman numeral (i.e. 1000g of Bacon = \"M\"), those are the code.",
        "If not, the code is the first letter of each ingredient.",
        "If the room has items on the ground that can't be picked up, the code is the first letter of each item (i.e. Plank, Jute Fibres, Catfish and Diamond Bolt). Start from the furthest item away from the chest, with the next item the next closest. If this doesn't work, try the letters in the opposite order.",
        "If the room has coins on the ground examine each pile, the code is the number of coins in each pile. Go clockwise, as represented in Roman numerals (i.e. 500 coins = \"D\").",
        "If there is a plaque next to the room's door, the code is the first letter of each lodestone name depicted (i.e. Lumbridge, Falador, Draynor Village and Varrock).",
        "If the room has only one item on the ground with a four-letter word in its name, the combination is those four letters. (e.g. Beer = BEER or Swordfish = FISH).",
        "If the room has a clean herb on the ground, the combination is HERB.",
        "Note the order of the icons revealed after opening each chest."
      },
      text = "Follow the chest rules for this part.",
      trackerValue = 24
    },
    { id = "s1990", text = "Step on the exit portal to the west.", trackerValue = 25 },
    {
      id = "s1991",
      highlights = {
        { id = 30122, coords = { 3207, 3496, 0 }, kind = "npc", name = "Reldo" }
      },
      text = "Talk to Reldo in the northern-most room of the lowest floor of the Varrock castle. (Chat 1-~-~-~)",
      trackerValue = 26
    },
    {
      id = "s1992",
      info = { "Gear for combat.", "Deaths here are non-safe." },
      text = "Return to The Needle.",
      trackerValue = 27
    },
    {
      id = "s1993",
      highlights = {
        { id = 28077, coords = { 2224, 3656, 0 }, kind = "npc", name = "Kerapac" }
      },
      text = "Talk to Kerapac.",
      trackerValue = 28
    },
    {
      id = "s1994",
      info = { "Make sure LootShare is turned off.", "The Sliske clones appear to spawn from stepping on specific spots, so if the clones don't spawn step through each path comprehensively until they spawn" },
      text = "Manoeuver through the paths and kill the 5 Sliske clones, pick up the fragments.",
      trackerValue = 29
    },
    { id = "s1995", text = "Combine the fragments into Sliske's mask.", trackerValue = 30 },
    { id = "s1996", text = "Wear the mask and kill Guthix. (Chat 1)", trackerValue = 31 },
    {
      id = "s1997",
      text = "Harvest the five memories on Naragi, each memory shows up as a yellow dot on the minimap, and go through the dialogue until the NPCs teleport away.",
      trackerValue = 32
    },
    { id = "s1998", text = "Talk to Guthix near the empty fairy ring. (Chat ~)", trackerValue = 33 },
    {
      id = "s1999",
      text = "*Click *each mutable anima once so both the green particles will end up on Kerapac. There are 4 in total.",
      trackerValue = 34
    },
    {
      id = "s2000",
      text = "Go into the room to the west, jump the gap outside the window on the south-east side, run across the planks, drop down the rock face, climb the rock face, and climb through the obstacle.",
      trackerValue = 35
    },
    {
      id = "s2001",
      text = "Run around through each room and open the door at the last room.",
      trackerValue = 36
    },
    {
      id = "s2002",
      text = "Switch all the green mutable anima. Use temporal rifts to teleport between levels. There are 4 levels in total.",
      trackerValue = 37
    },
    { id = "s2003", text = "Redirect the green mutable anima to Kerapac.", trackerValue = 38 },
    {
      id = "s2004",
      text = "Harvest all three unrefined anima to unlock the three frozen anima. Make sure to finish the dialogue with each NPC.",
      trackerValue = 39
    },
    {
      id = "s2005",
      text = "Switch the green mutable anima according to the direction on the image. All of these can be clicked while standing on the main floor.",
      trackerValue = 40
    },
    { id = "s2006", text = "After a cutscene, speak with Charos.", trackerValue = 41 },
    {
      id = "s2007",
      highlights = {
        { id = 29864, coords = { 2891, 3567, 0 }, kind = "npc", name = "Seren" }
      },
      text = "Return to the Council in Burthorpe and talk to Seren.",
      trackerValue = 42
    }
  },
  spec = "1.0"
}
