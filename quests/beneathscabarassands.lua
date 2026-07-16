return {
  id = "beneathscabarassands",
  title = "Beneath Scabaras' Sands",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Slayer", level = 87, text = "87 Slayer" },
    },
    quests = {
      { title = "'Phite Club" },
      { title = "Ode of the Devourer" },
    },
  },
  itemsRequired = {
    { name = "Restored Zarosian Artefact" },
  },
  recommended = {
    items = {
      { id = 27096, name = "Desert Amulet 4" },
    },
  },
  enemies = {
    { name = "Multiple Profane Scabarites (Level 125)" },
    { name = "Grief (Level 146)" },
  },
  rewards = {
    other = {
      "Slayer XP lamp (yields 100,000 experience in Slayer; requires 87 Slayer)",
      "Archaeology XP lamp (yields 100,000 experience in Archaeology; requires 86 Archaeology)",
      "Combat XP lamp (yields 75,000 in the selected combat skill (Attack, Strength, Defence, Constitution, Ranged, Magic, or Necromancy); requires level 75 in the selected skill)",
      "Access to Scabaras' Temple of Isolation and the Elite Profane Scabarites within",
      "A primed keris and the ability to upgrade it to a consecrated keris, rewarding 40,000 Prayer experience when upgrading it. Talk to Scabaras again after the quest to receive it.",
    },
  },
  steps = {
    {
      id = "s567",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 13241, coords = { 2131, 6943, 0 }, kind = "npc", name = "Osman" },
      },
      text = "Talk to Pharaoh Osman in the throne room in Golden Palace in Menaphos. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s568",
      dialog = { "Talk about 'Beneath Scabaras' Sands'.", "[Any option]" },
      highlights = {
        { id = 15811, coords = { 3292, 3148, 0 }, kind = "npc", name = "Emir Ali Mirza" },
      },
      text = "Go to Al Kharid and talk to Emir Ali Mirza in the Al Kharid Palace. (Chat 1-~)",
      trackerValue = 1,
    },
    {
      id = "s569",
      dialog = { "Talk about 'Beneath Scabaras' Sands'." },
      highlights = {
        { id = 19387, coords = { 3310, 2730, 0 }, kind = "npc", name = "High Priest" },
      },
      text = "Go to Sophanem and talk to High Priest of Icthlarin. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s570",
      dialog = { "Talk about 'Beneath Scabaras' Sands'." },
      highlights = {
        { id = 3040, coords = { 3440, 2916, 0 }, kind = "npc", name = "Awusah the Mayor" },
      },
      text = "Go to Nardah and talk to Awusah the Mayor. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s571",
      dialog = { "Talk about 'Beneath Scabaras' Sands'." },
      highlights = {
        { id = 1870, coords = { 3362, 2971, 0 }, kind = "npc", name = "Hakeem the Mayor" },
      },
      text = "Go to Pollnivneach and talk to Hakeem the Mayor. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s572",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3164, 2729, 0 }, kind = "tile" },
      },
      text = "Return to the Golden Palace in Menaphos. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s573",
      highlights = {
        { coords = { 3173, 2735, 0 }, kind = "tile" },
        { coords = { 3176, 2718, 0 }, kind = "tile" },
        { coords = { 3185, 2736, 0 }, kind = "tile" },
        { coords = { 3196, 2706, 0 }, kind = "tile" },
        { coords = { 3197, 2736, 0 }, kind = "tile" },
        { coords = { 3196, 2731, 0 }, kind = "tile" },
        { coords = { 3192, 2719, 0 }, kind = "tile" },
        { coords = { 3176, 2707, 0 }, kind = "tile" },
      },
      text = "Kill the 4 Profane Scabarites and Burst the 4 Corrupted Scarabs nearby.",
      trackerValue = 6,
    },
    {
      id = "s574",
      highlights = {
        { coords = { 3220, 2723, 0 }, kind = "tile" },
        { coords = { 3223, 2741, 0 }, kind = "tile" },
        { coords = { 3230, 2741, 0 }, kind = "tile" },
        { coords = { 3231, 2723, 0 }, kind = "tile" },
        { coords = { 3219, 2736, 0 }, kind = "tile" },
        { coords = { 3222, 2721, 0 }, kind = "tile" },
        { coords = { 3235, 2739, 0 }, kind = "tile" },
        { coords = { 3235, 2729, 0 }, kind = "tile" },
      },
      text = "Head down the steps near the lodestone and kill the 4 Profane Scabarites and burst the 4 Corrupted Scarabs.",
      trackerValue = 7,
    },
    {
      id = "s575",
      highlights = {
        { id = 24490, coords = { 3171, 2729, 0 }, kind = "npc", name = "Commander Akhomet (Imperial)" },
      },
      text = "Head back up to the palace and talk to Commander Akhomet.",
      trackerValue = 8,
    },
    {
      id = "s576",
      highlights = {
        { id = 13241, coords = { 2131, 6943, 0 }, kind = "npc", name = "Osman" },
      },
      text = "Enter the Golden Palace and talk to Pharaoh Osman.",
      trackerValue = 9,
    },
    {
      id = "s577",
      dialog = { "Beneath Scabaras' Sands" },
      highlights = {
        { coords = { 3171, 2710, 0 }, kind = "tile" },
        { coords = { 3171, 2709, 0 }, kind = "tile" },
      },
      text = "Head to the Grand Library of Menaphos (Chat 1).",
      trackerValue = 10,
    },
    {
      id = "s578",
      highlights = {
        { id = 24635, coords = { 2104, 6752, 0 }, kind = "npc", name = "Kohnen the librarian" },
      },
      text = "Talk to Kohnen the librarian, then the Talk to Kohnen's assistant. You do not need to follow the assistant, you can just run ahead to Leela who is in the south west corner. (down two levels, yellow dot on minimap)",
      trackerValue = 11,
    },
    {
      id = "s579",
      highlights = {
        { id = 13172, coords = { 2064, 6737, 0 }, kind = "npc", name = "Leela" },
        { coords = { 2061, 6744, 0 }, kind = "tile" },
        { coords = { 2061, 6740, 0 }, kind = "tile" },
        { coords = { 2065, 6735, 0 }, kind = "tile" },
        { coords = { 2062, 6735, 0 }, kind = "tile" },
      },
      text = "Talk to Leela then search the nearby bookcases until you obtain The Shiny Scarab, the location can be different for each player. Once Found talk to Leela again.",
      trackerValue = 12,
    },
    {
      id = "s580",
      dialog = { "Head directly to the Pharaoh Queen." },
      highlights = {
        { coords = { 3491, 3025, 0 }, kind = "tile" },
        { coords = { 3491, 3026, 0 }, kind = "tile" },
      },
      text = "Head into the pyramid south of the Ruins of Uzer (Chat 1)",
      trackerValue = 13,
    },
    {
      id = "s581",
      highlights = {
        { id = 13167, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" },
      },
      text = "Talk to Senliten.",
      trackerValue = 14,
    },
    {
      id = "s582",
      highlights = {
        { id = 31712, coords = { 1490, 4816, 0 }, kind = "npc", name = "Leela" },
      },
      text = "*Right click* Return to Surface on Leela",
      trackerValue = 15,
    },
    {
      id = "s583",
      dialog = { "Yes" },
      highlights = {
        { id = 31578, coords = { 3482, 3090, 0 }, kind = "npc", name = "Lead Archaeologist Kerner" },
      },
      text = "Run North of the Pyramid. Talk to Lead Archaeologist Kerner in Uzer, twice with a restored Zarosian artifact to receive a Golden scarab (damaged). (Chat 1)",
      trackerValue = 16,
    },
    {
      id = "s584",
      highlights = {
        { coords = { 3469, 3081, 0 }, kind = "tile" },
      },
      text = "Gather Scorched sand from any of the nearby locations then use the screening tray. Repeat this until you have 2 Ancient rubies and 30 Kharidian gold.",
      trackerValue = 17,
    },
    {
      id = "s585",
      highlights = {
        { coords = { 3476, 3093, 0 }, kind = "tile" },
      },
      text = "Restore the Golden scarab on the Archaeologist's workbench nearby.",
      trackerValue = 18,
    },
    {
      id = "s586",
      dialog = { "Yes" },
      highlights = {
        { id = 13241, coords = { 2131, 6943, 0 }, kind = "npc", name = "Osman" },
      },
      text = "Head back to the Golden Palace (Chat 1) and talk to Pharaoh Osman.",
      trackerValue = 19,
    },
    {
      id = "s587",
      highlights = {
        { id = 13172, coords = { 3204, 2830, 0 }, kind = "npc", name = "Leela" },
      },
      text = "Talk to Leela just outside the northern gates of Menaphos then release the Golden Scarab.",
      trackerValue = 20,
    },
    {
      id = "s588",
      highlights = {
        {
          id = 31565,
          coords = { 3207, 2895, 0 },
          kind = "npc",
          name = "Golden Scarab ( Beneath Cursed Sands )",
        },
        {
          id = 31565,
          coords = { 3198, 2961, 0 },
          kind = "npc",
          name = "Golden Scarab ( Beneath Cursed Sands )",
        },
        {
          id = 31565,
          coords = { 3170, 2999, 0 },
          kind = "npc",
          name = "Golden Scarab ( Beneath Cursed Sands )",
        },
        {
          id = 31565,
          coords = { 3251, 3028, 0 },
          kind = "npc",
          name = "Golden Scarab ( Beneath Cursed Sands )",
        },
        {
          id = 31565,
          coords = { 3318, 2991, 0 },
          kind = "npc",
          name = "Golden Scarab ( Beneath Cursed Sands )",
        },
        {
          id = 31565,
          coords = { 3318, 3027, 0 },
          kind = "npc",
          name = "Golden Scarab ( Beneath Cursed Sands )",
        },
      },
      text = "Follow the path of the golden scarab, clicking on it at intermediate stops, until you reach the Scabarite Cavern.",
      trackerValue = 21,
    },
    {
      id = "s589",
      dialog = { "Yes" },
      highlights = {
        { coords = { 3315, 2992, 0 }, kind = "tile" },
      },
      text = "Enter the cavern. (Chat 1)",
      trackerValue = 22,
    },
    {
      id = "s590",
      highlights = {
        {
          id = 31565,
          coords = { 3311, 7570, 0 },
          kind = "npc",
          name = "Golden Scarab ( Beneath Cursed Sands )",
        },
      },
      text = "Head south and click to follow the Golden Scarab.",
      trackerValue = 23,
    },
    {
      id = "s591",
      highlights = {
        { coords = { 3315, 7572, 0 }, kind = "tile" },
        { coords = { 3299, 7586, 0 }, kind = "tile" },
        { coords = { 3295, 7586, 0 }, kind = "tile" },
        { coords = { 3319, 7595, 0 }, kind = "tile" },
        { coords = { 3290, 7608, 0 }, kind = "tile" },
      },
      text = "Scavenge the Piles of debris in the cavern until you have 5 boat materials. If a Scarab appears it must be killed to obtain the materials.",
      trackerValue = 24,
    },
    {
      id = "s592",
      highlights = {
        { coords = { 3311, 7565, 0 }, kind = "tile" },
      },
      text = "Repair then travel on the boat.",
      trackerValue = 25,
    },
    {
      id = "s593",
      highlights = {
        { id = 31537, coords = { 3496, 7583, 0 }, kind = "npc", name = "Scabaras" },
      },
      text = "Head east and up the steps and talk to Scabaras.",
      trackerValue = 26,
    },
    {
      id = "s594",
      highlights = {
        {
          id = 31583,
          coords = { 3445, 7591, 0 },
          kind = "npc",
          name = "Fear ( Beneath Scabaras Sand )",
        },
      },
      info = {
        "Be careful pushing them up the left side as they can get stuck on the sides of the stairwell. If stuck, chase it back down, then chase it to the middle of the stairwell, then back up.",
      },
      text = "Go back down the steps to find a scarab named Fear. You need to interact with Fear to scare them up the steps to Scabaras. Make sure to guide them up the left side of the step as they will get stuck on the right.",
      trackerValue = 27,
    },
    {
      id = "s595",
      dialog = { "Amascut and Icthlarin are not ready.", "There has to be another way.", "What insight has Lady Elidinis provided?" },
      text = "Go through all options during the flashback (Chat 3-1-2)",
      trackerValue = 28,
    },
    {
      id = "s596",
      dialog = { "[Any option]" },
      text = "Following the cutscene, continue through the dialogue (Chat ~)",
      trackerValue = 29,
    },
    {
      id = "s597",
      highlights = {
        {
          id = 31584,
          coords = { 3446, 7572, 0 },
          kind = "npc",
          name = "Ego ( Beneath Scabaras Sands )",
        },
        { coords = { 3413, 7566, 0 }, kind = "tile" },
        { coords = { 3408, 7567, 0 }, kind = "tile" },
        { coords = { 3407, 7566, 0 }, kind = "tile" },
      },
      text = "Interact with Ego at the bottom of the steps. Then collect cavern dwellberries from near the boat. It's recommended to fill your inventory with berries.",
      trackerValue = 30,
    },
    {
      id = "s598",
      highlights = {
        {
          id = 31584,
          coords = { 3447, 7571, 0 },
          kind = "npc",
          name = "Ego ( Beneath Scabaras Sands )",
        },
        { coords = { 3413, 7566, 0 }, kind = "tile" },
        { coords = { 3414, 7565, 0 }, kind = "tile" },
        { coords = { 3408, 7567, 0 }, kind = "tile" },
        { coords = { 3407, 7566, 0 }, kind = "tile" },
        { coords = { 3452, 7571, 0 }, kind = "tile" },
        { coords = { 3454, 7575, 0 }, kind = "tile" },
        { coords = { 3454, 7580, 0 }, kind = "tile" },
        { coords = { 3459, 7580, 0 }, kind = "tile" },
        { coords = { 3464, 7580, 0 }, kind = "tile" },
        { coords = { 3469, 7575, 0 }, kind = "tile" },
        { coords = { 3474, 7571, 0 }, kind = "tile" },
        { coords = { 3477, 7576, 0 }, kind = "tile" },
        { coords = { 3477, 7581, 0 }, kind = "tile" },
        { coords = { 3481, 7583, 0 }, kind = "tile" },
        { coords = { 3486, 7583, 0 }, kind = "tile" },
      },
      text = "Drop the Dwellberries to lure Ego up the steps. *Ego can only be lured within 5 tiles.*",
      trackerValue = 31,
    },
    {
      id = "s599",
      dialog = { "That is unacceptable!", "Your father sought to protect you.", "You are right." },
      text = "Go through all options during the second flashback. (Chat 1-2-3)",
      trackerValue = 32,
    },
    {
      id = "s600",
      dialog = { "[Any option]" },
      highlights = {
        {
          id = 31585,
          coords = { 3476, 7596, 0 },
          kind = "npc",
          name = "Melancholy ( Beneath Scabaras Sand)",
        },
      },
      text = "Once again head back down the steps to find a scarab named Melancholy. This time interact to use chat options to motivate the scarab to move up the steps. Go through all 4 options until it moves.",
      trackerValue = 33,
    },
    {
      id = "s13030",
      highlights = {
        {
          id = 31597,
          coords = { 3462, 7570, 0 },
          kind = "npc",
          name = "Grief ( Beneath Scabaras Sand)",
        },
      },
      text = "After the third flashback, head down the steps to find Grief.",
      trackerValue = 34,
    },
    {
      id = "s13031",
      text = "Keep stamping out Grief until it transforms into into a level 146 enemy that must be defeated.",
      trackerValue = 35,
    },
    {
      id = "s13032",
      dialog = { "Ask about Amascut's plan.", "Continue Quest." },
      highlights = {
        { id = 31537, coords = { 3496, 7583, 0 }, kind = "npc", name = "Scabaras" },
      },
      text = "Talk to Scabaras. (Chat 1-5)",
      trackerValue = 36,
    },
    { id = "s13059", text = "Quest complete!", trackerValue = 37 },
  },
  spec = "1.0",
}
