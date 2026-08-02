return {
  id = "achristmasreunion",
  title = "A Christmas Reunion",
  members = false,
  questPoints = 0,
  requirements = {
    other = {
      { text = "Ironmen: 32 cooking" },
      { text = "Ironmen: Chef's Assistant" },
    },
  },
  itemsRequired = {
    { id = 57923, name = "3 split fir logs (obtainable during quest)" },
    { id = 1539, name = "15 steel nails" },
    { id = 8790, name = "6 bolts of cloth" },
    { id = 1734, name = "Thread" },
    { id = 1763, name = "Red dye" },
    { id = 1771, name = "Green dye" },
    { id = 1975, name = "Chocolate dust" },
    { id = 1927, name = "Bucket of milk" },
    { id = 47385, name = "Biscuits" },
  },
  recommended = {
    items = {
      { name = "Legend's Cape for quick access to Fairy Ring's" },
    },
  },
  rewards = {
    other = {
      "Prismatic XP lamp (5,000 XP)",
      "2,000 Christmas spirit",
      "Diango's Little Helper title",
      "Hot chocolate rest animation",
      "Winter hat and scarf (if not unlocked)",
      "Emotes from previous Christmas events (if not unlocked)",
    },
  },
  steps = {
    {
      id = "s1",
      highlights = {
        { id = 14381, coords = { 5245, 9774, 0 }, kind = "npc", name = "Diango" },
      },
      text = "Speak to Diango East of Santa and finish all of the dialogue.",
      trackerValue = 0,
    },
    {
      id = "s2",
      text = "Cut 3 Fir Logs from the trees immediately outside of the workshop.",
      trackerValue = 1,
    },
    {
      id = "s3",
      text = "'Split logs' on the Log Splitting Stump nearby until you have 3 Split Fir Logs",
      trackerValue = 2,
    },
    {
      id = "s4",
      text = "Use the 3 Split Fir Logs and Steel Nails to repair the 3 Workbenches inside the workshop.",
      trackerValue = 3,
    },
    {
      id = "s5",
      highlights = {
        { id = 14381, coords = { 5245, 9774, 0 }, kind = "npc", name = "Diango" },
      },
      text = "Speak to Diango.",
      trackerValue = 4,
    },
    {
      id = "s6",
      text = "Use the Scan option on Magical thingymabob when near a pixie location. Location's at this Step (only 3 are required)",
      trackerValue = 5,
    },
    {
      id = "s7",
      highlights = {
        { id = 14381, coords = { 5245, 9774, 0 }, kind = "npc", name = "Diango" },
      },
      text = "Return to Diango and complete the dialogue. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s8",
      text = "Speak to Iffie in the clothing shop in Varrock (lodestone: Varrock). You should be given a Pixie Uniform Pattern. (Chat 1-1)",
      trackerValue = 7,
    },
    {
      id = "s9",
      dialog = { "Make Christmas dye." },
      text = "With the pattern in your inventory, use your Red Dye on your Green Dye for a Christmas Dye. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s10",
      text = "Click on the Pixie Uniform Pattern to create the outfit.",
      trackerValue = 9,
    },
    {
      id = "s11",
      highlights = {
        { id = 14381, coords = { 5245, 9774, 0 }, kind = "npc", name = "Diango" },
      },
      text = "Return to Diango, speak to him and select your preferred chat option.",
      trackerValue = 10,
    },
    {
      id = "s12",
      text = "Click 'Stock Storage' on the Hot Chocolate Storage crate near Aoife and Enter '0', '2' & '3' into the three text fields that appear.",
      trackerValue = 11,
    },
    {
      id = "s13",
      text = "Click 'Stock Storage' on the Biscuit Storage crate near Diango and Enter '1', '2' & '2' into the three text fields that appear.",
      trackerValue = 12,
    },
    { id = "s14", text = "Speak to Diango.", trackerValue = 13 },
    { id = "s12019", text = "Quest Complete!", trackerValue = 14 },
  },
  spec = "1.0",
}
