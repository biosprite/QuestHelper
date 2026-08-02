return {
  id = "vesseloftheharbinger",
  title = "Vessel of the Harbinger",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 46, text = "46 Necromancy" },
      { skill = "Prayer", level = 40, text = "40 Prayer" },
    },
    quests = {
      { title = "Rune Mythos" },
      { title = "Necromancy!" },
      { title = "Ghosts Ahoy" },
      { title = "The Restless Ghost" },
      { title = "Priest in Peril" },
    },
  },
  itemsRequired = {
    { id = 552, name = "Ghostspeak amulet or cramulet unless the hard Morytania achievements have been completed" },
    { id = 4286, name = "Bucket of slime" },
    { id = 55336, name = "Ectoplasm" },
    { name = "Necromancy weapons, including a conduit" },
    { id = 1925, name = "Bucket" },
    { id = 55235, name = "11 basic ghostly ink" },
    { id = 55595, name = "2 regular ghostly ink" },
    { name = "4 light sources" },
  },
  recommended = {
    items = {
      { id = 4251, name = "Ectophial" },
      {
        name = "A quick teleport to the Slayer Tower, such as a ring of slaying, Dungeoneering cape, or activated Canifis lodestone",
      },
      {
        name = "Teleport to City of Um, such as ten spirit runes to cast City of Um Teleport twice, or activated City of Um lodestone",
      },
      { id = 4081, name = "Salve amulet or salve amulet (e) for increased damage against the tortured souls" },
    },
  },
  enemies = {
    { name = "Five tortured souls (level 53)" },
  },
  rewards = {
    other = { "10,000 Necromancy XP lamp", "5,000 Prayer XP lamp", "25 souls added to the Well of Souls" },
  },
  steps = {
    { id = "s10476", text = "Speak to Death in the City of Um.", trackerValue = 0 },
    { id = "s10477", text = "Teleport to the Ectofuntus using the Ectophial.", trackerValue = 1 },
    { id = "s10478", text = "Speak to Necrovarus.", trackerValue = 2 },
    {
      id = "s10479",
      text = "Kill 5 Tortured souls around Ectophunctus to fill the soul urn.",
      trackerValue = 3,
    },
    { id = "s10480", text = "Gather a bucket of slime from the Pool of Slime.", trackerValue = 4 },
    {
      id = "s10481",
      text = "Worship the Ectofuntus with the filled urn and a bucket of slime in backpack.",
      trackerValue = 5,
    },
    { id = "s10482", text = "Speak to Necrovarus.", trackerValue = 6 },
    {
      id = "s10483",
      info = { "Teleport to the Slayer Tower by using ring of slaying or Dungeoneering cape (0,0,2) or mask of the Abyss." },
      text = "Head to Netty's house, directly east of the Slayer Tower.",
      trackerValue = 7,
    },
    {
      id = "s10484",
      text = "Inspect the pile of letters by the door. If you do not have the option to inspect, you have missed previous step.",
      trackerValue = 8,
    },
    {
      id = "s10485",
      text = "Teleport back to the Ectofuntus and enter Port Phasmatys to speak to Velorina who is located at the northernmost house.",
      trackerValue = 9,
    },
    {
      id = "s10486",
      text = "Head to the Last Call pub in the City of Um, east of the City of Um lodestone.",
      trackerValue = 10,
    },
    {
      id = "s10487",
      dialog = { "Talk about 'Vessel of the Harbinger'." },
      text = "Speak to Netty in the northeast corner of the pub to receive Netty's death certificate and will. (Chat 1)",
      trackerValue = 11,
    },
    {
      id = "s10488",
      text = "Head to the bank in Port Phasmatys and speak to the ghost banker to claim Netty's key.",
      trackerValue = 12,
    },
    { id = "s10489", text = "Head back to Netty's house.", trackerValue = 13 },
    { id = "s10490", text = "Open the chest.", trackerValue = 14 },
    {
      id = "s10491",
      text = "Use your Conjure Skeleton Warrior Ability and attack Netty's skeleton. He will flee in fear of your Skeletons amazing BRAWN.",
      trackerValue = 15,
    },
    {
      id = "s10492",
      text = "Open the chest again to receive the book of Haricanto.",
      trackerValue = 16,
    },
    { id = "s10493", text = "Head back to Ectofuntus and talk to Necrovarus.", trackerValue = 17 },
    { id = "s10494", text = "Use a bucket on the Ectofuntus.", trackerValue = 18 },
    { id = "s10495", text = "Go to the ritual site in City of Um.", trackerValue = 19 },
    {
      id = "s10496",
      info = {
        "It requires two Elemental I",
        "one Change I",
        "one Commune I",
        "four ritual light sources",
        "a bucket of powerful slime as the focus.",
        "Total eleven basic ghostly ink, two regular ghostly ink, four basic ritual candles or better to prepare the ritual from scratch.",
        "Complete the ritual.",
      },
      text = "Prepare an empower vessel ritual by using the pedestal and selecting the Bucket of Powerful Slime.",
      trackerValue = 20,
    },
    {
      id = "s10497",
      info = { "If the cutscene does not play, talk to Necrovarus." },
      text = "Watch the cutscene.",
      trackerValue = 21,
    },
    { id = "s10498", text = "Speak to Death.", trackerValue = 22 },
    { id = "s10499", text = "Quest Complete!", trackerValue = 23 },
  },
  spec = "1.0",
}
