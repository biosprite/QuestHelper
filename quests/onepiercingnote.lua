return {
  id = "onepiercingnote",
  title = "One Piercing Note",
  members = false,
  questPoints = 2,
  itemsRequired = {
    { id = 1965, name = "Cabbage (obtainable during the quest)" },
  },
  recommended = {
    items = {
      { name = "At least 11 empty inventory slots" },
      {
        name = "A form of quick transportation to Al Kharid (e.g., ring of duelling, amulet of glory, Lodestone Network, broomstick)",
      },
      { name = "Read Holy Cithara and Illuminated god books for extra rewards (optional)" },
    },
  },
  rewards = {
    other = {
      "250 Prayer XP lamp",
      "Citharede robes",
      "Troubadour Dance emote",
      "Ability to make illuminated god books (with 60 Prayer and 60 Crafting)",
    },
  },
  steps = {
    {
      id = "s5945",
      dialog = { "Yes! I've come to answer your prayers!", "Yes, I'll help you.", "Accept Quest" },
      highlights = {
        { id = 17939, coords = { 3399, 3164, 0 }, kind = "npc", name = "Sister Catherina" },
      },
      text = "Talk to Sister Catherina east of Al Kharid (lodestone: Al Kharid) and the desert strykewyrms. (Chat 1-2-OK)",
      trackerValue = 0,
    },
    {
      id = "s5946",
      dialog = { "What can I do to help?", "Of course." },
      highlights = {
        { id = 17966, coords = { 3423, 3178, 0 }, kind = "npc", name = "Abbess Benita" },
      },
      text = "Talk to Abbess Benita in the abbey, in the centre room north of the fountain. (Chat 2-1)",
      trackerValue = 1,
    },
    {
      id = "s5947",
      highlights = {
        { coords = { 3439, 3153, 0 }, kind = "tile" },
      },
      text = "Enter the westernmost cell in the south-east corner of the Abbey.",
      trackerValue = 2,
    },
    {
      id = "s5948",
      highlights = {
        { coords = { 3438, 3150, 0 }, kind = "tile" },
        { coords = { 3438, 3149, 0 }, kind = "tile" },
        { coords = { 3439, 3148, 0 }, kind = "tile" },
      },
      text = "Inspect the bed and window.",
      trackerValue = 3,
    },
    {
      id = "s5949",
      highlights = {
        { coords = { 3414, 3177, 0 }, kind = "tile" },
        { coords = { 3415, 3177, 0 }, kind = "tile" },
      },
      text = "Go back northwest to the room west of Abbess Benita's office and inspect the beds in there for another cloth fragment.",
      trackerValue = 4,
    },
    {
      id = "s5950",
      highlights = {
        { coords = { 3416, 3150, 0 }, kind = "tile" },
        { coords = { 3416, 3149, 0 }, kind = "tile" },
      },
      info = { "The body is covered up in the bed in the southwesternmost room" },
      text = "Run directly south and inspect the body.",
      trackerValue = 5,
    },
    {
      id = "s5951",
      dialog = {
        "What were you singing about?",
        "You were singing about Sister Anna, weren't you?",
        "Where were you between Vespers and Compline yesterday?",
        "I can't tell you, sorry.",
      },
      highlights = {
        { id = 17950, coords = { 3399, 3149, 0 }, kind = "npc", name = "Valerio" },
      },
      text = "Talk to Valerio - Musician outside the abbey *(3 clues)*. (Chat 1-1-2-2)",
      trackerValue = 6,
    },
    {
      id = "s5952",
      dialog = { "Where were you between Vespers and Compline yesterday?", "What did you think of Sister Anna?", "Goodbye." },
      highlights = {
        { id = 14666, coords = { 3428, 3176, 0 }, kind = "npc", name = "Sister Elena" },
      },
      text = "Talk to Sister Elena, north of the cabbages, in the kitchen *(3 clues)*. (Chat 2-2-4)",
      trackerValue = 7,
    },
    {
      id = "s5953",
      dialog = {
        "What are you rehearsing?",
        "No - could you tell me?",
        "Go on.",
        "Back to my other questions...",
        "Where were you between Vespers and Compline yesterday?",
        "Goodbye.",
      },
      highlights = {
        { id = 17961, coords = { 3443, 3167, 0 }, kind = "npc", name = "Sister Cecilia" },
      },
      text = "Talk to Sister Cecilia, in the east-central room, the chapel *(3 clues)*. (Chat 1-1-2-3-2-4)",
      trackerValue = 8,
    },
    {
      id = "s5954",
      dialog = {
        "Where were you between Vespers and Compline yesterday?",
        "I'd like that.",
        "What did you think of Sister Anna?",
        "What other applicant?",
        "I can't tell you, sorry.",
        "Goodbye.",
      },
      highlights = {
        { id = 17939, coords = { 3447, 3159, 0 }, kind = "npc", name = "Sister Catherina" },
      },
      text = "Talk to Sister Catherina, in the chapel *(2 clues)*. (Chat 1-1-1-1-2-3)",
      trackerValue = 9,
    },
    {
      id = "s5955",
      highlights = {
        { id = 17951, coords = { 3445, 3176, 2 }, kind = "npc", name = "Sister Debora" },
      },
      text = "Talk to Feet (known as Sister Debora), on the 3rd floor^(US) of the clock tower on the northeast side, sticking out under the clock mechanism.",
      trackerValue = 10,
    },
    {
      id = "s5956",
      dialog = {
        "Where were you between Vespers and Compline yesterday?",
        "Tell me about the troubadour outside.",
        "What did you think of Sister Anna?",
        "Goodbye.",
      },
      highlights = {
        { id = 17951, coords = { 3445, 3176, 2 }, kind = "npc", name = "Sister Debora" },
        { coords = { 3445, 3174, 2 }, kind = "tile" },
      },
      text = "Operate the clock mechanism to show 12 o'clock. Afterwards, talk to her again *(2 clues)*. (Chat 1-2-2-3)",
      trackerValue = 11,
    },
    {
      id = "s5957",
      dialog = { "I've finished investigating for now.", "Any option" },
      highlights = {
        { id = 17966, coords = { 3423, 3178, 0 }, kind = "npc", name = "Abbess Benita" },
      },
      text = "Return to Abbess Benita, select any suspect. (Chat 1-~)",
      trackerValue = 12,
    },
    {
      id = "s5958",
      highlights = {
        { coords = { 3451, 3173, 0 }, kind = "tile" },
        { coords = { 3452, 3173, 0 }, kind = "tile" },
      },
      text = "Climb down the stairs to the cellar in the room north-east of the chapel.",
      trackerValue = 13,
    },
    {
      id = "s5959",
      highlights = {
        { coords = { 3489, 9571, 0 }, kind = "tile" },
        { coords = { 3490, 9570, 0 }, kind = "tile" },
      },
      text = "Investigate the bloodstains (1 clue) and body (5 clues).",
      trackerValue = 14,
    },
    {
      id = "s5960",
      highlights = {
        { coords = { 3487, 9565, 0 }, kind = "tile" },
      },
      text = "Search the robe cabinet south of Sister Elena's body. *(1 clue)*",
      trackerValue = 15,
    },
    {
      id = "s5961",
      dialog = { "I need the key to Sister Elena's cell." },
      highlights = {
        { id = 17966, coords = { 3423, 3178, 0 }, kind = "npc", name = "Abbess Benita" },
      },
      text = "Return to Abbess Benita for a cell key. (Chat 2)",
      trackerValue = 16,
    },
    {
      id = "s5962",
      highlights = {
        { coords = { 3427, 3178, 0 }, kind = "tile" },
      },
      info = { "It's the singular sack, not the plural *sacks*" },
      text = "Search the sack in the kitchen adjacent, east of Abbess Benita.",
      trackerValue = 17,
    },
    {
      id = "s5963",
      highlights = {
        { coords = { 3445, 3153, 0 }, kind = "tile" },
        { coords = { 3446, 3149, 0 }, kind = "tile" },
        { coords = { 3446, 3150, 0 }, kind = "tile" },
      },
      text = "In the southeast corner of the building, enter the second cell from the east and inspect the bed.",
      trackerValue = 18,
    },
    {
      id = "s5964",
      dialog = { "Were you having an affair with Sister Elena?", "Sister Elena is dead.", "Any option" },
      highlights = {
        { id = 17950, coords = { 3399, 3149, 0 }, kind = "npc", name = "Valerio" },
      },
      text = "Read the letters, talk to Valerio about Sister Elena's death *(1 clue)*. (Chat 1-2-~)",
      trackerValue = 19,
    },
    {
      id = "s5965",
      dialog = { "Can you tell me exactly what happened?" },
      highlights = {
        { id = 17961, coords = { 3443, 3158, 0 }, kind = "npc", name = "Sister Cecilia" },
      },
      text = "Talk to Sister Cecilia in the chapel for a clue. (Chat 2)",
      trackerValue = 20,
    },
    {
      id = "s5966",
      dialog = { "I've finished investigating for now.", "Any option" },
      highlights = {
        { id = 17966, coords = { 3423, 3178, 0 }, kind = "npc", name = "Abbess Benita" },
      },
      text = "Return to Abbess Benita and blame anyone. (Chat 1-~)",
      trackerValue = 21,
    },
    {
      id = "s5967",
      dialog = { "Abbess Benita asked me to bring you back to the abbey.", "No. You should get back into the abbey." },
      highlights = {
        { id = 17939, coords = { 3398, 3152, 0 }, kind = "npc", name = "Sister Catherina" },
      },
      text = "Talk to Sister Catherina, who is now dancing outside near Valerio. (Chat 1-3)",
      trackerValue = 22,
    },
    {
      id = "s5968",
      dialog = { "Abbess Benita asked me to bring you back to the abbey." },
      highlights = {
        { id = 17939, coords = { 3398, 3152, 0 }, kind = "npc", name = "Sister Catherina" },
      },
      info = { "You can skip this cutscene." },
      text = "Talk to Sister Catherina again. A cutscene begins. (Chat 1)",
      trackerValue = 23,
    },
    {
      id = "s5969",
      highlights = {
        { coords = { 3414, 3160, 1 }, kind = "tile" },
        { coords = { 3414, 3158, 1 }, kind = "tile" },
      },
      info = { "You do not need to do this step if you skipped the cutscene, as you'll already be outside the Abbey" },
      text = "Climb the nearby ladder (immediately south of the closed gate), operate the winch, then climb back down.",
      trackerValue = 24,
    },
    {
      id = "s5970",
      highlights = {
        { id = 17950, coords = { 3409, 3165, 0 }, kind = "npc", name = "Valerio" },
      },
      text = "Talk to Valerio near the dead body.",
      trackerValue = 25,
    },
    {
      id = "s5971",
      dialog = {
        "(More...)",
        "(More...)",
        "I don't know who did it.",
        "We should lay a trap.",
        "A new victim.",
        "They were all associated with Valerio.",
      },
      highlights = {
        { id = 17966, coords = { 3423, 3178, 0 }, kind = "npc", name = "Abbess Benita" },
      },
      text = "Talk to Abbess Benita. (Chat 4-4-4-3-4-2)",
      trackerValue = 26,
    },
    {
      id = "s5972",
      highlights = {
        { coords = { 3430, 3166, 0 }, kind = "tile" },
        { coords = { 3429, 3165, 0 }, kind = "tile" },
        { coords = { 3430, 3164, 0 }, kind = "tile" },
        { coords = { 3431, 3165, 0 }, kind = "tile" },
        { coords = { 3432, 3166, 0 }, kind = "tile" },
        { coords = { 3432, 3164, 0 }, kind = "tile" },
        { coords = { 3431, 3163, 0 }, kind = "tile" },
        { coords = { 3430, 3162, 0 }, kind = "tile" },
        { coords = { 3429, 3161, 0 }, kind = "tile" },
        { coords = { 3429, 3163, 0 }, kind = "tile" },
        { coords = { 3431, 3161, 0 }, kind = "tile" },
        { coords = { 3432, 3162, 0 }, kind = "tile" },
        { coords = { 3451, 3173, 0 }, kind = "tile" },
        { coords = { 3452, 3173, 0 }, kind = "tile" },
      },
      text = "Pick a cabbage and climb down the stairs to the cellar in the room northeast of the chapel.",
      trackerValue = 27,
    },
    {
      id = "s5973",
      highlights = {
        { coords = { 3495, 9568, 0 }, kind = "tile" },
      },
      info = { "Try not to eat the cabbage." },
      text = "*Click* move on the candelabrum near the eastern wall in the centre of the room north of the Reliquary, then use a cabbage on it.",
      trackerValue = 28,
    },
    {
      id = "s5974",
      highlights = {
        { coords = { 3487, 9565, 0 }, kind = "tile" },
      },
      text = "Search the robe cabinet, then use the robes on the cabbage-on-candelabrum.",
      trackerValue = 29,
    },
    {
      id = "s5975",
      dialog = { "Hide in the robe cabinet and wait." },
      highlights = {
        { coords = { 3487, 9565, 0 }, kind = "tile" },
      },
      info = { "You may skip the cutscene." },
      text = "Hide-in the cabinet . (Chat 1)",
      trackerValue = 30,
    },
    {
      id = "s5976",
      highlights = {
        { id = 17957, coords = { 3491, 9565, 0 }, kind = "npc", name = "The Killer" },
      },
      text = "Knock out the killer, then chase after them around the abbey.",
      trackerValue = 31,
    },
    {
      id = "s5977",
      dialog = { "Any option", "Any option", "Enough talk!" },
      text = "Talk to the killer at the top of the clocktower. (Chat ~-~-4)",
      trackerValue = 32,
    },
    {
      id = "s5978",
      info = { "You will get sent all the way down." },
      text = "Climb down the stairs.",
      trackerValue = 33,
    },
    {
      id = "s5979",
      highlights = {
        { coords = { 3445, 3174, 2 }, kind = "tile" },
      },
      text = "Climb up the stairs twice and operate the clock mechanism so that the minute hand points to 12.",
      trackerValue = 34,
    },
    {
      id = "s5980",
      dialog = { "Listen - is that the bell ringing?" },
      text = "Climb up the stairs and talk to the killer about the bell. (Chat 4)",
      trackerValue = 35,
    },
    {
      id = "s5981",
      dialog = { "What should we do with Sister Anna?" },
      highlights = {
        { id = 17951, coords = { 3449, 3178, 3 }, kind = "npc", name = "Sister Debora" },
      },
      text = "Talk to Sister Debora, she'll leave. (Chat 3)",
      trackerValue = 36,
    },
    {
      id = "s5982",
      dialog = { "Any option" },
      highlights = {
        { id = 17952, coords = { 3449, 3179, 3 }, kind = "npc", name = "Sister Anna" },
      },
      info = { "You may skip the cutscene." },
      text = "Talk to Sister Anna (the killer). (Chat ~)",
      trackerValue = 37,
    },
    {
      id = "s5983",
      dialog = { "Any option" },
      highlights = {
        { id = 17966, coords = { 3423, 3178, 0 }, kind = "npc", name = "Abbess Benita" },
      },
      text = "Talk to Abbess Benita. (Chat ~)",
      trackerValue = 38,
    },
    { id = "s16846", text = "Quest complete!", trackerValue = 39 },
  },
  spec = "1.0",
}
