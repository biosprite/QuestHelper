return {
  id = "eagles__peak",
  title = "Eagles' Peak",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "EAGLEPEAK" },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "2500 Hunter XP",
      "Ability to use Box Traps",
      "Ability to use Eagle Transport System",
      "Ability to hunt Rabbits.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 14768, name = "Ardougne teleport" },
      },
      steps = { "topStep" },
      name = "Start the quest",
    },
    {
      requirements = {
        {
          id = 9083,
          name = "Teleport to Eagle's Peak. Fairy ring (AKQ), Necklace of passage (The Outpost [2])",
        },
      },
      steps = { "inspectBooks", "clickBook", "useFeatherOnDoor" },
      name = "Go to Eagles' Peak",
    },
    { steps = { "enterPeak", "shoutAtNickolaus", "pickupFeathers" }, name = "In Eagles' Peak" },
    {
      requirements = {
        { id = 1765, name = "Yellow dye" },
        { id = 995, name = "Coins", quantity = 50 },
        { id = 1939, name = "Swamp tar" },
        { id = 10167, name = "Eagle feather", quantity = 10 },
      },
      recommended = {
        { id = 14753, name = "Varrock teleport" },
        {
          id = 9083,
          name = "Teleport to Eagle's Peak. Fairy ring (AKQ), Necklace of passage (The Outpost [2])",
        },
      },
      steps = { "goToFancyStore", "speakAsyffAgain" },
      name = "Make a disguise",
    },
    {
      requirements = {
        { id = 10172, name = "Fake beak", quantity = 2 },
        { id = 10171, name = "Eagle cape", quantity = 2 },
      },
      recommended = {
        {
          id = 9083,
          name = "Teleport to Eagle's Peak. Fairy ring (AKQ), Necklace of passage (The Outpost [2])",
        },
      },
      steps = { "returnToEaglesPeak" },
      name = "Return to Eagles' Peak",
    },
    {
      steps = { "enterBronzeRoom", "attemptToTakeBronzeFeather", "winch1", "grabBronzeFeather", "enterMainCavernFromBronze" },
      name = "Get the bronze feather",
    },
    {
      steps = {
        "enterSilverRoom",
        "inspectSilverPedestal",
        "inspectRocks1",
        "inspectRocks2",
        "inspectOpening",
        "threatenKebbit",
        "pickupSilverFeather",
        "enterMainCavernFromSilver",
      },
      name = "Get the silver feather",
    },
    {
      steps = {
        "enterGoldRoom",
        "collectFeed",
        "pullLever1Down",
        "fillFeeder1",
        "fillFeeder2",
        "pullLever2Down",
        "pushLever1Up",
        "fillFeeder4",
        "pullLever3Down",
        "fillFeeder5",
        "pullLever4Down",
        "fillFeeder6",
        "fillFeeder4Again",
        "grabGoldFeather",
        "enterMainCavernFromGold",
      },
      name = "Get the golden feather",
    },
    {
      steps = { "useFeathersOnStoneDoor", "sneakPastEagle", "speakToNickolaus" },
      name = "Free Nickolaus",
    },
    {
      requirements = {
        { id = 14768, name = "Ardougne teleport" },
      },
      steps = { "speakToNickolausInTheCamp", "speakToCharlieAgain" },
      name = "Learn how to catch ferrets",
    },
  },
  stepDefs = {
    attemptToTakeBronzeFeather = {
      id = "attemptToTakeBronzeFeather",
      highlights = {
        { coords = { 1974, 4915, 2 }, kind = "object", name = "EAGLEPEAK_NET_TRAP_INACTIVE" },
      },
      text = "Try to take the feather from the pedestal.",
    },
    clickBook = {
      id = "clickBook",
      requires = {
        { id = 10173, name = "Bird book" },
      },
      text = "Click the Bird Book for a Metal Feather.",
    },
    collectFeed = {
      id = "collectFeed",
      highlights = {
        { coords = { 1958, 4906, 2 }, kind = "object", name = "EAGLEPEAK_BIRDSEED_DISPENSER" },
      },
      requires = {
        { id = 10178, name = "Odd bird seed", quantity = 6 },
      },
      text = "Collect 6 birdseed from the Birdseed holder.",
    },
    enterBronzeRoom = {
      id = "enterBronzeRoom",
      highlights = {
        { coords = { 1986, 4949, 3 }, kind = "object", name = "EAGLEPEAK_PUZZLE3_ENTRANCEMID" },
      },
      text = "Enter the south-western cavern of Eagles' Peak.",
    },
    enterGoldRoom = {
      id = "enterGoldRoom",
      highlights = {
        { coords = { 2023, 4982, 3 }, kind = "object", name = "EAGLEPEAK_PUZZLE1_ENTRANCEMID" },
      },
      text = "Enter the tunnel in the north east of the main cavern.",
    },
    enterMainCavernFromBronze = {
      id = "enterMainCavernFromBronze",
      highlights = {
        { coords = { 1974, 4907, 2 }, kind = "object", name = "EAGLEPEAK_PUZZLE3_EXITMID" },
      },
      text = "Return to the main cavern.",
    },
    enterMainCavernFromGold = {
      id = "enterMainCavernFromGold",
      highlights = {
        { coords = { 1957, 4909, 2 }, kind = "object", name = "EAGLEPEAK_PUZZLE1_EXITMID" },
      },
      text = "Return to the main cavern.",
    },
    enterMainCavernFromSilver = {
      id = "enterMainCavernFromSilver",
      highlights = {
        { coords = { 1947, 4867, 2 }, kind = "object", name = "EAGLEPEAK_PUZZLE2_EXITMID" },
      },
      text = "Return to the main cavern.",
    },
    enterPeak = {
      id = "enterPeak",
      highlights = {
        { coords = { 2329, 3495, 0 }, kind = "object", name = "EAGLEPEAK_ENTRANCE_CAVE_MULTI" },
      },
      text = "Enter Eagles' Peak through the Rocky Outcrop.",
    },
    enterSilverRoom = {
      id = "enterSilverRoom",
      highlights = {
        { coords = { 1986, 4972, 3 }, kind = "object", name = "EAGLEPEAK_PUZZLE2_ENTRANCEMID" },
      },
      text = "Enter the north-western cavern of Eagles' Peak.",
    },
    fillFeeder1 = {
      id = "fillFeeder1",
      highlights = {
        { coords = { 1966, 4890, 2 }, kind = "object", name = "EAGLEPEAK_BIRD_FEEDER4" },
        { id = 10178, kind = "item" },
      },
      requires = {
        { id = 10178, name = "Odd bird seed" },
      },
      text = "Use the odd bird seed on the Bird feeder in the far south eastern corner.",
    },
    fillFeeder2 = {
      id = "fillFeeder2",
      highlights = {
        { coords = { 1962, 4894, 2 }, kind = "object", name = "EAGLEPEAK_BIRD_FEEDER3" },
        { id = 10178, kind = "item" },
      },
      requires = {
        { id = 10178, name = "Odd bird seed" },
      },
      text = "Use the odd bird seed on the marked Bird feeder.",
    },
    fillFeeder4 = {
      id = "fillFeeder4",
      highlights = {
        { coords = { 1947, 4898, 2 }, kind = "object", name = "EAGLEPEAK_BIRD_FEEDER2" },
        { id = 10178, kind = "item" },
      },
      requires = {
        { id = 10178, name = "Odd bird seed" },
      },
      text = "Put odd bird feed into the feeder in the north east of the room.",
    },
    fillFeeder4Again = {
      id = "fillFeeder4Again",
      highlights = {
        { coords = { 1947, 4898, 2 }, kind = "object", name = "EAGLEPEAK_BIRD_FEEDER2" },
        { id = 10178, kind = "item" },
      },
      requires = {
        { id = 10178, name = "Odd bird seed" },
      },
      text = "Put odd bird feed into the feeder in the south of the room.",
    },
    fillFeeder5 = {
      id = "fillFeeder5",
      highlights = {
        { coords = { 1945, 4915, 2 }, kind = "object", name = "EAGLEPEAK_BIRD_FEEDER1" },
        { id = 10178, kind = "item" },
      },
      requires = {
        { id = 10178, name = "Odd bird seed" },
      },
      text = "Put odd bird feed into the feeder in the south of the room.",
    },
    fillFeeder6 = {
      id = "fillFeeder6",
      highlights = {
        { coords = { 1935, 4897, 2 }, kind = "object", name = "EAGLEPEAK_BIRD_FEEDER2A" },
        { id = 10178, kind = "item" },
      },
      requires = {
        { id = 10178, name = "Odd bird seed" },
      },
      text = "Put odd bird feed into the feeder in the south west of the room",
    },
    goToFancyStore = {
      id = "goToFancyStore",
      dialog = { "Well, specifically I'm after a couple of bird costumes." },
      highlights = {
        { coords = { 3281, 3398, 0 }, kind = "npc", name = "TAILORP" },
      },
      requires = {
        { id = 1765, name = "Yellow dye" },
        { id = 995, name = "Coins", quantity = 50 },
        { id = 1939, name = "Swamp tar" },
        { id = 10167, name = "Eagle feather", quantity = 10 },
      },
      text = "Go speak to Asyff in south-east Varrock to have a disguise made.",
    },
    grabBronzeFeather = {
      id = "grabBronzeFeather",
      highlights = {
        { coords = { 1974, 4915, 2 }, kind = "object", name = "EAGLEPEAK_DUNGEON_PEDESTAL_PUZZLE3" },
      },
      text = "Take the feather from the pedestal.",
    },
    grabGoldFeather = {
      id = "grabGoldFeather",
      highlights = {
        { coords = { 1928, 4907, 2 }, kind = "object", name = "EAGLEPEAK_DUNGEON_PEDESTAL_PUZZLE1" },
      },
      text = "Grab the Golden feather from the pedestal.",
    },
    inspectBooks = {
      id = "inspectBooks",
      dialog = { "The Outpost" },
      highlights = {
        { coords = { 2319, 3506, 0 }, kind = "object", name = "EAGLEPEAK_BOOKS_MULTI" },
      },
      text = "Go to the camp north of Eagles' Peak and search the pile of books for a Bird Book. The closest fairy ring is AKQ or teleport to The Outpost using the Necklace of Passage.",
    },
    inspectOpening = {
      id = "inspectOpening",
      highlights = {
        { coords = { 1971, 4886, 2 }, kind = "object", name = "EAGLEPEAK_KEBBIT_CAVEMID" },
      },
      text = "Inspect the opening north of the second rock.",
    },
    inspectRocks1 = {
      id = "inspectRocks1",
      highlights = {
        { coords = { 1961, 4875, 2 }, kind = "object", name = "EAGLEPEAK_HUNTING_TRAIL_SPAWN1" },
      },
      text = "Inspect the rocks east of the pedestal.",
    },
    inspectRocks2 = {
      id = "inspectRocks2",
      highlights = {
        { coords = { 1967, 4879, 2 }, kind = "object", name = "EAGLEPEAK_HUNTING_TRAIL_SPAWN2" },
      },
      text = "Inspect the rocks north east of the last rock.",
    },
    inspectSilverPedestal = {
      id = "inspectSilverPedestal",
      highlights = {
        { coords = { 1947, 4873, 2 }, kind = "object", name = "EAGLEPEAK_DUNGEON_PEDESTAL_PUZZLE2" },
      },
      text = "Inspect the Stone Pedestal here.",
    },
    leavePeak = {
      id = "leavePeak",
      highlights = {
        { coords = { 1993, 4983, 3 }, kind = "object", name = "EAGLEPEAK_HUMAN_EXITMID" },
      },
      text = "Speak to Nickolaus in his camp north of Eagles' Peak.",
    },
    pickUpActualSilverFeather = {
      id = "pickUpActualSilverFeather",
      requires = {
        { id = 10176, name = "Silver feather" },
      },
      text = "Pick up the silver feather.",
    },
    pickupFeathers = {
      id = "pickupFeathers",
      highlights = {
        { coords = { 2005, 4972, 3 }, kind = "object", name = "EAGLEPEAK_FEATHER_PILE" },
      },
      requires = {
        { id = 10167, name = "Eagle feather", quantity = 10 },
      },
      text = "Pick up 10 Eagle feathers from the piles in the main cavern.",
    },
    pickupSilverFeather = {
      id = "pickupSilverFeather",
      highlights = {
        { coords = { 1971, 4886, 2 }, kind = "object", name = "EAGLEPEAK_KEBBIT_CAVEMID" },
      },
      substeps = {
        { id = "pickUpActualSilverFeather" },
      },
      text = "Pick up the silver feather. If it's despawned, inspect the opening to get it.",
    },
    pullLever1Down = {
      id = "pullLever1Down",
      highlights = {
        { coords = { 1943, 4911, 2 }, kind = "object", name = "EAGLEPEAK_PUZZLE1_LEVER3" },
      },
      text = "Pull the lever west of the entrance down.",
    },
    pullLever2Down = {
      id = "pullLever2Down",
      highlights = {
        { coords = { 1978, 4891, 2 }, kind = "object", name = "EAGLEPEAK_PUZZLE1_LEVER4" },
      },
      text = "Pull the lever in the south east corner down.",
    },
    pullLever3Down = {
      id = "pullLever3Down",
      highlights = {
        { coords = { 1935, 4902, 2 }, kind = "object", name = "EAGLEPEAK_PUZZLE1_LEVER1" },
      },
      text = "Pull the lever in the south west corner down.",
    },
    pullLever4Down = {
      id = "pullLever4Down",
      highlights = {
        { coords = { 1925, 4915, 2 }, kind = "object", name = "EAGLEPEAK_PUZZLE1_LEVER2" },
      },
      text = "Pull the lever in the north west corner down.",
    },
    pushLever1Up = {
      id = "pushLever1Up",
      highlights = {
        { coords = { 1943, 4911, 2 }, kind = "object", name = "EAGLEPEAK_PUZZLE1_LEVER3" },
      },
      text = "Push the lever west of the entrance up.",
    },
    returnToEaglesPeak = {
      id = "returnToEaglesPeak",
      highlights = {
        { coords = { 2329, 3495, 0 }, kind = "object", name = "EAGLEPEAK_ENTRANCE_CAVE_MULTI" },
      },
      requires = {
        { id = 10172, name = "Fake beak", quantity = 2 },
        { id = 10171, name = "Eagle cape", quantity = 2 },
      },
      text = "Enter Eagles' Peak through the Rocky Outcrop.",
    },
    shoutAtNickolaus = {
      id = "shoutAtNickolaus",
      dialog = {
        "The Ardougne zookeeper sent me to find you.",
        "Well if you gave me a ferret I could take it back for you.",
        "Could I help at all?",
      },
      highlights = {
        { coords = { 2006, 4960, 3 }, kind = "npc", name = "EAGLEPEAK_NICKOLAUS_SHOUT" },
      },
      text = "Shout to Nickolaus from across the chasm.",
    },
    sneakPastEagle = {
      id = "sneakPastEagle",
      highlights = {
        { coords = { 2008, 4955, 3 }, kind = "npc", name = "EAGLEPEAK_EAGLE_GUARD" },
      },
      requires = {
        { id = 10172, name = "Fake beak", quantity = 2 },
        { id = 10171, name = "Eagle cape", quantity = 2 },
      },
      text = "Go through the feather door and sneak past the Eagle whilst wearing your eagle disguise.",
    },
    speakAsyffAgain = {
      id = "speakAsyffAgain",
      dialog = { "I've got the feathers and materials you requested.", "Okay, here are the materials. Eagle me up." },
      highlights = {
        { coords = { 3281, 3398, 0 }, kind = "npc", name = "TAILORP" },
      },
      requires = {
        { id = 1765, name = "Yellow dye" },
        { id = 995, name = "Coins", quantity = 50 },
        { id = 1939, name = "Swamp tar" },
        { id = 10167, name = "Eagle feather", quantity = 10 },
      },
      text = "Speak to Asyff again.",
    },
    speakToCharlieAgain = {
      id = "speakToCharlieAgain",
      highlights = {
        { coords = { 2607, 3264, 0 }, kind = "npc", name = "EAGLEPEAK_ZOOKEEPER_CHARLIE" },
      },
      requires = {
        { id = 10092, name = "Ferret" },
      },
      text = "Bring the ferret back to Charlie in Ardougne Zoo.",
    },
    speakToNickolaus = {
      id = "speakToNickolaus",
      highlights = {
        { coords = { 2006, 4960, 3 }, kind = "npc", name = "EAGLEPEAK_NICKOLAUS_NORMAL" },
      },
      requires = {
        { id = 10172, name = "Fake beak", quantity = 2 },
        { id = 10171, name = "Eagle cape", quantity = 2 },
      },
      text = "Speak to Nickolaus.",
    },
    speakToNickolausInTheCamp = {
      id = "speakToNickolausInTheCamp",
      dialog = { "Well I was originally sent to find you because of a ferret.", "That sounds good to me." },
      highlights = {
        { coords = { 2317, 3504, 0 }, kind = "npc", name = "EAGLEPEAK_NICKOLAUS_NORMAL" },
      },
      substeps = {
        { id = "leavePeak" },
      },
      text = "Speak to Nickolaus in his camp north of Eagles' Peak.",
    },
    threatenKebbit = {
      id = "threatenKebbit",
      dialog = { "Taunt the kebbit." },
      highlights = {
        { coords = { 1971, 4880, 2 }, kind = "npc", name = "EAGLEPEAK_UBER_KEBBIT" },
      },
      text = "Right-click threaten the Kebbit that appears. If the kebbit's gone, re-inspect the opening.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Ah, you sound like someone who needs a quest doing!", "Sure. Any idea where I should start looking?", "Yes." },
      highlights = {
        { coords = { 2607, 3264, 0 }, kind = "npc", name = "EAGLEPEAK_ZOOKEEPER_CHARLIE" },
      },
      text = "Speak to Charlie in the Ardougne Zoo.",
    },
    useBronzeFeathersOnStoneDoor = {
      id = "useBronzeFeathersOnStoneDoor",
      highlights = {
        { coords = { 2003, 4948, 3 }, kind = "object", name = "EAGLEPEAK_GATE_MIRROR" },
        { id = 10177, kind = "item" },
      },
      requires = {
        { id = 10177, name = "Bronze feather" },
      },
      text = "Use the bronze feather on the door.",
    },
    useBronzeSilverFeathersOnStoneDoor = {
      id = "useBronzeSilverFeathersOnStoneDoor",
      highlights = {
        { coords = { 2003, 4948, 3 }, kind = "object", name = "EAGLEPEAK_GATE_MIRROR" },
        { id = 10176, kind = "item" },
      },
      requires = {
        { id = 10176, name = "Silver feather" },
        { id = 10177, name = "Bronze feather" },
      },
      text = "Use the bronze and silver feathers on the door.",
    },
    useFeatherOnDoor = {
      id = "useFeatherOnDoor",
      highlights = {
        { coords = { 2329, 3495, 0 }, kind = "object", name = "EAGLEPEAK_ENTRANCE_CAVE_MULTI" },
        { id = 10174, kind = "item" },
      },
      requires = {
        { id = 10174, name = "Metal feather" },
      },
      text = "Use the Metal Feather on the Rocky Outcrop on Eagles' Peak.",
    },
    useFeathersOnStoneDoor = {
      id = "useFeathersOnStoneDoor",
      highlights = {
        { coords = { 2003, 4948, 3 }, kind = "object", name = "EAGLEPEAK_GATE_MIRROR" },
      },
      requires = {
        { name = "Golden feather" },
        { id = 10176, name = "Silver feather" },
        { id = 10177, name = "Bronze feather" },
      },
      substeps = {
        { id = "useBronzeFeathersOnStoneDoor" },
        { id = "useSilverFeathersOnStoneDoor" },
        { id = "useGoldFeathersOnStoneDoor" },
        { id = "useBronzeSilverFeathersOnStoneDoor" },
        { id = "useGoldBronzeFeathersOnStoneDoor" },
        { id = "useGoldSilverFeathersOnStoneDoor" },
      },
      text = "Use all three feathers on the door.",
    },
    useGoldBronzeFeathersOnStoneDoor = {
      id = "useGoldBronzeFeathersOnStoneDoor",
      highlights = {
        { coords = { 2003, 4948, 3 }, kind = "object", name = "EAGLEPEAK_GATE_MIRROR" },
      },
      requires = {
        { name = "Golden feather" },
        { id = 10177, name = "Bronze feather" },
      },
      text = "Use the bronze and golden feathers on the door.",
    },
    useGoldFeathersOnStoneDoor = {
      id = "useGoldFeathersOnStoneDoor",
      highlights = {
        { coords = { 2003, 4948, 3 }, kind = "object", name = "EAGLEPEAK_GATE_MIRROR" },
      },
      requires = {
        { name = "Golden feather" },
      },
      text = "Use the golden feather on the door.",
    },
    useGoldSilverFeathersOnStoneDoor = {
      id = "useGoldSilverFeathersOnStoneDoor",
      highlights = {
        { coords = { 2003, 4948, 3 }, kind = "object", name = "EAGLEPEAK_GATE_MIRROR" },
      },
      requires = {
        { name = "Golden feather" },
        { id = 10176, name = "Silver feather" },
        { id = 10177, name = "Bronze feather" },
      },
      text = "Use the silver and golden feathers on the door.",
    },
    useSilverFeathersOnStoneDoor = {
      id = "useSilverFeathersOnStoneDoor",
      highlights = {
        { coords = { 2003, 4948, 3 }, kind = "object", name = "EAGLEPEAK_GATE_MIRROR" },
        { id = 10176, kind = "item" },
      },
      requires = {
        { id = 10176, name = "Silver feather" },
      },
      text = "Use the silver feather on the door.",
    },
    winch1 = {
      id = "winch1",
      highlights = {
        { coords = { 1970, 4919, 2 }, kind = "object", name = "EAGLEPEAK_WINCH1" },
      },
      substeps = {
        { id = "winch2" },
        { id = "winch3" },
        { id = "winch4" },
      },
      text = "Use the winches in the corners of the room.",
    },
    winch2 = {
      id = "winch2",
      highlights = {
        { coords = { 1978, 4919, 2 }, kind = "object", name = "EAGLEPEAK_WINCH2" },
      },
      text = "Use the winches in the corners of the room.",
    },
    winch3 = {
      id = "winch3",
      highlights = {
        { coords = { 1970, 4910, 2 }, kind = "object", name = "EAGLEPEAK_WINCH3" },
      },
      text = "Use the winches in the corners of the room.",
    },
    winch4 = {
      id = "winch4",
      highlights = {
        { coords = { 1978, 4910, 2 }, kind = "object", name = "EAGLEPEAK_WINCH4" },
      },
      text = "Use the winches in the corners of the room.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "clickBook",
          when = {
            { has = 10173 },
          },
        },
        { id = "inspectBooks", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "useFeatherOnDoor",
          when = {
            { has = 10174 },
          },
        },
        {
          highlights = {
            { coords = { 2319, 3506, 0 }, kind = "object", name = "EAGLEPEAK_BOOKS_MESSY" },
          },
          text = "Go to the camp north of Eagles' Peak and search the pile of books to get the Metal Feather back.",
          when = {},
        },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "useSilverFeathersOnStoneDoor",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER1" },
                { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                {
                  any = {
                    { has = 10176 },
                    { eq = 6, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useBronzeFeathersOnStoneDoor",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER1" },
                {
                  any = {
                    { has = 10177 },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                  },
                },
                { eq = 6, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
              },
            },
          },
        },
        {
          id = "useGoldFeathersOnStoneDoor",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER1" },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                { eq = 6, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
              },
            },
          },
        },
        {
          id = "useGoldBronzeFeathersOnStoneDoor",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER1" },
                  },
                },
                {
                  any = {
                    { has = 10177 },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                  },
                },
                { eq = 6, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
              },
            },
          },
        },
        {
          id = "useGoldSilverFeathersOnStoneDoor",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER1" },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                {
                  any = {
                    { has = 10176 },
                    { eq = 6, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useBronzeSilverFeathersOnStoneDoor",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER1" },
                {
                  any = {
                    { has = 10177 },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                  },
                },
                {
                  any = {
                    { has = 10176 },
                    { eq = 6, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useFeathersOnStoneDoor",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER1" },
                  },
                },
                {
                  any = {
                    { has = 10177 },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                  },
                },
                {
                  any = {
                    { has = 10176 },
                    { eq = 6, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMainCavernFromGold",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER1" },
                  },
                },
              },
            },
          },
        },
        {
          id = "grabGoldFeather",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD3" },
              },
            },
          },
        },
        {
          id = "fillFeeder6",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE1" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE2" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD2" },
              },
            },
          },
        },
        {
          id = "fillFeeder4Again",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE1" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE2" },
              },
            },
          },
        },
        {
          id = "pullLever3Down",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE2" },
              },
            },
          },
        },
        {
          id = "pullLever4Down",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 0, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE4" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE1" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD1" },
              },
            },
          },
        },
        {
          id = "fillFeeder5",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 0, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE4" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE1" },
              },
            },
          },
        },
        {
          id = "pullLever3Down",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 0, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE4" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD2" },
              },
            },
          },
        },
        {
          id = "fillFeeder4",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 0, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE4" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1931, 4916, 2 }, kind = "object", name = "EAGLEPEAK_BIRD_FEEDER1A" },
            { id = 10178, kind = "item" },
          },
          requires = {
            { id = 10178, name = "Odd bird seed" },
          },
          text = "Put odd bird feed in the feeder in the north west of the room.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE4" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD1" },
              },
            },
          },
        },
        {
          id = "pushLever1Up",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE4" },
              },
            },
          },
        },
        {
          id = "pullLever2Down",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD5" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD4" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1962, 4901, 2 }, kind = "object", name = "EAGLEPEAK_BIRD_FEEDER3A" },
            { id = 10178, kind = "item" },
          },
          requires = {
            { id = 10178, name = "Odd bird seed" },
          },
          text = "Use the odd bird seed on the marked Bird feeder, as you've moved the wrong bird.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD4" },
              },
            },
          },
        },
        {
          id = "fillFeeder2",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_MECHBIRD5" },
              },
            },
          },
        },
        {
          id = "fillFeeder1",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE1_GATE3" },
              },
            },
          },
        },
        {
          id = "pullLever1Down",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
                { has = 10178, quantity = 6 },
              },
            },
          },
        },
        {
          id = "collectFeed",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 1924, 4890, 1959, 4921, 2 } },
                    { box = { 1959, 4890, 1985, 4901, 2 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterGoldRoom",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                {
                  any = {
                    { has = 10176 },
                    { eq = 6, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
                  },
                },
                {
                  any = {
                    { has = 10177 },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMainCavernFromSilver",
          when = {
            {
              all = {
                { box = { 1925, 4863, 1976, 4885, 2 } },
                {
                  any = {
                    { has = 10176 },
                    { eq = 6, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickUpActualSilverFeather",
          when = {
            {
              all = {
                { box = { 1925, 4863, 1976, 4885, 2 } },
                { npc = 10176 },
              },
            },
          },
        },
        {
          id = "pickupSilverFeather",
          when = {
            {
              all = {
                { box = { 1925, 4863, 1976, 4885, 2 } },
                { eq = 5, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
              },
            },
          },
        },
        {
          id = "threatenKebbit",
          when = {
            {
              all = {
                { box = { 1925, 4863, 1976, 4885, 2 } },
                { eq = 4, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
              },
            },
          },
        },
        {
          id = "inspectOpening",
          when = {
            {
              all = {
                { box = { 1925, 4863, 1976, 4885, 2 } },
                { eq = 3, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
              },
            },
          },
        },
        {
          id = "inspectRocks2",
          when = {
            {
              all = {
                { box = { 1925, 4863, 1976, 4885, 2 } },
                { eq = 2, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
              },
            },
          },
        },
        {
          id = "inspectRocks1",
          when = {
            {
              all = {
                { box = { 1925, 4863, 1976, 4885, 2 } },
                { eq = 1, varbit = "EAGLEPEAK_PUZZLE2_TRACKING" },
              },
            },
          },
        },
        {
          id = "inspectSilverPedestal",
          when = {
            {
              all = {
                { box = { 1925, 4863, 1976, 4885, 2 } },
              },
            },
          },
        },
        {
          id = "enterSilverRoom",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                {
                  any = {
                    { has = 10177 },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMainCavernFromBronze",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { has = 10177 },
                    { eq = 1, varbit = "EAGLEPEAK_EAGLEDOOR_FEATHER3" },
                  },
                },
              },
            },
          },
        },
        {
          id = "grabBronzeFeather",
          when = {
            {
              all = {
                { eq = 0, varbit = "EAGLEPEAK_PUZZLE3_NETTRAP" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "winch4",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 0, varbit = "EAGLEPEAK_PUZZLE3_WINCH4" },
              },
            },
          },
        },
        {
          id = "winch3",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 0, varbit = "EAGLEPEAK_PUZZLE3_WINCH3" },
              },
            },
          },
        },
        {
          id = "winch2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 0, varbit = "EAGLEPEAK_PUZZLE3_WINCH2" },
              },
            },
          },
        },
        {
          id = "winch1",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 0, varbit = "EAGLEPEAK_PUZZLE3_WINCH1" },
              },
            },
          },
        },
        {
          id = "attemptToTakeBronzeFeather",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 5, varbit = "EAGLEPEAK_NICKOLAUS_CHAT" },
              },
            },
          },
        },
        {
          id = "enterBronzeRoom",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
                { eq = 5, varbit = "EAGLEPEAK_NICKOLAUS_CHAT" },
              },
            },
          },
        },
        {
          id = "returnToEaglesPeak",
          when = {
            {
              all = {
                { eq = 5, varbit = "EAGLEPEAK_NICKOLAUS_CHAT" },
              },
            },
          },
        },
        {
          id = "speakAsyffAgain",
          when = {
            {
              all = {
                { eq = 4, varbit = "EAGLEPEAK_NICKOLAUS_CHAT" },
                { has = 10167, quantity = 10 },
              },
            },
          },
        },
        {
          id = "goToFancyStore",
          when = {
            {
              all = {
                { eq = 3, varbit = "EAGLEPEAK_NICKOLAUS_CHAT" },
                { has = 10167, quantity = 10 },
              },
            },
          },
        },
        {
          id = "pickupFeathers",
          when = {
            {
              all = {
                { eq = 3, varbit = "EAGLEPEAK_NICKOLAUS_CHAT" },
                { box = { 1983, 4940, 2035, 4987, 3 } },
              },
            },
          },
        },
        {
          id = "shoutAtNickolaus",
          when = {
            { box = { 1983, 4940, 2035, 4987, 3 } },
          },
        },
        { id = "enterPeak", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "speakToNickolaus",
          when = {
            {
              all = {
                { box = { 2002, 4956, 2010, 4962, 3 } },
              },
            },
          },
        },
        {
          id = "sneakPastEagle",
          when = {
            {
              all = {
                { box = { 1983, 4940, 2035, 4987, 3 } },
              },
            },
          },
        },
        { id = "enterPeak", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "leavePeak",
          when = {
            { box = { 1983, 4940, 2035, 4987, 3 } },
          },
        },
        { id = "speakToNickolausInTheCamp", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "leavePeak",
          when = {
            { box = { 1983, 4940, 2035, 4987, 3 } },
          },
        },
        { id = "speakToNickolausInTheCamp", when = {} },
      },
      trackerValue = 30,
    },
    { id = "speakToCharlieAgain", trackerValue = 35 },
  },
  spec = "1.0",
}
