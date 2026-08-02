return {
  id = "princessandthepauper",
  title = "Princess and the Pauper",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Cooking", level = 25, text = "25 Cooking" },
      { skill = "Construction", level = 25, text = "25 Construction" },
    },
    quests = {
      { title = "Gertrude's Cat" },
      { title = "Murder on the Border" },
    },
  },
  itemsRequired = {
    { id = 331, name = "Raw salmon" },
    { name = "Raw meat (obtainable during the quest)" },
    { id = 2347, name = "Hammer (Toolbelt doesnt work)" },
    { id = 54452, name = "2 Wooden frames" },
    { id = 960, name = "6 Planks" },
    { id = 1539, name = "10 Steel nails" },
    { id = 8790, name = "2 Bolts of cloth" },
    { id = 1737, name = "2 Wool" },
    { id = 1921, name = "A bowl of water" },
  },
  rewards = {
    other = {
      "Cooking XP lamp (1,000 xp - requires 25 Cooking)",
      "Construction XP lamp (1,000 xp - requires 25 Construction)",
      "A new dog in the Fort Forinthry household.",
    },
  },
  steps = {
    {
      id = "s13817",
      dialog = { "Start 'Princess and the Pauper'.", "[Accept Quest]" },
      highlights = {
        { id = 30702, coords = { 3315, 3568, 0 }, kind = "npc", name = "Rodney" },
      },
      info = { "If Princess does not follow you, talk to Princess one square west of Rodney." },
      text = "Talk to Rodney in the kitchen of Fort Forinthry (lodestone: Fort Forinthry). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s13819",
      dialog = { "Talk about quests...", "Talk about 'Princess and the Pauper'." },
      highlights = {
        { id = 29808, coords = { 3301, 3571, 0 }, kind = "npc", name = "Aster" },
      },
      text = "Talk to Aster in the Town Hall just to the west. (Chat 1-1)",
      trackerValue = 1,
    },
    {
      id = "s13820",
      dialog = { "Talk about quests." },
      highlights = {
        { id = 30711, coords = { 3318, 3540, 0 }, kind = "npc", name = "Overseer Siv" },
      },
      text = "Talk to Overseer Siv in the Command Centre (Chat 2)",
      trackerValue = 2,
    },
    {
      id = "s13821",
      highlights = {
        { coords = { 3307, 3538, 0 }, kind = "tile" },
      },
      text = "Exit the Command Centre and stand west of it, just by the wooden barrels. Talk to Princess to obtain a lost sausage.",
      trackerValue = 3,
    },
    {
      id = "s13822",
      dialog = { "Yes." },
      highlights = {
        { id = 50000, coords = { 3284, 3489, 0 }, kind = "npc", name = "Cook (Jolly Boar Inn)" },
      },
      text = "Talk to the Cook in the Jolly Boar Inn. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s13823",
      highlights = {
        { coords = { 3274, 3519, 0 }, kind = "tile" },
      },
      text = "Head north to the Wilderness wall just outside the inn and talk to Princess to obtain a half-eaten meat pie.",
      trackerValue = 5,
    },
    {
      id = "s13824",
      highlights = {
        { coords = { 3227, 3386, 0 }, kind = "tile" },
      },
      text = "Go to the small cabbage patch south of the Blue Moon Inn within Varrock (lodestone: Varrock) and talk to Princess.",
      trackerValue = 6,
    },
    {
      id = "s13825",
      highlights = {
        { id = 50000, coords = { 3226, 3385, 0 }, kind = "npc", name = "Princess (P&tP)" },
        { coords = { 3224, 3382, 0 }, kind = "tile" },
      },
      text = "After the cutscene, talk to Princess again. *Pick up the raw beef nearby if you don't have one.*",
      trackerValue = 7,
    },
    {
      id = "s13826",
      dialog = { "The juiciest redberries.", "Ask about the 'secret ingredient leaves'.", "Smoked salmon." },
      text = "Get the ingredients for the dinner; Use a hammer on raw meat to obtain tenderised meat.",
      trackerValue = 8,
    },
    {
      id = "s13827",
      dialog = { "The juiciest redberries." },
      highlights = {
        { coords = { 3276, 3370, 0 }, kind = "tile" },
      },
      info = { "Do this after the conversation with Princess, otherwise you won't get the juiciest redberries." },
      text = "Pick the redberry bush south of Varrock (lodestone: Varrock), *near the elder tree*, to obtain the Juicy redberries (Chat 2)",
      trackerValue = 9,
    },
    {
      id = "s13828",
      dialog = { "Ask about the 'secret ingredient leaves'." },
      highlights = {
        { id = 29765, coords = { 3149, 3410, 0 }, kind = "npc", name = "Gertrude" },
      },
      info = { "If you have started Rat Catchers, (Chat 5)" },
      text = "*With a free inventory space*, talk to Gertrude in her house about the secret ingredient. (Chat 4)",
      trackerValue = 10,
    },
    {
      id = "s13829",
      dialog = { "Smoked salmon." },
      highlights = {
        { coords = { 3155, 3410, 0 }, kind = "tile" },
        { coords = { 3156, 3410, 0 }, kind = "tile" },
      },
      text = "Use the raw salmon on the range in Gertrude's house to make a gently smoked salmon. (Chat 2)",
      trackerValue = 11,
    },
    {
      id = "s13830",
      text = "Use a bowl of water on the Juicy redberries to make an uncooked dog's dinner.",
      trackerValue = 12,
    },
    {
      id = "s13831",
      highlights = {
        { coords = { 3155, 3410, 0 }, kind = "tile" },
        { coords = { 3156, 3410, 0 }, kind = "tile" },
      },
      text = "Cook the uncooked dog's dinner on the range to obtain an unseasoned dog's dinner.",
      trackerValue = 13,
    },
    {
      id = "s13832",
      text = "Use the finest doogle leaves on it to make a perfect dog's dinner.",
      trackerValue = 14,
    },
    {
      id = "s13833",
      text = "Talk to Princess to show her the completed perfect dog's dinner.",
      trackerValue = 15,
    },
    {
      id = "s13834",
      highlights = {
        { coords = { 3226, 3386, 0 }, kind = "tile" },
      },
      text = "Go back to the cabbage patch near the south entrance of Varrock (lodestone: Varrock) and talk to Princess there. She will lead you back in the direction of the Jolly Boar Inn.",
      trackerValue = 16,
    },
    {
      id = "s13835",
      dialog = { "Continue 'Princess and the Pauper'." },
      highlights = {
        { coords = { 3280, 3489, 0 }, kind = "tile" },
      },
      text = "Go back to the Jolly Boar Inn (lodestone: Fort Forinthry). Stand inside, west of the kitchen, and talk to Princess. (Chat 1)",
      trackerValue = 17,
    },
    { id = "s13836", text = "After the cutscene, talk to Princess.", trackerValue = 18 },
    {
      id = "s24098",
      highlights = {
        { id = 50000, coords = { 3278, 3520, 0 }, kind = "npc", name = "Stray Dog (P&tP)" },
      },
      text = "Talk to the stray dog outside the inn directly north at the wilderness wall.",
      trackerValue = 19,
    },
    {
      id = "s24099",
      dialog = { "Yes." },
      highlights = {
        { id = 30702, coords = { 3315, 3568, 0 }, kind = "npc", name = "Rodney" },
      },
      text = "Talk to Rodney at Fort Forinthry (lodestone: Fort Forinthry). (Chat 1)",
      trackerValue = 20,
    },
    {
      id = "s24100",
      dialog = { "Yes." },
      highlights = {
        { id = 32412, coords = { 3285, 3557, 0 }, kind = "npc", name = "Bill" },
      },
      text = "Talk to Bill. (Chat 1)",
      trackerValue = 21,
    },
    {
      id = "s24101",
      dialog = { "Yes." },
      info = {
        "If you do not have the items already, you can buy 6 Planks, 2 Bolts of cloth, and 10 steel nails from Bill's construction shop.",
        "If you do not have the 2 wooden frames you can buy the remaining 14 Planks and 10 Logs from Bill and process them into frames at the sawmill to the south west.",
      },
      text = "Talk to Bill again with the materials in the backpack. (Chat 1)",
      trackerValue = 22,
    },
    {
      id = "s24102",
      text = "Choose a name for the dog to finish the quest. (Chat ~)",
      trackerValue = 23,
    },
    {
      id = "s24103",
      info = { "You do not require the half meat pie or sausage any longer and they can be destroyed." },
      text = "Quest complete!",
      trackerValue = 24,
    },
  },
  spec = "1.0",
}
