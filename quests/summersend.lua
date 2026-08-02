return {
  id = "summersend",
  title = "Summer's End",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Firemaking", level = 47, text = "47 Firemaking" },
      { skill = "Hunter", level = 35, text = "35 Hunter" },
      { skill = "Mining", level = 45, text = "45 Mining" },
      { skill = "Prayer", level = 55, text = "55 Prayer" },
      { skill = "Summoning", level = 23, text = "23 Summoning" },
      { skill = "Woodcutting", level = 37, text = "37 Woodcutting" },
    },
    quests = {
      { title = "Summer's End" },
      { title = "Spirit of Summer" },
      { title = "The Restless Ghost" },
    },
  },
  itemsRequired = {
    {
      oneOf = { { id = 552, name = "Ghostspeak amulet" }, { id = 20064, name = "Cramulet" } },
      name = "Ghostspeak amulet or Cramulet (unless the player has claimed the reward for completing the Morytania hard achievements)",
    },
    { id = 13566, name = "Jennica's ring" },
    { name = "At least 1 Summoning pouch made with a Blue charm" },
  },
  recommended = {
    items = {
      { name = "Food" },
      {
        name = "Super energy potions or a fair number of Mint cakes, or 2 doses of Stamina potion for the fights",
      },
      { name = "5-15 empty spaces for logs during the first fight" },
      { name = "Weight-reducing clothing" },
      { name = "A one-click emergency teleport" },
      {
        name = "Do not bring armour as it will not protect you from the attacks. However, either Warpriest of Saradomin armour or Warpriest of Zamorak armour has a chance to reduce damage taken from the Beast's attacks, so it's recommended to bring all the pieces you have.",
      },
      { name = "Full prayer points or prayer potions, needed to bless the graves" },
    },
  },
  rewards = {
    other = {
      "1,500 Summoning XP",
      "5,000 Hunter XP",
      "5,000 Mining XP",
      "5,000 Woodcutting XP",
      "15,000 Firemaking XP",
      "10,000 Prayer XP",
      "Spirit shield and ability to wield spirit shields",
      "Upgraded Jennica's ring (access to new spirit portals)",
      "Ability to fight the corporeal beast and tormented wraith",
    },
  },
  steps = {
    {
      id = "s8048",
      highlights = {
        { id = 8135, coords = { 3257, 3519, 0 }, kind = "npc", name = "Summer Bonde" },
      },
      text = "Equip your ghostspeak amulet and talk to Summer at the wilderness wall, west of Fort Forinthry (lodestone: Fort Forinthry). (Chat OK)",
      trackerValue = 0,
    },
    { id = "s8049", text = "Enter the portal. (Chat ~)", trackerValue = 1 },
    {
      id = "s8050",
      text = "After the dialogue, wear and operate Jennica's ring while standing on the portal.",
      trackerValue = 2,
    },
    {
      id = "s8051",
      text = "Run north to the dungeon, *right-click* collapse the entrance.",
      trackerValue = 3,
    },
    {
      id = "s8052",
      text = "Return to the spirit realm. (Operate Jennica's ring on the white portal)",
      trackerValue = 4,
    },
    {
      id = "s8053",
      dialog = { "Yes, I am." },
      info = {
        "After you finish the chat, you will immediately enter the fight.",
        "It is recommended to read through phase 1 before doing so.",
        "You'll have a breather after phase 1 to read phase 2",
      },
      text = "Run north and lure the beast to the entrance with your blue charm familiar. Enter the cave before it has a chance to consume your familiar. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s8054",
      info = { "Leaving during the battle will deposit you deep in the Wilderness.", "You will have to return to Summer to return" },
      text = "Phase 1: Avoid the beast's ranged attacks by moving away from the missiles.",
      trackerValue = 6,
    },
    {
      id = "s8055",
      text = "Around the room are roots you can cut for logs. You have to dodge attacks, cut 15 logs and use 5 each on the fire pits and light them. Each pit you light makes the beast attack faster.",
      trackerValue = 7,
    },
    {
      id = "s8056",
      text = "Recommended - Cut one set of logs, use them on the middle fire pit, and then lure the Beast behind it to avoid attacks while cutting the remaining logs on the opposite side.",
      trackerValue = 8,
    },
    {
      id = "s8057",
      text = "(Optional) Restock your food and return to Summer to continue.",
      trackerValue = 9,
    },
    {
      id = "s8058",
      dialog = { "Yes, I know what to do." },
      info = { "You can read up on phase 2 before entering." },
      text = "Enter the next room by going through the passage in the south-east corner. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s8059",
      text = "Phase 2: The goal of this room is to avoid the beasts ranged attacks until a dark core comes out of the beast. The dark core will jump at the player, who needs to dig a soft soil patch and lure the core into it 3 times.",
      trackerValue = 11,
    },
    {
      id = "s8060",
      text = "Recommended - as it is easy to run out of run energy here, moving in short sprints outside the beasts range helps.",
      trackerValue = 12,
    },
    {
      id = "s8061",
      dialog = { "Yes, I am ready." },
      info = { "You can read up on phase 3 before entering" },
      text = "Enter the next room by going through the passage to the east. (Chat 1)",
      trackerValue = 13,
    },
    {
      id = "s8062",
      text = "Phase 3: Pick a color (red, blue, yellow). Follow where the coloured spirit enters.",
      trackerValue = 14,
    },
    {
      id = "s8063",
      text = "The beast will charge a coloured attack. If it matches the colored spirit you followed, quickly bless the grave to damage the beast.",
      trackerValue = 15,
    },
    { id = "s8064", text = "Repeat once for each of the three colours.", trackerValue = 16 },
    {
      id = "s8065",
      dialog = { "Alright, I'll come with you." },
      text = "Talk to the spirits (Chat 1) then once outside, talk again.",
      trackerValue = 17,
    },
    { id = "s8066", text = "Quest complete!", trackerValue = 18 },
  },
  spec = "1.0",
}
