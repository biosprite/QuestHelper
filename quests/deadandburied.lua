return {
  id = "deadandburied",
  title = "Dead and Buried",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Unwelcome Guests" },
      { title = "Murder on the Border" },
      { title = "New Foundations" }
    },
    other = {
      { text = "Must have built Town Hall (Tier 1)" },
      { text = "Must have built Command Centre (Tier 1)" },
      { text = "Must have built Workshop (Tier 1)" },
      { text = "Must have built Chapel (Tier 1)" },
      { text = "Must have built the eastern border wall" }
    }
  },
  itemsRequired = {
    { oneOf = { { id = 54460, name = "stone wall segments", quantity = 6 }, { id = 3420, name = "limestone bricks", quantity = 24 } }, name = "6 stone wall segments or 24 limestone bricks" },
    { id = 54852, name = "14 acadia frames or 168 acadia planks/logs" }
  },
  recommended = {
    items = {
      { name = "Food and combat equipment" },
      { name = "50 Woodcutting for Acadia logs" }
    }
  },
  enemies = {
    { name = "Three material ghouls, which scale to your combat level" },
    { name = "22 the Nightmares, which scale to your combat level" },
    { name = "10 fetid zombies, which scale to your combat level" }
  },
  rewards = {
    other = { "Construction XP lamp (8,000 Construction XP)", "Prismatic XP lamp (3,000 XP - requires level 30)", "Ability to build all three tiers of the Fort Forinthry ranger's workroom." }
  },
  steps = {
    {
      id = "s1576",
      dialog = { "Talk about 'Dead and Buried'.", "Accept Quest" },
      highlights = {
        { id = 30694, coords = { 3292, 3543, 0 }, kind = "npc", name = "The Raptor" }
      },
      text = "Talk to the Raptor in Fort Forinthry (lodestone: Fort Forinthry). (Chat 1-OK)",
      trackerValue = 0
    },
    {
      id = "s1577",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3302, 3561, 0 }, kind = "tile" }
      },
      text = "Continue with the portal in front of the Town Hall to enter. (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s1578",
      dialog = { "Any option", "(Conclude interview.)", "Yes, I've asked enough questions." },
      text = "Talk to the Herald of Varrock. (Chat ~-~-~-4-1)",
      trackerValue = 2
    },
    {
      id = "s1579",
      dialog = { "Talk about 'Dead and Buried'." },
      highlights = {
        { id = 32412, coords = { 3285, 3557, 0 }, kind = "npc", name = "Bill" }
      },
      text = "Talk to Bill. (Chat 1)",
      trackerValue = 3
    },
    {
      id = "s1580",
      highlights = {
        { coords = { 3286, 3556, 0 }, kind = "tile" },
        { coords = { 3286, 3555, 0 }, kind = "tile" }
      },
      text = "Check plans on the Fort Forinthry (lodestone: Fort Forinthry) blueprints and select Ranger's Workroom (Tier 1).",
      trackerValue = 4
    },
    {
      id = "s1581",
      highlights = {
        { coords = { 3287, 3538, 0 }, kind = "tile" },
        { coords = { 3287, 3539, 0 }, kind = "tile" },
        { coords = { 3286, 3539, 0 }, kind = "tile" },
        { coords = { 3286, 3540, 0 }, kind = "tile" },
        { coords = { 3286, 3538, 0 }, kind = "tile" },
        { coords = { 3286, 3537, 0 }, kind = "tile" },
        { coords = { 3286, 3536, 0 }, kind = "tile" },
        { coords = { 3286, 3535, 0 }, kind = "tile" },
        { coords = { 3286, 3533, 0 }, kind = "tile" },
        { coords = { 3286, 3534, 0 }, kind = "tile" },
        { coords = { 3286, 3532, 0 }, kind = "tile" },
        { coords = { 3287, 3532, 0 }, kind = "tile" },
        { coords = { 3288, 3532, 0 }, kind = "tile" },
        { coords = { 3289, 3532, 0 }, kind = "tile" },
        { coords = { 3290, 3532, 0 }, kind = "tile" },
        { coords = { 3289, 3533, 0 }, kind = "tile" },
        { coords = { 3290, 3533, 0 }, kind = "tile" },
        { coords = { 3290, 3534, 0 }, kind = "tile" },
        { coords = { 3289, 3534, 0 }, kind = "tile" },
        { coords = { 3289, 3535, 0 }, kind = "tile" },
        { coords = { 3290, 3535, 0 }, kind = "tile" },
        { coords = { 3290, 3536, 0 }, kind = "tile" },
        { coords = { 3289, 3536, 0 }, kind = "tile" },
        { coords = { 3289, 3537, 0 }, kind = "tile" },
        { coords = { 3290, 3538, 0 }, kind = "tile" },
        { coords = { 3290, 3537, 0 }, kind = "tile" },
        { coords = { 3289, 3538, 0 }, kind = "tile" },
        { coords = { 3289, 3539, 0 }, kind = "tile" },
        { coords = { 3290, 3539, 0 }, kind = "tile" },
        { coords = { 3290, 3540, 0 }, kind = "tile" },
        { coords = { 3289, 3540, 0 }, kind = "tile" },
        { coords = { 3288, 3540, 0 }, kind = "tile" },
        { coords = { 3287, 3540, 0 }, kind = "tile" },
        { coords = { 3288, 3538, 0 }, kind = "tile" },
        { coords = { 3288, 3539, 0 }, kind = "tile" },
        { coords = { 3288, 3537, 0 }, kind = "tile" },
        { coords = { 3287, 3537, 0 }, kind = "tile" },
        { coords = { 3287, 3536, 0 }, kind = "tile" },
        { coords = { 3288, 3536, 0 }, kind = "tile" },
        { coords = { 3288, 3535, 0 }, kind = "tile" },
        { coords = { 3287, 3535, 0 }, kind = "tile" },
        { coords = { 3287, 3534, 0 }, kind = "tile" },
        { coords = { 3288, 3534, 0 }, kind = "tile" },
        { coords = { 3288, 3533, 0 }, kind = "tile" },
        { coords = { 3287, 3533, 0 }, kind = "tile" }
      },
      text = "Build the Ranger's Workroom in the south-west attached to the Guardhouse.",
      trackerValue = 5
    },
    {
      id = "s1582",
      highlights = {
        { id = 30715, coords = { 3289, 3535, 0 }, kind = "npc", name = "Guard captain Sofía" }
      },
      text = "Talk to guard captain Sofía in the newly-built Ranger's Workroom.",
      trackerValue = 6
    },
    {
      id = "s1583",
      dialog = { "Talk about 'Dead and Buried'." },
      highlights = {
        { id = 30694, coords = { 3292, 3543, 0 }, kind = "npc", name = "The Raptor" }
      },
      text = "Talk to the Raptor. (Chat 1)",
      trackerValue = 7
    },
    {
      id = "s1584",
      highlights = {
        { coords = { 3290, 3610, 0 }, kind = "tile" }
      },
      text = "Continue with the portal by the Wilderness crypt entrance outside the northern gate",
      trackerValue = 8
    },
    { id = "s1585", text = "Talk to the Raptor.", trackerValue = 9 },
    {
      id = "s1586",
      info = { "The materials won't show up in your inventory" },
      text = "Collect six out of nine materials from the six spooky holes in the western room.",
      trackerValue = 10
    },
    {
      id = "s1587",
      text = "Kill the three material ghouls that spawn to collect the last three materials.",
      trackerValue = 11
    },
    { id = "s1588", text = "Construct the bridge near the Raptor.", trackerValue = 12 },
    { id = "s1589", text = "Cross the bridge and investigate the ancient door.", trackerValue = 13 },
    {
      id = "s1590",
      text = "Push either of the two pillars. Switch to the Raptor and push the other pillar to unlock the door.",
      trackerValue = 14
    },
    {
      id = "s1591",
      text = "Search the ancient door to receive the dragonkin device.",
      trackerValue = 15
    },
    { id = "s1592", text = "Speak to the Raptor to show him the device.", trackerValue = 16 },
    {
      id = "s1593",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3209, 3489, 0 }, kind = "tile" }
      },
      text = "Go to the Varrock (lodestone: Varrock) Library and continue with the portal by the entrance. (Chat 1)",
      trackerValue = 17
    },
    { id = "s1594", text = "Talk to Reldo for a potion of dreamless sleep.", trackerValue = 18 },
    {
      id = "s1595",
      dialog = { "Enter dream." },
      text = "Drink the potion, then inspect the dragonkin device to enter the dream. (Chat 1)",
      trackerValue = 19
    },
    {
      id = "s1596",
      info = { "The aim is to step on the pressure plates, unlock all the boulders, and enter the final barrier.", "As the player, you can push and pull boulders one tile at a time.", "As the Raptor, you can push boulders five tiles, and pull by one tile.", "There may be a glitch where the boulder isn't visible, although it is there and interactable.", "For rooms that don't have enough boulders, you need to step on a pressure plate to spawn one." },
      text = "Player steps on a pressure plate.",
      trackerValue = 20
    },
    {
      id = "s1597",
      text = "Switch to the Raptor and step on the other pressure plate.",
      trackerValue = 21
    },
    {
      id = "s1598",
      text = "Pull and push the boulder to the middle plate outside boulder gate 2.",
      trackerValue = 22
    },
    { id = "s1599", text = "The player steps on a pressure plate.", trackerValue = 23 },
    {
      id = "s1600",
      text = "Switch to the Raptor and step on the other pressure plate.",
      trackerValue = 24
    },
    {
      id = "s1601",
      text = "Pull and push both boulders to the outer pressure plates at boulder gate 3.",
      trackerValue = 25
    },
    { id = "s1602", text = "The player steps on a pressure plate.", trackerValue = 26 },
    {
      id = "s1603",
      text = "Switch to the Raptor and step on the other pressure plate.",
      trackerValue = 27
    },
    {
      id = "s1604",
      text = "The player steps on either of the two furthest pressure plates from the gate.",
      trackerValue = 28
    },
    {
      id = "s1605",
      text = "Switch to the Raptor and push the boulder to any pressure plate next to the gate.",
      trackerValue = 29
    },
    { id = "s1606", text = "Repeat for the other pressure plate.", trackerValue = 30 },
    {
      id = "s1607",
      text = "The player steps on the pressure plate by the gate.",
      trackerValue = 31
    },
    {
      id = "s1608",
      text = "Switch to the Raptor and step on the pressure plate by the gate.",
      trackerValue = 32
    },
    {
      id = "s1609",
      text = "The Raptor steps on the western most pressure plate.",
      trackerValue = 33
    },
    {
      id = "s1610",
      text = "The player pulls the boulder and pushes it to the second pressure plate (going clockwise).",
      trackerValue = 34
    },
    {
      id = "s1611",
      info = { "If the second boulder does not spawn, exit to the lobby and continue again with the portal at the library." },
      text = "The player steps on the third pressure plate, and the second boulder appears.",
      trackerValue = 35
    },
    {
      id = "s1612",
      text = "The player pushes and pulls the boulder to the fourth pressure plate.",
      trackerValue = 36
    },
    {
      id = "s1613",
      text = "The player steps on the third pressure plate to open the gate.",
      trackerValue = 37
    },
    { id = "s1614", text = "Run to the strange girl to start a cutscene.", trackerValue = 38 },
    {
      id = "s1615",
      text = "Go through all the chat options, then delve deeper into the dream.",
      trackerValue = 39
    },
    { id = "s1616", text = "Interact with the dim light.", trackerValue = 40 },
    {
      id = "s1617",
      info = { "Currently this part is glitched if you are in a group, which will prevent the player from progressing as expected. Simply leaving the group and re-entering the instance will allow progress." },
      text = "Lower the health of the Nightmares as the player, then swap to the Raptor to deal the finishing blow.",
      trackerValue = 41
    },
    {
      id = "s1618",
      text = "Interact with the pillar of light and talk with the character that appears.",
      trackerValue = 42
    },
    {
      id = "s1619",
      text = "Continue on the path, and repeat the same process with the dim lights along the way.",
      trackerValue = 43
    },
    { id = "s1620", text = "Finally, speak to the Raptor that appears.", trackerValue = 44 },
    {
      id = "s1621",
      text = "Read the ancient writings on the wall at the end of the path.",
      trackerValue = 45
    },
    {
      id = "s1622",
      text = "Finish talking to the Raptor, then go back to the crypt in the Wilderness.",
      trackerValue = 46
    },
    {
      id = "s1623",
      highlights = {
        { coords = { 3290, 3610, 0 }, kind = "tile" }
      },
      text = "Continue with the portal in front of the crypt.",
      trackerValue = 47
    },
    {
      id = "s1624",
      text = "Enter the ancient door, then investigate the map table in the central room.",
      trackerValue = 48
    },
    {
      id = "s1625",
      info = { "Do not leave the crypt." },
      text = "Kill fetid zombies around the crypt and collect 10 map pieces.",
      trackerValue = 49
    },
    { id = "s1626", text = "Deposit onto the map table to start the puzzle.", trackerValue = 50 },
    {
      id = "s1627",
      info = { "Speaking to the Raptor to turn on accessibility mode is advised; this will highlight tiles while they are in the correct position." },
      text = "Complete the map (*image*) using the same strategy as for solving a puzzle box or sliding puzzle.",
      trackerValue = 51
    },
    {
      id = "s1628",
      text = "Finish the following dialogue with the Raptor before continuing.",
      trackerValue = 52
    },
    {
      id = "s1629",
      dialog = { "Talk about quests." },
      highlights = {
        { id = 30711, coords = { 3318, 3540, 0 }, kind = "npc", name = "Overseer Siv" }
      },
      text = "Talk to Overseer Siv in the Command Centre back at Fort Forinthry (lodestone: Fort Forinthry). (Chat 2)",
      trackerValue = 53
    },
    {
      id = "s1630",
      highlights = {
        { id = 30694, coords = { 3292, 3543, 0 }, kind = "npc", name = "The Raptor" }
      },
      text = "Talk to the Raptor to finish the quest.",
      trackerValue = 54
    },
    { id = "s1631", text = "Quest complete!", trackerValue = 55 }
  },
  spec = "1.0"
}
