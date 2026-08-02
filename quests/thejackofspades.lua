return {
  id = "thejackofspades",
  title = "The Jack of Spades",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Diamond in the Rough" },
      { title = "Stolen Hearts" },
    },
  },
  rewards = {
    other = {
      "500 Agility XP",
      "500 Construction XP",
      "500 Dungeoneering XP",
      "500 Thieving XP",
      "Access to Menaphos, including district reputation and the shifting tombs beneath its streets",
    },
  },
  steps = {
    {
      id = "s9254",
      dialog = { "Talk about Jack of Spades.", "[Accept Quest]", "Yes." },
      highlights = {
        { id = 15811, coords = { 3291, 3150, 0 }, kind = "npc", name = "Emir Ali Mirza" },
      },
      text = "Talk to Emir Ali Mirza in Al Kharid palace to begin the quest. (Chat 1-OK-1)",
      trackerValue = 0,
    },
    { id = "s9255", dialog = { "No more questions." }, text = "Go upstairs and talk to Osman. (Chat 5)", trackerValue = 1 },
    {
      id = "s9256",
      dialog = { "I know all I need - let's go!" },
      text = "Climb the north-west staircase to the roof and talk to Grand Vizier Hassan. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s9257",
      dialog = { "Yes, let's go!" },
      text = "Dismiss any follower and unequip the item in your main and off-hand slots. Talk to Grand Vizier Hassan. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s9258",
      dialog = { "Yes." },
      text = "Talk to Hassan while on the carpet to teleport to Menaphos. (Chat 1)",
      trackerValue = 4,
    },
    { id = "s9259", text = "Follow Hassan into the city.", trackerValue = 5 },
    {
      id = "s9260",
      dialog = { "Talk about Jack of Spades." },
      text = "Talk to Hassan to meet Grand Vizier Ehsan, the Menaphos merchant. (Chat 1) The Jack of Spades appears, steals something from Ehsan and escapes.",
      trackerValue = 6,
    },
    { id = "s9261", text = "Talk to the Menaphite Guard", trackerValue = 7 },
    {
      id = "s9262",
      text = "Go to the Shifting Tombs (centre of the market square to the east) and travel to the Port district. Right click shifting tombs to quick travel.",
      trackerValue = 8,
    },
    {
      id = "s9263",
      text = "Talk to 'Admiral' Wadud (Ports) in The Golden Scarab Inn just north.",
      trackerValue = 9,
    },
    {
      id = "s9264",
      text = "Return to Shifting Tombs and right-click Travel to Imperial District.",
      trackerValue = 10,
    },
    {
      id = "s9265",
      text = "Speak to Commander Akhomet (Imperial) in front of the entrance to the Great Pyramid.",
      trackerValue = 11,
    },
    {
      id = "s9266",
      text = "Use Shifting Tombs again to travel to the Worker district and talk to Batal (Worker) next to the fire pit.",
      trackerValue = 12,
    },
    {
      id = "s9267",
      dialog = { "Why steal from people?", "I've heard enough." },
      text = "Left-click Enter the shifting tombs nearby and speak to the Jack of Spades. Make sure that you have 4 free inventory spaces. (Chat 3-4)",
      trackerValue = 13,
    },
    { id = "s9268", text = "Exit the shifting tombs.", trackerValue = 14 },
    {
      id = "s9269",
      text = "Referencing above locations, return the four stolen items to their respective districts (right click shifting tombs to quick travel).",
      trackerValue = 15,
    },
    { id = "s9270", dialog = { "Talk about Jack of Spades." }, text = "Return to Hassan. (Chat 1)", trackerValue = 16 },
    { id = "s9271", text = "Quest complete!", trackerValue = 17 },
    {
      id = "s9272",
      text = "Before you leave the city, make sure to activate the Menaphos lodestone.",
      trackerValue = 18,
    },
  },
  spec = "1.0",
}
