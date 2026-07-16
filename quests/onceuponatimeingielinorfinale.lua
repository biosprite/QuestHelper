return {
  id = "onceuponatimeingielinorfinale",
  title = "Once Upon a Time in Gielinor: Finale",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Once Upon a Time in Gielinor: Fortunes" },
      { title = "Once Upon a Time in Gielinor: Flashback" },
      { title = "Once Upon a Time in Gielinor: Foreshadowing" },
    },
  },
  rewards = { other = { "Medium XP lamp", "'Shadow Rip' Home Teleport override." } },
  steps = {
    {
      id = "s5843",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 28033, coords = { 481, 675, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Talk to Closure. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s5844",
      highlights = {
        { id = 28606, coords = { 482, 658, 0 }, kind = "npc", name = "Meg" },
        { id = 20596, coords = { 475, 664, 0 }, kind = "npc", name = "The Memory" },
        { id = 28604, coords = { 484, 665, 0 }, kind = "npc", name = "Philipe Carnillean" },
      },
      text = "Walk into the southern waiting lobby and complete the flashbacks for Kami, Meg, and Philipe.",
      trackerValue = 1,
    },
    { id = "s5845", dialog = { "Yes." }, text = "Talk to Kami. (Chat 1)", trackerValue = 2 },
    {
      id = "s5846",
      dialog = { "Assign a task to Fraji.", "Fend off the Tiger's Claw!" },
      text = "Talk to Relomia. (Chat 3-4)",
      trackerValue = 3,
    },
    {
      id = "s5847",
      dialog = { "Kami." },
      text = "Assign ally to the Big door (large green door). (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s5848",
      dialog = { "Honovi." },
      text = "Assign ally to any of the Intricate locks (blue circular matrix at the center). (Chat 2)",
      trackerValue = 5,
    },
    {
      id = "s5849",
      dialog = { "Sojobo." },
      text = "Assign ally to the Strange symbols (the large golden gong to the east). (Chat 3)",
      trackerValue = 6,
    },
    {
      id = "s5850",
      dialog = { "Play back memory." },
      text = "Talk to Relomia (Chat 4)",
      trackerValue = 7,
    },
    {
      id = "s5851",
      highlights = {
        { id = 20596, coords = { 475, 664, 0 }, kind = "npc", name = "The Memory" },
      },
      text = "Talk to Kami after the cutscene.",
      trackerValue = 8,
    },
    { id = "s5852", dialog = { "Yes." }, text = "Talk to Meg. (Chat 1)", trackerValue = 9 },
    {
      id = "s5853",
      dialog = { "Assign a task to the Raptor.", "Delay Sutcliffe's return!" },
      text = "Talk to Relomia. (Chat 3-4)",
      trackerValue = 10,
    },
    {
      id = "s5854",
      dialog = { "Meg." },
      text = "Assign ally to the front door of the castle. (Chat 1)",
      trackerValue = 11,
    },
    {
      id = "s5855",
      dialog = { "Eva Cashien." },
      text = "Assign ally to the Black Knight patrol (he stands west of the start of the bridge). (Chat 2)",
      trackerValue = 12,
    },
    {
      id = "s5856",
      dialog = { "Captain Higgs." },
      text = "Assign ally to the Roof access (the step-ladder east of the start of the bridge). (Chat 3)",
      trackerValue = 13,
    },
    {
      id = "s5857",
      dialog = { "Play back memory." },
      text = "Talk to Relomia. (Chat 4)",
      trackerValue = 14,
    },
    {
      id = "s5858",
      highlights = {
        { id = 28606, coords = { 482, 658, 0 }, kind = "npc", name = "Meg" },
      },
      text = "Talk to Meg after the cutscene.",
      trackerValue = 15,
    },
    {
      id = "s5859",
      dialog = { "Yes." },
      highlights = {
        { id = 28604, coords = { 484, 665, 0 }, kind = "npc", name = "Philipe Carnillean" },
      },
      text = "Talk to Philipe Carnillean. (Chat 1)",
      trackerValue = 16,
    },
    {
      id = "s5860",
      dialog = { "Assign a task to Oreb.", "Taunt the Bright Inquisitor!" },
      text = "Talk to Relomia. (Chat 3-4)",
      trackerValue = 17,
    },
    {
      id = "s5861",
      dialog = { "Philipe." },
      text = "Assign ally to the World Gate controls. (Chat 1)",
      trackerValue = 18,
    },
    {
      id = "s5862",
      dialog = { "Commander Zilyana." },
      text = "Assign ally to the Defender position. (Chat 2)",
      trackerValue = 19,
    },
    {
      id = "s5863",
      dialog = { "Nymora." },
      text = "Assign ally to the Bright Inquisitor. (Chat 3)",
      trackerValue = 20,
    },
    {
      id = "s5864",
      dialog = { "Play back memory." },
      text = "Talk to Relomia. (Chat 4)",
      trackerValue = 21,
    },
    {
      id = "s5865",
      highlights = {
        { id = 28604, coords = { 484, 665, 0 }, kind = "npc", name = "Philipe Carnillean" },
      },
      text = "Talk to Philipe after the cutscene.",
      trackerValue = 22,
    },
    {
      id = "s5866",
      highlights = {
        { id = 28033, coords = { 481, 675, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Talk to Closure twice.",
      trackerValue = 23,
    },
    { id = "s5867", text = "Sub-Quest Complete!", trackerValue = 24 },
    { id = "s5868", text = "ONCE UPON A TIME IN GIELINOR COMPLETE!", trackerValue = 25 },
  },
  spec = "1.0",
}
