return {
  id = "ancientawakening",
  title = "Ancient Awakening",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 50, text = "50 Necromancy" },
    },
    quests = {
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
    },
  },
  recommended = {
    items = {
      { name = "85 Combat" },
      {
        id = 4081,
        name = "Salve amulet or salve amulet (e) for increased damage and accuracy against most of the enemies encountered",
      },
    },
  },
  enemies = {
    { name = "Four tomb zombies (level 40)" },
    { name = "waves consisting of:" },
    { name = "Necrotic slime (level 76)" },
    { name = "Phantom wizards (level 76)" },
    { name = "Skeleton archers (level 76)" },
    { name = "Zombie warriors (level 76)" },
    { name = "Phantom sorcerers (level 97)" },
    { name = "Skeleton knights (level 97)" },
    { name = "Skeleton rangers (level 97)" },
    { name = "Unstable zombies (level 97)" },
    { name = "Zombie knights (level 97)" },
    { name = "Undead giant (level 300)" },
  },
  rewards = {
    other = {
      "Necromancy XP lamp (15,000 Necromancy XP - requires level 50)",
      "Prismatic XP lamp (10,000 XP - requires level 50)",
      "Access to standard difficulty of the Ungael",
    },
  },
  steps = {
    {
      id = "s269",
      dialog = { "Talk about 'Ancient Awakening'.", "Accept Quest", "Any option" },
      highlights = {
        { id = 29811, coords = { 3318, 3540, 0 }, kind = "npc", name = "Overseer Siv" },
      },
      text = "Talk to Overseer Siv in Fort Forinthry (lodestone: Fort Forinthry). (Chat 2-OK-~)",
      trackerValue = 0,
    },
    {
      id = "s270",
      highlights = {
        { coords = { 3287, 3610, 0 }, kind = "tile" },
        { coords = { 3287, 3609, 0 }, kind = "tile" },
      },
      info = { "Beware of risen ghosts inside." },
      text = "Go north of Fort Forinthry (lodestone: Fort Forinthry) into the Wilderness crypt to the open sarcophagus.",
      trackerValue = 1,
    },
    {
      id = "s271",
      info = { "If the bridge is missing, log out and back in to have it reappear." },
      text = "Go across the bridge and enter the ancient door.",
      trackerValue = 2,
    },
    {
      id = "s272",
      dialog = { "Any option", "Any option", "Any option" },
      text = "Talk to any character near the map table. (Chat ~-~-~)",
      trackerValue = 3,
    },
    {
      id = "s273",
      info = {
        "Kill any tomb zombies that appear, and then collect the artefacts they drop.",
        "The zombies are based on your combat level, e.g. 3,200 life points at combat level 152.",
        "One can be collected from each Dragonkin artefact hotspot throughout the crypt as well.",
      },
      text = "Kill the undead giant.",
      trackerValue = 4,
    },
    {
      id = "s274",
      dialog = { "Any option" },
      text = "Talk to anyone near the map table again. (Chat ~)",
      trackerValue = 5,
    },
    {
      id = "s275",
      highlights = {
        { coords = { 3279, 3512, 0 }, kind = "tile" },
      },
      text = "Go to the Jolly Boar Inn, south-west of Fort Forinthry (lodestone: Fort Forinthry). Use the marker to continue the quest at the entrance, then stay on the 1st floor^([US]).",
      trackerValue = 6,
    },
    {
      id = "s276",
      dialog = { "I don't need to know your family history, Bill." },
      highlights = {
        { id = 19480, coords = { 3277, 3488, 0 }, kind = "npc", name = "Bill ( Ancient Awakening )" },
      },
      text = "Talk to Bill at the bar. (Chat 2)",
      trackerValue = 7,
    },
    {
      id = "s277",
      dialog = { "Let's skip the small talk." },
      highlights = {
        { id = 20846, coords = { 3276, 3503, 0 }, kind = "npc", name = "Ellamaria" },
      },
      text = "Go up the staircase, talk to Ellamaria. (Chat 4)",
      trackerValue = 8,
    },
    {
      id = "s278",
      highlights = {
        { coords = { 3155, 3364, 0 }, kind = "tile" },
      },
      info = { "West of Varrock lodestone (lodestone: Varrock)" },
      text = "Go west of Champions' Guild, near the bridge to Draynor Manor and continue Ancient Awakening.",
      trackerValue = 9,
    },
    {
      id = "s279",
      dialog = { "I need you to return to the fort." },
      highlights = {
        { id = 29808, coords = { 3160, 3356, 0 }, kind = "npc", name = "Aster" },
      },
      info = { "(Optional) Read mysterious letter." },
      text = "Talk to Aster slightly south. (Chat 3)",
      trackerValue = 10,
    },
    {
      id = "s280",
      text = "Go back to Fort Forinthry (lodestone: Fort Forinthry), continue Ancient Awakening at the Town Hall.",
      trackerValue = 11,
    },
    { id = "s281", text = "Talk to anyone in the Town Hall.", trackerValue = 12 },
    {
      id = "s282",
      dialog = { "Yes." },
      text = "Leave through the marker at the entrance to the Town Hall. (Chat 1)",
      trackerValue = 13,
    },
    {
      id = "s283",
      highlights = {
        { coords = { 3359, 3557, 0 }, kind = "tile" },
        { coords = { 3359, 3556, 0 }, kind = "tile" },
      },
      text = "Go to the Grove east of the fort and interact with the rowboat to travel to Ungael. (Chat 1)",
      trackerValue = 14,
    },
    {
      id = "s284",
      highlights = {
        { coords = { 2322, 3976, 0 }, kind = "tile" },
      },
      text = "Kill all of the attacking monsters.",
      trackerValue = 15,
    },
    {
      id = "s285",
      highlights = {
        { coords = { 2350, 4025, 0 }, kind = "tile" },
      },
      text = "Talk to the team and make your way north-east up the path. Interact with the Ruins Entrance.",
      trackerValue = 16,
    },
    {
      id = "s286",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2331, 4070, 0 }, kind = "tile" },
        { coords = { 2332, 4071, 0 }, kind = "tile" },
      },
      info = { "Watch the cutscene." },
      text = "Go up the stairs to the west, interact with the tower entrance. (Chat 1)",
      trackerValue = 17,
    },
    {
      id = "s287",
      highlights = {
        { coords = { 2316, 4067, 0 }, kind = "tile" },
      },
      info = {
        "After each wave of enemies, you have to activate necrotic energy and sometimes choose a power-up for one of your allies.",
        "The last wave is the undead giant.",
        "Watch the cutscene.",
        "If you are struggling, quickly running south after a wave starts and avoiding combat as much as possible is viable.",
      },
      text = "Defeat 12 waves of Zemouregal's minions.",
      trackerValue = 18,
    },
    {
      id = "s288",
      dialog = { "Any option" },
      highlights = {
        { id = 29808, coords = { 2318, 4066, 0 }, kind = "npc", name = "Aster ( Ungael )" },
      },
      text = "Talk to Aster. (Chat ~)",
      trackerValue = 19,
    },
    {
      id = "s289",
      highlights = {
        { coords = { 2337, 4060, 0 }, kind = "tile" },
      },
      text = "Interact with the doorway to the south.",
      trackerValue = 20,
    },
    {
      id = "s290",
      highlights = {
        { coords = { 2327, 4036, 0 }, kind = "tile" },
      },
      text = "Walk west, then south, then interact with runic projector in the middle of the tower.",
      trackerValue = 21,
    },
    {
      id = "s291",
      highlights = {
        { coords = { 2330, 4044, 0 }, kind = "tile" },
      },
      text = "Search the bookcase in the north and catch the first mote of energy.",
      trackerValue = 22,
    },
    {
      id = "s292",
      highlights = {
        { coords = { 2327, 4048, 0 }, kind = "tile" },
      },
      text = "Go north to catch the mote just outside the tower.",
      trackerValue = 23,
    },
    {
      id = "s293",
      highlights = {
        { coords = { 2320, 4034, 0 }, kind = "tile" },
      },
      text = "Go back inside and search the ruined pillar in the south-west, then catch the last mote.",
      trackerValue = 24,
    },
    {
      id = "s294",
      highlights = {
        { coords = { 2327, 4036, 0 }, kind = "tile" },
      },
      text = "Interact with the runic projector.",
      trackerValue = 25,
    },
    {
      id = "s295",
      dialog = {
        "Any option",
        "What is this place?",
        "Tell me about Vorkath.",
        "Tell me about this tomb.",
        "Can you activate this conduit?",
      },
      highlights = {
        { id = 25556, coords = { 2327, 4036, 0 }, kind = "npc", name = "Archivist" },
      },
      text = "Listen to the archivist. (Chat ~-2-3-4-1)",
      trackerValue = 26,
    },
    {
      id = "s17468",
      highlights = {
        { coords = { 2334, 4033, 0 }, kind = "tile" },
      },
      text = "Inspect the mysterious device to the south-east.",
      trackerValue = 27,
    },
    {
      id = "s17469",
      highlights = {
        { coords = { 3303, 3562, 0 }, kind = "tile" },
      },
      text = "Return to Fort Forinthry (lodestone: Fort Forinthry) and continue via the marker in front of the Town Hall and talk to anyone in the Town Hall.",
      trackerValue = 28,
    },
    { id = "s17470", text = "Quest complete!", trackerValue = 29 },
  },
  spec = "1.0",
}
