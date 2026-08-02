return {
  id = "furnseek",
  title = "Fur 'n Seek",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Slayer", level = 25, text = "25 Slayer" },
    },
    quests = {
      { title = "Rag and Bone Man" },
    },
  },
  itemsRequired = {
    { id = 4161, name = "9 bags of salt (pile of salt can also be used)" },
    { id = 1511, name = "8 logs (You will not need one for the Rock Crab)" },
    {
      id = 4156,
      name = "Mirror shield (Mask of Stone/Helm of Petrification/Sunglasses will work too)",
    },
    { name = "Armour and weapon" },
  },
  recommended = {
    items = {
      { name = "50 Combat" },
      { id = 179, name = "Antipoison" },
      { name = "A means of teleporting to the Fremennik Region/Fremennik Slayer Dungeon" },
      {
        name = "Invitation box from Missing, Presumed Death for quick teleportation near the old man or wicked hood for Earth altar teleport.",
      },
    },
  },
  enemies = {
    { name = "Rock Crab (level 47)" },
    { name = "Fenris wolf (level 49)" },
    { name = "Fox (level 44)" },
    { name = "Hobgoblin (levels 28,30,32,35,91)" },
    { name = "Cockatrice (level 44)" },
    { name = "Cave crawler (levels 53,74,78)" },
    { name = "Adult grizzly bear (levels 32,40)" },
    { name = "Adult black unicorn (level 33)" },
    { name = "Adult unicorn (level 15)" },
  },
  rewards = {
    other = { "2,500 Constitution XP", "2,500 Slayer XP", "500 Crafting XP", "500 Firemaking XP", "1,500 Prayer XP" },
  },
  steps = {
    { id = "s3262", dialog = { "[Accept Quest]" }, text = "Talk to the Odd Old Man in Silvarea. (Chat OK)", trackerValue = 0 },
    {
      id = "s3263",
      text = "Make your way to Fremennik Province (lodestone: Fremennik Province).",
      trackerValue = 1,
    },
    {
      id = "s3264",
      info = {
        "Black unicorn hide from a Black Unicorn East of Rellekka, south of the lodestone.",
        "Unicorn hide from a unicorn South-East of Rellekka.",
        "Bear Pelt from a Grizzly Bear South-East of Rellekka.",
        "Cave Crawler Skin from a Cave Crawler in Fremennik Slayer Dungeon ( They are poisonous ).",
        "Cockatrice Skin from a Cockatrice in Fremennik Slayer Dungeon. You need a Mirror Shield.",
        "Fox Pelt from a Fox South of Rellekka.",
        "Fenris Wolf Pelt from Fenris Wolf located South of Rellekka.",
        "Hobgoblin Skin from a Hobgoblin from inside the city walls north of the rock crabs.",
        "Rock Crab Carcass from a Rock Crab also Located inside the walls of Rellekka.",
      },
      text = "Use table provided at this step for hide/fur/skin collection or in Additional Info.",
      trackerValue = 2,
    },
    { id = "s3265", text = "Use a bag of salt on each of the hides.", trackerValue = 3 },
    {
      id = "s3266",
      text = "Return to the Odd Old Man's house with logs and hides in inventory.",
      trackerValue = 4,
    },
    {
      id = "s3267",
      text = "North-east, add logs to the fire pit. Do not walk away after clicking - it will process all furs automatically.",
      trackerValue = 5,
    },
    { id = "s3268", text = "Talk to the Odd Old Man.", trackerValue = 6 },
    { id = "s3269", text = "Quest complete!", trackerValue = 7 },
  },
  spec = "1.0",
}
