return {
  id = "aftermath",
  title = "Aftermath",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Aftermath" },
      { title = "Twilight of the Gods" },
      { title = "Extinction" },
      { title = "Sins of the Father" },
      { title = "Desperate Measures" },
      { title = "Desperate Times" },
      { title = "Eye of Het II" },
      { title = "Eye of Het I" },
      { title = "City of Senntisten" },
      { title = "Broken Home" },
    },
    other = {
      { text = "Complete the base camp tutorial on Anachronia" },
      { text = "Complete the Eyes in Their Stars mystery" },
      { text = "Meet Naressa in Senntisten" },
    },
  },
  recommended = {
    items = {
      { id = 39366, name = "Ring of respawn" },
      { id = 44542, name = "passage of the abyss" },
      { id = 14759, name = "Falador Teleport" },
      { name = "activated Falador lodestone" },
      "masterArchaeologyOutfit",
      {
        oneOf = { { id = 49429, name = "Archaeology journal" }, "masterArchaeologyOutfit" },
        name = "Archaeology journal or master archaeology outfit to teleport to Kharid-et",
      },
      {
        oneOf = { { id = 20709, name = "Clan vexillum" }, "masterArchaeologyOutfit" },
        name = "Clan vexillum or master archaeology outfit to teleport to Armadyl's Tower",
      },
    },
  },
  rewards = { other = { "Small XP lamp", "Chaos die reroll token." } },
  steps = {
    {
      id = "s237",
      highlights = {
        { id = 28806, coords = { 2977, 3332, 0 }, kind = "npc", name = "Adrasteia" },
      },
      text = "Talk to Adrasteia in the library on the 2nd floor^([US]) floor of White Knights' Castle in Falador.",
      trackerValue = 0,
    },
    {
      id = "s238",
      highlights = {
        { coords = { 3331, 3453, 0 }, kind = "tile" },
      },
      text = "Enter Senntisten through the ancient door at the Varrock Dig Site.",
      trackerValue = 1,
    },
    {
      id = "s239",
      dialog = { "Story mode" },
      highlights = {
        { coords = { 1762, 1344, 0 }, kind = "tile" },
      },
      text = "Once inside, enter the Zamorakian Undercity by using the nearby pulley lift (a few steps east of the larger-looking pulley used to enter and exit Senntisten). (Chat 2)",
      trackerValue = 2,
    },
    {
      id = "s240",
      highlights = {
        { id = 29062, coords = { 1669, 1570, 0 }, kind = "npc", name = "Sir Cadian" },
      },
      text = "Talk to Sir Cadian close to the entry.",
      trackerValue = 3,
    },
    {
      id = "s241",
      text = "Clear the Zamorakian Undercity on any difficulty. Players who have already cleared it may skip this step.",
      trackerValue = 4,
    },
    {
      id = "s242",
      highlights = {
        { id = 28806, coords = { 2977, 3332, 0 }, kind = "npc", name = "Adrasteia" },
      },
      text = "Talk to Adrasteia in the library on the 2nd floor^([US]). She is not in the throne room.",
      trackerValue = 5,
    },
    {
      id = "s243",
      dialog = { "Yes." },
      highlights = {
        { id = 14341, coords = { 2980, 3341, 0 }, kind = "npc", name = "Saradomin" },
      },
      text = "Go to the throne room on the 3rd floor^([US]) and talk to Saradomin. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s244",
      highlights = {
        { id = 14341, coords = { 2980, 3341, 0 }, kind = "npc", name = "Saradomin" },
      },
      text = "Talk to anyone again to continue the dialogue. (Chat ~)",
      trackerValue = 7,
    },
    {
      id = "s245",
      dialog = { "Yes." },
      highlights = {
        { id = 20815, coords = { 3352, 3195, 0 }, kind = "npc", name = "Dr Nabanik" },
      },
      text = "Travel to the Kharid-et Dig Site and talk to Dr Nabanik. (Chat 1)",
      trackerValue = 8,
    },
    { id = "s246", text = "Talk to Nex, Trindine, Wahisietel, or Azzanadra.", trackerValue = 9 },
    {
      id = "s247",
      highlights = {
        { id = 17057, coords = { 3003, 3277, 3 }, kind = "npc", name = "Armadyl" },
      },
      text = "Talk to Armadyl in his tower south of Falador.",
      trackerValue = 10,
    },
    {
      id = "s248",
      highlights = {
        { id = 28806, coords = { 2977, 3332, 0 }, kind = "npc", name = "Adrasteia" },
      },
      text = "Talk to Adrasteia in the library on the 2nd floor^([US]), not the one in the throne room. (Chat ~)",
      trackerValue = 11,
    },
    { id = "s249", text = "Quest complete!", trackerValue = 12 },
  },
  spec = "1.0",
}
