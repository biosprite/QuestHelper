return {
  id = "tomesofthewarlock",
  title = "Tomes of the Warlock",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Archaeology", level = 86, text = "86 Archaeology" },
      { skill = "Magic", level = 66, text = "66 Magic" },
      { skill = "Necromancy", level = 75, text = "75 Necromancy" },
    },
    quests = {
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
    },
  },
  itemsRequired = {
    { name = "Restored necromantic focus" },
    { id = 49902, name = "A pontifex signet ring (wearing, in backpack or on tool belt)" },
    { id = 49506, name = "30 ancient vis" },
    { id = 49508, name = "26 blood of Orcus" },
    { id = 49510, name = "20 imperial steel" },
    { id = 49506, name = "120 ancient vis (in material storage container)" },
    { id = 49508, name = "104 blood of Orcus (in material storage container)" },
    { id = 49510, name = "80 imperial steel (in material storage container)" },
  },
  recommended = {
    items = {
      { name = "Wicked hood for teleportation to Wizards' Tower" },
      "masterArchaeologyOutfit",
      { id = 8007, name = "Varrock Teleport" },
      { id = 40260, name = "Imperial district teleport" },
      { name = "Alternatively activated Varrock and Menaphos lodestones" },
      {
        name = "Watchtower Teleport if hard Ardougne achievements are completed and altered teleport destination",
      },
      { name = "Alternatively activated Yanille lodestone" },
    },
  },
  rewards = {
    other = {
      "60,000 Necromancy XP lamp",
      "40,000 Archaeology XP lamp",
      "Ability to learn four ancient Necromancy incantations from the Well of Souls",
    },
  },
  steps = {
    {
      id = "s10142",
      text = "Items needed: Restored necromantic focus---- Talk to Death) in the City of Um.",
      trackerValue = 0,
    },
    {
      id = "s10143",
      dialog = { "Yes." },
      text = "Teleport to Kharid-et Dig Site (Al-Kharid) and talk to Dr Nabanik. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s10144",
      dialog = { "Yes.", "Yes." },
      text = "Head to the Exam Centre and talk to the Head of Research next to the research notes, giving him a restored necromantic focus artefact. (Chat 1-1)",
      trackerValue = 2,
    },
    {
      id = "s10145",
      text = "Go though every book dialogue which requires talking to him multiple times. (Chat 1-1) (Chat 1-2) (Chat 1-3) (Chat 1-4)",
      trackerValue = 3,
    },
    {
      id = "s10146",
      text = "Talk to Reldo, the librarian in Varrock Palace to retrieve The Book of Ice).",
      trackerValue = 4,
    },
    {
      id = "s10147",
      text = "Talk to Aubury at Aubury's Rune Shop, south of Varrock east bank.",
      trackerValue = 5,
    },
    {
      id = "s10148",
      text = "Head to the ground floor^([US]) of Wizards' Tower, by fairy ring *DIS* or wicked hood, or teleporting with stardust.",
      trackerValue = 6,
    },
    {
      id = "s10149",
      text = "Talk to Wizard Borann located on the west side of the ground floor^([US]) to retrieve the Book of Smoke). Talk to him again and ask him about the Book of Blood, otherwise you will NOT progress.",
      trackerValue = 7,
    },
    {
      id = "s10150",
      text = "Ensure you have asked Wizard Borann about the Book of Blood, who is located on the west side of the ground floor^([US]) of Wizards' Tower.",
      trackerValue = 8,
    },
    {
      id = "s10151",
      text = "Head to Wizards' Guild. Talk to Wizard Frumscone in the basement of the Wizard's guild to receive the damaged Book of Blood).",
      trackerValue = 9,
    },
    { id = "s10152", text = "Head to Menaphos Imperial district.", trackerValue = 10 },
    {
      id = "s10153",
      text = "Talk to Kohnen the librarian in the Grand Library of Menaphos.",
      trackerValue = 11,
    },
    {
      id = "s10154",
      text = "Inspect the sundial#Grand_Library) in the middle of the bottom floor to retrieve the Book of Shadow).",
      trackerValue = 12,
    },
    {
      id = "s10155",
      text = "Items needed: 120 ancient vis, 104 blood of Orcus and 80 imperial steel in material storage container----- Repair the books at any Archaeologist's workbench.",
      trackerValue = 13,
    },
    { id = "s10156", dialog = { "Yes.", "Yes." }, text = "Hand in to Head of Research. (Chat 1-1)", trackerValue = 14 },
    { id = "s10157", text = "Talk to Death) in City of Um.", trackerValue = 15 },
    {
      id = "s10158",
      text = "Talk to Ted beside the Well of Souls at the ritual site.",
      trackerValue = 16,
    },
    { id = "s10159", text = "Quest complete!", trackerValue = 17 },
  },
  spec = "1.0",
}
