return {
  id = "spiritofsummer",
  title = "Spirit of Summer",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 40, text = "40 Construction" },
      { skill = "Farming", level = 26, text = "26 Farming" },
      { skill = "Prayer", level = 35, text = "35 Prayer" },
      { skill = "Summoning", level = 19, text = "19 Summoning" }
    },
    quests = {
      { title = "The Restless Ghost" }
    }
  },
  itemsRequired = {
    { oneOf = { { id = 552, name = "Ghostspeak amulet" }, { id = 20064, name = "Cramulet" } }, name = "Ghostspeak amulet or Cramulet" },
    { id = 12047, name = "Spirit wolf pouch (1-3)" },
    { id = 12049, name = "Desert wyrm pouch (1-3)" },
    { id = 12055, name = "Spirit scorpion pouch (1-3)" },
    { id = 1539, name = "4 steel nails" },
    { id = 960, name = "2 planks" },
    { id = 1925, name = "Bucket" },
    { id = 43890, name = "Limpwurt seed" },
    { id = 964, name = "1 skull" },
    { id = 526, name = "5 bones" },
    { name = "At least 4 summoning points" }
  },
  recommended = {
    items = {
      { name = "One-click teleport (e.g., Ectophial)" },
      { name = "Weight-reducing and Run-restoring items" },
      { name = "Supreme growth potion (leafy)" },
      { name = "1 or 2 pieces of food" }
    }
  },
  rewards = {
    other = {
      "7,500 Construction XP",
      "2,000 Farming XP",
      "1,000 Summoning XP",
      "5,000 Prayer XP",
      "Jennica's ring",
      "Access to a new Spirit Realm to explore",
      "The cursed magic tree",
      "Level 42 ghostly warriors at the spirit realm magic axe hut",
      "Access to a goth leprechaun and flower patch in level 26 Wilderness",
      "15,000 Farming XP, 11,250 Attack XP, and 15,000 Prayer XP if you operate the ring near certain portals in the Wilderness (requires level 50 in that skill)"
    }
  },
  steps = {
    {
      id = "s7842",
      text = "Items needed: Ghostspeak amulet Talk to the spirit at the Wilderness wall north-east of Varrock. (Chat OK)",
      trackerValue = 0
    },
    {
      id = "s7843",
      text = "Keep trying to catch the spirit until you see a cutscene. (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s7844",
      text = "Talk to the father figure with a ghostspeak amulet equipped.",
      trackerValue = 2
    },
    {
      id = "s7845",
      text = "Don't repeat yourself, and use the Think emote to see the emote again. Talk to him and your character will say the emote he is doing. The rings around the girl will disappear on successful emotes. When all the rings are gone, the girl is free.",
      trackerValue = 3
    },
    { id = "s7846", text = "Once the girl is free, talk to her. (Chat 1-1)", trackerValue = 4 },
    {
      id = "s7847",
      text = "Once in the village, ask the girl to be taken back. (Chat 3)",
      trackerValue = 5
    },
    { id = "s7848", text = "Search a crate for a limpwurt seed.", trackerValue = 6 },
    {
      id = "s7849",
      text = "Rake the farming patch and plant the seed. You can use a Supreme growth potion (leafy) on it, but do not harvest the roots.",
      trackerValue = 7
    },
    {
      id = "s7850",
      text = "Pick up 4 steel nails and a hammer in the anvil building. Sometimes you will find only 3 nails there. 1 more nail can be found in the building west of the farming patch, near the bucket. You can also smith nails on the anvil if you have steel bars in your metal bank.",
      trackerValue = 8
    },
    { id = "s7851", text = "Pick up 2 planks in the centre-most building.", trackerValue = 9 },
    {
      id = "s7852",
      text = "Use a plank on the wardrobe in the building south-east of the statue.",
      trackerValue = 10
    },
    {
      id = "s7853",
      text = "With three free inventory slots, pick from the hollow log near the statue for button mushrooms.",
      trackerValue = 11
    },
    {
      id = "s7854",
      text = "Grab a bucket from the building directly west of the farm patch and use it on the barrel of water. The barrel of water is directly south-east of the farming patch.",
      trackerValue = 12
    },
    {
      id = "s7855",
      text = "Wait 25 minutes for the limpwurt plant to grow, but do not harvest them. You can use a Supreme growth potion (leafy) on it.",
      trackerValue = 13
    },
    {
      id = "s7856",
      text = "After they've grown, talk to the spirit to return to the spirit realm.",
      trackerValue = 14
    },
    {
      id = "s7857",
      text = "Talk to her again and agree to come along. (Chat 1)",
      trackerValue = 15
    },
    { id = "s7858", text = "Talk to her once more to be taken back. (Chat 3)", trackerValue = 16 },
    {
      id = "s7859",
      text = "Take a skull east of the farm, and then take 5 bones (from the real world).",
      trackerValue = 17
    },
    { id = "s7860", text = "Stand in the portal.", trackerValue = 18 },
    { id = "s7861", text = "Talk to Summer. (Chat 2-1)", trackerValue = 19 },
    { id = "s7862", text = "Follow her down the trapdoor.", trackerValue = 20 },
    { id = "s7863", text = "Use the skull and bones on the altar.", trackerValue = 21 },
    {
      id = "s7864",
      text = "(Optional) Customise your interface to allow you to dismiss familiars as fast as possible.",
      trackerValue = 22
    },
    {
      id = "s7865",
      text = "Climb the ladder and talk to Summer again. (Chat 1-3)",
      trackerValue = 23
    },
    { id = "s7866", text = "Run north to the wolf platform.", trackerValue = 24 },
    {
      id = "s7867",
      text = "Items needed: Multiple Spirit wolf pouches, Desert wyrm pouches & Spirit scorpion pouches",
      trackerValue = 25
    },
    {
      id = "s7868",
      text = "Items recommended: food (for lower-levelled players).",
      trackerValue = 26
    },
    {
      id = "s7869",
      text = "Read all the following steps before executing them:",
      trackerValue = 27
    },
    {
      id = "s7870",
      text = "Summon a spirit wolf so that it stands on the platform (it doesn't have to be in the center).",
      trackerValue = 28
    },
    {
      id = "s7871",
      text = "The Spirit Beast will only be lured to a platform with a familiar summoned.",
      trackerValue = 29
    },
    {
      id = "s7872",
      text = "Dismiss the familiar as soon as the beast steps on the platform (here your familiar will be dismissed immediately without the \"are you sure\" warning). A lightning effect will show if successful.",
      trackerValue = 30
    },
    {
      id = "s7873",
      text = "Don't let the beast consume your familiar, and don't move your familiar off the platform. It is helpful to try to position yourself between the beast and your familiar.",
      trackerValue = 31
    },
    { id = "s7874", text = "A cutscene will play if you have succeeded.", trackerValue = 32 },
    {
      id = "s7875",
      text = "Repeat this process with the Desert Wyrm, using the platform that appears during the cutscene.",
      trackerValue = 33
    },
    {
      id = "s7876",
      text = "And again for the Spirit Scorpion - the platform is far west.",
      trackerValue = 34
    },
    { id = "s7877", text = "Talk to any of the spirits by the Spirit Beast.", trackerValue = 35 },
    { id = "s7878", text = "Quest complete!", trackerValue = 36 }
  },
  spec = "1.0"
}
