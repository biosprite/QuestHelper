return {
  id = "desperatecreatures",
  title = "Desperate Creatures",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Desperate Measures" },
      { title = "Desperate Times" },
      { title = "The Needle Skips" },
      { title = "You Are It" },
    },
    other = {
      { text = "Complete the base camp tutorial on Anachronia" },
    },
  },
  recommended = {
    items = {
      { name = "Activated Burthorpe lodestone and Anachronia lodestone" },
      { name = "Orthen teleportation device if completed Know Thy Measure mystery" },
      { name = "War's Retreat boss portal or Max Guild boss portal for Rex Matriarchs" },
    },
  },
  rewards = { other = { "Colossi & the time of colossi", "Reldo's ages seventeenth edition." } },
  steps = {
    {
      id = "s1876",
      dialog = { "Talk about 'Desperate Creatures'.", "[Accept Quest]", "What do I need to do first?" },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Speak to the Curator just north of Burthorpe lodestone. (Chat #-OK-3)",
      trackerValue = 0,
    },
    {
      id = "s1877",
      highlights = {
        { coords = { 5430, 2339, 0 }, kind = "tile" },
      },
      text = "Teleport to Anachronia and run west.",
      trackerValue = 1,
    },
    { id = "s1878", text = "Use the Tome of tracking to find all four flowers.", trackerValue = 2 },
    {
      id = "s1879",
      dialog = { "Talk about 'Desperate Creatures'.", "Talk about your progress." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "After the dialogue between Hannibus and Vindicta teleport back to Burthorpe and speak to the Curator. (Chat #-1)",
      trackerValue = 3,
    },
    {
      id = "s1880",
      dialog = { "Talk about 'Desperate Creatures'.", "Talk about your progress." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Talk to the Curator again for the next task. (Chat #-1)",
      trackerValue = 4,
    },
    {
      id = "s1881",
      highlights = {
        { coords = { 5430, 2339, 0 }, kind = "tile" },
      },
      text = "Teleport to Anachronia.",
      trackerValue = 5,
    },
    {
      id = "s1882",
      highlights = {
        { coords = { 5416, 2370, 0 }, kind = "tile" },
      },
      text = "Find the 4 shrubberies around the camp using the tome.",
      trackerValue = 6,
    },
    {
      id = "s1883",
      dialog = { "Talk about Desperate Creatures.", "Talk about your progress." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Finish the dialogue with Mr Mordaut and teleport back to Burthorpe and speak to the Curator. (Chat #-1)",
      trackerValue = 7,
    },
    {
      id = "s1884",
      dialog = { "Talk about Desperate Creatures.", "Talk about your progress." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Talk to the Curator again for the next task. (Chat #-1)",
      trackerValue = 8,
    },
    {
      id = "s1885",
      highlights = {
        { coords = { 5430, 2339, 0 }, kind = "tile" },
        { coords = { 5667, 2138, 0 }, kind = "tile" },
        { coords = { 5654, 2157, 0 }, kind = "tile" },
        { coords = { 5510, 2208, 0 }, kind = "tile" },
        { coords = { 5555, 2210, 0 }, kind = "tile" },
        { coords = { 5595, 2214, 0 }, kind = "tile" },
        { coords = { 5535, 2220, 0 }, kind = "tile" },
        { coords = { 5568, 2227, 0 }, kind = "tile" },
      },
      info = {
        "Teleport to Anachronia and navigate to the Anachronia Swamp Fortress.",
        "Teleport to the Xolo dig site using the Orthen teleportation device or teleport to Laniakea via Slayer cape.",
        "Alternatively exit Anachronia base camp to the north down the stairs, not via the Agility shortcut.",
        "Run east to the liverworts.",
        "Run south past the lampenfloras while staying as far west as possible.",
      },
      text = "Find all four mushrooms.",
      trackerValue = 9,
    },
    {
      id = "s1886",
      dialog = { "Talk about Desperate Creatures.", "Talk about your progress." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Finish the dialogue with Zaros and teleport back to Burthorpe and speak to the Curator. (Chat #-1)",
      trackerValue = 10,
    },
    {
      id = "s1887",
      dialog = { "Talk about Desperate Creatures.", "Talk about your progress." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Talk to the Curator again for the next task. (Chat #-1)",
      trackerValue = 11,
    },
    {
      id = "s1888",
      highlights = {
        { coords = { 5568, 2367, 0 }, kind = "tile" },
      },
      info = {
        "The fastest way to get there is by teleporting to Anachronia and running slightly east to use the Orthen teleportation device. Then teleporting to the Moksha ritual site M and then exiting and running north-east.",
        "Alternatively, leave Anachronia base camp to the north down the stairs, not via the Agility shortcut. Run east to the liverworts. Run south towards the lampenfloras.",
      },
      text = "Teleport to Anachronia and navigate to an area south of the liverworts and north of the lampenfloras.",
      trackerValue = 12,
    },
    { id = "s1889", text = "Find all four insects.", trackerValue = 13 },
    {
      id = "s1890",
      dialog = { "Talk about Desperate Creatures.", "Talk about your progress." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Finish the dialogue with Charos and Thok and teleport back to Burthorpe and speak to the Curator. (Chat #-1)",
      trackerValue = 14,
    },
    {
      id = "s1891",
      dialog = { "Talk about Desperate Creatures.", "Talk about your progress." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Talk to the Curator again for the next task. (Chat #-1)",
      trackerValue = 15,
    },
    {
      id = "s1892",
      info = {
        "Fastest way to get there is by using the War's Retreat boss portal or the Max Guild boss portal to Rex Matriarchs and heading west to the Teleportation Device and activating it, taking you where you need to be.",
        "Alternatively, leave Anachronia base camp through the south exit and head north-east to central Anachronia",
      },
      text = "Teleport to Anachronia and run north.",
      trackerValue = 16,
    },
    {
      id = "s1893",
      highlights = {
        { coords = { 5430, 2339, 0 }, kind = "tile" },
      },
      text = "Find all four frogs.",
      trackerValue = 17,
    },
    {
      id = "s1894",
      dialog = { "Talk about Desperate Creatures.", "Talk about your progress." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Finish the dialogue with Prehistoric Potterington and teleport back to Burthorpe and speak to the Curator. (Chat #-1)",
      trackerValue = 18,
    },
    {
      id = "s1895",
      dialog = { "Talk about 'Desperate Creatures'." },
      highlights = {
        { id = 19924, coords = { 2891, 3567, 1 }, kind = "npc", name = "Seren" },
      },
      text = "Speak to Seren on the 2nd floor^([US]) of the Burthorpe Castle. (Chat 1)",
      trackerValue = 19,
    },
    {
      id = "s1896",
      dialog = { "Talk about 'Desperate Creatures'." },
      highlights = {
        { id = 22306, coords = { 2897, 3553, 0 }, kind = "npc", name = "The Curator" },
      },
      text = "Go downstairs, head south and speak to the Curator. (Chat 2)",
      trackerValue = 20,
    },
    { id = "s1897", text = "Quest Complete!", trackerValue = 21 },
  },
  spec = "1.0",
}
