return {
  id = "thatoldblackmagicfleshandbone",
  title = "That Old Black Magic: Flesh and Bone",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 50, text = "50 Necromancy" },
    },
    quests = {
      { title = "That Old Black Magic: My One and Only Lute" },
      { title = "The Blood Pact" },
    },
    other = {
      { text = "Ironmen: Rune Mythos" },
      { text = "Ironmen: 40 Runecrafting" },
    },
  },
  itemsRequired = {
    { id = 55338, name = "520 bone runes" },
    { id = 55339, name = "360 flesh runes" },
  },
  rewards = { other = { "12,500 Necromancy XP lamp", "25 vessel souls" } },
  steps = {
    {
      id = "s8235",
      info = { "She appears after 50 Necromancy." },
      text = "Talk to Zommy 'Brains' Walker but shes not a talker so Lady Grey Interrupts.",
      trackerValue = 0,
    },
    {
      id = "s8236",
      dialog = { "Yes.", "Yes." },
      text = "With 360 flesh runes and 520 bone runes, speak to the Former Master Crafter, north of the city taskmaster. (Chat 1-1)",
      trackerValue = 1,
    },
    { id = "s8237", text = "Return to Zommy the pianist with the keys.", trackerValue = 2 },
    { id = "s8238", text = "Subquest Complete!", trackerValue = 3 },
  },
  spec = "1.0",
}
