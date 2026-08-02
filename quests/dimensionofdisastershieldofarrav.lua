return {
  id = "dimensionofdisastershieldofarrav",
  title = "Dimension of Disaster: Shield of Arrav",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Dimension of Disaster: Coin of the Realm" },
      { title = "Shield of Arrav" },
    },
  },
  itemsRequired = {
    { name = "2 zemomarks" },
  },
  enemies = {
    { name = "Jonny the beard (if joining the Black Arm Gang)" },
  },
  rewards = {
    other = { "100 Thieving XP lamp", "60 zemomarks", "Access to the Black Arm Gang stash", "A lockpick", "A mithril grapple and crossbow" },
  },
  steps = {
    {
      id = "s2252",
      dialog = { "[Accept Quest]", "Farewell." },
      highlights = {
        { id = 20794, coords = { 3774, 9084, 0 }, kind = "npc", name = "Orlando Smith" },
      },
      info = {
        "If you wish to join the Black Arm Gang, continue to the next step.",
        "If you wish to join the Phoenix Gang, skip to step(7){step 7}",
        "If this is a replay - just follow normal guide, there is barely any skips",
      },
      text = "Talk to Orlando Smith in the New Varrock Museum (Varrock Square (lodestone: Varrock) Dimensional Portal). (Chat OK-3)",
      trackerValue = 0,
    },
    {
      id = "s2253",
      dialog = { "I've heard you're the Black Arm Gang.", "I'd rather not reveal my sources.", "I want to join your gang.", "Farewell." },
      highlights = {
        { id = 20799, coords = { 3696, 9018, 0 }, kind = "npc", name = "Katrine" },
      },
      text = "Speak to Katrine in the Black Arm Gang Hideout. (Chat 1-1-2-4)",
      trackerValue = 1,
    },
    {
      id = "s2254",
      highlights = {
        { id = 20805, coords = { 3735, 9027, 0 }, kind = "npc", name = "Jonny the beard" },
      },
      text = "Talk to Jonny the Beard in the Blue Moon Inn.",
      trackerValue = 2,
    },
    {
      id = "s2255",
      highlights = {
        { id = 20805, coords = { 3735, 9027, 0 }, kind = "npc", name = "Jonny the beard" },
      },
      info = {
        "If he disappears when you start fighting him, be sure to have auto retaliate on. You can reset the fight by walking upstairs and talking to him again.",
      },
      text = "Talk again and defeat Jonny the Beard.",
      trackerValue = 3,
    },
    {
      id = "s2256",
      dialog = { "I've got your arm.", "I want to join the Black Arm Gang.", "Farewell." },
      highlights = {
        { id = 20799, coords = { 3697, 9017, 0 }, kind = "npc", name = "Katrine" },
      },
      info = { "Join the Black Arm Gang." },
      text = "Take the black arm to Katrine (Chat 1-1-4)",
      trackerValue = 4,
    },
    {
      id = "s2257",
      highlights = {
        { id = 20812, coords = { 3696, 9025, 0 }, kind = "npc", name = "Moira" },
      },
      info = { "Skip to step(15){step 15}" },
      text = "Talk to Moira in the back room until you get the documents.",
      trackerValue = 5,
    },
    {
      id = "s2258",
      dialog = { "Can you tell me where I can find the Phoenix Gang?", "Sure have 2 zemomarks.", "Farewell." },
      highlights = {
        { id = 20795, coords = { 3729, 9065, 0 }, kind = "npc", name = "Baraek" },
      },
      info = { "Repeat - skip this step" },
      text = "Talk to Baraek in New Varrock square. (Chat 1-1-4)",
      trackerValue = 6,
    },
    {
      id = "s2259",
      dialog = { "I know who you are!", "I want to join your gang.", "What do I have to do to join the Phoenix gang?" },
      highlights = {
        { id = 20800, coords = { 3758, 9016, 0 }, kind = "npc", name = "Straven" },
      },
      text = "Talk to Straven near the south-eastern wall of New Varrock. (Chat 1-2-1)",
      trackerValue = 7,
    },
    {
      id = "s2260",
      highlights = {
        { id = 20806, coords = { 3743, 9055, 0 }, kind = "npc", name = "Lowe" },
      },
      text = "Talk to Lowe in his archery emporium.",
      trackerValue = 8,
    },
    {
      id = "s2261",
      highlights = {
        { coords = { 3747, 9052, 1 }, kind = "tile" },
      },
      text = "Go upstairs and take the moving egg by walking around the normal eggs.",
      trackerValue = 9,
    },
    {
      id = "s2262",
      dialog = { "I've got your phoenix eggling.", "Clap at the egg.", "I want to join the Phoenix Gang." },
      highlights = {
        { id = 20800, coords = { 3758, 9016, 0 }, kind = "npc", name = "Straven" },
      },
      text = "Talk to Straven. (Chat 1-3-1)",
      trackerValue = 10,
    },
    { id = "s2263", dialog = { "Yes." }, text = "Join Phoenix Gang. (Chat 1)", trackerValue = 11 },
    {
      id = "s2264",
      text = "Open the door to Molly's room using the pass phrase.",
      trackerValue = 12,
    },
    {
      id = "s2265",
      highlights = {
        { id = 28691, coords = { 3754, 9013, 0 }, kind = "npc", name = "Molly" },
      },
      text = "Talk to Molly in the next room until you get the documents.",
      trackerValue = 13,
    },
    {
      id = "s2266",
      dialog = { "I'm here for the Shield of Arrav.", "Goodbye." },
      highlights = {
        { id = 20814, coords = { 3701, 9071, 0 }, kind = "npc", name = "Skeleton Clerk" },
      },
      text = "Head to the West New Varrock Bank. Talk to Skeleton Clerk. (Chat 1-3)",
      trackerValue = 14,
    },
    {
      id = "s2267",
      dialog = { "I'm here for the Shield of Arrav.", "Goodbye." },
      highlights = {
        { id = 20814, coords = { 3761, 9053, 1 }, kind = "npc", name = "Skeleton Clerk" },
        { coords = { 3767, 9053, 1 }, kind = "tile" },
        { coords = { 3767, 9054, 1 }, kind = "tile" },
        { coords = { 3766, 9054, 1 }, kind = "tile" },
        { coords = { 3766, 9053, 1 }, kind = "tile" },
      },
      text = "Head to the East New Varrock Bank and climb the staircase. Talk to the Skeleton Clerk. (Chat 1-3)",
      trackerValue = 15,
    },
    {
      id = "s2268",
      text = "Use the two broken shield pieces together to make the Shield of Arrav.",
      trackerValue = 16,
    },
    {
      id = "s2269",
      highlights = {
        { id = 20794, coords = { 3774, 9084, 0 }, kind = "npc", name = "Orlando Smith" },
      },
      text = "Talk to Orlando Smith at the New Varrock Museum.",
      trackerValue = 17,
    },
    {
      id = "s2270",
      info = {
        "Before continuing with other subquests, it is recommended that you loot the chests in your respective gang in order to work towards completing the Pick All achievement. The stashes can be found in each of the gang's hideout.",
      },
      text = "Subquest complete!",
      trackerValue = 18,
    },
  },
  spec = "1.0",
}
