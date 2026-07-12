return {
  id = "itssnowbother",
  title = "It's Snow Bother",
  members = false,
  questPoints = 0,
  rewards = {
    other = {
      "Lamp of joy (5000 XP)",
      "Lamp of wonder (5000 XP)",
      "Lamp of laughter (5000 XP)",
      "2,000 Christmas spirit",
      "Santa's little helper outfit",
      "Winter scarf and hat",
      "Ability to place a Christmas tree and other decorations in Fort Forinthry by talking to Zoe",
      "Santa's present sack that allows the player to deliver a present a day in return for more Christmas Spirit",
      "Access to decoration making in the Christmas Village"
    }
  },
  steps = {
    {
      id = "s4120",
      text = "Talk to Santa Claus in the southern part of Christmas Village.",
      trackerValue = 0
    },
    { id = "s4121", text = "Talk to the snow imp following you. (Chat 1)", trackerValue = 1 },
    { id = "s4122", text = "Investigate Christmas spirit map south-east.", trackerValue = 2 },
    { id = "s4123", text = "Create with decoration bench nearby.", trackerValue = 3 },
    { id = "s4124", text = "Home Teleport to the Falador lodestone.", trackerValue = 4 },
    {
      id = "s4125",
      text = "Search the sleigh just inside Falador's northern entrance.",
      trackerValue = 5
    },
    { id = "s4126", text = "Search five piles of snow:", trackerValue = 6 },
    {
      id = "s4127",
      highlights = {
        { coords = { 2995, 3374, 0 }, kind = "tile" }
      },
      text = "By Sir Tiffy Cashien in Falador Park.",
      trackerValue = 7
    },
    { id = "s4128", text = "Near the Estate Agent's office.", trackerValue = 8 },
    {
      id = "s4129",
      highlights = {
        { coords = { 2947, 3371, 0 }, kind = "tile" },
        { coords = { 2964, 3361, 0 }, kind = "tile" }
      },
      text = "Outside Falador west bank.",
      trackerValue = 9
    },
    { id = "s4130", text = "On White Knights' Castle bridge.", trackerValue = 10 },
    {
      id = "s4131",
      highlights = {
        { coords = { 2950, 3385, 0 }, kind = "tile" }
      },
      text = "Inside Flynn's Mace Market.",
      trackerValue = 11
    },
    {
      id = "s4132",
      text = "Add decorations with missing Christmas decorations just outside Rising Sun (show on map).",
      trackerValue = 12
    },
    { id = "s4133", text = "Teleport to Lumbridge.", trackerValue = 13 },
    { id = "s4134", text = "Search the sleigh near the Lumbridge lodestone.", trackerValue = 14 },
    { id = "s4135", text = "Search five piles of snow:", trackerValue = 15 },
    { id = "s4136", text = "Inside Lumbridge Church.", trackerValue = 16 },
    { id = "s4137", text = "Inside Bob's Brilliant Axes.", trackerValue = 17 },
    { id = "s4138", text = "By the bank chest in Lumbridge Market.", trackerValue = 18 },
    {
      id = "s4139",
      text = "Inside the northern room of eastern gatehouse of the Lumbridge Castle.",
      trackerValue = 19
    },
    { id = "s4140", text = "Inside the kitchen of the Lumbridge Castle.", trackerValue = 20 },
    {
      id = "s4141",
      text = "Add decorations with missing Christmas decorations just south of the lodestone (show on map).",
      trackerValue = 21
    },
    { id = "s4142", text = "Make your way to Varrock Square.", trackerValue = 22 },
    {
      id = "s4143",
      text = "Search the sleigh near the Varrock Palace entrance.",
      trackerValue = 23
    },
    { id = "s4144", text = "Find the five piles of snow", trackerValue = 24 },
    { id = "s4145", text = "Inside Horvik's Armour Shop.", trackerValue = 25 },
    { id = "s4146", text = "Inside Aris' Reward Shop.", trackerValue = 26 },
    { id = "s4147", text = "Inside Zaff's Superior Spellcasting.", trackerValue = 27 },
    {
      id = "s4148",
      text = "Near Pelters' Veg Stall, behind Varrock General Store.",
      trackerValue = 28
    },
    {
      id = "s4149",
      text = "Just inside Varrock Palace courtyard. Add decorations with missing Christmas decorations in the north-eastern part of Varrock Square (show on map).",
      trackerValue = 29
    },
    { id = "s4150", text = "Teleport back to Christmas Village.", trackerValue = 30 },
    { id = "s4151", text = "Investigate the Christmas spirit map.", trackerValue = 31 },
    { id = "s4152", text = "Take Santa's request next to the map.", trackerValue = 32 },
    { id = "s4153", text = "Make five of the following deliveries:", trackerValue = 33 },
    {
      id = "s4154",
      text = "You need to check Santa's sack in your backpack and choose a character in the interface before talking to them with the sack and some backpack space.",
      trackerValue = 34
    },
    {
      id = "s4155",
      text = "Sir Amik Varze On the 3rd floor^([US]) of White Knights' Castle.",
      trackerValue = 35
    },
    {
      id = "s4156",
      text = "Bob In Bob's Brilliant Axes just outside Lumbridge Castle.",
      trackerValue = 36
    },
    {
      id = "s4157",
      text = "Brugsen Bursen Inside the Grand Exchange in Varrock.",
      trackerValue = 37
    },
    { id = "s4158", text = "Doric In Doric's hut north-west of Falador.", trackerValue = 38 },
    { id = "s4159", text = "TzKal-Zuk In the Senntisten sewers.", trackerValue = 39 },
    {
      id = "s4160",
      text = "Ernie Upstairs in Varrock, south-west of the Ye Olde Tea Shoppe.",
      trackerValue = 40
    },
    { id = "s4161", text = "Hans Walking around Lumbridge Castle courtyard.", trackerValue = 41 },
    {
      id = "s4162",
      text = "Violet In Violet's house after the Violet is Blue Too quest.",
      trackerValue = 42
    },
    { id = "s4163", text = "Bill In Fort Forinthry's Workshop.", trackerValue = 43 },
    { id = "s4164", text = "Max Running around Varrock.", trackerValue = 44 },
    { id = "s4165", text = "Reldo In the library in Varrock Palace.", trackerValue = 45 },
    { id = "s4166", text = "Skippy Around the coast south of Rimmington.", trackerValue = 46 },
    { id = "s4167", text = "Thok of aemonheim Outside Daemonheim.", trackerValue = 47 },
    {
      id = "s4168",
      text = "Vorago In the borehole north of the Falador lodestone.",
      trackerValue = 48
    },
    { id = "s4169", text = "Wendy South-west of Draynor Manor.", trackerValue = 49 },
    {
      id = "s4170",
      text = "Wise Old Man In his house in Draynor Village, north of the bank.",
      trackerValue = 50
    },
    {
      id = "s4171",
      text = "Talk to Santa Claus in the southern part of Christmas Village to complete the quest.",
      trackerValue = 51
    },
    { id = "s4172", text = "Quest Complete!", trackerValue = 52 }
  },
  spec = "1.0"
}
