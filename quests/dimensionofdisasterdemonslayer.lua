return {
  id = "dimensionofdisasterdemonslayer",
  title = "Dimension of Disaster: Demon Slayer",
  members = true,
  questPoints = 3,
  requirements = {
    quests = {
      { title = "Dimension of Disaster: Demon Slayer" },
      { title = "Dimension of Disaster: Coin of the Realm" },
      { title = "Demon Slayer" },
      { title = "Shadow of the Storm" },
      { title = "Demon Slayer" },
      { title = "The Golem" },
    },
  },
  itemsRequired = {
    { id = 1965, name = "Cabbage" },
    { id = 2518, name = "Rotten tomato" },
    { id = 34372, name = "Dog hair" },
    "cultistOutfit",
    { id = 4620, name = "Black mushroom" },
    { id = 34392, name = "Vial of blood" },
  },
  enemies = {
    { name = "Zombie (level 1)" },
    { name = "Animated book (level 32)" },
    { name = "4 lesser demon (level 60)" },
    { name = "Agrith Naar (level 63)" },
  },
  rewards = {
    other = {
      "Darklight",
      "300 zemomarks",
      "5,000 Crafting XP lamp",
      "5,000 Magic XP lamp",
      "Access to ingredients for Strength potions in the New Varrock demon camp",
    },
  },
  steps = {
    {
      id = "s2203",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 50000, coords = { 3713, 9056, 0 }, kind = "npc", name = "Aris (New Varrock)" },
      },
      text = "Talk to Aris in New Varrock Square. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s2204",
      highlights = {
        { id = 21327, coords = { 3752, 9119, 0 }, kind = "npc", name = "Sir Prysin" },
      },
      info = { "If this is a replay, skip to step(33){step 33} after talking" },
      text = "Talk to Sir Prysin in a house north-west of the church.",
      trackerValue = 1,
    },
    {
      id = "s2205",
      highlights = {
        { coords = { 3751, 9114, 0 }, kind = "tile" },
        { coords = { 3749, 9122, 0 }, kind = "tile" },
        { coords = { 3748, 9119, 0 }, kind = "tile" },
        { coords = { 3748, 9118, 0 }, kind = "tile" },
        { coords = { 3750, 9115, 0 }, kind = "tile" },
        { coords = { 3751, 9115, 0 }, kind = "tile" },
        { coords = { 3748, 9122, 1 }, kind = "tile" },
        { coords = { 3748, 9121, 1 }, kind = "tile" },
        { coords = { 3749, 9115, 1 }, kind = "tile" },
        { coords = { 3750, 9115, 1 }, kind = "tile" },
        { coords = { 3754, 9116, 1 }, kind = "tile" },
        { coords = { 3754, 9115, 1 }, kind = "tile" },
        { coords = { 3755, 9115, 1 }, kind = "tile" },
        { coords = { 3755, 9116, 1 }, kind = "tile" },
        { coords = { 3755, 9118, 1 }, kind = "tile" },
        { coords = { 3755, 9119, 1 }, kind = "tile" },
      },
      info = { "Leave a Note on your account on where the key was for future replays." },
      text = "Search everything inside the house and the drain outside until you find the key.",
      trackerValue = 2,
    },
    {
      id = "s2206",
      highlights = {
        { coords = { 3761, 9108, 0 }, kind = "tile" },
      },
      text = "Climb down the trapdoor inside the church along the western wall (be sure to complete the dialogue).",
      trackerValue = 3,
    },
    {
      id = "s2207",
      highlights = {
        { coords = { 3551, 9055, 0 }, kind = "tile" },
      },
      info = { "You will fail.", "Replay: Skip this step." },
      text = "Attempt to pull Silverlight.",
      trackerValue = 4,
    },
    {
      id = "s2208",
      highlights = {
        { id = 50000, coords = { 3713, 9056, 0 }, kind = "npc", name = "Aris (New Varrock)" },
      },
      text = "Talk to Aris in her tent, she will give you a spirit measure.",
      trackerValue = 5,
    },
    {
      id = "s2209",
      highlights = {
        { coords = { 3696, 9099, 0 }, kind = "tile" },
      },
      text = "Head to the cemetery north of the New Varrock west bank and inspect the tombstone stack next to the statue of Zemouregal on the north wall.",
      trackerValue = 6,
    },
    {
      id = "s2210",
      highlights = {
        { id = 20823, coords = { 3697, 9099, 0 }, kind = "npc", name = "Spirit of Faith" },
      },
      text = "Talk to Spirit of Faith. Move 1 step east. Talk again. Then watch the short cutscene.",
      trackerValue = 7,
    },
    {
      id = "s2211",
      highlights = {
        { coords = { 3737, 9045, 0 }, kind = "tile" },
        { coords = { 3738, 9020, 0 }, kind = "tile" },
      },
      text = "Pick up a rotten tomato in the crate north of the Blue Moon Inn and pick a cabbage to the south of the pub.",
      trackerValue = 8,
    },
    {
      id = "s2212",
      highlights = {
        { id = 20826, coords = { 3733, 9033, 0 }, kind = "npc", name = "Dr Harlow" },
      },
      info = { "Exit dialogue after the first box comes up", 'Your Spirit measure may say "WooOOooOOooOOooOOooOOoo!" when you do.' },
      text = "Talk to Dr Harlow in the Blue Moon Inn.",
      trackerValue = 9,
    },
    {
      id = "s2213",
      dialog = { "A glass of your finest ale.", "Nothing, thanks." },
      highlights = {
        { id = 30568, coords = { 3737, 9030, 0 }, kind = "npc", name = "Bartender" },
      },
      text = "Buy beer from the Bartender in the Blue Moon Inn. (Chat 1-4)",
      trackerValue = 10,
    },
    {
      id = "s2214",
      dialog = {
        "Yes.",
        "Yes.",
        "Reach left.",
        "Yes.",
        "Reach right.",
        "Rub in some jelly.",
        "Reach further in.",
        "Leave it where it is.",
      },
      highlights = {
        { coords = { 3696, 9043, 0 }, kind = "tile" },
      },
      text = "To get dog hair, go west to Gertrude's house, just north of the tanner. Search the kennel next to her house. (Chat 1-1-1-1-2-1-3-1)",
      trackerValue = 11,
    },
    {
      id = "s2215",
      dialog = { "Do you know a potion to sober someone up?", "Nothing, thanks." },
      highlights = {
        { id = 28961, coords = { 3705, 9035, 0 }, kind = "npc", name = "Apothecary" },
      },
      text = "Talk to the Apothecary to the south-east of the Kennel. He will use the cabbage, dog hair, and rotten tomato. (Chat 2-4)",
      trackerValue = 12,
    },
    {
      id = "s2216",
      info = { "Keep the vial for later." },
      text = "Use the sobriety potion on the beer for a sobriety potion in a beer glass.",
      trackerValue = 13,
    },
    {
      id = "s2217",
      highlights = {
        { id = 20826, coords = { 3733, 9033, 0 }, kind = "npc", name = "Dr Harlow" },
      },
      text = "Talk to Dr Harlow.",
      trackerValue = 14,
    },
    {
      id = "s2218",
      dialog = { "Would you killing me count?", "Yes, do it - I'll be fine!", "Yes! Kill me already!" },
      highlights = {
        { id = 20819, coords = { 3734, 9033, 0 }, kind = "npc", name = "Spirit of the Body" },
      },
      text = "Talk to the Spirit of the Body, and let them kill you (Chat 2-1-1)",
      trackerValue = 15,
    },
    {
      id = "s2219",
      highlights = {
        { coords = { 3749, 9067, 0 }, kind = "tile" },
        { coords = { 3749, 9066, 0 }, kind = "tile" },
        { coords = { 3750, 9066, 0 }, kind = "tile" },
        { coords = { 3750, 9067, 0 }, kind = "tile" },
      },
      info = {
        "Optional: Take a free bronze sword from the weapon store two buildings south of Aris (only necessary if you don't have any other weapons yet).",
      },
      text = "Head to the East New Varrock Bank and climb the staircase. Talk to the Skeleton Clerk. (Chat 1-3)",
      trackerValue = 16,
    },
    {
      id = "s2220",
      highlights = {
        { coords = { 3753, 9102, 0 }, kind = "tile" },
      },
      text = "Search the southern bookcase of the house south of Sir Prysin.",
      trackerValue = 17,
    },
    {
      id = "s2221",
      highlights = {
        { id = 25668, coords = { 3752, 9102, 0 }, kind = "npc", name = "Animated book" },
      },
      text = "Kill the animated book.",
      trackerValue = 18,
    },
    {
      id = "s2222",
      dialog = {
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "I'm looking for you!",
        "A sword that slays demons.",
        "I need it to help Delrith get home.",
        "Agrith Naar.",
        "Aris!",
      },
      highlights = {
        { id = 20821, coords = { 3752, 9102, 0 }, kind = "npc", name = "Spirit of the Mind" },
      },
      text = "Talk to Spirit of the Mind. (Chat ~-~-~-~-~-~-~-~-~-~-~)",
      trackerValue = 19,
    },
    {
      id = "s2223",
      highlights = {
        { coords = { 3761, 9108, 0 }, kind = "tile" },
      },
      text = "Climb down the trapdoor in the church.",
      trackerValue = 20,
    },
    {
      id = "s2224",
      highlights = {
        { coords = { 3551, 9055, 0 }, kind = "tile" },
      },
      text = "Take Silverlight from the altar.",
      trackerValue = 21,
    },
    {
      id = "s2225",
      highlights = {
        { id = 29764, coords = { 3717, 9049, 0 }, kind = "npc", name = "Thessalia" },
      },
      text = "Buy a black robe set from Thessalia's Fine Clothes (90 Zemomarks)",
      trackerValue = 22,
    },
    {
      id = "s2226",
      highlights = {
        { coords = { 3772, 9036, 0 }, kind = "tile" },
      },
      text = "Pick a black mushroom by Evil Dave in south-east New Varrock.",
      trackerValue = 23,
    },
    {
      id = "s2227",
      text = "Use the mushroom on your Silverlight for a dyed version.",
      trackerValue = 24,
    },
    {
      id = "s2228",
      highlights = {
        { id = 50000, coords = { 3773, 9039, 0 }, kind = "npc", name = "Evil Dave (New Varrock)" },
      },
      text = "Equip the robes and dyed Silverlight, then talk to Evil Dave (located South-East of New Varrock)",
      trackerValue = 25,
    },
    {
      id = "s2229",
      highlights = {
        { coords = { 3774, 9039, 0 }, kind = "tile" },
        { coords = { 3774, 9038, 0 }, kind = "tile" },
        { coords = { 3774, 9037, 0 }, kind = "tile" },
      },
      info = {
        "Optional: It is recommended to loot the chest in the northeast corner of the area to work towards completing the Pick All achievement.",
      },
      text = "Pass barrier.",
      trackerValue = 26,
    },
    {
      id = "s2230",
      highlights = {
        { id = 27455, coords = { 3784, 9029, 0 }, kind = "npc", name = "Delrith" },
      },
      text = "Talk to Delrith.",
      trackerValue = 27,
    },
    {
      id = "s2231",
      highlights = {
        { id = 27455, coords = { 3784, 9029, 0 }, kind = "npc", name = "Delrith" },
      },
      text = "Talk to Delrith again for the fight (First time only: Don't forget to loot the chest).",
      trackerValue = 28,
    },
    {
      id = "s2232",
      info = {
        'Replay: Choose "Yes" to skip the fight if unlocked from Aris\' Reward Shop.',
        "Kill minions when they spawn.",
        'Run away when Agrith says "Prepare to be incinerated!"',
      },
      text = 'Fight with Agrith Naar - choose "Yes".',
      trackerValue = 29,
    },
    { id = "s2233", text = "Return to Aris.", trackerValue = 30 },
    { id = "s2234", text = "Quest complete!", trackerValue = 31 },
    {
      id = "s2235",
      highlights = {
        { coords = { 3751, 9114, 0 }, kind = "tile" },
        { coords = { 3749, 9122, 0 }, kind = "tile" },
        { coords = { 3748, 9119, 0 }, kind = "tile" },
        { coords = { 3748, 9118, 0 }, kind = "tile" },
        { coords = { 3750, 9115, 0 }, kind = "tile" },
        { coords = { 3751, 9115, 0 }, kind = "tile" },
        { coords = { 3748, 9122, 1 }, kind = "tile" },
        { coords = { 3748, 9121, 1 }, kind = "tile" },
        { coords = { 3749, 9115, 1 }, kind = "tile" },
        { coords = { 3750, 9115, 1 }, kind = "tile" },
        { coords = { 3754, 9116, 1 }, kind = "tile" },
        { coords = { 3754, 9115, 1 }, kind = "tile" },
        { coords = { 3755, 9115, 1 }, kind = "tile" },
        { coords = { 3755, 9116, 1 }, kind = "tile" },
        { coords = { 3755, 9118, 1 }, kind = "tile" },
        { coords = { 3755, 9119, 1 }, kind = "tile" },
      },
      text = "Search the spot the key was in last time.",
      trackerValue = 32,
    },
    {
      id = "s2236",
      highlights = {
        { coords = { 3761, 9108, 0 }, kind = "tile" },
      },
      info = { "You don't have to actually climb down" },
      text = "*Click* the trapdoor in the church and complete the dialogue.",
      trackerValue = 33,
    },
    {
      id = "s2237",
      highlights = {
        { id = 50000, coords = { 3713, 9056, 0 }, kind = "npc", name = "Aris (New Varrock)" },
      },
      text = "Talk to Aris.",
      trackerValue = 34,
    },
    {
      id = "s2238",
      highlights = {
        { coords = { 3696, 9099, 0 }, kind = "tile" },
      },
      text = "Head to the cemetery north of the New Varrock west bank and inspect the tombstone stack next to the statue of Zemouregal on the north wall.",
      trackerValue = 35,
    },
    {
      id = "s2239",
      highlights = {
        { id = 20823, coords = { 3697, 9099, 0 }, kind = "npc", name = "Spirit of Faith" },
      },
      text = "Talk to Spirit of Faith. Move 1 step east. Talk again. Then watch the short cutscene.",
      trackerValue = 36,
    },
    {
      id = "s2240",
      highlights = {
        { coords = { 3737, 9045, 0 }, kind = "tile" },
        { coords = { 3738, 9020, 0 }, kind = "tile" },
      },
      text = "Pick up a rotten tomato in the crate north of the Blue Moon Inn and pick a cabbage to the south of the pub.",
      trackerValue = 37,
    },
    {
      id = "s2241",
      highlights = {
        { id = 20826, coords = { 3733, 9033, 0 }, kind = "npc", name = "Dr Harlow" },
      },
      text = "Talk to Dr Harlow in the Blue Moon Inn.",
      trackerValue = 38,
    },
    {
      id = "s2242",
      dialog = { "A glass of your finest ale.", "Nothing, thanks." },
      highlights = {
        { id = 30568, coords = { 3737, 9031, 0 }, kind = "npc", name = "Bartender" },
      },
      text = "Buy beer from the Bartender in the Blue Moon Inn. (Chat 1-4)",
      trackerValue = 39,
    },
    {
      id = "s2243",
      dialog = {
        "Yes.",
        "Yes.",
        "Reach left.",
        "Yes.",
        "Reach right.",
        "Rub in some jelly.",
        "Reach further in.",
        "Leave it where it is.",
      },
      highlights = {
        { coords = { 3696, 9043, 0 }, kind = "tile" },
      },
      text = "To get dog hair, go west to Gertrude's house, just north of the tanner. Search the kennel next to her house. (Chat 1-1-1-1-2-1-3-1)",
      trackerValue = 40,
    },
    {
      id = "s2244",
      dialog = { "Do you know a potion to sober someone up?", "Nothing, thanks." },
      highlights = {
        { id = 28961, coords = { 3705, 9035, 0 }, kind = "npc", name = "Apothecary" },
      },
      text = "Talk to the Apothecary to the south-east of the Kennel. He will use the cabbage, dog hair, and rotten tomato. (Chat 2-4)",
      trackerValue = 41,
    },
    {
      id = "s2245",
      text = "Use the sobriety potion on the beer for a sobriety potion in a beer glass.",
      trackerValue = 42,
    },
    {
      id = "s2246",
      highlights = {
        { id = 20826, coords = { 3733, 9033, 0 }, kind = "npc", name = "Dr Harlow" },
      },
      text = "Talk to Dr Harlow.",
      trackerValue = 43,
    },
    {
      id = "s2247",
      highlights = {
        { id = 20819, coords = { 3734, 9033, 0 }, kind = "npc", name = "Spirit of the Body" },
      },
      text = "Talk to the Spirit of the Body, and let them kill you (Chat 2-1-1)",
      trackerValue = 44,
    },
    {
      id = "s2248",
      highlights = {
        { coords = { 3749, 9067, 0 }, kind = "tile" },
        { coords = { 3749, 9066, 0 }, kind = "tile" },
        { coords = { 3750, 9066, 0 }, kind = "tile" },
        { coords = { 3750, 9067, 0 }, kind = "tile" },
      },
      text = "Fill vial with blood at blood fountain at the front of the castle or north-west of eastern bank.",
      trackerValue = 45,
    },
    {
      id = "s2249",
      highlights = {
        { coords = { 3753, 9102, 0 }, kind = "tile" },
      },
      text = "Search the southern bookcase of the house south of Sir Prysin.",
      trackerValue = 46,
    },
    {
      id = "s2250",
      highlights = {
        { id = 25668, coords = { 3752, 9102, 0 }, kind = "npc", name = "Animated book" },
      },
      text = "Kill the animated book.",
      trackerValue = 47,
    },
    {
      id = "s2251",
      highlights = {
        { id = 20821, coords = { 3752, 9102, 0 }, kind = "npc", name = "Spirit of the Mind" },
      },
      text = "Talk to Spirit of the Mind. (Chat 4-3-4-4-4)",
      trackerValue = 48,
    },
    {
      id = "s19374",
      highlights = {
        { coords = { 3761, 9108, 0 }, kind = "tile" },
      },
      text = "Climb down the trapdoor in the church.",
      trackerValue = 49,
    },
    {
      id = "s19375",
      highlights = {
        { coords = { 3551, 9055, 0 }, kind = "tile" },
      },
      text = "Take Silverlight from the altar.",
      trackerValue = 50,
    },
    {
      id = "s19376",
      highlights = {
        { coords = { 3772, 9036, 0 }, kind = "tile" },
      },
      text = "Pick a black mushroom by Evil Dave in south-east New Varrock.",
      trackerValue = 51,
    },
    {
      id = "s19377",
      text = "Use the mushroom on your Silverlight for a dyed version.",
      trackerValue = 52,
    },
    {
      id = "s19378",
      highlights = {
        { id = 50000, coords = { 3773, 9039, 0 }, kind = "npc", name = "Evil Dave (New Varrock)" },
      },
      info = {
        "You can use cosmetic override (Cultist outfit) if bought, or saved outfit.",
        "The Darklight and the dyed Silverlight override do not work with Silverlight equipped.",
      },
      text = "Equip the robes and dyed Silverlight, then talk to Evil Dave (located South-East of New Varrock)",
      trackerValue = 53,
    },
    {
      id = "s19379",
      highlights = {
        { coords = { 3774, 9039, 0 }, kind = "tile" },
        { coords = { 3774, 9038, 0 }, kind = "tile" },
        { coords = { 3774, 9037, 0 }, kind = "tile" },
      },
      text = "Pass barrier.",
      trackerValue = 54,
    },
    {
      id = "s19380",
      highlights = {
        { id = 27455, coords = { 3784, 9029, 0 }, kind = "npc", name = "Delrith" },
      },
      text = "Talk to Delrith.",
      trackerValue = 55,
    },
    {
      id = "s19381",
      highlights = {
        { id = 27455, coords = { 3784, 9029, 0 }, kind = "npc", name = "Delrith" },
      },
      text = "Talk to Delrith again and skip the fight",
      trackerValue = 56,
    },
    {
      id = "s19382",
      highlights = {
        { id = 50000, coords = { 3713, 9056, 0 }, kind = "npc", name = "Aris (New Varrock)" },
      },
      text = "Return to Aris.",
      trackerValue = 57,
    },
    { id = "s19383", text = "Subquest replayed!", trackerValue = 58 },
  },
  spec = "1.0",
}
