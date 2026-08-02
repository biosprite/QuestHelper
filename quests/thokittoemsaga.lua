return {
  id = "thokittoemsaga",
  title = "Thok It To 'Em (saga)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Dungeoneering", level = 59, text = "59 Dungeoneering" },
    },
    other = {
      { text = "Find and free Skaldrun from the frozen floors in Daemonheim" },
    },
  },
  itemsRequired = {
    { name = "Ring of kinship to find scribbled notes" },
  },
  recommended = {
    items = {
      { name = "70 Strength" },
    },
  },
  enemies = {
    { name = "3 Cowards in armour (level 82)" },
    { name = "Girly warrior (level 82)" },
    { name = "Weaker than Thok (level 82)" },
    { name = "3 Namby-pamby (level 82)" },
    { name = "Splinter-lobber (level 82)" },
    { name = "Weakling (level 82)" },
    { name = "4 Ramokee bloodragers (level 103)" },
    { name = "2 Ramokee skinweaver (level 103)" },
    { name = "Ramokee deathslinger (level 103)" },
    { name = "squishy ghosts" },
    { name = "Stomp (level 77)" },
    { name = "Thing with eyes (level 69)" },
    { name = "Walking icecube (level 81)" },
    { name = "Warped gulega (level 99)" },
    {
      name = "Optional: ugly (level 104), Armoured cow thing (level 62), Bulky warrior (level 114), Coward with bow (level 105), Gobby demon (level 119)",
    },
  },
  rewards = { other = { "You receive two new books.", "Abridged", "Unabridged" } },
  steps = {
    {
      id = "s11488",
      text = "Find the scribbled note while raiding the 30-35 Abandoned 2 floors of Daemonheim, and recover memory of it.",
      trackerValue = 0,
    },
    {
      id = "s11489",
      dialog = { "Forgot what he says here", "Tell me a story" },
      text = "Talk to Skaldrun and ask him to tell you a story. (Chat 1-1)",
      trackerValue = 1,
    },
    {
      id = "s11490",
      text = "You need to bank everything, including the ring of kinship.",
      trackerValue = 2,
    },
    {
      id = "s11491",
      text = "If the option to start this saga is not available, that means you haven't found the scribbled note on the floor inside Daemonheim.",
      trackerValue = 3,
    },
    {
      id = "s11492",
      text = "Starting room--- Kill Stomp like you would in a normal dungeon.",
      trackerValue = 4,
    },
    {
      id = "s11493",
      text = "Thok--- As Thok, continue down the ladder and kill The Thing with eyes.",
      trackerValue = 5,
    },
    {
      id = "s11494",
      text = "Big Rock Room---- Continue east and Exorcise Dark Spirit to the east.",
      trackerValue = 6,
    },
    {
      id = "s11495",
      text = "Kill the 2 enemies in the next room and continue south.",
      trackerValue = 7,
    },
    {
      id = "s11496",
      text = "Kill the 3 enemies in the next room and continue east.",
      trackerValue = 8,
    },
    {
      id = "s11497",
      text = "Pick up the Silver curvy thing to the southeast and return back to the starting room to unlock the Silver wibbly thing.",
      trackerValue = 9,
    },
    {
      id = "s11498",
      text = "Activate the big rock and kill all the squishy ghosts until the monolith is fully charged then continue north.",
      trackerValue = 10,
    },
    {
      id = "s11499",
      text = "Coward with a bow------ Head west and kill the coward with a bow.",
      trackerValue = 11,
    },
    {
      id = "s11500",
      text = "Once he has been killed, run back to the room where the Silver curvy thing was found (marked by the summoning icon on the minimap).",
      trackerValue = 12,
    },
    {
      id = "s11501",
      text = "Next, continue through the rooms to the east, north and east again.",
      trackerValue = 13,
    },
    {
      id = "s11502",
      text = "Take the Red block from the floor.----- If additional food is required, Crunchy rune rocks can be acquired from the supply table.",
      trackerValue = 14,
    },
    {
      id = "s11503",
      text = "Bulky Warrior----- Run back through the rooms: west, south, and 2 more rooms west.",
      trackerValue = 15,
    },
    {
      id = "s11504",
      text = "Enter the southern door, then go west by unlocking the Red wibbly thing.",
      trackerValue = 16,
    },
    {
      id = "s11505",
      text = "Attempt to imbue the tiles 3 times. On the third try, Thok will manage to imbue all the tiles correctly.",
      trackerValue = 17,
    },
    {
      id = "s11506",
      text = "Take the Blue pointed thing in the northwestern corner of the room.",
      trackerValue = 18,
    },
    {
      id = "s11507",
      text = "Go into the next room with the Bulky warrior. Kill him and move out of the direction he is facing if he prepares to charge.",
      trackerValue = 19,
    },
    {
      id = "s11508",
      text = "Once the bulky warrior has been defeated, return to the room with the summoning icon indicated on the minimap.",
      trackerValue = 20,
    },
    { id = "s11509", text = "Unlock the Blue wibbly thing.", trackerValue = 21 },
    {
      id = "s11510",
      text = "Upon entering the room, take a pickaxe from the rock and equip it.",
      trackerValue = 22,
    },
    {
      id = "s11511",
      text = "Attack the Armoured cow thing until its armour is destroyed.",
      trackerValue = 23,
    },
    { id = "s11512", text = "Continue the fight with Thok's sword.", trackerValue = 24 },
    {
      id = "s11513",
      text = "After the fight, go back to the room with the supply table (North-East side).",
      trackerValue = 25,
    },
    {
      id = "s11514",
      text = "In the room to the north, kill the Ramokee skinweaver first, then move on to killing the other ramokees.",
      trackerValue = 26,
    },
    {
      id = "s11515",
      text = "Moving to the next room, talk to Thok-blocker until it allows you to enter the room.",
      trackerValue = 27,
    },
    {
      id = "s11516",
      text = "Pick up the Orange stick thing in the southeast corner of the room, and return to the room to the east.",
      trackerValue = 28,
    },
    {
      id = "s11517",
      text = "Unlock the Orange wibbly thing to face Gobby demon.",
      trackerValue = 29,
    },
    {
      id = "s11518",
      text = "Thok should be able to kill the demon before any of its attacks are used. However, if portals appear on the ground, move away from them and continue attacking.",
      trackerValue = 30,
    },
    {
      id = "s11519",
      text = "Go back through the door, then head through the rooms all the way to the west.",
      trackerValue = 31,
    },
    {
      id = "s11520",
      text = "Kill Warped Gulega. Avoid the 1 lifepoint attack by moving 1 square away when tentacles appear on the ground.",
      trackerValue = 32,
    },
    {
      id = "s11521",
      dialog = { "[Tell her about Marmaros]", "[Take her to Marmaros]" },
      text = "Talk to Pretty Lass. (Chat 1-2)",
      trackerValue = 33,
    },
    {
      id = "s11522",
      text = "Kill the Walking ice cube.----- Every 25% damage dealt it will encase itself in ice and running around the dungeon will avoid the player from being hit.",
      trackerValue = 34,
    },
    { id = "s11523", text = "Saga complete!", trackerValue = 35 },
  },
  spec = "1.0",
}
