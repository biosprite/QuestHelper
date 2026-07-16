return {
  id = "youareit",
  title = "You Are It",
  members = true,
  questPoints = 1,
  itemsRequired = {
    { id = 954, name = "Rope" },
  },
  rewards = { other = { "Easy, medium and hard sealed clue scrolls", "A puzzle casket" } },
  steps = {
    {
      id = "s10976",
      text = "Teleport to Seers' Village (lodestone: Seers' Village) and run north-west to McGrubor's Wood (*Quick Way use Fairy Ring ALS*).",
      trackerValue = 0,
    },
    {
      id = "s10977",
      highlights = {
        { coords = { 2661, 3500, 0 }, kind = "tile" },
      },
      text = "Enter the woods through the Loose railing.",
      trackerValue = 1,
    },
    {
      id = "s10978",
      highlights = {
        { coords = { 2643, 3482, 0 }, kind = "tile" },
      },
      text = "Attempt to chop the tree approximately 10 paces west and 10 paces south of the crate. (*Slightly different colour, and near the quest marker on the minimap*)",
      trackerValue = 2,
    },
    {
      id = "s10979",
      dialog = { "[Accept Quest]" },
      text = "Read the mysterious clue scroll. (Chat OK)",
      trackerValue = 3,
    },
    { id = "s10980", text = "Read the mysterious clue scroll again.", trackerValue = 4 },
    {
      id = "s10981",
      highlights = {
        { id = 20835, coords = { 3208, 3494, 0 }, kind = "npc", name = "Reldo (You Are It)" },
      },
      text = "Talk to Reldo in the library of Varrock Castle (lodestone: Varrock).",
      trackerValue = 5,
    },
    {
      id = "s10982",
      highlights = {
        { id = 845, coords = { 3211, 3220, 0 }, kind = "npc", name = "Duke Horacio (You Are It)" },
      },
      text = "Stand next to Duke Horacio on the 2nd floor^([US]) of Lumbridge Castle (lodestone: Lumbridge).",
      trackerValue = 6,
    },
    {
      id = "s10983",
      text = "Remove all worn items, then perform the Cry and Panic emotes (in that order). You should see a cutscene if it works.",
      trackerValue = 7,
    },
    {
      id = "s10984",
      highlights = {
        { coords = { 3240, 3192, 0 }, kind = "tile" },
      },
      text = "Go to the southern fence in Lumbridge cemetery. Using the mysterious clue's dig option, dig to the west of the west-most light along the southern fence. You will get a locked casket. (*You must complete the cutscene in order to continue*)",
      trackerValue = 8,
    },
    {
      id = "s10985",
      highlights = {
        { coords = { 2951, 3225, 0 }, kind = "tile" },
      },
      text = "Teleport to Port Sarim (lodestone: Port Sarim) and run west to Rimmington. Enter the POH portal in Rimmington to trigger a cutscene.",
      trackerValue = 9,
    },
    {
      id = "s10986",
      highlights = {
        { coords = { 3099, 3359, 0 }, kind = "tile" },
      },
      text = "Teleport to Draynor (lodestone: Draynor), run into the Draynor Manor, and head into the first door to the west after entering the building.",
      trackerValue = 10,
    },
    {
      id = "s10987",
      highlights = {
        { coords = { 3096, 3362, 0 }, kind = "tile" },
      },
      text = "Search the bookcase in the north-western part of the room to find the Casket key.",
      trackerValue = 11,
    },
    { id = "s10988", text = "Open the locked casket to obtain an Old necklace.", trackerValue = 12 },
    {
      id = "s10989",
      highlights = {
        { coords = { 2657, 3486, 0 }, kind = "tile" },
      },
      text = "Take a rope, and go back into McGrubor's Wood (lodestone: Seers' Village). Head just south from the railing shortcut. Dig using the necklace, two steps south of the crate which is south of the building.",
      trackerValue = 13,
    },
    { id = "s10990", text = "Inspect and then descend the mysterious hole.", trackerValue = 14 },
    {
      id = "s10991",
      dialog = { "What happens next?", "I'm going to look around." },
      text = "Follow the path to the end and investigate the coffin for a cutscene. (Chat 3-4)",
      trackerValue = 15,
    },
    {
      id = "s10992",
      dialog = { "The Stone", "Yes." },
      text = "Investigate the mantle to the east. (Chat 6-1)",
      trackerValue = 16,
    },
    { id = "s10993", text = "Talk to Uri.", trackerValue = 17 },
    { id = "s10994", text = "Quest complete!", trackerValue = 18 },
  },
  spec = "1.0",
}
