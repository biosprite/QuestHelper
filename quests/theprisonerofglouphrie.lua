return {
  id = "theprisonerofglouphrie",
  title = "The Prisoner of Glouphrie",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Agility", level = 64, text = "64 Agility" },
      { skill = "Construction", level = 62, text = "62 Construction" },
      { skill = "Runecrafting", level = 61, text = "61 Runecrafting" },
      { skill = "Thieving", level = 64, text = "64 Thieving" },
    },
    quests = {
      { title = "The Path of Glouphrie" },
      { title = "The Eyes of Glouphrie" },
      { title = "The Grand Tree" },
      { title = "Tree Gnome Village" },
      { title = "Waterfall Quest" },
      { title = "Roving Elves" },
      { title = "Regicide" },
      { title = "Underground Pass" },
      { title = "Biohazard" },
      { title = "Plague City" },
      { title = "Waterfall Quest" },
    },
  },
  recommended = {
    items = {
      {
        name = "Runes for Ourania teleport (optional, if you have 71 Magic and are using Lunar spells, 1 law rune, 2 astral runes, 6 earth runes or Ardougne easy tasks for Kandarin monastery Teleport)",
      },
      {
        name = "A ring of duelling or an activated Yanille lodestone for quick access to the observatory",
      },
      { id = 954, name = "Rope" },
      { id = 42610, name = "Chipped Watchtower teleport" },
    },
  },
  rewards = {
    other = {
      "60,000 Thieving XP",
      "60,000 Agility XP",
      "50,000 Construction XP",
      "45,000 Runecrafting XP",
      "New glider at the Tree Gnome Village",
    },
  },
  steps = {
    {
      id = "s9619",
      dialog = { "Look at the letter", "Accept Quest", "What should we do next?" },
      highlights = {
        { id = 2999, coords = { 2578, 4450, 0 }, kind = "npc", name = "Golrie" },
      },
      info = {
        'If you run into a bug where you can\'t click the X to close the letter without it moving your character, right-click on the X and click "Close" or press "Esc" on your keyboard to close the note.',
      },
      text = "Speak to Golrie in the Tree Gnome Village Dungeon. (Chat 2-OK-4)",
      trackerValue = 0,
    },
    {
      id = "s9620",
      text = "You will be transported to the surface for a conversation with Golrana - finish this conversation.",
      trackerValue = 1,
    },
    {
      id = "s9621",
      highlights = {
        { id = 6546, coords = { 2438, 3203, 0 }, kind = "npc", name = "Golrana" },
      },
      info = {
        "Make sure to pass the Observatory on its eastern side, alternatively use a 'Chipped' Watchtower teleport to teleport directly there.",
      },
      text = "Teleport to Castle Wars (or follow Elkoy out of the maze) and head to the highlighted area north of the Observatory and south of the Ourania altar. Make sure to pass the Observatory on its eastern side, alternatively use a 'Chipped' Watchtower teleport to teleport directly there.",
      trackerValue = 2,
    },
    {
      id = "s9622",
      dialog = { "Yes, let's go." },
      highlights = {
        { id = 6546, coords = { 2438, 3203, 0 }, kind = "npc", name = "Golrana" },
      },
      info = { "Make sure to dismiss your pet/follower." },
      text = "Talk to Golrana. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s9623",
      highlights = {
        { coords = { 2408, 3240, 0 }, kind = "tile" },
        { coords = { 2409, 3234, 0 }, kind = "tile" },
        { coords = { 2413, 3223, 0 }, kind = "tile" },
        { coords = { 2421, 3214, 0 }, kind = "tile" },
        { coords = { 2429, 3206, 0 }, kind = "tile" },
        { coords = { 2410, 3228, 0 }, kind = "tile" },
        { coords = { 2417, 3218, 0 }, kind = "tile" },
        { coords = { 2425, 3209, 0 }, kind = "tile" },
        { coords = { 2434, 3203, 0 }, kind = "tile" },
      },
      text = "Walk up the path north-west until you reach a large dead tree. Search it, then climb-through it.",
      trackerValue = 4,
    },
    {
      id = "s9624",
      info = { "If you encounter a bug in which Golrana disappears, simply re-log and continue from two steps prior." },
      text = "Investigate the ledge on the south end of the chasm (the wall near the rocks at the south of the room), continue the conversation with Golrana, she then will cross the chasm and throw a rope for you to cross.",
      trackerValue = 5,
    },
    {
      id = "s9625",
      text = "Move south and continue through the cave by jumping across gaps.",
      trackerValue = 6,
    },
    {
      id = "s9626",
      text = "Travel north-west until reaching a water stream with stepping stones, but do not cross yet.",
      trackerValue = 7,
    },
    {
      id = "s9627",
      text = "Investigate the small crevice in the south wall to your immediate east.",
      trackerValue = 8,
    },
    {
      id = "s9628",
      text = "Once Golrana moves a stone, cross the stepping stones, head southwest until you reach a crevice, then climb-through and out of the cave.",
      trackerValue = 9,
    },
    {
      id = "s9629",
      highlights = {
        { coords = { 2364, 3179, 0 }, kind = "tile" },
        { coords = { 2364, 3178, 0 }, kind = "tile" },
        { coords = { 2365, 3178, 0 }, kind = "tile" },
        { coords = { 2365, 3179, 0 }, kind = "tile" },
      },
      text = "Go west to the ledge overlooking Lletya and investigate the sturdy tree, then climb-down it.",
      trackerValue = 10,
    },
    {
      id = "s9630",
      text = "After a cutscene, take the handwritten book on the crate next to you and read it.",
      trackerValue = 11,
    },
    {
      id = "s9631",
      info = { "Turning on High Contrast Mode can assist with seeing all the searchable objects." },
      text = "Search all crates, lamps, shelves and the picture in the room. You will be notified when you have gathered everything in the room.",
      trackerValue = 12,
    },
    {
      id = "s9632",
      info = { "Note down the number and colour value for all three." },
      text = "Build the crate at the desk north of the ladder, then calibrate it.",
      trackerValue = 13,
    },
    {
      id = "s9633",
      text = "Note down the number and colour value for all three.",
      trackerValue = 14,
    },
    {
      id = "s9634",
      text = "Use the calculator to get a working pair of shapes for each of the three value pairs. Note down the pair of shapes for each.",
      trackerValue = 15,
    },
    {
      id = "s9635",
      info = {
        "Clear any Skyboxes and filters to see the plain colours for this next part.",
        "To change the colour, rotate the prism near the singing bowl until it reaches the desired colour.",
        "To change the shape, *right-click* fill or empty the singing bowl. Every time you fill or empty the bowl, the crystal will respectively gain or lose a side.",
        "To finalise the crystal into the shape, sing-glass on the singing bowl.",
        "To obtain more minute crystal seeds, search the crate just next to the bowl.",
      },
      text = "Once you sing all 6 desired shapes, calibrate the device then insert the correct shapes into their corresponding slots.",
      trackerValue = 16,
    },
    {
      id = "s9636",
      text = "*Click* the green tick mark at the bottom to complete the puzzle.",
      trackerValue = 17,
    },
    {
      id = "s9637",
      dialog = { "Yes, let's go." },
      highlights = {
        { id = 6546, coords = { 2344, 3170, 0 }, kind = "npc", name = "Golrana" },
      },
      info = {
        "If you teleport to Lletya instead of leaving via the ladder, she will not appear. You can return to the lab from a trapdoor in the sheep pen in the northwest Lletya.",
      },
      text = "Climb up the ladder and talk to Golrana underneath the steps just to the east of Lletya centre. (Chat 1)",
      trackerValue = 18,
    },
    {
      id = "s9638",
      highlights = {
        { coords = { 2374, 3184, 0 }, kind = "tile" },
        { coords = { 2374, 3185, 0 }, kind = "tile" },
        { coords = { 2375, 3185, 0 }, kind = "tile" },
        { coords = { 2375, 3184, 0 }, kind = "tile" },
      },
      text = "Once back up on the ledge, walk past the large boulder to the east, and Golrana should spot an air vent.",
      trackerValue = 19,
    },
    {
      id = "s9639",
      highlights = {
        { coords = { 2374, 3180, 0 }, kind = "tile" },
      },
      text = "Open the air vent on the rock wall just south of the boulder, then climb-down it.",
      trackerValue = 20,
    },
    {
      id = "s9640",
      text = "After the cutscene climb up the stairs just next to you.",
      trackerValue = 21,
    },
    {
      id = "s9641",
      text = "Head east to the prison and rotate the watcher once.",
      trackerValue = 22,
    },
    {
      id = "s9642",
      dialog = { "[Any option]", "[Any option]" },
      text = "Enter the prison through the metal doors. Talk to the guard. (Chat ~-~)",
      trackerValue = 23,
    },
    {
      id = "s9643",
      dialog = { "I fell down the shaft and we got separated.", "Ilfeen.", "Gena.", "42.", "The Grand Tree." },
      text = "Pick-lock on the north-west cell door. Talk to Bolrie. (Chat 1-2-3-3-1)",
      trackerValue = 24,
    },
    {
      id = "s9644",
      text = "Lead Bolrie out of the jail and west to the corridor behind the stairs you just came up.",
      trackerValue = 25,
    },
    {
      id = "s9645",
      text = "Continue through the door in the end and watch the cutscene.",
      trackerValue = 26,
    },
    {
      id = "s9646",
      highlights = {
        { coords = { 2374, 3185, 0 }, kind = "tile" },
        { coords = { 2374, 3184, 0 }, kind = "tile" },
        { coords = { 2375, 3184, 0 }, kind = "tile" },
        { coords = { 2375, 3185, 0 }, kind = "tile" },
      },
      text = "After the cutscene, stand north of the big boulder and push it southward to block the air vent.",
      trackerValue = 27,
    },
    {
      id = "s12599",
      info = { "Do not skip this cutscene" },
      text = "Talk to the gnomes for a cutscene.",
      trackerValue = 28,
    },
    {
      id = "s18336",
      info = { "Again, can't be skipped" },
      text = "Talk to them again to watch a second cutscene.",
      trackerValue = 29,
    },
    { id = "s18337", text = "Quest complete!", trackerValue = 30 },
  },
  spec = "1.0",
}
