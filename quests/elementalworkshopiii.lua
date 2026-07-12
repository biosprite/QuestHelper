return {
  id = "elementalworkshopiii",
  title = "Elemental Workshop III",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Defence", level = 33, text = "33 Defence" },
      { skill = "Smithing", level = 33, text = "33 Smithing" }
    },
    quests = {
      { title = "Elemental Workshop II" },
      { title = "Elemental Workshop I" }
    }
  },
  itemsRequired = {
    {
      name = "12 pieces of coal (can be mined west of Seers' Village, at the coal trucks; these cannot be noted or in an ore box)"
    },
    { id = 2892, name = "3 elemental ores (can be obtained during the quest)" },
    { id = 1761,
      name = "Soft clay (you can mine clay in the mine in the north-western room and use it on the sink in the northern room to soften it, or automatically mine one by wearing a bracelet of clay)"
    }
  },
  recommended = {
    items = {
      {
        name = "Defence potions, super defence potions or restore potions, if your Defence is under 66"
      },
      { name = "Excalibur can be used to restore eight Defence levels" }
    }
  },
  enemies = {
    { name = "3 Earth elementals (level 44)" }
  },
  rewards = {
    other = { "Book of knowledge granting 4,250 Defence XP and 3,250 Smithing XP (2 Defence charges, 2 Smithing charges)", "2,000 Smithing XP", "Ability to make and equip elemental body equipment", "An elemental body", "50 coal" }
  },
  steps = {
    {
      id = "s2643",
      text = "Search the north-east bookcase in the Seers' Village church. (Chat OK)",
      trackerValue = 0
    },
    { id = "s2644", text = "Read the ragged book.", trackerValue = 1 },
    {
      id = "s2645",
      text = "Use soft clay on the book to get the key mould. If you do not have soft clay, you can mine some from the clay rocks in the western mine of the workshop then use it on the sink in the northern room.",
      trackerValue = 2
    },
    {
      id = "s2646",
      text = "Enter the Elemental Workshop and go into the mine to the west. Mine 3 elemental rocks, killing the earth elementals that appear, then pick up the 3 elemental ores that they drop. Simply killing the earth elementals wandering around the mine will not yield the ore.",
      trackerValue = 3
    },
    {
      id = "s2647",
      text = "In the fire elemental room (south), use the elemental ore on the furnace to create 3 elemental bars. 4 coal is required per bar.",
      trackerValue = 4
    },
    {
      id = "s2648",
      text = "Use 1 elemental bar on the furnace again to make a ragged elemental key.",
      trackerValue = 5
    },
    {
      id = "s2649",
      text = "Climb down the hatch in the centre of the middle room.",
      trackerValue = 6
    },
    {
      id = "s2650",
      text = "Prime the remaining two elemental bars (see primed bar on how to do this) using the jig cart, but don't infuse them with the Mind machine.",
      trackerValue = 7
    },
    { id = "s2651", text = "Go down the northwest stairwell.", trackerValue = 8 },
    {
      id = "s2652",
      text = "In the middle of the hallway, open the 'Body door' on the western wall with the ragged elemental key Look at your minimap for higher resolution players. Head down the stairs.",
      trackerValue = 9
    },
    {
      id = "s2653",
      text = "Label the levers as follows and use the interface to move them. The levers on the north and south are the same, and the levers east and west are the same so feel free to use the closest lever to your current orientation.",
      trackerValue = 10
    },
    {
      id = "s2654",
      text = "The \"Reset\" and \"Undo\" levers can be found on the west wall (when the camera is not locked into the fixed overhead view; otherwise, they're to the north) or use your minimap",
      trackerValue = 11
    },
    { id = "s2655", text = "Pull the levers in the following order: C, 2, F, 6", trackerValue = 12 },
    { id = "s2656", text = "C, 2, F, 6", trackerValue = 13 },
    { id = "s2657", text = "C, 2, E, 5", trackerValue = 14 },
    { id = "s2658", text = "B, 3, F, 2", trackerValue = 15 },
    { id = "s2659", text = "B, 3, F, 2", trackerValue = 16 },
    { id = "s2660", text = "E, 4, F, 3", trackerValue = 17 },
    { id = "s2661", text = "A cutscene will play, pull the reset lever.", trackerValue = 18 },
    { id = "s2662", text = "Pull the levers in the following order:", trackerValue = 19 },
    { id = "s2663", text = "5, A, 6, F", trackerValue = 20 },
    { id = "s2664", text = "5, A, 6, F", trackerValue = 21 },
    { id = "s2665", text = "5, B, 6, F", trackerValue = 22 },
    { id = "s2666", text = "5, C, 6, F", trackerValue = 23 },
    { id = "s2667", text = "5, D, 6, F", trackerValue = 24 },
    { id = "s2668", text = "5, E, 6, F", trackerValue = 25 },
    { id = "s2669", text = "5, E, 3, F", trackerValue = 26 },
    { id = "s2670", text = "4, E", trackerValue = 27 },
    { id = "s2671", text = "No cutscene will play. Pull the reset lever.", trackerValue = 28 },
    { id = "s2672", text = "Pull the levers in the following order:", trackerValue = 29 },
    { id = "s2673", text = "2, B, 6, A", trackerValue = 30 },
    { id = "s2674", text = "5, B, 6, C", trackerValue = 31 },
    { id = "s2675", text = "5, B, 2, C", trackerValue = 32 },
    { id = "s2676", text = "5, B, 3, E", trackerValue = 33 },
    { id = "s2677", text = "6, F, 5, B", trackerValue = 34 },
    { id = "s2678", text = "3, C, 6, F", trackerValue = 35 },
    { id = "s2679", text = "2, C, 6, E", trackerValue = 36 },
    { id = "s2680", text = "3, B, 5, E", trackerValue = 37 },
    { id = "s2681", text = "6, F, 4, E", trackerValue = 38 },
    { id = "s2682", text = "6, F, 4, E", trackerValue = 39 },
    { id = "s2683", text = "5", trackerValue = 40 },
    { id = "s2684", text = "A cutscene will play, pull the reset lever.", trackerValue = 41 },
    { id = "s2685", text = "Pull the levers in the following order:", trackerValue = 42 },
    { id = "s2686", text = "2, C, 3, B", trackerValue = 43 },
    { id = "s2687", text = "2, A, 3, E", trackerValue = 44 },
    { id = "s2688", text = "2, B, 3, F", trackerValue = 45 },
    { id = "s2689", text = "2, C, 3, F", trackerValue = 46 },
    { id = "s2690", text = "2, C, 5, F", trackerValue = 47 },
    { id = "s2691", text = "2, E", trackerValue = 48 },
    {
      id = "s2692",
      text = "A message appears: \"you hear a crunching of gears\". Pull the reset lever.",
      trackerValue = 49
    },
    { id = "s2693", text = "Pull the levers in the following order:", trackerValue = 50 },
    { id = "s2694", text = "B, 2, A, 3", trackerValue = 51 },
    { id = "s2695", text = "B, 2, F, 6", trackerValue = 52 },
    { id = "s2696", text = "B, 2, D, 3", trackerValue = 53 },
    { id = "s2697", text = "F, 6, C, 5", trackerValue = 54 },
    { id = "s2698", text = "D, 6, F, 5", trackerValue = 55 },
    { id = "s2699", text = "C, 6, F, 2", trackerValue = 56 },
    { id = "s2700", text = "E, 5, F, 2", trackerValue = 57 },
    { id = "s2701", text = "E, 5, D, 6", trackerValue = 58 },
    { id = "s2702", text = "F, 4, E, 6", trackerValue = 59 },
    {
      id = "s2703",
      text = "Many of the gears start moving and the machine makes a noise. Pull the reset lever. A message will pop up saying \"Nothing interesting happens; perhaps if it were powered first.\"",
      trackerValue = 60
    },
    { id = "s2704", text = "Pull the levers in the following order:", trackerValue = 61 },
    { id = "s2705", text = "4, E, 6, F", trackerValue = 62 },
    { id = "s2706", text = "4, E, 6, A", trackerValue = 63 },
    { id = "s2707", text = "5, B, 6, E", trackerValue = 64 },
    { id = "s2708", text = "5, A, 6, F", trackerValue = 65 },
    { id = "s2709", text = "5, B, 2, A", trackerValue = 66 },
    { id = "s2710", text = "3, B, 4, C", trackerValue = 67 },
    { id = "s2711", text = "2, B, 6, E", trackerValue = 68 },
    { id = "s2712", text = "5, C, 2, D", trackerValue = 69 },
    { id = "s2713", text = "3, E, 5, C", trackerValue = 70 },
    { id = "s2714", text = "3, F, 6", trackerValue = 71 },
    {
      id = "s2715",
      text = "Many of the gears start rotating and the central column stats rotating. Do NOT pull the reset lever.",
      trackerValue = 72
    },
    {
      id = "s2716",
      text = "If your puzzle looks exactly like this, pull the levers in the following order:",
      trackerValue = 73
    },
    { id = "s2717", text = "B 4 C 3", trackerValue = 74 },
    {
      id = "s2718",
      text = "If your puzzle is this, but with the left and right sides reversed, pull the levers in the following order:",
      trackerValue = 75
    },
    { id = "s2719", text = "B 4 C 5", trackerValue = 76 },
    {
      id = "s2720",
      text = "A message appears: \"As the machine raises, you hear a whirring noise from the level above\". Do NOT pull the reset lever.",
      trackerValue = 77
    },
    {
      id = "s2721",
      text = "Go upstairs (click the metallic stairs on the bottom-left or bottom-right of the screen), and make a body bar.",
      trackerValue = 78
    },
    { id = "s2722", text = "Put a primed bar in the slot next to the door.", trackerValue = 79 },
    { id = "s2723", text = "Enter the room and flip the lever.", trackerValue = 80 },
    { id = "s2724", text = "Push the button.", trackerValue = 81 },
    { id = "s2725", text = "Flip the lever.", trackerValue = 82 },
    { id = "s2726", text = "Retrieve the body bar from the slot.", trackerValue = 83 },
    { id = "s2727", text = "Go downstairs.", trackerValue = 84 },
    {
      id = "s2728",
      text = "The order of blocks that allow for 2, 4, B, C, 3 to work",
      trackerValue = 85
    },
    { id = "s2729", text = "Pull the levers in the following order:", trackerValue = 86 },
    { id = "s2730", text = "2 (The tower drops)", trackerValue = 87 },
    { id = "s2731", text = "4, B (The tower spins)", trackerValue = 88 },
    { id = "s2732", text = "C, 3 (The tower rises)", trackerValue = 89 },
    { id = "s2733", text = "or Inverse position", trackerValue = 90 },
    { id = "s2734", text = "4, 3 (The tower drops)", trackerValue = 91 },
    { id = "s2735", text = "4, B (The tower spins)", trackerValue = 92 },
    { id = "s2736", text = "C, 3 (The tower rises)", trackerValue = 93 },
    { id = "s2737", text = "Go upstairs and make a second body bar.", trackerValue = 94 },
    { id = "s2738", text = "Put a primed bar in the slot next to the door.", trackerValue = 95 },
    { id = "s2739", text = "Enter the room and flip the lever.", trackerValue = 96 },
    { id = "s2740", text = "Push the button.", trackerValue = 97 },
    { id = "s2741", text = "Flip the lever.", trackerValue = 98 },
    { id = "s2742", text = "Retrieve the body bar from the slot.", trackerValue = 99 },
    {
      id = "s2743",
      text = "Use a workbench on the first-level basement (the level with water, air, and fire elementals where you can obtain elemental ore) to create a body body. The ragged book must be in your inventory.",
      trackerValue = 100
    },
    { id = "s2744", text = "Quest complete!", trackerValue = 101 }
  },
  spec = "1.0"
}
