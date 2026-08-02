return {
  id = "thatoldblackmagicskellybyeverlight",
  title = "That Old Black Magic: Skelly By Everlight",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Archaeology", level = 51, text = "51 Archaeology" },
      { skill = "Necromancy", level = 45, text = "45 Necromancy" },
    },
    quests = {
      { title = "That Old Black Magic: My One and Only Lute" },
      { title = "The Blood Pact" },
    },
  },
  itemsRequired = {
    { name = "A restored Everlight trumpet artefact" },
  },
  rewards = { other = { "7,500 Necromancy XP lamp", "25 vessel souls" } },
  steps = {
    {
      id = "s8227",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 31311, coords = { 1112, 1776, 2 }, kind = "npc", name = "'No Gums' Murray" },
      },
      info = { "If you can't see him, head over to the Um ritual site and perform a ritual with any Speed alteration rune applied" },
      text = "Talk to 'No Gums' Murray in the City of Um's bandstand, next to Lady Grey. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s8228",
      text = "Perform an ensoul trumpet ritual at the ritual site.",
      trackerValue = 1,
    },
    {
      id = "s8229",
      dialog = { "Yes" },
      text = "Take the finished trumpet from the chest and return it to Murray. (Chat 1)",
      trackerValue = 2,
    },
    { id = "s8230", text = "Subquest Complete!", trackerValue = 3 },
  },
  spec = "1.0",
}
