return {
  id = "runemechanics",
  title = "Rune Mechanics",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 25, text = "25 Construction" },
      { skill = "Magic", level = 27, text = "27 Magic" },
      { skill = "Runecrafting", level = 20, text = "20 Runecrafting" },
    },
    quests = {
      { title = "Rune Mechanics" },
    },
  },
  itemsRequired = {
    { id = 4694, name = "5 steam runes (you MUST craft one during the quest; the rest can be bought)" },
    {
      oneOf = { { id = 554, name = "fire rune" }, { id = 555, name = "water rune" } },
      name = "1 fire rune or water rune (needed to craft the steam rune; 5 if crafting all 5 steam runes during the quest)",
    },
    {
      name = "Item to access fire altar if bringing water rune, or water altar if bringing fire rune (note that a fire talisman and water talisman are given to you in the quest)",
    },
    { id = 558, name = "5 mind runes" },
    { id = 559, name = "5 body runes" },
    { id = 1605, name = "2 emeralds" },
    {
      id = 7936,
      name = "21 pure essence (cannot be noted) (A wicked hood charged with an omni-talisman can be used to withdraw pure essence)",
    },
    { id = 6885, name = "Progress hat (and 5 or more pizazz points at the Mage Training Arena)" },
  },
  recommended = {
    items = {
      { id = 54004, name = "Transportation to Mage Training Arena such as a ring of duelling or mystical sand seed" },
    },
  },
  rewards = {
    other = {
      "900 Construction XP",
      "2,300 Magic XP",
      "1,850 Runecrafting XP",
      "Rune guardian pet",
      "Fire talisman or water talisman",
      "Binding necklace",
    },
  },
  steps = {
    {
      id = "s7254",
      dialog = { "[Accept Quest]" },
      text = "Talk to Apprentice Clerval in the basement of the Mage Training Arena. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s7255",
      text = "Items needed: 5 steam runes, 5 mind runes, 5 body runes, 5 water rune (if at fire altar) or 5 fire rune (if at water altar), 5 pure essence",
      trackerValue = 1,
    },
    {
      id = "s7256",
      dialog = { "Complement him and massage his ego." },
      text = "Talk to Wizard Dougal who is also in the basement. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s7257",
      text = "You need four free spaces in your inventory for Dougal to give you items. If he doesn't give you the items, he will not accept the steam runes.",
      trackerValue = 3,
    },
    {
      id = "s7258",
      text = "Craft at least one steam rune. The remaining runes (4 steam runes, 5 mind runes, 5 body runes) can be obtained or bought ahead of time.",
      trackerValue = 4,
    },
    { id = "s7259", text = "Talk to Wizard Dougal.", trackerValue = 5 },
    { id = "s7260", text = "Give the runes to Clerval.", trackerValue = 6 },
    {
      id = "s7261",
      dialog = { "I guess I'll give it a try." },
      text = "Talk to Wizard Edvin who is also in the basement. (You will need to dismiss any pets currently active) (Chat 1)",
      trackerValue = 7,
    },
    { id = "s7262", text = "Solve the portal maze.", trackerValue = 8 },
    {
      id = "s7263",
      text = "From the start, go through the west portal, then go to the northern portal 3 times.",
      trackerValue = 9,
    },
    { id = "s7264", text = "Take Edvin's tool to Clerval.", trackerValue = 10 },
    { id = "s7265", text = "Items needed: 2 emeralds, 20 pure essence", trackerValue = 11 },
    {
      id = "s7266",
      text = "Obtain five Pizazz points from any of the Mage Training Arena minigames, if you don't already have five. Enchanting pizazz points are arguably the easiest to obtain by casting lvl-5 enchant on a dragonstone lying on the arena floor.",
      trackerValue = 12,
    },
    {
      id = "s7267",
      dialog = { "Get back on topic!", "Get back on topic!" },
      text = "Talk to Wizard Shug on the top floor of the arena. (Chat 2-2)",
      trackerValue = 13,
    },
    {
      id = "s7268",
      text = "Enchant the emeralds using the workbench by Clerval.",
      trackerValue = 14,
    },
    {
      id = "s7269",
      dialog = { "Comfort and reassure him." },
      text = "Talk to Clerval, holding 20 pure essence. (Chat 2)",
      trackerValue = 15,
    },
    { id = "s7270", text = "Fix the animation table nearby.", trackerValue = 16 },
    {
      id = "s7271",
      text = "The solution to the wire puzzle. (Click to enlarge.)",
      trackerValue = 17,
    },
    {
      id = "s7272",
      dialog = { "You are useless, but, yes, I'll do it." },
      text = "When finished, click the green check button. (Chat 1)",
      trackerValue = 18,
    },
    { id = "s7273", text = "Use the carving tool on the lump of rune essence.", trackerValue = 19 },
    { id = "s7274", text = "Talk to Clerval.", trackerValue = 20 },
    { id = "s7275", text = "Quest complete!", trackerValue = 21 },
  },
  spec = "1.0",
}
