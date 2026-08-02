return {
  id = "greateggspectations",
  title = "Great Egg-spectations",
  members = false,
  questPoints = 0,
  requirements = {
    other = {
      { text = "Ironmen: 32 Cooking" },
    },
  },
  itemsRequired = {
    { name = "Sliced banana, can be picked up during the quest" },
    { name = "Bottle of caramel, obtained during the quest" },
    { id = 1987, name = "Grapes (which you will turn into dried grapes during the quest)" },
    { id = 12130, name = "Nuts (can be purchased from the Grand Exchange)" },
    {
      id = 47385,
      name = "Biscuits (can be purchased from Grand Exchange, to make them requires partial completion of Chef's Assistant)",
    },
    { name = "Marshmallows, obtained during the quest" },
    { id = 960, name = "2 planks (protean planks do not work)" },
  },
  recommended = {
    items = {
      {
        oneOf = { { id = 54004, name = "Mystical sand seed" }, { id = 54003, name = "sand seed" } },
        name = "Mystical sand seed or sand seed",
      },
    },
  },
  rewards = {
    other = {
      "Bunny outfit",
      "5,000 Cooking XP lamp",
      "2,000 spring tokens",
      "Emotes from previous Easter events (if not unlocked)",
      "Access to the factory line activity in the Planning Room.",
    },
  },
  steps = {
    {
      id = "s3420",
      text = "Head to the Event Area (located in Burthorpe, just south-west of the Lodestone).",
      trackerValue = 0,
    },
    {
      id = "s3421",
      text = "Enter the burrow near Sour Bunny to travel to the Blooming Burrow. Alternatively, use the Lodestone Network to travel to Blooming Burrow.",
      trackerValue = 1,
    },
    {
      id = "s3422",
      dialog = { "Talk bout 'Great Egg-spectations'.", "[Accept Quest]" },
      text = "Talk to the Easter Bunny, north-east of the starting position. (Chat 1-OK)",
      trackerValue = 2,
    },
    {
      id = "s3423",
      text = "After completing the dialogue, find and talk to Cocoa Bunny (On the hill in the south-east)",
      trackerValue = 3,
    },
    {
      id = "s3424",
      text = "After finishing the dialogue with Cocoa bunny, she will begin following you. Upon logging out or returning to lobby, she will return to the Blooming Burrow. A cooking level of 32 or higher is required to cook biscuit dough.",
      trackerValue = 4,
    },
    { id = "s3425", text = "Travel to Musa Point.", trackerValue = 5 },
    {
      id = "s3426",
      text = "The fastest way to get there is by using Karamja teleport on an amulet of glory.",
      trackerValue = 6,
    },
    { id = "s3427", text = "Alternatively, pay to travel from Port Sarim.", trackerValue = 7 },
    { id = "s3428", text = "Enter the first hut near the docks.", trackerValue = 8 },
    {
      id = "s3429",
      text = "Eavesdrop on the banoffee chocolate recipe that is on the table. A cutscene will occur.",
      trackerValue = 9,
    },
    {
      id = "s3430",
      text = "After the cutscene, if you do not have a sliced banana, you can pick a banana and slice it.",
      trackerValue = 10,
    },
    {
      id = "s3431",
      text = "Items needed: Grapes Travel to the Garden of Kharid herb patch.",
      trackerValue = 11,
    },
    {
      id = "s3432",
      text = "Fastest way to travel is with a sand seed or mystical sand seed.",
      trackerValue = 12,
    },
    { id = "s3433", text = "Enter the hut to the north-east.", trackerValue = 13 },
    { id = "s3434", text = "Eavesdrop on the Fruit and nut chocolate recipe.", trackerValue = 14 },
    {
      id = "s3435",
      text = "Just south, use grapes on the washing line for some dried grapes.",
      trackerValue = 15,
    },
    {
      id = "s3436",
      text = "Be sure to finish the dialogue without interruption or you will not get the dried grapes.",
      trackerValue = 16,
    },
    {
      id = "s3437",
      text = "Head down into the Dwarven mines (north-east of the Falador lodestone), then go east.",
      trackerValue = 17,
    },
    {
      id = "s3438",
      text = "Eavesdrop on the Rocky road chocolate recipe on the table next to Drogo Dwarf. A cutscene will occur.",
      trackerValue = 18,
    },
    { id = "s3439", text = "Teleport to the Blooming Burrow.", trackerValue = 19 },
    { id = "s3440", text = "Head to the Egg Plant chocolate factory just west.", trackerValue = 20 },
    { id = "s3441", text = "Talk to Gooey Bunny to obtain the marshmallows.", trackerValue = 21 },
    {
      id = "s3442",
      text = "Take from the sugar sacks just north for some sugar.",
      trackerValue = 22,
    },
    {
      id = "s3443",
      text = "Take the sugar to the range in the home near Easter Bunny, to the north-east, and cook it to receive a bottle of caramel. (Any range works.)",
      trackerValue = 23,
    },
    {
      id = "s3444",
      text = "Items needed: dried grapes, nuts, sliced banana, bottle of caramel, biscuits and marshmallows",
      trackerValue = 24,
    },
    {
      id = "s3445",
      text = "Return to the Blooming Burrow and head to the north-east of the island.",
      trackerValue = 25,
    },
    { id = "s3446", dialog = { "Talk about 'Great Egg-spectations'." }, text = "Talk to the Easter Bunny. (Chat 1)", trackerValue = 26 },
    {
      id = "s3447",
      text = "You won't be able to proceed unless you have all the ingredients in your inventory and are being followed by Cocoa Bunny (Cocoa Bunny can be found where you originally talked to her in the South-East)",
      trackerValue = 27,
    },
    {
      id = "s3448",
      text = "Go back to the Egg Plant chocolate factory and create the chocolate.",
      trackerValue = 28,
    },
    {
      id = "s3449",
      text = "A dialogue will begin when using each station from the Chocolate machine, finish the dialogue and wait to automatically use the station. If interrupted, the interaction will need to be repeated.",
      trackerValue = 29,
    },
    { id = "s3450", text = "Mix chocolate at the mixing station.", trackerValue = 30 },
    { id = "s3451", text = "Mould chocolate at the moulding station.", trackerValue = 31 },
    { id = "s3452", text = "Foil chocolate at the foiling station. (Chat ~)", trackerValue = 32 },
    {
      id = "s3453",
      dialog = { "Talk about 'Great Egg-spectations'." },
      text = "Return to the Easter Bunny north-east of the island. (Chat 1-~)",
      trackerValue = 33,
    },
    { id = "s3454", text = "Items needed: 2 planks Go to the Lumbridge market.", trackerValue = 34 },
    {
      id = "s3455",
      text = "Build the chocolate tasting stall hotspot just north of the bank chest.",
      trackerValue = 35,
    },
    {
      id = "s3456",
      dialog = { "Offer fruit and nut chocolate.", "Offer a sample with less dried grapes in it.", "Offer banoffee chocolate." },
      text = "A cutscene ensues. Appease the samplers. (Chat 2-2-1)",
      trackerValue = 36,
    },
    { id = "s3457", text = "Return to the Blooming Burrow.", trackerValue = 37 },
    {
      id = "s3458",
      dialog = { "Talk about 'Great Egg-spectations'." },
      text = "Talk to the Easter Bunny to the north-east again. (Chat 1)",
      trackerValue = 38,
    },
    { id = "s3459", text = "Quest complete!", trackerValue = 39 },
  },
  spec = "1.0",
}
