return {
  id = "calloftheancestors",
  title = "Call of the Ancestors",
  members = true,
  questPoints = 1,
  rewards = {
    other = { "1,000 Magic XP", "Goebie warpaint overrides", "Goebie weapon overrides", "3 Liberation of Mazcab reroll tokens" },
  },
  steps = {
    {
      id = "s1008",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 21822, coords = { 3106, 2850, 0 }, kind = "npc", name = "Tunks" },
      },
      info = {
        "The Liberation of Mazcab grouping teleport may be helpful for a few parts of this quest. Especially if you lack reputation.",
      },
      text = "Talk to Tunks at the desert goebie camp, north-west of the Menaphos gates. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s1009",
      highlights = {
        { coords = { 4374, 786, 0 }, kind = "tile" },
      },
      text = "Go through the world window to the south, then run north and east to Kanatah.",
      trackerValue = 1,
    },
    {
      id = "s1010",
      dialog = {
        "I've simply come to help.",
        "Talk about Call of the Ancestors.",
        "The airut are gathering to completely wipe out Kanatah.",
        "Ok, I'm done talking. What do I need to do?",
      },
      highlights = {
        { id = 21399, coords = { 4376, 793, 0 }, kind = "npc", name = "Acca Kanatah" },
      },
      text = "Talk to Acca Kanatah. (Chat 2-1-2-2)",
      trackerValue = 2,
    },
    {
      id = "s1011",
      dialog = { "No problem." },
      highlights = {
        { id = 21822, coords = { 4401, 781, 0 }, kind = "npc", name = "Tunks" },
      },
      info = { "If you have a pet, dismiss it" },
      text = "Go east to the beach and talk to Tunks for a cutscene. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s1012",
      highlights = {
        { coords = { 4846, 869, 0 }, kind = "tile" },
      },
      text = "Jump over the chasm and collect the bundle of logs.",
      trackerValue = 4,
    },
    {
      id = "s1013",
      highlights = {
        { coords = { 4817, 866, 0 }, kind = "tile" },
        { coords = { 4817, 872, 0 }, kind = "tile" },
      },
      text = "Headbutt the cracked wall. Control Peck by clicking on him and squeeze through the hole. Gather the bundle of logs.",
      trackerValue = 5,
    },
    {
      id = "s1014",
      dialog = { "Talk about Call of the Ancestors.", "Great, where do I get more?" },
      highlights = {
        { id = 21399, coords = { 4376, 793, 0 }, kind = "npc", name = "Acca Kanatah" },
      },
      text = "Talk to Acca Kanatah. (Chat 1-2)",
      trackerValue = 6,
    },
    {
      id = "s1015",
      dialog = { "Enter Nemi Forest for Call of the Ancestors." },
      highlights = {
        { coords = { 4207, 788, 0 }, kind = "tile" },
      },
      info = { "Talk to Mazcab guide by the city entrance to get to Nemi Forest faster, if you have the reputation. (Chat 2)" },
      text = "Enter Nemi Forest, to the west of Mazcab. Select the correct option on the chatbox when entering the Forest. (Chat 1)",
      trackerValue = 7,
    },
    {
      id = "s1016",
      dialog = { "Acca Kanatah needs to create more poison.", "Friend?", "Looks like we're visiting a temple then." },
      highlights = {
        { id = 21826, coords = { 4703, 803, 0 }, kind = "npc", name = "Ancient goebie" },
      },
      text = "Talk to the Ancient goebie (Chat 1-1-1)",
      trackerValue = 8,
    },
    {
      id = "s1017",
      highlights = {
        { id = 21829, coords = { 4914, 722, 0 }, kind = "npc", name = "Xinachto" },
      },
      text = "Enter the temple to the north, then talk to Xinachto (Chat 1-1-2-3-4-5)",
      trackerValue = 9,
    },
    {
      id = "s1018",
      highlights = {
        { coords = { 4905, 722, 0 }, kind = "tile" },
      },
      text = "Enter the first door on the western wall.",
      trackerValue = 10,
    },
    {
      id = "s1019",
      highlights = {
        { coords = { 4875, 709, 0 }, kind = "tile" },
        { coords = { 4877, 709, 0 }, kind = "tile" },
        { coords = { 4879, 709, 0 }, kind = "tile" },
        { coords = { 4873, 709, 0 }, kind = "tile" },
      },
      info = {
        "Step on the second tile from the west.",
        "Then the one east of it.",
        "Then the easternmost one.",
        "Then the westernmost one. Do not step on a pressure plate twice",
      },
      text = "Control Lunch Headbutt the crack on the West wall. Read Additional Information for the Puzzle Pattern.",
      trackerValue = 11,
    },
    {
      id = "s1020",
      highlights = {
        { coords = { 4879, 714, 0 }, kind = "tile" },
        { coords = { 4877, 714, 0 }, kind = "tile" },
        { coords = { 4873, 714, 0 }, kind = "tile" },
        { coords = { 4875, 714, 0 }, kind = "tile" },
      },
      info = {
        "Then press the easternmost pressure plate",
        "Then one west of it",
        "Then the westernmost pressure plate",
        "Then the remaining one to the east of it.",
      },
      text = "Control Tunks, Jump over the chasm. Read Additional Information for the Puzzle Pattern.",
      trackerValue = 12,
    },
    {
      id = "s1021",
      highlights = {
        { coords = { 4873, 709, 0 }, kind = "tile" },
      },
      text = "Control Lunch. Then step on the westernmost plate.",
      trackerValue = 13,
    },
    {
      id = "s1022",
      highlights = {
        { coords = { 4870, 709, 0 }, kind = "tile" },
        { coords = { 4869, 721, 0 }, kind = "tile" },
        { coords = { 4880, 721, 0 }, kind = "tile" },
      },
      text = "Control Peck. Squeeze through the small gap you just opened, and the one to the north, then investigate the magic.",
      trackerValue = 14,
    },
    {
      id = "s1023",
      highlights = {
        { coords = { 4875, 707, 0 }, kind = "tile" },
      },
      text = "To exit, control Lunch and exit the southern door.",
      trackerValue = 15,
    },
    {
      id = "s1024",
      highlights = {
        { coords = { 4923, 722, 0 }, kind = "tile" },
      },
      text = "Enter the door on the eastern wall.",
      trackerValue = 16,
    },
    {
      id = "s1025",
      highlights = {
        { coords = { 4911, 749, 0 }, kind = "tile" },
      },
      text = "Control Tunks and jump over the chasm to the north once.",
      trackerValue = 17,
    },
    {
      id = "s1026",
      highlights = {
        { coords = { 4908, 746, 0 }, kind = "tile" },
      },
      text = "Control Lunch at the entrance and headbutt the cracked wall to the west.",
      trackerValue = 18,
    },
    {
      id = "s1027",
      highlights = {
        { coords = { 4908, 746, 0 }, kind = "tile" },
        { coords = { 4904, 746, 0 }, kind = "tile" },
      },
      text = "Control Peck, squeeze through, and pull the lever.",
      trackerValue = 19,
    },
    {
      id = "s1028",
      highlights = {
        { coords = { 4921, 755, 0 }, kind = "tile" },
      },
      text = "Control Lunch and push the heavy block onto the north-eastern pressure plate.",
      trackerValue = 20,
    },
    {
      id = "s1029",
      highlights = {
        { coords = { 4906, 753, 0 }, kind = "tile" },
      },
      text = "Control Tunks and stand on the pressure plate on the centre platform.",
      trackerValue = 21,
    },
    {
      id = "s1030",
      highlights = {
        { coords = { 4921, 760, 0 }, kind = "tile" },
      },
      text = "Control Lunch and pull the heavy block onto the south-eastern pressure plate. Walk around to stand on the north-eastern pressure plate.",
      trackerValue = 22,
    },
    {
      id = "s1031",
      highlights = {
        { coords = { 4912, 760, 0 }, kind = "tile" },
      },
      text = "Control Tunks, jump the chasm north and stand on one of the north-western pressure plates.",
      trackerValue = 23,
    },
    {
      id = "s1032",
      highlights = {
        { coords = { 4908, 760, 0 }, kind = "tile" },
      },
      text = "Control Peck and squeeze through the north-western gap.",
      trackerValue = 24,
    },
    {
      id = "s1033",
      highlights = {
        { coords = { 4914, 760, 0 }, kind = "tile" },
      },
      text = "Control Lunch, and walk past the three pillars and stand on one of the north-western pressure plates.",
      trackerValue = 25,
    },
    {
      id = "s1034",
      highlights = {
        { coords = { 4904, 760, 0 }, kind = "tile" },
        { coords = { 4907, 760, 0 }, kind = "tile" },
        { coords = { 4913, 765, 0 }, kind = "tile" },
      },
      text = "Control Peck and pull the lever, squeeze back through the gap and investigate the magic.",
      trackerValue = 26,
    },
    {
      id = "s1035",
      highlights = {
        { coords = { 4913, 744, 0 }, kind = "tile" },
      },
      text = "To exit, go through the southern door as any of the goebies.",
      trackerValue = 27,
    },
    {
      id = "s1036",
      highlights = {
        { coords = { 4914, 733, 0 }, kind = "tile" },
      },
      text = "Enter the door on the northern wall.",
      trackerValue = 28,
    },
    {
      id = "s1037",
      highlights = {
        { coords = { 4876, 736, 0 }, kind = "tile" },
      },
      text = "Control Lunch and headbutt the western wall.",
      trackerValue = 29,
    },
    {
      id = "s1038",
      highlights = {
        { coords = { 4876, 736, 0 }, kind = "tile" },
        { coords = { 4867, 736, 0 }, kind = "tile" },
      },
      info = {
        "For these next instructions, Lunch needs to be placed in the correct positions after Tunks.",
        "Also, you can pull the lever as many times as you like to reveal the pressure plate if you forgot.",
      },
      text = "Control Peck and squeeze through. Pull the lever to reveal a pressure plate - remember the position and type.",
      trackerValue = 30,
    },
    {
      id = "s1039",
      highlights = {
        { coords = { 4881, 746, 0 }, kind = "tile" },
      },
      text = "Control Tunks and step on the pressure plate (jumping chasm) revealed in the centre of the room",
      trackerValue = 31,
    },
    {
      id = "s1040",
      highlights = {
        { coords = { 4884, 741, 0 }, kind = "tile" },
      },
      text = "Control Lunch then step on the same pressure which was revealed (the bigger version).",
      trackerValue = 32,
    },
    {
      id = "s1041",
      highlights = {
        { coords = { 4870, 757, 0 }, kind = "tile" },
      },
      text = "Control Peck and go north. Pull the next lever.",
      trackerValue = 33,
    },
    {
      id = "s1042",
      highlights = {
        { coords = { 4879, 746, 0 }, kind = "tile" },
        { coords = { 4881, 744, 0 }, kind = "tile" },
        { coords = { 4884, 741, 0 }, kind = "tile" },
        { coords = { 4876, 749, 0 }, kind = "tile" },
      },
      info = { "since there are two pressure plates, do one at a time." },
      text = "Remember to put Tunks on the tile first, then Lunch 2nd. Do this for both tiles.",
      trackerValue = 34,
    },
    {
      id = "s1043",
      highlights = {
        { coords = { 4893, 754, 0 }, kind = "tile" },
      },
      text = "Pull the third lever, and repeat the previous steps for three pressure plates.",
      trackerValue = 35,
    },
    {
      id = "s1044",
      highlights = {
        { coords = { 4880, 746, 0 }, kind = "tile" },
        { coords = { 4876, 741, 0 }, kind = "tile" },
        { coords = { 4880, 744, 0 }, kind = "tile" },
        { coords = { 4876, 749, 0 }, kind = "tile" },
        { coords = { 4879, 744, 0 }, kind = "tile" },
        { coords = { 4884, 741, 0 }, kind = "tile" },
      },
      text = "Move Tunks first, Then Lunch as before on the second lever.",
      trackerValue = 36,
    },
    {
      id = "s1045",
      highlights = {
        { coords = { 4890, 733, 0 }, kind = "tile" },
        { coords = { 4879, 746, 0 }, kind = "tile" },
        { coords = { 4876, 741, 0 }, kind = "tile" },
        { coords = { 4881, 746, 0 }, kind = "tile" },
        { coords = { 4884, 741, 0 }, kind = "tile" },
        { coords = { 4881, 745, 0 }, kind = "tile" },
        { coords = { 4884, 749, 0 }, kind = "tile" },
        { coords = { 4881, 744, 0 }, kind = "tile" },
        { coords = { 4876, 749, 0 }, kind = "tile" },
      },
      text = "Then do the same thing for the final lever.",
      trackerValue = 37,
    },
    {
      id = "s1046",
      highlights = {
        { coords = { 4880, 735, 0 }, kind = "tile" },
      },
      text = "Investigate the magic as Peck, then exit the southern door.",
      trackerValue = 38,
    },
    {
      id = "s1047",
      dialog = { "Why is Xinchto allowing this to happen?", "You're right, break the shackles!" },
      highlights = {
        { id = 21829, coords = { 4914, 722, 0 }, kind = "npc", name = "Xinachto" },
      },
      text = "Talk to Xinachto, break the shackle. (Chat 4-2)",
      trackerValue = 39,
    },
    {
      id = "s1048",
      highlights = {
        { coords = { 4914, 707, 0 }, kind = "tile" },
      },
      text = "Go outside through the southern door.",
      trackerValue = 40,
    },
    {
      id = "s1049",
      highlights = {
        { id = 21826, coords = { 4703, 803, 0 }, kind = "npc", name = "Ancient goebie" },
      },
      text = "Talk to the Ancient goebie.",
      trackerValue = 41,
    },
    {
      id = "s1050",
      highlights = {
        { coords = { 4694, 786, 0 }, kind = "tile" },
      },
      info = { "If you fail, speak to the Ancient goebie to start the waves again." },
      text = "Kill the waves of Airut and chargers by clicking on the ground to attack.",
      trackerValue = 42,
    },
    {
      id = "s1051",
      highlights = {
        { id = 21826, coords = { 4703, 803, 0 }, kind = "npc", name = "Ancient goebie" },
      },
      text = "Talk to the Ancient goebie for the poison stalk.",
      trackerValue = 43,
    },
    {
      id = "s1052",
      highlights = {
        { coords = { 4729, 782, 0 }, kind = "tile" },
      },
      text = "Run south-east to exit the 'Nemi forest'.",
      trackerValue = 44,
    },
    {
      id = "s1053",
      dialog = {
        "Talk about Call of the Ancestors.",
        "I found the poison.",
        "We explored a lost temple, freed a spirit and used forgotten magic to defeat airut.",
      },
      highlights = {
        { id = 21399, coords = { 4376, 793, 0 }, kind = "npc", name = "Acca Kanatah" },
      },
      info = { "Talk to Mazcab guide outside Nemi Forest to return quickly to Acca Kanatah if you have the reputation. (Chat 4)" },
      text = "Run east and talk to Acca Kanatah. (Chat 1-1-3)",
      trackerValue = 45,
    },
    { id = "s1054", text = "Quest complete!", trackerValue = 46 },
  },
  spec = "1.0",
}
