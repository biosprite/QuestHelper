return {
  id = "bringinghomethebacon",
  title = "Bringing Home the Bacon",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 14, text = "14 Construction" },
      { skill = "Farming", level = 14, text = "14 Farming" },
      { skill = "Summoning", level = 14, text = "14 Summoning" },
    },
  },
  itemsRequired = {
    { id = 1947, name = "5 Wheat (Can be obtained during the quest)" },
  },
  recommended = {
    items = {
      { name = "Explorer's ring 3, 4, or Clan vexillum and Amulet of glory (4)" },
      {
        name = "Methods to get to East Ardougne, Draynor Village, Falador, Lumbridge, and Varrock (lodestones activation, for example)",
      },
      {
        name = "One earth rune, One fire rune, three water rune, nine air rune and five law rune for fast teleportation to Varrock, Ardougne, Falador and Lumbridge",
      },
      { name = "Construction materials to upgrade the machine after the quest" },
    },
  },
  rewards = {
    other = {
      "350 Farming XP",
      "350 Construction XP",
      "350 Summoning XP",
      "Ability to cook and stack bacon",
      "Ability to summon three types of pig familiar",
      "Customisable pig pet",
      "Access to pig pens",
      "Weekly bacon or familiar reward from Eli Bacon",
      "The song 'Glutton for Nourishment'",
    },
  },
  steps = {
    {
      id = "s756",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 17347, coords = { 3020, 3295, 0 }, kind = "npc", name = "Eli" },
      },
      text = "Speak to Eli in Falador Farm north of Port Sarim. (Chat OK)",
      trackerValue = 0,
    },
    { id = "s757", text = "Eat the piece of bacon he gives you. (Chat ~)", trackerValue = 1 },
    {
      id = "s758",
      highlights = {
        { id = 17347, coords = { 3020, 3295, 0 }, kind = "npc", name = "Eli" },
      },
      text = "Speak to Eli again dont click to fast through cutscene or it will have to be restarted.",
      trackerValue = 2,
    },
    {
      id = "s759",
      text = "Build the hotspots and keep adding bacon until Eli has escorted the pigs away (focus on the middle one and they will all swarm to it).",
      trackerValue = 3,
    },
    {
      id = "s760",
      dialog = { "Maybe they can fight?", "Maybe they can carry an altar?", "Maybe they can carry items?" },
      highlights = {
        { id = 17347, coords = { 1054, 5728, 0 }, kind = "npc", name = "Eli" },
      },
      text = "Talk to Eli. Choose any 1 of the 3 show pig suggestions. (Chat 1) or (Chat 2) or (Chat 3)",
      trackerValue = 4,
    },
    {
      id = "s761",
      dialog = { "Bringing Home the Bacon." },
      highlights = {
        { id = 15854, coords = { 3075, 3258, 0 }, kind = "npc", name = "Martin the Master Gardener" },
      },
      info = {
        "(Chat 4) if Vampyre Slayer is completed.",
        "If necessary, gather 5 wheat from the field south-east of the Draynor lodestone.",
      },
      text = "Talk to Martin the Master Gardener in Draynor Village. (Chat 3)",
      trackerValue = 5,
    },
    {
      id = "s762",
      dialog = { "You're the one that picked Martin's pockets!" },
      highlights = {
        { id = 17380, coords = { 3069, 3259, 0 }, kind = "npc", name = "Pickpocket Dan" },
        { id = 17379, coords = { 3069, 3261, 0 }, kind = "npc", name = "Pickpocket Chris" },
        { id = 17381, coords = { 3068, 3260, 0 }, kind = "npc", name = "Pickpocket Edd" },
        { id = 17377, coords = { 3068, 3262, 0 }, kind = "npc", name = "Pickpocket Andy" },
        { id = 17378, coords = { 3069, 3263, 0 }, kind = "npc", name = "Pickpocket Bert" },
      },
      info = { "View cutscene after accusing." },
      text = "Go north-west of Martin and talk to each character (accuse each to quickly find the suspect). (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s763",
      dialog = { "You broke your hammer on a hiker?", "I think I should go." },
      highlights = {
        { id = 17347, coords = { 1054, 5728, 0 }, kind = "npc", name = "Eli" },
      },
      text = "Go back to Eli in the storm cellar and talk to him for construction materials. (Chat 1-4)",
      trackerValue = 7,
    },
    {
      id = "s764",
      highlights = {
        { coords = { 1049, 5730, 0 }, kind = "tile" },
      },
      text = "Build the pig machine in the north of the cellar once built click a second time on the pig machine again to improve it.",
      trackerValue = 8,
    },
    {
      id = "s765",
      dialog = { "I think I should go." },
      highlights = {
        { id = 17347, coords = { 1054, 5728, 0 }, kind = "npc", name = "Eli" },
      },
      text = "Speak to Eli. (Chat 4)",
      trackerValue = 9,
    },
    {
      id = "s766",
      highlights = {
        { id = 17347, coords = { 1054, 5728, 0 }, kind = "npc", name = "Eli" },
      },
      text = "Speak to Eli again to give him the 5 wheat you gathered. (Chat ~)",
      trackerValue = 10,
    },
    {
      id = "s767",
      text = "Go outside and put bacon on the decoys then poison them with the sleeping potion.",
      trackerValue = 11,
    },
    {
      id = "s768",
      highlights = {
        { id = 17347, coords = { 1054, 5728, 0 }, kind = "npc", name = "Eli" },
      },
      text = "Talk to Eli.",
      trackerValue = 12,
    },
    {
      id = "s769",
      highlights = {
        { id = 17347, coords = { 1054, 5728, 0 }, kind = "npc", name = "Eli" },
      },
      info = {
        "Pick 5 onions just south of Draynor Bank (these must be picked after having talked to him; you cannot use onions you already have, even if you picked them yourself).",
      },
      text = "Deliver the 5 onions to Eli. (Chat ~)",
      trackerValue = 13,
    },
    {
      id = "s770",
      highlights = {
        { coords = { 1049, 5730, 0 }, kind = "tile" },
      },
      text = "Interact with pig machine and watch the cutscene about the pig.",
      trackerValue = 14,
    },
    {
      id = "s771",
      highlights = {
        { id = 17347, coords = { 1054, 5728, 0 }, kind = "npc", name = "Eli" },
      },
      text = "Talk to Eli to receive a pig. (Chat ~)",
      trackerValue = 15,
    },
    {
      id = "s772",
      highlights = {
        { coords = { 3221, 3218, 0 }, kind = "tile" },
        { coords = { 3212, 3428, 0 }, kind = "tile" },
        { coords = { 2966, 3382, 0 }, kind = "tile" },
        { coords = { 2660, 3310, 0 }, kind = "tile" },
      },
      info = {
        "Lumbridge Castle courtyard.",
        "Varrock Marketplace (in the centre of the fountain).",
        "Falador centre (near the north gate).",
        "Ardougne Marketplace.",
      },
      text = "Take the pig to each location (you will receive a cutscene when at the correct location).",
      trackerValue = 16,
    },
    {
      id = "s773",
      highlights = {
        { id = 17347, coords = { 1054, 5728, 0 }, kind = "npc", name = "Eli" },
      },
      text = "Return to Eli.",
      trackerValue = 17,
    },
    { id = "s774", text = "Quest complete!", trackerValue = 18 },
  },
  spec = "1.0",
}
