return {
  id = "cold_war",
  title = "Cold War",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "PENG_VAR" },
  requirements = {
    skills = {
      { level = 10, skill = "Hunter" },
      { level = 30, skill = "Agility" },
      { level = 30, skill = "Crafting" },
      { level = 34, skill = "Construction" },
      { level = 15, skill = "Thieving" },
    },
  },
  itemsRequired = {
    { id = 8778, name = "Oak Planks (unnoted)", quantity = 10 },
    { id = 1539, name = "Steel Nails", quantity = 10 },
    { id = 2347, name = "Hammer" },
    { id = 952, name = "Spade" },
    { oneOf = { { id = 8792, name = "Clockwork" }, { id = 2353, name = "Steel Bar" } }, name = "Clockwork or Steel Bar" },
    { id = 960, name = "Normal Plank" },
    { id = 950, name = "Silk" },
    { id = 341, name = "Raw Cod" },
    { id = 1939, name = "Swamp Tar" },
    { id = 314, name = "Feathers", quantity = 5 },
    { id = 8782, name = "Mahogany Plank" },
    { id = 1741, name = "Leather" },
  },
  enemies = {
    { name = "1-3 Icelords (level 51)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "2000 Crafting XP",
      "5000 Agility XP",
      "1500 Construction XP",
      "40 Attack XP",
      "Ability to create Penguin Suits",
      "Ability to use the Penguin Agility Course",
      "Abillity to make Bongo Drums",
    },
  },
  sections = {
    {
      requirements = {
        { id = 8778, name = "Oak Planks (unnoted)", quantity = 10 },
        { id = 1539, name = "Steel Nails", quantity = 10 },
        { id = 2347, name = "Hammer" },
        { id = 952, name = "Spade" },
      },
      steps = { "topStep", "talkToLarryAgain" },
      name = "Larry's Story",
    },
    {
      requirements = {
        { id = 8778, name = "Oak Planks (unnoted)", quantity = 10 },
        { id = 1539, name = "Steel Nails", quantity = 10 },
        { id = 2347, name = "Hammer" },
        { id = 952, name = "Spade" },
      },
      steps = { "usePlankOnFirmSnow", "useSpadeOnBirdHide", "learnPenguinEmotes", "talkToLarryAfterEmotes", "returnToRelleka" },
      name = "Penguin Stake-out",
    },
    {
      requirements = {
        { id = 960, name = "Normal Plank" },
        { id = 2353, name = "Clockwork or Steel Bar" },
        { id = 950, name = "Silk" },
      },
      steps = { "talkToLarryInRelleka", "enterPoh", "makeClockwork", "makePenguin", "bringSuitToLarry", "talkToLarryOnIcebergWithSuit" },
      name = "A Clockwork Penguin",
    },
    {
      requirements = {
        { id = 10595, name = "Clockwork suit" },
      },
      steps = { "tuxedoTime", "enterPenguinPen", "talkToZooPenguin", "talkToLarryMissionReport" },
      name = "Ardougne Mission Report",
    },
    {
      requirements = {
        { id = 10595, name = "Clockwork suit" },
        { id = 341, name = "Raw Cod" },
        { id = 314, name = "Feathers", quantity = 5 },
        { id = 1939, name = "Swamp Tar" },
        { id = 8782, name = "Mahogany Plank" },
        { id = 1741, name = "Leather" },
        { id = -1, name = "Combat gear and food", quantity = -1 },
      },
      steps = {
        "tuxedoTimeLumbridge",
        "talkToThing",
        "returnToZooPenguin",
        "returnToThing",
        "fredTheFarmer",
        "stealCowbell",
        "askThingAboutOutpost",
      },
      name = "Lumbridge Mission Report",
    },
    {
      requirements = {
        { id = 10595, name = "Clockwork suit" },
        { id = 314, name = "Feathers", quantity = 5 },
        { id = 1939, name = "Swamp Tar" },
        { id = 8782, name = "Mahogany Plank" },
        { id = 1741, name = "Leather" },
        { id = -1, name = "Combat gear and food", quantity = -1 },
      },
      steps = { "tellLarryAboutOutpost", "kgpAgent", "noodle1", "noodle2", "kgpAgent2", "enterAvalanche" },
      name = "Penguin Outpost",
    },
    {
      requirements = {
        { id = 10595, name = "Clockwork suit" },
        { id = 8782, name = "Mahogany Plank" },
        { id = 1741, name = "Leather" },
        { id = -1, name = "Combat gear and food", quantity = -1 },
      },
      steps = { "kgpAgentInAvalanche", "agilityCourse", "tellLarryAboutArmy" },
      name = "Briefing and Agility",
    },
    {
      requirements = {
        { id = 10595, name = "Clockwork suit" },
        { id = 8782, name = "Mahogany Plank" },
        { id = 1741, name = "Leather" },
        { id = -1, name = "Combat gear and food", quantity = -1 },
      },
      steps = { "pingPong1", "makeBongos", "pingPong2" },
      name = "Musical Penguins",
    },
    {
      requirements = {
        { id = 10595, name = "Clockwork suit" },
        { id = -1, name = "Combat gear and food", quantity = -1 },
      },
      steps = { "openControlDoor", "enterWarRoom", "killIcelords", "useChasm", "tellLarryPlans" },
      name = "The War Room",
    },
  },
  stepDefs = {
    agilityCourse = {
      id = "agilityCourse",
      rules = {
        {
          highlights = {
            { coords = { 2636, 4054, 1 }, kind = "tile" },
          },
          text = "Walk up to the start of the agility course.",
          when = {
            { box = { 2638, 4032, 2648, 4056, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2630, 4057, 0 }, kind = "object", name = "PENG_AGILITY_CRUSHCOURSE_STEPSTONE01" },
          },
          text = "Avoid the ice and exit the water.",
          when = {
            { box = { 2628, 4053, 2635, 4065, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2635, 4065, 1 }, kind = "tile" },
          },
          text = "Jump across the stepping stones.",
          when = {
            { box = { 2630, 4057, 2635, 4065, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2663, 4082, 1 }, kind = "tile" },
          },
          text = "Tread-softly across the icicles.",
          when = {
            { box = { 2635, 4064, 2662, 4088, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2664, 4068, 1 }, kind = "tile" },
          },
          text = "Cross ice to get up the hill.",
          when = {
            { box = { 2663, 4068, 2666, 4084, 1 } },
          },
        },
        {
          highlights = {
            { kind = "npc", name = "PENG_AGILITY_INSTRUCTOR" },
          },
          text = "Talk to the Agility Instructor.",
          when = {
            { box = { 2652, 4035, 2666, 4042, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2633, 10404, 0 }, kind = "object", name = "PENG_BASE_DOUBLE_DOOR_MID_AGILITY" },
          },
          text = "Enter the door to the west of the KGP Agent to begin the agility course.",
          when = {},
        },
      },
    },
    askThingAboutOutpost = {
      id = "askThingAboutOutpost",
      dialog = { "The Farmer is harmless." },
      highlights = {
        { coords = { 3201, 3266, 0 }, kind = "npc", name = "SHEEP_SHEARER_THE_THING" },
      },
      requires = {
        { id = 10595, name = "Clockwork suit" },
      },
      text = "Speak to the sheep-penguins once again in the Lumbridge sheep farm to learn about the outpost.",
    },
    bringSuitToLarry = {
      id = "bringSuitToLarry",
      dialog = { "Yes, I have it.", "Yes" },
      highlights = {
        { coords = { 2597, 3266, 0 }, kind = "npc", name = "PENG_LARRY_ZOO" },
      },
      text = "Talk to Larry back in the Ardougne Zoo.",
    },
    enterAvalanche = {
      id = "enterAvalanche",
      highlights = {
        { coords = { 2638, 4011, 1 }, kind = "object", name = "PENG_AVAL_L" },
      },
      text = "Enter the avalanche.",
    },
    enterAvalanche3 = {
      id = "enterAvalanche3",
      highlights = {
        { coords = { 2638, 4011, 1 }, kind = "object", name = "PENG_AVAL_L" },
      },
      requires = {
        { id = 10595, name = "Clockwork suit" },
      },
      text = "Enter the avalanche as a penguin.",
    },
    enterPenguinPen = {
      id = "enterPenguinPen",
      highlights = {
        { coords = { 2594, 3266, 0 }, kind = "object", name = "PENG_ARDOUGNE_ENCLOSURE_DOOR" },
      },
      text = "Enter the penguin pen.",
    },
    enterPoh = {
      id = "enterPoh",
      requires = {
        { id = 2353, name = "Clockwork or Steel Bar" },
        { id = 960, name = "Normal Plank" },
        { id = 950, name = "Silk" },
      },
      text = "Travel to your POH or another POH with a Crafting table 3 or 4.",
    },
    enterWarRoom = {
      id = "enterWarRoom",
      highlights = {
        { coords = { 2671, 10418, 0 }, kind = "object", name = "PENG_BASE_DOOR" },
      },
      text = "Enter the war room and walk a few steps in to be captured.",
    },
    exitIcelordPen = {
      id = "exitIcelordPen",
      highlights = {
        { coords = { 2639, 10424, 0 }, kind = "object", name = "PENG_ICELORD_PEN_DOOR" },
      },
      text = "Leave through the door to the west.",
    },
    fredTheFarmer = {
      id = "fredTheFarmer",
      dialog = { "I need to talk to you about penguins.", "Bully Fred" },
      highlights = {
        { coords = { 3189, 3273, 0 }, kind = "npc", name = "FRED_THE_FARMER" },
      },
      text = "Talk to Fred the Farmer without the penguin suit.",
    },
    kgpAgent = {
      id = "kgpAgent",
      highlights = {
        { coords = { 2639, 4008, 1 }, kind = "npc", name = "PENG_KGP" },
      },
      text = "Jump in the penguin suit and talk to the KGP Agent on the north west portion of the iceberg.",
    },
    kgpAgent2 = {
      id = "kgpAgent2",
      highlights = {
        { coords = { 2639, 4008, 1 }, kind = "npc", name = "PENG_KGP" },
      },
      requires = {
        { id = 10600, name = "Kgp id card" },
      },
      text = "Talk to the KGP Agent again.",
    },
    kgpAgentInAvalanche = {
      id = "kgpAgentInAvalanche",
      highlights = {
        { coords = { 2647, 10384, 0 }, kind = "npc", name = "PENG_KGP" },
      },
      text = "Talk to the KGP Agent in the first room to the west of the entrance.",
    },
    killIcelords = {
      id = "killIcelords",
      highlights = {
        { coords = { 2647, 10425, 0 }, kind = "npc", name = "PENG_ICELORD_WARRIOR01" },
        { kind = "npc", name = "PENG_ICELORD_WARRIOR02" },
        { kind = "npc", name = "PENG_ICELORD_WARRIOR03" },
        { kind = "npc", name = "PENG_ICELORD_WARRIOR04" },
      },
      substeps = {
        { id = "exitIcelordPen" },
      },
      text = "Kill icelords until you are able to leave through the door to the west. May take up to 3 kills.",
    },
    learnPenguinEmotes = {
      id = "learnPenguinEmotes",
      highlights = {
        { coords = { 2670, 3988, 1 }, kind = "npc", name = "PENG_LARRY_ICE" },
      },
      text = "Talk to Larry on the iceberg to enter the bird hide.",
    },
    makeBongos = {
      id = "makeBongos",
      requires = {
        { id = 8782, name = "Mahogany Plank" },
        { id = 1741, name = "Leather" },
      },
      substeps = {
        { id = "removePenguinSuitForBongos" },
      },
      text = "Use the mahogany plank on the leather to make bongos.",
    },
    makeClockwork = {
      id = "makeClockwork",
      dialog = { "Clockwork mechanism" },
      highlights = {
        { kind = "object", name = "POH_CLOCKMAKING_3" },
        { kind = "object", name = "POH_CLOCKMAKING_4" },
      },
      requires = {
        { id = 2353, name = "Steel Bar" },
      },
      text = "Craft a steel bar into a clockwork at a crafting table 3.",
    },
    makePenguin = {
      id = "makePenguin",
      dialog = { "Clockwork toy", "Clockwork penguin" },
      highlights = {
        { kind = "object", name = "POH_CLOCKMAKING_3" },
        { kind = "object", name = "POH_CLOCKMAKING_4" },
      },
      requires = {
        { id = 8792, name = "Clockwork" },
        { id = 960, name = "Normal Plank" },
        { id = 950, name = "Silk" },
      },
      text = "Craft a clockwork penguin at a crafting table 3 or 4.",
    },
    noodle1 = {
      id = "noodle1",
      highlights = {
        { coords = { 2644, 4008, 1 }, kind = "npc", name = "PENG_NOODLE" },
      },
      text = "Talk to Noodle.",
    },
    noodle2 = {
      id = "noodle2",
      dialog = { "Yeah, I got it." },
      highlights = {
        { coords = { 2644, 4008, 1 }, kind = "npc", name = "PENG_NOODLE" },
      },
      requires = {
        { id = 1939, name = "Swamp Tar" },
        { id = 314, name = "Feathers", quantity = 5 },
      },
      text = "Give Noodle the swamp tar to get an ID card and a mission report.",
    },
    openControlDoor = {
      id = "openControlDoor",
      highlights = {
        { kind = "object", name = "PENG_BASE_BOOTH_FRONT" },
      },
      text = "Open the control room doors via the control panel.",
    },
    pingPong1 = {
      id = "pingPong1",
      highlights = {
        { coords = { 2668, 10396, 0 }, kind = "npc", name = "PENG_PING" },
        { kind = "npc", name = "PENG_PONG" },
      },
      text = "Talk to Ping or Pong in the room to the east.",
    },
    pingPong2 = {
      id = "pingPong2",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2668, 10396, 0 }, kind = "npc", name = "PENG_PING" },
        { kind = "npc", name = "PENG_PONG" },
      },
      requires = {
        { id = 10592, name = "Penguin bongos" },
        { id = 10593, name = "Cowbell" },
      },
      substeps = {
        { id = "enterAvalanche3" },
        { id = "pingPong3" },
      },
      text = "Return to Ping or Pong to give them the bongos and cowbells.",
    },
    pingPong3 = {
      id = "pingPong3",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2668, 10396, 0 }, kind = "npc", name = "PENG_PING" },
        { kind = "npc", name = "PENG_PONG" },
      },
      text = "Return to Ping or Pong.",
    },
    removePenguinSuitForBongos = { id = "removePenguinSuitForBongos", text = "Remove the penguin suit." },
    returnToRelleka = {
      id = "returnToRelleka",
      highlights = {
        { kind = "object", name = "PENG_ROW_BOAT_CLICKZONE" },
      },
      text = "Click the boat to return to Relleka.",
    },
    returnToThing = {
      id = "returnToThing",
      highlights = {
        { coords = { 3201, 3266, 0 }, kind = "npc", name = "SHEEP_SHEARER_THE_THING" },
      },
      requires = {
        { id = 10595, name = "Clockwork suit" },
      },
      text = "Speak to the sheep-penguins again in the Lumbridge sheep farm.",
    },
    returnToZooPenguin = {
      id = "returnToZooPenguin",
      dialog = {
        "I need that phrase!",
        "The penguins in Lumbridge refuse to talk to me.",
        "I must have left the outpost before they gave out the phrase.",
        "Sure!",
      },
      highlights = {
        { coords = { 2596, 3270, 0 }, kind = "npc", name = "PENG_ZOO" },
      },
      requires = {
        { id = 341, name = "Raw Cod" },
      },
      text = "Return to the Ardougne Zoo penguin with either a raw cod, or wearing the ring of charos.",
    },
    stealCowbell = {
      id = "stealCowbell",
      highlights = {
        { coords = { 3172, 3318, 0 }, kind = "object", name = "FAT_COW" },
      },
      text = "Steal a cowbell from a dairy cow.",
    },
    talkToLarryAfterEmotes = {
      id = "talkToLarryAfterEmotes",
      dialog = { "That's crazy!" },
      highlights = {
        { coords = { 2670, 3988, 1 }, kind = "npc", name = "PENG_LARRY_ICE" },
      },
      text = "Talk to Larry again.",
    },
    talkToLarryAgain = {
      id = "talkToLarryAgain",
      dialog = { "Yes, I have all the materials.", "Yes" },
      highlights = {
        { coords = { 2597, 3266, 0 }, kind = "npc", name = "PENG_LARRY_ZOO" },
      },
      requires = {
        { name = "Oak Planks (unnoted)", quantity = 10 },
        { name = "Steel Nails", quantity = 10 },
        { id = 2347, name = "Hammer" },
        { id = 952, name = "Spade" },
      },
      text = "Talk to Larry again.",
    },
    talkToLarryInRelleka = {
      id = "talkToLarryInRelleka",
      highlights = {
        { coords = { 2707, 3732, 0 }, kind = "npc", name = "PENG_LARRY_RELL" },
      },
      text = "Talk to Larry in Relleka.",
    },
    talkToLarryMissionReport = {
      id = "talkToLarryMissionReport",
      highlights = {
        { coords = { 2597, 3266, 0 }, kind = "npc", name = "PENG_LARRY_ZOO" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 2597, 3266, 0 }, kind = "npc", name = "PENG_LARRY_ZOO" },
          },
          text = "Talk to Larry to exit the penguin suit.",
        },
      },
      text = "Talk to Larry about the mission report, then travel to the sheep farm in Lumbridge.",
    },
    talkToLarryOnIcebergWithSuit = {
      id = "talkToLarryOnIcebergWithSuit",
      dialog = { "It looks like a warning message to keep us away.", "Yes" },
      highlights = {
        { coords = { 2670, 3988, 1 }, kind = "npc", name = "PENG_LARRY_ICE" },
      },
      text = "Talk to Larry on the iceberg.",
    },
    talkToThing = {
      id = "talkToThing",
      highlights = {
        { coords = { 3201, 3266, 0 }, kind = "npc", name = "SHEEP_SHEARER_THE_THING" },
      },
      text = "Talk to the penguins disguised as a sheep in the Lumbridge sheep farm. You will need to use the same 3 emotes as the penguin from the bird hide cutscene.",
    },
    talkToZooPenguin = {
      id = "talkToZooPenguin",
      highlights = {
        { coords = { 2596, 3270, 0 }, kind = "npc", name = "PENG_ZOO" },
      },
      text = "Talk to the zoo penguin.",
    },
    tellLarryAboutArmy = {
      id = "tellLarryAboutArmy",
      highlights = {
        { coords = { 2670, 3988, 1 }, kind = "npc", name = "PENG_LARRY_ICE" },
      },
      text = "Return to Larry to tell him about the penguin army. You can quickly return to him by removing the penguin suit.",
    },
    tellLarryAboutOutpost = {
      id = "tellLarryAboutOutpost",
      dialog = { "Yes" },
      highlights = {
        { coords = { 3212, 3263, 0 }, kind = "npc", name = "PENG_LARRY_ZOO" },
      },
      requires = {
        { id = 1939, name = "Swamp Tar" },
        { id = 314, name = "Feathers", quantity = 5 },
        { name = "Lumbridge mission report" },
      },
      text = "Tell Larry about the outpost and travel back to the iceberg.",
    },
    tellLarryPlans = {
      id = "tellLarryPlans",
      highlights = {
        { coords = { 2670, 3988, 1 }, kind = "npc", name = "PENG_LARRY_ICE" },
      },
      text = "Return to Larry to finish the quest.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes.", "Okay, why not!" },
      highlights = {
        { coords = { 2597, 3266, 0 }, kind = "npc", name = "PENG_LARRY_ZOO" },
      },
      text = "Talk to Larry at the Ardougne Zoo.",
    },
    tuxedoTime = {
      id = "tuxedoTime",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2597, 3266, 0 }, kind = "npc", name = "PENG_LARRY_ZOO" },
      },
      text = "Unequip cape and weapons and right-click Tuxedo-time Larry at the Ardougne Zoo.",
    },
    tuxedoTimeLumbridge = {
      id = "tuxedoTimeLumbridge",
      highlights = {
        { coords = { 3212, 3263, 0 }, kind = "npc", name = "PENG_LARRY_ZOO" },
      },
      text = "Tuxedo-time Larry in the Lumbridge sheep farm.",
    },
    useChasm = {
      id = "useChasm",
      highlights = {
        { coords = { 2657, 10423, 0 }, kind = "object", name = "PENG_BASE_CHASM" },
      },
      text = "Use the chasm to exit the cave.",
    },
    usePlankOnFirmSnow = {
      id = "usePlankOnFirmSnow",
      highlights = {
        { coords = { 2666, 3991, 1 }, kind = "object", name = "PENG_OBSERVER_CABIN_MULTILOC" },
      },
      requires = {
        { name = "Oak Plank" },
      },
      text = "Use an oak plank on the firm snow patch.",
    },
    useSpadeOnBirdHide = {
      id = "useSpadeOnBirdHide",
      highlights = {
        { coords = { 2666, 3991, 1 }, kind = "object", name = "PENG_OBSERVER_CABIN_MULTILOC" },
        { id = 952, kind = "item" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Use a spade on the bird hide to cover it in snow.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "useSpadeOnBirdHide",
          when = {
            { eq = 1, varbit = "PENG_MULTI_HIDE" },
          },
        },
        {
          id = "usePlankOnFirmSnow",
          when = {
            { box = { 2641, 3978, 2681, 4011, 1 } },
          },
        },
        { id = "talkToLarryAgain", when = {} },
      },
      trackerValue = 5,
    },
    { id = "learnPenguinEmotes", trackerValue = 10 },
    {
      rules = {
        {
          id = "talkToLarryAfterEmotes",
          when = {
            { box = { 2641, 3978, 2681, 4011, 1 } },
          },
        },
        { id = "talkToLarryInRelleka", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "returnToRelleka",
          when = {
            { box = { 2641, 3978, 2681, 4011, 1 } },
          },
        },
        { id = "talkToLarryInRelleka", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "bringSuitToLarry",
          when = {
            { has = 10595 },
          },
        },
        {
          id = "makePenguin",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
                { has = 8792 },
              },
            },
          },
        },
        {
          id = "makeClockwork",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        { id = "enterPoh", when = {} },
      },
      trackerValue = 25,
    },
    { id = "talkToLarryOnIcebergWithSuit", trackerValue = 30 },
    {
      rules = {
        {
          text = "Perform the 3 emotes the penguins performed in the bird hide cutscene.",
          when = {
            { eq = 1, varbit = "PENG_DOING_GREETING" },
          },
        },
        {
          id = "talkToZooPenguin",
          when = {
            {
              any = {
                { box = { 2592, 3267, 2597, 3271, 0 } },
                { box = { 2592, 3272, 2595, 3273, 0 } },
              },
            },
          },
        },
        {
          id = "enterPenguinPen",
          when = {
            { eq = 1, varbit = "PENG_TRANSMOG" },
          },
        },
        { id = "tuxedoTime", when = {} },
      },
      trackerValue = 35,
    },
    { id = "talkToZooPenguin", trackerValue = 40 },
    {
      rules = {
        {
          text = "Perform the 3 emotes the penguins performed in the bird hide cutscene.",
          when = {
            {
              all = {
                { eq = 1, varbit = "PENG_DOING_GREETING" },
              },
            },
          },
        },
        {
          id = "talkToThing",
          when = {
            {
              all = {
                { eq = 1, varbit = "PENG_TRANSMOG" },
                { box = { 3170, 3253, 3215, 3285, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2597, 3266, 0 }, kind = "npc", name = "PENG_LARRY_ZOO" },
          },
          text = "Talk to Larry to exit the penguin suit.",
          when = {
            {
              all = {
                { eq = 1, varbit = "PENG_TRANSMOG" },
                { box = { 2592, 3260, 2650, 3290, 0 } },
              },
            },
          },
        },
        { id = "tuxedoTimeLumbridge", when = {} },
      },
      trackerValue = 45,
    },
    { id = "returnToZooPenguin", trackerValue = 50 },
    { id = "returnToThing", trackerValue = 55 },
    { id = "fredTheFarmer", trackerValue = 60 },
    {
      rules = {
        {
          id = "askThingAboutOutpost",
          when = {
            { has = 10593 },
          },
        },
        { id = "stealCowbell", when = {} },
      },
      trackerValue = 65,
    },
    {
      rules = {
        {
          text = "Perform the 3 emotes the penguins performed in the bird hide cutscene.",
          when = {
            { eq = 1, varbit = "PENG_DOING_GREETING" },
          },
        },
        {
          id = "kgpAgent",
          when = {
            { box = { 2641, 3978, 2681, 4011, 1 } },
          },
        },
        { id = "tellLarryAboutOutpost", when = {} },
      },
      trackerValue = 70,
    },
    { id = "noodle1", trackerValue = 75 },
    { id = "noodle2", trackerValue = 80 },
    { id = "kgpAgent2", trackerValue = 85 },
    {
      rules = {
        {
          id = "kgpAgentInAvalanche",
          when = {
            { box = { 2631, 10370, 2672, 10408, 0 } },
          },
        },
        { id = "enterAvalanche", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "kgpAgentInAvalanche",
          when = {
            { box = { 2631, 10370, 2672, 10408, 0 } },
          },
        },
        { id = "enterAvalanche", when = {} },
      },
      trackerValue = 95,
    },
    {
      id = "agilityCourse",
      rules = {
        {
          highlights = {
            { coords = { 2636, 4054, 1 }, kind = "tile" },
          },
          text = "Walk up to the start of the agility course.",
          when = {
            { box = { 2638, 4032, 2648, 4056, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2630, 4057, 0 }, kind = "object", name = "PENG_AGILITY_CRUSHCOURSE_STEPSTONE01" },
          },
          text = "Avoid the ice and exit the water.",
          when = {
            { box = { 2628, 4053, 2635, 4065, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2635, 4065, 1 }, kind = "tile" },
          },
          text = "Jump across the stepping stones.",
          when = {
            { box = { 2630, 4057, 2635, 4065, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2663, 4082, 1 }, kind = "tile" },
          },
          text = "Tread-softly across the icicles.",
          when = {
            { box = { 2635, 4064, 2662, 4088, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2664, 4068, 1 }, kind = "tile" },
          },
          text = "Cross ice to get up the hill.",
          when = {
            { box = { 2663, 4068, 2666, 4084, 1 } },
          },
        },
        {
          highlights = {
            { kind = "npc", name = "PENG_AGILITY_INSTRUCTOR" },
          },
          text = "Talk to the Agility Instructor.",
          when = {
            { box = { 2652, 4035, 2666, 4042, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2633, 10404, 0 }, kind = "object", name = "PENG_BASE_DOUBLE_DOOR_MID_AGILITY" },
          },
          text = "Enter the door to the west of the KGP Agent to begin the agility course.",
          when = {},
        },
      },
      trackerValue = 100,
    },
    { id = "tellLarryAboutArmy", trackerValue = 105 },
    {
      rules = {
        {
          id = "pingPong1",
          when = {
            { box = { 2631, 10370, 2672, 10408, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2638, 4011, 1 }, kind = "object", name = "PENG_AVAL_L" },
          },
          requires = {
            { id = 10595, name = "Clockwork suit" },
          },
          text = "Enter the avalanche as a penguin.",
          when = {},
        },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "pingPong2",
          when = {
            {
              all = {
                { has = 10592 },
                { has = 10593 },
                { box = { 2631, 10370, 2672, 10408, 0 } },
              },
            },
          },
        },
        {
          id = "enterAvalanche3",
          when = {
            {
              all = {
                { has = 10592 },
                { has = 10593 },
              },
            },
          },
        },
        {
          id = "stealCowbell",
          when = {
            { has = 10592 },
          },
        },
        {
          id = "removePenguinSuitForBongos",
          when = {
            { eq = 1, varbit = "PENG_TRANSMOG" },
          },
        },
        { id = "makeBongos", when = {} },
      },
      trackerValue = 115,
    },
    {
      rules = {
        {
          id = "enterWarRoom",
          when = {
            { box = { 2641, 10410, 2671, 10419, 0 } },
          },
        },
        {
          id = "openControlDoor",
          when = {
            { gte = 2, varbit = "PENG_MULTI_KGP" },
          },
        },
        {
          id = "pingPong3",
          when = {
            { box = { 2631, 10370, 2672, 10408, 0 } },
          },
        },
        { id = "enterAvalanche3", when = {} },
      },
      trackerValue = 120,
    },
    { id = "killIcelords", trackerValue = 125 },
    {
      rules = {
        {
          id = "exitIcelordPen",
          when = {
            { box = { 2639, 10422, 2652, 10428, 0 } },
          },
        },
        {
          id = "useChasm",
          when = {
            { box = { 2636, 10418, 2656, 10429, 0 } },
          },
        },
        { id = "tellLarryPlans", when = {} },
      },
      trackerValue = 130,
    },
  },
  spec = "1.0",
}
