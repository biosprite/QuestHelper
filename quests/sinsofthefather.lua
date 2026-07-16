return {
  id = "sinsofthefather",
  title = "Sins of the Father",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Crafting", level = 85, text = "85 Crafting" },
      { skill = "Smithing", level = 85, text = "85 Smithing" },
    },
    quests = {
      { title = "Desperate Measures" },
      { title = "Desperate Times" },
      { title = "The Needle Skips" },
      { title = "You Are It" },
    },
    other = {
      { text = "Complete the base camp tutorial on Anachronia" },
      { text = "At least one of the following requirements:" },
      { text = "85 Runecrafting Runecrafting" },
      { text = "85 Invention Invention" },
    },
  },
  rewards = { other = { "Access to the Effigy Incubator" } },
  steps = {
    {
      id = "s7580",
      text = "Talk to Mr Mordaut at the Anachronia base camp. (Chat 1-1-OK)",
      trackerValue = 0,
    },
    {
      id = "s7581",
      text = "Talk to either Eliza or Alpheus south of the lodestone. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s7582",
      text = "Exit Anachronia base camp to the north down the stairs, not via the Agility shortcut.",
      trackerValue = 2,
    },
    {
      id = "s7583",
      text = "Continue north up the first set of stairs and investigate the bottom part of the dragonkin statue to your immediate west.",
      trackerValue = 3,
    },
    {
      id = "s7584",
      text = 'If a message appears telling you to complete this very quest, go back the open area between the two flights of stairs (by the entrance to Kerapac\'s laboratory until you trigger a dialogue about something "out of place".',
      trackerValue = 4,
    },
    {
      id = "s7585",
      text = "You must also trigger another dialogue in front of the statue itself about the statue looking different before you can enter the statue.",
      trackerValue = 5,
    },
    { id = "s7586", text = "Enter the door.", trackerValue = 6 },
    { id = "s7587", text = "Talk to Vicendithas (Chat 2-2-1).", trackerValue = 7 },
    { id = "s7588", text = "Talk to Vicendithas again.", trackerValue = 8 },
    { id = "s7589", text = "Collect 20 resources from one of the nodes.", trackerValue = 9 },
    {
      id = "s7590",
      text = "A chat box will appear. Confirm it or you won't be able to continue dialogue with Vicendithas.",
      trackerValue = 10,
    },
    { id = "s7591", text = "Collect an effigy casing from the middle.", trackerValue = 11 },
    { id = "s7592", text = "Another chat box will appear. Confirm it too", trackerValue = 12 },
    { id = "s7593", text = "Talk to Vicendithas.", trackerValue = 13 },
    {
      id = "s7594",
      text = "Go to Kerapac's workbench and construct the effigy.",
      trackerValue = 14,
    },
    { id = "s7595", text = "Talk to Vicendithas.", trackerValue = 15 },
    { id = "s7596", text = "Turn the valves in the order instructed.", trackerValue = 16 },
    {
      id = "s7597",
      text = "Interact with the incubator hatch to deposit the effigy.",
      trackerValue = 17,
    },
    { id = "s7598", text = "Interact with the incubator hatch again.", trackerValue = 18 },
    { id = "s7599", text = "Talk to Vicendithas.", trackerValue = 19 },
    {
      id = "s7600",
      text = "Talk to Vicendithas again after ending the tutorial.",
      trackerValue = 20,
    },
  },
  spec = "1.0",
}
