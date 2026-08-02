return {
  id = "deadliestcatch",
  title = "Deadliest Catch",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Fishing", level = 70, text = "70 Fishing" },
      { skill = "Herblore", level = 3, text = "3 Herblore" },
      { skill = "Hunter", level = 67, text = "67 Hunter" },
      { skill = "Thieving", level = 70, text = "70 Thieving" },
    },
    quests = {
      { title = "Tower of Life" },
    },
  },
  recommended = {
    items = {
      {
        name = "Ardougne lodestone Home teleport, Skills necklace, Lunar Spellbook (with 85 Magic), Ardougne teleport, or Manor farm Teleport for faster access to the Fishing Guild",
      },
      {
        name = "Kandarin monastery Teleport, Portable fairy ring or Dramen staff/Lunar staff (unless A Fairy Tale III: Battle at Ork's Rift has been completed) to get to the Tower of Life",
      },
    },
  },
  rewards = {
    other = {
      "70,000 Fishing XP",
      "26,000 Hunter XP",
      "8,000 Thieving XP",
      "8 new deposit boxes",
      "Talk to Jones for wieldable small and big net.",
    },
  },
  steps = {
    {
      id = "s1637",
      dialog = {
        "[Accept Quest]",
        "You need an extra rower?",
        "You need a giant harpoon?",
        "You need a particular sea chart?",
        "Can you tell me more about the Thalassus?",
        "That's horrible!",
        "Actually, I'll be right back.",
      },
      highlights = {
        { id = 9697, coords = { 2589, 3420, 0 }, kind = "npc", name = "Jones" },
      },
      text = "Talk to Jones the fisherman outside the Fishing Guild bank. (Chat OK-1-2-3-4-2-5)",
      trackerValue = 0,
    },
    {
      id = "s1638",
      highlights = {
        { id = 308, coords = { 2613, 3394, 0 }, kind = "npc", name = "Master fisher" },
      },
      info = { "This may take several attempts." },
      text = "Pickpocket the master fisher (near the guild entrance) for the sea chart.",
      trackerValue = 1,
    },
    {
      id = "s1639",
      dialog = { "Ask about the Deadliest Catch." },
      highlights = {
        { id = 308, coords = { 2613, 3394, 0 }, kind = "npc", name = "Master fisher" },
      },
      text = "Talk to the master fisher. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s1640",
      highlights = {
        { id = 22762, coords = { 2638, 3420, 0 }, kind = "npc", name = "Linza" },
      },
      text = "Talk to Linza who is east of the Fishing Guild in Hemenster.",
      trackerValue = 3,
    },
    {
      id = "s1641",
      highlights = {
        { id = 11248, coords = { 2643, 3226, 0 }, kind = "npc", name = "'The Guns'" },
      },
      info = { "Fairy ring DJP or", "Kandarin monastery (Kandarin Monastery) teleport" },
      text = "Go to the Tower of Life south of Ardougne (lodestone: Ardougne) and talk to 'The Guns'",
      trackerValue = 4,
    },
    {
      id = "s1642",
      highlights = {
        { id = 5580, coords = { 2650, 3227, 0 }, kind = "npc", name = "Bonafido" },
      },
      text = "Talk to Bonafido for builder's tea.",
      trackerValue = 5,
    },
    {
      id = "s1643",
      highlights = {
        { coords = { 2656, 3218, 0 }, kind = "tile" },
      },
      text = "Pick a lowland heather from one of the three directly east of the Tower.",
      trackerValue = 6,
    },
    { id = "s1644", text = "Use the heather on the tea.", trackerValue = 7 },
    {
      id = "s1645",
      dialog = { "Yes." },
      highlights = {
        { id = 11248, coords = { 2643, 3226, 0 }, kind = "npc", name = "'The Guns'" },
      },
      text = "Talk to 'The Guns'. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s1646",
      dialog = { "Lead the way!" },
      highlights = {
        { id = 9697, coords = { 2589, 3420, 0 }, kind = "npc", name = "Jones" },
      },
      text = "Head back to the Fishing Guild and talk to Jones. (Chat 1)",
      trackerValue = 9,
    },
    {
      id = "s1647",
      highlights = {
        { id = 50000, coords = { 3354, 4706, 0 }, kind = "npc", name = "Thalassus" },
      },
      info = {
        "The track is always the same during the same session, even after a reset.",
        "For examples of possible paths, check the Thalassus wiki page",
      },
      text = "Track the Thalassus via the wreckage. Dismiss your follower if you have one.",
      trackerValue = 10,
    },
    {
      id = "s1648",
      dialog = {
        "The Thalassus has eaten Jones the mighty fisherman.",
        "It should, he's been hunting for decades.",
        "Very horrid! After he's killed the Thalassus, he'll probably come after you.",
        "Trust me, I'm a great adventurer, I should know.",
        "Did I mention Jones has a harpoon with him?",
        "It's no ordinary harpoon.",
      },
      highlights = {
        { id = 9703, coords = { 3287, 4707, 0 }, kind = "npc", name = "Anemone" },
        { id = 9700, coords = { 3291, 4706, 0 }, kind = "npc", name = "Urchin" },
        { id = 26220, coords = { 3289, 4707, 0 }, kind = "npc", name = "Tentacle" },
      },
      text = "Talk to the group of mermaids. (Chat 2-1-3-2-3-1)",
      trackerValue = 11,
    },
    {
      id = "s1649",
      highlights = {
        { id = 50000, coords = { 3354, 4706, 0 }, kind = "npc", name = "Thalassus" },
      },
      info = { "Optional: It is possible to loot 3 items again." },
      text = "Track the Thalassus again. Note that it takes a different path this time.",
      trackerValue = 12,
    },
    {
      id = "s1650",
      highlights = {
        { id = 9697, coords = { 2589, 3420, 0 }, kind = "npc", name = "Jones" },
      },
      text = "Talk to Jones.",
      trackerValue = 13,
    },
    {
      id = "s1651",
      highlights = {
        { id = 22762, coords = { 2638, 3420, 0 }, kind = "npc", name = "Linza" },
      },
      text = "Talk to Linza. She is at her smithing corner like previously.",
      trackerValue = 14,
    },
    {
      id = "s1652",
      highlights = {
        { id = 9697, coords = { 2589, 3420, 0 }, kind = "npc", name = "Jones" },
      },
      text = "Talk to Jones again.",
      trackerValue = 15,
    },
    { id = "s1653", text = "Quest complete!", trackerValue = 16 },
  },
  spec = "1.0",
}
