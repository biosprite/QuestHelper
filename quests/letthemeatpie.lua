return {
  id = "letthemeatpie",
  title = "Let Them Eat Pie",
  members = false,
  questPoints = 1,
  itemsRequired = {
    { id = 1931, name = "Empty pot" },
    { id = 1942, name = "Raw potato" },
    { id = 13435, name = "Raw crayfish" },
    { id = 1947, name = "Wheat" },
    { id = 313, name = "Fishing bait" },
  },
  rewards = {
    other = {
      "100 Cooking XP",
      "150 Thieving XP",
      "Pouch of expensive spices (+50 lifepoints from all food when worn or carried)",
      "5 meat pies",
    },
  },
  steps = {
    {
      id = "s4590",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 15085, coords = { 2881, 3444, 0 }, kind = "npc", name = "Nails Newton" },
      },
      text = "Talk to Nails Newton a few steps east of the Taverley (lodestone: Taverley) Lodestone . (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s4591",
      highlights = {
        { coords = { 2906, 3411, 0 }, kind = "tile" },
      },
      text = "Go south and then east across the bridge and take some Fishing bait from the ground near the bait barrel and hanging fish.",
      trackerValue = 1,
    },
    {
      id = "s4592",
      highlights = {
        { coords = { 2895, 3398, 0 }, kind = "tile" },
      },
      text = "Go south and pick some Wheat.",
      trackerValue = 2,
    },
    {
      id = "s4593",
      highlights = {
        { coords = { 2892, 3426, 0 }, kind = "tile" },
      },
      text = "Go north into the mill and climb the staircase.",
      trackerValue = 3,
    },
    {
      id = "s4594",
      highlights = {
        { coords = { 2891, 3426, 1 }, kind = "tile" },
      },
      text = "Put the Wheat and the Fishing Bait in the hopper and operate it.",
      trackerValue = 4,
    },
    {
      id = "s4595",
      highlights = {
        { coords = { 2892, 3424, 0 }, kind = "tile" },
        { coords = { 2893, 3424, 0 }, kind = "tile" },
        { coords = { 2894, 3424, 0 }, kind = "tile" },
      },
      text = "Go down the staircase, pick up an Empty pot from the nearby table, and fill the pot with Maggoty flour by left clicking the flour bin.",
      trackerValue = 5,
    },
    {
      id = "s4596",
      highlights = {
        { id = 15085, coords = { 2881, 3444, 0 }, kind = "npc", name = "Nails Newton" },
      },
      text = "Talk to Nails, he will give you a Maggoty pie shell.",
      trackerValue = 6,
    },
    {
      id = "s4597",
      highlights = {
        { id = 14860, coords = { 2888, 3468, 0 }, kind = "npc", name = "Head Farmer Jones" },
      },
      text = "Go north and trade Head Farmer Jones outside of the flax field to receive a free Raw Potato.",
      trackerValue = 7,
    },
    {
      id = "s4598",
      highlights = {
        { coords = { 2900, 3469, 0 }, kind = "tile" },
        { coords = { 2899, 3467, 0 }, kind = "tile" },
      },
      text = "Go east and catch a Raw crayfish.",
      trackerValue = 8,
    },
    {
      id = "s4599",
      highlights = {
        { coords = { 2884, 3472, 0 }, kind = "tile" },
        { coords = { 2884, 3487, 0 }, kind = "tile" },
      },
      text = "Go to the Flax or Animal Field and watch the cutscene.",
      trackerValue = 9,
    },
    {
      id = "s4600",
      highlights = {
        { id = 15085, coords = { 2881, 3444, 0 }, kind = "npc", name = "Nails Newton" },
      },
      text = "Talk to Nails.",
      trackerValue = 10,
    },
    {
      id = "s4601",
      highlights = {
        { coords = { 2872, 3488, 0 }, kind = "tile" },
        { coords = { 2867, 3475, 0 }, kind = "tile" },
      },
      text = "Go north-west along the mountain into the snowy area (lower snow area) and use the Raw Potato on the hole to receive a Stinking Potato.",
      trackerValue = 11,
    },
    {
      id = "s4602",
      text = "Use the Stinking Potato OR Manky Crayfish on the Maggoty Pie Shell to create a Terrible Pie (Uncooked).",
      trackerValue = 12,
    },
    {
      id = "s4603",
      highlights = {
        { coords = { 2896, 3440, 0 }, kind = "tile" },
      },
      text = "Cook the terrible pie. An oven is in The Pick and Lute pub, which is right next to Nails.",
      trackerValue = 13,
    },
    {
      id = "s4604",
      highlights = {
        { id = 15085, coords = { 2880, 3444, 0 }, kind = "npc", name = "Nails Newton" },
      },
      text = "Talk to Nails.",
      trackerValue = 14,
    },
    {
      id = "s4605",
      highlights = {
        { id = 15086, coords = { 2881, 3424, 0 }, kind = "npc", name = "Foppish Pierre" },
      },
      text = "Go south of Nails and pickpocket Foppish Pierre (west of mill) for Expensive Spices.",
      trackerValue = 15,
    },
    {
      id = "s4606",
      text = "Use the Expensive Spices on the pie to create a Mouth-watering pie.",
      trackerValue = 16,
    },
    {
      id = "s4607",
      dialog = { "[Any option]", "I think I've had enough, thanks." },
      highlights = {
        { id = 15084, coords = { 2894, 3443, 0 }, kind = "npc", name = "Rolo the Stout" },
        { coords = { 2891, 3443, 0 }, kind = "tile" },
      },
      text = "Go to the 2nd floor^([US]) of the Pickle and Lute Pub and talk to Rolo the Stout. (Chat ~-2)",
      trackerValue = 17,
    },
    {
      id = "s4608",
      highlights = {
        { id = 15085, coords = { 2881, 3444, 0 }, kind = "npc", name = "Nails Newton" },
      },
      text = "After the cutscene, talk to Nails.",
      trackerValue = 18,
    },
    {
      id = "s4609",
      highlights = {
        { coords = { 2894, 3443, 0 }, kind = "tile" },
      },
      text = "Go upstairs in pub, open chest and steal the seal.",
      trackerValue = 19,
    },
    {
      id = "s4610",
      highlights = {
        { id = 15085, coords = { 2881, 3444, 0 }, kind = "npc", name = "Nails Newton" },
      },
      text = "Talk to Nails to receive a Forged letter.",
      trackerValue = 20,
    },
    {
      id = "s4611",
      highlights = {
        { id = 15086, coords = { 2882, 3423, 0 }, kind = "npc", name = "Foppish Pierre" },
      },
      text = "Deliver letter to Foppish Pierre, south of Nails.",
      trackerValue = 21,
    },
    {
      id = "s4612",
      highlights = {
        { id = 15085, coords = { 2881, 3444, 0 }, kind = "npc", name = "Nails Newton" },
      },
      text = "Go back and talk to Nails.",
      trackerValue = 22,
    },
    { id = "s4613", text = "Quest complete!", trackerValue = 23 },
  },
  spec = "1.0",
}
