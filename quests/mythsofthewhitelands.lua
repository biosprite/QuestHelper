return {
  id = "mythsofthewhitelands",
  title = "Myths of the White Lands",
  members = false,
  questPoints = 2,
  requirements = {
    other = {
      { text = "30 Crafting for boosted rewards" },
      { text = "55 Agility for boosted rewards" },
      { text = "80 Woodcutting for boosted rewards" }
    }
  },
  recommended = {
    items = {
      { name = "Be prepared to ice skate through a series of ice-sliding puzzles." },
      { name = "Lumbridge Teleport runes" },
      {
        name = "Amulet of glory, Runecrafting guild teleport tablet, Wicked hood or fairy ring teleport for Wizards' Tower"
      },
      { id = 7218, name = "Summer pie or Agility potion (if you don't meet the requirements for Agility)" }
    }
  },
  rewards = {
    other = { "500 XP lamp", "The opportunity to discover hidden wisdom (requires 30 Crafting, 55 Agility, 80 Woodcutting)" }
  },
  steps = {
    {
      id = "s5362",
      dialog = { "You mentioned a quest?", "[Accept Quest]", "How do I get to the Land of Snow?", "Actually, never mind." },
      highlights = {
        { id = 13295, coords = { 3204, 3241, 0 }, kind = "npc", name = "Explorer Jack" }
      },
      text = "Talk to Explorer Jack who is located in a house west of the Lumbridge (lodestone: Lumbridge) General Store. (Chat 2-OK-1-3)",
      trackerValue = 0
    },
    {
      id = "s5363",
      highlights = {
        { coords = { 3102, 3156, 0 }, kind = "tile" }
      },
      text = "Go to the Wizards' Tower which is located south of Draynor Village (lodestone: Draynor).",
      trackerValue = 1
    },
    {
      id = "s5364",
      dialog = { "I'm a friend of Explorer Jack and need teleporting." },
      highlights = {
        { id = 18841, coords = { 3092, 3156, 1 }, kind = "npc", name = "Wizard Isidor" }
      },
      text = "Talk to Wizard Isidor who is in the west room on the 2nd floor^([US]) of the tower. (Chat 2)",
      trackerValue = 2
    },
    {
      id = "s5365",
      info = { "Players can move diagonally on ice.", "This guide does not work for everyone, some people have encountered puzzle rooms in a different order.", "If the puzzle is too difficult to solve, either teleport out and then come back or log out (this will allow you to begin from the entrance of the room) and start over." },
      text = "Notes in Additional Info",
      trackerValue = 3
    },
    {
      id = "s5366",
      highlights = {
        { coords = { 2093, 5796, 0 }, kind = "tile" },
        { coords = { 2093, 5795, 0 }, kind = "tile" },
        { coords = { 2093, 5794, 0 }, kind = "tile" }
      },
      text = "To get to the cave from the start, go:",
      trackerValue = 4
    },
    { id = "s5367", text = "South", trackerValue = 5 },
    { id = "s5368", text = "North-East", trackerValue = 6 },
    { id = "s5369", text = "East", trackerValue = 7 },
    { id = "s5370", text = "First cavern (Solution)", trackerValue = 8 },
    { id = "s5371", text = "North-east", trackerValue = 9 },
    { id = "s5372", text = "East", trackerValue = 10 },
    { id = "s5373", text = "North", trackerValue = 11 },
    { id = "s5374", text = "South-east to the next room.", trackerValue = 12 },
    {
      id = "s5375",
      info = { "This is the second puzzle room. It contains an optional activity that grants 2,000 Crafting experience, requiring 30 Crafting, which additionally completes part of the Caving into the Gains achievement." },
      text = "Second cavern (Solution; *Yellow: Skip, Purple: With crafting xp)*",
      trackerValue = 13
    },
    {
      id = "s5376",
      info = { "Also completes part of the Caving into the Gains achievement." },
      text = "To get the Crafting experience:",
      trackerValue = 14
    },
    { id = "s5377", text = "East", trackerValue = 15 },
    { id = "s5378", text = "North-West", trackerValue = 16 },
    { id = "s5379", text = "South", trackerValue = 17 },
    { id = "s5380", text = "East", trackerValue = 18 },
    { id = "s5381", text = "South", trackerValue = 19 },
    {
      id = "s5382",
      highlights = {
        { coords = { 2011, 5697, 0 }, kind = "tile" }
      },
      text = "East, click cave paintings on southern wall to receive the *bonus Crafting XP*.",
      trackerValue = 20
    },
    { id = "s5383", text = "North off the ramp", trackerValue = 21 },
    { id = "s5384", text = "West", trackerValue = 22 },
    { id = "s5385", text = "North", trackerValue = 23 },
    { id = "s5386", text = "South-East", trackerValue = 24 },
    {
      id = "s5387",
      text = "Skip the next direction (East) and continue from \"South-West\"",
      trackerValue = 25
    },
    { id = "s5388", text = "To skip the Crafting experience:", trackerValue = 26 },
    { id = "s5389", text = "East", trackerValue = 27 },
    { id = "s5390", text = "South-West", trackerValue = 28 },
    { id = "s5391", text = "East", trackerValue = 29 },
    { id = "s5392", text = "North", trackerValue = 30 },
    { id = "s5393", text = "East", trackerValue = 31 },
    { id = "s5394", text = "Third Cavern (Solution)", trackerValue = 32 },
    { id = "s5395", text = "North", trackerValue = 33 },
    { id = "s5396", text = "South-East", trackerValue = 34 },
    { id = "s5397", text = "North", trackerValue = 35 },
    { id = "s5398", text = "East", trackerValue = 36 },
    { id = "s5399", text = "South", trackerValue = 37 },
    { id = "s5400", text = "East", trackerValue = 38 },
    {
      id = "s5401",
      info = { "On member worlds, it is possible to climb the roots onto the risen platform and study the wall for *10,000 Agility experience*; players will need Level 55 Agility to do so, which can be boosted. Completing the optional activity yields *Agility experience* and completes part of the Caving into the Gains achievement." },
      text = "Fourth cavern (Solution; *Yellow: Skip, Purple: With agility xp*)",
      trackerValue = 39
    },
    { id = "s5402", text = "North-East", trackerValue = 40 },
    { id = "s5403", text = "North", trackerValue = 41 },
    { id = "s5404", text = "East", trackerValue = 42 },
    { id = "s5405", text = "North", trackerValue = 43 },
    { id = "s5406", text = "South-East", trackerValue = 44 },
    { id = "s5407", text = "South-West", trackerValue = 45 },
    {
      id = "s5408",
      text = "If getting the agility experience: (Solution: Go down blue path then follow purple to exit)",
      trackerValue = 46
    },
    { id = "s5409", text = "South", trackerValue = 47 },
    { id = "s5410", text = "East", trackerValue = 48 },
    { id = "s5411", text = "South", trackerValue = 49 },
    { id = "s5412", text = "West", trackerValue = 50 },
    {
      id = "s5413",
      highlights = {
        { coords = { 2041, 5697, 0 }, kind = "tile" },
        { coords = { 2043, 5697, 0 }, kind = "tile" }
      },
      text = "Climb up the root and study the wall facing south.",
      trackerValue = 51
    },
    { id = "s5414", text = "Relog to start the section from the beginning", trackerValue = 52 },
    { id = "s5415", text = "Fifth Cavern (Solution)", trackerValue = 53 },
    { id = "s5416", text = "East", trackerValue = 54 },
    { id = "s5417", text = "North-West", trackerValue = 55 },
    { id = "s5418", text = "East", trackerValue = 56 },
    { id = "s5419", text = "South-West", trackerValue = 57 },
    { id = "s5420", text = "East", trackerValue = 58 },
    { id = "s5421", text = "Sixth Cavern: Part 1 (Solution)", trackerValue = 59 },
    { id = "s5422", text = "East", trackerValue = 60 },
    {
      id = "s5423",
      text = "You will move to the next room and immediately get pushed back by the yeti's scream. This is required to be able to move the blocks.",
      trackerValue = 61
    },
    { id = "s5424", text = "South-East", trackerValue = 62 },
    { id = "s5425", text = "East", trackerValue = 63 },
    { id = "s5426", text = "South", trackerValue = 64 },
    { id = "s5427", text = "Push block West", trackerValue = 65 },
    { id = "s5428", text = "South", trackerValue = 66 },
    { id = "s5429", text = "North-West", trackerValue = 67 },
    { id = "s5430", text = "Push block North", trackerValue = 68 },
    { id = "s5431", text = "North", trackerValue = 69 },
    { id = "s5432", text = "West", trackerValue = 70 },
    { id = "s5433", text = "North-East", trackerValue = 71 },
    { id = "s5434", text = "Push block East", trackerValue = 72 },
    { id = "s5435", text = "East", trackerValue = 73 },
    { id = "s5436", text = "South", trackerValue = 74 },
    { id = "s5437", text = "East", trackerValue = 75 },
    { id = "s5438", text = "Push block North (*block is now in place*)", trackerValue = 76 },
    { id = "s5439", text = "Sixth Cavern: Part 2 (Solution)", trackerValue = 77 },
    { id = "s5440", text = "West", trackerValue = 78 },
    { id = "s5441", text = "South", trackerValue = 79 },
    { id = "s5442", text = "South", trackerValue = 80 },
    { id = "s5443", text = "East", trackerValue = 81 },
    { id = "s5444", text = "North", trackerValue = 82 },
    { id = "s5445", text = "Push block East", trackerValue = 83 },
    { id = "s5446", text = "East", trackerValue = 84 },
    { id = "s5447", text = "South", trackerValue = 85 },
    { id = "s5448", text = "East", trackerValue = 86 },
    { id = "s5449", text = "Push block North", trackerValue = 87 },
    { id = "s5450", text = "North", trackerValue = 88 },
    { id = "s5451", text = "East", trackerValue = 89 },
    { id = "s5452", text = "North", trackerValue = 90 },
    { id = "s5453", text = "Push block West", trackerValue = 91 },
    { id = "s5454", text = "South", trackerValue = 92 },
    { id = "s5455", text = "West", trackerValue = 93 },
    { id = "s5456", text = "Push block North", trackerValue = 94 },
    { id = "s5457", text = "North-East", trackerValue = 95 },
    { id = "s5458", text = "North", trackerValue = 96 },
    { id = "s5459", text = "Push block West", trackerValue = 97 },
    { id = "s5460", text = "South", trackerValue = 98 },
    { id = "s5461", text = "West", trackerValue = 99 },
    { id = "s5462", text = "Push block North", trackerValue = 100 },
    { id = "s5463", text = "North-East", trackerValue = 101 },
    { id = "s5464", text = "North", trackerValue = 102 },
    { id = "s5465", text = "Push block West", trackerValue = 103 },
    { id = "s5466", text = "South-West", trackerValue = 104 },
    { id = "s5467", text = "West", trackerValue = 105 },
    { id = "s5468", text = "North-east", trackerValue = 106 },
    { id = "s5469", text = "Push block North (block is now in place)", trackerValue = 107 },
    { id = "s5470", text = "Sixth Cavern: Part 3", trackerValue = 108 },
    { id = "s5471", text = "West", trackerValue = 109 },
    { id = "s5472", text = "South", trackerValue = 110 },
    { id = "s5473", text = "Exit-room archway back to the Fifth Cavern.", trackerValue = 111 },
    { id = "s5474", text = "Fifth cavern, again (Solution)", trackerValue = 112 },
    { id = "s5475", text = "North-East", trackerValue = 113 },
    { id = "s5476", text = "North-West", trackerValue = 114 },
    { id = "s5477", text = "East", trackerValue = 115 },
    {
      id = "s5478",
      highlights = {
        { coords = { 1998, 5726, 0 }, kind = "tile" }
      },
      text = "Squeeze-through crevice.",
      trackerValue = 116
    },
    {
      id = "s5479",
      text = "Go east, squeeze-through crevice (optionally, you can clear the wall just south of the crevice for *20,000 Woodcutting experience* if you have level *80 Woodcutting*).",
      trackerValue = 117
    },
    { id = "s5480", text = "Study the nearby wall.", trackerValue = 118 },
    { id = "s5481", text = "Shout in the pipe.", trackerValue = 119 },
    { id = "s5482", text = "Go back through both crevices", trackerValue = 120 },
    { id = "s5483", text = "West", trackerValue = 121 },
    { id = "s5484", text = "South-East", trackerValue = 122 },
    { id = "s5485", text = "East", trackerValue = 123 },
    { id = "s5486", text = "Go east back into the Yeti room.", trackerValue = 124 },
    { id = "s5487", text = "Pick up the stones.", trackerValue = 125 },
    { id = "s5488", text = "Exit west.", trackerValue = 126 },
    { id = "s5489", text = "Right-click exit-cave on the cavern archway.", trackerValue = 127 },
    { id = "s5490", text = "Let the imps enchant the stones.", trackerValue = 128 },
    {
      id = "s5491",
      dialog = { "About Myths of the White Lands...", "[Any option]" },
      highlights = {
        { id = 13295, coords = { 3204, 3241, 0 }, kind = "npc", name = "Explorer Jack" }
      },
      text = "Return to Explorer Jack in Lumbridge (lodestone: Lumbridge). (Chat 2-~)",
      trackerValue = 129
    },
    { id = "s5492", text = "Quest complete!", trackerValue = 130 }
  },
  spec = "1.0"
}
