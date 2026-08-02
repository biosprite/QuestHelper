return {
  id = "fieldofscreams",
  title = "Field of Screams",
  members = false,
  questPoints = 0,
  itemsRequired = {
    { name = "A Scary Outfit" },
  },
  recommended = {
    items = {
      { id = 22332, name = "Wicked hood" },
      { id = 49429, name = "Archaeology journal" },
    },
  },
  rewards = {
    other = {
      "The Horsemen's Uniform of chosen captain",
      "Horses the chicken pet, themed around chosen captain",
      "Title for chosen captain",
      "10,000 spooky tokens (capable of surpassing the soft cap of 150,000 spooky tokens)",
      "Emotes from the previous Halloween events (if not unlocked)",
      "Ability to hand in clan confections for further rewards",
    },
  },
  steps = {
    {
      id = "s11806",
      dialog = { "[Accept Quest]" },
      text = "Talk to Death, Famine, Frank, Pestilence, or War in the Harvest Hollow. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s11807",
      text = "Wear or enable as a cosmetic override four components from the table at this step. If wearing an item, you must not override its slot with a cosmetic override.",
      trackerValue = 1,
    },
    {
      id = "s11808",
      dialog = { "Yes.", "Can you check my outfit?" },
      info = { "This choice will affect the quest's rewards." },
      text = "Talk again to one of Death, Famine, Frank, Pestilence, or War. (Chat 1-1)",
      trackerValue = 2,
    },
    {
      id = "s11809",
      text = "Talk to the clan representative just outside of Gertrude's house.",
      trackerValue = 3,
    },
    { id = "s11810", text = "Talk to Gertrude.", trackerValue = 4 },
    { id = "s11811", text = "Talk to the clan representative again.", trackerValue = 5 },
    {
      id = "s11812",
      text = "Talk to the clan representative in the 2nd floor^([US]) of the east side of the White Knights' Castle outside the room where Sir Renitee and Ambassador Spanfipple are.",
      trackerValue = 6,
    },
    { id = "s11813", text = "Talk to Ambassador Spanfipple.", trackerValue = 7 },
    {
      id = "s11814",
      info = {
        "The correct suits of armour in this step and following steps periodically say Teehee! and are marked with a quest icon in their tooltip.",
      },
      text = "Head back downstairs, go to the west stairs of the castle, go upstairs, and investigate the suit of armour.",
      trackerValue = 8,
    },
    {
      id = "s11815",
      text = "Head back downstairs, climb the ladder on the north-east side of the castle to get to the 3rd floor^([US]). Investigate the suit of armour.",
      trackerValue = 9,
    },
    {
      id = "s11816",
      dialog = { ". Trick" },
      text = "Go downstairs back to 1st floor^([US]), then head to the east side to investigate the suit of armour. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s11817",
      text = "Go up the ladder to the east and talk to Ambassador Spanfipple.",
      trackerValue = 11,
    },
    { id = "s11818", text = "Talk to the clan representative.", trackerValue = 12 },
    {
      id = "s11819",
      text = "Talk to the clan representative on the 2nd floor^([US]) of Lumbridge Castle outside Duke Horacio's room.",
      trackerValue = 13,
    },
    {
      id = "s11820",
      text = "Read duke's dream diary on a table in the south-eastern corner of the room.",
      trackerValue = 14,
    },
    { id = "s11821", text = "Talk to the cook downstairs.", trackerValue = 15 },
    {
      id = "s11822",
      dialog = { "Yes." },
      text = "Talk to any examiner in Exam Centre for a quiz. (Chat 1)",
      trackerValue = 16,
    },
    {
      id = "s11823",
      info = {
        '"How many legs do dragons have?" (Chat 2)',
        '"True or false: bronze, silver and mithril are all types of ferrous dragon." (Chat 2)',
        '"What are the three main classifications of dragon?" (Chat 3)',
        '"Which of these is the weakest type of dragon?" (Chat 1)',
        '"Which of these would not protect you against dragonfire?" (Chat 3)',
      },
      text = "Answer three questions correctly. Be cautious as they are randomly selected and not in any order.",
      trackerValue = 17,
    },
    { id = "s11824", text = "Talk to the cook.", trackerValue = 18 },
    { id = "s11825", text = "Talk to Duke Horacio.", trackerValue = 19 },
    { id = "s11826", text = "Talk to the clan representative.", trackerValue = 20 },
    {
      id = "s11827",
      text = "Talk to the captain you chose earlier in Harvest Hollow (either Death, Famine, Frank, Pestilence, or War).",
      trackerValue = 21,
    },
    {
      id = "s11828",
      text = "If you haven't completed Maize Maze before go do the maze then talk to the captain you chose earlier.",
      trackerValue = 22,
    },
    { id = "s11829", text = "Quest Complete!", trackerValue = 23 },
  },
  spec = "1.0",
}
