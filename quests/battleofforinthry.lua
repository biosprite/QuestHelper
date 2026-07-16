return {
  id = "battleofforinthry",
  title = "Battle of Forinthry",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 60, text = "60 Necromancy" },
    },
    quests = {
      { title = "Ancient Awakening" },
      { title = "Dead and Buried" },
      { title = "Unwelcome Guests" },
      { title = "Murder on the Border" },
      { title = "New Foundations" },
    },
    other = {
      { text = "Must have built Town Hall (Tier 1)" },
      { text = "Must have built Command Centre (Tier 1)" },
      { text = "Must have built Workshop (Tier 1)" },
      { text = "Must have built Chapel (Tier 1)" },
      { text = "Must have built the eastern border wall" },
      { text = "Must have built Grove cabin (Tier 1)" },
      { text = "Must have built Botanist's Workbench (Tier 1)" },
    },
  },
  enemies = {
    { name = "Three undead giants (level 300)" },
    { name = "Zemouregal (Leveled to Player)" },
    { name = "Vorkath (level 789)" },
  },
  rewards = {
    other = {
      "Necromancy XP lamp (30,000 Necromancy XP)",
      "Access to the Zemouregal & Vorkath boss encounter via a commemorative statue in the town hall.",
    },
  },
  steps = {
    {
      id = "s498",
      dialog = { "Talk about 'Battle of Forinthry'.", "Accept Quest", "Yes, I am ready." },
      highlights = {
        { id = 13955, coords = { 3291, 3544, 0 }, kind = "npc", name = "The Raptor" },
      },
      info = { "If the option for the quest isn't available, check that you have built all needed fort buildings." },
      text = "Talk to the Raptor in Fort Forinthry (lodestone: Fort Forinthry). (Chat 1-OK-1)",
      trackerValue = 0,
    },
    {
      id = "s499",
      highlights = {
        { id = 13955, coords = { 3291, 3544, 0 }, kind = "npc", name = "The Raptor" },
      },
      text = "Watch the cutscene.",
      trackerValue = 1,
    },
    {
      id = "s500",
      highlights = {
        { coords = { 3283, 3576, 0 }, kind = "tile" },
      },
      info = { "The battle is in story mode and a death will result in appearing near the Raptor. This is a safe death." },
      text = "Begin Encounter with Fort Forinthry (lodestone: Fort Forinthry) Gate.",
      trackerValue = 2,
    },
    { id = "s501", text = "Run north to the camp with an undead giant.", trackerValue = 3 },
    {
      id = "s502",
      highlights = {
        { id = 30542, coords = { 1241, 2207, 0 }, kind = "npc", name = "Undead Giant" },
      },
      info = { "The other enemies are optional." },
      text = "Kill the undead giant.",
      trackerValue = 4,
    },
    {
      id = "s503",
      highlights = {
        { coords = { 1246, 2205, 0 }, kind = "tile" },
      },
      text = "Disrupt the place of power.",
      trackerValue = 5,
    },
    { id = "s504", text = "Head west.", trackerValue = 6 },
    {
      id = "s505",
      highlights = {
        { id = 30542, coords = { 1192, 2196, 0 }, kind = "npc", name = "Undead Giant" },
      },
      info = { "The other enemies are optional." },
      text = "Kill the undead giant.",
      trackerValue = 7,
    },
    {
      id = "s506",
      highlights = {
        { coords = { 1191, 2200, 0 }, kind = "tile" },
      },
      text = "Disrupt the place of power.",
      trackerValue = 8,
    },
    { id = "s507", text = "Head south.", trackerValue = 9 },
    {
      id = "s508",
      highlights = {
        { id = 30542, coords = { 1184, 2146, 0 }, kind = "npc", name = "Undead Giant" },
      },
      info = { "The other enemies are optional." },
      text = "Kill the undead giant.",
      trackerValue = 10,
    },
    {
      id = "s509",
      highlights = {
        { coords = { 1183, 2150, 0 }, kind = "tile" },
      },
      text = "Disrupt the place of power.",
      trackerValue = 11,
    },
    {
      id = "s510",
      highlights = {
        { id = 14270, coords = { 1341, 2159, 0 }, kind = "npc", name = "Zemouregal" },
      },
      info = {
        "Pray Protect from Necromancy or Deflect Necromancy(Deflect Necromancy).",
        "Drink a dose of antifire.",
        "First use of *extra action* Ballista after Vorkath lands.",
        "Dive, Surge, or Escape during Vorkath's AoE (10x10 area).",
        'Second use of extra action Ballista when the Raptor mentions "Ready the Ballista"',
        "Use Ballista as often as possible after this.",
        "Target Zemouregal only after killing Vorkath.",
      },
      text = "Defeat the Zemouregal & Vorkath encounter.",
      trackerValue = 12,
    },
    {
      id = "s511",
      highlights = {
        { id = 13955, coords = { 3291, 3544, 0 }, kind = "npc", name = "The Raptor" },
      },
      text = "Talk to the Raptor, near the Guardhouse.",
      trackerValue = 13,
    },
    {
      id = "s512",
      highlights = {
        { id = 13934, coords = { 3292, 3535, 0 }, kind = "npc", name = "Guard captain Sofía" },
        { id = 29811, coords = { 3293, 3534, 0 }, kind = "npc", name = "Overseer Siv" },
      },
      info = { "1 / 5 groups found." },
      text = "Talk to guard captain Sofía or Overseer Siv in the Guardhouse.",
      trackerValue = 14,
    },
    {
      id = "s513",
      highlights = {
        { id = 29808, coords = { 3312, 3537, 0 }, kind = "npc", name = "Aster" },
        { id = 19480, coords = { 3313, 3536, 0 }, kind = "npc", name = "Bill" },
      },
      info = { "2 / 5 groups found." },
      text = "Talk to Aster or Bill in the Command Centre.",
      trackerValue = 15,
    },
    {
      id = "s514",
      highlights = {
        { id = 25855, coords = { 3326, 3541, 0 }, kind = "npc", name = "Zoe" },
        { id = 30073, coords = { 3327, 3540, 0 }, kind = "npc", name = "Oak (Fort Forinthry)" },
      },
      info = { "3 / 5 groups found." },
      text = "Talk to Oak or Zoe east of the Command Centre.",
      trackerValue = 16,
    },
    {
      id = "s515",
      highlights = {
        { id = 29815, coords = { 3329, 3562, 0 }, kind = "npc", name = "Copperpot" },
        { id = 14782, coords = { 3330, 3561, 0 }, kind = "npc", name = "Father Flint" },
        { id = 26135, coords = { 3329, 3560, 0 }, kind = "npc", name = "Granny Rowan" },
      },
      info = { "4 / 5 groups found." },
      text = "Talk to Copperpot, Father Flint or Granny Rowan in the Chapel.",
      trackerValue = 17,
    },
    {
      id = "s516",
      highlights = {
        { id = 29941, coords = { 3314, 3567, 0 }, kind = "npc", name = "Princess" },
        { id = 29934, coords = { 3315, 3568, 0 }, kind = "npc", name = "Rodney" },
      },
      info = { "5 / 5 groups found." },
      text = "Talk to Princess or Rodney in the Kitchen.",
      trackerValue = 18,
    },
    {
      id = "s517",
      highlights = {
        { id = 13955, coords = { 3291, 3544, 0 }, kind = "npc", name = "The Raptor" },
      },
      text = "Talk to the Raptor, near the Guardhouse.",
      trackerValue = 19,
    },
    {
      id = "s518",
      highlights = {
        { id = 19480, coords = { 3300, 3571, 0 }, kind = "npc", name = "Bill" },
      },
      text = "Talk to Bill in the Town Hall.",
      trackerValue = 20,
    },
    {
      id = "s519",
      highlights = {
        { coords = { 3320, 3572, 0 }, kind = "tile" },
      },
      info = { "Talk to Zemouregal in his prison cell. (Chat ~)" },
      text = "Head east of the Kitchen and take 4 stone wall segments from the pile of stone.",
      trackerValue = 21,
    },
    {
      id = "s520",
      highlights = {
        { coords = { 3282, 3575, 0 }, kind = "tile" },
        { coords = { 3280, 3574, 0 }, kind = "tile" },
        { coords = { 3275, 3569, 0 }, kind = "tile" },
        { coords = { 3274, 3568, 0 }, kind = "tile" },
      },
      text = "Fully repair the fortifications with the 4 repair hotspots to the west, north of the broken Workshop.",
      trackerValue = 22,
    },
    {
      id = "s521",
      dialog = { "Yes, begin the feast." },
      highlights = {
        { id = 29808, coords = { 3299, 3570, 0 }, kind = "npc", name = "Aster" },
        { id = 29811, coords = { 3300, 3566, 0 }, kind = "npc", name = "Overseer Siv" },
        { id = 29934, coords = { 3308, 3570, 0 }, kind = "npc", name = "Rodney" },
      },
      text = "Talk to Aster, Overseer Siv, or Rodney in the Town Hall. (Chat 1)",
      trackerValue = 23,
    },
    {
      id = "s17498",
      highlights = {
        { id = 13955, coords = { 3291, 3544, 0 }, kind = "npc", name = "The Raptor" },
      },
      text = "Talk to the Raptor, near the Guardhouse.",
      trackerValue = 24,
    },
    {
      id = "s17499",
      highlights = {
        { coords = { 3324, 3537, 0 }, kind = "tile" },
      },
      text = "Enter floor hatch to the east of the Command Centre.",
      trackerValue = 25,
    },
    {
      id = "s17500",
      dialog = { "Any option" },
      highlights = {
        { id = 14270, coords = { 1948, 1707, 0 }, kind = "npc", name = "Zemouregal" },
      },
      text = "Talk to Zemouregal in his prison cell. (Chat ~)",
      trackerValue = 26,
    },
    { id = "s17501", text = "Quest complete!", trackerValue = 27 },
  },
  spec = "1.0",
}
