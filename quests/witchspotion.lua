return {
  id = "witch_s_potion",
  title = "Witch's Potion",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "HETTY" },
  itemsRequired = {
    { id = "ONION", name = "Onion" },
    { id = "BURNT_MEAT", name = "Burnt meat" },
    { id = "EYE_OF_NEWT", name = "Eye of newt" },
  },
  enemies = {
    { name = "Rat (level 1)" },
  },
  rewards = { questPoints = 0, experience = {}, other = { "1 Quest Point", "325 Magic XP" } },
  sections = {
    { steps = { "talkToWitch" }, name = "Starting off" },
    { steps = { "killRat" }, name = "Getting a rat's tail" },
    {
      requirements = {
        { id = "RATS_TAIL", name = "Rat's tail" },
        { id = "ONION", name = "Onion" },
        { id = "BURNT_MEAT", name = "Burnt meat" },
        { id = "EYE_OF_NEWT", name = "Eye of newt" },
      },
      steps = { "returnToWitch" },
      name = "Make the potion",
    },
  },
  stepDefs = {
    killRat = {
      id = "killRat",
      highlights = {
        { coords = { 2956, 3193, 0 }, kind = "npc", name = "RAT_INDOORS" },
      },
      requires = {
        { id = "RATS_TAIL", name = "Rat's tail" },
      },
      text = "Kill a rat in the house to the west for a rat tail.",
    },
    returnToWitch = {
      id = "returnToWitch",
      highlights = {
        { coords = { 2968, 3205, 0 }, kind = "npc", name = "HETTY" },
      },
      requires = {
        { id = "ONION", name = "Onion" },
        { id = "EYE_OF_NEWT", name = "Eye of newt" },
        { id = "BURNT_MEAT", name = "Burnt meat" },
        { id = "RATS_TAIL", name = "Rat's tail" },
      },
      text = "Bring the ingredients to Hetty.",
    },
    talkToWitch = {
      id = "talkToWitch",
      dialog = { "I am in search of a quest.", "Yes." },
      highlights = {
        { coords = { 2968, 3205, 0 }, kind = "npc", name = "HETTY" },
      },
      requires = {
        { id = "ONION", name = "Onion" },
        { id = "EYE_OF_NEWT", name = "Eye of newt" },
        { id = "BURNT_MEAT", name = "Burnt meat" },
      },
      text = "Talk to Hetty in Rimmington.",
    },
  },
  steps = {
    { id = "talkToWitch", trackerValue = 0 },
    {
      rules = {
        {
          id = "returnToWitch",
          when = {
            { has = "RATS_TAIL" },
          },
        },
        { id = "killRat", when = {} },
      },
      trackerValue = 1,
    },
    {
      highlights = {
        { coords = { 2967, 3205, 0 }, kind = "object", name = "HETTYCAULDRON" },
      },
      text = "Drink from the cauldron to finish off the quest.",
      trackerValue = 2,
    },
  },
  spec = "1.0",
}
