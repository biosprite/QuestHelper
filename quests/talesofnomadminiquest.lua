return {
  id = "talesofnomadminiquest",
  title = "Tales of Nomad (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Nomad's Elegy" },
    },
  },
  recommended = {
    items = {
      { id = 42610, name = "'Chipped' Watchtower teleport" },
      { name = "Ring of duelling" },
      { name = "teleport runes to Ourania Runecrafting Altar" },
      { name = "Wilderness sword" },
      { id = 39366, name = "Ring of respawn" },
      { id = 49429, name = "Archaeology journal" },
    },
  },
  rewards = { other = { "3x XP lamp (1,500 XP)." } },
  steps = {
    {
      id = "s11336",
      dialog = { "River Noumenon." },
      text = "Enter the River of Noumenon by passing through the door behind Death in Death's office. (Chat 1)",
      trackerValue = 0,
    },
    {
      id = "s11337",
      text = "Approach the Sinister figure on the west side at the bottom of the stairs, then sift through Nomad's memory.",
      trackerValue = 1,
    },
    {
      id = "s11338",
      text = "In each of the following locations, in order, witness the memory and receive the text saying where the next memory is.",
      trackerValue = 2,
    },
    {
      id = "s11339",
      text = "#1 By the graves near the yew trees in Edgeville, south of the bank",
      trackerValue = 3,
    },
    {
      id = "s11340",
      text = "#2 West of Aubury's rune shop in Varrock, east of the Blue Moon Inn",
      trackerValue = 4,
    },
    {
      id = "s11341",
      text = "#3 At the Ourania altar, near the altar itself at the end of the tunnel",
      trackerValue = 5,
    },
    {
      id = "s11342",
      text = "#4 Nomad's throne room - enter the tent in the Soul Wars lobby area.",
      trackerValue = 6,
    },
    {
      id = "s11343",
      text = "#5 In Dragith Nurn's chamber at the end of the Lumbridge Catacombs",
      trackerValue = 7,
    },
    {
      id = "s11344",
      text = "#6 Near the small guard house just outside of the east gate in to Varrock",
      trackerValue = 8,
    },
    {
      id = "s11345",
      text = "#7 Between the two graveyards in the Soul Wars lobby",
      trackerValue = 9,
    },
    {
      id = "s11346",
      text = "#8 Nomad's throne room (again) - enter the tent in the Soul Wars lobby area.",
      trackerValue = 10,
    },
    { id = "s11347", text = "#9 Falador castle courtyard, southwest area", trackerValue = 11 },
    {
      id = "s11348",
      text = "#10 Just west of the entrance to the Black Knight's Fortress",
      trackerValue = 12,
    },
    {
      id = "s11349",
      text = "#11 Near the incandescent wisps south of the poison wastes - north west of the crater, on the shore of the wastes",
      trackerValue = 13,
    },
    {
      id = "s11350",
      text = "Return to the start point of the miniquest, and talk to the Sinister figure.",
      trackerValue = 14,
    },
    { id = "s11351", text = "Miniquest Complete!", trackerValue = 15 },
  },
  spec = "1.0",
}
