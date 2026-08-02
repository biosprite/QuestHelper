return {
  id = "boricstaskiiiminiquest",
  title = "Boric's Task III (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Mining", level = 60, text = "60 Mining" },
    },
    quests = {
      { title = "Boric's Task II (miniquest)" },
      { title = "Boric's Task I (miniquest)" },
      { title = "What's Mine is Yours" },
    },
  },
  recommended = {
    items = {
      { id = 8009, name = "Falador Teleport or activated Falador lodestone" },
    },
  },
  rewards = { other = { "8,000 Mining XP", "24,000 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11877",
      dialog = { "Do you have any Mining tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 17896, coords = { 1559, 5987, 0 }, kind = "npc", name = "Boric" },
      },
      text = "Head down the stairs at Doric's workshop to speak to Boric. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11878",
      dialog = { "Boric sent me here to mine some ores." },
      highlights = {
        { id = 118, coords = { 3021, 3340, 0 }, kind = "npc", name = "Dwarf" },
      },
      text = "Head to the Mining guild. You must speak with one of the dwarves at the guild before mining. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s11879",
      highlights = {
        { coords = { 3035, 9739, 0 }, kind = "tile" },
      },
      info = {
        "It's best if you don't put the ores in an ore box",
        "Boosts and perks such as Varrock (lodestone: Varrock) armour, Shooting Star, and extra ore gained from leveling do count towards the 25 total ores.",
      },
      text = "Mine 10 runite ore and 15 orichalcite ore.",
      trackerValue = 2,
    },
    {
      id = "s11880",
      highlights = {
        { id = 17896, coords = { 1559, 5987, 0 }, kind = "npc", name = "Boric" },
      },
      info = { "The ore can't be in the ore box or noted" },
      text = "Return to Boric with the ore in your inventory.",
      trackerValue = 3,
    },
    { id = "s11881", text = "Miniquest Complete!", trackerValue = 4 },
  },
  spec = "1.0",
}
