return {
  id = "lovestory",
  title = "Love Story",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Construction", level = 68, text = "68 Construction" },
      { skill = "Crafting", level = 67, text = "67 Crafting" },
      { skill = "Magic", level = 77, text = "77 Magic" },
      { skill = "Smithing", level = 68, text = "68 Smithing" }
    },
    quests = {
      { title = "Priest in Peril" },
      { title = "Recipe for Disaster: Another Cook's Quest" },
      { title = "Cook's Assistant" },
      { title = "Lost City" },
      { title = "Heroes' Quest" },
      { title = "Shield of Arrav" },
      { title = "Dragon Slayer" },
      { title = "Druidic Ritual" },
      { title = "Lost City" },
      { title = "Merlin's Crystal" },
      { title = "Family Crest" },
      { title = "Underground Pass" },
      { title = "Biohazard" },
      { title = "Plague City" },
      { title = "Waterfall Quest" },
      { title = "Shilo Village" }
    },
    other = {
      { text = "Partial completion of Legends' Quest" },
      { text = "56 quest points" },
      { text = "107 quest points" }
    }
  },
  itemsRequired = {
    { oneOf = { { id = 2353, name = "Steel bar" }, { id = 8792, name = "Clockwork" } }, name = "Steel bar or Clockwork" },
    { id = 2359, name = "Mithril bar" },
    { id = 8778, name = "2 Oak planks" }
  },
  recommended = {
    items = {
      { name = "Protection from dragonfire" },
      { name = "Good armour, food and weapons for multiple combat styles" },
      { name = "Items to restore Prayer points or reduced stats" },
      { name = "Items to boost combat stats" }
    }
  },
  enemies = {
    { name = "Zenevivia - level 95" },
    { name = "Pit iron dragon - level 97" },
    { name = "Pit black demon - level 84" },
    { name = "Pit scabarite - level 81" },
    { name = "Pit rock protector - level 77" },
    { name = "Pit ogre - level 70" },
    { name = "Pit dog - level 63" }
  },
  rewards = {
    other = { "50,000 XP in Construction and Magic", "40,000 XP in Smithing and Crafting", "30,000 coins", "Ability to chip teleport to house tablets", "Dark stone decorating style and ability to build dragon-themed items." }
  },
  steps = {
    {
      id = "s4636",
      text = "Talk to Mabel in the barn east of the Draynor Village lodestone. (Chat 1-OK-3)",
      trackerValue = 0
    },
    { id = "s4637", text = "Go up the ladder.", trackerValue = 1 },
    { id = "s4638", text = "Solve the hay bale puzzle. Solution in Images.", trackerValue = 2 },
    {
      id = "s4639",
      text = "As you arrive, go north once and push the one hay bale there all the way to the western wall.",
      trackerValue = 3
    },
    {
      id = "s4640",
      text = "Standing where you are, push a pair of hay bales at your immediate south twice.",
      trackerValue = 4
    },
    {
      id = "s4641",
      text = "Go one square east and push another pair of hay bales to the south.",
      trackerValue = 5
    },
    { id = "s4642", text = "Push the single hay bale directly west of you.", trackerValue = 6 },
    {
      id = "s4643",
      text = "Finally, push the two hay bales to the south of you to clear the path.",
      trackerValue = 7
    },
    { id = "s4644", text = "Pick up the ring.", trackerValue = 8 },
    { id = "s4645", text = "Climb down the ladder.", trackerValue = 9 },
    { id = "s4646", text = "Talk to Zenevivia. (Chat 3-2-1-3)", trackerValue = 10 },
    { id = "s4647", text = "Search any hay bale for a twig, give it to her.", trackerValue = 11 },
    { id = "s4648", text = "Talk to her again. (Chat 2-2-5)", trackerValue = 12 },
    {
      id = "s4649",
      text = "Go to Draynor Village and talk to the Wise Old Man. (Chat 2-1)",
      trackerValue = 13
    },
    {
      id = "s4650",
      text = "After the cutscene, talk to him outside his house. If you have a familiar summoned then you must dismiss it to be able to progress. (Chat 2-1)",
      trackerValue = 14
    },
    {
      id = "s4651",
      text = "Head to the Rimmington house portal, talk to him again. (Chat ~-3)",
      trackerValue = 15
    },
    {
      id = "s4652",
      text = "When he leaves, walk to the house just east of the portal and talk to him once more. (Chat 2)",
      trackerValue = 16
    },
    {
      id = "s4653",
      text = "Open the \"chipped\" teleport to house tablet, solve the puzzle by dragging and dropping tiles from the left side on to the correct spots. Image of solution in images.",
      trackerValue = 17
    },
    {
      id = "s4654",
      text = "Items needed: 2 oak plank, 1 mithril bar, 1 steel bar or Clockwork--- While standing next to the Wise Old Man, break the chipped tablet.",
      trackerValue = 18
    },
    { id = "s4655", text = "Enter the dungeon. (Chat 2)", trackerValue = 19 },
    {
      id = "s4656",
      text = "After the cutscene, continue dialogue with the Wise Old Man. (Chat 2)",
      trackerValue = 20
    },
    {
      id = "s4657",
      text = "Craft via on the Clockmaker's bench in the workshop room. (Chat 1)",
      trackerValue = 21
    },
    { id = "s4658", text = "Use the bench again to create a dummy. (Chat 1)", trackerValue = 22 },
    {
      id = "s4659",
      text = "Enter the dungeon. During this part, there will be a pulsating purple light around your screen. Any players sensitive to flashing lights should proceed with caution.",
      trackerValue = 23
    },
    {
      id = "s4660",
      text = "Traverse through the dungeon, deactivating all the traps by walking on them and then return to the surface. Pit guardian rooms have 2 traps each, except for the scabarite room, having only one.",
      trackerValue = 24
    },
    { id = "s4661", text = "Climb the staircase. (Chat 1)", trackerValue = 25 },
    { id = "s4662", text = "Enter the dungeon. (Chat 1)", trackerValue = 26 },
    {
      id = "s4663",
      text = "Traverse through the dungeon, killing all the enemies.",
      trackerValue = 27
    },
    {
      id = "s4664",
      text = "Enter the final door, talk to the Wise Old Man. (Chat ~-2-4)",
      trackerValue = 28
    },
    {
      id = "s4665",
      text = "Take this time to bank for combat supplies. When you're ready climb the stairs.",
      trackerValue = 29
    },
    {
      id = "s4666",
      text = "Talk to Zenevivia to start the battle. If you fail your first attempts, return to the Wise Old Man at the house in Rimmington. Right click on the house teleport tabs to modify them for another teleport to the fight.",
      trackerValue = 30
    },
    {
      id = "s4667",
      text = "Avoid the flames on the floor, they deal low damage.",
      trackerValue = 31
    },
    {
      id = "s4668",
      text = "Zenevivia uses magic spells and flames on the floor that can quickly deal around 600 damage.",
      trackerValue = 32
    },
    {
      id = "s4669",
      text = "She will sometimes use protection prayers so prepare to switch attack styles.",
      trackerValue = 33
    },
    { id = "s4670", text = "After she is defeated, talk to her.", trackerValue = 34 },
    { id = "s4671", text = "You will return to Draynor Village.", trackerValue = 35 },
    {
      id = "s4672",
      text = "Talk to Zenevivia in the Wise Old Man's house. (Chat 4-2-1-1)",
      trackerValue = 36
    },
    {
      id = "s4673",
      text = "Go upstairs and look through the telescope and watch the Wizards' Tower Robbery.",
      trackerValue = 37
    },
    {
      id = "s4674",
      text = "Head downstairs, talk to Zenevivia again. (Chat 1-1)",
      trackerValue = 38
    },
    { id = "s4675", text = "Quest complete!", trackerValue = 39 }
  },
  spec = "1.0"
}
