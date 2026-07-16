return {
  id = "heartstealer",
  title = "Heartstealer",
  members = false,
  questPoints = 1,
  recommended = {
    items = {
      { name = "Three Varrock teleports or Varrock lodestone" },
      { name = "Charged Amulet of glory, Wilderness Sword, or Edgeville lodestone" },
    },
  },
  rewards = {
    other = {
      "Scarlet Thief's mask cosmetic override",
      "Scarlet Thief's outfit cosmetic override",
      "Heartstealer title",
      "2,500 Thieving XP lamp by talking to Caelyn post-quest (requires 20 Thieving)",
    },
  },
  steps = {
    {
      id = "s3718",
      dialog = { "I'm listening...", "What do you need?", "Accept Quest", "Let's get the disguises.", "I'm on it." },
      highlights = {
        { id = 29754, coords = { 3089, 3510, 1 }, kind = "npc", name = "Caelyn Kadaan" },
      },
      text = "Talk to Caelyn upstairs in the house directly north of Edgeville (lodestone: Edgeville) bank. (Chat 2-1-OK-1-3)",
      trackerValue = 0,
    },
    {
      id = "s3719",
      dialog = { "Talk about Heartstealer." },
      highlights = {
        { id = 29764, coords = { 3716, 9049, 0 }, kind = "npc", name = "Thessalia" },
      },
      text = "Go to Thessalia's Fine Clothes in Varrock (lodestone: Varrock) and talk to Thessalia to receive masquerade masks. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s3720",
      dialog = { "Let's create some Smoke bombs.", "I'm ready." },
      highlights = {
        { id = 29754, coords = { 3089, 3510, 1 }, kind = "npc", name = "Caelyn Kadaan" },
      },
      text = "Return to Caelyn. (Chat 2-1)",
      trackerValue = 2,
    },
    {
      id = "s3721",
      dialog = { "Yes.", "I'm ready." },
      highlights = {
        { coords = { 3090, 3513, 1 }, kind = "tile" },
        { coords = { 3093, 3513, 1 }, kind = "tile" },
        { coords = { 3091, 3507, 1 }, kind = "tile" },
        { coords = { 3090, 3507, 1 }, kind = "tile" },
        { coords = { 3093, 3507, 1 }, kind = "tile" },
      },
      info = { "If too hard, *lower the difficulty* setting by speaking with her. (Chat 3)" },
      text = "Click the interactable objects in the room as guided by Caelyn. (Chat 1-1)",
      trackerValue = 3,
    },
    {
      id = "s3722",
      dialog = { "I'll get started on that." },
      text = "Finish the dialogue with Caelyn to receive paper and crayons. (Chat 3)",
      trackerValue = 4,
    },
    {
      id = "s3723",
      dialog = { "Any option" },
      highlights = {
        { id = 27540, coords = { 3254, 3446, 1 }, kind = "npc", name = "Curator Haig Halen" },
      },
      text = "Head to the Varrock (lodestone: Varrock) Museum and pickpocket Curator Haig Halen. (Chat ~)",
      trackerValue = 5,
    },
    {
      id = "s3724",
      highlights = {
        { id = 29754, coords = { 3089, 3510, 1 }, kind = "npc", name = "Caelyn Kadaan" },
      },
      text = "Return to Caelyn.",
      trackerValue = 6,
    },
    {
      id = "s3725",
      dialog = { "Give her a pep talk.", "Yes" },
      highlights = {
        { id = 29754, coords = { 3250, 3450, 0 }, kind = "npc", name = "Caelyn Kadaan" },
      },
      text = "Head to the Varrock (lodestone: Varrock) Museum and talk to Caelyn outside. (Chat 1-1)",
      trackerValue = 7,
    },
    {
      id = "s3726",
      dialog = { "Yes." },
      text = "Wear the Scarlet Thief's mask and talk to Caelyn again. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s3727",
      dialog = { "Any option" },
      highlights = {
        { coords = { 3255, 3452, 0 }, kind = "tile" },
        { coords = { 3265, 3452, 0 }, kind = "tile" },
      },
      text = "After a cutscene, attempt to walk-down the stairs, then climb-up the staircase to the east. (Chat ~)",
      trackerValue = 9,
    },
    {
      id = "s3728",
      highlights = {
        { id = 27544, coords = { 3261, 3445, 1 }, kind = "npc", name = "Drunken Dwarf" },
      },
      text = "Talk to the Drunken Dwarf to the south.",
      trackerValue = 10,
    },
    {
      id = "s3729",
      highlights = {
        { id = 50000, coords = { 3263, 3454, 0 }, kind = "npc", name = "Bartender (Heartstealer)" },
      },
      text = "Talk to the Bartender downstairs to get 1 drink token.",
      trackerValue = 11,
    },
    {
      id = "s3730",
      highlights = {
        { id = 27555, coords = { 3255, 3443, 0 }, kind = "npc", name = "Attendee" },
        { id = 27555, coords = { 3256, 3444, 0 }, kind = "npc", name = "Attendee" },
      },
      text = "Pickpocket an attendee south-west for 1 drink token.",
      trackerValue = 12,
    },
    {
      id = "s3731",
      dialog = { "We accept." },
      highlights = {
        { id = 29755, coords = { 3254, 3448, 1 }, kind = "npc", name = "Annette Kadaan" },
      },
      text = "Talk to the masked woman to the west upstairs and *accept the dance off*. (Chat 3)",
      trackerValue = 13,
    },
    {
      id = "s3732",
      highlights = {
        { id = 29755, coords = { 3254, 3448, 1 }, kind = "npc", name = "Annette Kadaan" },
      },
      text = "After the cutscene, talk to the masked woman again to get the 1 drink token.",
      trackerValue = 14,
    },
    {
      id = "s3733",
      highlights = {
        { id = 30734, coords = { 3254, 3453, 1 }, kind = "npc", name = "Mr Mordaut" },
      },
      text = "Talk to Mr Mordaut, the dragon.",
      trackerValue = 15,
    },
    {
      id = "s3734",
      highlights = {
        { coords = { 3264, 3453, 0 }, kind = "tile" },
      },
      text = "Go downstairs and search the crate next to the Bartender to get a cheese tray.",
      trackerValue = 16,
    },
    {
      id = "s3735",
      highlights = {
        { id = 30734, coords = { 3254, 3453, 1 }, kind = "npc", name = "Mr Mordaut" },
      },
      text = "Go upstairs and talk to Mr Mordaut again for the last drink token.",
      trackerValue = 17,
    },
    {
      id = "s3736",
      dialog = { "Start the distraction." },
      highlights = {
        { id = 27544, coords = { 3261, 3445, 1 }, kind = "npc", name = "Drunken Dwarf" },
      },
      text = "Talk to the Drunken Dwarf. (Chat 1)",
      trackerValue = 18,
    },
    {
      id = "s3737",
      highlights = {
        { coords = { 3256, 3452, 0 }, kind = "tile" },
      },
      text = "After another cutscene, go down to the *basement*.",
      trackerValue = 19,
    },
    {
      id = "s3738",
      highlights = {
        { coords = { 1742, 4985, 0 }, kind = "tile" },
        { coords = { 1731, 4971, 0 }, kind = "tile" },
        { coords = { 1770, 4966, 0 }, kind = "tile" },
      },
      info = {
        "There is one lever in each of the north, east and western rooms. Avoid the guards by blocking their line of sight with objects where possible.",
        "North: Avoid the guards and hide in the crate (halfway along the back wall) to avoid the guard.",
        "East: Hide in the crate (Halfway along the eastern wall) to avoid the guard.",
        "West: Notice the walking pattern of each guard. Then walk directly *behind* the guards along their route waiting for when they turn away to move.",
      },
      text = "Avoid the guards, following the wires on the ground to find and pull the levers.",
      trackerValue = 20,
    },
    {
      id = "s3739",
      highlights = {
        { coords = { 1758, 4940, 0 }, kind = "tile" },
      },
      text = "Open the display case.",
      trackerValue = 21,
    },
    {
      id = "s3740",
      dialog = { "Any option" },
      highlights = {
        { coords = { 1758, 4940, 0 }, kind = "tile" },
      },
      text = "*After a cutscene*, take from the display case. (Chat ~)",
      trackerValue = 22,
    },
    {
      id = "s3741",
      dialog = { "What a twist!", "That's so sweet.", "Is this all?" },
      text = "Talk to Caelyn. (Chat 1-1-2)",
      trackerValue = 23,
    },
    {
      id = "s3742",
      dialog = { "Any option" },
      highlights = {
        { id = 29754, coords = { 3089, 3510, 0 }, kind = "npc", name = "Caelyn Kadaan" },
      },
      text = "Continue dialogue with Caelyn. (Chat ~)",
      trackerValue = 24,
    },
    { id = "s3743", text = "Quest complete!", trackerValue = 25 },
  },
  spec = "1.0",
}
