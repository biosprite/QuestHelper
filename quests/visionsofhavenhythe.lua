return {
  id = "visionsofhavenhythe",
  title = "Visions of Havenhythe",
  members = false,
  questPoints = 1,
  recommended = {
    items = {
      { id = 3420, name = "12 Crafting or 10 limestone bricks" },
    },
  },
  enemies = {
    { name = "10 Juvenile boulder crabs (level 1)" },
  },
  rewards = { other = { "Access to Wendlewick lodestone" } },
  steps = {
    {
      id = "s24321",
      dialog = { "Talk about 'Visions of Havenhythe'", "[Accept Quest]" },
      highlights = {
        { id = 11676, coords = { 3044, 3257, 0 }, kind = "npc", name = "Bartender (Rusty Anchor)" },
      },
      text = "Talk to the Bartender at the Rusty Anchor tavern in Port Sarim (lodestone: Port Sarim). (Chat 1-OK)",
      trackerValue = 0,
    },
    { id = "s24322", text = "Drink the Dragonfire mead.", trackerValue = 1 },
    {
      id = "s24323",
      highlights = {
        { coords = { 3053, 3257, 1 }, kind = "tile" },
      },
      text = "After the cutscene, go downstairs via the door on the east side of the room.",
      trackerValue = 2,
    },
    {
      id = "s24324",
      dialog = { "Talk about 'Visions of Havenhythe'" },
      highlights = {
        { id = 11676, coords = { 3044, 3257, 0 }, kind = "npc", name = "Bartender (Rusty Anchor)" },
      },
      text = "Talk to the Bartender. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s24325",
      highlights = {
        { id = 50000, coords = { 3051, 3255, 0 }, kind = "npc", name = "'Shady' Sullivan" },
      },
      text = "Talk to 'Shady' Sullivan by the entrance of the tavern.",
      trackerValue = 4,
    },
    {
      id = "s24326",
      dialog = { "I'm ready." },
      highlights = {
        { id = 50000, coords = { 3027, 3221, 0 }, kind = "npc", name = "Captain Lorris" },
      },
      text = "Talk to Captain Lorris on the Port Sarim docks. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s24327",
      dialog = { "Talk about 'Visions of Havenhythe'" },
      text = "Talk to Old Man Jocko on the dock. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s24328",
      dialog = { "What do we do now? (Continue Quest)" },
      text = "Run east into the city of Wendlewick, then speak to Adam in the building north of the well (Water Source). (Chat 2)",
      trackerValue = 7,
    },
    {
      id = "s24329",
      text = "Run south towards the Shrine of Inanna, and talk to Shrine Tender Joanne.",
      trackerValue = 8,
    },
    { id = "s24330", text = "Pray at the Altar of Inanna.", trackerValue = 9 },
    { id = "s24331", text = "Talk to Shrine Tender Joanne.", trackerValue = 10 },
    { id = "s24332", text = "Return and talk to Adam.", trackerValue = 11 },
    {
      id = "s24333",
      text = "Talk to Zeke in the building east of the well (Water Source).",
      trackerValue = 12,
    },
    {
      id = "s24334",
      text = "Run west towards the shore and kill 10 Juvenile boulder crab. Pick up the limestone they drop.",
      trackerValue = 13,
    },
    { id = "s24335", text = "Return to Zeke.", trackerValue = 14 },
    {
      id = "s24336",
      text = "Run south towards the Lighthouse. *From the outside* climb up the stairs.",
      trackerValue = 15,
    },
    { id = "s24337", text = "Talk to Esther.", trackerValue = 16 },
    {
      id = "s24338",
      info = {
        "*If you do not have the crafting level*: You can talk to Adam to cut the bricks for you or buy some from a store (like Bill in Fort Forinthry) or the Grand Exchange",
      },
      text = "Craft the 10 Limestone into Limestone bricks.",
      trackerValue = 17,
    },
    {
      id = "s24339",
      text = "Climb downstairs, walk north, and build at the lodestone hotspot.",
      trackerValue = 18,
    },
    { id = "s24423", text = "Quest complete!", trackerValue = 19 },
  },
  spec = "1.0",
}
