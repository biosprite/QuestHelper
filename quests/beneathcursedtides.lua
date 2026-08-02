return {
  id = "beneathcursedtides",
  title = "Beneath Cursed Tides",
  members = false,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Attack", level = 30, text = "30 Attack" },
      { skill = "Cooking", level = 30, text = "30 Cooking" },
      { skill = "Firemaking", level = 30, text = "30 Firemaking" },
      { skill = "Magic", level = 30, text = "30 Magic" },
      { skill = "Mining", level = 30, text = "30 Mining" },
      { skill = "Smithing", level = 30, text = "30 Smithing" },
      { skill = "Strength", level = 30, text = "30 Strength" },
      { skill = "Woodcutting", level = 30, text = "30 Woodcutting" },
    },
  },
  recommended = {
    items = {
      { name = "Wicked hood for teleportation (members only)" },
      { name = "Access to the fairy ring network (members only)" },
      { name = "Slayer cape for teleporting to Vannaka (members only)" },
      { id = 37904, name = "Wilderness sword 1 or better for teleporting to Edgeville, or activated Edgeville lodestone" },
    },
  },
  rewards = {
    other = {
      "10,000 combat XP lamp",
      "5,000 Fishing XP lamp",
      "5,000 Cooking XP lamp",
      "Vannaka's two-handed sword as a one-handed cosmetic override (with combat stance in Legacy)",
      "Chef Lev's music box",
      "Monthly task rewarding Fishing/Farming XP and a roll on clue scroll drop tables",
    },
  },
  steps = {
    {
      id = "s522",
      dialog = { "[Continue]", "[Accept Quest]", "I know Vannaka!" },
      highlights = {
        { id = 22063, coords = { 3094, 3182, 0 }, kind = "npc", name = "Wizard Myrtle" },
      },
      text = "Speak to Wizard Myrtle at the fountain near the entrance to the Wizards' Tower. (Fairy ring DIS) (Chat 2-OK-1)",
      trackerValue = 0,
    },
    {
      id = "s523",
      dialog = { "Talk about Beneath Cursed Tides.", "[Continue...]", "Yes, I do." },
      highlights = {
        { id = 1597, coords = { 3090, 3478, 0 }, kind = "npc", name = "Vannaka" },
      },
      text = "Go to the Edgeville (lodestone: Edgeville) ruins just south of the bank and speak to Vannaka. (Chat 1-4-1)",
      trackerValue = 1,
    },
    {
      id = "s524",
      dialog = { "What's the plan then?", "How do I get to Mudskipper Point?" },
      highlights = {
        { id = 22063, coords = { 3094, 3182, 0 }, kind = "npc", name = "Wizard Myrtle" },
      },
      text = "Return to the Wizards' Tower, and talk to Wizard Myrtle. (Chat 2-1)",
      trackerValue = 2,
    },
    {
      id = "s525",
      highlights = {
        { coords = { 2995, 3114, 0 }, kind = "tile" },
      },
      info = {
        "The fastest route is via fairy ring AIQ.",
        "Alternatively, you can run south from the Port Sarim lodestone (lodestone: Port Sarim).",
      },
      text = "Make your way to Mudskipper Point.",
      trackerValue = 3,
    },
    {
      id = "s526",
      dialog = { "Sounds perfect, let's do this!", "I'd like to dive to the sunken island.", "Yes, I'm ready." },
      highlights = {
        { id = 22063, coords = { 2999, 3111, 0 }, kind = "npc", name = "Wizard Myrtle" },
      },
      info = {
        "If you have completed the Freeing Pirate Pete Recipe for Disaster subquest, or have built any kind of diving suit in the Aquarium. (Chat 1-1-2-1)",
      },
      text = "Unequip your weapons and dismiss followers and then talk to Wizard Myrtle. (Chat 1-2-1)",
      trackerValue = 4,
    },
    {
      id = "s527",
      highlights = {
        { coords = { 5208, 804, 0 }, kind = "tile" },
      },
      text = "East of the room, read the message in the bottle for the key and open the door.",
      trackerValue = 5,
    },
    {
      id = "s528",
      highlights = {
        { id = 22077, coords = { 5215, 792, 0 }, kind = "npc", name = "Brynna" },
      },
      text = "Talk to Brynna, the survival expert. (directly to the south)",
      trackerValue = 6,
    },
    {
      id = "s529",
      highlights = {
        { coords = { 5210, 792, 0 }, kind = "tile" },
        { coords = { 5211, 792, 0 }, kind = "tile" },
        { coords = { 5211, 791, 0 }, kind = "tile" },
        { coords = { 5210, 791, 0 }, kind = "tile" },
        { coords = { 5207, 792, 0 }, kind = "tile" },
      },
      text = "Gather the seaweed nearby and cut the dead tree.",
      trackerValue = 7,
    },
    {
      id = "s530",
      highlights = {
        { coords = { 5209, 791, 0 }, kind = "tile" },
        { coords = { 5204, 790, 0 }, kind = "tile" },
        { coords = { 5204, 785, 0 }, kind = "tile" },
        { coords = { 5210, 785, 0 }, kind = "tile" },
        { coords = { 5201, 792, 0 }, kind = "tile" },
      },
      text = "Catch Two Raw Shrimp.",
      trackerValue = 8,
    },
    {
      id = "s531",
      highlights = {
        { coords = { 5208, 786, 0 }, kind = "tile" },
      },
      text = "Interact with the boulder.",
      trackerValue = 9,
    },
    {
      id = "s532",
      highlights = {
        { coords = { 5210, 786, 0 }, kind = "tile" },
      },
      info = { "Boil 1 shrimp again to burn it. (Keep one boiled shrimp)" },
      text = "Cook both shrimp on the steam vent (two squares west of the boulder) to receive two boiled shrimps.",
      trackerValue = 10,
    },
    {
      id = "s533",
      highlights = {
        { id = 22077, coords = { 5215, 792, 0 }, kind = "npc", name = "Brynna" },
      },
      text = "Talk to Brynna - then burn a shrimp by re-clicking on the steam vent, and return to her to pass the test.",
      trackerValue = 11,
    },
    {
      id = "s534",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5200, 788, 0 }, kind = "tile" },
        { coords = { 5201, 788, 0 }, kind = "tile" },
        { coords = { 5201, 787, 0 }, kind = "tile" },
        { coords = { 5200, 787, 0 }, kind = "tile" },
      },
      text = "Continue through the west gate.",
      trackerValue = 12,
    },
    {
      id = "s535",
      highlights = {
        {
          id = 18883,
          coords = { 5187, 780, 0 },
          kind = "npc",
          name = "Master Chef ( Beneath Cursed Tides )",
        },
      },
      text = "Go to the building to the west and talk to Lev, the master chef.",
      trackerValue = 13,
    },
    {
      id = "s536",
      dialog = { "Turn second handle.", "Turn third handle.", "Turn first handle." },
      highlights = {
        {
          id = 22083,
          coords = { 5192, 771, 0 },
          kind = "npc",
          name = "Large Jellyfish ( Beneath Cursed Tides )",
        },
      },
      text = "Go to the large jellyfish south-east of the chef's house and play the music box. (Chat 2-3-1)",
      trackerValue = 14,
    },
    {
      id = "s537",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5192, 770, 0 }, kind = "tile" },
        { coords = { 5193, 770, 0 }, kind = "tile" },
        { coords = { 5192, 769, 0 }, kind = "tile" },
        { coords = { 5193, 769, 0 }, kind = "tile" },
      },
      text = "Gather tasty seaweed.",
      trackerValue = 15,
    },
    {
      id = "s538",
      highlights = {
        {
          id = 18883,
          coords = { 5187, 781, 0 },
          kind = "npc",
          name = "Master Chef ( Beneath Cursed Tides )",
        },
      },
      text = "Talk to the master chef again.",
      trackerValue = 16,
    },
    {
      id = "s539",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5184, 780, 0 }, kind = "tile" },
        { coords = { 5184, 779, 0 }, kind = "tile" },
      },
      info = {
        "First Solution Answer: Sweet, Sour, Spicy -> 1 up, 2 up, 3 up",
        "Second Solution Answer: Mellow, Sour, Bitter -> 2 down, 2 up, 3 down",
        "Third Solution Answer: Spicy, Salty, Bitter -> 3 up, 1 down, 3 down",
      },
      text = "Prepare the large table 3 times by matching the 3 tastes with 3 ingredients. (large table is in the same house)",
      trackerValue = 17,
    },
    {
      id = "s540",
      highlights = {
        { coords = { 5184, 786, 0 }, kind = "tile" },
        { coords = { 5183, 786, 0 }, kind = "tile" },
        { coords = { 5196, 818, 0 }, kind = "tile" },
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5196, 818, 0 }, kind = "tile" },
        { coords = { 5183, 786, 0 }, kind = "tile" },
        { coords = { 5184, 786, 0 }, kind = "tile" },
      },
      text = "Continue through the west door to the small house in the north.",
      trackerValue = 18,
    },
    {
      id = "s541",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5199, 815, 0 }, kind = "tile" },
      },
      text = "Climb down the ladder.",
      trackerValue = 19,
    },
    {
      id = "s542",
      dialog = { "Absolutely!", "Good bye." },
      highlights = {
        { id = 22075, coords = { 5455, 728, 0 }, kind = "npc", name = "Dezzick, The Mining Instructor" },
      },
      text = "Talk to Dezzick, the mining instructor. (Chat 1-3)",
      trackerValue = 20,
    },
    {
      id = "s543",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5450, 726, 0 }, kind = "tile" },
        { coords = { 5449, 727, 0 }, kind = "tile" },
        { coords = { 5450, 727, 0 }, kind = "tile" },
        { coords = { 5450, 728, 0 }, kind = "tile" },
        { coords = { 5449, 728, 0 }, kind = "tile" },
        { coords = { 5448, 730, 0 }, kind = "tile" },
        { coords = { 5449, 730, 0 }, kind = "tile" },
        { coords = { 5449, 731, 0 }, kind = "tile" },
        { coords = { 5450, 731, 0 }, kind = "tile" },
        { coords = { 5451, 731, 0 }, kind = "tile" },
        { coords = { 5452, 732, 0 }, kind = "tile" },
        { coords = { 5452, 731, 0 }, kind = "tile" },
        { coords = { 5462, 721, 0 }, kind = "tile" },
        { coords = { 5463, 722, 0 }, kind = "tile" },
        { coords = { 5463, 721, 0 }, kind = "tile" },
        { coords = { 5462, 722, 0 }, kind = "tile" },
        { coords = { 5463, 724, 0 }, kind = "tile" },
        { coords = { 5461, 723, 0 }, kind = "tile" },
        { coords = { 5465, 723, 0 }, kind = "tile" },
        { coords = { 5466, 724, 0 }, kind = "tile" },
        { coords = { 5466, 723, 0 }, kind = "tile" },
        { coords = { 5465, 724, 0 }, kind = "tile" },
      },
      text = "Mine soggy copper ore and soggy tin ore.",
      trackerValue = 21,
    },
    {
      id = "s544",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5454, 718, 0 }, kind = "tile" },
      },
      info = { "Right click and close the doors after you add the ores to the furnace." },
      text = "Add the ores to furnace and shut its door.",
      trackerValue = 22,
    },
    {
      id = "s545",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5455, 721, 0 }, kind = "tile" },
      },
      text = "Operate the pump and light the furnace.",
      trackerValue = 23,
    },
    {
      id = "s546",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5454, 718, 0 }, kind = "tile" },
      },
      info = { "Leave through the 2 doors to the east", "Head south to the church through double doors" },
      text = "Retrieve the bronzish bar from the furnace.",
      trackerValue = 24,
    },
    {
      id = "s547",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5458, 722, 0 }, kind = "tile" },
        { coords = { 5458, 720, 0 }, kind = "tile" },
      },
      text = "Smith a bronze dagger.",
      trackerValue = 25,
    },
    {
      id = "s548",
      highlights = {
        { id = 22075, coords = { 5455, 727, 0 }, kind = "npc", name = "Dezzick, The Mining Instructor" },
      },
      text = "Talk to the mining instructor again.",
      trackerValue = 26,
    },
    {
      id = "s549",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5469, 726, 0 }, kind = "tile" },
        { coords = { 5470, 726, 0 }, kind = "tile" },
        { coords = { 5470, 725, 0 }, kind = "tile" },
        { coords = { 5469, 725, 0 }, kind = "tile" },
      },
      text = "Continue through the east gate.",
      trackerValue = 27,
    },
    {
      id = "s550",
      dialog = { "Sure, I'm up for a challenge.", "Let's get on with the task." },
      highlights = {
        { id = 1597, coords = { 5482, 732, 0 }, kind = "npc", name = "Vannaka" },
      },
      text = "Talk to Vannaka, the combat instructor. (Chat 1-2)",
      trackerValue = 28,
    },
    {
      id = "s551",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5478, 741, 0 }, kind = "tile" },
      },
      info = { "Click on the rats and other elements bouncing on the screen once it begins." },
      text = "Open the gate and click on the sword in the middle of the room to begin combat training.",
      trackerValue = 29,
    },
    {
      id = "s552",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5486, 749, 0 }, kind = "tile" },
      },
      text = "Exit the cage and climb the ladder to the north-east.",
      trackerValue = 30,
    },
    {
      id = "s553",
      dialog = { "Can we skip to the task?" },
      highlights = {
        { id = 22073, coords = { 5234, 819, 0 }, kind = "npc", name = "Financial Advisor ( Crassian )" },
      },
      text = "Talk to the financial advisor. (Chat 1)",
      trackerValue = 31,
    },
    {
      id = "s554",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5229, 820, 0 }, kind = "tile" },
      },
      text = "Enter the vault (the code is 139).",
      trackerValue = 32,
    },
    {
      id = "s555",
      highlights = {
        { id = 22073, coords = { 5234, 819, 0 }, kind = "npc", name = "Financial Advisor ( Crassian )" },
      },
      text = "Talk to the financial advisor then leave through the 2 doors to the east.",
      trackerValue = 33,
    },
    {
      id = "s556",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5234, 803, 0 }, kind = "tile" },
      },
      text = "Head south to the church through double doors",
      trackerValue = 34,
    },
    {
      id = "s557",
      highlights = {
        { id = 22089, coords = { 5233, 803, 0 }, kind = "npc", name = "Brother Brace ( Crassian )" },
      },
      text = "Talk to Brother Brace and Read the friend list given to you.",
      trackerValue = 35,
    },
    {
      id = "s558",
      highlights = {
        { id = 22090, coords = { 5253, 806, 0 }, kind = "npc", name = "Fish One" },
        { id = 22090, coords = { 5249, 822, 0 }, kind = "npc", name = "Fish Two" },
        { id = 22090, coords = { 5208, 824, 0 }, kind = "npc", name = "Fish Three" },
        { id = 22090, coords = { 5211, 818, 0 }, kind = "npc", name = "Fish Four" },
        { id = 22090, coords = { 5218, 803, 0 }, kind = "npc", name = "Fish Five" },
      },
      info = { "There will be 2 fish just east of the bank and 3 fish back through the 2 doors leading through the bank" },
      text = "One of the five fish will tell you where the book is. Search for it.",
      trackerValue = 36,
    },
    {
      id = "s559",
      highlights = {
        { id = 22089, coords = { 5233, 803, 0 }, kind = "npc", name = "Brother Brace ( Crassian )" },
      },
      text = "search where the fish told you to search for the book then give the book to Brother Brace.",
      trackerValue = 37,
    },
    {
      id = "s560",
      dialog = { "I certainly am.", "Can you give me some runes to cast this 'strike of air'?" },
      highlights = {
        { id = 10487, coords = { 5251, 785, 0 }, kind = "npc", name = "New NPC" },
      },
      text = "Go through the south door to the south-east building and talk to Wizard Terrova. (Chat 1-1) then attack a chicken.",
      trackerValue = 38,
    },
    {
      id = "s561",
      text = "When you walk out the door a cutscene will start. Pick any option during the cutscene.",
      trackerValue = 39,
    },
    { id = "s562", text = "", trackerValue = 40 },
    {
      id = "s563",
      text = "Every time a Crassian shows up click on them to repel them and continue to channel the spell. Watch the spell because the channeling location changes horizontally.",
      trackerValue = 41,
    },
    {
      id = "s564",
      highlights = {
        { id = 22095, coords = { 5240, 778, 0 }, kind = "npc", name = "Hector Vivian" },
      },
      text = "Click Hector Vivian to finish him.",
      trackerValue = 42,
    },
    {
      id = "s565",
      dialog = { "We did it!" },
      highlights = {
        { id = 22063, coords = { 3003, 3113, 0 }, kind = "npc", name = "Wizard Myrtle" },
      },
      text = "Talk to Wizard Myrtle. (Chat 1)",
      trackerValue = 43,
    },
    { id = "s566", text = "Quest complete!", trackerValue = 44 },
  },
  spec = "1.0",
}
