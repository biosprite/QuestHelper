return {
  id = "violetisblue",
  title = "Violet is Blue",
  members = false,
  questPoints = 1,
  rewards = { other = { "Lamps of joy, wonder and laughter", "'the Yeti' title" } },
  steps = {
    {
      id = "s10500",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 27389, coords = { 2854, 3459, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Talk to Violet found on the southern tip of White Wolf Mountain. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s10501",
      highlights = {
        { coords = { 2854, 3462, 0 }, kind = "tile" },
      },
      text = "Enter the Land of Snow portal.",
      trackerValue = 1,
    },
    {
      id = "s10502",
      text = "Run north towards Violet and a cutscene will ensue.",
      trackerValue = 2,
    },
    {
      id = "s10503",
      info = {
        "If you cannot make it and get hit enough, eventually, it will ask if you want to make it easier.",
        "Try to stick to far west/east side for better avoidance.",
      },
      text = "Dodge snowballs and run up the hill.",
      trackerValue = 3,
    },
    { id = "s10504", text = "Talk to Violet.", trackerValue = 4 },
    {
      id = "s10505",
      dialog = { "Break the door down.", "To go on an adventure." },
      highlights = {
        { coords = { 5153, 9632, 0 }, kind = "tile" },
      },
      text = "Knock on the door. (Chat 3-1)",
      trackerValue = 5,
    },
    {
      id = "s10506",
      dialog = { "YOU'VE CAPTURED A HUMAN GIRL!", "Yes!" },
      highlights = {
        { id = 50000, coords = { 5153, 9639, 0 }, kind = "npc", name = "Trevor (Violet is Blue)" },
        { id = 50001, coords = { 5147, 9639, 0 }, kind = "npc", name = "Betty (Violet is Blue)" },
      },
      text = "Talk to Trevor or Betty. (Chat 1-1)",
      trackerValue = 6,
    },
    { id = "s10507", text = "Talk to Violet.", trackerValue = 7 },
    {
      id = "s10508",
      highlights = {
        { coords = { 5147, 9967, 0 }, kind = "tile" },
        { coords = { 5143, 9968, 0 }, kind = "tile" },
        { coords = { 5140, 9967, 0 }, kind = "tile" },
        { coords = { 5140, 9968, 0 }, kind = "tile" },
      },
      text = "Violet will request up to five items. Find items in the room based on the starting letter. *See attached table for a list of items.* {{table|border:#5a4a3a|hbg:#2a2318|htx:#c4a87a|ebg:#1e1a14|obg:#2a2318|Letter|Item|Location||C|Climbing boots (Chat 4)|Toy box (North)||E|Empty jar (Chat 3)|Under bed (North-east)||F|Fluffy unicorn (Chat 4)|Wardrobe (North-west)||H|'How to be a Witch' (Chat 2)|Wardrobe (North-west)||I|Iron figure (Chat 2)|Toy box (North)||M|Mittens (Chat 3)|Wardrobe (North-west)||S|Scarf (Chat 3)|Toy box (North)||S|Socks (Chat 1)|Under bed (North-east)||T|Toy Lion (Chat 1)|Wardrobe (North-west)||W|Wooden Carving (Chat 1)|Toy box (North)||W|Weapon gizmo (Chat 2)|Under bed (North-east)||Y|Yo-Yo (Chat 4)|Under bed (North-east)}}",
      trackerValue = 8,
    },
    {
      id = "s10509",
      highlights = {
        { id = 27374, coords = { 5153, 9639, 0 }, kind = "npc", name = "Trevor (Violet is Blue)" },
        { id = 50000, coords = { 5147, 9639, 0 }, kind = "npc", name = "Betty (Violet is Blue)" },
      },
      text = "Talk to Trevor or Betty.",
      trackerValue = 9,
    },
    {
      id = "s10510",
      dialog = { "Go on an adventure!" },
      text = "Exit the building. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s10511",
      highlights = {
        { coords = { 5213, 9620, 0 }, kind = "tile" },
      },
      text = "Investigate the frozen bucket for an Empty bucket.",
      trackerValue = 11,
    },
    {
      id = "s10512",
      highlights = {
        { coords = { 5206, 9617, 0 }, kind = "tile" },
      },
      text = "Investigate nearby maple tree *two times* to receive Maple logs.",
      trackerValue = 12,
    },
    {
      id = "s10513",
      dialog = { "Yes." },
      text = "Investigate the logs in your inventory to make a Spile. (Chat 1)",
      trackerValue = 13,
    },
    {
      id = "s10514",
      highlights = {
        { coords = { 5206, 9617, 0 }, kind = "tile" },
      },
      text = "Use the spile on the maple tree.",
      trackerValue = 14,
    },
    {
      id = "s10515",
      highlights = {
        { coords = { 5206, 9617, 0 }, kind = "tile" },
      },
      text = "Use the empty bucket on the same maple tree to receive a Bucket of syrup.",
      trackerValue = 15,
    },
    {
      id = "s10516",
      highlights = {
        { coords = { 5213, 9638, 0 }, kind = "tile" },
        { coords = { 5219, 9646, 0 }, kind = "tile" },
        { coords = { 5213, 9650, 0 }, kind = "tile" },
        { coords = { 5219, 9653, 0 }, kind = "tile" },
      },
      text = "Walk north, and check four leaning trees along the path.",
      trackerValue = 16,
    },
    {
      id = "s10517",
      dialog = { "Do you have anything useful?" },
      highlights = {
        { id = 50000, coords = { 5220, 9625, 0 }, kind = "npc", name = "Trevor (Violet is Blue)" },
      },
      text = "Talk to Trevor to receive the Jar of fireflies. (Chat 1)",
      trackerValue = 17,
    },
    {
      id = "s10518",
      highlights = {
        { coords = { 5216, 9614, 0 }, kind = "tile" },
        { coords = { 5218, 9614, 0 }, kind = "tile" },
        { coords = { 5220, 9615, 0 }, kind = "tile" },
        { coords = { 5221, 9617, 0 }, kind = "tile" },
        { coords = { 5219, 9617, 0 }, kind = "tile" },
        { coords = { 5220, 9620, 0 }, kind = "tile" },
      },
      info = {
        "*They may be difficult to see if playing on low graphics.*",
        "To make this easier, right click the globe near your mini-map to toggle high contrast mode. This will make the fireflies stand out easier.",
      },
      text = "Shake multiple bushes and catch 10 fireflies.",
      trackerValue = 18,
    },
    {
      id = "s10519",
      highlights = {
        { id = 27389, coords = { 5218, 9624, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Talk to Violet.",
      trackerValue = 19,
    },
    {
      id = "s10520",
      dialog = { "[Any option]", "[Any option]", "[Any option]", "[Any option]", "[Any option]" },
      highlights = {
        { coords = { 5217, 9669, 0 }, kind = "tile" },
      },
      text = "Take icy snow from behind Violet. (Chat ~-~-~-~-~)",
      trackerValue = 20,
    },
    {
      id = "s10521",
      highlights = {
        { coords = { 5216, 9683, 0 }, kind = "tile" },
      },
      text = "Click on the headless golems (*spam clicking works*) and put all 15 heads on.",
      trackerValue = 21,
    },
    {
      id = "s10522",
      highlights = {
        { id = 27389, coords = { 5211, 9670, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Talk to Violet.",
      trackerValue = 22,
    },
    {
      id = "s10523",
      highlights = {
        { coords = { 5209, 9539, 0 }, kind = "tile" },
        { coords = { 5210, 9539, 0 }, kind = "tile" },
      },
      text = "Collect 75 snowballs at the pile of snow to the south.",
      trackerValue = 23,
    },
    {
      id = "s10524",
      highlights = {
        { coords = { 5215, 9538, 0 }, kind = "tile" },
      },
      text = "Continually search the abandoned crate for 3 carrots, 3 top hats, 21 coal.",
      trackerValue = 24,
    },
    {
      id = "s10525",
      highlights = {
        { coords = { 5204, 9538, 0 }, kind = "tile" },
        { coords = { 5200, 9541, 0 }, kind = "tile" },
      },
      text = "Prune a tree to the west three times for 6 branches.",
      trackerValue = 25,
    },
    {
      id = "s10526",
      highlights = {
        { coords = { 5209, 9548, 0 }, kind = "tile" },
        { coords = { 5212, 9547, 0 }, kind = "tile" },
        { coords = { 5215, 9547, 0 }, kind = "tile" },
      },
      text = "Build all melted snowmen, then talk to Violet after each snowman.",
      trackerValue = 26,
    },
    {
      id = "s10527",
      highlights = {
        { coords = { 5222, 9557, 0 }, kind = "tile" },
      },
      text = "Reach into the icy water on the east shore to obtain a Barrel.",
      trackerValue = 27,
    },
    {
      id = "s10528",
      highlights = {
        { id = 27389, coords = { 5215, 9562, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Talk to Violet.",
      trackerValue = 28,
    },
    {
      id = "s10529",
      info = {
        "You may move diagonally. (Tip: It is helpful to think of a 3x3 square when moving diagonally, with the player character in the centre.)",
        "The light path is Violet and the dark path is you.",
      },
      text = "Navigate the ice maze while pushing Violet as shown in the diagram in the attached image.",
      trackerValue = 29,
    },
    {
      id = "s10530",
      highlights = {
        { id = 27389, coords = { 4890, 9612, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Talk to Violet.",
      trackerValue = 30,
    },
    {
      id = "s10531",
      highlights = {
        { coords = { 4901, 9626, 0 }, kind = "tile" },
      },
      text = "Investigate the following locations: The ice in the small pond to the north-east",
      trackerValue = 31,
    },
    {
      id = "s10532",
      highlights = {
        { coords = { 4894, 9637, 0 }, kind = "tile" },
      },
      text = "The fire to the north",
      trackerValue = 32,
    },
    {
      id = "s10533",
      highlights = {
        { coords = { 4900, 9606, 0 }, kind = "tile" },
      },
      text = "The rotten barrel to the east.",
      trackerValue = 33,
    },
    {
      id = "s10534",
      highlights = {
        { coords = { 4882, 9607, 0 }, kind = "tile" },
      },
      text = "The crate just to the west.",
      trackerValue = 34,
    },
    {
      id = "s10535",
      highlights = {
        { coords = { 4885, 9605, 0 }, kind = "tile" },
        { coords = { 4885, 9603, 0 }, kind = "tile" },
        { coords = { 4885, 9604, 0 }, kind = "tile" },
      },
      text = "Chop down the Yeti village sign, a few steps south of the crate.",
      trackerValue = 35,
    },
    {
      id = "s15770",
      highlights = {
        { coords = { 4894, 9604, 0 }, kind = "tile" },
        { coords = { 4893, 9605, 0 }, kind = "tile" },
        { coords = { 4894, 9605, 0 }, kind = "tile" },
        { coords = { 4893, 9604, 0 }, kind = "tile" },
      },
      text = "Investigate the open space, just east, *multiple times*, while *adding the items each time*.",
      trackerValue = 36,
    },
    {
      id = "s15771",
      highlights = {
        { id = 26749, kind = "npc" },
        { id = 27389, coords = { 4890, 9613, 0 }, kind = "npc", name = "Violet" },
      },
      text = "Talk to Violet. *You can choose any name for the sled.*",
      trackerValue = 37,
    },
    { id = "s15772", text = "Quest complete!", trackerValue = 38 },
  },
  spec = "1.0",
}
