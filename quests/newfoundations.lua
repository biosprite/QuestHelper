return {
  id = "newfoundations",
  title = "New Foundations",
  members = true,
  questPoints = 1,
  itemsRequired = {
    { name = "20 regular planks" },
    {
      oneOf = {
        { id = 54460, name = "stone wall segments", quantity = 88 },
        { id = 3211, name = "limestone", quantity = 352 },
        { id = 3420, name = "limestone bricks", quantity = 352 },
      },
      name = "88 stone wall segments or 352 limestone or 352 limestone bricks",
    },
    {
      oneOf = { { id = 54452, name = "wooden frames", quantity = 8 }, { id = 1511, name = "logs", quantity = 96 } },
      name = "8 wooden frames or 96 regular planks or 96 logs",
    },
  },
  recommended = {
    items = {
      { name = "Skull sceptre for quick access to Barbarian Village" },
      { name = "Quick access to Fort Forinthry:" },
      { id = 19480, name = "Fort Forinthry Teleports" },
      { id = 49935, name = "Archaeology teleport or Archaeology journal to Infernal Source Dig Site" },
      { name = "Balloon transport system to Varrock" },
      { name = "Wicked hood for quick access to Fort Forinthry" },
      { name = "Combat gearToDefeat several armoured zombies" },
      { name = "Activated Varrock lodestone unlocked for quick access to the Blue Moon Inn" },
      { id = 1704, name = "Amulet of glory or activated Draynor lodestone to teleport to the Draynor Village market" },
    },
  },
  enemies = {
    { name = "10 armoured zombies (level 21)" },
  },
  rewards = {
    other = { "Access to Fort Forinthry and its facilities.", "Unlocks the 'Duke', 'Duchess' and 'Dux' titles" },
  },
  steps = {
    {
      id = "s5554",
      dialog = { "Yes" },
      highlights = {
        { coords = { 3217, 3473, 0 }, kind = "tile" },
      },
      text = "Enter the New Foundations portal outside King Roald's throne room in Varrock (lodestone: Varrock) Palace. (Chat 1)",
      trackerValue = 0,
    },
    {
      id = "s5555",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 50000, coords = { 3221, 3471, 0 }, kind = "npc", name = "King Roald (New Foundations)" },
      },
      text = "After the conversation has ended, enter through the door and talk to King Roald. (Chat OK)",
      trackerValue = 1,
    },
    {
      id = "s5556",
      dialog = { "Sign me up!" },
      highlights = {
        { id = 50000, coords = { 3221, 3471, 0 }, kind = "npc", name = "King Roald (New Foundations)" },
      },
      text = "After the cutscene, talk with King Roald. (Chat 2)",
      trackerValue = 2,
    },
    {
      id = "s5557",
      highlights = {
        { coords = { 3304, 3524, 0 }, kind = "tile" },
      },
      info = { "Fastest way to get there is by teleporting to the Infernal Source Dig Site and run slightly north-east." },
      text = "Travel north-east from Varrock (lodestone: Varrock), near Jolly Boar Inn and the easternmost boundary of the Wilderness wall.",
      trackerValue = 3,
    },
    {
      id = "s5558",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3304, 3524, 0 }, kind = "tile" },
      },
      text = "*Click* the portal to continue New Foundations. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s5559",
      highlights = {
        { id = 29829, coords = { 3299, 3548, 0 }, kind = "npc", name = "Armoured zombie" },
      },
      text = "Defeat the armoured zombies.",
      trackerValue = 5,
    },
    {
      id = "s5560",
      highlights = {
        { id = 50000, coords = { 3298, 3571, 0 }, kind = "npc", name = "Bill (New Foundations)" },
      },
      text = "Talk to Bill towards the north of the well.",
      trackerValue = 6,
    },
    {
      id = "s5561",
      highlights = {
        { coords = { 3286, 3556, 0 }, kind = "tile" },
        { coords = { 3286, 3555, 0 }, kind = "tile" },
        { coords = { 3286, 3550, 0 }, kind = "tile" },
        { coords = { 3286, 3549, 0 }, kind = "tile" },
        { coords = { 3287, 3549, 0 }, kind = "tile" },
        { coords = { 3287, 3550, 0 }, kind = "tile" },
        { coords = { 3280, 3550, 0 }, kind = "tile" },
        { coords = { 3281, 3550, 0 }, kind = "tile" },
      },
      info = {
        "This serves as the tutorial for the whole fort.",
        "Limestone turns into Limestone Bricks by using the Stonecutter then use the Stonecutter again for Wall Segements. Almost every building requires Wall Segments.",
        "Logs turn into planks by using the Sawmill then use it again for Refined Planks. Then use the Wood Working Bench to make Wooden Frames.",
      },
      text = "When the chat has ended, go southwest to the Fort Forinthry (lodestone: Fort Forinthry) blueprints (table behind the bank (Bank) chest) to build the Workshop.",
      trackerValue = 7,
    },
    {
      id = "s5562",
      highlights = {
        { coords = { 3286, 3556, 0 }, kind = "tile" },
        { coords = { 3286, 3555, 0 }, kind = "tile" },
      },
      info = {
        "In order to start building, the logs/planks must already be turned into frames and the bricks into wall segments.",
        "They can be noted.",
      },
      text = "Check the plans with the Fort Forinthry (lodestone: Fort Forinthry) blueprints and start building the Workshop (Tier 1)",
      trackerValue = 8,
    },
    {
      id = "s5563",
      highlights = {
        { coords = { 3283, 3561, 0 }, kind = "tile" },
        { coords = { 3283, 3549, 0 }, kind = "tile" },
        { coords = { 3275, 3557, 0 }, kind = "tile" },
        { coords = { 3275, 3553, 0 }, kind = "tile" },
        { coords = { 3283, 3556, 0 }, kind = "tile" },
        { coords = { 3283, 3554, 0 }, kind = "tile" },
      },
      info = {
        "When you have completed a plan it will spawn build sites. The Glowing Sparkly One (Optimal build spot) is the better one that gives slightly more XP than just one of the regulars.",
        "The optimal Construction hotspot moves periodically but improves the progress, you can also hover over trhe buff icon to learn more.",
      },
      text = "Build the Workshop by interacting with one of the six Construction hotspots around the edges of the Workshop area.",
      trackerValue = 9,
    },
    {
      id = "s5564",
      highlights = {
        { id = 32412, coords = { 3285, 3557, 0 }, kind = "npc", name = "Bill" },
      },
      text = "Talk to Bill.",
      trackerValue = 10,
    },
    {
      id = "s5565",
      highlights = {
        { id = 50000, coords = { 3215, 3405, 0 }, kind = "npc", name = "Aster (New Foundations)" },
      },
      info = { "She is outside by the tables" },
      text = "Head to the Blue Moon Inn in Varrock (lodestone: Varrock) and talk to Aster.",
      trackerValue = 11,
    },
    {
      id = "s5566",
      highlights = {
        {
          id = 50000,
          coords = { 3080, 3421, 0 },
          kind = "npc",
          name = "Overseer Siv (New Foundations)",
        },
      },
      info = { "Right at the centre of the village" },
      text = "Head to Gunnarsgrunn (Barbarian Village) and talk to Overseer Siv.",
      trackerValue = 12,
    },
    {
      id = "s5567",
      highlights = {
        {
          id = 50000,
          coords = { 3081, 3249, 0 },
          kind = "npc",
          name = "Father Flint (New Foundations)",
        },
      },
      text = "Head to Draynor Village (lodestone: Draynor) and speak to Father Flint in the Draynor Village marketplace.",
      trackerValue = 13,
    },
    {
      id = "s5568",
      highlights = {
        { id = 32412, coords = { 3285, 3557, 0 }, kind = "npc", name = "Bill" },
      },
      info = { "The title you choose may be changed afterwards." },
      text = "Head back to the fort and speak to Bill.",
      trackerValue = 14,
    },
    {
      id = "s5569",
      info = {
        "Front gate - 6 stone wall segments, 10 planks",
        "*Rear gate* - 6 stone wall segments, 10 planks",
        "West wall - 10 stone wall segments",
        "*North-west wall* - 5 stone wall segments",
        "North wall section 1 - 10 stone wall segments",
        "*North wall section 2* - 10 stone wall segments",
        "North-east wall - 5 stone wall segments",
        "*East wall *- 10 stone wall segments",
        "South-east wall - 5 stone wall segments",
        "*South wall section 1* - 5 stone wall segments",
        "South wall section 2 - 5 stone wall segments",
        "*South-west wall *- 5 stone wall segments",
      },
      text = "Proceed to build the fortifications around the fort. The order does not matter.",
      trackerValue = 15,
    },
    {
      id = "s17105",
      highlights = {
        { id = 32412, coords = { 3285, 3557, 0 }, kind = "npc", name = "Bill" },
      },
      info = { "The title you choose may be changed afterwards." },
      text = "Once all structures have been built, talk to Bill and finish the dialogue.",
      trackerValue = 16,
    },
    { id = "s17106", text = "Quest complete!", trackerValue = 17 },
  },
  spec = "1.0",
}
