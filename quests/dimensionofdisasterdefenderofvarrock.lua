return {
  id = "dimensionofdisasterdefenderofvarrock",
  title = "Dimension of Disaster: Defender of Varrock",
  members = true,
  questPoints = 2,
  requirements = {
    quests = {
      { title = "Dimension of Disaster: Defender of Varrock" },
      { title = "Dimension of Disaster: Coin of the Realm" },
      { title = "Defender of Varrock" },
      { title = "Shield of Arrav" },
      { title = "The Knight's Sword" },
      { title = "Demon Slayer" },
      { title = "Temple of Ikov" },
      { title = "Family Crest" },
      { title = "What Lies Below" },
      { title = "Garden of Tranquillity" },
      { title = "Creature of Fenkenstrain" },
      { title = "The Restless Ghost" },
      { title = "Priest in Peril" },
    },
    other = {
      { text = "Claim Kudos from Historian Minas in Varrock Museum for completing Shield of Arrav" },
    },
  },
  itemsRequired = {
    { id = 229, name = "Vial (not necessary if you already have a Vial of red mist)" },
    {
      name = "500 zemomarks for: Zombie mask, Zombie shirt, Zombie trousers, Zombie gloves, Zombie boots",
    },
    {
      name = "If unlocked, the New Varrock Zombie cosmetic override works in place of wearing the items (unlocked with silver pennies from Aris' reward shop from finishing the quest series).",
    },
    {
      name = "To get the code (not necessary on replays if you wrote it down): 3 tin ores, 4 fire runes (or a fire staff), 1 nature rune",
    },
  },
  enemies = {
    { name = "2 Armoured zombies (level 42)" },
  },
  rewards = {
    other = {
      "600 zemomarks",
      "15,000 combat XP lamp",
      "10,000 Thieving XP lamp",
      "10,000 Magic XP lamp",
      "10,000 Defence XP lamp",
      "2,000 Construction XP lamp",
    },
  },
  steps = {
    {
      id = "s2169",
      dialog = { "[Accept Quest]", "Arrav?" },
      highlights = {
        { id = 50000, coords = { 3712, 9121, 0 }, kind = "npc", name = "Reldo (Dimension of Disaster)" },
      },
      text = "Speak to Reldo in the castle library of New Varrock. (Chat OK-5)",
      trackerValue = 0,
    },
    {
      id = "s2170",
      dialog = { "Would you be willing to bring down Zemouregal?" },
      highlights = {
        { id = 50000, coords = { 3723, 9123, 0 }, kind = "npc", name = "Arrav (Dimension of Disaster)" },
      },
      text = "In the courtyard just east of you, talk to Arrav. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s2171",
      highlights = {
        { id = 50000, coords = { 3712, 9121, 0 }, kind = "npc", name = "Reldo (Dimension of Disaster)" },
      },
      text = "Tell Reldo what you learned from Arrav.",
      trackerValue = 2,
    },
    {
      id = "s2172",
      highlights = {
        { coords = { 3705, 9124, 0 }, kind = "tile" },
        { coords = { 3705, 9123, 0 }, kind = "tile" },
      },
      text = "Search the northern-most bookshelf along the western wall for heart magic notes.",
      trackerValue = 3,
    },
    {
      id = "s2173",
      highlights = {
        { id = 50000, coords = { 3712, 9121, 0 }, kind = "npc", name = "Reldo (Dimension of Disaster)" },
      },
      info = { "If you are replaying, equip the zombie outfit or override and step(21){click here} to skip." },
      text = "Talk to Reldo again.",
      trackerValue = 4,
    },
    {
      id = "s2174",
      info = { "This can be purchased from Thessalia's Fine Clothes.", "See Zemomark for ways to earn more currency." },
      text = "Equip the full Zombie outfit (mask, shirt, trousers, gloves, and boots).",
      trackerValue = 5,
    },
    {
      id = "s2175",
      text = "Enter the New Varrock Castle kitchen east of Arrav. Take 2 vials from the table.",
      trackerValue = 6,
    },
    {
      id = "s2176",
      highlights = {
        { id = 29829, coords = { 3734, 9109, 1 }, kind = "npc", name = "Armoured zombie" },
        { coords = { 3740, 9104, 1 }, kind = "tile" },
      },
      text = "Climb up the south-east staircase of the castle and kill 2 armoured zombies. Collect the red mist that spawns to get 2 vials of red mist.",
      trackerValue = 7,
    },
    {
      id = "s2177",
      highlights = {
        { coords = { 3727, 9136, 1 }, kind = "tile" },
        { coords = { 3727, 9135, 1 }, kind = "tile" },
        { coords = { 3727, 9134, 1 }, kind = "tile" },
        { coords = { 3727, 9133, 1 }, kind = "tile" },
        { coords = { 3727, 9132, 1 }, kind = "tile" },
        { coords = { 3726, 9131, 1 }, kind = "tile" },
        { coords = { 3725, 9130, 1 }, kind = "tile" },
        { coords = { 3724, 9130, 1 }, kind = "tile" },
        { coords = { 3723, 9130, 1 }, kind = "tile" },
        { coords = { 3722, 9130, 1 }, kind = "tile" },
        { coords = { 3721, 9130, 1 }, kind = "tile" },
        { coords = { 3720, 9131, 1 }, kind = "tile" },
        { coords = { 3719, 9132, 1 }, kind = "tile" },
        { coords = { 3719, 9133, 1 }, kind = "tile" },
        { coords = { 3719, 9134, 1 }, kind = "tile" },
        { coords = { 3719, 9135, 1 }, kind = "tile" },
        { coords = { 3719, 9136, 1 }, kind = "tile" },
      },
      text = "Go north and listen to Zemouregal over balcony.",
      trackerValue = 8,
    },
    {
      id = "s2178",
      highlights = {
        { coords = { 3731, 9119, 1 }, kind = "tile" },
      },
      text = "On this same floor, enter the red barrier east of the central courtyard",
      trackerValue = 9,
    },
    {
      id = "s2179",
      highlights = {
        { coords = { 3715, 9119, 1 }, kind = "tile" },
        { coords = { 3711, 9115, 1 }, kind = "tile" },
      },
      info = { "You will be in a room with several coffins, a large wood table, and a tin soldier strapped to the table." },
      text = "Head west to the other side of the courtyard and enter 2 more red barriers.",
      trackerValue = 10,
    },
    {
      id = "s2180",
      highlights = {
        { coords = { 3707, 9115, 1 }, kind = "tile" },
      },
      info = { "The clickbox can be slighly more north than you'd expect" },
      text = "Inspect the tin soldier on the operating table in the south-western room.",
      trackerValue = 11,
    },
    {
      id = "s2181",
      dialog = { "Can I have a tin soldier head?", "I'd like to get ahead of competition.", "I have to go." },
      highlights = {
        { id = 50000, coords = { 3763, 9058, 0 }, kind = "npc", name = "Trial announcer (New Varrock)" },
      },
      info = {
        "You can get tin ore at the mining store south of the west bank",
        "You can get runes from the magic shop south of the east bank",
      },
      text = "Talk to the Trial Announcer at the east New Varrock bank to get the tin soldier head. (Chat 3-1-3)",
      trackerValue = 12,
    },
    {
      id = "s2182",
      dialog = { "Yes.", "Go-go, roboto!", "Yes." },
      highlights = {
        { coords = { 3707, 9115, 1 }, kind = "tile" },
      },
      text = "Return to the tin soldier. Inspect him three times to activate him fully. (Chat 1) (Chat 1) (Chat 1)",
      trackerValue = 13,
    },
    {
      id = "s2183",
      highlights = {
        { coords = { 3741, 9114, 1 }, kind = "tile" },
      },
      text = "Go to the armoured zombie room on the east side of the 2nd floor^(US) of the castle, take decoder strips from the crate.",
      trackerValue = 14,
    },
    { id = "s2184", text = "Go to the north-westernmost room.", trackerValue = 15 },
    {
      id = "s2185",
      text = "Search the crate in the armoured zombie room for some decoder strips.",
      trackerValue = 16,
    },
    {
      id = "s2186",
      text = "Kill another armoured zombie if you need to refill empty vial with red mist.",
      trackerValue = 17,
    },
    {
      id = "s2187",
      dialog = { "Control the tin soldier" },
      highlights = {
        { coords = { 3714, 9141, 1 }, kind = "tile" },
        { coords = { 3714, 9140, 1 }, kind = "tile" },
        { coords = { 3715, 9140, 1 }, kind = "tile" },
        { coords = { 3715, 9141, 1 }, kind = "tile" },
      },
      info = { "Going through options 1-6 are required for a New Varrock achievement, so it's recommended to go through all of them." },
      text = "Enter the red barrier to the far north-western room and scry the scrying pool in the north-east corner. (Chat 7)",
      trackerValue = 18,
    },
    {
      id = "s2188",
      highlights = {
        { coords = { 3706, 9123, 1 }, kind = "tile" },
        { coords = { 3706, 9122, 1 }, kind = "tile" },
        { coords = { 3707, 9122, 1 }, kind = "tile" },
        { coords = { 3707, 9123, 1 }, kind = "tile" },
      },
      info = { "The code will be in your chatbox" },
      text = "As the tin soldier, enter the room north and search Zemouregal's lab desk for the code.",
      trackerValue = 19,
    },
    {
      id = "s2189",
      highlights = {
        { coords = { 3706, 9140, 1 }, kind = "tile" },
      },
      info = {
        "Drag the red sliders over the numbers.",
        "The coded code is in your chatbox.",
        "Save the decoded code in your Notes for future replays",
      },
      text = "Unlock the treasure room safe in the north-west corner of the north-west room on the 2nd floor and enter it.",
      trackerValue = 20,
    },
    {
      id = "s2190",
      highlights = {
        { coords = { 3704, 9142, 1 }, kind = "tile" },
      },
      text = "Smash the black prism.",
      trackerValue = 21,
    },
    {
      id = "s2191",
      info = { "Pick up the watering can, as you'll need it for the next quest.", "Keep the red mist for replays" },
      text = "Talk to Arrav twice.",
      trackerValue = 22,
    },
    { id = "s2192", text = "Sub-quest complete!", trackerValue = 23 },
  },
  spec = "1.0",
}
