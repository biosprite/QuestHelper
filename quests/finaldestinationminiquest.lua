return {
  id = "finaldestinationminiquest",
  title = "Final Destination (miniquest)",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Impressing the Locals" },
      { title = "Tuai Leit's Own (miniquest)" },
      { title = "Harbinger (miniquest)" },
      { title = "Ghosts from the Past (miniquest)" },
      { title = "Damage Control (miniquest)" },
    },
  },
  recommended = {
    items = {
      { name = "Food and combat equipment" },
    },
  },
  enemies = {
    { name = "Enemies with life points and attacks that scale to your level." },
    { name = "3 Zyclops cannoneers (level 93)" },
    { name = "6 zombies (level 93)" },
    { name = "2 skeletons (level 93)" },
    { name = "2 zyclopes (level 93)" },
    { name = "Captain Cora" },
  },
  rewards = {
    other = {
      "2,000 chimes",
      "10 taijitu",
      "1 large combat XP lamp (Attack, Strength, Defence, Constitution, Ranged, Magic, Necromancy, Prayer, or Summoning)",
      "Goshima teleport tablet unlocked in the Waiko Reward Shop",
      "Title [Name] of the Arc",
    },
  },
  steps = {
    {
      id = "s11790",
      dialog = { "Final Destination miniquest.", "[Accept Quest]", "Yes." },
      text = "Talk to Lookout Ekahi (if you have just completed the previous miniquests you may need to relog for the chat option to show up). (Chat 1-OK-1)",
      trackerValue = 0,
    },
    { id = "s11791", text = "Fire the cannon.", trackerValue = 1 },
    { id = "s11792", text = "Climb the ladder.", trackerValue = 2 },
    { id = "s11793", text = "Kill the Zyclopses.", trackerValue = 3 },
    { id = "s11794", text = "Climb another ladder.", trackerValue = 4 },
    { id = "s11795", text = "Kill the zombies.", trackerValue = 5 },
    { id = "s11796", text = "Kill the 2 skeletons.", trackerValue = 6 },
    { id = "s11797", text = "Climb the ladder.", trackerValue = 7 },
    { id = "s11798", text = "Kill 2 more Zyclopses.", trackerValue = 8 },
    { id = "s11799", text = "Defeat Captain Cora then talk to her.", trackerValue = 9 },
    { id = "s11800", text = "Talk to Captain Cora again.", trackerValue = 10 },
    { id = "s11801", text = "Run east to the gates. Cora will talk to you.", trackerValue = 11 },
    {
      id = "s11802",
      text = "Run southwest to the destroyed colony. Cora will talk to you again.",
      trackerValue = 12,
    },
    {
      id = "s11803",
      text = "Jiangshi will appear between the colony and the gates, talk to Jiangshi.",
      trackerValue = 13,
    },
    { id = "s11804", text = "Talk to Captain Cora.", trackerValue = 14 },
    { id = "s11805", text = "Miniquest Complete!", trackerValue = 15 },
  },
  spec = "1.0",
}
