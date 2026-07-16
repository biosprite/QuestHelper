return {
  id = "missingpresumeddeath",
  title = "Missing, Presumed Death",
  members = false,
  questPoints = 2,
  recommended = {
    items = {
      { name = "Combat equipment" },
      {
        oneOf = { { id = 22332, name = "Wicked hood" }, { id = 39372, name = "Traveller's necklace" } },
        name = "Wicked hood or Draynor lodestone or Traveller's necklace",
      },
      {
        name = "Archaeology journal, Dig Site pendant, Fort Forinthry Teleport, or Earth Altar teleport using the Wicked Hood",
      },
      { name = "Bonesack(e) for teleports to the Odd Old Man" },
    },
  },
  enemies = {
    { name = "11 Wights, Wight rangers, and Wight footsoldiers" },
  },
  rewards = {
    other = {
      "1,500 combat XP lamp",
      "1,000 Agility XP lamp",
      "500 Prayer XP lamp",
      "Book of the Underworld",
      "Mask of Light or Shadow cosmetic headgear",
      "Invitation box (teleports to Empyrean Citadel to obtain extra rewards)",
      "Access to two new death animations",
      "Access to 30,000 XP lamp (usable on any skill above level 75)",
      "Access to 50,000 Constitution XP lamp (usable above level 75)",
      "Access to 50,000 Thieving XP lamp (usable above level 75)",
      "Access to 30 untradeable Barrows amulets which can be used to skip Barrows brothers in the minigame",
    },
  },
  steps = {
    {
      id = "s4896",
      dialog = { "Any option", "Any option", "Accept Quest" },
      highlights = {
        { id = 22747, coords = { 3379, 3486, 0 }, kind = "npc", name = "Brother Samwell" },
      },
      text = "Speak to Brother Samwell (west of Paterdomus and east of Varrock (lodestone: Varrock)). (Chat ~-~-OK)",
      trackerValue = 0,
    },
    {
      id = "s4897",
      dialog = { "Investigate torso." },
      highlights = {
        { coords = { 3381, 3490, 0 }, kind = "tile" },
      },
      text = "Investigate northernmost slaughtered monk. (Chat 2)",
      trackerValue = 1,
    },
    {
      id = "s4898",
      highlights = {
        { coords = { 3385, 3487, 0 }, kind = "tile" },
        { coords = { 3385, 3488, 0 }, kind = "tile" },
        { coords = { 3386, 3488, 0 }, kind = "tile" },
        { coords = { 3386, 3487, 0 }, kind = "tile" },
      },
      text = "Investigate nearby plant (east of the chest).",
      trackerValue = 2,
    },
    {
      id = "s4899",
      highlights = {
        { coords = { 3376, 3476, 0 }, kind = "tile" },
      },
      text = "Investigate the tree with the arrow stuck in it (south).",
      trackerValue = 3,
    },
    {
      id = "s4900",
      dialog = { "I think I've found all the clues.", "Any option" },
      highlights = {
        { id = 22747, coords = { 3379, 3486, 0 }, kind = "npc", name = "Brother Samwell" },
      },
      text = "Talk to Brother Samwell. (Chat 2-~)",
      trackerValue = 4,
    },
    {
      id = "s4901",
      dialog = { "Ask about the slaughtered monks.", "Persuade him.", "Persuade him.", "Threaten him." },
      highlights = {
        { id = 9174, coords = { 3362, 3505, 0 }, kind = "npc", name = "Odd Old Man" },
      },
      text = "Up the limestone quarry, speak to Odd Old Man. (Chat 2-1-1-2)",
      trackerValue = 5,
    },
    {
      id = "s4902",
      dialog = { "He saw an elf heading east along the path.", "He saw a very tall, dark, hooded figure escaping.", "Any option" },
      highlights = {
        { id = 22747, coords = { 3379, 3486, 0 }, kind = "npc", name = "Brother Samwell" },
      },
      text = "Talk to Brother Samwell. (Chat 1-1-~)",
      trackerValue = 6,
    },
    {
      id = "s4903",
      dialog = { "Investigate arms.", "Listen to the trapped soul." },
      highlights = {
        { coords = { 3418, 3474, 0 }, kind = "tile" },
      },
      text = "Investigate the killed elf ranger (south-east of the Temple). (Chat 1-4)",
      trackerValue = 7,
    },
    {
      id = "s4904",
      highlights = {
        { coords = { 3401, 3472, 0 }, kind = "tile" },
        { coords = { 3401, 3471, 0 }, kind = "tile" },
        { coords = { 3402, 3471, 0 }, kind = "tile" },
        { coords = { 3402, 3472, 0 }, kind = "tile" },
      },
      text = "Investigate the plant west of her, near the middle pile of crystals next to the stairs.",
      trackerValue = 8,
    },
    {
      id = "s4905",
      highlights = {
        { coords = { 3414, 3465, 0 }, kind = "tile" },
      },
      text = "Investigate the clothing on the fence, to the south of the tree.",
      trackerValue = 9,
    },
    {
      id = "s4906",
      dialog = { "Ask about the murdered elf.", "Threaten him.", "Threaten him.", "Persuade him." },
      highlights = {
        { id = 5194, coords = { 3393, 3469, 0 }, kind = "npc", name = "Blaze Sharpeye" },
      },
      text = "Talk to Blaze Sharpeye by the beacon. (Chat 2-2-2-1)",
      trackerValue = 10,
    },
    {
      id = "s4907",
      dialog = { "I think I've found all the clues.", "Any option" },
      highlights = {
        { id = 22747, coords = { 3379, 3486, 0 }, kind = "npc", name = "Brother Samwell" },
      },
      text = "Return to Brother Samwell. (Chat 2-~)",
      trackerValue = 11,
    },
    {
      id = "s4908",
      dialog = {
        "I was told by Brother Samwell that you might be able to help us.",
        "Ask about the elves.",
        "Ask about Saradominist wizards.",
        "Any option",
        "Ask about teleportation.",
      },
      highlights = {
        { id = 21308, coords = { 3100, 3169, 0 }, kind = "npc", name = "Wizard Valina" },
      },
      text = "Go to the Wizards' Tower and speak to Wizard Valina inside the entry way on the lectern. (Chat 2-1-2-~-3)",
      trackerValue = 12,
    },
    {
      id = "s4909",
      dialog = { "Any option", "I think somebody else did this." },
      highlights = {
        { id = 22747, coords = { 3379, 3486, 0 }, kind = "npc", name = "Brother Samwell" },
      },
      text = "Return to Brother Samwell. (Chat ~-5)",
      trackerValue = 13,
    },
    {
      id = "s4910",
      dialog = {
        "Any option",
        "Someone killed these people.",
        "Why does this concern you?",
        "Is everyone who dies trapped now?",
        "Continue.",
        "I'm ready to help.",
      },
      highlights = {
        {
          id = 50000,
          coords = { 3377, 3484, 0 },
          kind = "npc",
          name = "Icthlarin (Missing, Presumed Death)",
        },
      },
      text = "Learn from Icthlarin about Death's disappearance. (Chat ~-2-1-1-4-1)",
      trackerValue = 14,
    },
    {
      id = "s4911",
      highlights = {
        { id = 22480, coords = { 3380, 3485, 0 }, kind = "npc", name = "Wight" },
      },
      text = "Defeat attacking wights.",
      trackerValue = 15,
    },
    {
      id = "s4912",
      dialog = { "Any option", "Any option" },
      highlights = {
        {
          id = 50000,
          coords = { 3377, 3484, 0 },
          kind = "npc",
          name = "Icthlarin (Missing, Presumed Death)",
        },
      },
      text = "Finish the conversation with Icthlarin. (Chat ~-~)",
      trackerValue = 16,
    },
    {
      id = "s4913",
      dialog = { "We must, Death needs our help." },
      highlights = {
        {
          id = 50000,
          coords = { 3377, 3484, 0 },
          kind = "npc",
          name = "Icthlarin (Missing, Presumed Death)",
        },
      },
      text = "While standing next to Icthlarin, open the invitation box. (Chat 1)",
      trackerValue = 17,
    },
    {
      id = "s4914",
      dialog = { "I want to continue to the citadel." },
      text = "Once in the citadel, talk to Icthlarin. A cutscene will play. (Chat 1)",
      trackerValue = 18,
    },
    {
      id = "s4915",
      text = "Enter the door to the west then north to the window to watch another cutscene.",
      trackerValue = 19,
    },
    { id = "s4916", text = "Walk out the south window.", trackerValue = 20 },
    { id = "s4917", text = "Jump the gap.", trackerValue = 21 },
    { id = "s4918", text = "Run across the planks.", trackerValue = 22 },
    { id = "s4919", text = "Drop down the rocks.", trackerValue = 23 },
    { id = "s4920", text = "Climb up the rockface.", trackerValue = 24 },
    { id = "s4921", text = "Walk in the western window.", trackerValue = 25 },
    { id = "s4922", text = "Climb through the obstacle to the north.", trackerValue = 26 },
    {
      id = "s4923",
      text = "Open the north door, then continue north into the next room.",
      trackerValue = 27,
    },
    {
      id = "s4924",
      text = "Pull all three levers in the room (on the west, south, and east walls) to create light.",
      trackerValue = 28,
    },
    {
      id = "s4925",
      text = "Lead all the wights that spawn (a group of 3, then 4) into the light to be able to damage them.",
      trackerValue = 29,
    },
    { id = "s4926", text = "View the east window for another cutscene.", trackerValue = 30 },
    {
      id = "s4927",
      text = "Open the door to the north, then continue east into the next room.",
      trackerValue = 31,
    },
    {
      id = "s4928",
      dialog = { "Stop wasting my time.", "What do I do?", "Any option" },
      text = "Use the viewing panel. Rotate the bottom-left machine once, the top-left one twice, the top-right three times and the bottom-right machine once. (Chat 3-2-~)",
      trackerValue = 32,
    },
    { id = "s4929", text = "View the south window for another cutscene.", trackerValue = 33 },
    {
      id = "s4930",
      text = "Open the door to the east, then continue south into the next room.",
      trackerValue = 34,
    },
    {
      id = "s4931",
      dialog = { "Get to the point.", "Any option", "How do I answer?" },
      text = "Talk to the statue of Death. (Chat 2-~-3)",
      trackerValue = 35,
    },
    {
      id = "s4932",
      dialog = { "Take sand.", "Yes, final answer." },
      text = "Open the east chest and take the sand (Chat 3), then place on the answer plinth. (Chat 1)",
      trackerValue = 36,
    },
    {
      id = "s4933",
      dialog = { "Take water.", "Yes, final answer." },
      text = "Open the middle chest and take the water (Chat 2), then place on the answer plinth. (Chat 1)",
      trackerValue = 37,
    },
    {
      id = "s4934",
      dialog = { "Take Shadow.", "Yes, final answer." },
      text = "Open the middle chest and take the shadow (Chat 2), then place on the answer plinth. (Chat 1)",
      trackerValue = 38,
    },
    { id = "s4935", text = "View the west window for another cutscene.", trackerValue = 39 },
    { id = "s4936", text = "Open the south door, then jump off the drop.", trackerValue = 40 },
    {
      id = "s4937",
      dialog = { "Yes." },
      text = "Speak to one of the Barrows brothers to enter the main room. (Chat 1)",
      trackerValue = 41,
    },
    {
      id = "s4938",
      dialog = { "Let Sliske carry on with his show.", "Any option", "Any option", "Any option" },
      text = "After a cutscene, walk forward to continue talking with the Gods. (Chat 1-~-~-~)",
      trackerValue = 42,
    },
    {
      id = "s4939",
      info = { "The flames might be difficult to see with low graphics settings, especially with shadows turned off." },
      text = "Run around behind the other gods and stamp out the smaller flames on the ground to reach Death's cage while avoiding the fireballs from Strisath. Free him from his cage.",
      trackerValue = 43,
    },
    {
      id = "s18458",
      info = { "Getting hit by the fireballs will reset your progress." },
      text = "Run back behind Icthlarin.",
      trackerValue = 44,
    },
    { id = "s18459", text = "Speak to Icthlarin.", trackerValue = 45 },
    {
      id = "s18460",
      highlights = {
        { id = 22747, coords = { 3379, 3486, 0 }, kind = "npc", name = "Brother Samwell" },
      },
      text = "Speak with Brother Samwell.",
      trackerValue = 46,
    },
    { id = "s18461", text = "Quest complete!", trackerValue = 47 },
  },
  spec = "1.0",
}
