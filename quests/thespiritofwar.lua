return {
  id = "thespiritofwar",
  title = "The Spirit of War",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 65, text = "65 Necromancy" },
    },
    quests = {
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
  itemsRequired = {
    { name = "Necromancy combat gear" },
  },
  recommended = {
    items = {
      { name = "Powerburst of acceleration" },
      { name = "Food for battle" },
    },
  },
  enemies = {
    { name = "Hermod, the Spirit of War (level 732)" },
  },
  rewards = {
    other = {
      "45,000 Necromancy XP lamp",
      "Hermodic plate",
      "Access to 'Hermod, the Spirit of War' boss encounter",
      "Access to Kharen's ferry system around Um",
      "Ability to learn further Death Skull and Deathwarden equipment upgrades from Kili (available after completion of 'Kili Row')",
    },
  },
  steps = {
    {
      id = "s9719",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 30170, coords = { 1079, 1811, 0 }, kind = "npc", name = "Kharen" },
      },
      text = "Interact with Kharen on the docks in the north-west of the City of Um (lodestone: City of Um), close to the transportation icon. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s9720",
      dialog = { "Take a boat out onto the lake." },
      highlights = {
        { id = 30295, coords = { 1120, 1833, 0 }, kind = "npc", name = "Ed" },
      },
      info = { "You can also *right-click* rent boat" },
      text = "Speak to Ed in a building to the north-east to rent a boat. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s9721",
      info = {
        "Some may be a good distance away from the coastline.",
        "High contrast mode is beneficial for spotting them.",
        "Dive and Surge can be used to speed up movement. The Mobile perk (must be on an armour piece, as both hands must be free) and using a powerburst of acceleration will also help.",
        "(Optional) Talk to Deano and Sammy when you see them for a reward of 25 souls each.",
      },
      text = "Rescue four Wayward Souls. They are ghastly sphere shapes floating above the Lake Mnemosyne in each of the four corners of the map.",
      trackerValue = 2,
    },
    {
      id = "s9722",
      dialog = { "Yes.", "Yes." },
      highlights = {
        { id = 30170, coords = { 1079, 1811, 0 }, kind = "npc", name = "Kharen" },
      },
      info = {
        "You can teleport out or return back to the docks and disembark in the dock south of Kharen.",
        "Prepare for combat and don't forget to re-equip your weapons.",
      },
      text = "Talk with Kharen. (Chat 1-1)",
      trackerValue = 3,
    },
    {
      id = "s9723",
      highlights = {
        {
          id = 50000,
          coords = { 863, 1760, 0 },
          kind = "npc",
          name = "Rasial, the First Necromancer (Spirit of War)",
        },
      },
      text = "Speak to Rasial, the First Necromancer.",
      trackerValue = 4,
    },
    {
      id = "s9724",
      highlights = {
        { id = 30982, coords = { 863, 1767, 0 }, kind = "npc", name = "Hermod, the Spirit of War" },
      },
      info = { "Kill minions when they appear, otherwise Hermod will be immune to damage" },
      text = "Fight Hermod, the Spirit of War in story mode.",
      trackerValue = 5,
    },
    {
      id = "s9725",
      highlights = {
        {
          id = 50000,
          coords = { 863, 1760, 0 },
          kind = "npc",
          name = "Rasial, the First Necromancer (Spirit of War)",
        },
      },
      text = "Speak to Rasial, the First Necromancer once more.",
      trackerValue = 6,
    },
    {
      id = "s9726",
      highlights = {
        { id = 30170, coords = { 1079, 1811, 0 }, kind = "npc", name = "Kharen" },
      },
      text = "Return and talk with Kharen with two free inventory spots.",
      trackerValue = 7,
    },
    { id = "s9727", text = "Quest complete!", trackerValue = 8 },
  },
  spec = "1.0",
}
