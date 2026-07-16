return {
  id = "requiemforadragon",
  title = "Requiem for a Dragon",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Battle of Forinthry" },
      { title = "Ancient Awakening" },
      { title = "Dead and Buried" },
      { title = "Unwelcome Guests" },
      { title = "Tomes of the Warlock" },
      { title = "The Spirit of War" },
      { title = "Vessel of the Harbinger" },
      { title = "Rune Mythos" },
      { title = "Kili Row" },
      { title = "Necromancy!" },
      { title = "Ghosts Ahoy" },
      { title = "The Restless Ghost" },
      { title = "Priest in Peril" },
      { title = "The Jack of Spades" },
      { title = "Diamond in the Rough" },
      { title = "Stolen Hearts" },
    },
    other = {
      {
        text = "Murder on the Border Must have built the eastern border wall, Must have built Grove cabin (Tier 1), Must have built Botanist's Workbench (Tier 1)",
      },
      { text = "3,000 City of Um vessel souls" },
      { text = "Collect a set of necromancer robes from Sostratus" },
      { text = "Ironmen: 80 Necromancy (to make greater ensouled bars)" },
    },
  },
  itemsRequired = {
    { id = 49494, name = "30 white marble (Material Storage works)" },
    { id = 49464, name = "30 white oak (Material Storage works)" },
    { id = 55612, name = "5 greater ensouled bars" },
    {
      name = "Ink and candles for two level 75 Necromancy rituals (assuming no glyphs or light sources are present at the Um ritual site): 4 basic ghostly ink, 10 regular ghostly ink, 16 greater ghostly ink, 12 basic ritual candle or better",
    },
  },
  recommended = {
    items = {
      { id = 49429, name = "Archaeology journal" },
      { name = "Archaeology equipment" },
      { id = 27477, name = "Sixth-Age circuit" },
      { name = "Combat equipment" },
      { name = "Super restore" },
    },
  },
  enemies = {
    { name = "Vorkath (level 789, optional)" },
    { name = "8 Zamorakian scouts (level 85, optional)" },
    { name = "Translator (level 75)" },
    { name = "Vengeance" },
  },
  rewards = {
    other = {
      "Necromancy XP lamp (100,000 Necromancy XP - requires level 75)",
      "Archaeology XP lamp (100,000 Archaeology XP - requires level 86)",
      "Zorgoth's ring",
    },
  },
  steps = {
    {
      id = "s6776",
      text = "Talk to Aster in the Fort Forinthry Town Hall. (Chat 1-1-OK)",
      trackerValue = 0,
    },
    {
      id = "s6777",
      text = "-----Needed: 5 free backpack spaces, Recommended: Combat equipment---- Head east to the rowboat docked next to the Grove cabin.",
      trackerValue = 1,
    },
    {
      id = "s6778",
      text = "Interact with the rowboat to travel to Ungael. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s6779",
      text = "You will spawn next to hostile Zamorakian scouts; praying against Ranged can be helpful. This is a safe encounter, and you will respawn outside of the rowboat upon death.",
      trackerValue = 3,
    },
    {
      id = "s6780",
      text = "Run north-west past the scouts and enter the colossal cave.",
      trackerValue = 4,
    },
    {
      id = "s6781",
      text = "Head north-west and approach Vorkath. (Chat 2-2-2-2-1-2)",
      trackerValue = 5,
    },
    { id = "s6782", text = "Inspect the crystal shard in the backpack.", trackerValue = 6 },
    {
      id = "s6783",
      highlights = {
        { coords = { 2350, 4025, 0 }, kind = "tile" },
      },
      text = "Return to the Ungael beach, this time travelling north-east up the hill and interact with the Ruins Entrance to enter.",
      trackerValue = 7,
    },
    {
      id = "s6784",
      text = "Head north, just in front of the Imposing Statue, and interact with the doorway to the south.",
      trackerValue = 8,
    },
    { id = "s6785", text = "Follow the path south-west and kill the translator.", trackerValue = 9 },
    {
      id = "s6786",
      text = "Pick up the dropped Zamorakian translator's notes and read them.",
      trackerValue = 10,
    },
    {
      id = "s6787",
      text = "Search the bookcase on the northern wall for Zorgoth's Journal.",
      trackerValue = 11,
    },
    { id = "s6788", text = "Search the shelves east for a broken focus.", trackerValue = 12 },
    { id = "s6789", text = "Inspect the dragonkin mural on the western wall.", trackerValue = 13 },
    {
      id = "s6790",
      text = "Pick up the congealed potion in the south-eastern corner.",
      trackerValue = 14,
    },
    {
      id = "s6791",
      text = "Listen to the Archivist about all findings. (Chat 1-2-3-4)",
      trackerValue = 15,
    },
    {
      id = "s6792",
      text = "Return to Fort Forinthry and enter the floor hatch east of the Command Centre (south-east).",
      trackerValue = 16,
    },
    {
      id = "s6793",
      text = "Talk to Zemouregal. --- IF YOUR NECROMANCY LEVEL IS 120, YOU CAN SKIP MOST OF THE CONVERSATION (Chat 1-3-4) --- Otherwise, you must follow further dialogue options (Chat 3-1-1-3-4)",
      trackerValue = 17,
    },
    {
      id = "s6794",
      text = "Head to the City of Um and talk to Death. (Chat 1-3)",
      trackerValue = 18,
    },
    {
      id = "s6795",
      text = "Talk to the Tree of Balance, south of the Archaeology Guild. (Chat 1-3) Needed: Backpack space to excavate two artefacts----Recommended: Archaeology equipment",
      trackerValue = 19,
    },
    {
      id = "s6796",
      text = "Head to Memorial to Guthix (do not enter the Hall of Memories), You can teleport directly there using memory strand or Sixth-Age circuit, otherwise teleport to Eagles' Peak lodestone and run north-west",
      trackerValue = 20,
    },
    {
      id = "s6797",
      text = "South-east outside the memorial, uncover both fertile soil spots",
      trackerValue = 21,
    },
    {
      id = "s6798",
      text = "Excavate both halves of the soul beacon from the uncovered standing stone debris and runic debris. There is a material storage container just north of the spots. Collect both Damaged soul beacon (base) ,and Damaged soul beacon (core).",
      trackerValue = 22,
    },
    {
      id = "s6799",
      text = "Needed: Damaged soul beacon (base), damaged soul beacon (core), 30 white marble (material storage works), 30 white oak (material storage works), and 5 greater ensouled bars, Return to the Tree of Balance with the two damaged parts. (Chat 1)",
      trackerValue = 23,
    },
    {
      id = "s6800",
      text = "Head to any archaeologist's workbench to restore the damaged soul beacon. Return to the Tree of Balance with the restored soul beacon. (Chat 1-1-4-1-2-4)",
      trackerValue = 24,
    },
    {
      id = "s6801",
      text = "Needed: Soul beacon and ingredients to perform a soulfarer ritual---- Return to the City of Um and talk to Death. (Chat 1)",
      trackerValue = 25,
    },
    { id = "s6802", text = "Complete a soulfarer ritual at the Um ritual site.", trackerValue = 26 },
    {
      id = "s6803",
      text = "Travel to Fort Forinthry and take the boat back to Ungael.",
      trackerValue = 27,
    },
    {
      id = "s6804",
      text = "Needed: Soul beacon and ingredients to perform a soulfarer ritual ---- Recommended: Combat equipment, super restore ---- Return to the colossal cave in Ungael and head north.",
      trackerValue = 28,
    },
    {
      id = "s6805",
      text = "Repair the 13 spots of the ruined ritual site, just east of Vorkath.",
      trackerValue = 29,
    },
    { id = "s6806", text = "Set up the soulfarer ritual.", trackerValue = 30 },
    {
      id = "s6807",
      text = "Perform the ritual. A cutscene will begin. (Chat 1) --- Note that this is a safe encounter, and you will respawn outside of the rowboat upon death.",
      trackerValue = 31,
    },
    {
      id = "s6808",
      text = "Perform the ritual again, pausing to: Kill Vengeance whenever she appears. Vengeance can drastically drain your stats so super restores can be useful. Close any Shadow Rifts as soon as they appear.",
      trackerValue = 32,
    },
    { id = "s6809", text = "Watch the cutscene. Head west and inspect Vorkath.", trackerValue = 33 },
    {
      id = "s6810",
      text = "Head to the City of Um and approach Vorkath south of Selene and directly north of the large cave opening in the south of the city.",
      trackerValue = 34,
    },
    {
      id = "s6811",
      text = "Needed: Three empty backpack spaces --- Return to Fort Forinthry and enter the floor hatch east of the Command Centre.",
      trackerValue = 35,
    },
    { id = "s6812", text = "Talk to Zemouregal.", trackerValue = 36 },
    { id = "s6813", text = "Quest Complete!", trackerValue = 37 },
  },
  spec = "1.0",
}
