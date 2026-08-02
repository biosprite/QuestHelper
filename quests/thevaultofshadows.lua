return {
  id = "thevaultofshadows",
  title = "The Vault of Shadows",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Archaeology", level = 58, text = "58 Archaeology" },
      { skill = "Divination", level = 60, text = "60 Divination" },
    },
    other = {
      { text = "Ability to see the Shadow Realm inside Kharid-et" },
      { text = "Time Served (can be completed at the same time with an ancient timepiece)" },
    },
  },
  itemsRequired = {
    { id = 49872, name = "Ancient Timepiece (if Time Served is not completed)" },
    { id = 49902, name = "Pontifex signet ring (can be on the tool belt)" },
  },
  recommended = {
    items = {
      {
        id = 4657,
        name = "Ring of Visibility (or ability to permanently see the Shadow Realm, or have powered all eight shadow anchors or the pylon active)",
      },
      {
        id = 49914,
        name = "'Animate Dead' spell scroll (alternatively players can use an 'Animate Dead' spell scroll (loaned) given by Dr Nabanik)",
      },
      {
        id = 49916,
        name = "'Exsanguinate' spell scroll (alternatively players can use an 'Exsanguinate' spell scroll (loaned) given by Dr Nabanik)",
      },
      {
        id = 49918,
        name = "'Incite Fear' spell scroll (alternatively players can use an 'Incite Fear' spell scroll (loaned) given by Dr Nabanik)",
      },
      {
        id = 49920,
        name = "'Smoke Cloud' spell scroll (alternatively players can use a 'Smoke Cloud' spell scroll (loaned) given by Dr Nabanik)",
      },
    },
  },
  rewards = { other = { "Complete this quest." } },
  steps = {
    {
      id = "s9863",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 27815, coords = { 3351, 3195, 0 }, kind = "npc", name = "Dr Nabanik" },
      },
      text = 'Speak to Dr Nabanik near the bank chest at Kharid-et Dig Site. "loan" you any of the spell scrolls that you are unable to obtain. (Chat OK)',
      trackerValue = 0,
    },
    {
      id = "s9864",
      dialog = { "Prison block" },
      text = "Head into the prison block section of the dig site. (Chat 2)",
      trackerValue = 1,
    },
    {
      id = "s9865",
      info = {
        "If you haven't completed Time Served but you have the ancient timepiece in your inventory, then just inspect the ancient mechanism to the north. Insert the artefact and then the eastern door will open.",
      },
      text = "Enter the eastern door which leads to the solitary confinement area.",
      trackerValue = 2,
    },
    {
      id = "s9866",
      text = "Go down to the southern end of the corridor, there will be an inactive dial on the west wall, just before the last empty room.",
      trackerValue = 3,
    },
    {
      id = "s9867",
      text = "Cast an 'Incite Fear' spell scroll whilst standing next to the dial.",
      trackerValue = 4,
    },
    {
      id = "s9868",
      dialog = { "Yes." },
      text = "Press the ice button and enter the vault (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s9869",
      text = "Pick up the praetor's log page 1 and *right-click* transcribe.",
      trackerValue = 6,
    },
    {
      id = "s9870",
      info = {
        "Set your compass to face north (so the central vault is on the east of the screen).",
        "Using the image, press each button in order.",
        "Backwards turns are denoted by ' and red. For example, SW' means turn south-west back.",
        "You may cancel pressing the wrong direction (e.g. SW instead of SW') by pressing the same button in the other direction (e.g. SW'). You can then proceed with the right move (e.g.SW').",
        "If you make a mistake, you can leave and return via the button on the western wall to reset the puzzle.",
      },
      text = "NE, E, NE', SW', S, S",
      trackerValue = 7,
    },
    { id = "s9871", info = { "C means Center" }, text = "SE, SE, C, N'", trackerValue = 8 },
    {
      id = "s9872",
      info = { "The door should open and a Praetor's log page 2 should be in your inventory" },
      text = "S', W, NW",
      trackerValue = 9,
    },
    {
      id = "s9873",
      text = "Head to the Main Fortress of the Kharid-et Dig Site (first room) and go to the south-east corner (the chapel).",
      trackerValue = 10,
    },
    {
      id = "s9874",
      text = "Pass the Pontifex barrier and find the inactive dial on the northern wall, directly north of the Orcus altar.",
      trackerValue = 11,
    },
    {
      id = "s9875",
      text = "Cast a 'Exsanguinate' spell scroll whilst standing next to the dial.",
      trackerValue = 12,
    },
    {
      id = "s9876",
      dialog = { "Yes." },
      text = "Press the Blood button and enter the vault (Chat 1)",
      trackerValue = 13,
    },
    {
      id = "s9877",
      info = { "Same rules as before", "Remember to turn your compass to the north" },
      text = "SW', C, NW, NW, SW'",
      trackerValue = 14,
    },
    { id = "s9878", text = "C', C', NE, SE, C'", trackerValue = 15 },
    { id = "s9879", text = "NE', NE', C', C', NE'", trackerValue = 16 },
    { id = "s9880", text = "C', SW', SE, C, SE", trackerValue = 17 },
    { id = "s9881", text = "C, SE, SW, C, SW'", trackerValue = 18 },
    {
      id = "s9882",
      info = {
        "Again, the door should open and you should have Praetor's log page 3 in your inventory.",
        "If not, go out, come back in and try again from step(15){Step 15}",
      },
      text = "C, C",
      trackerValue = 19,
    },
    {
      id = "s9883",
      text = "Return to the main fortress of the Kharid-et Dig Site and go directly north of the Pontifex barrier, by the oven.",
      trackerValue = 20,
    },
    {
      id = "s9884",
      text = "Find the inactive dial on the wall immediately west of the oven.",
      trackerValue = 21,
    },
    {
      id = "s9885",
      text = "Cast a 'Smoke Cloud' spell scroll whilst standing next to the dial.",
      trackerValue = 22,
    },
    {
      id = "s9886",
      dialog = { "Yes." },
      text = "Press the smoke button and enter the vault (Chat 1)",
      trackerValue = 23,
    },
    {
      id = "s9887",
      info = { "Face west this time", "After these steps the top row should be complete (all shadow)" },
      text = "5', 2, 7', 3, 3, 4'",
      trackerValue = 24,
    },
    { id = "s9888", text = "2, 7', 2'", trackerValue = 25 },
    { id = "s9889", text = "1, 1, 8', 1', 1'", trackerValue = 26 },
    {
      id = "s9890",
      info = { "After these steps the second row should be complete (all blood)" },
      text = "3, 3, 8, 3, 3",
      trackerValue = 27,
    },
    {
      id = "s9891",
      info = { "Door should open, Praetor's log page 4 should be in your inventory" },
      text = "7', 4, 8, 4'",
      trackerValue = 28,
    },
    {
      id = "s9892",
      text = "Return to the main fortress of the Kharid-et Dig Site and enter the war room by clicking the praetorium war table (middle of the Main Fortress)",
      trackerValue = 29,
    },
    {
      id = "s9893",
      text = "Find the inactive dial on the western wall in the small western room.",
      trackerValue = 30,
    },
    {
      id = "s9894",
      text = "Cast an 'Animate Dead' spell scroll whilst standing next to the dial.",
      trackerValue = 31,
    },
    {
      id = "s9895",
      dialog = { "Yes." },
      text = "Press the Shadow button and enter the vault (Chat 1)",
      trackerValue = 32,
    },
    { id = "s9896", info = { "Face south this time." }, text = "3, 3, 1’, 3, 3", trackerValue = 33 },
    { id = "s9897", text = "1’, 5’, 2, 2, 4", trackerValue = 34 },
    { id = "s9898", text = "1’, 3’, 1, 5’, 3", trackerValue = 35 },
    { id = "s9899", text = "3, 5, 2’, 3’, 2’", trackerValue = 36 },
    { id = "s9900", info = { "Door should open" }, text = "3, 3, 4, 4, 3, 3", trackerValue = 37 },
    {
      id = "s9901",
      text = "Pick up the shadow engrammeter (depleted) from the centre of the vault.",
      trackerValue = 38,
    },
    {
      id = "s9902",
      highlights = {
        { id = 18161, coords = { 2416, 2865, 0 }, kind = "npc", name = "Vibrant wisp" },
      },
      text = "Collect 500 vibrant memories (or higher). Recharge the shadow engrammeter when you have an inventory full of memories to charge it. Enriched memories count as double.",
      trackerValue = 39,
    },
    {
      id = "s9903",
      text = "Return to the centre of the vault via any of the dials and operate the engrammeter.",
      trackerValue = 40,
    },
    {
      id = "s9904",
      dialog = { "I want to talk about mysteries.", "The Vault of Shadows." },
      highlights = {
        { id = 27815, coords = { 3351, 3195, 0 }, kind = "npc", name = "Dr Nabanik" },
      },
      info = { "You will receive the memory as a book, and be granted 25,000 Divination experience." },
      text = "Take Trindine's memory to Dr Nabanik. (Chat 3-#)",
      trackerValue = 41,
    },
    { id = "s9905", text = "Return to the vault using any of the dials.", trackerValue = 42 },
    {
      id = "s9906",
      info = {
        "If the shadow anchors weren't activated, or Pylon isn't active, you will need to wear a ring of visibility or have the ability to permanently see the Shadow Realm.",
      },
      text = "Speak to Praetor Trindine in the centre. This will complete The Vault of Shadows mystery.",
      trackerValue = 43,
    },
    {
      id = "s9907",
      highlights = {
        { id = 27815, coords = { 3351, 3195, 0 }, kind = "npc", name = "Dr Nabanik" },
      },
      text = "Return to and speak to Dr Nabanik.",
      trackerValue = 44,
    },
    { id = "s9908", text = "Speak to him again after the cutscene.", trackerValue = 45 },
    {
      id = "s9909",
      info = { "The quest items can be destroyed" },
      text = "Quest complete!",
      trackerValue = 46,
    },
  },
  spec = "1.0",
}
