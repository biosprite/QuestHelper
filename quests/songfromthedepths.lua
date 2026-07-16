return {
  id = "songfromthedepths",
  title = "Song from the Depths",
  members = false,
  questPoints = 1,
  recommended = {
    items = {
      { name = "Some food for all levels to heal from the acid." },
      { name = "Armour for lower levels." },
      {
        name = "80 Constitution or more to get 30,000 Constitution experience (this reward can be collected later, after reaching level 80).",
      },
    },
  },
  enemies = {
    { name = "The players will need to defend against low-level enemies." },
  },
  rewards = {
    other = {
      "700 Constitution XP lamp",
      "Coral crossbow",
      "50 coral bolts",
      "Remora's necklace",
      "The song 'Wending Through the Willows'",
    },
  },
  steps = {
    {
      id = "s7809",
      dialog = { "Is everything okay?", "Can I help?", "[Accept Quest]" },
      highlights = {
        { id = 30739, coords = { 2945, 3207, 0 }, kind = "npc", name = "Lucille" },
      },
      text = "Talk to Lucille who is in a house west of the Rimmington well. (Chat 1-1-OK)",
      trackerValue = 0,
    },
    {
      id = "s7810",
      text = "Stay within Lucille's house and drink the Restless sleep potion.",
      trackerValue = 1,
    },
    {
      id = "s7811",
      highlights = {
        { coords = { 2974, 3224, 0 }, kind = "tile" },
      },
      info = { "Note: if you go past the cave, you will have to go back to Lucille and obtain the potion once again." },
      text = "Follow the souls north-east to a cave, located south of the Rimmington mine, and enter it.",
      trackerValue = 2,
    },
    { id = "s7812", text = "Progress over the bridge.", trackerValue = 3 },
    { id = "s7813", text = "Continue through the cave.", trackerValue = 4 },
    {
      id = "s7814",
      dialog = { "I'm here to save Waylan." },
      highlights = {
        { id = 30694, coords = { 1063, 6177, 0 }, kind = "npc", name = "The Raptor" },
      },
      text = "Talk to The Raptor. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s7815",
      highlights = {
        { coords = { 1064, 6175, 0 }, kind = "tile" },
      },
      text = "Follow the Raptor through the doorway.",
      trackerValue = 6,
    },
    {
      id = "s7816",
      highlights = {
        { coords = { 1180, 6181, 0 }, kind = "tile" },
      },
      text = "Go through the north passage.",
      trackerValue = 7,
    },
    {
      id = "s7817",
      highlights = {
        { coords = { 1237, 6174, 0 }, kind = "tile" },
      },
      text = "Go through the west passage.",
      trackerValue = 8,
    },
    {
      id = "s7818",
      highlights = {
        { coords = { 1127, 6234, 0 }, kind = "tile" },
      },
      text = "Go through the south passage.",
      trackerValue = 9,
    },
    {
      id = "s7819",
      highlights = {
        { coords = { 1068, 6242, 0 }, kind = "tile" },
      },
      text = "Go through the east passage.",
      trackerValue = 10,
    },
    {
      id = "s7820",
      highlights = {
        { coords = { 1440, 6508, 0 }, kind = "tile" },
      },
      text = "Follow the souls through the final entrance (north).",
      trackerValue = 11,
    },
    {
      id = "s7821",
      highlights = {
        { coords = { 1126, 6118, 0 }, kind = "tile" },
      },
      text = "*After the cutscene*, find the first symbol in the north-east corner of the room. It is two steps south of the wall feature against the north wall and two steps east of the fissure.",
      trackerValue = 12,
    },
    {
      id = "s7822",
      highlights = {
        { coords = { 1113, 6118, 0 }, kind = "tile" },
      },
      text = "Head to the north-west corner where the second symbol will be located a bit south-west of the wavy section of the ground.",
      trackerValue = 13,
    },
    {
      id = "s7823",
      text = "Enter the sparkling doorway that appears. It will be different for each player.",
      trackerValue = 14,
    },
    {
      id = "s7824",
      highlights = {
        { coords = { 1175, 6113, 0 }, kind = "tile" },
      },
      text = "Go just west of the central fissure to find the first symbol.",
      trackerValue = 15,
    },
    {
      id = "s7825",
      highlights = {
        { coords = { 1177, 6121, 0 }, kind = "tile" },
      },
      text = "Go west of the northern fissure to find the second symbol.",
      trackerValue = 16,
    },
    {
      id = "s7826",
      highlights = {
        { coords = { 1188, 6115, 0 }, kind = "tile" },
      },
      text = "The last symbol is just north-west of the eastern fissure.",
      trackerValue = 17,
    },
    {
      id = "s7827",
      text = "Enter the sparkling doorway that appears. It will be different for each player.",
      trackerValue = 18,
    },
    {
      id = "s7828",
      highlights = {
        { coords = { 1436, 6572, 0 }, kind = "tile" },
      },
      text = "Follow the souls through the passage (north).",
      trackerValue = 19,
    },
    {
      id = "s7829",
      highlights = {
        { coords = { 1437, 6243, 0 }, kind = "tile" },
        { coords = { 1435, 6241, 0 }, kind = "tile" },
      },
      text = "Take the burning sapling from the centre of the room and plant it in the pot overflowing with water.",
      trackerValue = 20,
    },
    {
      id = "s7830",
      highlights = {
        { coords = { 1444, 6250, 0 }, kind = "tile" },
      },
      text = "Enter the door with a waterfall.",
      trackerValue = 21,
    },
    {
      id = "s7831",
      highlights = {
        { coords = { 1435, 6241, 0 }, kind = "tile" },
        { coords = { 1435, 6245, 0 }, kind = "tile" },
      },
      text = "Take the dead sapling from the previous pot and plant it in the pot with living fungi.",
      trackerValue = 22,
    },
    {
      id = "s7832",
      highlights = {
        { coords = { 1431, 6233, 0 }, kind = "tile" },
      },
      text = "Enter the door surrounded by fungus.",
      trackerValue = 23,
    },
    {
      id = "s7833",
      highlights = {
        { coords = { 1435, 6245, 0 }, kind = "tile" },
        { coords = { 1439, 6241, 0 }, kind = "tile" },
      },
      text = "Take the budding sapling from the previous pot and plant it in the pot with ivy growing around it.",
      trackerValue = 24,
    },
    {
      id = "s7834",
      highlights = {
        { coords = { 1429, 6244, 0 }, kind = "tile" },
      },
      text = "Enter the door surrounded by ivy.",
      trackerValue = 25,
    },
    {
      id = "s7835",
      highlights = {
        { coords = { 1439, 6245, 0 }, kind = "tile" },
        { coords = { 1439, 6241, 0 }, kind = "tile" },
      },
      text = "Take the healthy sapling from the previous pot and plant it in the pot covered in cobwebs.",
      trackerValue = 26,
    },
    {
      id = "s7836",
      highlights = {
        { coords = { 1444, 6240, 0 }, kind = "tile" },
      },
      text = "Enter the door covered in cobwebs.",
      trackerValue = 27,
    },
    {
      id = "s7837",
      highlights = {
        { coords = { 1437, 6254, 0 }, kind = "tile" },
      },
      text = "Proceed north and enter the doorway.",
      trackerValue = 28,
    },
    {
      id = "s7838",
      highlights = {
        { coords = { 1304, 6240, 0 }, kind = "tile" },
      },
      text = "*After the cutscene*, jump into the chasm.",
      trackerValue = 29,
    },
    {
      id = "s7839",
      info = {
        "Players with high life points or some food can simply run through the acid taking the shortest route to save time. Running straight through the acid deals some damage (10-150). Use Surge and Dive when available.",
      },
      text = "Proceed through the three passageways whilst *evading the acid*.",
      trackerValue = 30,
    },
    {
      id = "s7840",
      dialog = {
        "We're not on an island.",
        "What you're talking about isn't real.",
        "Don't you know how you got here?",
        "You have been stealing the souls of villagers.",
        "Alright.",
        "Wait, don't kill her!",
        "We need her to escape.",
      },
      text = "After an interactive cutscene, finish the dialogue with the siren, Remora. (Chat 1-1-2-2-1-1-1)",
      trackerValue = 31,
    },
    {
      id = "s7841",
      dialog = { "What now?", "We should talk to Lucille." },
      highlights = {
        { id = 30694, coords = { 2994, 3231, 0 }, kind = "npc", name = "The Raptor" },
      },
      text = "Talk to the Raptor. *You will receive 3 items*. (Chat 2-2)",
      trackerValue = 32,
    },
    {
      id = "s21597",
      highlights = {
        { id = 30739, coords = { 2945, 3207, 0 }, kind = "npc", name = "Lucille" },
      },
      text = "Head south-west to Rimmington and talk to Lucille.",
      trackerValue = 33,
    },
    { id = "s21598", text = "Quest complete!", trackerValue = 34 },
  },
  spec = "1.0",
}
