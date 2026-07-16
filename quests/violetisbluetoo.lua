return {
  id = "violetisbluetoo",
  title = "Violet is Blue Too",
  members = false,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Violet is Blue" },
    },
  },
  rewards = {
    other = { "Lamps of joy, wonder and laughter", "Fairylight necklace and Fairylight whip items and cosmetic overrides." },
  },
  steps = {
    {
      id = "s10536",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 30077, coords = { 2856, 3458, 0 }, kind = "npc", name = "Postie Pete" },
      },
      text = "Talk to Postie Pete at the Land of Snow portal (north-west of Taverly lodestone (lodestone: Taverley)).(Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s10537",
      highlights = {
        { coords = { 2854, 3462, 0 }, kind = "tile" },
      },
      text = "Enter the Land of Snow portal.",
      trackerValue = 1,
    },
    {
      id = "s10538",
      dialog = { "Any option" },
      highlights = {
        { id = 30077, coords = { 4828, 9605, 0 }, kind = "npc", name = "Postie Pete" },
      },
      text = "Talk to Posty and watch the cutscene. (Chat ~)",
      trackerValue = 2,
    },
    { id = "s10539", text = "Go north up the hill to Violet's house.", trackerValue = 3 },
    {
      id = "s10540",
      highlights = {
        { coords = { 5153, 9632, 0 }, kind = "tile" },
      },
      text = "Knock on the door.",
      trackerValue = 4,
    },
    {
      id = "s10541",
      highlights = {
        { id = 27389, coords = { 5143, 9646, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Talk to Violet in her room, north-west of Betty and Trevor.",
      trackerValue = 5,
    },
    {
      id = "s10542",
      highlights = {
        { coords = { 5154, 9637, 0 }, kind = "tile" },
      },
      text = "Search the chest in the eastern side of the room with Betty and Trevor.",
      trackerValue = 6,
    },
    {
      id = "s10543",
      highlights = {
        { coords = { 5144, 9644, 0 }, kind = "tile" },
      },
      text = "Search the rug in Violet's room.",
      trackerValue = 7,
    },
    {
      id = "s10544",
      highlights = {
        { coords = { 5142, 9633, 0 }, kind = "tile" },
        { coords = { 5142, 9632, 0 }, kind = "tile" },
        { coords = { 5142, 9631, 0 }, kind = "tile" },
      },
      text = "Search the fireplace in the western side of the room with Betty and Trevor.",
      trackerValue = 8,
    },
    {
      id = "s10545",
      highlights = {
        { coords = { 5144, 9639, 0 }, kind = "tile" },
      },
      text = "Search the barrel of fish under the stairs.",
      trackerValue = 9,
    },
    {
      id = "s10546",
      dialog = { "What should we do?" },
      text = "Progress through the dialogue with Violet. (Chat 2)",
      trackerValue = 10,
    },
    {
      id = "s10547",
      dialog = { "Any option" },
      highlights = {
        { id = 27389, coords = { 5153, 9623, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Exit the house and talk to Violet. (Chat ~)",
      trackerValue = 11,
    },
    {
      id = "s10548",
      highlights = {
        { id = 30761, coords = { 5152, 9617, 0 }, kind = "npc", name = "Snow imp" },
        { id = 30761, coords = { 5155, 9617, 0 }, kind = "npc", name = "Snow imp" },
      },
      text = "Talk to one of the snow imps.",
      trackerValue = 12,
    },
    { id = "s10549", text = "Go south to the abandoned farm.", trackerValue = 13 },
    {
      id = "s10550",
      highlights = {
        { coords = { 5023, 9937, 0 }, kind = "tile" },
      },
      text = "Open the chest by the door.",
      trackerValue = 14,
    },
    {
      id = "s10551",
      dialog = { "At least you got out before Christmas." },
      highlights = {
        { id = 30761, coords = { 5020, 9937, 0 }, kind = "npc", name = "Snow imp" },
      },
      text = "Proceed through dialogue with the snow imp follower (*whose name is randomly selected*). (Chat 3)",
      trackerValue = 15,
    },
    {
      id = "s10552",
      dialog = { "How can we help out?" },
      highlights = {
        { id = 27390, coords = { 5028, 9836, 0 }, kind = "npc", name = "Assistant Brad" },
      },
      text = "Talk to Assistant Brad, north-east of the burning Christmas tree. (Chat 1)",
      trackerValue = 16,
    },
    {
      id = "s10553",
      highlights = {
        { coords = { 4984, 9872, 0 }, kind = "tile" },
      },
      text = "Go north over the bridge, then west to the Christmas tree farm.",
      trackerValue = 17,
    },
    {
      id = "s10554",
      highlights = {
        { id = 27377, coords = { 4989, 9870, 0 }, kind = "npc", name = "Taylor (Violet is Blue Too)" },
      },
      text = "Talk to Taylor to the south-east.",
      trackerValue = 18,
    },
    {
      id = "s10555",
      highlights = {
        { coords = { 4974, 9873, 0 }, kind = "tile" },
      },
      text = "Inspect the wonky tree on the western side of the farm.",
      trackerValue = 19,
    },
    {
      id = "s10556",
      highlights = {
        { coords = { 5023, 9833, 0 }, kind = "tile" },
        { coords = { 5024, 9833, 0 }, kind = "tile" },
        { coords = { 5023, 9832, 0 }, kind = "tile" },
        { coords = { 5024, 9832, 0 }, kind = "tile" },
      },
      text = "Return to the town centre.",
      trackerValue = 20,
    },
    {
      id = "s10557",
      highlights = {
        { id = 27390, coords = { 5028, 9836, 0 }, kind = "npc", name = "Assistant Brad" },
      },
      text = "Talk to Assistant Brad.",
      trackerValue = 21,
    },
    {
      id = "s10558",
      highlights = {
        { id = 27391, coords = { 5028, 9828, 0 }, kind = "npc", name = "Assistant Susi" },
      },
      text = "Talk to Assistant Susi south-east of the wonky tree.",
      trackerValue = 22,
    },
    {
      id = "s10559",
      highlights = {
        { coords = { 5041, 9829, 0 }, kind = "tile" },
        { coords = { 5027, 9849, 0 }, kind = "tile" },
        { coords = { 5018, 9844, 0 }, kind = "tile" },
        { coords = { 5012, 9824, 0 }, kind = "tile" },
      },
      info = {
        "Southern side of the house east of the town centre.",
        "North-east of the town centre.",
        "North-west of the town centre.",
        '"The Mug-Inn" south-west of the town centre.',
      },
      text = "Knock on 4 doors around town for 4 piles of Christmas decorations:",
      trackerValue = 23,
    },
    {
      id = "s10560",
      highlights = {
        { id = 27391, coords = { 5028, 9828, 0 }, kind = "npc", name = "Assistant Susi" },
      },
      text = "Talk to Assistant Susi.",
      trackerValue = 24,
    },
    {
      id = "s10561",
      highlights = {
        { coords = { 5028, 9839, 0 }, kind = "tile" },
        { coords = { 5018, 9850, 0 }, kind = "tile" },
        { coords = { 5036, 9828, 0 }, kind = "tile" },
        { coords = { 5022, 9825, 0 }, kind = "tile" },
        { coords = { 5028, 9814, 0 }, kind = "tile" },
      },
      text = "Decorate 5 lampposts: 4 around the centre. 1 further south, on the path to the hill.",
      trackerValue = 25,
    },
    {
      id = "s10562",
      highlights = {
        { coords = { 5027, 9849, 0 }, kind = "tile" },
        { coords = { 5018, 9844, 0 }, kind = "tile" },
        { coords = { 5041, 9829, 0 }, kind = "tile" },
        { coords = { 5012, 9824, 0 }, kind = "tile" },
      },
      info = {
        "Southern side of the house east of the town centre.",
        "North-east of the town centre.",
        "North-west of the town centre.",
        '"The Mug-Inn" south-west of the town centre.',
      },
      text = "Decorate 4 houses by using the same door that you knocked on before:",
      trackerValue = 26,
    },
    {
      id = "s10563",
      highlights = {
        { id = 27391, coords = { 5028, 9828, 0 }, kind = "npc", name = "Assistant Susi" },
      },
      text = "Talk to Assistant Susi.",
      trackerValue = 27,
    },
    {
      id = "s10564",
      highlights = {
        { id = 27392, coords = { 5018, 9836, 0 }, kind = "npc", name = "Assistant Timothy" },
      },
      text = "Talk to Assistant Timothy north-west of the wonky tree.",
      trackerValue = 28,
    },
    {
      id = "s10565",
      highlights = {
        { id = 27383, coords = { 5023, 9838, 0 }, kind = "npc", name = "Posty" },
      },
      text = "Talk to Posty, who appears north of the wonky tree.",
      trackerValue = 29,
    },
    {
      id = "s10566",
      highlights = {
        {
          id = 50000,
          coords = { 5009, 9836, 0 },
          kind = "npc",
          name = "Elizabeth (Violet is Blue Too)",
        },
      },
      text = "Talk to the children around the town in the following order: Elizabeth, west of the wonky tree.",
      trackerValue = 30,
    },
    {
      id = "s10567",
      highlights = {
        { id = 50000, coords = { 5035, 9837, 0 }, kind = "npc", name = "Peter (Violet is Blue Too)" },
      },
      text = "Peter, east of the tree.",
      trackerValue = 31,
    },
    {
      id = "s10568",
      highlights = {
        { id = 27386, coords = { 5049, 9813, 0 }, kind = "npc", name = "Mozzie" },
      },
      text = "Mozzie, in the south-eastern part of the town.",
      trackerValue = 32,
    },
    {
      id = "s10569",
      highlights = {
        { id = 27387, coords = { 5026, 9806, 0 }, kind = "npc", name = "Neal" },
      },
      text = "Neal in the house on the hill in the southern part of the town.",
      trackerValue = 33,
    },
    {
      id = "s10570",
      highlights = {
        { coords = { 5029, 9804, 0 }, kind = "tile" },
      },
      text = "Take Santa's 'naughty or nice' list outside the eastern window of the house.",
      trackerValue = 34,
    },
    {
      id = "s10571",
      highlights = {
        { id = 27383, coords = { 5023, 9838, 0 }, kind = "npc", name = "Posty" },
      },
      text = "Talk to Posty north of the wonky tree.",
      trackerValue = 35,
    },
    {
      id = "s10572",
      highlights = {
        { id = 30761, coords = { 5024, 9837, 0 }, kind = "npc", name = "Snow imp" },
      },
      text = "Talk to the named snow imp (*last name Claus*) north of the wonky tree.",
      trackerValue = 36,
    },
    {
      id = "s10573",
      highlights = {
        { id = 27394, coords = { 5017, 9828, 0 }, kind = "npc", name = "Hal the snow impling" },
      },
      text = "Talk to Hal the snow impling just south-west of the wonky tree.",
      trackerValue = 37,
    },
    {
      id = "s10574",
      highlights = {
        { coords = { 5023, 9810, 0 }, kind = "tile" },
        { coords = { 5024, 9810, 0 }, kind = "tile" },
        { coords = { 5023, 9811, 0 }, kind = "tile" },
        { coords = { 5024, 9811, 0 }, kind = "tile" },
      },
      text = "Go up the southern hill without going inside the house and launch the snow impling from your backpack three times.",
      trackerValue = 38,
    },
    {
      id = "s10575",
      highlights = {
        { coords = { 5023, 9833, 0 }, kind = "tile" },
      },
      text = "Admire the wonky tree.",
      trackerValue = 39,
    },
    {
      id = "s10576",
      highlights = {
        { id = 50000, coords = { 5024, 9836, 0 }, kind = "npc", name = "Snow imp (follower)" },
        { id = 27389, coords = { 5025, 9836, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Talk to the named snow imp or Violet.",
      trackerValue = 40,
    },
    {
      id = "s10577",
      highlights = {
        { id = 27389, coords = { 5153, 9951, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Talk to Violet.",
      trackerValue = 41,
    },
    {
      id = "s10578",
      highlights = {
        { coords = { 5153, 9952, 0 }, kind = "tile" },
      },
      text = "Knock on the door.",
      trackerValue = 42,
    },
    {
      id = "s10579",
      highlights = {
        { id = 50000, coords = { 5148, 9959, 0 }, kind = "npc", name = "Betty (Violet is Blue)" },
        { id = 50001, coords = { 5152, 9959, 0 }, kind = "npc", name = "Trevor (Violet is Blue)" },
      },
      text = "Talk to Betty or Trevor.",
      trackerValue = 43,
    },
    { id = "s10580", text = "Quest complete!", trackerValue = 44 },
  },
  spec = "1.0",
}
