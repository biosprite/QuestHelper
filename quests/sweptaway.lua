return {
  id = "sweptaway",
  title = "Swept Away",
  members = false,
  questPoints = 2,
  recommended = {
    items = {
      { name = "Active lodestones in Draynor Village and Port Sarim" }
    }
  },
  rewards = { other = { "Access to 10 portions of XP-giving goulash", "Broomstick" } },
  steps = {
    {
      id = "s8098",
      dialog = { "Oo, something smells rather...interesting!", "Is there any way I could help?", "Accept Quest", "Sure, I can do that for you." },
      highlights = {
        { id = 15848, coords = { 3082, 3298, 0 }, kind = "npc", name = "Maggie" }
      },
      text = "Talk to Maggie who is located just west of the Draynor Village (lodestone: Draynor) lodestone (Chat 1-1-OK-1)",
      trackerValue = 0
    },
    {
      id = "s8099",
      dialog = { "Talk to Betty about Swept Away." },
      highlights = {
        { id = 27375, coords = { 3012, 3259, 0 }, kind = "npc", name = "Betty" }
      },
      text = "Talk to Betty in furthest north-western house in Port Sarim (lodestone: Port Sarim). (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s8100",
      highlights = {
        { coords = { 3014, 3257, 0 }, kind = "tile" }
      },
      text = "Enter the trapdoor in the south-east corner of the house.",
      trackerValue = 2
    },
    {
      id = "s8101",
      dialog = { "I need to retrieve Betty's wand." },
      highlights = {
        { id = 8206, coords = { 3222, 4523, 0 }, kind = "npc", name = "Lottie" }
      },
      text = "Talk to Lottie. (Chat 2)",
      trackerValue = 3
    },
    {
      id = "s8102",
      highlights = {
        { id = 8211, coords = { 3230, 4514, 0 }, kind = "npc", name = "Blackbird" },
        { coords = { 3229, 4512, 0 }, kind = "tile" },
        { coords = { 3230, 4512, 0 }, kind = "tile" },
        { coords = { 3231, 4512, 0 }, kind = "tile" },
        { coords = { 3229, 4513, 0 }, kind = "tile" },
        { coords = { 3230, 4513, 0 }, kind = "tile" },
        { coords = { 3231, 4513, 0 }, kind = "tile" },
        { coords = { 3229, 4514, 0 }, kind = "tile" },
        { coords = { 3230, 4514, 0 }, kind = "tile" },
        { coords = { 3231, 4514, 0 }, kind = "tile" },
        { coords = { 3229, 4522, 0 }, kind = "tile" },
        { coords = { 3230, 4522, 0 }, kind = "tile" },
        { coords = { 3231, 4522, 0 }, kind = "tile" },
        { coords = { 3229, 4523, 0 }, kind = "tile" },
        { coords = { 3230, 4523, 0 }, kind = "tile" },
        { coords = { 3231, 4523, 0 }, kind = "tile" },
        { coords = { 3229, 4524, 0 }, kind = "tile" },
        { coords = { 3230, 4524, 0 }, kind = "tile" },
        { coords = { 3231, 4524, 0 }, kind = "tile" }
      },
      text = "Put the blackbird in the holding pen.",
      trackerValue = 4
    },
    {
      id = "s8103",
      highlights = {
        { coords = { 3229, 4512, 0 }, kind = "tile" },
        { coords = { 3230, 4512, 0 }, kind = "tile" },
        { coords = { 3231, 4512, 0 }, kind = "tile" },
        { coords = { 3229, 4513, 0 }, kind = "tile" },
        { coords = { 3230, 4513, 0 }, kind = "tile" },
        { coords = { 3231, 4513, 0 }, kind = "tile" },
        { coords = { 3229, 4514, 0 }, kind = "tile" },
        { coords = { 3230, 4514, 0 }, kind = "tile" },
        { coords = { 3231, 4514, 0 }, kind = "tile" },
        { coords = { 3229, 4503, 0 }, kind = "tile" },
        { coords = { 3230, 4503, 0 }, kind = "tile" },
        { coords = { 3231, 4503, 0 }, kind = "tile" },
        { coords = { 3229, 4504, 0 }, kind = "tile" },
        { coords = { 3230, 4504, 0 }, kind = "tile" },
        { coords = { 3231, 4504, 0 }, kind = "tile" },
        { coords = { 3229, 4505, 0 }, kind = "tile" },
        { coords = { 3230, 4505, 0 }, kind = "tile" },
        { coords = { 3231, 4505, 0 }, kind = "tile" }
      },
      text = "Put the rat in the blackbird pen.",
      trackerValue = 5
    },
    {
      id = "s8104",
      highlights = {
        { coords = { 3229, 4503, 0 }, kind = "tile" },
        { coords = { 3230, 4503, 0 }, kind = "tile" },
        { coords = { 3231, 4503, 0 }, kind = "tile" },
        { coords = { 3229, 4504, 0 }, kind = "tile" },
        { coords = { 3230, 4504, 0 }, kind = "tile" },
        { coords = { 3231, 4504, 0 }, kind = "tile" },
        { coords = { 3229, 4505, 0 }, kind = "tile" },
        { coords = { 3230, 4505, 0 }, kind = "tile" },
        { coords = { 3231, 4505, 0 }, kind = "tile" },
        { coords = { 3238, 4503, 0 }, kind = "tile" },
        { coords = { 3239, 4503, 0 }, kind = "tile" },
        { coords = { 3240, 4503, 0 }, kind = "tile" },
        { coords = { 3238, 4504, 0 }, kind = "tile" },
        { coords = { 3239, 4504, 0 }, kind = "tile" },
        { coords = { 3240, 4504, 0 }, kind = "tile" },
        { coords = { 3238, 4505, 0 }, kind = "tile" },
        { coords = { 3239, 4505, 0 }, kind = "tile" },
        { coords = { 3240, 4505, 0 }, kind = "tile" }
      },
      text = "Put the spider in the spiders pen.",
      trackerValue = 6
    },
    {
      id = "s8105",
      highlights = {
        { coords = { 3238, 4512, 0 }, kind = "tile" },
        { coords = { 3239, 4512, 0 }, kind = "tile" },
        { coords = { 3240, 4512, 0 }, kind = "tile" },
        { coords = { 3238, 4513, 0 }, kind = "tile" },
        { coords = { 3239, 4513, 0 }, kind = "tile" },
        { coords = { 3240, 4513, 0 }, kind = "tile" },
        { coords = { 3238, 4514, 0 }, kind = "tile" },
        { coords = { 3239, 4514, 0 }, kind = "tile" },
        { coords = { 3240, 4514, 0 }, kind = "tile" },
        { coords = { 3238, 4503, 0 }, kind = "tile" },
        { coords = { 3239, 4503, 0 }, kind = "tile" },
        { coords = { 3240, 4503, 0 }, kind = "tile" },
        { coords = { 3238, 4504, 0 }, kind = "tile" },
        { coords = { 3239, 4504, 0 }, kind = "tile" },
        { coords = { 3240, 4504, 0 }, kind = "tile" },
        { coords = { 3238, 4505, 0 }, kind = "tile" },
        { coords = { 3239, 4505, 0 }, kind = "tile" },
        { coords = { 3240, 4505, 0 }, kind = "tile" }
      },
      text = "Put the lizard in the reptiles pen.",
      trackerValue = 7
    },
    {
      id = "s8106",
      highlights = {
        { coords = { 3229, 4512, 0 }, kind = "tile" },
        { coords = { 3230, 4512, 0 }, kind = "tile" },
        { coords = { 3231, 4512, 0 }, kind = "tile" },
        { coords = { 3229, 4513, 0 }, kind = "tile" },
        { coords = { 3230, 4513, 0 }, kind = "tile" },
        { coords = { 3231, 4513, 0 }, kind = "tile" },
        { coords = { 3229, 4514, 0 }, kind = "tile" },
        { coords = { 3230, 4514, 0 }, kind = "tile" },
        { coords = { 3231, 4514, 0 }, kind = "tile" },
        { coords = { 3238, 4512, 0 }, kind = "tile" },
        { coords = { 3239, 4512, 0 }, kind = "tile" },
        { coords = { 3240, 4512, 0 }, kind = "tile" },
        { coords = { 3238, 4513, 0 }, kind = "tile" },
        { coords = { 3239, 4513, 0 }, kind = "tile" },
        { coords = { 3240, 4513, 0 }, kind = "tile" },
        { coords = { 3238, 4514, 0 }, kind = "tile" },
        { coords = { 3239, 4514, 0 }, kind = "tile" },
        { coords = { 3240, 4514, 0 }, kind = "tile" }
      },
      text = "Put the rat in the rat pen.",
      trackerValue = 8
    },
    {
      id = "s8107",
      highlights = {
        { id = 8211, coords = { 3230, 4523, 0 }, kind = "npc", name = "Blackbird" },
        { coords = { 3229, 4512, 0 }, kind = "tile" },
        { coords = { 3230, 4512, 0 }, kind = "tile" },
        { coords = { 3231, 4512, 0 }, kind = "tile" },
        { coords = { 3229, 4513, 0 }, kind = "tile" },
        { coords = { 3230, 4513, 0 }, kind = "tile" },
        { coords = { 3231, 4513, 0 }, kind = "tile" },
        { coords = { 3229, 4514, 0 }, kind = "tile" },
        { coords = { 3230, 4514, 0 }, kind = "tile" },
        { coords = { 3231, 4514, 0 }, kind = "tile" },
        { coords = { 3229, 4522, 0 }, kind = "tile" },
        { coords = { 3230, 4522, 0 }, kind = "tile" },
        { coords = { 3231, 4522, 0 }, kind = "tile" },
        { coords = { 3229, 4523, 0 }, kind = "tile" },
        { coords = { 3230, 4523, 0 }, kind = "tile" },
        { coords = { 3231, 4523, 0 }, kind = "tile" },
        { coords = { 3229, 4524, 0 }, kind = "tile" },
        { coords = { 3230, 4524, 0 }, kind = "tile" },
        { coords = { 3231, 4524, 0 }, kind = "tile" }
      },
      text = "Put the blackbird in the blackbird pen.",
      trackerValue = 9
    },
    {
      id = "s8108",
      highlights = {
        { coords = { 3219, 4525, 0 }, kind = "tile" }
      },
      text = "Open and search the chest near the ladder you came from.",
      trackerValue = 10
    },
    {
      id = "s8109",
      dialog = { "Climb up the ladder and talk to Betty. (Chat 1)" },
      highlights = {
        { id = 27375, coords = { 3012, 3259, 0 }, kind = "npc", name = "Betty" },
        { coords = { 3219, 4522, 0 }, kind = "tile" }
      },
      text = "Climb up the ladder and talk to Betty. (Chat 1)",
      trackerValue = 11
    },
    {
      id = "s8110",
      highlights = {
        { id = 307, coords = { 2968, 3206, 0 }, kind = "npc", name = "Hetty" }
      },
      text = "Head to Rimmington (run west from Betty's shop in Port Sarim (lodestone: Port Sarim)).",
      trackerValue = 12
    },
    {
      id = "s8111",
      dialog = { "Talk about Swept Away." },
      highlights = {
        { id = 307, coords = { 2968, 3206, 0 }, kind = "npc", name = "Hetty" }
      },
      text = "Talk to Hetty. (Chat 2)",
      trackerValue = 13
    },
    {
      id = "s8112",
      highlights = {
        { coords = { 2967, 3201, 0 }, kind = "tile" }
      },
      text = "Enter the trapdoor just south of her house.",
      trackerValue = 14
    },
    {
      id = "s8113",
      dialog = { "It's a deal." },
      highlights = {
        { id = 23169, coords = { 3167, 4516, 0 }, kind = "npc", name = "Gus" }
      },
      text = "Talk to Gus. (Chat 1)",
      trackerValue = 15
    },
    {
      id = "s8114",
      highlights = {
        { coords = { 3170, 4520, 0 }, kind = "tile" },
        { coords = { 3171, 4520, 0 }, kind = "tile" },
        { coords = { 3170, 4521, 0 }, kind = "tile" },
        { coords = { 3171, 4521, 0 }, kind = "tile" }
      },
      text = "Take from the crate that's labelled \"Newts and Toads\".",
      trackerValue = 16
    },
    {
      id = "s8115",
      highlights = {
        { coords = { 3170, 4520, 0 }, kind = "tile" },
        { coords = { 3171, 4520, 0 }, kind = "tile" },
        { coords = { 3170, 4521, 0 }, kind = "tile" },
        { coords = { 3171, 4521, 0 }, kind = "tile" }
      },
      info = { "ie if you pulled a newt, put a newt label on the box" },
      text = "Place the label of t*he creature you removed* on that box.",
      trackerValue = 17
    },
    {
      id = "s8116",
      highlights = {
        { coords = { 3166, 4520, 0 }, kind = "tile" },
        { coords = { 3167, 4520, 0 }, kind = "tile" },
        { coords = { 3166, 4521, 0 }, kind = "tile" },
        { coords = { 3167, 4521, 0 }, kind = "tile" },
        { coords = { 3162, 4520, 0 }, kind = "tile" },
        { coords = { 3163, 4520, 0 }, kind = "tile" },
        { coords = { 3162, 4521, 0 }, kind = "tile" },
        { coords = { 3163, 4521, 0 }, kind = "tile" }
      },
      text = "If you placed the \"Newts\" label previously, place the \"Toads\" label on the \"Newts\" crate. Otherwise place the \"Newts\" label on the \"Toads\" crate.",
      trackerValue = 18
    },
    {
      id = "s8117",
      highlights = {
        { id = 23170, coords = { 3167, 4516, 0 }, kind = "npc", name = "Gus" }
      },
      text = "Place the remaining label on the last box and talk to Gus.",
      trackerValue = 19
    },
    { id = "s8118", text = "Take a newt from the newt crate.", trackerValue = 20 },
    {
      id = "s8119",
      dialog = { "Talk about Swept Away." },
      highlights = {
        { id = 307, coords = { 2968, 3206, 0 }, kind = "npc", name = "Hetty" }
      },
      text = "Talk to Hetty upstairs. (Chat 2)",
      trackerValue = 21
    },
    { id = "s8120", text = "Use the ointment on the broom.", trackerValue = 22 },
    {
      id = "s8121",
      dialog = { "Talk about Swept Away.", "Yes, I'm ready to go now." },
      highlights = {
        { id = 8207, coords = { 3085, 3260, 0 }, kind = "npc", name = "Aggie" }
      },
      info = { "You will get teleported to a new area." },
      text = "Talk to Aggie in Draynor Village (lodestone: Draynor). (Chat 2-1)",
      trackerValue = 23
    },
    {
      id = "s8122",
      highlights = {
        { id = 8207, coords = { 3289, 4515, 0 }, kind = "npc", name = "Aggie" }
      },
      text = "Talk to Aggie again.",
      trackerValue = 24
    },
    {
      id = "s8123",
      highlights = {
        { coords = { 3294, 4515, 0 }, kind = "tile" },
        { coords = { 3295, 4515, 0 }, kind = "tile" },
        { coords = { 3291, 4513, 0 }, kind = "tile" },
        { coords = { 3298, 4515, 0 }, kind = "tile" },
        { coords = { 3299, 4515, 0 }, kind = "tile" },
        { coords = { 3291, 4513, 0 }, kind = "tile" },
        { coords = { 3292, 4514, 0 }, kind = "tile" },
        { coords = { 3294, 4513, 0 }, kind = "tile" },
        { coords = { 3293, 4514, 0 }, kind = "tile" },
        { coords = { 3295, 4513, 0 }, kind = "tile" },
        { coords = { 3296, 4514, 0 }, kind = "tile" },
        { coords = { 3298, 4513, 0 }, kind = "tile" },
        { coords = { 3297, 4514, 0 }, kind = "tile" },
        { coords = { 3299, 4513, 0 }, kind = "tile" },
        { coords = { 3300, 4514, 0 }, kind = "tile" },
        { coords = { 3292, 4512, 0 }, kind = "tile" },
        { coords = { 3293, 4512, 0 }, kind = "tile" },
        { coords = { 3296, 4512, 0 }, kind = "tile" },
        { coords = { 3297, 4512, 0 }, kind = "tile" },
        { coords = { 3289, 4510, 0 }, kind = "tile" },
        { coords = { 3290, 4511, 0 }, kind = "tile" },
        { coords = { 3292, 4510, 0 }, kind = "tile" },
        { coords = { 3291, 4511, 0 }, kind = "tile" },
        { coords = { 3293, 4510, 0 }, kind = "tile" },
        { coords = { 3294, 4511, 0 }, kind = "tile" },
        { coords = { 3296, 4510, 0 }, kind = "tile" },
        { coords = { 3295, 4511, 0 }, kind = "tile" },
        { coords = { 3297, 4510, 0 }, kind = "tile" },
        { coords = { 3298, 4511, 0 }, kind = "tile" },
        { coords = { 3290, 4509, 0 }, kind = "tile" },
        { coords = { 3291, 4509, 0 }, kind = "tile" },
        { coords = { 3294, 4509, 0 }, kind = "tile" },
        { coords = { 3295, 4509, 0 }, kind = "tile" }
      },
      text = "Complete the puzzle using this image",
      trackerValue = 25
    },
    {
      id = "s8124",
      dialog = { "I'd like to go back to Draynor, please." },
      highlights = {
        { id = 8207, coords = { 3289, 4515, 0 }, kind = "npc", name = "Aggie" }
      },
      text = "Talk to Aggie (Chat 3)",
      trackerValue = 26
    },
    {
      id = "s8125",
      dialog = { "I have good news for you.", "Of course I could." },
      highlights = {
        { id = 15848, coords = { 3082, 3298, 0 }, kind = "npc", name = "Maggie" }
      },
      text = "Talk to Maggie. (Chat 1-1)",
      trackerValue = 27
    },
    {
      id = "s8126",
      highlights = {
        { coords = { 3079, 3298, 0 }, kind = "tile" }
      },
      text = "Stir the cauldron with the broomstick.",
      trackerValue = 28
    },
    {
      id = "s8127",
      dialog = { "I've stirred the cauldron for you." },
      highlights = {
        { id = 15848, coords = { 3082, 3298, 0 }, kind = "npc", name = "Maggie" }
      },
      text = "Talk to Maggie. (Chat 1)",
      trackerValue = 29
    },
    {
      id = "s8128",
      info = { "If drinking the Goulash after the quest, you may want to disable the setting that destroys empty bowls when eating." },
      text = "Quest complete!",
      trackerValue = 30
    }
  },
  spec = "1.0"
}
