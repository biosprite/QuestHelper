return {
  id = "murderontheborder",
  title = "Murder on the Border",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "New Foundations" }
    },
    other = {
      { text = "Must have built Town Hall (Tier 1)" },
      { text = "Must have built Command Centre (Tier 1)" },
      { text = "Must have built Workshop (Tier 1)" },
      { text = "Must have built Chapel (Tier 1)" },
      { text = "Ironmen needs 20 Woodcutting." }
    }
  },
  itemsRequired = {
    { id = 54460, name = "6 stone wall segments" },
    { id = 54848, name = "12 willow frames" },
    { name = "24 limestone bricks for Hardcore Ironmen" },
    { name = "144 willow planks for Hardcore Ironmen" }
  },
  recommended = {
    items = {
      { name = "Combat Gear" },
      { name = "Food" }
    }
  },
  enemies = {
    { name = "One assassin that scales to your combat level (optional)" }
  },
  rewards = {
    other = { "Construction XP lamp (8,000 Construction XP - requires level 40)", "Prismatic XP lamp (3,000 XP - requires level 30)", "Ability to build all three tiers of the Fort Forinthry kitchen." }
  },
  steps = {
    {
      id = "s5296",
      dialog = { "Talk about quests...", "Talk about 'Murder on the Border'.", "Accept Quest", "Any option", "Any option" },
      text = "Talk to Aster in the Town Hall at Fort Forinthry. (Chat 1-1-OK-~-~)",
      trackerValue = 0
    },
    {
      id = "s5297",
      dialog = { "Talk about 'Murder on the Border'." },
      text = "Talk to Bill about building the Kitchen. (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s5298",
      text = "Check plans on the Fort Forinthry blueprints table near Bill and choose Kitchen (Tier 1).",
      trackerValue = 2
    },
    {
      id = "s5299",
      dialog = { "Yes." },
      text = "Build the Kitchen located east of the Town Hall. (Chat 1)",
      trackerValue = 3
    },
    {
      id = "s5300",
      dialog = { "Talk about quests...", "Talk about 'Murder on the Border'." },
      text = "Talk to Aster. (Chat 1-1)",
      trackerValue = 4
    },
    {
      id = "s5301",
      dialog = { "Yes." },
      info = { "Any guest in the western room.(Chat ~)", "Any guest on 3rd floor^[US][US].(Chat ~)", "Any character in the central room 2nd floor^[US][US]. (Chat ~)" },
      text = "Click the light blue portal south of the well to start the cutscene. (Chat 1)",
      trackerValue = 5
    },
    {
      id = "s5302",
      dialog = { "Any option", "Any option", "Any option", "Any option" },
      text = "Watch the cutscene and welcome the guests as they arrive. (Chat ~-~-~-~)",
      trackerValue = 6
    },
    {
      id = "s5303",
      dialog = { "Any option" },
      info = { "Any guest in the western room.", "Any guest on 3rd floor^[US]^[US].", "Any character in the central room. 2nd floor^[US]^[US]. (Chat ~)" },
      text = "Talk to three groups of guests in the Town Hall:",
      trackerValue = 7
    },
    {
      id = "s5304",
      dialog = { "Talk about 'Yes, let's start the feast'." },
      text = "Talk to Aster in the central room on 1st floor^([US]). (Chat 1)",
      trackerValue = 8
    },
    {
      id = "s5305",
      dialog = { "Any option", "Any option", "Any option" },
      info = {
        "(1/8) Go back to the Kitchen and investigate the nut roast located on a table in the south east corner of the room.",
        "(2/8) At the north-west part of the Fort, by the northern gates, investigate the strange satchel beside the rock (southeast of the guards). (Chat ~)",
        "(3/8) Talk to Simon outside of the Town Hall (Chat 2) and Link \"How to Poison Dummies for Dummies\".",
        "(4/8) Investigate the half-buried box in the northeastern corner of the fort.",
        "Detect the poison by investigating the strange satchel again and take a poison detection potion (base). (Chat 1-2)",
        "Search the supply cupboard in the Kitchen and take a hollyhock. (Chat 1-4)",
        "Use the hollyhock on the vial to create an unheated poison detection potion (hollyhock).",
        "Heat the vial on the range.",
        "(5/8) Use the poison detection potion (hollyhock) on the duke's meal (meat pâté) on the dining table. (Chat 2)",
        "(6/8) Talk to King Roald in the Chapel. (Chat 1-1-3)",
        "(7/8) Go to the Command Centre and speak to Duchess Alba (Chat 2), and Link the \"Nut Roast\".",
        "(8/8) Talk to Bianca outside the chapel (Chat 2), and Link the \"Stolen Jewellery\". (Chat ~)"
      },
      text = "Converse with the guests during the feast cutscene. (Chat ~-~-~)",
      trackerValue = 9
    },
    {
      id = "s5306",
      dialog = { "Any option" },
      info = { "The exit can be found north-west of the fort if you need to equip yourself with food and combat gear. Progress is saved. It is a safe death." },
      text = "Once the cutscene is completed, continue the conversation with Aster to obtain a mystery journal. (Chat ~)",
      trackerValue = 10
    },
    {
      id = "s5307",
      info = { "If you die, Princess will kill the assassin for you." },
      text = "(1/8) Go back to the Kitchen and investigate the nut roast located on a table in the southeast corner of the room.",
      trackerValue = 11
    },
    {
      id = "s5308",
      dialog = { "Any option" },
      text = "(2/8) At the north-west part of the Fort, by the northern gates, investigate the strange satchel beside the rock (southeast of the guards). (Chat ~)",
      trackerValue = 12
    },
    {
      id = "s5309",
      dialog = { "Link a clue to Simon." },
      text = "(3/8) Talk to Simon outside of the Town Hall and Link \"How to Poison Dummies for Dummies\". (Chat 2)",
      trackerValue = 13
    },
    {
      id = "s5310",
      info = {
        "(1/8) Speak with King Roald outside by the well. (Chat 1-~)",
        "(2/8) Investigate the wax seal outside the northwestern corner of the Chapel.",
        "(3/8) Speak to Iris in the Workshop (Chat 2) and Link the \"Strange Seal\" to obtain the amulet of spanielspeak clue. (Chat ~)",
        "(4/8) In the Town Hall, investigate the burnt parchment on the floor near the fireplace.",
        "Find the unearthed coffer by talking to Princess, the dog, just east of the stonecutter outside the Workshop (Chat 2) and Link the \"Amulet of Spanielspeak\".",
        "Go to the northwestern corner of the fort next to the ladder and speak to Princess. (Princess will follow you.) Investigate the miscellaneous items that appear.",
        "Stand near Queen Ellamaria outside by the well, then speak to Princess again. Stand at the altar in the chapel, then speak to Princess once again.",
        "(5/8) Investigate the unearthed coffer (which may be underneath Aster, Princess, or your character).",
        "(6/8) Talk to Duchess Alba in the Command Centre. (Chat 1-2-~-3)",
        "Talk to Rodney outside the Workshop and ask about Ellamaria. (Chat 1-2-3)",
        "(7/8) Speak to Queen Ellamaria outside by the well and ask about being friends with Bianca. (Chat 1-2-4)",
        "(8/8) Speak to Rodney again (Chat 2) and Link the \"Scorched Will\", and finish speaking with Aster. (Chat 1)"
      },
      text = "(4/8) Investigate the half-buried box in the northeastern corner of the fort.",
      trackerValue = 14
    },
    {
      id = "s5311",
      dialog = { "Take a vial.", "Leave.", "Take hollyhock.", "Leave.", "Use it on the duke's meat pâté." },
      info = { "Investigate the strange satchel again and take a poison detection potion (base). (Chat 1-2)", "Search the supply cupboard in the Kitchen and take a hollyhock. (Chat 1-4)", "Use the hollyhock on the vial to create an unheated poison detection potion (hollyhock).", "Heat the vial on the range.", "(5/8) Use the poison detection potion (hollyhock) on the duke's meal (meat pâté) on the dining table. (Chat 2)" },
      text = "Detect the poison:",
      trackerValue = 15
    },
    {
      id = "s5312",
      dialog = { "Talk to King Roald.", "Did you notice anything suspicious?", "That's all for now." },
      text = "(6/8) Talk to King Roald in the Chapel. (Chat 1-1-3)",
      trackerValue = 16
    },
    {
      id = "s5313",
      dialog = { "Link a clue to Duchess Alba" },
      text = "(7/8) Go to the Command Centre and speak to Duchess Alba , and Link the \"Nut Roast\". (Chat 2)",
      trackerValue = 17
    },
    {
      id = "s5314",
      dialog = { "Link a clue to Bianca.", "Any option" },
      text = "(8/8) Talk to Bianca outside the chapel , and Link the \"Stolen Jewellery\". (Chat 2)",
      trackerValue = 18
    },
    {
      id = "s5315",
      text = "Ascend to the top floor of the Town Hall and talk to Aster.",
      trackerValue = 19
    },
    {
      id = "s5316",
      info = { "If you die, Princess will kill the assassin for you." },
      text = "Fight the assassin.",
      trackerValue = 20
    },
    { id = "s16999", text = "Talk to Aster after defeating the assassin.", trackerValue = 21 },
    {
      id = "s17000",
      text = "Search the assassin's body for an assassin's letter then talk to Aster.",
      trackerValue = 22
    },
    {
      id = "s17001",
      dialog = { "Talk about the assassin.", "Any option" },
      text = "(1/8) Speak with King Roald outside by the well. (Chat 1-~)",
      trackerValue = 23
    },
    {
      id = "s17002",
      text = "(2/8) Investigate the wax seal outside the northwestern corner of the Chapel.",
      trackerValue = 24
    },
    {
      id = "s17003",
      dialog = { "Link a clue to Iris.", "Any option" },
      text = "(3/8) Speak to Iris in the Workshop and Link the \"Strange Seal\" to obtain the amulet of spanielspeak clue. (Chat 2)",
      trackerValue = 25
    },
    {
      id = "s17004",
      text = "(4/8) In the Town Hall, investigate the burnt parchment on the floor near the fireplace.",
      trackerValue = 26
    },
    {
      id = "s17005",
      dialog = { "Link a clue to Princess." },
      info = { "Talk to Princess, the dog, just east of the stonecutter outside the Workshop and Link the \"Amulet of Spanielspeak\". (Chat 2)", "Go to the northwestern corner of the fort next to the ladder and speak to Princess. (Princess will follow you.)", "Investigate the miscellaneous items that appear.", "Stand near Queen Ellamaria outside by the well, then speak to Princess again.", "Stand at the altar in the chapel, then speak to Princess once again.", "(5/8) Investigate the unearthed coffer (which may be underneath Aster, Princess, or your character)." },
      text = "Find the unearthed coffer:",
      trackerValue = 27
    },
    {
      id = "s17006",
      dialog = { "Talk to Duchess Alba.", "What's your beef with King Roald?", "Any option", "That's all for now." },
      text = "(6/8) Talk to Duchess Alba in the Command Centre. (Chat 1-2-~-3)",
      trackerValue = 28
    },
    {
      id = "s17007",
      dialog = { "Talk to Rodney.", "Ask about Ellamaria.", "That's all for now" },
      text = "Talk to Rodney outside the Workshop and ask about Ellamaria. (Chat 1-2-3)",
      trackerValue = 29
    },
    {
      id = "s17008",
      dialog = { "Talk to Queen Ellamaria.", "I heard you were once friends with Bianca.", "That's all for now." },
      text = "(7/8) Speak to Queen Ellamaria outside by the well and ask about being friends with Bianca. (Chat 1-2-4)",
      trackerValue = 30
    },
    {
      id = "s17009",
      dialog = { "Link a clue to Rodney.", "Yes, I'm ready." },
      text = "(8/8) Speak to Rodney again and Link the \"Scorched Will\", and finish speaking with Aster. (Chat 2)",
      trackerValue = 31
    },
    {
      id = "s17010",
      dialog = { "Any option", "Any option", "Any option", "Any option" },
      text = "Talk to Aster in the courtyard. (Chat ~-~-~-~)",
      trackerValue = 32
    },
    {
      id = "s17011",
      dialog = { "Bianca Dunnet", "Any option" },
      text = "Identify the murderer as Bianca. (Chat 5-~)",
      trackerValue = 33
    },
    {
      id = "s17012",
      dialog = { "End the banquet." },
      text = "Talk to King Roald. (Chat 1)",
      trackerValue = 34
    },
    {
      id = "s17013",
      dialog = { "Talk about quests...", "Talk about 'Murder on the Border'.", "Any option" },
      text = "Talk to Aster in the Town Hall. (Chat 1-1-~)",
      trackerValue = 35
    },
    {
      id = "s17014",
      dialog = { "Any option" },
      text = "Talk to Rodney in the Kitchen. (Chat ~)",
      trackerValue = 36
    },
    { id = "s17015", text = "Quest complete!", trackerValue = 37 }
  },
  spec = "1.0"
}
