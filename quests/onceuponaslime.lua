return {
  id = "onceuponaslime",
  title = "Once Upon a Slime",
  members = false,
  questPoints = 1,
  recommended = {
    items = {
      { id = 18809, name = "3 Rimmington tablets" },
      { id = 8007, name = "2 Varrock teleports" },
    },
  },
  rewards = { other = { "2500 XP Cooking Lamp.", "Lil Miss Gloop Pet." } },
  steps = {
    {
      id = "s5757",
      dialog = { "Yeah, I know all about it", "Aye, I mean, yes.", "[Accept Quest]" },
      highlights = {
        { id = 31882, coords = { 2955, 3207, 0 }, kind = "npc", name = "Peter" },
      },
      text = "Talk to Peter, next to the well in Rimmington. (Chat 1-1-OK)",
      trackerValue = 0,
    },
    {
      id = "s5758",
      highlights = {
        { id = 31882, coords = { 2955, 3207, 0 }, kind = "npc", name = "Peter" },
      },
      text = "After the cutscene, continue talking to Peter.",
      trackerValue = 1,
    },
    {
      id = "s5759",
      dialog = { "Talk about Once Upon a Slime." },
      highlights = {
        { id = 29764, coords = { 3716, 9049, 0 }, kind = "npc", name = "Thessalia" },
      },
      text = "Talk to Thessalia in her clothing store in Varrock (lodestone: Varrock) for a giant top hat. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s5760",
      highlights = {
        { id = 31882, coords = { 2955, 3207, 0 }, kind = "npc", name = "Peter" },
      },
      text = "Talk to Peter next to the well in Rimmington.",
      trackerValue = 3,
    },
    {
      id = "s5761",
      dialog = { "Talk about Once Upon a Slime." },
      highlights = {
        { id = 29764, coords = { 3716, 9049, 0 }, kind = "npc", name = "Thessalia" },
      },
      text = "Return to Thessalia. (Chat 1).",
      trackerValue = 4,
    },
    {
      id = "s5762",
      highlights = {
        { id = 26809, coords = { 3761, 9040, 0 }, kind = "npc", name = "Eva" },
      },
      text = "Talk to Eva, inside the building south of the eastern bank in Varrock (lodestone: Varrock).",
      trackerValue = 5,
    },
    {
      id = "s5763",
      dialog = { "Silver Button", "Hot", "Red Button", "Increase", "No", "KSL" },
      highlights = {
        { coords = { 3762, 9039, 0 }, kind = "tile" },
      },
      text = "Shrink *Something* on the Shrinking Machine. (Chat 1-3-1-2-2-1) *(it will automatically put in the hat to shrink it)*",
      trackerValue = 6,
    },
    {
      id = "s5764",
      highlights = {
        { id = 31882, coords = { 2955, 3207, 0 }, kind = "npc", name = "Peter" },
      },
      text = "Go back to Peter and return the top hat.",
      trackerValue = 7,
    },
    {
      id = "s5765",
      highlights = {
        { id = 31882, coords = { 2955, 3207, 0 }, kind = "npc", name = "Peter" },
      },
      text = "After the cutscene, talk to Peter again.",
      trackerValue = 8,
    },
    {
      id = "s5766",
      highlights = {
        { id = 31528, coords = { 2959, 3199, 0 }, kind = "npc", name = "Queen Slime" },
      },
      text = "Poke the Queen Slime for pink goop.",
      trackerValue = 9,
    },
    {
      id = "s5767",
      highlights = {
        { id = 31882, coords = { 2955, 3207, 0 }, kind = "npc", name = "Peter" },
      },
      text = "Talk to Peter.",
      trackerValue = 10,
    },
    {
      id = "s5768",
      highlights = {
        { coords = { 2967, 3205, 0 }, kind = "tile" },
      },
      text = "Use the bucket on the cauldron in Hetty's house, east of the well in Rimmington.",
      trackerValue = 11,
    },
    {
      id = "s5769",
      highlights = {
        { id = 31530, coords = { 2955, 3219, 0 }, kind = "npc", name = "King Slime" },
      },
      text = "Use the bucket of purple goop on King Slime and watch the cutscene.",
      trackerValue = 12,
    },
    { id = "s5770", text = "Quest complete!", trackerValue = 13 },
  },
  spec = "1.0",
}
