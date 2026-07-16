return {
  id = "onceuponatimeingielinorforeshadowing",
  title = "Once Upon a Time in Gielinor: Foreshadowing",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Once Upon a Time in Gielinor: Foreshadowing" },
    },
  },
  recommended = {
    items = {
      { name = "Activated Varrock lodestone" },
      { name = "Activated Draynor lodestone or unlocked the War's Retreat Teleport" },
    },
  },
  rewards = { other = { "Medium XP lamp", "Relomia's party hat cosmetic override." } },
  steps = {
    {
      id = "s5771",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 23808, coords = { 3731, 9035, 0 }, kind = "npc", name = "Relomia, Emissary of Sliske" },
      },
      text = "Talk to Relomia at the Blue Moon Inn in Varrock (lodestone: Varrock). (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s5772",
      dialog = { "[Any option]" },
      highlights = {
        { coords = { 3729, 9032, 0 }, kind = "tile" },
      },
      text = "Take a drink from the Party table. (Chat ~)",
      trackerValue = 1,
    },
    { id = "s5773", text = "Drink the punch and wear the party hat.", trackerValue = 2 },
    {
      id = "s5774",
      dialog = { "It was a wooden stake", "It wasn't called Blacklight!", "It had one head, not three!" },
      highlights = {
        { id = 23808, coords = { 3731, 9034, 0 }, kind = "npc", name = "Relomia, Emissary of Sliske" },
      },
      text = "Talk to Relomia again. (Chat 3-3-4)",
      trackerValue = 3,
    },
    {
      id = "s5775",
      highlights = {
        { id = 31378, coords = { 413, 680, 0 }, kind = "npc", name = "Death" },
      },
      text = "Continue the dialogue with Death.",
      trackerValue = 4,
    },
    {
      id = "s5776",
      text = "Unequip the party hat as this will save time by skipping some dialogue.",
      trackerValue = 5,
    },
    {
      id = "s5777",
      highlights = {
        { coords = { 421, 677, 0 }, kind = "tile" },
      },
      info = { "If you cannot interact with the door, go back to the lobby and log back in." },
      text = "Enter the Closure's Study, the door to the east of Death's office.",
      trackerValue = 6,
    },
    {
      id = "s5778",
      highlights = {
        { id = 28033, coords = { 480, 674, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Talk to Closure",
      trackerValue = 7,
    },
    {
      id = "s5779",
      dialog = { "Carlem.", "Aber.", "Camerinthum.", "Purchai.", "Gabindo." },
      highlights = {
        { id = 27455, kind = "npc", name = "Delrith" },
        { id = 27455, coords = { 479, 660, 0 }, kind = "npc", name = "Delrith" },
      },
      text = "Talk to Delrith. (Chat 3-1-2-5-4)",
      trackerValue = 8,
    },
    {
      id = "s5780",
      highlights = {
        { id = 27453, coords = { 486, 661, 0 }, kind = "npc", name = "Count Draynor" },
      },
      text = "Talk to Count Draynor.",
      trackerValue = 9,
    },
    {
      id = "s5781",
      highlights = {
        { id = 27457, coords = { 476, 658, 0 }, kind = "npc", name = "Elvarg" },
      },
      text = "Talk to Elvarg for the Last Will and Testament.",
      trackerValue = 10,
    },
    {
      id = "s5782",
      highlights = {
        { coords = { 3096, 3368, 0 }, kind = "tile" },
      },
      text = "Head to the Draynor Manor (lodestone: Draynor) kitchen and turn off the range.",
      trackerValue = 11,
    },
    {
      id = "s5783",
      text = "Use Last Will and Testament on the Grand Exchange banker or any banker to receive Elvarg's treasure hoard.",
      trackerValue = 12,
    },
    {
      id = "s5784",
      highlights = {
        { coords = { 3100, 3311, 0 }, kind = "tile" },
      },
      info = { "Go North of Draynor Lodestone and click on Death's Hourglass" },
      text = "Return to the Closure's Study in Death's office.",
      trackerValue = 13,
    },
    {
      id = "s5785",
      dialog = { "[Any option]" },
      highlights = {
        { id = 27457, coords = { 476, 658, 0 }, kind = "npc", name = "Elvarg" },
      },
      text = "Talk to Elvarg. (Chat ~)",
      trackerValue = 14,
    },
    {
      id = "s5786",
      highlights = {
        { id = 27453, coords = { 486, 661, 0 }, kind = "npc", name = "Count Draynor" },
      },
      text = "Talk to Count Draynor.",
      trackerValue = 15,
    },
    {
      id = "s5787",
      highlights = {
        { id = 28033, coords = { 480, 674, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Talk to Closure again.",
      trackerValue = 16,
    },
    {
      id = "s5788",
      dialog = { "Hello, [player name].", "I'm [player name]'s biggest fan!", "Can I get your autograph?" },
      highlights = {
        { id = 23808, coords = { 3731, 9035, 0 }, kind = "npc", name = "Relomia, Emissary of Sliske" },
      },
      info = { "The party hat can be taken from the table again in case you destroyed it." },
      text = "Re-equip the party hat and speak to Relomia in the Blue Moon Inn. (Chat 3-4-3)",
      trackerValue = 17,
    },
    {
      id = "s5789",
      highlights = {
        { id = 28033, coords = { 480, 674, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Return to Closure.",
      trackerValue = 18,
    },
    { id = "s5790", text = "Quest Complete!", trackerValue = 19 },
  },
  spec = "1.0",
}
