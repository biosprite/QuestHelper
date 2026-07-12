return {
  id = "backtomyroots",
  title = "Back to my Roots",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Agility", level = 55, text = "55 Agility" },
      { skill = "Farming", level = 53, text = "53 Farming" },
      { skill = "Slayer", level = 59, text = "59 Slayer" },
      { skill = "Woodcutting", level = 72, text = "72 Woodcutting" }
    },
    quests = {
      { title = "Lost City" },
      { title = "Nature Spirit" },
      { title = "Priest in Peril" },
      { title = "The Restless Ghost" },
      { title = "The Hand in the Sand" },
      { title = "One Small Favour" },
      { title = "Rune Mysteries" },
      { title = "Shilo Village" },
      { title = "Jungle Potion" },
      { title = "Druidic Ritual" },
      { title = "Tribal Totem" }
    }
  },
  itemsRequired = {
    {
      name = "Any hatchet on your tool belt or otherwise to fight with; rune hatchet or better (including Inferno adze) recommended."
    },
    { name = "A plant pot with soil" },
    { id = 1761,
      name = "Soft clay (to make the pot lid during the quest after talking to Wizard Cromperty; a bought pot lid or one that was made before the quest will not work)."
    },
    { id = 1931, name = "An empty pot (not a plant pot)" },
    { name = "A melee weapon if your axe is on your tool belt" }
  },
  recommended = {
    items = {
      { name = "Food" },
      { id = 10886,
        name = "Antipoison, anti-poison totem, poison purge aura or prayer book (for in the maze only)"
      },
      { name = "Wicked hood with Nature altar teleport (to teleport right to the vine maze)." }
    }
  },
  enemies = {
    { name = "Wild jade vine (level 72)" }
  },
  rewards = {
    other = { "24,000 Farming XP", "40,000 Woodcutting XP", "23,000 Slayer XP", "15,000 Agility XP", "Vine farming patch in Ardougne" }
  },
  steps = {
    {
      id = "s429",
      dialog = { "So... who are you?", "Do you need any help?", "Accept Quest" },
      highlights = {
        { id = 845, coords = { 2634, 3311, 0 }, kind = "npc", name = "Horacio" }
      },
      text = "*Right-click* talk to Horacio in East Ardougne (lodestone: Ardougne) and accept the quest. (Chat 2-2-OK)",
      trackerValue = 0
    },
    {
      id = "s430",
      dialog = { "Talk about Back to my Roots" },
      highlights = {
        { id = 2328, coords = { 2680, 3325, 0 }, kind = "npc", name = "Wizard Cromperty" }
      },
      text = "Talk to Wizard Cromperty in his house to the north-east of the market. (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s431",
      highlights = {
        { id = 843, coords = { 2645, 3271, 0 }, kind = "npc", name = "RPDT Employee" }
      },
      text = "Talk to an RPDT employee south of the southern bank in Ardougne (lodestone: Ardougne).",
      trackerValue = 2
    },
    {
      id = "s432",
      highlights = {
        { coords = { 2647, 3276, 0 }, kind = "tile" },
        { coords = { 2648, 3276, 0 }, kind = "tile" }
      },
      info = { "Keep The Wizards Hand for One Foot in the Grave (miniquest)" },
      text = "Open the smelly package on the table.",
      trackerValue = 3
    },
    {
      id = "s433",
      dialog = { "Talk about Back to my Roots" },
      highlights = {
        { id = 2328, coords = { 2680, 3325, 0 }, kind = "npc", name = "Wizard Cromperty" }
      },
      info = { "Keep The Wizards Hand for One Foot in the Grave (miniquest)" },
      text = "Return to Wizard Cromperty. (Chat 1)",
      trackerValue = 4
    },
    {
      id = "s434",
      highlights = {
        { coords = { 2585, 3327, 0 }, kind = "tile" },
        { coords = { 2587, 3327, 0 }, kind = "tile" },
        { coords = { 2588, 3327, 0 }, kind = "tile" }
      },
      info = { "Any pot lid acquired before this point will not work", "There's a pottery setup just north of Ardougne castle" },
      text = "Make a pot lid.",
      trackerValue = 5
    },
    {
      id = "s435",
      dialog = { "Talk about Back to my Roots" },
      highlights = {
        { id = 2328, coords = { 2680, 3325, 0 }, kind = "npc", name = "Wizard Cromperty" }
      },
      text = "Return to Wizard Cromperty. (Chat 1)",
      trackerValue = 6
    },
    {
      id = "s436",
      dialog = { "Talk about the Back to my Roots quest." },
      highlights = {
        { id = 2330, coords = { 2763, 3211, 0 }, kind = "npc", name = "Garth" }
      },
      text = "*Right-click* talk to Garth, the farmer located at the fruit tree patch in Brimhaven, north of the Karamja lodestone (lodestone: Karamja). (Chat 2)",
      trackerValue = 7
    },
    {
      id = "s437",
      highlights = {
        { coords = { 2887, 3006, 0 }, kind = "tile" }
      },
      info = { "Monsters in the maze drop body parts used in One Foot in the Grave. It is highly recommended to collect these during your time in the maze if you also plan to complete this quest." },
      text = "South-east of the nature altar, enter the maze by climbing the vine (north side). Do not leave the maze until you have followed all steps in this section",
      trackerValue = 8
    },
    {
      id = "s438",
      highlights = {
        { coords = { 2887, 3006, 0 }, kind = "tile" },
        { coords = { 2890, 3004, 0 }, kind = "tile" },
        { coords = { 2895, 2988, 0 }, kind = "tile" },
        { coords = { 2904, 2978, 0 }, kind = "tile" },
        { coords = { 2906, 2978, 0 }, kind = "tile" },
        { coords = { 2924, 2974, 0 }, kind = "tile" },
        { coords = { 2922, 2972, 0 }, kind = "tile" },
        { coords = { 2915, 2975, 0 }, kind = "tile" },
        { coords = { 2895, 2998, 0 }, kind = "tile" },
        { coords = { 2889, 3000, 0 }, kind = "tile" },
        { coords = { 2899, 2987, 0 }, kind = "tile" },
        { coords = { 2902, 2990, 0 }, kind = "tile" },
        { coords = { 2915, 2978, 0 }, kind = "tile" },
        { coords = { 2920, 2980, 0 }, kind = "tile" },
        { coords = { 2918, 2972, 0 }, kind = "tile" },
        { coords = { 2907, 2973, 0 }, kind = "tile" },
        { coords = { 2907, 2971, 0 }, kind = "tile" },
        { coords = { 2889, 2996, 0 }, kind = "tile" },
        { coords = { 2902, 2987, 0 }, kind = "tile" },
        { coords = { 2921, 2977, 0 }, kind = "tile" },
        { coords = { 2896, 2985, 0 }, kind = "tile" },
        { coords = { 2903, 2981, 0 }, kind = "tile" },
        { coords = { 2910, 2978, 0 }, kind = "tile" },
        { coords = { 2914, 2975, 0 }, kind = "tile" },
        { coords = { 2902, 2971, 0 }, kind = "tile" },
        { coords = { 2903, 2973, 0 }, kind = "tile" },
        { coords = { 2906, 2976, 0 }, kind = "tile" },
        { coords = { 2887, 3005, 0 }, kind = "tile" },
        { coords = { 2887, 3004, 0 }, kind = "tile" },
        { coords = { 2888, 3004, 0 }, kind = "tile" },
        { coords = { 2889, 3004, 0 }, kind = "tile" },
        { coords = { 2891, 3004, 0 }, kind = "tile" },
        { coords = { 2892, 3004, 0 }, kind = "tile" },
        { coords = { 2893, 3004, 0 }, kind = "tile" },
        { coords = { 2893, 3003, 0 }, kind = "tile" },
        { coords = { 2893, 3002, 0 }, kind = "tile" },
        { coords = { 2894, 3002, 0 }, kind = "tile" },
        { coords = { 2895, 3002, 0 }, kind = "tile" },
        { coords = { 2895, 3001, 0 }, kind = "tile" },
        { coords = { 2895, 3000, 0 }, kind = "tile" },
        { coords = { 2895, 2999, 0 }, kind = "tile" },
        { coords = { 2895, 2997, 0 }, kind = "tile" },
        { coords = { 2894, 2997, 0 }, kind = "tile" },
        { coords = { 2893, 2997, 0 }, kind = "tile" },
        { coords = { 2893, 2998, 0 }, kind = "tile" },
        { coords = { 2893, 2999, 0 }, kind = "tile" },
        { coords = { 2893, 3000, 0 }, kind = "tile" },
        { coords = { 2892, 3000, 0 }, kind = "tile" },
        { coords = { 2891, 3000, 0 }, kind = "tile" },
        { coords = { 2890, 3000, 0 }, kind = "tile" },
        { coords = { 2888, 3000, 0 }, kind = "tile" },
        { coords = { 2888, 2999, 0 }, kind = "tile" },
        { coords = { 2888, 2998, 0 }, kind = "tile" },
        { coords = { 2889, 2998, 0 }, kind = "tile" },
        { coords = { 2889, 2997, 0 }, kind = "tile" },
        { coords = { 2889, 2995, 0 }, kind = "tile" },
        { coords = { 2890, 2994, 0 }, kind = "tile" },
        { coords = { 2891, 2993, 0 }, kind = "tile" },
        { coords = { 2892, 2992, 0 }, kind = "tile" },
        { coords = { 2893, 2991, 0 }, kind = "tile" },
        { coords = { 2894, 2990, 0 }, kind = "tile" },
        { coords = { 2895, 2990, 0 }, kind = "tile" },
        { coords = { 2896, 2990, 0 }, kind = "tile" },
        { coords = { 2897, 2990, 0 }, kind = "tile" },
        { coords = { 2897, 2989, 0 }, kind = "tile" },
        { coords = { 2897, 2988, 0 }, kind = "tile" },
        { coords = { 2896, 2988, 0 }, kind = "tile" },
        { coords = { 2894, 2988, 0 }, kind = "tile" },
        { coords = { 2893, 2988, 0 }, kind = "tile" },
        { coords = { 2893, 2987, 0 }, kind = "tile" },
        { coords = { 2893, 2986, 0 }, kind = "tile" },
        { coords = { 2893, 2985, 0 }, kind = "tile" },
        { coords = { 2900, 2985, 0 }, kind = "tile" },
        { coords = { 2900, 2986, 0 }, kind = "tile" },
        { coords = { 2899, 2986, 0 }, kind = "tile" },
        { coords = { 2899, 2988, 0 }, kind = "tile" },
        { coords = { 2899, 2989, 0 }, kind = "tile" },
        { coords = { 2899, 2990, 0 }, kind = "tile" },
        { coords = { 2899, 2991, 0 }, kind = "tile" },
        { coords = { 2899, 2992, 0 }, kind = "tile" },
        { coords = { 2900, 2992, 0 }, kind = "tile" },
        { coords = { 2901, 2992, 0 }, kind = "tile" },
        { coords = { 2902, 2992, 0 }, kind = "tile" },
        { coords = { 2902, 2991, 0 }, kind = "tile" },
        { coords = { 2902, 2989, 0 }, kind = "tile" },
        { coords = { 2902, 2988, 0 }, kind = "tile" },
        { coords = { 2902, 2986, 0 }, kind = "tile" },
        { coords = { 2902, 2984, 0 }, kind = "tile" },
        { coords = { 2902, 2983, 0 }, kind = "tile" },
        { coords = { 2903, 2982, 0 }, kind = "tile" },
        { coords = { 2903, 2979, 0 }, kind = "tile" },
        { coords = { 2903, 2978, 0 }, kind = "tile" },
        { coords = { 2905, 2978, 0 }, kind = "tile" },
        { coords = { 2907, 2978, 0 }, kind = "tile" },
        { coords = { 2908, 2978, 0 }, kind = "tile" },
        { coords = { 2909, 2978, 0 }, kind = "tile" },
        { coords = { 2916, 2978, 0 }, kind = "tile" },
        { coords = { 2917, 2978, 0 }, kind = "tile" },
        { coords = { 2917, 2979, 0 }, kind = "tile" },
        { coords = { 2917, 2980, 0 }, kind = "tile" },
        { coords = { 2917, 2981, 0 }, kind = "tile" },
        { coords = { 2917, 2982, 0 }, kind = "tile" },
        { coords = { 2918, 2982, 0 }, kind = "tile" },
        { coords = { 2919, 2982, 0 }, kind = "tile" },
        { coords = { 2920, 2982, 0 }, kind = "tile" },
        { coords = { 2920, 2981, 0 }, kind = "tile" },
        { coords = { 2920, 2979, 0 }, kind = "tile" },
        { coords = { 2921, 2978, 0 }, kind = "tile" },
        { coords = { 2921, 2976, 0 }, kind = "tile" },
        { coords = { 2921, 2975, 0 }, kind = "tile" },
        { coords = { 2922, 2974, 0 }, kind = "tile" },
        { coords = { 2923, 2974, 0 }, kind = "tile" },
        { coords = { 2925, 2974, 0 }, kind = "tile" },
        { coords = { 2926, 2974, 0 }, kind = "tile" },
        { coords = { 2926, 2973, 0 }, kind = "tile" },
        { coords = { 2926, 2972, 0 }, kind = "tile" },
        { coords = { 2925, 2972, 0 }, kind = "tile" },
        { coords = { 2924, 2972, 0 }, kind = "tile" },
        { coords = { 2923, 2972, 0 }, kind = "tile" },
        { coords = { 2921, 2972, 0 }, kind = "tile" },
        { coords = { 2920, 2972, 0 }, kind = "tile" },
        { coords = { 2919, 2972, 0 }, kind = "tile" },
        { coords = { 2917, 2972, 0 }, kind = "tile" },
        { coords = { 2917, 2973, 0 }, kind = "tile" },
        { coords = { 2917, 2974, 0 }, kind = "tile" },
        { coords = { 2917, 2975, 0 }, kind = "tile" },
        { coords = { 2916, 2975, 0 }, kind = "tile" },
        { coords = { 2909, 2975, 0 }, kind = "tile" },
        { coords = { 2908, 2975, 0 }, kind = "tile" },
        { coords = { 2907, 2975, 0 }, kind = "tile" },
        { coords = { 2906, 2975, 0 }, kind = "tile" },
        { coords = { 2905, 2975, 0 }, kind = "tile" },
        { coords = { 2904, 2975, 0 }, kind = "tile" },
        { coords = { 2904, 2974, 0 }, kind = "tile" },
        { coords = { 2904, 2973, 0 }, kind = "tile" },
        { coords = { 2905, 2973, 0 }, kind = "tile" },
        { coords = { 2906, 2973, 0 }, kind = "tile" },
        { coords = { 2908, 2973, 0 }, kind = "tile" },
        { coords = { 2909, 2973, 0 }, kind = "tile" },
        { coords = { 2909, 2972, 0 }, kind = "tile" },
        { coords = { 2909, 2971, 0 }, kind = "tile" },
        { coords = { 2908, 2971, 0 }, kind = "tile" }
      },
      text = "Navigate the maze using image attached",
      trackerValue = 9
    },
    {
      id = "s439",
      info = { "Out of the five roots in the area, only one of them can successfully grow.", "The message should say '*The cutting seems to have taken successfully*'" },
      text = "Once you reach the root, dig the loose soil, cut the root, then use it on your plant pot and wait a few seconds. If it does not grow, try a different root.",
      trackerValue = 10
    },
    {
      id = "s440",
      info = { "Teleporting before covering the plant will destroy the clipping.", "(Optional) Check you have all the body parts needed before teleporting away. You should have 6 new parts + the hand you found earlier for a total of 7 body parts." },
      text = "Once the correct root takes, use the potted root on your empty pot to make a sealed pot.",
      trackerValue = 11
    },
    {
      id = "s441",
      highlights = {
        { id = 845, coords = { 2634, 3311, 0 }, kind = "npc", name = "Horacio" }
      },
      text = "Return to Horacio and *right-click* talk to him.",
      trackerValue = 12
    },
    {
      id = "s442",
      highlights = {
        { coords = { 2637, 3316, 0 }, kind = "tile" },
        { coords = { 2637, 3315, 0 }, kind = "tile" },
        { coords = { 2637, 3314, 0 }, kind = "tile" },
        { coords = { 2638, 3315, 0 }, kind = "tile" },
        { coords = { 2638, 3316, 0 }, kind = "tile" },
        { coords = { 2639, 3316, 0 }, kind = "tile" },
        { coords = { 2639, 3315, 0 }, kind = "tile" },
        { coords = { 2639, 3314, 0 }, kind = "tile" },
        { coords = { 2638, 3314, 0 }, kind = "tile" }
      },
      text = "Use the sealed pot on the east patch to plant the vine.",
      trackerValue = 13
    },
    {
      id = "s12272",
      dialog = { "Okay, I'm ready for combat." },
      highlights = {
        { coords = { 2638, 3315, 0 }, kind = "tile" }
      },
      text = "Attempt to attack the wild jade vine. (Chat 1) Cut the remaining vine after the fight.",
      trackerValue = 14
    },
    {
      id = "s22605",
      highlights = {
        { id = 845, coords = { 2634, 3311, 0 }, kind = "npc", name = "Horacio" }
      },
      text = "*Right-click* talk to Horacio.",
      trackerValue = 15
    },
    { id = "s22606", text = "Quest complete!", trackerValue = 16 }
  },
  spec = "1.0"
}
