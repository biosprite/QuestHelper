return {
  id = "heartofstone",
  title = "Heart of Stone",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Magic", level = 35, text = "35 Magic" },
      { skill = "Runecrafting", level = 25, text = "25 Runecrafting" }
    },
    quests = {
      { title = "Carnillean Rising" },
      { title = "The Blood Pact" },
      { title = "Hazeel Cult" },
      { title = "Rune Memories" },
      { title = "Rune Mysteries" }
    },
    other = {
      { text = "50 quest points" }
    }
  },
  itemsRequired = {
    {
      name = "Food and combat equipment to fight several enemies level 32-56 (preferably with Ranged or Magic)"
    }
  },
  recommended = {
    items = {
      { id = 22332, name = "Wicked hood (start of quest)." },
      { name = "Waterskins or an enchanted water tiara to survive the desert heat." },
      { name = "Completing the Crocodile Tears quest grants immunity against desert heat." },
      { name = "Amulet of glory for quick teleport to Karamja." }
    }
  },
  enemies = {
    { name = "BikKra's attendant (level 32) (numerous)" },
    { name = "FulKra's attendant (level 44) (numerous)" },
    { name = "Prehistoric abyssal (level 56)" }
  },
  rewards = {
    other = { "1,500 XP lamps in both Runecrafting and Magic", "2x 500 XP combat lamps", "Talk to Ariane to receive Kipple Nano golem pet" }
  },
  steps = {
    {
      id = "s3680",
      info = { "Dismiss any followers now. If you recently completed Carnillean Rising, you might have to re-log to start the quest." },
      text = "Interact with Xenia at the Wizards' Tower entrance south of Draynor Village. (Chat OK)",
      trackerValue = 0
    },
    { id = "s3681", text = "End their fight. (Chat ~)", trackerValue = 1 },
    {
      id = "s3682",
      text = "On the east side of the Wizards' Tower (outside, near the water), talk to Ariane. (Chat 1)",
      trackerValue = 2
    },
    {
      id = "s3683",
      text = "Talk to Kipple. (Chat 1-2) and solve the first puzzle.",
      trackerValue = 3
    },
    {
      id = "s3684",
      text = "Dismiss any followers now and talk to Kipple and note the location he tells you. (Chat 1)",
      trackerValue = 4
    },
    {
      id = "s3685",
      text = "Head to the Karamja Volcano Kipple will be near the entrance.",
      trackerValue = 5
    },
    {
      id = "s3686",
      text = "Right-click open tracker with Kipple to solve the second puzzle.",
      trackerValue = 6
    },
    { id = "s3687", text = "Enter the portal.", trackerValue = 7 },
    {
      id = "s3688",
      text = "Kill attendants while avoiding the fires until the green bar at the top fills up which averages 5 minutes.",
      trackerValue = 8
    },
    { id = "s3689", text = "Talk to FulKra. (Chat 1-1-4)", trackerValue = 9 },
    {
      id = "s3690",
      text = "Talk to Kipple and solve the third puzzle. (Chat 1)",
      trackerValue = 10
    },
    {
      id = "s3691",
      info = { "An easy way to get here is using the Wicked Hood law altar teleport. Remember no weapons or armour allowed on the island." },
      text = "Travel to the north half of Entrana, east of the dungeon entrance.",
      trackerValue = 11
    },
    {
      id = "s3692",
      text = "Right-click open tracker with Kipple and solve the fourth puzzle.",
      trackerValue = 12
    },
    { id = "s3693", text = "Enter the portal and open the Bik door.", trackerValue = 13 },
    {
      id = "s3694",
      info = { "Three basic weapons are provided." },
      text = "Equip a weapon and kill the attendants while staying close to Kipple.",
      trackerValue = 14
    },
    {
      id = "s3695",
      text = "Once Kipple has placed 3 attendants by the door, light them.",
      trackerValue = 15
    },
    { id = "s3696", text = "Talk to BikKra. (Chat 1-2-1-4-4)", trackerValue = 16 },
    {
      id = "s3697",
      text = "Talk to Kipple and solve the fifth puzzle. (Chat 1)",
      trackerValue = 17
    },
    { id = "s3698", text = "Head to Taverley and climb up White Wolf Mountain.", trackerValue = 18 },
    {
      id = "s3699",
      text = "Right-click open tracker with Kipple to solve the sixth puzzle.",
      trackerValue = 19
    },
    { id = "s3700", text = "Enter the portal.", trackerValue = 20 },
    {
      id = "s3701",
      info = { "Each circuit node outputs a certain amount of power, but some nodes will consume more power than they generate, causing your total units to decrease instead.", "The white spires will redirect power to its other pair.", "You need to match the number of power units by activating or deactivating the correct nodes.", "Solution may be similar to the image." },
      text = "Click the circuit nodes until you match the power. Note some nodes will remove power, solution to the puzzle is at this quest step.",
      trackerValue = 21
    },
    { id = "s3702", text = "Talk to WenKra. (Chat 1-1-1-4)", trackerValue = 22 },
    {
      id = "s3703",
      text = "Talk to Kipple and solve the seventh puzzle. (Chat 1)",
      trackerValue = 23
    },
    {
      id = "s3704",
      text = "Head south of the agility pyramid and east of Sophanem.",
      trackerValue = 24
    },
    {
      id = "s3705",
      text = "Right-click open tracker with Kipple to solve the eighth puzzle.",
      trackerValue = 25
    },
    { id = "s3706", text = "Head south and enter the portal.", trackerValue = 26 },
    { id = "s3707", text = "Search any shelf.", trackerValue = 27 },
    {
      id = "s3708",
      info = { "Correction with Transition", "Dispersal with Arrival", "Evolution with Imprinting", "Predator with Focus", "Conflict with Condemnation" },
      text = "Combine the following ( Right-Click Use ) in Additional Information.",
      trackerValue = 28
    },
    { id = "s3709", text = "Combine Ariane and the Golem and Golem and I", trackerValue = 29 },
    { id = "s3710", text = "Use the 4 combinations on JasKra.", trackerValue = 30 },
    { id = "s3711", text = "Talk to JasKra. (Chat 2)", trackerValue = 31 },
    { id = "s3712", text = "Talk to Kipple. (Chat 1)", trackerValue = 32 },
    {
      id = "s3713",
      text = "Head to the Lumbridge cemetery, south of the church.",
      trackerValue = 33
    },
    { id = "s3714", text = "Enter the portal for a cutscene. (Chat ~-~-~)", trackerValue = 34 },
    {
      id = "s3715",
      info = { "Do not attack the prehistoric abyssal yet, avoid his energy balls.", "Keep running around the cave until Kipple finds the correct spot.", "Destroy 3 abyssal anchors in total.", "Watch the cutscene.", "Kill the prehistoric abyssal as normal." },
      text = "Defeat the boss. The boss can hit up to 2,900 damage.",
      trackerValue = 35
    },
    { id = "s3716", text = "Talk to Ariane.", trackerValue = 36 },
    { id = "s3717", text = "Quest complete!", trackerValue = 37 }
  },
  spec = "1.0"
}
