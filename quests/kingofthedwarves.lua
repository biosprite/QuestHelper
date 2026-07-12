return {
  id = "kingofthedwarves",
  title = "King of the Dwarves",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Mining", level = 68, text = "68 Mining" },
      { skill = "Smithing", level = 70, text = "70 Smithing" },
      { skill = "Strength", level = 77, text = "77 Strength" }
    },
    quests = {
      { title = "King of the Dwarves" },
      { title = "Forgiveness of a Chaos Dwarf" },
      { title = "Forgettable Tale of a Drunken Dwarf" },
      { title = "The Giant Dwarf" },
      { title = "Fishing Contest" },
      { title = "Between a Rock..." },
      { title = "Dwarf Cannon" },
      { title = "Fishing Contest" },
      { title = "My Arm's Big Adventure" },
      { title = "Eadgar's Ruse" },
      { title = "Troll Stronghold" },
      { title = "Death Plateau" },
      { title = "Druidic Ritual" },
      { title = "The Feud" },
      { title = "Jungle Potion" }
    },
    other = {
      { text = "Rescue Mad Eadgar from the Troll Stronghold" },
      { text = "Work on the Tai Bwo Wannai Cleanup" }
    }
  },
  itemsRequired = {
    { id = 1761, name = "6 soft clay" },
    { id = 2359, name = "6 mithril bars (can't be in the metal bank)" }
  },
  enemies = {
    { name = "Colonel Grimsson (level 84)" }
  },
  rewards = {
    other = { "45,000 Mining XP", "50,000 Smithing XP", "55,000 Strength XP", "New gravestone option" }
  },
  steps = {
    {
      id = "s4312",
      text = "Speak to lava-flow miner Sven standing outside of the Lava Flow Mine in Keldagrim East. (Chat 1-OK)",
      trackerValue = 0
    },
    {
      id = "s4313",
      info = { "They are all close to the entrance", "You can rescue one at a time. Carry one to the foreman and go to the next." },
      text = "Free all 6 dwarves by mining the lighter coloured rubble surrounding them and take them back to Foreman Jaak.",
      trackerValue = 1
    },
    {
      id = "s4314",
      text = "Talk to Veldaban near the protesters outside. (Chat ~-~-~)",
      trackerValue = 2
    },
    { id = "s4315", text = "Go to the top floor of the Consortium.", trackerValue = 3 },
    { id = "s4316", text = "Talk to Veldaban. (Chat 3-2)", trackerValue = 4 },
    { id = "s4317", text = "Talk to the Green Gemstone Director. (Chat 4-3)", trackerValue = 5 },
    { id = "s4318", text = "Talk to the Yellow Fortune Director. (Chat 1-1)", trackerValue = 6 },
    { id = "s4319", text = "Talk to the Blue Opal Director. (Chat 2-2)", trackerValue = 7 },
    { id = "s4320", text = "Talk to the Brown Engine Director. (Chat 3-2)", trackerValue = 8 },
    {
      id = "s4321",
      text = "Dismiss any pets and talk to the consortium general secretary. (Chat 1)",
      trackerValue = 9
    },
    {
      id = "s4322",
      info = { "If you should somehow lose Veldaban, he will be waiting for you at the Laughing Miner Pub located in Keldagrim East." },
      text = "Talk to Hreidmar outside the eastern entrance of the Consortium.",
      trackerValue = 10
    },
    { id = "s4323", text = "Talk to one of the protesters. (Chat 1)", trackerValue = 11 },
    {
      id = "s4324",
      text = "Head to the King's Axe Inn (Keldagrim West) and talk to Luitger. (Chat 3-3)",
      trackerValue = 12
    },
    {
      id = "s4325",
      text = "Go to the Black Guard HQ (west of the bank) and talk to Klaas.",
      trackerValue = 13
    },
    {
      id = "s4326",
      text = "Go to the top of the Keldagrim Watchtower (just south of the Palace) and talk to Meike. (Chat 3-1)",
      trackerValue = 14
    },
    {
      id = "s4327",
      text = "Go to the library north of the Consortium in West Keldagrim.",
      trackerValue = 15
    },
    { id = "s4328", text = "Talk to Meike or Veldaban.", trackerValue = 16 },
    { id = "s4329", text = "Talk to the Librarian. (Chat 3)", trackerValue = 17 },
    { id = "s4330", text = "Talk to Meike or Veldaban.", trackerValue = 18 },
    { id = "s4331", text = "Open the cabinet north of Meike.", trackerValue = 19 },
    {
      id = "s4332",
      text = "Use the soft clay on Meike and then talk to the librarian about the keys. (Chat 3)",
      trackerValue = 20
    },
    { id = "s4333", text = "Talk to Meike.", trackerValue = 21 },
    {
      id = "s4334",
      text = "Use the furnace (not forge) such as the one in the Consortium south of the library, if the prompt doesn't show up go to another furnace. (Chat 1-1)",
      trackerValue = 22
    },
    {
      id = "s4335",
      text = "Go to the Records Chamber (Enter Entrance in the wall, west of the Black Guard HQ)",
      trackerValue = 23
    },
    { id = "s4336", text = "Talk to Meike or Veldaban.", trackerValue = 24 },
    {
      id = "s4337",
      text = "Match up the keys with the correct keyholes Combo is in the image at this step.",
      trackerValue = 25
    },
    {
      id = "s4338",
      text = "Open the door. After Brief Discussion Talk to Veldaban.",
      trackerValue = 26
    },
    { id = "s4339", text = "talk to Veldaban. (Chat 1)", trackerValue = 27 },
    {
      id = "s4340",
      text = "Enter the tunnel and go to the opposite end of the cavern.",
      trackerValue = 28
    },
    {
      id = "s4341",
      info = { "If you leave the fight, you can restart by talking to Veldaban in the Laughing Miner pub in Keldagrim East." },
      text = "Defeat Colonel Grimsson while making sure Veldaban does not die.",
      trackerValue = 29
    },
    { id = "s4342", text = "Talk to Veldaban. (Chat 3-3-~-3)", trackerValue = 30 },
    {
      id = "s4343",
      text = "Head back halfway through the cavern until you come to an entrance on the east side. Enter it and speak to Pretty Flower. (Chat 2-2)",
      trackerValue = 31
    },
    { id = "s4344", text = "Lift the big rock opposite My Arm.", trackerValue = 32 },
    { id = "s4345", text = "Lift the troll named Big Rock.", trackerValue = 33 },
    { id = "s4346", text = "Talk to Pretty Flower (Chat 1-4).", trackerValue = 34 },
    { id = "s4347", text = "Talk to My Arm (Chat 3-~-3-3-2-2).", trackerValue = 35 },
    { id = "s4348", text = "Talk to Pretty Flower. (Chat 1-4-3)", trackerValue = 36 },
    { id = "s4349", text = "Go to the protest east of the Consortium.", trackerValue = 37 },
    {
      id = "s4350",
      text = "Talk to Veldaban, who is standing within the group of protesters.",
      trackerValue = 38
    },
    { id = "s4351", text = "Quest complete!", trackerValue = 39 }
  },
  spec = "1.0"
}
