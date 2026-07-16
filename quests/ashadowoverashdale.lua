return {
  id = "ashadowoverashdale",
  title = "A Shadow over Ashdale",
  members = false,
  questPoints = 1,
  recommended = {
    items = {
      { name = "Decent armour, some food and a gem bag." },
      { name = "Ranged or Magic weapons to deal damage from a distance." },
    },
  },
  rewards = {
    other = { "300 Attack XP lamp", "300 Strength XP lamp", "300 Defence XP lamp", "300 Constitution XP lamp", "3 black pearls" },
  },
  steps = {
    {
      id = "s142",
      dialog = { "Ask about A Shadow over Ashdale.", "[Accept Quest]" },
      highlights = {
        { id = 18578, coords = { 3028, 3232, 0 }, kind = "npc", name = "Gudrik" },
      },
      text = "To start, talk to Gudrik, east of Gerrant's Fishy Business in Port Sarim (lodestone: Port Sarim). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s143",
      dialog = { "Can you take me to the island of Ashdale?", "Ashdale by night (A Shadow over Ashdale)." },
      highlights = {
        { id = 18578, coords = { 3028, 3232, 0 }, kind = "npc", name = "Gudrik" },
      },
      text = "Bring combat equipment, food, and potions if you have them. Right click Gudrik to Travel to Ashdale. (Chat 1-1)",
      trackerValue = 1,
    },
    {
      id = "s144",
      dialog = { "I'm here to help.", "Why haven't you tried to leave?" },
      highlights = {
        { id = 13780, coords = { 3583, 6783, 0 }, kind = "npc", name = "Lucy" },
      },
      text = "Go north, through the village to Lucy's house and talk with her. (Chat 1-3)",
      trackerValue = 2,
    },
    {
      id = "s145",
      highlights = {
        { coords = { 3579, 6781, 0 }, kind = "tile" },
      },
      text = "Enter the storm drain behind the house.",
      trackerValue = 3,
    },
    {
      id = "s146",
      highlights = {
        { coords = { 4150, 6775, 0 }, kind = "tile" },
      },
      text = "Go through in the sewer, killing or running past crassians.",
      trackerValue = 4,
    },
    {
      id = "s147",
      highlights = {
        { coords = { 4150, 6775, 0 }, kind = "tile" },
      },
      text = "Climb up the ladder at the end of the sewer.",
      trackerValue = 5,
    },
    {
      id = "s148",
      highlights = {
        { coords = { 3543, 6743, 0 }, kind = "tile" },
      },
      text = "Run west then south through Ashdale, past the gate and into the house.",
      trackerValue = 6,
    },
    {
      id = "s149",
      highlights = {
        { coords = { 3541, 6740, 0 }, kind = "tile" },
      },
      text = "Inspect the bust by the fireplace.",
      trackerValue = 7,
    },
    {
      id = "s150",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3543, 6743, 0 }, kind = "tile" },
      },
      text = "Descend the stairs. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s151",
      highlights = {
        { coords = { 3859, 6755, 0 }, kind = "tile" },
      },
      text = "Fight or run past the crassians.",
      trackerValue = 9,
    },
    {
      id = "s152",
      highlights = {
        { coords = { 3891, 6761, 0 }, kind = "tile" },
        { coords = { 3891, 6752, 0 }, kind = "tile" },
        { coords = { 3891, 6751, 0 }, kind = "tile" },
        { coords = { 3889, 6754, 0 }, kind = "tile" },
      },
      text = "Collect the valve outer wheel, valve inner wheel, pitch, and repair the leaking pipe on the ground.",
      trackerValue = 10,
    },
    {
      id = "s153",
      highlights = {
        { coords = { 3884, 6756, 0 }, kind = "tile" },
      },
      text = "Combine valve parts and repair socket on the central barrel",
      trackerValue = 11,
    },
    {
      id = "s154",
      highlights = {
        { coords = { 3884, 6756, 0 }, kind = "tile" },
        { coords = { 3893, 6756, 0 }, kind = "tile" },
      },
      text = "Turn the valve wheel on the filled barrel, repeating this process on each of the barrels to move the water through the pipes to open the door.",
      trackerValue = 12,
    },
    {
      id = "s155",
      highlights = {
        { coords = { 3918, 6758, 0 }, kind = "tile" },
        { coords = { 3926, 6750, 0 }, kind = "tile" },
      },
      text = "Go through and kill all scouts to open the barrier.",
      trackerValue = 13,
    },
    {
      id = "s156",
      highlights = {
        { coords = { 3920, 6734, 0 }, kind = "tile" },
        { coords = { 3940, 6736, 0 }, kind = "tile" },
      },
      info = { "If seen, simply try again." },
      text = "Avoid the Warrior and pull the lever to kill him and continue through the door but be cautious.",
      trackerValue = 14,
    },
    {
      id = "s157",
      highlights = {
        { coords = { 3961, 6752, 0 }, kind = "tile" },
        { coords = { 3963, 6772, 0 }, kind = "tile" },
        { coords = { 3952, 6789, 0 }, kind = "tile" },
        { coords = { 3951, 6800, 0 }, kind = "tile" },
        { coords = { 3936, 6822, 0 }, kind = "tile" },
        { coords = { 3919, 6826, 0 }, kind = "tile" },
      },
      info = { "*Optionally* loot the chests along the path for some coins and uncut gems." },
      text = "Do the same with other warriors using lever to trigger the traps.",
      trackerValue = 15,
    },
    {
      id = "s158",
      highlights = {
        { coords = { 3893, 6818, 0 }, kind = "tile" },
        { coords = { 3892, 6813, 0 }, kind = "tile" },
        { coords = { 3896, 6811, 0 }, kind = "tile" },
        { coords = { 3888, 6819, 0 }, kind = "tile" },
      },
      text = "Run past the scouts.",
      trackerValue = 16,
    },
    {
      id = "s159",
      highlights = {
        { coords = { 3881, 6817, 0 }, kind = "tile" },
      },
      text = "Climb on the ship.",
      trackerValue = 17,
    },
    { id = "s160", text = "Kill the 4 tentacles.", trackerValue = 18 },
    { id = "s161", text = "Kill Agoroth.", trackerValue = 19 },
    {
      id = "s162",
      dialog = { "Yes." },
      text = "Continue dialogue with Lucy. (Chat 1)",
      trackerValue = 20,
    },
    {
      id = "s163",
      dialog = { "Ask about A Shadow over Ashdale.", "Is there a reward?" },
      highlights = {
        { id = 18578, coords = { 3028, 3232, 0 }, kind = "npc", name = "Gudrik" },
      },
      text = "Return to Gudrik and ask for a reward. (Chat 1)",
      trackerValue = 21,
    },
    { id = "s21538", text = "Quest complete!", trackerValue = 22 },
  },
  spec = "1.0",
}
