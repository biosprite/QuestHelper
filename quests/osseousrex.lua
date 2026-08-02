return {
  id = "osseousrex",
  title = "Osseous Rex",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Archaeology", level = 30, text = "30 Archaeology" },
      { skill = "Necromancy", level = 70, text = "70 Necromancy" },
    },
  },
  recommended = {
    items = {
      { id = 49429, name = "Archaeology journal (for easy teleport to an archaeologist's workbench)" },
      { name = "The best mattock you own to excavate from the crystallised rubble" },
    },
  },
  rewards = { other = { "Access to 'Rex Matriarch - Osseous' boss encounter." } },
  steps = {
    {
      id = "s5741",
      dialog = { "[Accept Quest]", "Yes." },
      highlights = {
        { id = 30963, coords = { 5446, 2326, 0 }, kind = "npc", name = "'Calm' Archaeologist" },
      },
      text = "Talk to the 'Calm' Archaeologist at the Rex skeleton in Anachronia (lodestone: Anachronia) base camp to begin the quest. (Chat OK-1)",
      trackerValue = 0,
    },
    {
      id = "s5742",
      highlights = {
        { coords = { 5562, 2341, 0 }, kind = "tile" },
      },
      text = "Activate the teleportation device.",
      trackerValue = 1,
    },
    {
      id = "s5743",
      highlights = {
        { id = 30963, coords = { 3891, 9855, 0 }, kind = "npc", name = "'Calm' Archaeologist" },
      },
      text = "Head east and talk to the 'Calm' Archaeologist.",
      trackerValue = 2,
    },
    {
      id = "s5744",
      highlights = {
        { coords = { 3922, 9873, 0 }, kind = "tile" },
        { coords = { 3922, 9895, 0 }, kind = "tile" },
        { coords = { 3906, 9901, 0 }, kind = "tile" },
        { coords = { 3892, 9883, 0 }, kind = "tile" },
        { coords = { 3877, 9884, 0 }, kind = "tile" },
        { coords = { 3881, 9862, 0 }, kind = "tile" },
      },
      text = "Go north-east towards the matriarch lair entrance, and then through the archway to the north and follow the path anti-clockwise until you reach an Ancient Artefact (Inactive).",
      trackerValue = 3,
    },
    {
      id = "s5745",
      highlights = {
        { coords = { 3881, 9862, 0 }, kind = "tile" },
      },
      text = "Activate the Ancient Artefact (Inactive) to unlock the first gate.",
      trackerValue = 4,
    },
    {
      id = "s5746",
      highlights = {
        { coords = { 3877, 9844, 0 }, kind = "tile" },
      },
      text = "Go back to the area near the archaeologist and Pass Through the gate.",
      trackerValue = 5,
    },
    {
      id = "s5747",
      highlights = {
        { coords = { 3870, 9832, 0 }, kind = "tile" },
        { coords = { 3885, 9828, 0 }, kind = "tile" },
        { coords = { 3904, 9832, 0 }, kind = "tile" },
        { coords = { 3911, 9842, 0 }, kind = "tile" },
      },
      text = "Go south, then east, then north through the arch, and activate the second Ancient Artefact (Inactive).",
      trackerValue = 6,
    },
    {
      id = "s5748",
      highlights = {
        { coords = { 3904, 9831, 0 }, kind = "tile" },
        { coords = { 3891, 9829, 0 }, kind = "tile" },
        { coords = { 3894, 9840, 0 }, kind = "tile" },
      },
      text = "Go south, looping around to the immediate west and Pass Through the gate.",
      trackerValue = 7,
    },
    {
      id = "s5749",
      highlights = {
        { coords = { 3908, 9846, 0 }, kind = "tile" },
        { coords = { 3924, 9839, 0 }, kind = "tile" },
        { coords = { 3934, 9824, 0 }, kind = "tile" },
        { coords = { 3946, 9837, 0 }, kind = "tile" },
        { coords = { 3934, 9846, 0 }, kind = "tile" },
      },
      text = "Go east, following the path south and around anti-clockwise up a hill. Pass Through the gate.",
      trackerValue = 8,
    },
    {
      id = "s5750",
      highlights = {
        { coords = { 3931, 9845, 0 }, kind = "tile" },
      },
      text = "Uncover the soil. Excavate the crystallised rubble for a teleportation crystal (damaged).",
      trackerValue = 9,
    },
    {
      id = "s5751",
      highlights = {
        { coords = { 5458, 2334, 0 }, kind = "tile" },
        { coords = { 5458, 2335, 0 }, kind = "tile" },
      },
      info = { "There's one at the Anachronia(lodestone: Anachronia) basecamp" },
      text = "Restore the teleportation crystal (damaged) at an archaeologist's workbench.",
      trackerValue = 10,
    },
    {
      id = "s5752",
      highlights = {
        { id = 30963, coords = { 3891, 9855, 0 }, kind = "npc", name = "'Calm' Archaeologist" },
      },
      info = {
        "He will no longer be found in in the Anachronia (lodestone: Anachronia) base camp, you have to travel to the Rex Matriarch lair to speak with him.",
      },
      text = "Talk to the 'Calm' Archaeologist in the Rex Matriarch lair with the restored teleportation crystal.",
      trackerValue = 11,
    },
    { id = "s5753", text = "Watch the cutscene.", trackerValue = 12 },
    { id = "s5754", text = "Quest complete!", trackerValue = 13 },
  },
  spec = "1.0",
}
