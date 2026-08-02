return {
  id = "whatsmineisyours",
  title = "What's Mine is Yours",
  members = false,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Smithing", level = 5, text = "5 Smithing" },
    },
  },
  recommended = {
    items = {
      { name = "Activated Falador, Port Sarim and Varrock lodestone" },
      { name = "A weapon and armour for low level players" },
    },
  },
  enemies = {
    { name = "4 Living rock brawler (level 1)" },
  },
  rewards = {
    other = {
      "1,000 Mining XP",
      "400 Smithing XP",
      "180 coins",
      "Gofannon amulet (which gives limited bonus Mining and Smithing XP)",
      "Access to Doric and Boric tasks Gofannon amulet charges, Mining XP and Smithing XP (partially members)",
    },
  },
  steps = {
    {
      id = "s10709",
      dialog = { "Don't worry, I'll help you.", "[Accept Quest]" },
      highlights = {
        { id = 15946, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Talk to Doric in his workshop, north of the Falador lodestone (lodestone: Falador), until you get an Ore bag and Mining sites map. (*You'll need 2 free inventory slots*) (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s10710",
      text = "Mine any rock in each of the *following locations* until a living rock brawler appears, kill it, and pick up the ore it drops:",
      trackerValue = 1,
    },
    {
      id = "s10711",
      highlights = {
        { coords = { 3017, 3450, 0 }, kind = "tile" },
        { coords = { 3029, 9813, 0 }, kind = "tile" },
      },
      text = "Head to the Dwarven Mine, located to the east up the hill from Doric's workshop.",
      trackerValue = 2,
    },
    {
      id = "s10712",
      highlights = {
        { coords = { 2966, 3234, 0 }, kind = "tile" },
      },
      text = "Teleport to the Port Sarim (lodestone: Port Sarim) lodestone and run west towards the Rimmington mining site. *Watch the cutscene.*",
      trackerValue = 3,
    },
    {
      id = "s10713",
      text = "Teleport to Varrock (lodestone: Varrock) Lodestone, run east to the Varrock (lodestone: Varrock) south-east mine.",
      trackerValue = 4,
    },
    {
      id = "s10714",
      highlights = {
        { coords = { 3177, 3367, 0 }, kind = "tile" },
      },
      text = "Then head west to the Varrock south-west mine.",
      trackerValue = 5,
    },
    {
      id = "s10715",
      dialog = { "Yes" },
      highlights = {
        { id = 15946, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Return to Doric's Workshop north of Falador (lodestone: Falador) Talk to Doric. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s10716",
      highlights = {
        { coords = { 2957, 3438, 0 }, kind = "tile" },
      },
      text = "Withdraw the ores from the Ore bag and make two High-quality bronze bars using the furnace.",
      trackerValue = 7,
    },
    {
      id = "s10717",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
        { coords = { 2960, 3438, 0 }, kind = "tile" },
      },
      text = "*Using Doric's Anvil*, smith a High-quality bronze sword and a High-quality bronze dagger.",
      trackerValue = 8,
    },
    {
      id = "s10718",
      dialog = { "I'll leave right away." },
      highlights = {
        { id = 15946, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Talk to Doric. (Chat 3)",
      trackerValue = 9,
    },
    {
      id = "s10719",
      highlights = {
        { coords = { 3035, 3340, 0 }, kind = "tile" },
      },
      text = "Head to the Artisans' Workshop in south-east Falador (lodestone: Falador)",
      trackerValue = 10,
    },
    {
      id = "s10720",
      dialog = { "Doric sent me here with these weapons." },
      highlights = {
        { id = 5469, coords = { 3037, 3343, 0 }, kind = "npc", name = "Aksel" },
      },
      text = "Talk to Aksel. (Chat 1)",
      trackerValue = 11,
    },
    {
      id = "s10721",
      highlights = {
        { id = 6512, coords = { 2960, 3339, 0 }, kind = "npc", name = "Squire Cerlyn" },
      },
      text = "Head to the White Knights' Castle and talk to Squire Cerlyn in the west tower on the 1st floor^[US].",
      trackerValue = 12,
    },
    {
      id = "s10722",
      dialog = {
        "Boric, tell Doric about your graduation.",
        "Boric, tell Doric what you thought when Doric sent you away.",
        "Boric, tell Doric what you thought of your education.",
        "Boric, tell Doric why you wanted to stay here.",
        "Boric, tell Doric what you thought of Keldagrim",
        "Doric, tell Boric what you thought when Boric was born.",
        "Doric, tell Boric why you sent him to Keldagrim.",
        "Doric, tell Boric how you felt bringing Boric up alone.",
        "Doric, tell Boric what you want Boric's future to be.",
        "Doric, tell Boric what you hoped sending him away would teach him.",
      },
      highlights = {
        { id = 15946, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "After the cutscene, help Doric and Boric reconcile. Use the attached table for correct responses. *The available options are randomized for each player.* {{table|border:#5a4a3a|hbg:#2a2318|htx:#c4a87a|ebg:#1e1a14|obg:#2a2318|Response||Boric, tell Doric about your graduation.||Boric, tell Doric what you thought when Doric sent you away.||Boric, tell Doric what you thought of your education.||Boric, tell Doric why you wanted to stay here.||Boric, tell Doric what you thought of Keldagrim||Doric, tell Boric what you thought when Boric was born.||Doric, tell Boric why you sent him to Keldagrim.||Doric, tell Boric how you felt bringing Boric up alone.||Doric, tell Boric what you want Boric's future to be.||Doric, tell Boric what you hoped sending him away would teach him.}}",
      trackerValue = 13,
    },
    {
      id = "s10723",
      dialog = { "I'd love to.", "Yes" },
      highlights = {
        { id = 15946, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Talk to Doric and agree to take the bars. (Chat 1-1)",
      trackerValue = 14,
    },
    {
      id = "s10724",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
      },
      text = "Smith the items that were asked for on Doric's anvil.",
      trackerValue = 15,
    },
    {
      id = "s10725",
      highlights = {
        { coords = { 2958, 3443, 0 }, kind = "tile" },
      },
      text = "Head downstairs into the basement and mine the rocks blocking the way.",
      trackerValue = 16,
    },
    {
      id = "s10726",
      dialog = { "Yes, I have them here." },
      highlights = {
        { id = 15946, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Head back upstairs and talk to Doric. (Chat 1)",
      trackerValue = 17,
    },
    { id = "s10727", text = "Quest complete!", trackerValue = 18 },
  },
  spec = "1.0",
}
