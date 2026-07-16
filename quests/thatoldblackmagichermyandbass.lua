return {
  id = "thatoldblackmagichermyandbass",
  title = "That Old Black Magic: Hermy and Bass",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 65, text = "65 Necromancy" },
    },
    quests = {
      { title = "That Old Black Magic: My One and Only Lute" },
      { title = "The Blood Pact" },
      { title = "The Spirit of War" },
      { title = "Vessel of the Harbinger" },
      { title = "Rune Mythos" },
      { title = "Necromancy!" },
      { title = "Ghosts Ahoy" },
      { title = "The Restless Ghost" },
      { title = "Priest in Peril" },
    },
    other = {
      { text = "3,000 City of Um vessel souls" },
    },
  },
  enemies = {
    { name = "Multiple kills of Hermod, the Spirit of War (level 732)" },
  },
  rewards = { other = { "20,000 Necromancy XP lamp", "25 vessel souls" } },
  steps = {
    {
      id = "s8239",
      dialog = { "Drummer." },
      highlights = {
        { id = 31310, coords = { 1112, 1774, 0 }, kind = "npc", name = "Lady Grey" },
      },
      text = "Talk to Lady Grey about the drummer. (Chat 1)",
      trackerValue = 0,
    },
    {
      id = "s8240",
      info = { "Requires 65 Necromancy and completion of The Spirit of War." },
      text = "Kill Hermod, the Spirit of War until you receive animated drumsticks.",
      trackerValue = 1,
    },
    {
      id = "s8241",
      dialog = { "Drummer." },
      highlights = {
        { id = 31310, coords = { 1112, 1774, 0 }, kind = "npc", name = "Lady Grey" },
      },
      text = "Return to Lady Grey.",
      trackerValue = 2,
    },
    {
      id = "s8242",
      highlights = {
        { id = 31313, coords = { 1115, 1775, 0 }, kind = "npc", name = "The Spirit of Rhythm" },
      },
      text = "Talk to the The Spirit of Rhythm.",
      trackerValue = 3,
    },
    {
      id = "s8243",
      dialog = { "Take a boat out onto the lake." },
      highlights = {
        { id = 50000, coords = { 1120, 1833, 0 }, kind = "npc", name = "Ed (Boat Rentals)" },
      },
      info = { "He's in the boat rental shop east of the northernmost docks." },
      text = "Unequip items from both hand slots and talk to Ed. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s8244",
      highlights = {
        { coords = { 1078, 1791, 0 }, kind = "tile" },
        { coords = { 1079, 1791, 0 }, kind = "tile" },
        { coords = { 1079, 1790, 0 }, kind = "tile" },
        { coords = { 1078, 1790, 0 }, kind = "tile" },
        { coords = { 1294, 1893, 0 }, kind = "tile" },
      },
      text = "Manifest the animated drumsticks and a splash will appear at the location of a lost drum. Refer to the location maps below.",
      trackerValue = 5,
    },
    {
      id = "s8245",
      text = "Continue to manifest the animated drumsticks until you have found all four drums.",
      trackerValue = 6,
    },
    {
      id = "s8246",
      highlights = {
        { id = 31313, coords = { 1114, 1775, 0 }, kind = "npc", name = "The Spirit of Rhythm" },
      },
      text = "Return to the bandstand and talk to the The Spirit of Rhythm.",
      trackerValue = 7,
    },
    { id = "s18358", text = "Subquest complete!", trackerValue = 8 },
  },
  spec = "1.0",
}
