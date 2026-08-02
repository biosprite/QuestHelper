return {
  id = "corporateeggspionage",
  title = "Corporate Egg-spionage",
  members = false,
  questPoints = 0,
  itemsRequired = {
    { name = "3 Empty Inventory Spaces" },
  },
  rewards = {
    other = {
      "Blooming Spycatcher Outfit",
      "Thieving Xp Lamp (5,000 xp)",
      "3,000 spring tokens",
      "Emotes from previous Easter events (if not unlocked)",
      "Access to the Intel Eggstraction activity in the Blooming Burrow",
    },
  },
  steps = {
    {
      id = "s25377",
      dialog = { "Do you have a quest for me?", "[Accept Quest]" },
      text = "Talk to the Easter Bunny outside their house in the Blooming Burrow. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s25378",
      text = "Go to the Egg Plant on the western side of the burrow and talk to either Angus Almond, Chad Berry, or Carmilla Caramel.",
      trackerValue = 1,
    },
    { id = "s25379", text = "Talk to the Easter Bunny just north.", trackerValue = 2 },
    {
      id = "s25380",
      text = "Just outside of the factory, north-east of Nougat Bunny's stall, confront the Suspicious Rabbit from behind.",
      trackerValue = 3,
    },
    {
      id = "s25381",
      text = "Head south to the beehives(Farming Training), then continue to the east to the lake and confront the Odd Jackrabbit from behind.",
      trackerValue = 4,
    },
    {
      id = "s25382",
      text = "Go north, to the other side of the hill (north of the Thieving icon (Thieving Training)) and confront the Loitering Hare from behind.",
      trackerValue = 5,
    },
    { id = "s25383", text = "Return to the Easter Bunny.", trackerValue = 6 },
    {
      id = "s25384",
      text = "In Port Sarim (lodestone: Port Sarim), talk to Count Rivance along the east wall outside of Gerrant's Fishy Business.",
      trackerValue = 7,
    },
    {
      id = "s25385",
      dialog = { "Yes!" },
      text = "Return to the Easter Bunny. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s25386",
      text = "Read the three missives in your inventory, then talk to either Angus Almond, Chad Berry, or Carmilla Caramel.",
      trackerValue = 9,
    },
    {
      id = "s25387",
      dialog = {
        "Carmilla has been replacing your gold with chocolate coins!",
        "You pay your employees overtime!",
        "You've been cooking the books!",
        "You have an almond allergy!",
      },
      info = {
        "Carmilla has been replacing your gold with chocolate coins!",
        "You pay your employees overtime!",
        "You've been cooking the books!",
        "You have an almond allergy!",
      },
      text = "Choose the correct chat option that matches the responses found in the additional information of this step.",
      trackerValue = 10,
    },
    { id = "s25388", text = "Return to the Easter Bunny.", trackerValue = 11 },
    { id = "s25389", text = "Quest complete!", trackerValue = 12 },
  },
  spec = "1.0",
}
