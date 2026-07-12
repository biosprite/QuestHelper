return {
  id = "inmemoryofthemyrequeminiquest",
  title = "In Memory of the Myreque (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "The Lord of Vampyrium" },
      { title = "The Branches of Darkmeyer" },
      { title = "Legacy of Seergaze" },
      { title = "The Darkness of Hallowvale" },
      { title = "In Aid of the Myreque" },
      { title = "Legends' Quest" },
      { title = "Heroes' Quest" },
      { title = "Shield of Arrav" },
      { title = "Dragon Slayer" },
      { title = "Druidic Ritual" },
      { title = "Lost City" },
      { title = "Merlin's Crystal" },
      { title = "Family Crest" },
      { title = "Underground Pass" },
      { title = "Biohazard" },
      { title = "Waterfall Quest" },
      { title = "Shilo Village" },
      { title = "Jungle Potion" }
    },
    other = {
      { text = "56 quest points" },
      { text = "107 quest points" }
    }
  },
  itemsRequired = {
    { name = "10 blisterwood sickles" },
    { name = "20 Granite (5kg)" },
    { name = "Blamish blue shell (pointed)" },
    { name = "Nail beast nails" },
    { name = "Snakeskin body" },
    { name = "Ivandis flail" },
    { name = "Rune armoured boots" },
    { name = "Mort myre pear" },
    { name = "Moonlight mead" },
    { name = "Blisterwood stake-thrower crossbow" },
    { name = "Histories of the Hallowland" },
    { name = "Holy water" }
  },
  rewards = { other = { "20,000 Construction XP", "10,000 Prayer XP" } },
  steps = {
    { id = "s11154", text = "Talk to Veliaf Hurtz north of Canifis.", trackerValue = 0 },
    {
      id = "s11155",
      text = "Build all ten statues on the statue plinths with two Granite (5kg) for each statue.",
      trackerValue = 1
    },
    {
      id = "s11156",
      text = "Add the following items to each statue along with a blisterwood sickle.",
      trackerValue = 2
    },
    { id = "s11157", text = "Talk to Veliaf Hurtz.", trackerValue = 3 },
    { id = "s11158", text = "Miniquest complete!", trackerValue = 4 }
  },
  spec = "1.0"
}
