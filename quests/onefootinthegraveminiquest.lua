return {
  id = "onefootinthegraveminiquest",
  title = "One Foot in the Grave (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "The Hand in the Sand" },
      { title = "A Fairy Tale I: Growing Pains" },
      { title = "Lost City" },
      { title = "Nature Spirit" },
      { title = "Priest in Peril" },
      { title = "The Restless Ghost" },
      { title = "One Small Favour" },
      { title = "Rune Mysteries" },
      { title = "Shilo Village" },
      { title = "Jungle Potion" },
      { title = "Druidic Ritual" },
      { title = "Tribal Totem" },
    },
    other = {
      { text = "Partial completion of Back to my Roots" },
    },
  },
  itemsRequired = {
    { id = 11763, name = "Hand (from the Back to my Roots quest)" },
    { name = "If lost, you can get a new one as a drop from creatures at the jade vine maze" },
  },
  recommended = {
    items = {
      { name = "Magic armour and runes to cast fire spells." },
      { name = "Food" },
      { id = 22332, name = "Wicked hood (to teleport to the Nature Altar)" },
      { name = "Yanille lodestone unlocked" },
    },
  },
  rewards = { other = { "10,000 Magic XP", "200x Blood rune", "100x Law rune." } },
  steps = {
    {
      id = "s11267",
      info = {
        "If you do not have this then you can get it back from a RPDT employee in East Ardougne (lodestone: Ardougne).",
        "If that doesn't work, kill creatures in the jade vine maze instead, it should be a common drop.",
        "At least one empty inventory spot is required to be able to get it as a drop.",
      },
      text = "Check your bank for a Hand (Back to my Roots).",
      trackerValue = 0,
    },
    {
      id = "s11268",
      highlights = {
        { coords = { 2597, 3085, 0 }, kind = "tile" },
      },
      info = { "If you have all 7 body parts, skip to step(6){step 6}" },
      text = "With the hand go to the Wizards' Guild in Yanille (lodestone: Yanille) and ring the bell outside on the eastern side of the guild.",
      trackerValue = 1,
    },
    {
      id = "s11269",
      dialog = { "I have a rather sandy problem that I'd like to palm off on you", "[Accept Quest]" },
      highlights = {
        { id = 14745, coords = { 2597, 3087, 0 }, kind = "npc", name = "Zavistic Rarve" },
      },
      text = "Speak to Zavistic Rarve. (Chat 2-OK)",
      trackerValue = 2,
    },
    {
      id = "s11270",
      text = "Go to the Jade vine maze on Karamja (lodestone: Karamja).",
      trackerValue = 3,
    },
    {
      id = "s11271",
      info = {
        "Make sure you have at least six free inventory spaces as the items do not drop if your inventory is full.",
        "*These do not show up on area loot.*",
        "Monkeys don't drop anything",
      },
      text = "Kill creatures inside the maze until you receive the six body parts.",
      trackerValue = 4,
    },
    {
      id = "s11272",
      dialog = { "I have a rather sandy problem that I'd like to palm off on you.", "Yes, I'm ready to go." },
      highlights = {
        { id = 14745, coords = { 2597, 3087, 0 }, kind = "npc", name = "Zavistic Rarve" },
      },
      text = "Go back to the Wizards' guild and ring the bell to speak to Zavistic Rarve. (Chat 2-1)",
      trackerValue = 5,
    },
    {
      id = "s11273",
      highlights = {
        { coords = { 2787, 3174, 0 }, kind = "tile" },
        { coords = { 2788, 3174, 0 }, kind = "tile" },
      },
      text = "Search Sandy's desk to receive a locked diary.",
      trackerValue = 6,
    },
    {
      id = "s11274",
      info = {
        "There is a rare chance that you may trigger a trap so it is advised you do this in a safe area as it can cause over 8,000 damage.",
      },
      text = "*Click* on the locked diary to unlock it.",
      trackerValue = 7,
    },
    {
      id = "s11275",
      dialog = { "I have a rather sandy problem that I'd like to palm off on you.", "Sure, I'd be honoured to attend." },
      highlights = {
        { id = 14745, coords = { 2597, 3087, 0 }, kind = "npc", name = "Zavistic Rarve" },
      },
      text = "Return to the Wizards' Guild and ring the bell to speak to Zavistic Rarve. (Chat 2-1)",
      trackerValue = 8,
    },
    { id = "s11276", text = "Miniquest complete!", trackerValue = 9 },
  },
  spec = "1.0",
}
