return {
  id = "phiteclub",
  title = "'Phite Club",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Our Man in the North" },
    },
  },
  itemsRequired = {
    { name = "Combat Equipment" },
    { name = "Food" },
  },
  recommended = {
    items = {
      { name = "110 Combat" },
      {
        name = "85 Magic or 85 Ranged for Sunshine or Death's Swiftness, respectively, with completion of The World Wakes",
      },
      { name = "85 Defence (for Natural Instinct)" },
      { name = "52 Summoning or 67 Summoning at minimum for Spirit terrorbird or War tortoise" },
      { name = "43 Prayer (for the protection prayers)" },
      { name = "Magic/ranged equipment" },
      { id = 40303, name = "Feathers of Ma'at" },
      { name = "Beast of Burden" },
      {
        name = "Skill boosting potions (e.g. grand magic potion or super magic potion if you're planning to use magic for the battle)",
      },
      { name = "Emergency teleport (Merchant district teleport)" },
    },
  },
  enemies = {
    { name = "4 Menaphite palace guards (level 105)" },
    { name = "Pharaoh (level 200)" },
  },
  rewards = {
    other = {
      "Access to the Soul Altar",
      "Pharaoh sceptre cosmetic override",
      "Pharaoh mask cosmetic override",
      "A relic of Tumeken",
      "Menaphos reputation gain increased to 200%",
    },
  },
  steps = {
    {
      id = "s6116",
      dialog = { "Talk about 'Phite Club.", "Accept Quest", "[Any option]", "I'll help if I get to end him." },
      highlights = {
        { id = 31717, coords = { 3196, 2771, 0 }, kind = "npc", name = "Grand Vizier Hassan" },
      },
      text = "Speak to Grand Vizier Hassan in the Merchant district of Menaphos. (Chat 1-OK-~-2)",
      trackerValue = 0,
    },
    {
      id = "s6117",
      text = "Speak to the faction heads, preferably ending with worker (closest to tomb)",
      trackerValue = 1,
    },
    {
      id = "s6118",
      dialog = { "Talk about 'Phite Club.", "[Any option]" },
      highlights = {
        { id = 24529, coords = { 3194, 2771, 0 }, kind = "npc", name = "Grand Vizier Ehsan (Merchant)" },
      },
      text = "Speak to Grand Vizier Ehsan (Merchant)) also in the same building. (Chat 1-~)",
      trackerValue = 2,
    },
    {
      id = "s6119",
      dialog = { "Talk about 'Phite Club.", "[Any option]" },
      highlights = {
        { id = 24531, coords = { 3177, 2649, 0 }, kind = "npc", name = "'Admiral' Wadud (Ports)" },
      },
      text = "Speak to 'Admiral' Wadud (Ports)) in the Golden Scarab Inn in the Port district. (Chat 1-~)",
      trackerValue = 3,
    },
    {
      id = "s6120",
      dialog = { "Talk about 'Phite Club.", "[Any option]" },
      highlights = {
        { id = 24532, coords = { 3167, 2729, 0 }, kind = "npc", name = "Commander Akhomet (Imperial)" },
      },
      text = "Speak to Commander Akhomet (Imperial) in the Imperial district. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s6121",
      dialog = { "Talk about 'Phite Club." },
      highlights = {
        { id = 24530, coords = { 3150, 2791, 0 }, kind = "npc", name = "Batal (Worker)" },
      },
      text = "Speak to Batal (Worker) in the Worker district. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s6122",
      highlights = {
        { id = 32098, coords = { 2077, 6951, 0 }, kind = "npc", name = "Ozan" },
        { coords = { 3148, 2786, 0 }, kind = "tile" },
      },
      text = "Speak to Ozan in the Shifting Tombs.",
      trackerValue = 6,
    },
    {
      id = "s6123",
      highlights = {
        { coords = { 3211, 2775, 0 }, kind = "tile" },
      },
      text = "Use the mask you received from Ozan with the bucket of blood next to the fish stall in the Merchant district.",
      trackerValue = 7,
    },
    {
      id = "s6124",
      dialog = { "Talk about 'Phite Club." },
      highlights = {
        { id = 24532, coords = { 3167, 2729, 0 }, kind = "npc", name = "Commander Akhomet (Imperial)" },
      },
      text = "Speak to Akhomet in the Imperial district. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s6125",
      dialog = { "Talk about 'Phite Club." },
      highlights = {
        { id = 24530, coords = { 3150, 2791, 0 }, kind = "npc", name = "Batal (Worker)" },
      },
      text = "Give the signets to Batal in the Worker district. (Chat 1)",
      trackerValue = 9,
    },
    {
      id = "s6126",
      dialog = { "Talk about 'Phite Club." },
      highlights = {
        { id = 24531, coords = { 3177, 2649, 0 }, kind = "npc", name = "'Admiral' Wadud (Ports)" },
      },
      text = "Give the certificate to Wadud in the Port district. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s6127",
      dialog = { "Talk about 'Phite Club." },
      highlights = {
        { id = 24529, coords = { 3194, 2771, 0 }, kind = "npc", name = "Grand Vizier Ehsan (Merchant)" },
      },
      text = "Speak to Ehsan in the Merchant district. (Chat 1)",
      trackerValue = 11,
    },
    {
      id = "s6128",
      dialog = { "Talk about 'Phite Club.", "Yes, let's go confront the Pharaoh." },
      highlights = {
        { id = 31717, coords = { 3196, 2771, 0 }, kind = "npc", name = "Grand Vizier Hassan" },
      },
      info = {
        "If you die here, it is not considered a safe death; your gravestone will appear in the Imperial district, west of the Shifting Tombs entrance.",
      },
      text = "Gear up for a battle before proceeding. Speak to Hassan in the Merchant district. (Chat 1-1)",
      trackerValue = 12,
    },
    {
      id = "s6129",
      info = { "Use Protect from Magic prayer and finish off the ones using melee combat style first." },
      text = "Kill four level 105 Menaphos Palace Guards. This will be a checkpoint for the final fight.",
      trackerValue = 13,
    },
    {
      id = "s6130",
      dialog = { "[Any option]" },
      info = {
        "Use Protect from Magic prayer.",
        '"Kneel" or "Usurpers!" - Use the freedom ability to break free and prevent further damage.',
        "Move off the green fire as soon as it spawns.",
      },
      text = "Fight the Pharaoh. (Chat ~)",
      trackerValue = 14,
    },
    {
      id = "s6131",
      dialog = { "[Any option]" },
      text = "Watch the cutscene. (Chat ~)",
      trackerValue = 15,
    },
    { id = "s6132", text = "Quest complete!", trackerValue = 16 },
  },
  spec = "1.0",
}
