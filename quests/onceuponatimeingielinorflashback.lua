return {
  id = "onceuponatimeingielinorflashback",
  title = "Once Upon a Time in Gielinor: Flashback",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Once Upon a Time in Gielinor: Foreshadowing" },
    },
  },
  rewards = { other = { "Medium XP lamp", "Closure's ghost book cosmetic override." } },
  steps = {
    {
      id = "s5792",
      dialog = { "[Accept Quest]" },
      info = {
        "Reach Death's office by going north from Draynore Village lodestone (lodestone: Draynor) and clicking on Death's Hourglass",
      },
      text = "Talk to Closure who can be found in the Closure's Study in Death's office. (Chat OK)",
      trackerValue = 0,
    },
    { id = "s5793", text = "Watch the cutscene.", trackerValue = 1 },
    {
      id = "s5794",
      dialog = { "Yes." },
      highlights = {
        { id = 50000, coords = { 3737, 9030, 0 }, kind = "npc", name = "Bartender (Blue Moon Inn)" },
      },
      text = "Talk to the bartender in the Blue Moon Inn (Varrock (lodestone: Varrock)) for the handwritten message. (Chat 1)",
      trackerValue = 2,
    },
    { id = "s5795", text = "Read the handwritten message.", trackerValue = 3 },
    {
      id = "s5796",
      highlights = {
        { coords = { 3791, 9142, 0 }, kind = "tile" },
        { coords = { 3792, 9142, 0 }, kind = "tile" },
      },
      text = "Head to the Jolly Boar Inn located north-east of Varrock (lodestone: Varrock), outside the city walls near the Infernal source digsite and the Fort Forinthry lodestone (lodestone: Fort Forinthry).",
      trackerValue = 4,
    },
    {
      id = "s5797",
      highlights = {
        { id = 23808, coords = { 3786, 9122, 0 }, kind = "npc", name = "Relomia, Emissary of Sliske" },
      },
      text = "Talk to Relomia at the bar for a stack of Closure's biographies.",
      trackerValue = 5,
    },
    {
      id = "s5798",
      highlights = {
        { id = 28033, coords = { 480, 674, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Return and talk to Closure with his biographies.",
      trackerValue = 6,
    },
    {
      id = "s5799",
      text = "Each of Merlin, Ozan and Ava may be dealt with in any order.",
      trackerValue = 7,
    },
    {
      id = "s5800",
      highlights = {
        { id = 27772, coords = { 485, 656, 0 }, kind = "npc", name = "Merlin" },
      },
      text = "Talk to Merlin in the waiting room of Closure's office to enter his memory.",
      trackerValue = 8,
    },
    {
      id = "s5801",
      dialog = { "Play the memory" },
      text = "Interact with the Oneiric manipulator in your inventory to play the memory. (Chat 1)",
      trackerValue = 9,
    },
    {
      id = "s5802",
      dialog = { "Reset the memory" },
      text = "Interact with it again to reset the memory. (Chat 2)",
      trackerValue = 10,
    },
    {
      id = "s5803",
      dialog = { "Excalibur" },
      highlights = {
        { id = 50000, coords = { 2767, 3492, 2 }, kind = "npc", name = "Clone" },
      },
      text = "Interact with the NPC next to you (shares your character's name). (Chat 3)",
      trackerValue = 11,
    },
    {
      id = "s5804",
      highlights = {
        { coords = { 2766, 3493, 2 }, kind = "tile" },
      },
      text = "Interact with the Latsyrc crystal twice so it becomes a Giant crystal.",
      trackerValue = 12,
    },
    {
      id = "s5805",
      highlights = {
        { coords = { 2764, 3493, 0 }, kind = "tile" },
      },
      text = "Interact with the 'Merlin sucks' shield on the western wall once so it becomes a Wallshield.",
      trackerValue = 13,
    },
    {
      id = "s5806",
      dialog = { "Play the memory" },
      text = "Interact with the Oneiric manipulator in your inventory again. (Chat 1)",
      trackerValue = 14,
    },
    {
      id = "s5807",
      highlights = {
        { id = 27772, coords = { 485, 656, 0 }, kind = "npc", name = "Merlin" },
      },
      text = "Once back in Closure's office, talk to Merlin.",
      trackerValue = 15,
    },
    {
      id = "s5808",
      highlights = {
        { id = 32098, coords = { 476, 657, 0 }, kind = "npc", name = "Ozan" },
      },
      text = "Talk to Ozan to enter his memory.",
      trackerValue = 16,
    },
    {
      id = "s5809",
      dialog = { "Play the memory" },
      text = "Interact with the Oneiric manipulator in your inventory to play the memory. (Chat 1)",
      trackerValue = 17,
    },
    {
      id = "s5810",
      dialog = { "Reset the memory" },
      text = "Interact with the Oneiric manipulator to reset the memory. (Chat 2)",
      trackerValue = 18,
    },
    {
      id = "s5811",
      dialog = { "Jump second." },
      highlights = {
        { id = 32098, coords = { 3269, 3163, 1 }, kind = "npc", name = "Ozan" },
      },
      text = "Interact with Ozan. (Chat 2)",
      trackerValue = 19,
    },
    {
      id = "s5812",
      dialog = { "Jump first." },
      highlights = {
        { id = 50000, coords = { 3270, 3163, 1 }, kind = "npc", name = "Clone" },
      },
      text = "Interact with the NPC that shares your character name. (Chat 1)",
      trackerValue = 20,
    },
    {
      id = "s5813",
      highlights = {
        { coords = { 3269, 3159, 1 }, kind = "tile" },
      },
      text = "Enter the portal and investigate the empty cart once so it becomes a cart.",
      trackerValue = 21,
    },
    {
      id = "s5814",
      dialog = { "Play the memory" },
      text = "Interact with the Oneiric manipulator in your inventory. (Chat 1)",
      trackerValue = 22,
    },
    {
      id = "s5815",
      highlights = {
        { id = 32098, coords = { 476, 657, 0 }, kind = "npc", name = "Ozan" },
      },
      text = "Once back in Closure's office, talk to Ozan.",
      trackerValue = 23,
    },
    {
      id = "s5816",
      highlights = {
        { id = 27776, coords = { 476, 661, 0 }, kind = "npc", name = "Ava" },
      },
      text = "Talk to Ava to enter her memory.",
      trackerValue = 24,
    },
    {
      id = "s5817",
      dialog = { "Play the memory" },
      text = "Interact with the Oneiric manipulator to play the memory. (Chat 1)",
      trackerValue = 25,
    },
    {
      id = "s5818",
      dialog = { "Reset the memory" },
      text = "Interact with the Oneiric manipulator. (Chat 2)",
      trackerValue = 26,
    },
    {
      id = "s5819",
      dialog = { "Undead chickens" },
      highlights = {
        { id = 50000, coords = { 3093, 3357, 0 }, kind = "npc", name = "Clone" },
      },
      text = "Interact with NPC that shares your character's name. (Chat 2)",
      trackerValue = 27,
    },
    {
      id = "s5820",
      highlights = {
        { coords = { 3095, 3357, 0 }, kind = "tile" },
      },
      text = "Investigate Lever B on the wall twice so it becomes a lever.",
      trackerValue = 28,
    },
    {
      id = "s5821",
      highlights = {
        { coords = { 3089, 3358, 0 }, kind = "tile" },
      },
      text = "Investigate the Spooky clock twice so it becomes a wardrobe.",
      trackerValue = 29,
    },
    {
      id = "s5822",
      dialog = { "Play the memory" },
      text = "Interact with the Oneiric manipulator again. (Chat 1)",
      trackerValue = 30,
    },
    {
      id = "s5823",
      highlights = {
        { id = 27776, coords = { 476, 661, 0 }, kind = "npc", name = "Ava" },
      },
      text = "Once back in Closure's office, talk to Ava.",
      trackerValue = 31,
    },
    {
      id = "s5824",
      highlights = {
        { id = 28033, coords = { 481, 675, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Talk to Closure.",
      trackerValue = 32,
    },
    { id = "s5825", text = "Sub-Quest Complete!", trackerValue = 33 },
  },
  spec = "1.0",
}
