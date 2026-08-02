return {
  id = "kennithsconcerns",
  title = "Kennith's Concerns",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Mining", level = 46, text = "46 Mining" },
    },
    quests = {
      { title = "The Slug Menace" },
      { title = "Sea Slug" },
      { title = "Wanted!" },
      { title = "The Lost Tribe" },
      { title = "Goblin Diplomacy" },
      { title = "Priest in Peril" },
      { title = "Recruitment Drive" },
      { title = "Enter the Abyss (miniquest)" },
      { title = "Rune Mysteries" },
    },
    other = {
      { text = "33 quest points" },
    },
  },
  recommended = {
    items = {
      {
        name = "The Cape of legends for quick teleport to Legends' Guild, just north of Witchaven or access to fairy rings.",
      },
    },
  },
  rewards = {
    other = {
      "12,000 Mining XP",
      "5,000 Agility XP",
      "Access to the mines under Witchaven",
      "Repeatable mini-task",
      "Ability to mine and sell rubium and make super fishing explosive",
    },
  },
  steps = {
    {
      id = "s4191",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 13735, coords = { 2710, 3283, 0 }, kind = "npc", name = "Kennith" },
      },
      text = "Talk to Kennith in the house west of the church in Witchaven (Fairy ring BLR or Cape of legends and run south). (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s4192",
      highlights = {
        { coords = { 2695, 3283, 0 }, kind = "tile" },
      },
      text = "Climb down the Old ruin entrance to the west.",
      trackerValue = 1,
    },
    {
      id = "s4193",
      highlights = {
        { coords = { 2700, 9688, 0 }, kind = "tile" },
      },
      text = "Enter the wall opening on the eastern wall immediately as you enter.",
      trackerValue = 2,
    },
    {
      id = "s4194",
      text = "Navigate through the tunnel. Take the agility shortcut near the entrance if you have the level for it.",
      trackerValue = 3,
    },
    {
      id = "s4195",
      highlights = {
        { coords = { 2347, 5105, 0 }, kind = "tile" },
        { coords = { 2347, 5106, 0 }, kind = "tile" },
      },
      text = "Climb over the rocks and talk to one of the villagers.",
      trackerValue = 4,
    },
    {
      id = "s4196",
      highlights = {
        { coords = { 2347, 5105, 0 }, kind = "tile" },
        { coords = { 2347, 5106, 0 }, kind = "tile" },
      },
      text = "Climb back over the rocks and a cutscene will occur.",
      trackerValue = 5,
    },
    {
      id = "s4197",
      highlights = {
        { id = 13735, coords = { 2710, 3283, 0 }, kind = "npc", name = "Kennith" },
      },
      text = "Talk to Kennith again.",
      trackerValue = 6,
    },
    {
      id = "s4198",
      highlights = {
        { id = 25052, coords = { 2729, 3282, 0 }, kind = "npc", name = "Kent" },
        { id = 696, coords = { 2729, 3281, 0 }, kind = "npc", name = "Caroline" },
      },
      text = "Talk to Kennith's parents, Kent and Caroline, east of the church.",
      trackerValue = 7,
    },
    {
      id = "s4199",
      highlights = {
        { id = 25052, coords = { 2726, 3347, 0 }, kind = "npc", name = "Kent" },
      },
      text = "Travel north to the entrance of the Legend's Guild (or teleport with Cape of legends) and talk to Kent.",
      trackerValue = 8,
    },
    {
      id = "s4200",
      dialog = { "Of course I will." },
      highlights = {
        { id = 7168, coords = { 2714, 3308, 0 }, kind = "npc", name = "Kimberly" },
      },
      text = "Travel back to Witchaven and talk to Kimberly in the northernmost house next to Jeb and Holgart. (Chat 1)",
      trackerValue = 9,
    },
    {
      id = "s4201",
      text = "After the cutscene, run around the house to get all four villagers to follow you. (Note: the following must be done without leaving the area, or exiting to the lobby or it must be done over!)",
      trackerValue = 10,
    },
    {
      id = "s4202",
      highlights = {
        { coords = { 2718, 3283, 0 }, kind = "tile" },
      },
      text = "Trap the villagers inside the church.",
      trackerValue = 11,
    },
    {
      id = "s4203",
      dialog = { "Okay, I've locked them all up." },
      highlights = {
        { id = 7168, coords = { 2713, 3308, 0 }, kind = "npc", name = "Kimberly" },
      },
      text = "Talk to Kimberly again (Chat 2) and follow her to Kennith's house.",
      trackerValue = 12,
    },
    {
      id = "s4204",
      highlights = {
        { id = 7168, coords = { 2709, 3283, 0 }, kind = "npc", name = "Kimberly" },
      },
      text = "Talk to Kimberly.",
      trackerValue = 13,
    },
    {
      id = "s4205",
      text = "After the cutscene, get the villagers to follow you and trap them in the church, again.",
      trackerValue = 14,
    },
    {
      id = "s4206",
      dialog = { "Okay, I've locked them all up." },
      highlights = {
        { id = 7168, coords = { 2709, 3283, 0 }, kind = "npc", name = "Kimberly" },
      },
      text = "Talk to Kimberly again (Chat 2), then follow her to Ezekial Lovecraft's house.",
      trackerValue = 15,
    },
    {
      id = "s4207",
      highlights = {
        { id = 7168, coords = { 2732, 3293, 0 }, kind = "npc", name = "Kimberly" },
      },
      text = "Talk to Kimberly.",
      trackerValue = 16,
    },
    {
      id = "s4208",
      highlights = {
        { id = 7168, coords = { 2734, 3290, 0 }, kind = "npc", name = "Kimberly" },
      },
      text = "Talk to Kimberly again.",
      trackerValue = 17,
    },
    {
      id = "s4209",
      text = "Before continuing, if you are currently under the effect of Sign of the Porter or similar buff, make sure to disable the buff.",
      trackerValue = 18,
    },
    {
      id = "s4210",
      highlights = {
        { coords = { 2695, 3283, 0 }, kind = "tile" },
        { coords = { 2700, 9688, 0 }, kind = "tile" },
        { coords = { 2347, 5105, 0 }, kind = "tile" },
        { coords = { 2347, 5106, 0 }, kind = "tile" },
      },
      text = "Head back to the Old ruin entrance, through the wall opening, over the rocks.",
      trackerValue = 19,
    },
    { id = "s4211", text = "Dismiss any active followers.", trackerValue = 20 },
    { id = "s4212", text = "Talk to one of the villagers.", trackerValue = 21 },
    { id = "s4213", text = "Once through the dark entrance, talk to Ezekial.", trackerValue = 22 },
    { id = "s4214", text = "Go through the wooden door.", trackerValue = 23 },
    {
      id = "s4215",
      text = "When the three minecart villagers turn their back to you, run south to the southern wall and hide there.",
      trackerValue = 24,
    },
    {
      id = "s4216",
      text = "Wait for the southern villager to face the barrel, then run past him to the three nooks in the eastern wall. Hide inside these nooks to remain undetected.",
      trackerValue = 25,
    },
    {
      id = "s4217",
      text = "While the northern and southern villagers have their backs turned, prospect the wall until you find a crack. Mine the wall, then enter the hole.",
      trackerValue = 26,
    },
    {
      id = "s4218",
      text = "Run to the other side of the tunnel and pull the lever. Ezekial Lovecraft will enter the area and follow you.",
      trackerValue = 27,
    },
    {
      id = "s4219",
      text = "Run back to the eastern side of the tunnel and open the wooden door.",
      trackerValue = 28,
    },
    { id = "s4220", text = "Speak with Kent and Caroline.", trackerValue = 29 },
    {
      id = "s4221",
      text = "Try to open the eastern door, then talk to Ezekial. Disable any items that would automatically bank ores, such as signs of the porter.",
      trackerValue = 30,
    },
    { id = "s4222", text = "Open the eastern door again.", trackerValue = 31 },
    {
      id = "s4223",
      text = "Each time the villagers face and walk towards the middle is when you move.",
      trackerValue = 32,
    },
    {
      id = "s4224",
      text = "Harvest up to 2 Rubium along the Northern wall the first time they face the middle, then take cover behind the NE Wall.",
      trackerValue = 33,
    },
    {
      id = "s4225",
      text = "Harvest another 2 Rubium giving you 4 total and take cover behind a wall.",
      trackerValue = 34,
    },
    {
      id = "s4226",
      text = "Then each time the villagers face and walk towards the middle, Try to fill one Steam vent.",
      trackerValue = 35,
    },
    { id = "s4227", text = "Repeat this 4 times until the villagers pass out", trackerValue = 36 },
    { id = "s4228", text = "Go through the wooden door.", trackerValue = 37 },
    {
      id = "s4229",
      text = "A quick way to proceed to the next room is as follows:",
      trackerValue = 38,
    },
    {
      id = "s4230",
      text = "As soon as the mine-cart villagers turn their back, break through the rock in the middle of the room - hide in the middle.",
      trackerValue = 39,
    },
    {
      id = "s4231",
      text = "Wait for the north-eastern villager to face to the east and for the door villager to face the door, run north and mine rubium here (4).",
      trackerValue = 40,
    },
    {
      id = "s4232",
      text = "When the door villager turns to face the door, and the southern villager is not looking, run past him to the south and put the rubium in the south-eastern vent.",
      trackerValue = 41,
    },
    {
      id = "s4233",
      text = "Wait for the door villager to face the door again, then run back to the middle and hide.",
      trackerValue = 42,
    },
    {
      id = "s4234",
      text = "When the mine-cart villagers turn their back, run to the south vent and drop the rubium in, then quickly hide in the middle.",
      trackerValue = 43,
    },
    {
      id = "s4235",
      text = "When the mine-cart villagers turn south again, run north to place the last rubium in both northern vents. They should all pass out now.",
      trackerValue = 44,
    },
    { id = "s4236", text = "Go through the wooden door.", trackerValue = 45 },
    { id = "s4237", text = "Talk to Katherine or Clive.", trackerValue = 46 },
    {
      id = "s4238",
      text = "Backtrack through the rooms to the tunnel with the lever. Go through the metal door on the western side.",
      trackerValue = 47,
    },
    { id = "s4239", text = "Talk to Kennith.", trackerValue = 48 },
    {
      id = "s4240",
      text = "After the cutscene, talk to Kimberly to find the location of the toy train.",
      trackerValue = 49,
    },
    {
      id = "s4241",
      text = "Return to Witchaven and find the toy train. It will be on the ground, but there will not be a red dot on the minimap. It can be at one of the following locations:",
      trackerValue = 50,
    },
    {
      id = "s4242",
      text = "Near Ezekial's house, outside of the north door to the east.",
      trackerValue = 51,
    },
    {
      id = "s4243",
      text = "Outside his house, on the north side beside the fishing net.",
      trackerValue = 52,
    },
    {
      id = "s4244",
      text = "Near the pillar outside Mayor Hobb's house (which is on the west side).",
      trackerValue = 53,
    },
    { id = "s4245", text = "By the water (south of the town).", trackerValue = 54 },
    { id = "s4246", text = "South of the house with the well.", trackerValue = 55 },
    {
      id = "s4247",
      text = "Return to the room with Kennith and use the toy train on him.",
      trackerValue = 56,
    },
    { id = "s4248", text = "Quest complete!", trackerValue = 57 },
  },
  spec = "1.0",
}
