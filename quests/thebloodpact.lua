return {
  id = "thebloodpact",
  title = "The Blood Pact",
  members = false,
  questPoints = 1,
  enemies = {
    { name = "Kayle (level 1)" },
    { name = "Caitlin (level 1)" },
    { name = "Reese (level 1)" },
  },
  rewards = {
    other = {
      "100 Attack, Strength, Defence, Ranged and Magic XP lamp",
      "Reese's main-hand and off-hand sword",
      "Kayle's chargebow (requires no arrows)",
      "Caitlin's staff (requires no air runes)",
      "Access to the Lumbridge Catacombs dungeon",
      "25 Fresh Start Worlds progress points",
    },
  },
  steps = {
    {
      id = "s8247",
      dialog = { "What help do you need?", "I'll help you.", "Accept Quest" },
      highlights = {
        { id = 22299, coords = { 3243, 3198, 0 }, kind = "npc", name = "Xenia" },
      },
      text = "Start the quest by talking to Xenia in the Lumbridge (lodestone: Lumbridge) graveyard. (Chat 1-1-OK)",
      trackerValue = 0,
    },
    {
      id = "s8248",
      highlights = {
        { coords = { 3246, 3198, 0 }, kind = "tile" },
      },
      text = "Enter the catacombs.",
      trackerValue = 1,
    },
    {
      id = "s8249",
      dialog = { "I can handle this." },
      info = { "Talk to Xenia if there is no dialogue." },
      text = "*After a cutscene*, proceed north. (Chat 4)",
      trackerValue = 2,
    },
    {
      id = "s8250",
      dialog = { "Yes. Now die!" },
      highlights = {
        { id = 15930, coords = { 3876, 5534, 1 }, kind = "npc", name = "Kayle" },
      },
      text = "Defeat Kayle then talk to him. (Chat 2)",
      trackerValue = 3,
    },
    {
      id = "s8251",
      info = { "(Optional) Equip it if you don't have any Magic, Ranged, or Necromancy weapon." },
      text = "Take his chargebow.",
      trackerValue = 4,
    },
    {
      id = "s8252",
      highlights = {
        { coords = { 3871, 5543, 1 }, kind = "tile" },
      },
      text = "Head west, open the tomb door, and then go through it.",
      trackerValue = 5,
    },
    {
      id = "s8253",
      highlights = {
        { id = 15929, coords = { 3861, 5540, 1 }, kind = "npc", name = "Caitlin" },
      },
      text = "Defeat Caitlin.",
      trackerValue = 6,
    },
    {
      id = "s8254",
      highlights = {
        { coords = { 3870, 5534, 1 }, kind = "tile" },
      },
      text = "Go south and operate the winch.",
      trackerValue = 7,
    },
    {
      id = "s8255",
      dialog = { "Time for you to die!" },
      highlights = {
        { id = 15929, coords = { 3861, 5540, 1 }, kind = "npc", name = "Caitlin" },
      },
      text = "Talk to Caitlin. (Chat 2)",
      trackerValue = 8,
    },
    { id = "s8256", text = "Take her staff.", trackerValue = 9 },
    {
      id = "s8257",
      dialog = { "Any option" },
      highlights = {
        { coords = { 3857, 5534, 1 }, kind = "tile" },
        { coords = { 3857, 5533, 1 }, kind = "tile" },
        { coords = { 3857, 5544, 1 }, kind = "tile" },
        { coords = { 3857, 5543, 1 }, kind = "tile" },
      },
      text = "Go down one of the stairs to the west. (Chat ~)",
      trackerValue = 10,
    },
    {
      id = "s8258",
      dialog = { "Time for you to die!" },
      highlights = {
        { id = 9637, coords = { 3865, 5530, 0 }, kind = "npc", name = "Reese" },
      },
      text = "Defeat Reese and talk to him. (Chat 2)",
      trackerValue = 11,
    },
    {
      id = "s8259",
      dialog = { "Yes, rescue Ilona." },
      highlights = {
        { id = 9640, coords = { 3865, 5525, 0 }, kind = "npc", name = "Ilona" },
      },
      text = "Untie Ilona (Chat 1)",
      trackerValue = 12,
    },
    {
      id = "s8260",
      dialog = { "I'm ready for my reward." },
      text = "A cutscene will occur. (Chat 1)",
      trackerValue = 13,
    },
    { id = "s16861", text = "Quest complete!", trackerValue = 14 },
  },
  spec = "1.0",
}
