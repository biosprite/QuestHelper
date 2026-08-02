return {
  id = "helpinglaniakeaminiquest",
  title = "Helping Laniakea (miniquest)",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Hunter", level = 75, text = "75 Hunter" },
      { skill = "Slayer", level = 55, text = "55 Slayer" },
    },
  },
  itemsRequired = {
    { id = 47948, name = "Raw arcane apoterrasaur meat (can be bought from the Grand Exchange or another player)" },
  },
  recommended = {
    items = {
      { name = "Archaeology journal to get to The Stormbreaker faster" },
      {
        name = "Ways to keep up run energy such as super energy potions, especially at low Agility levels",
      },
    },
  },
  rewards = { other = { "Totem of Intimidation middle" } },
  steps = {
    {
      id = "s11113",
      dialog = { "Let's talk about you.", "Tell me about your poisons.", "I'll help you out.", "[Accept Quest]" },
      text = "Talk to Laniakea at either base camp on Anachronia or the south-eastern part of the island (using Slayer cape). (Chat 3-4-1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11114",
      text = "Go collect the following items: Old spring by searching crates next to The Stormbreaker on the shore of Anachronia.",
      trackerValue = 1,
    },
    {
      id = "s11115",
      text = "Use archaeology journal and run north-east to The Stormbreaker and board it",
      trackerValue = 2,
    },
    {
      id = "s11116",
      text = "A shimmering feather from the strange bird that can be found on the southern (middle) peninsula of the island.",
      trackerValue = 3,
    },
    {
      id = "s11117",
      text = "This is also a short run from the Moksha ritual site",
      trackerValue = 4,
    },
    {
      id = "s11118",
      text = "Collect a block of stone by investigating a rock south of Laniakea's second location, at the south-eastern part of the island.",
      trackerValue = 5,
    },
    {
      id = "s11119",
      text = 'Use the Grouping System to teleport to Raksha under the "Boss Fights" tab and exit the stairway to the west or Teleport to Xolo City archaeology site from base camp or Use the Slayer cape to teleport to Laniakea',
      trackerValue = 6,
    },
    {
      id = "s11120",
      text = "A jungle vine, found by investigating the dense jungle vines north-west and across the river from the eastern most overgrown idol in the north-eastern corner of the island. It cannot be obtained from the nearby overgrown idols.",
      trackerValue = 7,
    },
    {
      id = "s11121",
      text = "Ancient arbuck, found by investigating the strange foliage east of the entrance to the Herby Werby D&D.",
      trackerValue = 8,
    },
    {
      id = "s11122",
      text = "Combine it with raw arcane apoterrasaur meat to obtain herby meat.",
      trackerValue = 9,
    },
    {
      id = "s11123",
      text = "Collect an immaculate jungle stick by doing the following: Bring the block of stone and talk to either Eliza or Alpheus in order to get a dirty stick. Wash the dirty stick in the mucky water next to Eliza and Alpheus to get the immaculate jungle stick. Create a custom jungle fishing rod by combining the immaculate jungle stick with the jungle vine.",
      trackerValue = 10,
    },
    {
      id = "s11124",
      text = "Create a custom fishing lure by combining herby meat, the shimmering feather, and the old spring.",
      trackerValue = 11,
    },
    {
      id = "s11125",
      text = "Go to the strange fishing spot found on the west side of the island and fish for fugu. The entrance that leads to the fishing spot is west of venomous dinosaurs. The exact fishing spot is north of the luminous snaggler area. (View Quest Images)",
      trackerValue = 12,
    },
    { id = "s11126", text = "Return to Laniakea and give her the fugu.", trackerValue = 13 },
    { id = "s11127", text = "Miniquest Complete!", trackerValue = 14 },
  },
  spec = "1.0",
}
