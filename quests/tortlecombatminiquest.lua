return {
  id = "tortlecombatminiquest",
  title = "Tortle Combat (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Construction", level = 40, text = "40 Construction" },
      { skill = "Farming", level = 17, text = "17 Farming" }
    }
  },
  itemsRequired = {
    { name = "16 regular planks" },
    { id = 4820, name = "60 iron nails" },
    { id = 5418, name = "Empty sack" },
    { id = 1783, name = "2 buckets of sand" },
    { id = 954, name = "3 ropes" },
    { name = "Adult or elder common brown rabbit" },
    { id = 43949, name = "Dense honeycomb" },
    { id = 1971, name = "Kebab" },
    { id = 563, name = "2 law runes" },
    { id = 1761, name = "Soft clay" },
    { name = "1 empty inventory space" }
  },
  recommended = {
    items = {
      { id = 14753, name = "Varrock teleport" },
      { name = "Teleport to get to the Grand Exchange" }
    }
  },
  rewards = {
    other = { "10,000 Construction XP lamp", "1,000 Farming XP lamp", "1,000 Magic XP lamp", "A ninja hood cosmetic override" }
  },
  steps = {
    {
      id = "s11352",
      text = "Items required Items from the tool belt are not listed unless they do not work or are not automatically added. 16 planks (other types of planks will not work; can be inside a plank box), 60 iron nails (higher level nails will not work), Empty sack, 2 buckets of sand, 3 ropes, Adult or elder common brown rabbit, Dense honeycomb, Kebab, 2 law runes, Soft clay",
      trackerValue = 0
    },
    {
      id = "s11353",
      text = "Talk to Postie Pete-za by the entrance to Varrock Sewers with at least 1 free inventory space. (Chat OK)",
      trackerValue = 1
    },
    { id = "s11354", text = "Open the manhole and enter the Varrock Sewers.", trackerValue = 2 },
    { id = "s11355", text = "Go east and squeeze through the pipe.", trackerValue = 3 },
    { id = "s11356", text = "Talk to Wolfgang. (Chat 4-1)", trackerValue = 4 },
    {
      id = "s11357",
      text = "Talk to the Varrock estate agent. He is located in a building just north of the sewer entrance. (Chat 1)",
      trackerValue = 5
    },
    { id = "s11358", text = "Return to Wolfgang. (Chat 1)", trackerValue = 6 },
    {
      id = "s11359",
      text = "Build the equipment around the area with the 16 planks, 2 buckets of sand, 1 empty sack, 3 ropes, and 60 iron nails.",
      trackerValue = 7
    },
    { id = "s11360", text = "Talk to Wolfgang. (Chat 1)", trackerValue = 8 },
    { id = "s11361", text = "Talk to Gustav.", trackerValue = 9 },
    {
      id = "s11362",
      text = "Talk to Granny Potterington at Manor Farm with a kebab and dense honeycomb in your inventory. (Chat 1)",
      trackerValue = 10
    },
    {
      id = "s11363",
      text = "Use the extremely dense honeycomb on your adult or elder common brown rabbit.",
      trackerValue = 11
    },
    {
      id = "s11364",
      text = "Bring Gustav the soft clay, 2 law runes and the plump rabbit.",
      trackerValue = 12
    },
    { id = "s11365", text = "Talk to Edvard.", trackerValue = 13 },
    { id = "s11366", text = "Talk to Wolfgang.", trackerValue = 14 },
    { id = "s11367", text = "Talk to Johann.", trackerValue = 15 },
    {
      id = "s11368",
      text = "Talk to Hofuthand at the west side of Grand Exchange. (Chat 1)",
      trackerValue = 16
    },
    { id = "s11369", text = "Return to Johann.", trackerValue = 17 },
    {
      id = "s11370",
      text = "You will then need to give each tortle its correct weapon.",
      trackerValue = 18
    },
    { id = "s11371", text = "Gustav. (Chat 1-5)", trackerValue = 19 },
    { id = "s11372", text = "Johann. (Chat 1-4)", trackerValue = 20 },
    { id = "s11373", text = "\"Weird\" Alfred. (Chat 1-8)", trackerValue = 21 },
    { id = "s11374", text = "Wolfgang. (Chat 1-1)", trackerValue = 22 },
    { id = "s11375", text = "Talk to Wolfgang.", trackerValue = 23 },
    { id = "s11376", text = "Talk to Wolfgang again.", trackerValue = 24 },
    { id = "s11377", text = "Miniquest Complete!", trackerValue = 25 }
  },
  spec = "1.0"
}
