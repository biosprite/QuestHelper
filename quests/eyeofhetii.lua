return {
  id = "eyeofhetii",
  title = "Eye of Het II",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Eye of Het II" },
      { title = "Eye of Het I" },
      { title = "City of Senntisten" },
      { title = "Battle of the Monolith" },
      { title = "Azzanadra's Quest" },
      { title = "The Vault of Shadows" },
      { title = "Raksha, The Shadow Colossus" },
      { title = "Desperate Creatures" },
    },
  },
  recommended = {
    items = {
      { id = 51678, name = "Pontifex shadow ring (for quick access to the Senntisten cathedral)" },
      { name = "Ring of duelling (for quick access to Het's Oasis)" },
      { id = 51504, name = "Shard of Erebus (to make glacors non-aggressive)" },
    },
  },
  rewards = {
    other = {
      "Medium XP lamp",
      "Eye of Het (broken), a relic which can be offered to the mysterious monolith to unlock the Blessing of Het relic power. (The relic doesn't require repairing.)",
    },
  },
  steps = {
    {
      id = "s3094",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 32246, coords = { 3321, 3237, 0 }, kind = "npc", name = "Icthlarin" },
      },
      text = "Talk to Icthlarin at the entrance to Het's Oasis. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s3095",
      highlights = {
        { id = 28737, coords = { 3373, 3275, 0 }, kind = "npc", name = "Stranger" },
      },
      text = "Talk to the stranger near the tents north-east of the oasis.",
      trackerValue = 1,
    },
    {
      id = "s3096",
      highlights = {
        { coords = { 3377, 3274, 0 }, kind = "tile" },
        { coords = { 3377, 3273, 0 }, kind = "tile" },
      },
      text = "Search the chest just outside of the tent with the bank chest to find some badly-hidden notes.",
      trackerValue = 2,
    },
    {
      id = "s3097",
      info = { "Make sure to proceed through all the dialogue, or you won't be able to progress." },
      text = "Read the badly-hidden notes.",
      trackerValue = 3,
    },
    {
      id = "s3098",
      dialog = { "Talk about the Duel Arena.", "Any option" },
      highlights = {
        { id = 23746, coords = { 1759, 1114, 0 }, kind = "npc", name = "Azzanadra" },
      },
      info = {
        "Wearing the shard of Erebus will keep glacors from attacking along the way.",
        "You can teleport to Arch-Glacor (and Azzanadra) using an attuned boss portal at War's Retreat, or by using the grouping system.",
      },
      text = "Talk to Azzanadra at the Glacor Front (south of the cathedral in Senntisten). (Chat 1-~)",
      trackerValue = 4,
    },
    {
      id = "s3099",
      dialog = { "Talk about the Duel Arena." },
      highlights = {
        { id = 29864, coords = { 1750, 1248, 0 }, kind = "npc", name = "Seren" },
      },
      info = { "You can use the pontifex shadow ring to teleport directly to the cathedral." },
      text = "Talk to Seren at the cathedral. (Chat 3)",
      trackerValue = 5,
    },
    {
      id = "s3100",
      dialog = { "Talk about the Duel Arena." },
      highlights = {
        { id = 28756, coords = { 1758, 1256, 0 }, kind = "npc", name = "Zamorak" },
      },
      text = "Talk to Zamorak. (Chat 3)",
      trackerValue = 6,
    },
    {
      id = "s3101",
      dialog = { "Talk about the Duel Arena." },
      highlights = {
        { id = 29196, coords = { 1766, 1248, 0 }, kind = "npc", name = "Armadyl" },
      },
      text = "Talk to Armadyl. (Chat 3)",
      trackerValue = 7,
    },
    {
      id = "s3102",
      dialog = { "Talk about the Duel Arena." },
      highlights = {
        { id = 29313, coords = { 1758, 1240, 0 }, kind = "npc", name = "Saradomin" },
      },
      text = "Talk to Saradomin. (Chat 3)",
      trackerValue = 8,
    },
    {
      id = "s3103",
      dialog = { "Gather Everyone." },
      highlights = {
        { id = 29379, coords = { 1758, 1269, 0 }, kind = "npc", name = "Trindine" },
      },
      text = "Attempt to talk to Trindine at the northern entrance to the cathedral.",
      trackerValue = 9,
    },
    {
      id = "s3104",
      highlights = {
        { id = 29379, coords = { 1717, 1255, 0 }, kind = "npc", name = "Trindine" },
      },
      text = "Attempt to talk to Trindine west near Nex at the stairs near the Nodon Front.",
      trackerValue = 10,
    },
    {
      id = "s3105",
      highlights = {
        { id = 29379, coords = { 1757, 1217, 0 }, kind = "npc", name = "Trindine" },
      },
      text = "Attempt to talk to Trindine south beside Helwyr at the Glacor Front.",
      trackerValue = 11,
    },
    {
      id = "s3106",
      highlights = {
        { id = 29379, coords = { 1834, 1248, 0 }, kind = "npc", name = "Trindine" },
      },
      text = "Attempt to talk to Trindine east over the bridge at the Croesus Front.",
      trackerValue = 12,
    },
    {
      id = "s3107",
      highlights = {
        { id = 29379, coords = { 1787, 1319, 0 }, kind = "npc", name = "Trindine" },
      },
      text = "Attempt to talk to Trindine north of the Senntisten Dig Site's archaeologist's workbench. (Chat 1)",
      trackerValue = 13,
    },
    {
      id = "s3108",
      text = "Talk to any god in the cathedral. (Select who you want to accuse)",
      trackerValue = 14,
    },
    {
      id = "s3109",
      dialog = { "Any option" },
      info = { "If you log out or teleport out during this sequence, they can speak to Azzanadra at the Glacor Front to resume it." },
      text = "Talk to Azzanadra. (Chat ~)",
      trackerValue = 15,
    },
    {
      id = "s3110",
      highlights = {
        { id = 32246, coords = { 3321, 3237, 0 }, kind = "npc", name = "Icthlarin" },
      },
      text = "Talk to Icthlarin at the entrance to Het's Oasis again.",
      trackerValue = 16,
    },
    { id = "s3111", text = "Quest complete!", trackerValue = 17 },
  },
  spec = "1.0",
}
