return {
  id = "somelikeitcold",
  title = "Some Like It Cold",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 50, text = "50 Construction" },
      { skill = "Crafting", level = 56, text = "56 Crafting" },
      { skill = "Fishing", level = 65, text = "65 Fishing" },
      { skill = "Thieving", level = 50, text = "50 Thieving" },
    },
    quests = {
      { title = "Hunt for Red Raktuber" },
      { title = "Cold War" },
      { title = "Sea Slug" },
    },
  },
  itemsRequired = {
    { id = 10595, name = "Clockwork suit" },
    {
      name = "You will be required to deposit all your items and worn items (except the suit) during the quest.",
    },
  },
  recommended = {
    items = {
      { name = "Crafting table 4 in your player-owned house" },
      { id = 8013, name = "Teleport to house" },
    },
  },
  rewards = {
    other = {
      "40,000 Crafting XP",
      "40,000 Fishing XP",
      "10,000 Construction XP",
      "10,000 Thieving XP",
      "Access to a new Thieving event in Balthazar's Bonanza Circus",
      "Rock and Pop clockwork penguin costumes",
      "New invisible Hide and Seek penguin (3 points)",
    },
  },
  steps = {
    {
      id = "s7747",
      highlights = {
        { id = 15675, coords = { 2614, 3259, 0 }, kind = "npc", name = "Chuck" },
      },
      text = "Talk to Chuck the polar bear in Ardougne Zoo (lodestone: Ardougne).",
      trackerValue = 0,
    },
    {
      id = "s7748",
      dialog = { "Some Like It Cold Quest", "[Accept Quest]" },
      highlights = {
        { id = 15675, coords = { 2614, 3259, 0 }, kind = "npc", name = "Chuck" },
      },
      text = "Speak to him again. (Chat 1-OK)",
      trackerValue = 1,
    },
    {
      id = "s7749",
      dialog = { "Some Like It Cold Quest", "Yes" },
      highlights = {
        { id = 15675, coords = { 2614, 3259, 0 }, kind = "npc", name = "Chuck" },
      },
      text = "Speak to him a final time to be teleported (Chat 1-1)",
      trackerValue = 2,
    },
    {
      id = "s7750",
      highlights = {
        { id = 15708, coords = { 2699, 3725, 0 }, kind = "npc", name = "Seal" },
      },
      text = "After being teleported by Chuck, head west to the seals.",
      trackerValue = 3,
    },
    {
      id = "s7751",
      dialog = { "I'm looking for a polar bear.", "How can I entertain you?" },
      highlights = {
        { id = 15708, coords = { 2699, 3725, 0 }, kind = "npc", name = "Seal" },
      },
      text = "Wake up the seal that can be interacted with. (Chat 3-1)",
      trackerValue = 4,
    },
    {
      id = "s7752",
      text = "Use the Dance (Dance) or Jump For Joy (Jump For Joy) emote.",
      trackerValue = 5,
    },
    {
      id = "s7753",
      dialog = { "What's wrong with penguins?", "Where does your band live?" },
      highlights = {
        { id = 15708, coords = { 2699, 3725, 0 }, kind = "npc", name = "Seal" },
      },
      text = "Talk to the seal. (Chat 1-2)",
      trackerValue = 6,
    },
    {
      id = "s7754",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2708, 3736, 0 }, kind = "tile" },
        { coords = { 2708, 3735, 0 }, kind = "tile" },
        { coords = { 2708, 3734, 0 }, kind = "tile" },
        { coords = { 2708, 3733, 0 }, kind = "tile" },
      },
      text = "Use the smaller boat to the north-east. (Chat 1)",
      trackerValue = 7,
    },
    {
      id = "s7755",
      highlights = {
        { id = 27255, coords = { 2662, 3988, 0 }, kind = "npc", name = "Pong" },
        { id = 27254, coords = { 2661, 3989, 0 }, kind = "npc", name = "Ping" },
      },
      info = { "You don't need to be in your tuxedo for this." },
      text = "Talk to Ping & Pong.",
      trackerValue = 8,
    },
    {
      id = "s7756",
      highlights = {
        { id = 17617, coords = { 2670, 4005, 0 }, kind = "npc", name = "Jim" },
      },
      info = { "If you have a crafting table 4 in a player-owned house use it to make their rock costume and skip to step(14){step 14}" },
      text = "Head to the north-east corner of the Iceberg and *right-click* Jim and select tuxedo-time.",
      trackerValue = 9,
    },
    {
      id = "s7757",
      highlights = {
        { coords = { 2637, 4011, 0 }, kind = "tile" },
        { coords = { 2638, 4011, 0 }, kind = "tile" },
      },
      text = "Head to the north-west and investigate the avalanche of snow.",
      trackerValue = 10,
    },
    {
      id = "s7758",
      highlights = {
        { id = 27245, coords = { 2654, 10408, 0 }, kind = "npc", name = "KGP Agent" },
      },
      text = "Follow the main hall to the end and talk to the KGP agent in the booth.",
      trackerValue = 11,
    },
    {
      id = "s7759",
      highlights = {
        { coords = { 2677, 10404, 0 }, kind = "tile" },
        { coords = { 2678, 10404, 0 }, kind = "tile" },
      },
      info = { "To get out of the room click the red button west of the gate.", "Go to Jim to get out of tuxedo." },
      text = "After proceeding through the door, head east and then follow the western wall in the war-room to the western workbench. Craft Ping & Pong's costumes here.",
      trackerValue = 12,
    },
    {
      id = "s7760",
      highlights = {
        { id = 27255, coords = { 2662, 3988, 0 }, kind = "npc", name = "Pong" },
        { id = 27254, coords = { 2661, 3989, 0 }, kind = "npc", name = "Ping" },
      },
      text = "Give Ping & Pong their costumes.",
      trackerValue = 13,
    },
    {
      id = "s7761",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2654, 3986, 0 }, kind = "tile" },
        { coords = { 2655, 3986, 0 }, kind = "tile" },
        { coords = { 2656, 3986, 0 }, kind = "tile" },
        { coords = { 2657, 3986, 0 }, kind = "tile" },
      },
      text = "Board the nearby boat to return to the seals. (Chat 1)",
      trackerValue = 14,
    },
    {
      id = "s7762",
      dialog = { "Yes." },
      highlights = {
        { id = 15708, coords = { 2699, 3725, 0 }, kind = "npc", name = "Seal" },
      },
      info = { "There is a deposit box option when talking to the seal." },
      text = "Talk to the seal, bank any items and head to the camp. (Chat 1)",
      trackerValue = 15,
    },
    {
      id = "s7763",
      text = "Talk to Teddy, the polar bear in a clown costume, in the centre of the camp.",
      trackerValue = 16,
    },
    { id = "s7764", text = "Talk to Larry, north of Teddy", trackerValue = 17 },
    { id = "s7765", text = "Talk to Teddy again.", trackerValue = 18 },
    { id = "s7766", text = "Talk to Noodle outside the south-west building.", trackerValue = 19 },
    {
      id = "s7767",
      text = "Try to open the door to the south-eastern building where the Walrus is in.",
      trackerValue = 20,
    },
    {
      id = "s7768",
      dialog = { "Yes." },
      text = "Take the bat in the box (slightly west of the door where the walrus is) from the front of the building. (Chat 1)",
      trackerValue = 21,
    },
    {
      id = "s7769",
      info = { "Their bars should all be blue, so it's a good idea to walk in circles." },
      text = "Encourage Teddy, Ping & Pong, and Bouncer to make noise by *clicking* on them repeatedly for a few minutes.",
      trackerValue = 22,
    },
    {
      id = "s7770",
      text = "When the Walrus is outside, enter his building and steal the egg from the table.",
      trackerValue = 23,
    },
    { id = "s7771", text = "Give the egg to Larry in the north.", trackerValue = 24 },
    { id = "s7772", text = "Talk to Teddy.", trackerValue = 25 },
    {
      id = "s7773",
      info = { "Four in the courtyard", "one between the north and north-west buildings", "one on fishing grate in the north-east corner" },
      text = "Talk to all *six* of the unnamed penguins.",
      trackerValue = 26,
    },
    { id = "s7774", text = "Talk to Teddy.", trackerValue = 27 },
    { id = "s7775", text = "Talk to Plaza outside the easternmost building.", trackerValue = 28 },
    {
      id = "s7776",
      text = "Fish the fishing hole in the north-east until you receive a shark tooth and squid.",
      trackerValue = 29,
    },
    {
      id = "s7777",
      text = "Take a board from the wood scrap pile north of the easternmost building.",
      trackerValue = 30,
    },
    {
      id = "s7778",
      text = "Search the shelves in the easternmost building for olive oil, popsicle tray, and a rock carving hammer.",
      trackerValue = 31,
    },
    { id = "s7779", text = "*Right-click* Teddy and tear off fabric.", trackerValue = 32 },
    {
      id = "s7780",
      text = "Search the shelves in the south-west building for lye and a cork screw.",
      trackerValue = 33,
    },
    { id = "s7781", text = "Use the lye on the olive oil.", trackerValue = 34 },
    { id = "s7782", text = "Use the unmoulded soap on the popsicle tray.", trackerValue = 35 },
    { id = "s7783", text = "Use the squid on the popsicle tray.", trackerValue = 36 },
    { id = "s7784", text = "Use the hammer on the soap.", trackerValue = 37 },
    {
      id = "s7785",
      text = "With a shark tooth in your backpack, use the ripped fabric on the board.",
      trackerValue = 38,
    },
    { id = "s7786", text = "Talk to Plaza.", trackerValue = 39 },
    { id = "s7787", text = "Talk to Teddy.", trackerValue = 40 },
    {
      id = "s7788",
      dialog = { "Yes." },
      text = "Talk to Astoria outside the easternmost building. (Chat 1)",
      trackerValue = 41,
    },
    {
      id = "s7789",
      info = {
        "Place your fish anywhere on the board.",
        'You can *click *on the "HIT" and "MISS" notifications to speed up this section considerably. But beware spam clicking may exit the game making you start over.',
      },
      text = "Defeat Astoria in a game of Battlefish.",
      trackerValue = 42,
    },
    {
      id = "s7790",
      text = "In the small building just south-east, take from the circus prop crate on the northern wall.",
      trackerValue = 43,
    },
    { id = "s7791", text = "Talk to Teddy.", trackerValue = 44 },
    {
      id = "s7792",
      info = {
        "Use Bowling pin -> lever opening",
        "Use Hula hoop -> broken valve wheel",
        "Use Circus plate -> pressure gauge",
        "Use Foam finger -> pressure gauge",
        "Use Balloon -> metal wire",
        "Use Insulated wire -> wirebox",
        "Use Cloth -> cracked pipe",
      },
      text = "To repair the engine:",
      trackerValue = 45,
    },
    {
      id = "s7793",
      dialog = { "No, I know what needs to be done." },
      text = "Talk to Teddy. (Chat 2)",
      trackerValue = 46,
    },
    {
      id = "s7794",
      info = { "If you accidentally exit, click on the periscope through the door to the left" },
      text = "Defeat the seals in Battlefish.",
      trackerValue = 47,
    },
    { id = "s7795", text = "Quest complete!", trackerValue = 48 },
  },
  spec = "1.0",
}
