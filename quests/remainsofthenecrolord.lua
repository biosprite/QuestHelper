return {
  id = "remainsofthenecrolord",
  title = "Remains of the Necrolord",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Dungeoneering", level = 77, text = "77 Dungeoneering" },
      { skill = "Necromancy", level = 85, text = "85 Necromancy" },
    },
    quests = {
      { title = "Tomes of the Warlock" },
      { title = "The Spirit of War" },
      { title = "Vessel of the Harbinger" },
      { title = "Rune Mythos" },
      { title = "Necromancy!" },
      { title = "Ghosts Ahoy" },
      { title = "The Restless Ghost" },
      { title = "Priest in Peril" },
      { title = "The Jack of Spades" },
      { title = "Diamond in the Rough" },
      { title = "Stolen Hearts" },
    },
    other = {
      { text = "3,000 City of Um vessel souls" },
      { text = "Unabridged Vengeance (saga) with 100%" },
      { text = "Unabridged Nadir (saga) with 100%" },
    },
  },
  itemsRequired = {
    {
      oneOf = { { id = 552, name = "Ghostspeak amulet" }, { id = 20064, name = "cramulet" } },
      name = "Ghostspeak amulet or cramulet (unless hard Morytania achievements are complete)",
    },
    { name = "Combat equipment" },
    { name = "Food" },
    { id = 55235, name = "12 basic ghostly ink (obtained during quest)" },
    { id = 55595, name = "12 regular ghostly ink (obtained during quest)" },
    { id = 55596, name = "6 greater ghostly ink (obtained during quest)" },
    { id = 55636, name = "4 greater ritual candle (obtained during quest)" },
  },
  recommended = {
    items = {
      { id = 15707, name = "Ring of kinship" },
      { id = 15706, name = "Dungeoneering cape" },
      { name = "5 free backpack spaces" },
    },
  },
  enemies = {
    { name = "Skeletal warrior (level 112)" },
    { name = "Skeletal archer (level 112)" },
    { name = "Skeletal sorcerer (level 112)" },
  },
  rewards = {
    other = { "100,000 Necromancy XP lamp", "50,000 Dungeoneering XP lamp", "'Necrolord' title" },
  },
  steps = {
    { id = "s9647", dialog = { "[Accept Quest]" }, text = "Speak to Death in the City of Um. (Chat OK)", trackerValue = 0 },
    {
      id = "s9648",
      text = "Speak to the three Listless dead around Daemonheim to free them---- Near the fountain south of the Ring of kinship's teleport location.---- Beside the entrance to the Kal'gerion resource dungeon You can use dungeoneering cape if available(0, 9).---- Along the east coast, far north of the boat to the Shadow Reef.",
      trackerValue = 1,
    },
    {
      id = "s9649",
      text = "Teleport with the ring of kinship again and speak to Lord Yudura (with ghostspeak amulet equipped).",
      trackerValue = 2,
    },
    {
      id = "s9650",
      text = "Inspect Captain Toma's corpse.---- Inspect Taevas's corpse and Vengeance's corpse.---- Inspect Lord Yudura's corpse.",
      trackerValue = 3,
    },
    {
      id = "s9651",
      text = "Enter the room to the west and take at least the following number from the crates (you can right click to take 5 at a time).---- 12 Basic ghostly ink---- 12 Regular ghostly ink---- 6 Greater ghostly ink---- 4 Greater ritual candle",
      trackerValue = 4,
    },
    { id = "s9652", text = "Go two rooms east and set up the ritual site.", trackerValue = 5 },
    {
      id = "s9653",
      text = "Place corpse on the focus spot.---- Place a candle in each of the candle spots.---- Draw a glyph in each glyph spot.---- Return west and speak to Lord Yudura.",
      trackerValue = 6,
    },
    {
      id = "s9654",
      text = "After the ritual, speak to Lord Yudura, go south into the next room and speak again.",
      trackerValue = 7,
    },
    {
      id = "s9655",
      text = "Kill the Skeletal trio.---- Speak to Lord Yudura again.",
      trackerValue = 8,
    },
    { id = "s9656", text = "Return to Death in the City of Um.", trackerValue = 9 },
    { id = "s9657", text = "Quest complete!", trackerValue = 10 },
  },
  spec = "1.0",
}
