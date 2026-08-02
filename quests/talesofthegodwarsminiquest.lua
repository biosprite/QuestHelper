return {
  id = "talesofthegodwarsminiquest",
  title = "Tales of the God Wars (miniquest)",
  members = false,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Constitution", level = 70, text = "70 Constitution" },
    },
    other = {
      { text = "Access to the God Wars Dungeon" },
      { text = "Ability to enter Morytania" },
      { text = "60 Strength or 60 Agility" },
    },
  },
  recommended = {
    items = {
      { name = "Level 70 in all combat stats" },
      { id = 27094, name = "Desert amulet 2 or better to teleport to Nardah" },
      { name = "Remora's necklace to teleport to Mature Grotworms" },
      { id = 41076, name = "Tokkul-Zo or Portable fairy ring" },
      { id = 21576, name = "Drakan's medallion" },
      {
        oneOf = { { id = 31665, name = "God wars teleport" }, { id = 20175, name = "Trollheim tablet" } },
        name = "A God wars teleport or Trollheim tablet",
      },
      { id = 31075, name = "The Shard of Zaros or any Zamorak-aligned item" },
      { name = "War's Blessing 1 for faster access to the Barrows chest" },
      { name = "Combat Equipment" },
      { name = "Food" },
    },
  },
  enemies = {
    { name = "Optional: Eight Barrows Brothers (level 150)" },
    { name = "40 Godwars Monsters aligned with Zamorak" },
    { name = "K'ril Tsutsaroth (level 650)" },
    { name = "20 Grotworms (level 63)" },
    { name = "20 Mature grotworms (level 98)" },
  },
  rewards = {
    other = {
      "Magic lamp (30,000 Attack or Strength or Defence or Constitution or Ranged or Magic or Prayer or Summoning or Slayer or Divination XP - requires level 50)",
      "25x The Heart teleport",
      "Anima crystal.",
    },
  },
  steps = {
    {
      id = "s11654",
      dialog = { "[Accept Quest]", "[Continue...]", "[More...]", "Goodbye." },
      text = "Talk to The Curator at the Heart of Gielinor, north of the Agility Pyramid (fairy code DLQ and run southwest). (Chat OK-2-4-3) Make sure to have at least 4 open inventory spots.",
      trackerValue = 0,
    },
    {
      id = "s11655",
      text = "Be sure to bring the chapters with you to fill them.",
      trackerValue = 1,
    },
    {
      id = "s11656",
      text = "For chapter #1, collect 20 memory fragments (the green orbs, not the purple ones) at the Incandescent wisp Divination spot, south of the Poison Waste in Isafdar, west of Castle Wars (fairy code BKP and run west). This will grant 250 Divination XP each, 5,000 Divination XP in total.",
      trackerValue = 2,
    },
    {
      id = "s11657",
      text = "For chapter #2, use the empty chapter on the Barrows reward chest. This step will grant you 5,000 Summoning XP.",
      trackerValue = 3,
    },
    {
      id = "s11658",
      text = "For chapter #3, kill 40 Zamorak creatures in the God Wars Dungeon to gain access to K'ril Tsutsaroth (killcount is not required if Totem of Intimidation is active on Anachronia). Kill K'ril Tsutsaroth once at the God Wars Dungeon (practice or hard mode also count).",
      trackerValue = 4,
    },
    {
      id = "s11659",
      text = "For chapter #4, kill 20 each of young grotworms, grotworms, and mature grotworms in any order at the Grotworm Lair, the entrance of which is at the White Knight Camp, west of Port Sarim. Return to the Heart of Gielinor.",
      trackerValue = 5,
    },
    {
      id = "s11660",
      dialog = { "Add the chapters to the tome." },
      text = "Read the floating tome to deposit the chapters. (Chat 2)",
      trackerValue = 6,
    },
    {
      id = "s11661",
      dialog = { "Yes.", "[More...]", "Final memory." },
      text = "Read the tome again and select the final memory; watch the cutscene. You do not have to watch the other memories. (Chat 1-4-2)",
      trackerValue = 7,
    },
    { id = "s11662", text = "Talk to The Curator.", trackerValue = 8 },
    { id = "s11663", text = "Miniquest complete!", trackerValue = 9 },
  },
  spec = "1.0",
}
