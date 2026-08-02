return {
  id = "ourmaninthenorth",
  title = "Our Man in the North",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Do No Evil" },
      { title = "Animal Magnetism" },
      { title = "Shadow of the Storm" },
      { title = "Desert Treasure" },
      { title = "Smoking Kills" },
      { title = "Missing My Mummy" },
      { title = "Dealing with Scabaras" },
      { title = "Recipe for Disaster: Freeing King Awowogei" },
      { title = "Crocodile Tears" },
      { title = "The Jack of Spades" },
      { title = "Spirits of the Elid" },
      { title = "Missing My Mummy" },
      { title = "Dealing with Scabaras" },
    },
    other = {
      { text = "Bring Leela to Senliten's tomb" },
      { text = "Full completion of Missing My Mummy" },
      { text = "Achieve rank 3 overall Menaphos reputation" },
    },
  },
  itemsRequired = {
    {
      name = "Items from the tool belt are not listed unless they do not work or are not automatically added.",
    },
  },
  recommended = {
    items = {
      { name = "100 Combat Combat" },
      { name = "Combat gear and food" },
      { id = 27094, name = "Desert amulet 2 or above for teleport to Nardah, then run north east to Uzer Mastaba" },
      { name = "Pollnivneach Teleport scroll, Ring of slaying, or Slayer cape teleport to Sumona" },
    },
  },
  enemies = {
    { name = "Ambassador Jabari (level 112)" },
    { name = "4 Menaphite thugs (level 122)" },
  },
  rewards = {
    other = {
      "Relic of Het",
      "Menaphos reputation gain increased to 175%",
      "Access to 20,000 Strength XP, the Het mask and heka in Het's tomb (requires 80 Strength)",
    },
  },
  steps = {
    {
      id = "s6032",
      dialog = { "Talk about Our Man in the North.", "[Accept Quest]" },
      highlights = {
        { id = 31717, coords = { 3196, 2771, 0 }, kind = "npc", name = "Grand Vizier Hassan" },
      },
      text = "Talk to Grand Vizier Hassan in the Menaphos (lodestone: Menaphos) Merchant district, south of the bank deposit box (Bank Deposit Box). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s6033",
      highlights = {
        { coords = { 3171, 2709, 0 }, kind = "tile" },
        { coords = { 3171, 2710, 0 }, kind = "tile" },
      },
      info = { "The entrance is next to the deposit box (or bank chest)." },
      text = "Enter the Grand Library of Menaphos (lodestone: Menaphos) in the Imperial district.",
      trackerValue = 1,
    },
    {
      id = "s6034",
      dialog = { "*whisper* I'm looking for a book." },
      highlights = {
        { id = 31710, coords = { 2106, 6757, 0 }, kind = "npc", name = "Kohnen the librarian" },
      },
      text = "Talk to Kohnen the librarian, who is just north of the entrance. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s6035",
      highlights = {
        { coords = { 2111, 6751, 0 }, kind = "tile" },
        { coords = { 2111, 6752, 0 }, kind = "tile" },
        { coords = { 2111, 6753, 0 }, kind = "tile" },
      },
      text = "Exit the Grand Library.",
      trackerValue = 3,
    },
    {
      id = "s6036",
      dialog = { "Talk about Our Man in the North.", "Historical text and bloodlines." },
      highlights = {
        { id = 24582, coords = { 3170, 2729, 0 }, kind = "npc", name = "Commander Akhomet (Imperial)" },
      },
      text = "Head north to talk to Commander Akhomet. (Chat 1-2)",
      trackerValue = 4,
    },
    { id = "s6037", text = "Head to .", trackerValue = 5 },
    {
      id = "s6038",
      dialog = { "Talk about Our Man in the North" },
      highlights = {
        { id = 24781, coords = { 3334, 2964, 0 }, kind = "npc", name = "Aristarchus" },
      },
      text = "Speak to Aristarchus, who is north-west of the south Pollnivneach magic carpet station. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s6039",
      highlights = {
        { id = 24638, coords = { 3335, 2959, 0 }, kind = "npc", name = "Menaphite Thug" },
      },
      info = {
        "They are level 122 and fight using melee.",
        "You can hide behind Aristarchus if you need a safe spot and are using ranged/magic/necromancy.",
      },
      text = "You will have to fight *four* Menaphite Thugs.",
      trackerValue = 7,
    },
    {
      id = "s6040",
      dialog = { "Talk about Our Man in the North" },
      text = "Speak to Aristarchus again who will agree to meet you in the library. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s6041",
      highlights = {
        { id = 24781, coords = { 2106, 6747, 0 }, kind = "npc", name = "Aristarchus" },
      },
      text = "Return to the Grand Library and speak to Aristarchus, who is south of the entrance inside the library.",
      trackerValue = 9,
    },
    {
      id = "s6042",
      highlights = {
        { coords = { 3491, 3023, 0 }, kind = "tile" },
        { coords = { 3491, 3024, 0 }, kind = "tile" },
        { coords = { 3491, 3025, 0 }, kind = "tile" },
        { coords = { 3491, 3026, 0 }, kind = "tile" },
        { coords = { 3491, 3027, 0 }, kind = "tile" },
        { coords = { 3491, 3028, 0 }, kind = "tile" },
      },
      info = { "fairy code DLQ", "Desert amulet 2+" },
      text = "Go to Uzer Mastaba and enter the pyramid to trigger a cutscene. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s6043",
      dialog = { "Talk about Our Man in the North.", "Ozan is Senliten's descendant?", "Where are you going with this?" },
      highlights = {
        { id = 13171, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" },
      },
      text = "After the cutscene, enter the pyramid once more and speak to Senliten. (Chat 4-4-2)",
      trackerValue = 11,
    },
    {
      id = "s6044",
      highlights = {
        { id = 27676, coords = { 3289, 3157, 0 }, kind = "npc", name = "Osman" },
      },
      text = "Go to Al Kharid (lodestone: Al Kharid) and speak to Osman, who is in the throne room, south of the lodestone.",
      trackerValue = 12,
    },
    {
      id = "s6045",
      dialog = { "Talk about Our Man in the North." },
      highlights = {
        { id = 15811, coords = { 3291, 3148, 0 }, kind = "npc", name = "Emir Ali Mirza" },
      },
      text = "Speak to Emir Ali Mirza in front of the throne. (Chat 1)",
      trackerValue = 13,
    },
    {
      id = "s6046",
      highlights = {
        { coords = { 3322, 3192, 0 }, kind = "tile" },
        { coords = { 3322, 3193, 0 }, kind = "tile" },
        { coords = { 3322, 3194, 0 }, kind = "tile" },
        { coords = { 3322, 3195, 0 }, kind = "tile" },
      },
      info = { "Ignore the quest active area marked on the minimap." },
      text = "Climb the steps on the inside of the Dommik's Crafting Store (Crafting Shop).",
      trackerValue = 14,
    },
    {
      id = "s6047",
      highlights = {
        { coords = { 3322, 3191, 1 }, kind = "tile" },
      },
      text = "Climb the ladder south of the stairs.",
      trackerValue = 15,
    },
    {
      id = "s6048",
      highlights = {
        { coords = { 3317, 3190, 2 }, kind = "tile" },
        { coords = { 3317, 3189, 2 }, kind = "tile" },
        { coords = { 3317, 3188, 2 }, kind = "tile" },
        { coords = { 3317, 3187, 2 }, kind = "tile" },
      },
      text = "Walk across the plank to the south.",
      trackerValue = 16,
    },
    {
      id = "s6049",
      highlights = {
        { coords = { 3314, 3179, 2 }, kind = "tile" },
        { coords = { 3315, 3179, 2 }, kind = "tile" },
        { coords = { 3316, 3179, 2 }, kind = "tile" },
        { coords = { 3317, 3179, 2 }, kind = "tile" },
        { coords = { 3317, 3178, 2 }, kind = "tile" },
        { coords = { 3316, 3178, 2 }, kind = "tile" },
        { coords = { 3315, 3178, 2 }, kind = "tile" },
        { coords = { 3314, 3178, 2 }, kind = "tile" },
      },
      text = "Slide down the awning to the south.",
      trackerValue = 17,
    },
    {
      id = "s6050",
      highlights = {
        { coords = { 3310, 3185, 1 }, kind = "tile" },
        { coords = { 3309, 3185, 1 }, kind = "tile" },
        { coords = { 3308, 3185, 1 }, kind = "tile" },
        { coords = { 3307, 3185, 1 }, kind = "tile" },
        { coords = { 3306, 3185, 1 }, kind = "tile" },
        { coords = { 3305, 3185, 1 }, kind = "tile" },
      },
      info = { "The washing line isnorth-west from where you started." },
      text = "Go through the building. Walk across the washing line.",
      trackerValue = 18,
    },
    {
      id = "s6051",
      highlights = {
        { coords = { 3300, 3188, 1 }, kind = "tile" },
      },
      text = "Climb the ladder to the west.",
      trackerValue = 19,
    },
    {
      id = "s6052",
      highlights = {
        { id = 24660, coords = { 3299, 3184, 2 }, kind = "npc", name = "Ambassador Jabari" },
      },
      text = "Talk to Jabari.",
      trackerValue = 20,
    },
    {
      id = "s6053",
      highlights = {
        { coords = { 3289, 3189, 2 }, kind = "tile" },
        { coords = { 3290, 3189, 2 }, kind = "tile" },
        { coords = { 3291, 3189, 2 }, kind = "tile" },
        { coords = { 3292, 3189, 2 }, kind = "tile" },
        { coords = { 3293, 3189, 2 }, kind = "tile" },
      },
      text = "Cross the planks to the west.",
      trackerValue = 21,
    },
    {
      id = "s6054",
      highlights = {
        { coords = { 3284, 3187, 2 }, kind = "tile" },
      },
      text = "Climb the ladder to the south-west.",
      trackerValue = 22,
    },
    {
      id = "s6055",
      highlights = {
        { coords = { 3283, 3189, 3 }, kind = "tile" },
        { coords = { 3283, 3190, 3 }, kind = "tile" },
        { coords = { 3283, 3191, 3 }, kind = "tile" },
        { coords = { 3282, 3190, 3 }, kind = "tile" },
      },
      text = "Jump from the scaffold to the west.",
      trackerValue = 23,
    },
    {
      id = "s6056",
      highlights = {
        { coords = { 3276, 3187, 2 }, kind = "tile" },
      },
      text = "Climb down the rug to the south.",
      trackerValue = 24,
    },
    {
      id = "s6057",
      highlights = {
        { coords = { 3275, 3187, 1 }, kind = "tile" },
        { coords = { 3274, 3187, 1 }, kind = "tile" },
        { coords = { 3273, 3187, 1 }, kind = "tile" },
      },
      text = "Swing across the wooden frame immediately west.",
      trackerValue = 25,
    },
    {
      id = "s6058",
      highlights = {
        { coords = { 3270, 3187, 1 }, kind = "tile" },
      },
      text = "Jump from the scaffold (west) to the next building.",
      trackerValue = 26,
    },
    {
      id = "s6059",
      highlights = {
        { coords = { 3268, 3180, 1 }, kind = "tile" },
        { coords = { 3269, 3180, 1 }, kind = "tile" },
      },
      text = "Bounce on the awning (south) to the bank.",
      trackerValue = 27,
    },
    {
      id = "s6060",
      highlights = {
        { coords = { 3267, 3174, 1 }, kind = "tile" },
      },
      text = "Climb up the brickwork to the west on the wall.",
      trackerValue = 28,
    },
    {
      id = "s6061",
      highlights = {
        { id = 24660, coords = { 3271, 3171, 2 }, kind = "npc", name = "Ambassador Jabari" },
      },
      text = "Talk to Jabari.",
      trackerValue = 29,
    },
    {
      id = "s6062",
      highlights = {
        { coords = { 3269, 3160, 2 }, kind = "tile" },
      },
      info = { "Do not shimmy across the rope." },
      text = "Parrot drop on the rug to the south.",
      trackerValue = 30,
    },
    {
      id = "s6063",
      highlights = {
        { id = 24660, coords = { 3269, 3189, 0 }, kind = "npc", name = "Ambassador Jabari" },
      },
      text = "Run north of the bank, west of the furnace (Furnace), and talk to Jabari.",
      trackerValue = 31,
    },
    {
      id = "s6064",
      highlights = {
        { id = 24660, coords = { 3305, 3198, 0 }, kind = "npc", name = "Ambassador Jabari" },
      },
      text = "Run north-east of the Al Kharid lodestone (lodestone: Al Kharid) into a tent, and talk to Jabari.",
      trackerValue = 32,
    },
    {
      id = "s6065",
      highlights = {
        { id = 24660, coords = { 3300, 3218, 0 }, kind = "npc", name = "Ambassador Jabari" },
      },
      info = { "You can get a free heal from the Surgeon General west of this house." },
      text = "Run north to the house near the north-east exit of Al Kharid, and talk to Jabari.",
      trackerValue = 33,
    },
    {
      id = "s6066",
      dialog = { "Yes." },
      highlights = {
        { id = 24660, coords = { 3308, 3232, 0 }, kind = "npc", name = "Ambassador Jabari" },
      },
      info = { "Prepare to battle Jabari four times. He is level 112 and uses magic. He has a weakness to slash." },
      text = "Talk to Jabari at the entrance to Het's Oasis. (Chat 1)",
      trackerValue = 34,
    },
    {
      id = "s6067",
      info = {
        "Choosing the wrong Jabari will cause an explosion that damages the player and scales with level.",
        "Find the real Jabari by attacking the odd one out. As it is random for each player, it could be any of these:",
        "The only one facing *backwards*.",
        "The only one in *combat stance*.",
        "The one with the *smallest sceptre*.",
        "The *largest *one of them.",
        "The one *targeted* by the *audience*.",
        "The one with the *correctly spelled* name.",
        "The one with a different *robe colour*.",
        "The one without *prayer renewal* particles.",
        "The one who is *not translucent.*",
      },
      text = "Jabari will teleport you into the centre of the old Duel Arena, surrounding you with his clones.",
      trackerValue = 35,
    },
    {
      id = "s6068",
      highlights = {
        { id = 32136, coords = { 3309, 3231, 0 }, kind = "npc", name = "Het" },
      },
      text = "Talk to Het.",
      trackerValue = 36,
    },
    {
      id = "s6069",
      dialog = { "Talk about Our Man in the North." },
      highlights = {
        { id = 15811, coords = { 3292, 3148, 0 }, kind = "npc", name = "Emir Ali Mirza" },
      },
      text = "Talk to Emir Ali Mirza, in the Al Kharid (lodestone: Al Kharid) throne room. (Chat 1)",
      trackerValue = 37,
    },
    {
      id = "s6070",
      dialog = { "Talk about Our Man in the North." },
      highlights = {
        { id = 15811, coords = { 3292, 3148, 0 }, kind = "npc", name = "Emir Ali Mirza" },
      },
      text = "After the cutscene, talk to Emir Ali Mirza again. (Chat 1)",
      trackerValue = 38,
    },
    { id = "s6071", text = "Quest complete!", trackerValue = 39 },
  },
  spec = "1.0",
}
