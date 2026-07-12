return {
  id = "eyeofheti",
  title = "Eye of Het I",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Agility", level = 65, text = "65 Agility" }
    },
    quests = {
      { title = "Eye of Het I" },
      { title = "City of Senntisten" },
      { title = "Battle of the Monolith" },
      { title = "Azzanadra's Quest" },
      { title = "The Vault of Shadows" },
      { title = "Raksha, The Shadow Colossus" },
      { title = "Desperate Creatures" },
      { title = "Desperate Measures" }
    },
    other = {
      { text = "Ability to see the Shadow Realm inside Kharid-et" }
    }
  },
  recommended = {
    items = {
      { name = "Ring of duelling for quick access to Het's Oasis." },
      {
        name = "Alternatively, the Al Kharid lodestone, wicked hood teleport to fire altar, or master archaeologist's outfit to Kharid-et Dig Site can be used."
      },
      {
        name = "Another alternative, Archaeology journal, teleport to dig sites map to teleport to Kharid-et Dig Site to go there."
      }
    }
  },
  rewards = { other = { "Medium XP lamp" } },
  steps = {
    {
      id = "s3071",
      dialog = { "Accept Quest", "Continue..." },
      highlights = {
        { id = 32246, coords = { 3321, 3237, 0 }, kind = "npc", name = "Icthlarin" }
      },
      text = "Talk to Icthlarin at the entrance to Het's Oasis. (Chat OK-4)",
      trackerValue = 0
    },
    {
      id = "s3072",
      info = { "If you have already cleared it, this will be mentioned in the chat and you can start closing the rifts. Skip to step(9){step 9}." },
      text = "Clear the fallen masonry at points along the agility course.",
      trackerValue = 1
    },
    { id = "s3073", text = "At the start of the course.", trackerValue = 2 },
    {
      id = "s3074",
      text = "At the bottom of the rope ladder next to the Statue of Het.",
      trackerValue = 3
    },
    { id = "s3075", text = "On a walkway on the eastern side of the course.", trackerValue = 4 },
    {
      id = "s3076",
      text = "At the end of a walkway further along the southern-most part of the course to the west.",
      trackerValue = 5
    },
    {
      id = "s3077",
      info = { "A ring of duelling is the fastest teleport method back." },
      text = "Finish the course or teleport back to the Het's Oasis.",
      trackerValue = 6
    },
    {
      id = "s3078",
      highlights = {
        { id = 32246, coords = { 3321, 3237, 0 }, kind = "npc", name = "Icthlarin" }
      },
      text = "Talk to Icthlarin.",
      trackerValue = 7
    },
    {
      id = "s3079",
      text = "Close the rifts around Het's Oasis. They must be cleared in this particular order.",
      trackerValue = 8
    },
    {
      id = "s3080",
      highlights = {
        { coords = { 3318, 3233, 0 }, kind = "tile" }
      },
      text = "Next to Icthlarin.",
      trackerValue = 9
    },
    {
      id = "s3081",
      highlights = {
        { coords = { 3385, 3253, 0 }, kind = "tile" }
      },
      text = "North-eastern corner of the Het's Oasis.",
      trackerValue = 10
    },
    {
      id = "s3082",
      highlights = {
        { coords = { 3385, 3209, 0 }, kind = "tile" }
      },
      text = "South-eastern corner of the Het's Oasis.",
      trackerValue = 11
    },
    {
      id = "s3083",
      highlights = {
        { coords = { 3375, 3232, 0 }, kind = "tile" }
      },
      info = { "You'll have to do the agility course to get there." },
      text = "Behind the statue of Het in the middle of Het's Oasis.",
      trackerValue = 12
    },
    {
      id = "s3084",
      text = "Finish the agility course or teleport back to the Het's Oasis with a ring of duelling.",
      trackerValue = 13
    },
    {
      id = "s3085",
      highlights = {
        { id = 32246, coords = { 3321, 3237, 0 }, kind = "npc", name = "Icthlarin" }
      },
      text = "Talk to Icthlarin.",
      trackerValue = 14
    },
    {
      id = "s3086",
      dialog = { "Yes!" },
      highlights = {
        { id = 32246, coords = { 3363, 3232, 0 }, kind = "npc", name = "Icthlarin" }
      },
      text = "Talk to Icthlarin again. (Chat 1)",
      trackerValue = 15
    },
    { id = "s3087", text = "Stabilise the three unstable rifts that spawn.", trackerValue = 16 },
    {
      id = "s3088",
      highlights = {
        { id = 32246, coords = { 3363, 3232, 0 }, kind = "npc", name = "Icthlarin" }
      },
      text = "Talk to Icthlarin after stabilising the rifts.",
      trackerValue = 17
    },
    {
      id = "s3089",
      highlights = {
        { coords = { 3371, 3232, 0 }, kind = "tile" }
      },
      info = { "Click just below the statue." },
      text = "*Right-click* pry open the hidden door at the back of the statue of Het.",
      trackerValue = 18
    },
    {
      id = "s3090",
      info = { "If you don't meet these requirements, the relic will simply be placed into your inventory upon attempting to enter." },
      text = "If you have completed Our Man in the North and have level 80 Strength, the Eye of Het can be found in the statue's left hand inside the tomb. Take the eye.",
      trackerValue = 19
    },
    {
      id = "s3091",
      highlights = {
        { id = 32246, coords = { 3321, 3237, 0 }, kind = "npc", name = "Icthlarin" }
      },
      info = { "Note: If you encounter a bug where Icthlarin says you still need to find the relic after you have obtained it, either teleport out or log out and back in and talk to Icthlarin near the bonfire." },
      text = "Talk to Icthlarin at the entrance of Het's Oasis. Talking to Icthlarin at Het's statue does not work.",
      trackerValue = 20
    },
    { id = "s3092", text = "Quest complete!", trackerValue = 21 }
  },
  spec = "1.0"
}
