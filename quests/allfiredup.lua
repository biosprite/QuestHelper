return {
  id = "allfiredup",
  title = "All Fired Up",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Firemaking", level = 43, text = "43 Firemaking" },
    },
    quests = {
      { title = "All Fired Up" },
      { title = "Priest in Peril" },
    },
  },
  itemsRequired = {
    {
      name = "45 logs of any kind that you have the Firemaking level to use, in 2 sets of 20 and 1 set of 5.",
    },
    { name = "Regular logs is enough for the quest, which can be cut from nearby trees." },
    { name = "Some logs like acadia logs and corrupted magic logs will not properly work." },
    { name = "You may refer to the list of all available logs." },
  },
  recommended = {
    items = {
      { name = "Invitation box for quick transportation, if available." },
      {
        name = "Bring the items above in the form of the first 20 logs, a hatchet for cutting the other 20 logs from the normal trees between the beacons, and 5 logs of any type to relight the first beacon, along with the required tinderbox.",
      },
      { name = "Equipping a Seer's Headband can speed this already short quest up considerably." },
      {
        name = "Any weight reducing items can help since carrying the logs will slow you down. Additionally, an Explorer's ring can help recharge energy.",
      },
      {
        name = "You can also use the salt-water spring in Oo'glog or the Anachronia base camp for a temporary and unlimited run energy boost",
      },
      { name = "Or, an Ogre flask (salt water)" },
      { name = "Varrock teleport runes" },
    },
  },
  rewards = {
    other = { "5,500 Firemaking XP", "20,000 coins", "Access to the All Fired Up beacon network minigame" },
  },
  steps = {
    {
      id = "s250",
      dialog = { "Greet the king.", "Oh? Tell me more!", "Accept Quest" },
      highlights = {
        { id = 17051, coords = { 3222, 3471, 0 }, kind = "npc", name = "King Roald" },
      },
      text = "Talk to King Roald in *Varrock Palace*. (Chat 3-1-OK)",
      trackerValue = 0,
    },
    {
      id = "s251",
      dialog = { "Does it matter what type of log I use?" },
      highlights = {
        { id = 5191, coords = { 3393, 3469, 0 }, kind = "npc", name = "Blaze Sharpeye" },
      },
      text = "Talk to Blaze Sharpeye in Silvarea which is north-east of the Varrock Dig Site and south-west of the Paterdomus Temple on the river Salve. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s252",
      highlights = {
        { coords = { 3393, 3465, 0 }, kind = "tile" },
      },
      text = "Place the logs in the nearby beacon then light it.",
      trackerValue = 2,
    },
    {
      id = "s253",
      dialog = { "Okay." },
      highlights = {
        { id = 5191, coords = { 3394, 3468, 0 }, kind = "npc", name = "Blaze Sharpeye" },
      },
      text = "Talk to Blaze Sharpeye again. (Chat 2)",
      trackerValue = 3,
    },
    {
      id = "s254",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3343, 3511, 0 }, kind = "tile" },
      },
      text = "Chop 20 logs or buy them from the Grand Exchange and light the beacon north-west of the Odd Old Man with twenty logs of the same type.",
      trackerValue = 4,
    },
    {
      id = "s255",
      dialog = { "Oh, alright, then." },
      highlights = {
        { id = 5191, coords = { 3393, 3469, 0 }, kind = "npc", name = "Blaze Sharpeye" },
      },
      text = "Go back and talk to Blaze again. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s256",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3396, 3461, 0 }, kind = "tile" },
      },
      text = "Add-logs to the beacon (requires 5 logs). (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s257",
      dialog = { "[Any option]" },
      highlights = {
        { id = 5191, coords = { 3393, 3469, 0 }, kind = "npc", name = "Blaze Sharpeye" },
      },
      text = "Talk to Blaze. (Chat ~)",
      trackerValue = 7,
    },
    {
      id = "s258",
      dialog = { "Talk about All Fired Up." },
      highlights = {
        { id = 17051, coords = { 3220, 3472, 0 }, kind = "npc", name = "King Roald" },
      },
      text = "Talk to King Roald. (Chat 2)",
      trackerValue = 8,
    },
    { id = "s259", text = "Quest complete!", trackerValue = 9 },
  },
  spec = "1.0",
}
