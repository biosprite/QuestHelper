return {
  id = "chefsassistant",
  title = "Chef's Assistant",
  members = false,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Cooking", level = 32, text = "32 Cooking" },
    },
    quests = {
      { title = "Cook's Assistant" },
    },
    other = {
      { text = "Ironmen: 38 Cooking" },
    },
  },
  itemsRequired = {
    { id = 1949, name = "Chef's hat" },
    { id = 1511, name = "Logs" },
    { id = 2353, name = "Steel bar" },
    { id = 1927, name = "Bucket of milk" },
    { id = 1933, name = "Pot of flour" },
    { id = 6697, name = "Pat of butter" },
    { id = 2130, name = "Pot of cream" },
    { id = 1887, name = "Cake tin" },
  },
  recommended = {
    items = {
      { name = "Teleport option near the Cooks' Guild" },
      { id = 13562, name = "Explorer's ring 3 or better" },
      { id = 14756, name = "Lumbridge teleport" },
      { id = 19480, name = "Fort Forinthry Teleport" },
    },
  },
  rewards = {
    other = { "1,500 Cooking XP lamp", "3x cheesecakes", "Ability to make cheesecake and biscuits" },
  },
  steps = {
    {
      id = "s1116",
      dialog = {
        "Do you have any quests for me?",
        "Of course, discrete is my middle name!",
        "[Accept Quest]",
        "Cool story, can we get on with this?",
        "Sounds tasty!",
        "Consider myself braced.",
        "Pull yourself together!",
        "Would you like me to get some more for you?",
      },
      highlights = {
        { id = 847, coords = { 3142, 3446, 0 }, kind = "npc", name = "Head chef" },
      },
      info = { "Members can get there quickly using any tier 2 or higher luck ring and running southwest of the Grand Exchange." },
      text = "Talk to the Head chef in the Cook's Guild. (Chat 1-1-OK-2-1-2-2-1)",
      trackerValue = 0,
    },
    {
      id = "s1117",
      highlights = {
        { id = 847, coords = { 3143, 3444, 0 }, kind = "npc", name = "Head chef" },
        { id = 8949, coords = { 3037, 3363, 0 }, kind = "npc", name = "Phil" },
        { id = 8948, coords = { 3040, 3366, 0 }, kind = "npc", name = "Delphie" },
      },
      text = "",
      trackerValue = 1,
    },
    {
      id = "s1118",
      dialog = { "Sure, what do I need?" },
      highlights = {
        { id = 7739, coords = { 3037, 3366, 0 }, kind = "npc", name = "Phil" },
        { id = 8948, coords = { 3039, 3366, 0 }, kind = "npc", name = "Delphie" },
      },
      text = "Speak to Phil and Delphie in Falador, south of the party room. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s1119",
      highlights = {
        { coords = { 3037, 3367, 0 }, kind = "tile" },
      },
      text = "Repair the dairy churn in the northern part of the room using logs and a steel bar.",
      trackerValue = 3,
    },
    {
      id = "s1120",
      highlights = {
        { id = 7739, coords = { 3037, 3366, 0 }, kind = "npc", name = "Phil" },
        { id = 8948, coords = { 3039, 3366, 0 }, kind = "npc", name = "Delphie" },
      },
      text = "Speak with Phil and Delphie again.",
      trackerValue = 4,
    },
    {
      id = "s1121",
      highlights = {
        { coords = { 3037, 3367, 0 }, kind = "tile" },
      },
      info = { "If not done already, make a pot of cream and a pat of butter once you're there." },
      text = "Use bucket of milk on the dairy churn and churn it into some cream cheese.",
      trackerValue = 5,
    },
    {
      id = "s1122",
      dialog = { "Talk about 'Chef's Assistant'." },
      highlights = {
        { id = 847, coords = { 3142, 3446, 0 }, kind = "npc", name = "Head chef" },
      },
      text = "Return to the head chef in the Cook's Guild. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s1123",
      highlights = {
        { coords = { 3143, 3453, 0 }, kind = "tile" },
        { coords = { 3145, 3453, 0 }, kind = "tile" },
      },
      info = { "Pick up cake tin if you do not already have one." },
      text = "Make biscuits by combining a pot of flour and pat of butter, then cooking the dough at the range upstairs. Be aware you can burn the biscuits in which case you need to make new ones.",
      trackerValue = 7,
    },
    {
      id = "s1124",
      dialog = { "Talk about 'Chef's Assistant'.", "Sorry Chef." },
      highlights = {
        { id = 847, coords = { 3142, 3446, 0 }, kind = "npc", name = "Head chef" },
      },
      text = "Speak to the head chef. (Chat 1-1)",
      trackerValue = 8,
    },
    { id = "s1125", text = "Click the cake tin to create cheesecake.", trackerValue = 9 },
    {
      id = "s1126",
      dialog = { "Talk about 'Chef's Assistant'." },
      highlights = {
        { id = 847, coords = { 3142, 3446, 0 }, kind = "npc", name = "Head chef" },
      },
      text = "Speak to the head chef again. (Chat 1)",
      trackerValue = 10,
    },
    { id = "s1127", text = "Items needed:", trackerValue = 11 },
    {
      id = "s1128",
      dialog = { "The Head Chef asked me to bring you this to try." },
      highlights = {
        { id = 14881, coords = { 2895, 3442, 0 }, kind = "npc", name = "Mess Sergeant Ramsey" },
      },
      text = "Deliver the cheesecake to Mess Sergeant Ramsey, can be found east of the Taverley lodestone, inside The Pick and Lute pub. (Chat 1)",
      trackerValue = 12,
    },
    {
      id = "s1129",
      dialog = { "Yes" },
      highlights = {
        { id = 11305, coords = { 3209, 3215, 0 }, kind = "npc", name = "Cook (Lumbridge)" },
      },
      text = "Deliver the cheesecake to the Cook in Lumbridge, who can be found inside the Lumbridge Castle. (Chat 1)",
      trackerValue = 13,
    },
    {
      id = "s1130",
      dialog = { "The Head Chef asked me to bring you this to try." },
      highlights = {
        { id = 11305, coords = { 3284, 3490, 0 }, kind = "npc", name = "Cook (Jolly Boar Inn)" },
      },
      text = "Deliver the cheesecake to the Cook of the Jolly Boar Inn, who can be found in the Jolly Boar Inn, south of Fort Forinthry. (Chat 1)",
      trackerValue = 14,
    },
    {
      id = "s1131",
      dialog = { "Talk about 'Chef's Assistant'." },
      highlights = {
        { id = 847, coords = { 3142, 3446, 0 }, kind = "npc", name = "Head chef" },
      },
      text = "Return to the head chef. (Chat 1)",
      trackerValue = 15,
    },
    { id = "s1132", text = "Quest complete!", trackerValue = 16 },
  },
  spec = "1.0",
}
