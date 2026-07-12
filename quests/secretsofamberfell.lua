return {
  id = "secretsofamberfell",
  title = "Secrets of Amberfell",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Slayer", level = 28, text = "28 Slayer" },
      { skill = "Hunter", level = 32, text = "32 Hunter" },
      { skill = "Herblore", level = 35, text = "35 Herblore" },
      { skill = "Construction", level = 30, text = "30 Construction" }
    },
    quests = {
      { title = "Hearts of Sanguine" }
    }
  },
  itemsRequired = {
    { id = 954, name = "2 Ropes" },
    { id = 1511, name = "10 Logs (Any of the Same Kind)" },
    { id = 56392, name = "20 Nails (Any of the Same Kind)" },
    { id = 10010, name = "A Butterfly Net" },
    { oneOf = { { id = 10029, name = "Teasing Stick" }, { id = 10092, name = "Ferret" } }, name = "A Teasing Stick or Ferret" },
    { id = 9085, name = "An Empty Vial" },
    { name = "Antisanguine Potions" },
    { name = "Havensilver Weapon" }
  },
  recommended = {
    items = {
      { name = "Food" },
      { name = "Combat Gear" }
    }
  },
  enemies = {
    { name = "[lvl 42] Vampyres" },
    { name = "[lvl 35] Sanguine Crawlers" }
  },
  rewards = {
    other = {
      "Combat XP Lamp of 2,500xp (lvl 30 or Above)",
      "Herblore XP Lamp 2,500xp (lvl 35 or Above)",
      "Construction XP Lamp 2,500xp (lvl 30 or Above)",
      "Hunter XP Lamp 2,500xp (lvl 32 or Above)",
      "Summoning XP Lamp 2,500xp (lvl 30 or Above)",
      "Inanna's Gift",
      "Access to Amberfell and the Moonrise Temple"
    }
  },
  steps = {
    {
      id = "s25484",
      dialog = { "Start 'Secrets of Amberfell'.", "Accept Quest" },
      text = "Talk to the ranger next to the bridge south of Hollow Hill. (Chat 1-OK)",
      trackerValue = 0
    },
    {
      id = "s25485",
      dialog = { "Talk about 'Secrets of Amberfell'." },
      text = "Take the S.O.S. note to Adam in Wendlewick. (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s25486",
      dialog = { "Continue 'Secrets of Amberfell'." },
      text = "Go back and talk to the ranger with 2 ropes, 20 nails and 10 logs of the same kind to repair the bridge. (Chat 1)",
      trackerValue = 2
    },
    {
      id = "s25487",
      dialog = { "Talk about 'Secrets of Amberfell'." },
      info = { "Be sure to complete the second set of dialogue when Anya spawns in to continue the quest" },
      text = "Go back and talk to Adam to report the findings. (Chat 1)",
      trackerValue = 3
    },
    { id = "s25488", text = "Return to the bridge and cross to the other side.", trackerValue = 4 },
    { id = "s25489", text = "Head south to trigger a cutscene with Inanna.", trackerValue = 5 },
    {
      id = "s25490",
      text = "Continue east and speak to Sorrel next to the well.",
      trackerValue = 6
    },
    { id = "s25491", text = "Talk to Inanna, north of the well.", trackerValue = 7 },
    {
      id = "s25492",
      dialog = { "Are these your pumpkins?", "Can you tell me where everyone was last night?", "Bye." },
      text = "Talk to Rowan, south of the well. (Chat 1-3-4)",
      trackerValue = 8
    },
    {
      id = "s25493",
      dialog = { "I'm looking for someone who contacted Wendlewick.", "Bye." },
      info = { "She may be outside the house if the door is left open" },
      text = "Talk to Heather, in the house to the southwest. (Chat 2-4)",
      trackerValue = 9
    },
    {
      id = "s25494",
      dialog = { "I'm looking for someone who contacted Wendlewick.", "Can you tell me where everyone was last night?", "Bye." },
      text = "Talk to Fern, to the north-east of the well. (Chat 2-3-4)",
      trackerValue = 10
    },
    {
      id = "s25495",
      dialog = { "I'm looking for someone who contacted Wendlewick.", "Can you tell me where everyone was last night?", "Bye." },
      text = "Talk to Heywood, who roams around Amberfell. (Chat 2-3-4)",
      trackerValue = 11
    },
    {
      id = "s25496",
      dialog = { "Can you tell me where everyone was last night?", "Bye." },
      text = "Talk to Ash, at the barricade to the south-east. (Chat 3-4)",
      trackerValue = 12
    },
    {
      id = "s25497",
      dialog = { "I'm just here to help.", "I'll leave you be, then." },
      text = "Talk to Sorrel. (Chat 1-3)",
      trackerValue = 13
    },
    {
      id = "s25498",
      text = "Open the deduction notes, select the deductions with the table provided, and check deductions when populated.{{table|border:#5a4a3a|hbg:#2a2318|htx:#c4a87a|ebg:#1e1a14|obg:#2a2318|Person|Location|Action||Fern|in the woods|gathering mushrooms||Ash|by the river|sending the message||Heather|in someone's house|arguing with Sorrel||Rowan|in the vegetable patch|tending the pumpkins||Heywood|on patrol|guarding the village}}",
      trackerValue = 14
    },
    { id = "s25499", text = "Talk to Ash.", trackerValue = 15 },
    {
      id = "s25500",
      dialog = { "Yes." },
      text = "Go north to the temple and continue *Secrets of Amberfell* on the quest marker outside. (Chat 1)",
      trackerValue = 16
    },
    {
      id = "s25501",
      dialog = { "I've heard enough. (Continue quest)", "What do you want from me? (Continue quest)", "Say nothing. (Continue quest)", "Any option" },
      text = "Talk to Ash and progress through the dialogue. (Chat 4-5-4-~)",
      trackerValue = 17
    },
    {
      id = "s25502",
      info = { "Kill the Sanguine crawlers first. Avoid the *special attacks* by moving out of the blue box when it appears.", "You must use Inanna's *special move* to finish when you get a wave of only Sanguine crawlers, or the fight will continue indefinitely." },
      text = "Talk to Inanna and fight waves of level 42 vampyres and Sanguine crawlers",
      trackerValue = 18
    },
    { id = "s25503", text = "Talk to Inanna after the fight.", trackerValue = 19 },
    { id = "s25504", text = "Go back and talk to Sorrel in Amberfell.", trackerValue = 20 },
    {
      id = "s25505",
      dialog = { "Continue 'Secrets of Amberfell'." },
      text = "Go to Anya's camp, south-east of the Shrine to Inanna, and talk to Anya. (Chat 1)",
      trackerValue = 21
    },
    {
      id = "s25506",
      dialog = { "Talk about 'Secrets of Amberfell'." },
      text = "Talk to Shrine Tender Joanna to receive a blessed rabbit snare and a spirit jar. (Chat 1)",
      trackerValue = 22
    },
    {
      id = "s25507",
      dialog = { "Talk about 'Secrets of Amberfell'." },
      text = "South-east of Anya's camp, talk to Mossbrain at the goblin camp. (Chat 1)",
      trackerValue = 23
    },
    {
      id = "s25508",
      dialog = { "Talk about 'Secrets of Amberfell'." },
      text = "Talk to him again with 5 cooked fish to receive the offering bowl. (Chat 1)",
      trackerValue = 24
    },
    {
      id = "s25509",
      text = "Go to Highweald Forest, north of Wendlewick, and search a hollow tree (found at the Hunter icons (Hunter Training) on the minimap) to spawn spirit moths.",
      trackerValue = 25
    },
    {
      id = "s25510",
      text = "With your butterfly net equipped, catch 5 spirit moths.",
      trackerValue = 26
    },
    {
      id = "s25511",
      info = { "The easiest method is to lay the snare directly in front of a burrow and spam-clicking another burrow." },
      text = "South-west of the Shrine to Inanna, lay the blessed rabbit snare and, using your teasing stick, flush the Jackalope burrows until you catch a Jackalope.",
      trackerValue = 27
    },
    {
      id = "s25512",
      dialog = { "Talk about 'Secrets of Amberfell'." },
      text = "Go back and talk to Joanna. (Chat 1)",
      trackerValue = 28
    },
    {
      id = "s25513",
      dialog = { "Yes" },
      text = "Pray at the Altar of Inanna to enter Inanna's den. (Chat 1)",
      trackerValue = 29
    },
    {
      id = "s25514",
      dialog = { "Move on. (Continue quest)", "Let's do it." },
      text = "Talk to Inanna. (Chat 2-3)",
      trackerValue = 30
    },
    { id = "s25515", text = "Talk to Anya to receive a vial of blood.", trackerValue = 31 },
    {
      id = "s25516",
      dialog = { "Talk about 'Secrets of Amberfell'.", "Any option", "I'll get going on that, then. (Continue quest)" },
      text = "Go to the top of the Wendlewick lighthouse and talk to Esther. (Chat 1-~-2)",
      trackerValue = 32
    },
    {
      id = "s25517",
      text = "Combine your antisanguine (3) potion with the vial of blood.",
      trackerValue = 33
    },
    {
      id = "s25518",
      text = "Return to Inanna's den and use the empowered antisanguine on Inanna.",
      trackerValue = 34
    },
    {
      id = "s25519",
      dialog = { "Any option", "Yes." },
      text = "Talk to Inanna. (Chat ~-1)",
      trackerValue = 35
    },
    {
      id = "s25520",
      dialog = { "Any option", "Any option" },
      text = "Go back and talk to Sorrel. (Chat ~-~)",
      trackerValue = 36
    },
    { id = "s25521", text = "Quest complete!", trackerValue = 37 }
  },
  spec = "1.0"
}
