return {
  id = "koscheistroublesminiquest",
  title = "Koschei's Troubles (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Blood Runs Deep" },
      { title = "Horror from the Deep" },
      { title = "Dream Mentor" },
      { title = "Glorious Memories" },
      { title = "Ritual of the Mahjarrat" },
      { title = "The Temple at Senntisten" },
      { title = "While Guthix Sleeps" },
      { title = "Hazeel Cult" },
      { title = "Enakhra's Lament" },
      { title = "The Slug Menace" },
      { title = "A Fairy Tale III: Battle at Ork's Rift" },
      { title = "Rocking Out" },
      { title = "A Tail of Two Cats" },
      { title = "Fight Arena" }
    },
    other = {
      { text = "Completed easy, medium, and hard Fremennik achievements" }
    }
  },
  itemsRequired = {
    { id = 15403, name = "Balmung" }
  },
  recommended = {
    items = {
      { id = 51275, name = "Enchanted Lyre" }
    }
  },
  rewards = {
    other = { "Antique lamp (30,000 XP - requires level 75)", "Enhanced Balmung", "Access to additional rewards requiring 90 Strength and 90 Prayer." }
  },
  steps = {
    {
      id = "s11159",
      text = "Talk to Thorvald the Warrior north of Rellekka inside Skulgrimen's Battle Gear. (Chat 3)",
      trackerValue = 0
    },
    { id = "s11160", text = "Climb down the ladder.", trackerValue = 1 },
    { id = "s11161", text = "Items needed: Balmung", trackerValue = 2 },
    { id = "s11162", text = "Talk to Koschei. (Chat 1)", trackerValue = 3 },
    {
      id = "s11163",
      text = "With the Balmung in your inventory, chop down the Blossoming tree north-west of the bridge south of Rellekka.",
      trackerValue = 4
    },
    { id = "s11164", text = "Take the chest from tree stump.", trackerValue = 5 },
    { id = "s11165", text = "Return and talk to Koschei.", trackerValue = 6 },
    { id = "s11166", text = "Open the chest.", trackerValue = 7 },
    { id = "s11167", text = "Inspect the toy ship.", trackerValue = 8 },
    { id = "s11168", text = "Talk to Koschei.", trackerValue = 9 },
    { id = "s11169", text = "Go to the well south-east of the longhall.", trackerValue = 10 },
    { id = "s11170", text = "Use the toy ship on the well.", trackerValue = 11 },
    { id = "s11171", text = "Return and talk to Koschei.", trackerValue = 12 },
    { id = "s11172", text = "Interact with the jewel. (Chat 1)", trackerValue = 13 },
    { id = "s11173", text = "Talk to Koschei. (Chat ~)", trackerValue = 14 },
    {
      id = "s11174",
      text = "For additional completion, talk to Kharshai. (Chat 4-3-1)",
      trackerValue = 15
    },
    {
      id = "s11175",
      text = "Interact blue jewel (Chat 2) (Requires 90 Strength)",
      trackerValue = 16
    },
    { id = "s11176", text = "Talk to Kharshai. (Chat 4-3)", trackerValue = 17 },
    { id = "s11177", text = "Talk to Kharshai again. (Chat 4-3-2)", trackerValue = 18 },
    { id = "s11178", text = "Interact red jewel (Chat 3) (Requires 90 Prayer)", trackerValue = 19 },
    { id = "s11179", text = "Talk to Kharshai. (Chat 4-3)", trackerValue = 20 },
    {
      id = "s11180",
      text = "Repeat the steps once again but make a new memory instead (blue) and the miniquest will be completed",
      trackerValue = 21
    },
    { id = "s11181", text = "Miniquest complete!", trackerValue = 22 }
  },
  spec = "1.0"
}
