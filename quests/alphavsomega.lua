return {
  id = "alphavsomega",
  title = "Alpha vs Omega",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 95, text = "95 Necromancy" },
    },
    quests = {
      { title = "Alpha vs Omega" },
      { title = "Remains of the Necrolord" },
      { title = "Tomes of the Warlock" },
      { title = "The Spirit of War" },
      { title = "Vessel of the Harbinger" },
      { title = "Rune Mythos" },
      { title = "Ghosts Ahoy" },
      { title = "The Jack of Spades" },
      { title = "Diamond in the Rough" },
      { title = "Stolen Hearts" },
    },
    other = {
      { text = "3,000 City of Um vessel souls" },
      { text = "Unabridged Vengeance (saga) with 100%" },
      { text = "Unabridged Nadir (saga) with 100%" },
      { text = "30,000 City of Um vessel souls" },
    },
  },
  itemsRequired = {
    { name = "Necromancy combat equipment" },
  },
  enemies = {
    { name = "4 Skeleton warriors (level 98, optional)" },
    { name = "3 Putrid zombies (level 98, optional)" },
    { name = "Hermod, the Spirit of War (level 732)" },
    { name = "Rasial, the First Necromancer (level 8,462)" },
  },
  rewards = {
    other = { "150,000 Necromancy XP lamp", "Access to 'Rasial, the First Necromancer' boss encounter" },
  },
  steps = {
    {
      id = "s260",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 30165, coords = { 1073, 1776, 0 }, kind = "npc", name = "Rasial" },
      },
      info = {
        "You can quickly get to Um bridge via Um (lodestone: City of Um) lodestone teleport",
        "If Rasial is not on the bridge waiting for you. Relogging should make him appear.",
      },
      text = "Talk to Rasial, the First Necromancer on the bridge in the City of Um (lodestone: City of Um). (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s261",
      dialog = { "Yes." },
      highlights = {
        { id = 30170, coords = { 1083, 1783, 0 }, kind = "npc", name = "Kharen" },
      },
      text = "Talk to Kharen to travel to Rasial's Citadel. (Chat 1) Using the boss portal in War's Retreat or boss portal in Max Guild to get to Rasial's citadel will not work to start the fight.",
      trackerValue = 1,
    },
    {
      id = "s262",
      highlights = {
        { id = 30263, coords = { 863, 1763, 0 }, kind = "npc", name = "Rasial" },
      },
      info = { "If at any point you die during the fights, simply speak to Kharen to get back to Rasial's Citadel." },
      text = "Speak with Rasial.",
      trackerValue = 2,
    },
    {
      id = "s263",
      highlights = {
        { id = 30163, coords = { 863, 1762, 0 }, kind = "npc", name = "Hermod, the Spirit of War" },
      },
      text = "Defeat Hermod, the Spirit of War.",
      trackerValue = 3,
    },
    {
      id = "s264",
      highlights = {
        { id = 30263, coords = { 863, 1763, 0 }, kind = "npc", name = "Rasial" },
      },
      text = "Defeat Rasial, the First Necromancer. *Cannot be killed with Deathtouched dart.*",
      trackerValue = 4,
    },
    {
      id = "s265",
      highlights = {
        { id = 30263, coords = { 863, 1763, 0 }, kind = "npc", name = "Rasial" },
      },
      text = "A cutscene ensues. Continue speaking with Rasial.",
      trackerValue = 5,
    },
    {
      id = "s266",
      highlights = {
        { id = 14385, coords = { 1102, 1778, 0 }, kind = "npc", name = "Death" },
      },
      text = "Return to Death in the City of Um (lodestone: City of Um).",
      trackerValue = 6,
    },
    { id = "s267", text = "Quest complete!", trackerValue = 7 },
  },
  spec = "1.0",
}
