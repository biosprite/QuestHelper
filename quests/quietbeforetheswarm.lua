return {
  id = "quietbeforetheswarm",
  title = "Quiet Before the Swarm",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Attack", level = 35, text = "35 Attack" },
      { skill = "Strength", level = 42, text = "42 Strength" }
    },
    quests = {
      { title = "Imp Catcher" },
      { title = "Wanted!" },
      { title = "The Lost Tribe" },
      { title = "Goblin Diplomacy" },
      { title = "Priest in Peril" },
      { title = "Recruitment Drive" },
      { title = "Enter the Abyss (miniquest)" },
      { title = "Rune Mysteries" }
    },
    other = {
      { text = "33 quest points" }
    }
  },
  recommended = {
    items = {
      { id = 13562,
        name = "Quick method of travelling to Void Knights' Outpost, e.g. Void familiar (with Void scrolls (Call to Arms)), Captain's log, or Explorer's ring 3 or 4."
      },
      {
        name = "Falador teleport runes (1 Law rune, 1 water rune, 3 air runes) or tablet or use the Lodestone Network"
      },
      {
        name = "Have no items equipped or in your inventory (You will be required to bank everything during the quest.)"
      }
    }
  },
  enemies = {
    { name = "Torcher (level 45) with no food or prayer (out of body, you cannot die)" },
    { name = "Shifter (level 60) with no food or prayer (out of body, you cannot die)" }
  },
  rewards = { other = { "4,000 Attack XP", "4,900 Strength XP", "Void Knight seal" } },
  steps = {
    {
      id = "s6406",
      info = { "If Slug Menace isn't complete (Chat 2-OK)" },
      text = "Speak to Sir Tiffy Cashien in the Falador Park about the void knights. (Chat 1-OK)",
      trackerValue = 0
    },
    { id = "s6407", text = "Go to the Void Knights' Outpost.", trackerValue = 1 },
    {
      id = "s6408",
      text = "To get there, speak to the Squire on the pier at Port Sarim to travel to the island by ship free of charge. (Chat 3)",
      trackerValue = 2
    },
    {
      id = "s6409",
      text = "Speak to Commodore Matthias in the north-east building.",
      trackerValue = 3
    },
    { id = "s6410", text = "Talk to Captain Tyr just south of the building.", trackerValue = 4 },
    {
      id = "s6411",
      info = {
        "Knight Ami (Chat 4)",
        "Knight Bernard (Chat 3-4)",
        "Knight Diana (Chat 3-4)",
        "Knight Mikhal (Chat 3-4)",
        "Jessika (Chat 4-5)",
        "Mariah (Chat 4)",
        "Mrs Gord (Chat 3-4)",
        "Squire Sam (Chat 1-2)",
        "Terry Gord (Chat 3-4)"
      },
      text = "Talk to the following people about escaping pests. List of npc and chat options are in Additional Information.",
      trackerValue = 5
    },
    { id = "s6412", text = "Talk to Captain Tyr.", trackerValue = 6 },
    {
      id = "s6413",
      text = "Talk to Jessika about the crimes she has committed. (Chat 5-3)",
      trackerValue = 7
    },
    { id = "s6414", text = "Talk to Captain Tyr.", trackerValue = 8 },
    { id = "s6415", text = "Talk to Commodore Matthias.", trackerValue = 9 },
    { id = "s6416", text = "Agree during the cutscene. (Chat 1)", trackerValue = 10 },
    {
      id = "s6417",
      info = { "The centre piece will appear when you have placed the border pieces." },
      text = "Solve the 3x3 slider puzzle. The border helps you find their correct positions.",
      trackerValue = 11
    },
    { id = "s6418", text = "Watch the cutscene.", trackerValue = 12 },
    { id = "s6419", text = "Talk to Commodore Matthias.", trackerValue = 13 },
    {
      id = "s6420",
      info = { "If Slug Menace isn't complete (Chat 2)" },
      text = "Bank all your items, both equipped and in your inventory. Dismiss any pets or familiars and return to Sir Tiffy and talk about Void Knights. (Chat 1)",
      trackerValue = 14
    },
    { id = "s6421", text = "Talk to Commander Korasi. (Chat 1)", trackerValue = 15 },
    {
      id = "s6422",
      text = "Talk to the toll booth to start the puzzle. (Chat 2)",
      trackerValue = 16
    },
    {
      id = "s6423",
      text = "Complete the puzzle by first talking to Bernard and cross with him. (Chat 1)",
      trackerValue = 17
    },
    {
      id = "s6424",
      text = "Talk to the toll booth to send yourself over. (Chat 1-1)",
      trackerValue = 18
    },
    {
      id = "s6425",
      text = "Talk to Ami or Diana and have them cross together. (Chat 2)",
      trackerValue = 19
    },
    {
      id = "s6426",
      text = "Talk to the toll booth to send Bernard over. (Chat 1-1)",
      trackerValue = 20
    },
    { id = "s6427", text = "Talk to Bernard and cross with him. (Chat 1)", trackerValue = 21 },
    {
      id = "s6428",
      text = "Talk to the toll booth to begin the puzzle. (Chat 1)",
      trackerValue = 22
    },
    {
      id = "s6429",
      info = { "Ami - Rigging (Chat 1-4), Sister (Chat 2-4) Shark (Chat 3-2)", "Bernard - Crow's nest (Chat 1-5),Lunch (Chat 2-1), Seaweed (Chat 3-4)", "Diana - Main deck (Chat 1-2), Fighting (Chat 2-5), Seagull (Chat 3-1)", "Korasi - Hold (Chat 1-1), Promotion (Chat 2-3), Pest (Chat 3-5)", "Commodore - Helm (Chat 1-3), Jessika (Chat 2-2), Clouds (Chat 3-3)" },
      text = "Right-click assign the people to the following with the table at this step or read Additional Information.",
      trackerValue = 23
    },
    {
      id = "s6430",
      text = "Completing the puzzle correctly triggers a cutscene.",
      trackerValue = 24
    },
    { id = "s6431", text = "Kill the torcher.", trackerValue = 25 },
    { id = "s6432", text = "Go up the ladder.", trackerValue = 26 },
    { id = "s6433", text = "Kill the shifter and wait for another cutscene.", trackerValue = 27 },
    { id = "s6434", text = "Once teleported, talk to Sir Tiffy.", trackerValue = 28 },
    {
      id = "s6435",
      text = "Speak with Captain Tyr at the Void Knights' Outpost.",
      trackerValue = 29
    },
    { id = "s6436", text = "Quest complete!", trackerValue = 30 }
  },
  spec = "1.0"
}
