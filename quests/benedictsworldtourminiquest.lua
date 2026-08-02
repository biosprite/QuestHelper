return {
  id = "benedictsworldtourminiquest",
  title = "Benedict's World Tour (miniquest)",
  members = false,
  questPoints = 0,
  requirements = {
    other = {
      { text = "Partial completion of Stolen Hearts" },
    },
  },
  recommended = {
    items = {
      { name = "Skeletal horror teleport, invitation box or Dig Site pendant" },
      { id = 22332, name = "Wicked hood" },
      { name = "Ring of duelling (needs at least 2 charges)" },
      { name = "Access to fairy rings" },
      { id = 6063, name = "Access to gnome gliders (The Grand Tree) or spirit trees (Tree Gnome Village)" },
      { id = 49429, name = "Archaeology journal" },
    },
  },
  rewards = {
    other = {
      "4 items found: Small XP lamp",
      "8 items found: Large XP lamp",
      "12 items found: Small XP lamp",
      "First 9 items found: Large XP lamp",
      "Last 7 items found: Large XP lamp",
    },
  },
  steps = {
    {
      id = "s11042",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 22549, coords = { 3206, 3386, 0 }, kind = "npc", name = "Benedict" },
      },
      text = "Talk to Benedict north-west of the Varrock Lodestone (lodestone: Varrock). (Chat OK) Also located at the step is an F2P, and a P2P Table of items.",
      trackerValue = 0,
    },
    {
      id = "s11043",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 3201, 3497, 0 }, kind = "tile" },
      },
      text = "Travel to Varrock (lodestone: Varrock) Palace. Go to the northwest staircase and then to the top floor to collect the fox pelt.",
      trackerValue = 1,
    },
    {
      id = "s11044",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 3284, 3171, 0 }, kind = "tile" },
      },
      text = "Head to the top of Al Kharid (lodestone: Al Kharid) Palace and collect the toffee apple.",
      trackerValue = 2,
    },
    {
      id = "s11045",
      dialog = { "Het's Oasis" },
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 3367, 3232, 0 }, kind = "tile" },
      },
      info = {
        "Run north around the whirligig pool to cross the fallen palm tree which has no agility requirement if you are below 65 agility.",
      },
      text = "Teleport with your ring of duelling to Het's Oasis and go to the statue in the centre to collect the package. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s11046",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 2851, 3497, 0 }, kind = "tile" },
      },
      text = "Glide from Al Kharid (lodestone: Al Kharid) or teleport to White Wolf Mountain and collect the Raw fish-like thing, which is right next to the glider. (Chat 2)",
      trackerValue = 4,
    },
    {
      id = "s11047",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 2464, 3481, 0 }, kind = "tile" },
      },
      text = "Then glide (or teleport via spirit trees) to the Grand Tree and head south on the 4th floor^([US]) to collect a Flask of tea. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s11048",
      dialog = { "Castle Wars Arena" },
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 2431, 3116, 0 }, kind = "tile" },
      },
      text = "Teleport with your ring of duelling to Castle wars and head north-west of the portals on the spectating wall to collect Sweets. (Chat 2)",
      trackerValue = 6,
    },
    {
      id = "s11049",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 3990, 6100, 0 }, kind = "tile" },
      },
      text = "Teleport with the Wicked hood and enter the Low-level Runespan portal to collect the crystal to the south-west. (on the same island you start on)",
      trackerValue = 7,
    },
    {
      id = "s11050",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 4630, 5455, 0 }, kind = "tile" },
      },
      text = "Use a Fairy Ring BIP to teleport to the Polypore dungeon, enter the dungeon entrance and go slightly east to collect cinnamon, which is next to the Neem drupe vine.",
      trackerValue = 8,
    },
    {
      id = "s11051",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 2983, 3110, 0 }, kind = "tile" },
      },
      text = "Use a Fairy Ring AIQ to teleport to Mudskipper point and head south-west to collect the toy ship.",
      trackerValue = 9,
    },
    {
      id = "s11052",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 2701, 3407, 0 }, kind = "tile" },
      },
      text = "Ardougne lodestone (lodestone: Ardougne) and head north-east to the top floor of the Sorcerer's Tower to collect a Money pouch.",
      trackerValue = 10,
    },
    {
      id = "s11053",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 3205, 3229, 0 }, kind = "tile" },
      },
      text = "Teleport to Lumbridge (lodestone: Lumbridge), head to the 4th floor^([US]) of Lumbridge Castle (lodestone: Lumbridge) and collect a Pipe by the North stairs.",
      trackerValue = 11,
    },
    {
      id = "s11054",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 5433, 2337, 0 }, kind = "tile" },
      },
      text = "Teleport to Anachronia lodestone (lodestone: Anachronia) to collect the foot slightly south-east of the lodestone.",
      trackerValue = 12,
    },
    {
      id = "s11055",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 4311, 798, 0 }, kind = "tile" },
      },
      text = "Head north of the Menaphos (lodestone: Menaphos) gates to pass through the world window and continue slightly north to collect the frogburger.",
      trackerValue = 13,
    },
    {
      id = "s11056",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 2962, 3341, 0 }, kind = "tile" },
      },
      text = "Teleport to Falador (lodestone: Falador) and head to the west side of Falador castle (lodestone: Falador) and climb the stairs to the top to collect a monocle.",
      trackerValue = 14,
    },
    {
      id = "s11057",
      dialog = { "Digsite" },
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 3394, 3461, 0 }, kind = "tile" },
      },
      text = "Teleport with either the Skeletal horror Teleport, an invitation box, a Fort Forinthry (lodestone: Fort Forinthry) Teleport, or a Dig Site pendant to the digsite and head to the beacon south of Paterdomus to collect a scarf. (Chat 1)",
      trackerValue = 15,
    },
    {
      id = "s11058",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
        { coords = { 2475, 2689, 0 }, kind = "tile" },
      },
      text = "Teleport to Ashdale using the Lodestone and head directly south to collect the Surgical mask.",
      trackerValue = 16,
    },
    { id = "s11059", text = "Quest Complete!", trackerValue = 17 },
  },
  spec = "1.0",
}
