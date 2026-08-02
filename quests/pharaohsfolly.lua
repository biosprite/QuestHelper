return {
  id = "pharaohsfolly",
  title = "Pharaoh's Folly",
  members = true,
  questPoints = 2,
  requirements = {
    quests = {
      { title = "Beneath Scabaras' Sands" },
      { title = "'Phite Club" },
      { title = "Our Man in the North" },
    },
  },
  rewards = {
    other = {
      "Leela's favour",
      "Agility XP lamp (60,000 Agility XP - requires level 50)",
      "Thieving XP lamp (60,000 Thieving XP - requires level 70)",
      "'The Pebble-Rouser' title",
    },
  },
  steps = {
    {
      id = "s11969",
      dialog = { "[Accept Quest]", "We should get it over with. (Continue quest)" },
      highlights = {
        { id = 31712, coords = { 3199, 2823, 0 }, kind = "npc", name = "Leela" },
      },
      info = { "[Accept Quest]", "We should get it over with. (Continue quest)" },
      text = "Talk with Leela outside of the northern gates of Menaphos. (Chat OK-2)",
      trackerValue = 0,
    },
    {
      id = "s11970",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3157, 2729, 0 }, kind = "tile" },
      },
      info = { "Yes." },
      text = "Empty your backpack, worn equipment and dismiss any followers and then head to the throne room inside the Golden Palace. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s11971",
      info = { "[Any option]" },
      text = "Talk to anyone inside to begin the conversation. (Chat ~)",
      trackerValue = 2,
    },
    {
      id = "s11972",
      text = "Note: You will take increasing amounts of bleed damage while in the tombs (unsure if it is possible to die to this or if it's a safe death for HCIM. Be careful.)",
      trackerValue = 3,
    },
    {
      id = "s11973",
      text = "Head to the exit rope in the tomb (Located in the South-east corner of the area) and click the rope",
      trackerValue = 4,
    },
    {
      id = "s11974",
      text = "Search the arrow shafts to receive a spare arrow shaft and a mysterious message",
      trackerValue = 5,
    },
    { id = "s11975", text = "Read the mysterious message", trackerValue = 6 },
    { id = "s11976", text = "Complete the next step in the tomb", trackerValue = 7 },
    {
      id = "s11977",
      text = "Speak to the four cats (indicated by yellow dots on your minimap); Takhuit, Bestopet, Shebit, and Katarina to receive a curved bone",
      trackerValue = 8,
    },
    {
      id = "s11978",
      text = "Mine crystalline corruption until you receive crystal shards only need 1",
      trackerValue = 9,
    },
    {
      id = "s11979",
      text = "Search treasure chests to receive feathers only need 1",
      trackerValue = 10,
    },
    {
      id = "s11980",
      text = "Smash urns and vases to receive gut string only need 1",
      trackerValue = 11,
    },
    {
      id = "s11981",
      text = "Search a sarcophagus to receive mouldy bandages only need 1",
      trackerValue = 12,
    },
    {
      id = "s11982",
      text = "Use the gut string on the curved bone to make a fragile bow only need 1",
      trackerValue = 13,
    },
    {
      id = "s11983",
      text = "Use the feathers on the spare arrow shaft to make a feathered spare arrow shaft only need 1",
      trackerValue = 14,
    },
    {
      id = "s11984",
      text = "Use the crystal shards on the feathered spare arrow shaft to make a scrappy arrow only need 1",
      trackerValue = 15,
    },
    {
      id = "s11985",
      text = "Stand next to the arrow shafts, where the exit rope was, and click the bow in your backpack.",
      trackerValue = 16,
    },
    { id = "s11986", text = "Exit the rope", trackerValue = 17 },
    { id = "s11987", text = "Talk to Ozan.", trackerValue = 18 },
    {
      id = "s11988",
      dialog = { "Just tell me what to do. (Continue quest)", "I'll crack on. (Continue quest)" },
      highlights = {
        {
          id = 50000,
          coords = { 3296, 2824, 0 },
          kind = "npc",
          name = "Commander Akhomet (Pharaoh's Folly)",
        },
      },
      text = "Talk to Commander Akhomet outside the northern gates of Sophanem. (Chat ~-2-5)",
      trackerValue = 19,
    },
    {
      id = "s11989",
      highlights = {
        { id = 50000, coords = { 3307, 2730, 0 }, kind = "npc", name = "Maisa (Pharaoh's Folly)" },
      },
      text = "Talk to Maisa next to the High priest in Sophanem.",
      trackerValue = 20,
    },
    {
      id = "s11990",
      dialog = { "Yes." },
      highlights = {
        { id = 31717, coords = { 3196, 2771, 0 }, kind = "npc", name = "Grand Vizier Hassan" },
      },
      text = "Talk to Grand Vizier Hassan (Chat 1) in Menaphos merchant district (southwest corner building just south of the outside bank chest).",
      trackerValue = 21,
    },
    {
      id = "s11991",
      highlights = {
        { id = 50000, coords = { 3365, 2983, 0 }, kind = "npc", name = "Lydia (Pharaoh's Folly)" },
      },
      text = "Talk to Lydia in Pollnivneach, south-east from Sumona.",
      trackerValue = 22,
    },
    {
      id = "s11992",
      dialog = { "Yes." },
      highlights = {
        { id = 15811, coords = { 3292, 3148, 0 }, kind = "npc", name = "Emir Ali Mirza" },
      },
      text = "Talk to Emir Ali Mirza (Chat 1) in Al-Kharid palace.",
      trackerValue = 23,
    },
    {
      id = "s11993",
      dialog = { "Yes." },
      highlights = {
        { id = 32098, coords = { 2077, 6951, 0 }, kind = "npc", name = "Ozan" },
        { coords = { 3191, 2714, 0 }, kind = "tile" },
        { coords = { 3173, 2639, 0 }, kind = "tile" },
        { coords = { 3148, 2786, 0 }, kind = "tile" },
        { coords = { 3226, 2785, 0 }, kind = "tile" },
        { coords = { 3226, 2779, 0 }, kind = "tile" },
      },
      text = "Head to the lobby area of Shifting Tombs and talk to Ozan. (Chat 1)",
      trackerValue = 24,
    },
    {
      id = "s11994",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2058, 6942, 0 }, kind = "tile" },
        { coords = { 2058, 6941, 0 }, kind = "tile" },
      },
      text = "Use the west exit which leads to the Imperial District. (Chat 1)",
      trackerValue = 25,
    },
    { id = "s11995", text = "Sneak past the guards and enter the Library.", trackerValue = 26 },
    {
      id = "s11996",
      text = "Head north and around the edge of the pool towards the VIP skilling area.",
      trackerValue = 27,
    },
    {
      id = "s11997",
      text = "Go north and go behind the two guards near to the Golden Palace.",
      trackerValue = 28,
    },
    {
      id = "s11998",
      text = "Head south to the library, going behind the stationary guards. Be careful of the roaming guards who can still catch you.",
      trackerValue = 29,
    },
    { id = "s11999", text = "Talk to Ozan", trackerValue = 30 },
    {
      id = "s12000",
      text = "Go south and make your way to the Staircase on the south side, avoiding the guard.",
      trackerValue = 31,
    },
    {
      id = "s12001",
      text = "Stand halfway down the stairs and use the signal torch.",
      trackerValue = 32,
    },
    { id = "s12002", text = "Talk to Leela to have her follow you.", trackerValue = 33 },
    {
      id = "s12003",
      text = "Make your way down to the bottom floor using the stairs and talk to Ozan (Chat ~)",
      trackerValue = 34,
    },
    {
      id = "s12004",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3157, 2729, 0 }, kind = "tile" },
      },
      text = "Head to the throne room inside the Golden Palace. (Chat 1)",
      trackerValue = 35,
    },
    {
      id = "s12005",
      dialog = { "I want to call a witness.", "Emissary Qar", "Emir Ali." },
      text = "Talk with Grand Vizier Ehsan. (Chat 2-4-1)",
      trackerValue = 36,
    },
    {
      id = "s12006",
      dialog = { "I want to call a witness.", "Lydia", "Coenus' death." },
      text = "Talk with 'Admiral' Wadud. (Chat 2-1-1)",
      trackerValue = 37,
    },
    {
      id = "s12007",
      dialog = { "I want to call a witness.", "Maisa", "Scabaras." },
      text = "Talk with Batal. (Chat 2-2-1)",
      trackerValue = 38,
    },
    {
      id = "s12008",
      dialog = { "I want to call a witness.", "Grand Visier Hassan", "Osman's strengths." },
      text = "Talk with Commander Akhomet. (Chat 2-3-2)",
      trackerValue = 39,
    },
    {
      id = "s12009",
      dialog = { "Go to throne room." },
      highlights = {
        { coords = { 3157, 2729, 0 }, kind = "tile" },
      },
      text = "Re-enter the Golden Palace (Chat 1)",
      trackerValue = 40,
    },
    { id = "s12010", text = "Talk to Pharaoh Leela.", trackerValue = 41 },
    { id = "s12011", text = "Quest complete!", trackerValue = 42 },
  },
  spec = "1.0",
}
