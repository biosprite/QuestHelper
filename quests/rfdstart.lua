return {
  id = "r_f_d_start",
  title = "R F D Start",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Cooks Assistant" },
    },
    skills = {
      { level = 10, skill = "Cooking" },
    },
  },
  itemsRequired = {
    { id = 221, name = "Eye of newt" },
    { id = 1909, name = "Greenman's ale" },
    { id = 2518, name = "Rotten tomato" },
    { id = 592, name = "Ashes" },
    { id = 2084, name = "Fruit blast" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "Access to the Culinaromancer's Chest" },
  },
  sections = {
    {
      requirements = {
        { id = 221, name = "Eye of newt" },
        { id = 1909, name = "Greenman's ale" },
        { id = 2518, name = "Rotten tomato" },
        { id = 592, name = "Ashes" },
        { id = 2084, name = "Fruit blast" },
      },
      steps = { "talkToCook", "useAshesOnFruitBlast", "talkToCookAgain", "enterDiningRoom" },
      name = "Help the Cook",
    },
  },
  stepDefs = {
    enterDiningRoom = {
      id = "enterDiningRoom",
      highlights = {
        { coords = { 3207, 3217, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOOR" },
      },
      text = "Enter the Lumbridge Castle dining room.",
    },
    talkToCook = {
      id = "talkToCook",
      dialog = {
        "Do you have any other quests for me?",
        "Angry! It makes me angry!",
        "I don't really care to be honest.",
        "What seems to be the problem?",
        "YES",
      },
      highlights = {
        { coords = { 3209, 3215, 0 }, kind = "npc", name = "COOK" },
      },
      requires = {
        { id = 221, name = "Eye of newt" },
        { id = 1909, name = "Greenman's ale" },
        { id = 2518, name = "Rotten tomato" },
        { id = 592, name = "Ashes" },
        { id = 2084, name = "Fruit blast" },
      },
      text = "Talk to the Lumbridge Cook.",
    },
    talkToCookAgain = {
      id = "talkToCookAgain",
      dialog = { "About those ingredients you wanted for the banquet..." },
      highlights = {
        { coords = { 3209, 3215, 0 }, kind = "npc", name = "COOK" },
      },
      requires = {
        { id = 221, name = "Eye of newt" },
        { id = 1909, name = "Greenman's ale" },
        { id = 2518, name = "Rotten tomato" },
        { id = 7497, name = "Dirty blast" },
      },
      text = "Talk to the Lumbridge Cook with the required items.",
    },
    useAshesOnFruitBlast = {
      id = "useAshesOnFruitBlast",
      requires = {
        { id = 592, name = "Ashes" },
        { id = 2084, name = "Fruit blast" },
      },
      text = "Use ashes on the fruit blast.",
    },
  },
  steps = {
    { id = "talkToCook", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToCookAgain",
          when = {
            { has = 7497 },
          },
        },
        { id = "useAshesOnFruitBlast", when = {} },
      },
      trackerValue = 1,
    },
    { id = "enterDiningRoom", trackerValue = 2 },
  },
  spec = "1.0",
}
