return {
  id = "cabin_fever",
  title = "Cabin Fever",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "FEVER_QUEST" },
  requirements = {
    quests = {
      { title = "Pirates Treasure" },
      { title = "Rum Deal" },
      { title = "Priest In Peril" },
    },
    skills = {
      { level = 42, skill = "Agility" },
      { level = 45, skill = "Crafting" },
      { level = 50, skill = "Smithing" },
      { level = 40, skill = "Ranged" },
    },
  },
  recommended = {
    items = {
      { name = "Food", quantity = -1 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "7000 Smithing XP",
      "7000 Crafting XP",
      "7000 Agility XP",
      "10000 x Coins",
      "1 x The Book o' Piracy",
      "Access to Mos Le'Harmless",
      "Access to Cave Horrors and the ability to receive them as a Slayer Task.",
      "Charter Ship prices are now halved.",
      "Ability to play the Trouble Brewing minigame.",
    },
  },
  sections = {
    { steps = { "talkToBill", "talkToBillOnBoat" }, name = "Starting off" },
    {
      steps = {
        "take4Ropes",
        "take1Fuse",
        "takeTinderbox",
        "leaveHullForSabo",
        "climbUpNetForSabo",
        "useRopeOnSailForSabo",
        "useFuseOnEnemyBarrel",
        "lightEnemyFuse",
        "climbEnemyNetAfterSabo",
        "useRopeOnEnemySailAfterSabo",
        "talkToBillAfterSabo",
      },
      name = "Sabotage",
    },
    {
      steps = { "goDownToFixLeak", "takeHoleItems1", "repairHole1", "pasteHole1", "goUpAfterRepair", "talkToBillAfterRepair" },
      name = "Repair",
    },
    {
      steps = {
        "goUpToSailToLoot",
        "useRopeOnSailToLoot",
        "enterEnemyHullForLoot",
        "lootEnemyShip",
        "enterHullWithLoot",
        "useLootOnChest",
        "goUpAfterLoot",
        "talkToBillAfterLoot",
      },
      name = "Plunder the pirates",
    },
    {
      steps = { "takeBarrel", "goUpWithBarrel", "useBarrel", "talkToBillAfterBarrel" },
      name = "Repair the cannon",
    },
    {
      steps = {
        "getRamrod",
        "goUpToCannon",
        "getPowder",
        "usePowder",
        "useRamrod",
        "useCanister",
        "useFuse",
        "fireCannon",
        "repeatCanisterSteps",
        "talkToBillAfterCanisterCannon",
      },
      name = "Fire canisters",
    },
    {
      steps = {
        "goDownForBalls",
        "getBalls",
        "goUpToCannonWithBalls",
        "getPowderForBalls",
        "usePowderForBalls",
        "useRamrodForBalls",
        "useBall",
        "useFuseForBalls",
        "fireCannonForBalls",
        "repeatBallSteps",
      },
      name = "Fire cannon balls",
    },
  },
  shared = {
    setSail = {
      rules = {
        {
          id = "talkToBillOnBoat",
          when = {
            { box = { 3712, 3488, 3716, 3507, 0 } },
          },
        },
        { id = "goOnBillBoat", when = {} },
      },
    },
  },
  stepDefs = {
    climbEnemyNetAfterSabo = {
      id = "climbEnemyNetAfterSabo",
      highlights = {
        { coords = { 1823, 4834, 1 }, kind = "object", name = "FEVER_CLIMBING_NET" },
      },
      text = "Climb the climbing net.",
    },
    climbNetWithLoot = {
      id = "climbNetWithLoot",
      highlights = {
        { coords = { 1823, 4834, 1 }, kind = "object", name = "FEVER_CLIMBING_NET" },
      },
      text = "Return the plunder to the chest in Bill's hull.",
    },
    climbUpNetForSabo = {
      id = "climbUpNetForSabo",
      highlights = {
        { coords = { 1816, 4831, 1 }, kind = "object", name = "FEVER_CLIMBING_NET" },
      },
      text = "Climb the climbing net.",
    },
    enterEnemyHullForLoot = {
      id = "enterEnemyHullForLoot",
      highlights = {
        { coords = { 1824, 4829, 1 }, kind = "object", name = "FEVER_SHIP_LADDERTOP" },
      },
      text = "Enter the ship's hull to loot it.",
    },
    enterHull = {
      id = "enterHull",
      highlights = {
        { coords = { 1815, 4836, 1 }, kind = "object", name = "FEVER_SHIP_LADDERTOP" },
      },
      text = "Enter the ship's hull.",
    },
    enterHullWithLoot = {
      id = "enterHullWithLoot",
      highlights = {
        { coords = { 1815, 4836, 1 }, kind = "object", name = "FEVER_SHIP_LADDERTOP" },
      },
      substeps = {
        { id = "leaveEnemyHullWithLoot" },
        { id = "climbNetWithLoot" },
        { id = "useRopeOnSailWithLoot" },
      },
      text = "Return the plunder to the chest in Bill's hull.",
    },
    fireCannon = {
      id = "fireCannon",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Fire the cannon!",
    },
    fireCannonForBalls = {
      id = "fireCannonForBalls",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Fire the cannon!",
    },
    getBalls = {
      id = "getBalls",
      highlights = {
        { coords = { 1816, 4833, 0 }, kind = "object", name = "FEVER_WEAPON_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_WEAPONS_LOCKER_OPEN" },
      },
      requires = {
        { id = 7120, name = "Ramrod" },
        { name = "A few fuses" },
        { name = "A few Cannon balls" },
      },
      text = "Search the gun locker for a ram rod, 3 fuses, and cannon balls.",
    },
    getPowder = {
      id = "getPowder",
      highlights = {
        { coords = { 1817, 4832, 1 }, kind = "object", name = "FEVER_YOUR_GUNPOWDER_BARREL" },
      },
      text = "Get some gunpowder.",
    },
    getPowderForBalls = {
      id = "getPowderForBalls",
      highlights = {
        { coords = { 1817, 4832, 1 }, kind = "object", name = "FEVER_YOUR_GUNPOWDER_BARREL" },
      },
      text = "Get some gunpowder.",
    },
    getRamrod = {
      id = "getRamrod",
      highlights = {
        { coords = { 1816, 4833, 0 }, kind = "object", name = "FEVER_WEAPON_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_WEAPONS_LOCKER_OPEN" },
      },
      requires = {
        { id = 7120, name = "Ramrod" },
        { name = "Fuse" },
        { name = "A few canister" },
      },
      substeps = {
        { id = "goDownForRamrod" },
      },
      text = "Search the gun locker for a ram rod, 3 fuses, and canisters.",
    },
    goDownForBalls = {
      id = "goDownForBalls",
      highlights = {
        { coords = { 1815, 4836, 1 }, kind = "object", name = "FEVER_SHIP_LADDERTOP" },
      },
      text = "Search the gun locker for a ram rod, and a few fuses and cannon balls.",
    },
    goDownForBarrel = {
      id = "goDownForBarrel",
      highlights = {
        { coords = { 1815, 4836, 1 }, kind = "object", name = "FEVER_SHIP_LADDERTOP" },
      },
      text = "Search the gun locker for a cannon barrel.",
    },
    goDownForRamrod = {
      id = "goDownForRamrod",
      highlights = {
        { coords = { 1815, 4836, 1 }, kind = "object", name = "FEVER_SHIP_LADDERTOP" },
      },
      text = "Search the gun locker for a ram rod, and a few fuses and canisters.",
    },
    goDownToFixLeak = {
      id = "goDownToFixLeak",
      highlights = {
        { coords = { 1815, 4836, 1 }, kind = "object", name = "FEVER_SHIP_LADDERTOP" },
      },
      text = "Enter the ship's hull.",
    },
    goOnBillBoat = {
      id = "goOnBillBoat",
      highlights = {
        { coords = { 3710, 3496, 0 }, kind = "object", name = "FEVER_GANGPLANK" },
      },
      text = "Talk to Bill Teach on his boat in Port Phasmatys.",
    },
    goUpAfterLoot = {
      id = "goUpAfterLoot",
      highlights = {
        { coords = { 1815, 4836, 0 }, kind = "object", name = "FEVER_SHIP_LADDER" },
      },
      text = "Go up to the deck.",
    },
    goUpAfterRepair = {
      id = "goUpAfterRepair",
      highlights = {
        { coords = { 1815, 4836, 0 }, kind = "object", name = "FEVER_SHIP_LADDER" },
      },
      text = "Go up to the deck.",
    },
    goUpToCannon = {
      id = "goUpToCannon",
      highlights = {
        { coords = { 1815, 4836, 0 }, kind = "object", name = "FEVER_SHIP_LADDER" },
      },
      text = "Go up to the deck to fire the cannon.",
    },
    goUpToCannonWithBalls = {
      id = "goUpToCannonWithBalls",
      highlights = {
        { coords = { 1815, 4836, 0 }, kind = "object", name = "FEVER_SHIP_LADDER" },
      },
      text = "Go up to the deck to fire the cannon.",
    },
    goUpToEnemySail = {
      id = "goUpToEnemySail",
      highlights = {
        { coords = { 1823, 4834, 1 }, kind = "object", name = "FEVER_CLIMBING_NET" },
      },
      text = "Climb the climbing net.",
    },
    goUpToSailToLoot = {
      id = "goUpToSailToLoot",
      highlights = {
        { coords = { 1816, 4831, 1 }, kind = "object", name = "FEVER_CLIMBING_NET" },
      },
      text = "Climb the climbing net.",
    },
    goUpWithBarrel = {
      id = "goUpWithBarrel",
      highlights = {
        { coords = { 1815, 4836, 0 }, kind = "object", name = "FEVER_SHIP_LADDER" },
      },
      text = "Go up to the deck and repair the cannon.",
    },
    leaveEnemyHull = {
      id = "leaveEnemyHull",
      highlights = {
        { coords = { 1824, 4829, 0 }, kind = "object", name = "FEVER_SHIP_LADDER" },
      },
      text = "Leave the hull.",
    },
    leaveEnemyHullWithLoot = {
      id = "leaveEnemyHullWithLoot",
      highlights = {
        { coords = { 1824, 4829, 0 }, kind = "object", name = "FEVER_SHIP_LADDER" },
      },
      requires = {
        { id = 7143, name = "Plunder", quantity = 10 },
      },
      text = "Return the plunder to the chest in Bill's hull.",
    },
    leaveEnemySail = {
      id = "leaveEnemySail",
      highlights = {
        { coords = { 1823, 4834, 2 }, kind = "object", name = "FEVER_CLIMB_DOWN_LOCATION" },
      },
      text = "Climb back down the net.",
    },
    leaveEnemyTop = {
      id = "leaveEnemyTop",
      highlights = {
        { coords = { 1822, 4837, 2 }, kind = "object", name = "FEVER_SHIPLADDER_TOP_ANGLED" },
      },
      text = "Go back down to the deck.",
    },
    leaveHull = {
      id = "leaveHull",
      highlights = {
        { coords = { 1815, 4836, 0 }, kind = "object", name = "FEVER_SHIP_LADDER" },
      },
      text = "Leave the hull.",
    },
    leaveHullForSabo = {
      id = "leaveHullForSabo",
      highlights = {
        { coords = { 1815, 4836, 0 }, kind = "object", name = "FEVER_SHIP_LADDER" },
      },
      text = "Go up to the deck.",
    },
    leaveSail = {
      id = "leaveSail",
      highlights = {
        { coords = { 1816, 4831, 2 }, kind = "object", name = "FEVER_CLIMB_DOWN_LOCATION" },
      },
      text = "Climb back down the net.",
    },
    leaveTop = {
      id = "leaveTop",
      highlights = {
        { coords = { 1813, 4828, 2 }, kind = "object", name = "FEVER_SHIPLADDER_TOP_ANGLED" },
      },
      text = "Go back down to the deck.",
    },
    lightEnemyFuse = {
      id = "lightEnemyFuse",
      highlights = {
        { coords = { 1824, 4831, 1 }, kind = "object", name = "FEVER_MULTI_FUSE_2" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Use the tinderbox on the fuse.",
    },
    lootEnemyShip = {
      id = "lootEnemyShip",
      highlights = {
        { kind = "object", name = "FEVER_MULTI_CHEST" },
        { kind = "object", name = "FEVER_MULTI_CRATE" },
        { kind = "object", name = "FEVER_MULTI_BARREL" },
      },
      requires = {
        { id = 7143, name = "Plunder", quantity = 10 },
      },
      text = "Plunder the chest for 5 plunder.",
    },
    pasteHole1 = {
      id = "pasteHole1",
      highlights = {
        { coords = { 1817, 4834, 0 }, kind = "object", name = "FEVER_MULTI_HOLE_1" },
      },
      requires = {
        { id = 1941, name = "Swamp paste" },
      },
      substeps = {
        { id = "pasteHole2" },
        { id = "pasteHole3" },
      },
      text = "Waterproof the hole.",
    },
    pasteHole2 = {
      id = "pasteHole2",
      highlights = {
        { coords = { 1817, 4832, 0 }, kind = "object", name = "FEVER_MULTI_HOLE_2" },
      },
      requires = {
        { id = 1941, name = "Swamp paste" },
      },
      text = "Waterproof the hole.",
    },
    pasteHole3 = {
      id = "pasteHole3",
      highlights = {
        { coords = { 1817, 4830, 0 }, kind = "object", name = "FEVER_MULTI_HOLE_3" },
      },
      requires = {
        { id = 1941, name = "Swamp paste" },
      },
      text = "Waterproof the hole.",
    },
    pickUpRope = {
      id = "pickUpRope",
      highlights = {
        { coords = { 1822, 4827, 1 }, kind = "tile" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Pick up the nearby rope.",
    },
    repairHole1 = {
      id = "repairHole1",
      highlights = {
        { coords = { 1817, 4834, 0 }, kind = "object", name = "FEVER_MULTI_HOLE_1" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 7148, name = "Repair plank", quantity = 2 },
        { id = 7150, name = "Tacks", quantity = 10 },
      },
      substeps = {
        { id = "repairHole2" },
        { id = "repairHole3" },
      },
      text = "Repair the holes.",
    },
    repairHole2 = {
      id = "repairHole2",
      highlights = {
        { coords = { 1817, 4832, 0 }, kind = "object", name = "FEVER_MULTI_HOLE_2" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 7148, name = "Repair plank", quantity = 2 },
        { id = 7150, name = "Tacks", quantity = 10 },
      },
      text = "Repair the holes.",
    },
    repairHole3 = {
      id = "repairHole3",
      highlights = {
        { coords = { 1817, 4830, 0 }, kind = "object", name = "FEVER_MULTI_HOLE_3" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 7148, name = "Repair plank", quantity = 2 },
        { id = 7150, name = "Tacks", quantity = 10 },
      },
      text = "Repair the holes.",
    },
    repeatBallSteps = {
      id = "repeatBallSteps",
      text = "Keep firing cannonballs until Bill tells you to stop. Quest completed!",
    },
    repeatCanisterSteps = { id = "repeatCanisterSteps", text = "Repeat this 3-4 times until indicated to stop." },
    resetCannon = {
      id = "resetCannon",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      text = "Right-click empty out the cannon.",
    },
    swingToBoat = {
      id = "swingToBoat",
      highlights = {
        { coords = { 1822, 4835, 2 }, kind = "object", name = "FEVER_SAIL1_HOISTEDL_CLIMB" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the hoisted sail.",
    },
    take1Fuse = {
      id = "take1Fuse",
      highlights = {
        { coords = { 1816, 4833, 0 }, kind = "object", name = "FEVER_WEAPON_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_WEAPONS_LOCKER_OPEN" },
      },
      requires = {
        { name = "Fuse" },
      },
      text = "Search the gun locker for 1 fuse.",
    },
    take4Ropes = {
      id = "take4Ropes",
      highlights = {
        { coords = { 1814, 4832, 0 }, kind = "object", name = "FEVER_REPAIR_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_REPAIR_LOCKER_OPEN" },
      },
      requires = {
        { id = 954, name = "Rope", quantity = 4 },
      },
      text = "Search the repair locker for 4 ropes.",
    },
    takeBarrel = {
      id = "takeBarrel",
      highlights = {
        { coords = { 1816, 4833, 0 }, kind = "object", name = "FEVER_WEAPON_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_WEAPONS_LOCKER_OPEN" },
      },
      requires = {
        { id = 7145, name = "Cannon barrel" },
      },
      substeps = {
        { id = "goDownForBarrel" },
      },
      text = "Search the gun locker for a cannon barrel.",
    },
    takeHoleItems1 = {
      id = "takeHoleItems1",
      highlights = {
        { coords = { 1814, 4832, 0 }, kind = "object", name = "FEVER_REPAIR_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_REPAIR_LOCKER_OPEN" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 7148, name = "Repair plank", quantity = 6 },
        { id = 7150, name = "Tacks", quantity = 30 },
        { id = 1941, name = "Swamp paste", quantity = 3 },
      },
      substeps = {
        { id = "takeHoleItems2" },
        { id = "takeHoleItems3" },
        { id = "takePasteHole1" },
        { id = "takePasteHole2" },
        { id = "takePasteHole3" },
      },
      text = "Search the repair locker for repair items.",
    },
    takeHoleItems2 = {
      id = "takeHoleItems2",
      highlights = {
        { coords = { 1814, 4832, 0 }, kind = "object", name = "FEVER_REPAIR_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_REPAIR_LOCKER_OPEN" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 7148, name = "Repair plank", quantity = 4 },
        { id = 7150, name = "Tacks", quantity = 20 },
        { id = 1941, name = "Swamp paste", quantity = 2 },
      },
      text = "Search the repair locker for repair items.",
    },
    takeHoleItems3 = {
      id = "takeHoleItems3",
      highlights = {
        { coords = { 1814, 4832, 0 }, kind = "object", name = "FEVER_REPAIR_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_REPAIR_LOCKER_OPEN" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 7148, name = "Repair plank", quantity = 2 },
        { id = 7150, name = "Tacks", quantity = 10 },
        { id = 1941, name = "Swamp paste" },
      },
      text = "Search the repair locker for repair items.",
    },
    takePasteHole1 = {
      id = "takePasteHole1",
      highlights = {
        { coords = { 1814, 4832, 0 }, kind = "object", name = "FEVER_REPAIR_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_REPAIR_LOCKER_OPEN" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 7148, name = "Repair plank", quantity = 4 },
        { id = 7150, name = "Tacks", quantity = 20 },
        { id = 1941, name = "Swamp paste", quantity = 3 },
      },
      text = "Search the repair locker for repair items.",
    },
    takePasteHole2 = {
      id = "takePasteHole2",
      highlights = {
        { coords = { 1814, 4832, 0 }, kind = "object", name = "FEVER_REPAIR_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_REPAIR_LOCKER_OPEN" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 7148, name = "Repair plank", quantity = 2 },
        { id = 7150, name = "Tacks", quantity = 10 },
        { id = 1941, name = "Swamp paste", quantity = 2 },
      },
      text = "Search the repair locker for repair items.",
    },
    takePasteHole3 = {
      id = "takePasteHole3",
      highlights = {
        { coords = { 1814, 4832, 0 }, kind = "object", name = "FEVER_REPAIR_LOCKER_NONACTIVE" },
        { kind = "object", name = "FEVER_REPAIR_LOCKER_OPEN" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 1941, name = "Swamp paste" },
      },
      text = "Search the repair locker for repair items.",
    },
    takeTinderbox = {
      id = "takeTinderbox",
      highlights = {
        { coords = { 1814, 4825, 0 }, kind = "tile" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Pick up the tinderbox nearby.",
    },
    talkToBill = {
      id = "talkToBill",
      dialog = { "Yes.", "Yes, I've always wanted to be a pirate!", "Yes, I am a woman of my word.", "Yes, I am a man of my word." },
      highlights = {
        { coords = { 3678, 3494, 0 }, kind = "npc", name = "FEVER_TEACH" },
      },
      text = "Talk to Bill Teach in Port Phasmatys.",
    },
    talkToBillAfterBarrel = {
      id = "talkToBillAfterBarrel",
      highlights = {
        { coords = { 1815, 4834, 1 }, kind = "npc", name = "FEVER_QUEST_SHIP_TEACH" },
      },
      text = "Talk to Bill Teach.",
    },
    talkToBillAfterCanisterCannon = {
      id = "talkToBillAfterCanisterCannon",
      highlights = {
        { coords = { 1815, 4834, 1 }, kind = "npc", name = "FEVER_QUEST_SHIP_TEACH" },
      },
      text = "Talk to Bill Teach.",
    },
    talkToBillAfterLoot = {
      id = "talkToBillAfterLoot",
      highlights = {
        { coords = { 1815, 4834, 1 }, kind = "npc", name = "FEVER_QUEST_SHIP_TEACH" },
      },
      text = "Talk to Bill Teach.",
    },
    talkToBillAfterRepair = {
      id = "talkToBillAfterRepair",
      highlights = {
        { coords = { 1815, 4834, 1 }, kind = "npc", name = "FEVER_QUEST_SHIP_TEACH" },
      },
      text = "Talk to Bill Teach.",
    },
    talkToBillAfterSabo = {
      id = "talkToBillAfterSabo",
      highlights = {
        { coords = { 1815, 4834, 1 }, kind = "npc", name = "FEVER_QUEST_SHIP_TEACH" },
      },
      text = "Talk to Bill Teach.",
    },
    talkToBillOnBoat = {
      id = "talkToBillOnBoat",
      dialog = { "Let's go Cap'n!" },
      highlights = {
        { coords = { 3714, 3496, 1 }, kind = "npc", name = "FEVER_TEACH" },
      },
      substeps = {
        { id = "goOnBillBoat" },
      },
      text = "Talk to Bill Teach on his boat in Port Phasmatys.",
    },
    useBall = {
      id = "useBall",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      requires = {
        { name = "Cannon ball" },
      },
      text = "Use the cannon ball on the cannon.",
    },
    useBarrel = {
      id = "useBarrel",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      requires = {
        { id = 7145, name = "Cannon barrel" },
      },
      text = "Repair the cannon.",
    },
    useCanister = {
      id = "useCanister",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      requires = {
        { name = "Canister" },
      },
      text = "Use the canister on the cannon.",
    },
    useFuse = {
      id = "useFuse",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      requires = {
        { name = "Fuse" },
      },
      text = "Use the fuse on the cannon.",
    },
    useFuseForBalls = {
      id = "useFuseForBalls",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      requires = {
        { name = "Fuse" },
      },
      text = "Use the fuse on the cannon.",
    },
    useFuseOnEnemyBarrel = {
      id = "useFuseOnEnemyBarrel",
      highlights = {
        { coords = { 1822, 4831, 1 }, kind = "object", name = "FEVER_MULTI_GUNPOWDER_BARREL" },
      },
      requires = {
        { name = "Fuse" },
      },
      text = "Use the fuse on the pirate's powder barrel.",
    },
    useLootOnChest = {
      id = "useLootOnChest",
      highlights = {
        { coords = { 1815, 4824, 0 }, kind = "object", name = "FEVER_PLUNDER_DEPOSIT" },
        { id = 7143, kind = "item" },
      },
      requires = {
        { id = 7143, name = "Plunder" },
      },
      text = "Add the plunder to the plunder storage.",
    },
    usePowder = {
      id = "usePowder",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      requires = {
        { name = "Gunpowder" },
      },
      text = "Use the gunpowder on the cannon.",
    },
    usePowderForBalls = {
      id = "usePowderForBalls",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
      },
      requires = {
        { name = "Gunpowder" },
      },
      text = "Use the gunpowder on the cannon.",
    },
    useRamrod = {
      id = "useRamrod",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
        { id = 7120, kind = "item" },
      },
      requires = {
        { id = 7120, name = "Ramrod" },
      },
      text = "Use the ramrod on the cannon.",
    },
    useRamrodForBalls = {
      id = "useRamrodForBalls",
      highlights = {
        { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
        { id = 7120, kind = "item" },
      },
      requires = {
        { id = 7120, name = "Ramrod" },
      },
      text = "Use the ramrod on the cannon.",
    },
    useRopeOnEnemySailAfterSabo = {
      id = "useRopeOnEnemySailAfterSabo",
      highlights = {
        { coords = { 1822, 4835, 2 }, kind = "object", name = "FEVER_SAIL1_HOISTEDL_CLIMB" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the hoisted sail.",
    },
    useRopeOnSailForSabo = {
      id = "useRopeOnSailForSabo",
      highlights = {
        { coords = { 1817, 4830, 2 }, kind = "object", name = "FEVER_SAIL1_HOISTEDL_CLIMB" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the hoisted sail.",
    },
    useRopeOnSailToLoot = {
      id = "useRopeOnSailToLoot",
      highlights = {
        { coords = { 1817, 4830, 2 }, kind = "object", name = "FEVER_SAIL1_HOISTEDL_CLIMB" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the hoisted sail.",
    },
    useRopeOnSailWithLoot = {
      id = "useRopeOnSailWithLoot",
      highlights = {
        { coords = { 1822, 4835, 2 }, kind = "object", name = "FEVER_SAIL1_HOISTEDL_CLIMB" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Return the plunder to the chest in Bill's hull.",
    },
  },
  steps = {
    { id = "talkToBill", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToBillOnBoat",
          when = {
            { box = { 3712, 3488, 3716, 3507, 0 } },
          },
        },
        { id = "goOnBillBoat", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToBillOnBoat",
          when = {
            { box = { 3712, 3488, 3716, 3507, 0 } },
          },
        },
        { id = "goOnBillBoat", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "lightEnemyFuse",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                { has = 590 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                { has = 590 },
              },
            },
          },
        },
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "pickUpRope",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
              },
            },
          },
        },
        {
          id = "useFuseOnEnemyBarrel",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            {
              all = {
                { box = { 1823, 4826, 1825, 4842, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useRopeOnSailForSabo",
          when = {
            {
              all = {
                { box = { 1816, 4830, 1817, 4830, 2 } },
                { has = 954, quantity = 4 },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                  },
                },
                { has = 590 },
              },
            },
          },
        },
        {
          id = "climbUpNetForSabo",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { has = 954, quantity = 4 },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                  },
                },
                { has = 590 },
              },
            },
          },
        },
        {
          id = "leaveHullForSabo",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { has = 954, quantity = 4 },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                  },
                },
                { has = 590 },
              },
            },
          },
        },
        {
          id = "takeTinderbox",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { has = 954, quantity = 4 },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 2, varbit = "FEVER_GUNPOWDER_BARREL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "take1Fuse",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { has = 954, quantity = 4 },
              },
            },
          },
        },
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "enterHull",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          id = "take4Ropes",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "useRopeOnEnemySailAfterSabo",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "climbEnemyNetAfterSabo",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "talkToBillAfterSabo",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          id = "leaveHull",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "pasteHole3",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 2, varbit = "FEVER_HOLE_1" },
                { eq = 2, varbit = "FEVER_HOLE_2" },
                { eq = 1, varbit = "FEVER_HOLE_3" },
                { has = 2347 },
                { has = 1941 },
              },
            },
          },
        },
        {
          id = "repairHole3",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 2, varbit = "FEVER_HOLE_1" },
                { eq = 2, varbit = "FEVER_HOLE_2" },
                { has = 2347 },
                { has = 1941 },
                { has = 7148, quantity = 2 },
                { has = 7150, quantity = 10 },
              },
            },
          },
        },
        {
          id = "pasteHole2",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 2, varbit = "FEVER_HOLE_1" },
                { eq = 1, varbit = "FEVER_HOLE_2" },
                { has = 2347 },
                { has = 1941, quantity = 2 },
                { has = 7148, quantity = 2 },
                { has = 7150, quantity = 10 },
              },
            },
          },
        },
        {
          id = "repairHole2",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 2, varbit = "FEVER_HOLE_1" },
                { has = 2347 },
                { has = 1941, quantity = 2 },
                { has = 7148, quantity = 4 },
                { has = 7150, quantity = 20 },
              },
            },
          },
        },
        {
          id = "pasteHole1",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 1, varbit = "FEVER_HOLE_1" },
                { has = 2347 },
                { has = 1941, quantity = 3 },
                { has = 7148, quantity = 4 },
                { has = 7150, quantity = 20 },
              },
            },
          },
        },
        {
          id = "repairHole1",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { has = 2347 },
                { has = 1941, quantity = 3 },
                { has = 7148, quantity = 6 },
                { has = 7150, quantity = 30 },
              },
            },
          },
        },
        {
          id = "takePasteHole3",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 3, varbit = "FEVER_HOLES_PROOFED" },
                { eq = 3, varbit = "FEVER_HOLES_PATCHED" },
              },
            },
          },
        },
        {
          id = "takeHoleItems3",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 2, varbit = "FEVER_HOLES_PROOFED" },
              },
            },
          },
        },
        {
          id = "takePasteHole2",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 1, varbit = "FEVER_HOLES_PROOFED" },
                { eq = 2, varbit = "FEVER_HOLES_PATCHED" },
              },
            },
          },
        },
        {
          id = "takeHoleItems2",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 1, varbit = "FEVER_HOLES_PROOFED" },
              },
            },
          },
        },
        {
          id = "takePasteHole1",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 1, varbit = "FEVER_HOLE_1" },
              },
            },
          },
        },
        {
          id = "takeHoleItems1",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "goDownToFixLeak",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "talkToBillAfterRepair",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          id = "goUpAfterRepair",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "useLootOnChest",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { has = 7143, quantity = 10 },
              },
            },
          },
        },
        {
          id = "enterHullWithLoot",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { has = 7143, quantity = 10 },
              },
            },
          },
        },
        {
          id = "useRopeOnSailWithLoot",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 7143, quantity = 10 },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 7143, quantity = 10 },
              },
            },
          },
        },
        {
          id = "climbNetWithLoot",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 7143, quantity = 10 },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "pickUpRope",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 7143, quantity = 10 },
              },
            },
          },
        },
        {
          id = "leaveEnemyHullWithLoot",
          when = {
            {
              all = {
                { box = { 1823, 4826, 1825, 4842, 0 } },
                { has = 7143, quantity = 10 },
              },
            },
          },
        },
        {
          text = "Hop worlds so that the chest resets.",
          when = {
            {
              all = {
                { box = { 1823, 4826, 1825, 4842, 0 } },
                { eq = 1, varbit = "FEVER_CRATE" },
              },
            },
          },
        },
        {
          id = "lootEnemyShip",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "enterEnemyHullForLoot",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "useRopeOnSailToLoot",
          when = {
            {
              all = {
                { box = { 1816, 4830, 1817, 4830, 2 } },
                { has = 954, quantity = 2 },
              },
            },
          },
        },
        {
          id = "goUpToSailToLoot",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { has = 954, quantity = 2 },
              },
            },
          },
        },
        {
          id = "leaveHull",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { has = 954, quantity = 2 },
              },
            },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "enterHull",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 1814, 4832, 0 }, kind = "object", name = "FEVER_REPAIR_LOCKER_NONACTIVE" },
            { kind = "object", name = "FEVER_REPAIR_LOCKER_OPEN" },
          },
          requires = {
            { id = 954, name = "Rope", quantity = 2 },
          },
          text = "Search the repair locker for 2 ropes.",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "talkToBillAfterLoot",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          id = "goUpAfterLoot",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "useBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { has = 7145 },
              },
            },
          },
        },
        {
          id = "goUpWithBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { has = 7145 },
              },
            },
          },
        },
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "goDownForBarrel",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          id = "takeBarrel",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "talkToBillAfterBarrel",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          id = "leaveHull",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "useBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 1, varbit = "FEVER_CANNON" },
                { has = 7145 },
              },
            },
          },
        },
        {
          id = "goUpWithBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 1, varbit = "FEVER_CANNON" },
                { has = 7145 },
              },
            },
          },
        },
        {
          id = "goDownForBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 1, varbit = "FEVER_CANNON" },
              },
            },
          },
        },
        {
          id = "takeBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 1, varbit = "FEVER_CANNON" },
              },
            },
          },
        },
        {
          id = "resetCannon",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 1, varbit = "FEVER_CANNON_GONNA_BLOW" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
            { id = 7120, kind = "item" },
          },
          requires = {
            { id = 7120, name = "Ramrod" },
          },
          text = "Use the ramrod on the cannon to clean it.",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 1, varbit = "FEVER_CANNON_CLEAN" },
              },
            },
          },
        },
        {
          id = "fireCannon",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 3, varbit = "FEVER_CANNON" },
                { eq = 2, varbit = "FEVER_CANNON_AMMO" },
              },
            },
          },
        },
        {
          id = "useFuse",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { eq = 2, varbit = "FEVER_CANNON_AMMO" },
              },
            },
          },
        },
        {
          id = "useCanister",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { eq = 1, varbit = "FEVER_CANNON_TAMP" },
              },
            },
          },
        },
        {
          id = "useRamrod",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 7120 },
                { eq = 1, varbit = "FEVER_CANNON_POWDER" },
              },
            },
          },
        },
        {
          id = "usePowder",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 7120 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getPowder",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 7120 },
              },
            },
          },
        },
        {
          id = "goUpToCannon",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 7120 },
              },
            },
          },
        },
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "goDownForRamrod",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          id = "getRamrod",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "talkToBillAfterCanisterCannon",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          id = "leaveHull",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 120,
    },
    {
      rules = {
        {
          id = "useBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 1, varbit = "FEVER_CANNON" },
                { has = 7145 },
              },
            },
          },
        },
        {
          id = "goUpWithBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 1, varbit = "FEVER_CANNON" },
                { has = 7145 },
              },
            },
          },
        },
        {
          id = "goDownForBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 1, varbit = "FEVER_CANNON" },
              },
            },
          },
        },
        {
          id = "takeBarrel",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { eq = 1, varbit = "FEVER_CANNON" },
              },
            },
          },
        },
        {
          id = "resetCannon",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 1, varbit = "FEVER_CANNON_GONNA_BLOW" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1817, 4833, 1 }, kind = "object", name = "FEVER_MULTI_CANNON" },
            { id = 7120, kind = "item" },
          },
          requires = {
            { id = 7120, name = "Ramrod" },
          },
          text = "Use the ramrod on the cannon to clean it.",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 1, varbit = "FEVER_CANNON_CLEAN" },
              },
            },
          },
        },
        {
          id = "fireCannonForBalls",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { eq = 3, varbit = "FEVER_CANNON" },
                { eq = 1, varbit = "FEVER_CANNON_AMMO" },
              },
            },
          },
        },
        {
          id = "useFuseForBalls",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { eq = 1, varbit = "FEVER_CANNON_AMMO" },
              },
            },
          },
        },
        {
          id = "useBall",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { eq = 1, varbit = "FEVER_CANNON_TAMP" },
              },
            },
          },
        },
        {
          id = "useRamrodForBalls",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 7120 },
                { eq = 1, varbit = "FEVER_CANNON_POWDER" },
              },
            },
          },
        },
        {
          id = "usePowderForBalls",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 7120 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getPowderForBalls",
          when = {
            {
              all = {
                { box = { 1813, 4828, 1817, 4839, 1 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 7120 },
              },
            },
          },
        },
        {
          id = "goUpToCannonWithBalls",
          when = {
            {
              all = {
                { box = { 1813, 4821, 1817, 4839, 0 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 7120 },
              },
            },
          },
        },
        {
          id = "swingToBoat",
          when = {
            {
              all = {
                { box = { 1822, 4835, 1823, 4835, 2 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "goUpToEnemySail",
          when = {
            {
              all = {
                { box = { 1822, 4826, 1826, 4837, 1 } },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "leaveEnemySail",
          when = {
            { box = { 1822, 4835, 1823, 4835, 2 } },
          },
        },
        {
          id = "leaveEnemyTop",
          when = {
            { box = { 1822, 4838, 1826, 4842, 2 } },
          },
        },
        {
          id = "pickUpRope",
          when = {
            { box = { 1822, 4826, 1826, 4837, 1 } },
          },
        },
        {
          id = "leaveEnemyHull",
          when = {
            { box = { 1823, 4826, 1825, 4842, 0 } },
          },
        },
        {
          id = "leaveSail",
          when = {
            { box = { 1816, 4830, 1817, 4830, 2 } },
          },
        },
        {
          id = "leaveTop",
          when = {
            { box = { 1813, 4824, 1817, 4827, 2 } },
          },
        },
        {
          id = "goDownForBalls",
          when = {
            { box = { 1813, 4828, 1817, 4839, 1 } },
          },
        },
        {
          id = "getBalls",
          when = {
            { box = { 1813, 4821, 1817, 4839, 0 } },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
      trackerValue = 130,
    },
  },
  spec = "1.0",
}
