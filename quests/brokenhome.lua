return {
  id = "brokenhome",
  title = "Broken Home",
  members = false,
  questPoints = 1,
  itemsRequired = {
    { name = "Empty backpack and worn equipment (there is a bank deposit box nearby)" },
  },
  recommended = {
    items = {
      { id = 29742, name = "Invitation box or Skeletal horror Teleport" },
      {
        name = "Bonus: having all non-elite skills at level 90+ will allow access to all temporal chests in subsequent playthrough. Individual chests scale up in levels of 10 beginning with level 10.",
      },
    },
  },
  rewards = {
    other = {
      "Small XP lamp",
      "Asylum doctor's ring (causes monsters to drop undercooked mystery meat)",
      "The 'Pulled Away' emote",
      "Access to temporal chests in the mansion (require up to level 90 in all non-elite skills)",
      "Unlocked Broken Home hard mode",
    },
  },
  steps = {
    {
      id = "s775",
      info = {
        "Before entering any door, check if there is smoke emitting from the bottom. If there is no smoke, enter the door normally. If there is smoke, right-click Peek through the door, then click the Enter Room button (the animation is irrelevant). Peeking through doors will negate ALL damage taken from the ghost.",
        "You do not heal life points over time; only mystery meat heals you. Mystery meat restores all of your life points once eaten. The Eat Food ability does not consider mystery meat to be food, so you must click to eat it. Deaths are safe (safe for hardcore ironmen as well). The adrenaline from the Persistent Rage can be used to activate regenerate if needed.",
        "Safe rooms save your progress. Dying, exiting the house, or lobbying reverts you to your last saved state with the items and life points that you saved with but not the time.",
        "Temporal chests cannot be opened on the first playthrough when completing the quest itself, so ignore them.",
        "Timers (e.g. 30 minutes remaining) are general guides for the replay challenge. Challenges cannot be completed on the first playthrough, so these should also be ignored. The timer does not pause during dialogue, so players who are trying to do the time challenge should spacebar through the dialogue as quickly as possible. However, players can reset their progress by speaking to Maria outside the mansion. The correct dialogue options are given by the speech bubble icons in the steps below.",
        "You need to have very low latency between your computer and your RuneScape server. Otherwise, the monster will kill you even before the screen shows up, making it impossible to pass this part of the quest.",
      },
      text = "Speak to Maria, who can be found just south of the Silvarea limestone quarry, north-east of Varrock. Finish the dialogue.",
      trackerValue = 0,
    },
    {
      id = "s776",
      highlights = {
        { coords = { 2945, 6261, 0 }, kind = "tile" },
        { coords = { 2945, 6261, 0 }, kind = "tile" },
      },
      text = "Open WEST wall's SOUTH door to a safe room.",
      trackerValue = 1,
    },
    {
      id = "s777",
      highlights = {
        { coords = { 2970, 6269, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 2,
    },
    {
      id = "s778",
      highlights = {
        { coords = { 2945, 6220, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 3,
    },
    {
      id = "s779",
      highlights = {
        { coords = { 2986, 6267, 0 }, kind = "tile" },
        { coords = { 2986, 6268, 0 }, kind = "tile" },
      },
      text = "Take the raven key and clock hands on the floor.",
      trackerValue = 4,
    },
    {
      id = "s780",
      highlights = {
        { coords = { 2988, 6267, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 5,
    },
    {
      id = "s781",
      highlights = {
        { coords = { 2946, 6219, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door to a safe room.",
      trackerValue = 6,
    },
    {
      id = "s782",
      highlights = {
        { coords = { 2969, 6267, 0 }, kind = "tile" },
      },
      info = { "Search the chest to get mystery meat." },
      text = "Use the clock hands on the grandfather clock to receive an eye gem.",
      trackerValue = 7,
    },
    {
      id = "s783",
      highlights = {
        { coords = { 2980, 6267, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 8,
    },
    {
      id = "s784",
      highlights = {
        { coords = { 2963, 6264, 0 }, kind = "tile" },
      },
      text = "Open EAST door (raven key).",
      trackerValue = 9,
    },
    {
      id = "s785",
      highlights = {
        { coords = { 2995, 6242, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door after the cutscene.",
      trackerValue = 10,
    },
    {
      id = "s786",
      highlights = {
        { coords = { 2949, 6235, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 11,
    },
    {
      id = "s787",
      highlights = {
        { coords = { 2958, 6237, 0 }, kind = "tile" },
        { coords = { 2961, 6234, 0 }, kind = "tile" },
      },
      info = {
        "First pick any random order of books.",
        "The order is from bottom to top.",
        "Then use the hints given to swap out any books that are not in the correct place for books higher up on the stack.",
        "Repeat the process for any incorrect books until the whole stack is correct.",
        "After the book puzzle you have successfully gotten 3 eye gems.",
        "1 from the grandfather clock.",
        "2 from the book sort puzzle.",
        "Optional temporal chest: Open and search the temporal chest, requires level 10 in all skills.",
      },
      text = "Sort the pile of books for two eye gem.",
      trackerValue = 12,
    },
    {
      id = "s788",
      highlights = {
        { coords = { 2955, 6235, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 13,
    },
    {
      id = "s789",
      highlights = {
        { coords = { 2945, 6237, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 14,
    },
    {
      id = "s790",
      highlights = {
        { coords = { 3003, 6243, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 15,
    },
    {
      id = "s791",
      highlights = {
        { coords = { 2986, 6238, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 16,
    },
    {
      id = "s792",
      highlights = {
        { coords = { 2958, 6226, 0 }, kind = "tile" },
      },
      text = "Open SOUTH wall's MIDDLE door.",
      trackerValue = 17,
    },
    {
      id = "s793",
      highlights = {
        { coords = { 2978, 6235, 0 }, kind = "tile" },
        { coords = { 2979, 6233, 0 }, kind = "tile" },
        { coords = { 2978, 6231, 0 }, kind = "tile" },
        { coords = { 2977, 6229, 0 }, kind = "tile" },
        { coords = { 2979, 6230, 0 }, kind = "tile" },
        { coords = { 2979, 6229, 0 }, kind = "tile" },
        { coords = { 2978, 6229, 0 }, kind = "tile" },
        { coords = { 2978, 6228, 0 }, kind = "tile" },
      },
      info = {
        "Push the WEST statue.",
        "Walk two steps SOUTH. Push the EAST statue.",
        "Walk one step SOUTH. Push the WEST statue.",
        "Push the most SOUTH-WEST statue.",
        "Walk one step NORTH-EAST. Push the EAST statue.",
        "Push the SOUTH statue.",
        "Push the WEST statue.",
        "Take the fourth eye gem from the table.",
      },
      text = "To Complete this Pushing Puzzle follow the steps below.",
      trackerValue = 18,
    },
    {
      id = "s794",
      highlights = {
        { coords = { 2979, 6235, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 19,
    },
    {
      id = "s795",
      highlights = {
        { coords = { 2949, 6228, 0 }, kind = "tile" },
        { coords = { 2948, 6227, 0 }, kind = "tile" },
      },
      info = { "temporal chest Open and search the temporal chest by the staircase, requires level 20 in all skills." },
      text = "Ascend the stairs to the WEST.",
      trackerValue = 20,
    },
    {
      id = "s796",
      highlights = {
        { coords = { 2972, 6244, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 21,
    },
    {
      id = "s797",
      highlights = {
        { coords = { 2990, 6243, 0 }, kind = "tile" },
      },
      text = "Open EAST door after the cutscene.",
      trackerValue = 22,
    },
    {
      id = "s798",
      highlights = {
        { coords = { 3002, 6237, 0 }, kind = "tile" },
      },
      text = "Open WEST wall's SOUTH door.",
      trackerValue = 23,
    },
    {
      id = "s799",
      highlights = {
        { coords = { 2995, 6234, 0 }, kind = "tile" },
      },
      text = "Search Ingram's research notes for the spider key and a scroll fragment.",
      trackerValue = 24,
    },
    {
      id = "s800",
      highlights = {
        { coords = { 2996, 6235, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 25,
    },
    {
      id = "s801",
      highlights = {
        { coords = { 3002, 6245, 0 }, kind = "tile" },
      },
      text = "Open WEST wall's NORTH door.",
      trackerValue = 26,
    },
    {
      id = "s802",
      highlights = {
        { coords = { 2981, 6243, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 27,
    },
    {
      id = "s803",
      highlights = {
        { coords = { 2971, 6237, 0 }, kind = "tile" },
      },
      text = "Unbolt and Enter the SOUTH door to the upstairs lobby.",
      trackerValue = 28,
    },
    {
      id = "s804",
      highlights = {
        { coords = { 2945, 6265, 0 }, kind = "tile" },
      },
      text = "Open WEST door (spider key).",
      trackerValue = 29,
    },
    {
      id = "s805",
      highlights = {
        { coords = { 3003, 6250, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 30,
    },
    {
      id = "s806",
      highlights = {
        { coords = { 3002, 6266, 0 }, kind = "tile" },
        { coords = { 3003, 6266, 0 }, kind = "tile" },
        { coords = { 3003, 6265, 0 }, kind = "tile" },
        { coords = { 3002, 6265, 0 }, kind = "tile" },
      },
      text = "Search the dead servant for the fifth eye gem. (Chat 1)",
      trackerValue = 31,
    },
    {
      id = "s807",
      highlights = {
        { coords = { 3000, 6268, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 32,
    },
    {
      id = "s808",
      highlights = {
        { coords = { 3003, 6259, 0 }, kind = "tile" },
      },
      text = "Draw back the curtain. (Chat 1)",
      trackerValue = 33,
    },
    {
      id = "s809",
      highlights = {
        { id = 1081, coords = { 3002, 6258, 0 }, kind = "npc", name = "Faceless Servant" },
      },
      text = "Talk to the faceless servant for the statue key (Chat 1).",
      trackerValue = 34,
    },
    {
      id = "s810",
      highlights = {
        { coords = { 3005, 6260, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 35,
    },
    {
      id = "s811",
      highlights = {
        { coords = { 3004, 6269, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 36,
    },
    {
      id = "s812",
      highlights = {
        { coords = { 2994, 6252, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 37,
    },
    {
      id = "s813",
      highlights = {
        { coords = { 2971, 6259, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 38,
    },
    {
      id = "s814",
      highlights = {
        { coords = { 2974, 6266, 0 }, kind = "tile" },
      },
      text = "Open SOUTH wall's WEST door (statue key).",
      trackerValue = 39,
    },
    {
      id = "s815",
      highlights = {
        { coords = { 2986, 6259, 0 }, kind = "tile" },
        { coords = { 2987, 6259, 0 }, kind = "tile" },
      },
      text = "Take the eye gem on the floor. Investigate the first statue twice.",
      trackerValue = 40,
    },
    {
      id = "s816",
      highlights = {
        { coords = { 2985, 6260, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 41,
    },
    {
      id = "s817",
      highlights = {
        { coords = { 2978, 6260, 0 }, kind = "tile" },
      },
      text = "Investigate the second statue twice.",
      trackerValue = 42,
    },
    {
      id = "s818",
      highlights = {
        { coords = { 2978, 6258, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 43,
    },
    {
      id = "s819",
      highlights = {
        { coords = { 2978, 6251, 0 }, kind = "tile" },
      },
      text = "Investigate the third statue twice.",
      trackerValue = 44,
    },
    {
      id = "s820",
      highlights = {
        { coords = { 2980, 6251, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 45,
    },
    {
      id = "s821",
      highlights = {
        { coords = { 2987, 6252, 0 }, kind = "tile" },
        { coords = { 2985, 6251, 0 }, kind = "tile" },
      },
      text = "Take the scythe key on the floor then open WEST door.",
      trackerValue = 46,
    },
    {
      id = "s822",
      highlights = {
        { coords = { 2978, 6253, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 47,
    },
    {
      id = "s823",
      highlights = {
        { coords = { 2980, 6260, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 48,
    },
    {
      id = "s824",
      highlights = {
        { coords = { 2987, 6261, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 49,
    },
    {
      id = "s825",
      highlights = {
        { coords = { 2968, 6267, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 50,
    },
    {
      id = "s826",
      highlights = {
        { coords = { 2970, 6250, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 51,
    },
    {
      id = "s827",
      highlights = {
        { coords = { 3004, 6251, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 52,
    },
    {
      id = "s828",
      highlights = {
        { coords = { 2963, 6264, 0 }, kind = "tile" },
      },
      text = "Open EAST door (scythe key).",
      trackerValue = 53,
    },
    {
      id = "s829",
      highlights = {
        { coords = { 2996, 6227, 0 }, kind = "tile" },
      },
      text = "Open SOUTH wall's EAST door to a safe room.",
      trackerValue = 54,
    },
    {
      id = "s830",
      highlights = {
        { coords = { 2993, 6218, 0 }, kind = "tile" },
        { coords = { 2994, 6218, 0 }, kind = "tile" },
        { coords = { 2995, 6218, 0 }, kind = "tile" },
      },
      info = { "Chest with Mystery Meat in the Room." },
      text = "Investigate the shrine for the grand piano key and skull key.",
      trackerValue = 55,
    },
    {
      id = "s831",
      highlights = {
        { coords = { 2995, 6222, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 56,
    },
    {
      id = "s832",
      highlights = {
        { coords = { 2985, 6228, 0 }, kind = "tile" },
      },
      text = 'Peek through the WEST door after the scream and then click "Go Back".',
      trackerValue = 57,
    },
    {
      id = "s833",
      highlights = {
        { coords = { 2996, 6229, 0 }, kind = "tile" },
      },
      text = "Open NORTH wall's EAST door (unbolt).",
      trackerValue = 58,
    },
    {
      id = "s834",
      highlights = {
        { coords = { 3002, 6245, 0 }, kind = "tile" },
      },
      text = "Open WEST wall's NORTH door.",
      trackerValue = 59,
    },
    {
      id = "s835",
      highlights = {
        { coords = { 2981, 6243, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 60,
    },
    {
      id = "s836",
      highlights = {
        { coords = { 2970, 6244, 0 }, kind = "tile" },
      },
      text = "Descend the stairs.",
      trackerValue = 61,
    },
    {
      id = "s837",
      highlights = {
        { coords = { 2971, 6242, 0 }, kind = "tile" },
      },
      info = { "An energy field shatters the windows. The purple areas inflict periodic damage." },
      text = "Open SOUTH wall's EAST door to purple area.",
      trackerValue = 62,
    },
    {
      id = "s838",
      highlights = {
        { coords = { 2985, 6229, 0 }, kind = "tile" },
      },
      text = "Open WEST door and enter it, go quickly through after the glass shatters.",
      trackerValue = 63,
    },
    {
      id = "s839",
      highlights = {
        { coords = { 2961, 6243, 0 }, kind = "tile" },
      },
      text = "Open WEST door to purple area.",
      trackerValue = 64,
    },
    {
      id = "s840",
      highlights = {
        { coords = { 2945, 6261, 0 }, kind = "tile" },
      },
      text = "Open WEST wall's SOUTH door to a safe area.",
      trackerValue = 65,
    },
    {
      id = "s841",
      highlights = {
        { coords = { 2970, 6269, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 66,
    },
    {
      id = "s842",
      highlights = {
        { coords = { 2951, 6221, 0 }, kind = "tile" },
      },
      text = "Open NORTH door (skull key).",
      trackerValue = 67,
    },
    {
      id = "s843",
      highlights = {
        { coords = { 2963, 6214, 0 }, kind = "tile" },
      },
      text = "Open EAST wall's SOUTH door.",
      trackerValue = 68,
    },
    {
      id = "s844",
      highlights = {
        { coords = { 2994, 6267, 0 }, kind = "tile" },
      },
      text = "Search Ormod's scribblings for a scroll fragment.",
      trackerValue = 69,
    },
    {
      id = "s845",
      highlights = {
        { coords = { 2993, 6267, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 70,
    },
    {
      id = "s846",
      highlights = {
        { coords = { 2962, 6220, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 71,
    },
    {
      id = "s847",
      highlights = {
        { coords = { 2961, 6243, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 72,
    },
    {
      id = "s848",
      highlights = {
        { coords = { 2987, 6244, 0 }, kind = "tile" },
      },
      text = "Play the grand piano.",
      trackerValue = 73,
    },
    {
      id = "s849",
      highlights = {
        { coords = { 2986, 6242, 0 }, kind = "tile" },
      },
      info = { "The purple area's damage interrupts the search." },
      text = "Open SOUTH hidden door to purple area.",
      trackerValue = 74,
    },
    {
      id = "s850",
      highlights = {
        { coords = { 2981, 6241, 0 }, kind = "tile" },
      },
      text = "Search the scorched skeleton in SOUTH-EAST corner for an eye gem. Hold Spacebar to get it quickly.",
      trackerValue = 75,
    },
    {
      id = "s851",
      highlights = {
        { coords = { 2978, 6246, 0 }, kind = "tile" },
      },
      text = "Open NORTH hidden door.",
      trackerValue = 76,
    },
    {
      id = "s852",
      highlights = {
        { coords = { 2989, 6245, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 77,
    },
    {
      id = "s853",
      highlights = {
        { coords = { 2971, 6242, 0 }, kind = "tile" },
      },
      text = "Open SOUTH wall's EAST door.",
      trackerValue = 78,
    },
    {
      id = "s854",
      highlights = {
        { coords = { 3004, 6262, 0 }, kind = "tile" },
      },
      text = "Descend the stairs.",
      trackerValue = 79,
    },
    {
      id = "s855",
      highlights = {
        { coords = { 2955, 6194, 0 }, kind = "tile" },
      },
      text = "Open WEST wall's NORTH door.",
      trackerValue = 80,
    },
    {
      id = "s856",
      highlights = {
        { coords = { 2946, 6205, 0 }, kind = "tile" },
      },
      text = "Search the butler for the cleaver key.",
      trackerValue = 81,
    },
    {
      id = "s857",
      highlights = {
        { coords = { 2948, 6204, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 82,
    },
    {
      id = "s858",
      highlights = {
        { coords = { 2960, 6195, 0 }, kind = "tile" },
        { coords = { 2957, 6195, 0 }, kind = "tile" },
      },
      info = {
        "Safe Room: Open NORTH wall's WEST door to a safe room.",
        "Search the chest for mystery meat.",
        "Open SOUTH door to Return.",
      },
      text = "Open NORTH wall's EAST door (cleaver key).",
      trackerValue = 83,
    },
    {
      id = "s859",
      highlights = {
        { coords = { 2964, 6203, 0 }, kind = "tile" },
        { coords = { 2963, 6204, 0 }, kind = "tile" },
        { coords = { 2965, 6206, 0 }, kind = "tile" },
        { coords = { 2967, 6206, 0 }, kind = "tile" },
        { coords = { 2969, 6206, 0 }, kind = "tile" },
        { coords = { 2968, 6204, 0 }, kind = "tile" },
        { coords = { 2966, 6204, 0 }, kind = "tile" },
        { coords = { 2968, 6202, 0 }, kind = "tile" },
      },
      info = {
        "Walk over broken glass to avoid taking damage equal to 10% of your maximum life points. Walk to dodge the knives that are thrown from the haunted knife blocks at regular intervals.",
      },
      text = "Turn off running. After passing the last of the broken glass turn your run back on and enter the SOUTH walls EAST door",
      trackerValue = 84,
    },
    {
      id = "s860",
      highlights = {
        { coords = { 2974, 6195, 0 }, kind = "tile" },
      },
      text = "Open NORTH wall's MIDDLE door.",
      trackerValue = 85,
    },
    {
      id = "s861",
      highlights = {
        { coords = { 2977, 6203, 0 }, kind = "tile" },
      },
      text = "Search the chest of drawers for a large pipette.",
      trackerValue = 86,
    },
    {
      id = "s862",
      highlights = {
        { coords = { 2979, 6202, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 87,
    },
    {
      id = "s863",
      highlights = {
        { coords = { 2979, 6195, 0 }, kind = "tile" },
      },
      text = "Open NORTH wall's EAST door.",
      trackerValue = 88,
    },
    {
      id = "s864",
      highlights = {
        { coords = { 2986, 6205, 0 }, kind = "tile" },
      },
      text = "Use the large pipette on the pig to get large pipette of pig bile.",
      trackerValue = 89,
    },
    {
      id = "s865",
      highlights = {
        { coords = { 2987, 6202, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 90,
    },
    {
      id = "s866",
      highlights = {
        { coords = { 2981, 6192, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 91,
    },
    {
      id = "s867",
      highlights = {
        { coords = { 2987, 6191, 0 }, kind = "tile" },
      },
      text = "Search the furnace for human ashes.",
      trackerValue = 92,
    },
    {
      id = "s868",
      highlights = {
        { coords = { 2984, 6190, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 93,
    },
    {
      id = "s869",
      highlights = {
        { coords = { 2970, 6190, 0 }, kind = "tile" },
      },
      text = "Use the large pipette of pig bile and human ashes on the cauldron in the SOUTH-WEST corner of the room.",
      trackerValue = 94,
    },
    {
      id = "s870",
      highlights = {
        { coords = { 2970, 6190, 0 }, kind = "tile" },
      },
      text = "Use the large pipette on the cauldron to get alkaline concoction.",
      trackerValue = 95,
    },
    {
      id = "s871",
      highlights = {
        { coords = { 2972, 6189, 0 }, kind = "tile" },
      },
      text = "Use the alkaline concoction on the SOUTH door.",
      trackerValue = 96,
    },
    {
      id = "s872",
      highlights = {
        { coords = { 2972, 6189, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 97,
    },
    {
      id = "s873",
      highlights = {
        { coords = { 2969, 6179, 0 }, kind = "tile" },
      },
      text = "Open WEST door. (Chat 1)",
      trackerValue = 98,
    },
    {
      id = "s874",
      highlights = {
        { coords = { 2959, 6179, 0 }, kind = "tile" },
      },
      text = "Investigate the frozen servant for the doll key. (Chat 1-1)",
      trackerValue = 99,
    },
    {
      id = "s875",
      highlights = {
        { coords = { 2964, 6180, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 100,
    },
    {
      id = "s876",
      highlights = {
        { coords = { 2971, 6179, 0 }, kind = "tile" },
        { coords = { 2971, 6174, 0 }, kind = "tile" },
        { coords = { 2954, 6173, 0 }, kind = "tile" },
      },
      info = {
        "Temporal Chest",
        "Open EAST wall's SOUTH door.",
        "Open and search the temporal chest, requires level 40 in all skills.",
        "Open WEST door.",
      },
      text = "Open EAST wall's NORTH door.",
      trackerValue = 101,
    },
    {
      id = "s877",
      highlights = {
        { coords = { 2983, 6182, 0 }, kind = "tile" },
      },
      text = "Take the snake key from the key hooks next to the ladder.",
      trackerValue = 102,
    },
    {
      id = "s878",
      highlights = {
        { coords = { 2984, 6182, 0 }, kind = "tile" },
      },
      text = "Climb the ladder to purple area (snake key). (Chat 1)",
      trackerValue = 103,
    },
    {
      id = "s879",
      highlights = {
        { coords = { 2954, 6260, 0 }, kind = "tile" },
      },
      text = "Use the stairs in the CENTRE of the grand hall to purple area.",
      trackerValue = 104,
    },
    {
      id = "s880",
      highlights = {
        { coords = { 2945, 6265, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 105,
    },
    {
      id = "s881",
      highlights = {
        { coords = { 2993, 6251, 0 }, kind = "tile" },
      },
      text = "Open WEST door (doll key).",
      trackerValue = 106,
    },
    {
      id = "s882",
      highlights = {
        { coords = { 2947, 6243, 0 }, kind = "tile" },
      },
      text = "Ascend the stairs.",
      trackerValue = 107,
    },
    {
      id = "s883",
      highlights = {
        { id = 20214, coords = { 2957, 6243, 0 }, kind = "npc", name = "Lenian" },
        { coords = { 2956, 6245, 0 }, kind = "tile" },
      },
      text = "Take the tusks key on the floor. Talk to the Emaciated Spirit.",
      trackerValue = 108,
    },
    {
      id = "s884",
      highlights = {
        { coords = { 2955, 6245, 0 }, kind = "tile" },
      },
      text = "Descend the stairs.",
      trackerValue = 109,
    },
    {
      id = "s885",
      highlights = {
        { coords = { 2948, 6243, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 110,
    },
    {
      id = "s886",
      highlights = {
        { coords = { 2994, 6252, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 111,
    },
    {
      id = "s887",
      highlights = {
        { coords = { 2971, 6259, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 112,
    },
    {
      id = "s888",
      highlights = {
        { coords = { 2980, 6266, 0 }, kind = "tile" },
      },
      text = "Open SOUTH wall's EAST door (tusks key).",
      trackerValue = 113,
    },
    {
      id = "s889",
      highlights = {
        { coords = { 2997, 6266, 0 }, kind = "tile" },
      },
      text = "Investigate the bust.",
      trackerValue = 114,
    },
    {
      id = "s890",
      highlights = {
        { coords = { 2993, 6264, 0 }, kind = "tile" },
        { coords = { 2993, 6263, 0 }, kind = "tile" },
      },
      text = "Enter the trap door to the SOUTH-WEST.",
      trackerValue = 115,
    },
    {
      id = "s891",
      highlights = {
        { coords = { 3002, 6253, 0 }, kind = "tile" },
      },
      text = "Search the thief for an eye gem.",
      trackerValue = 116,
    },
    {
      id = "s892",
      highlights = {
        { coords = { 3002, 6252, 0 }, kind = "tile" },
      },
      text = "Climb the ladder.",
      trackerValue = 117,
    },
    {
      id = "s893",
      highlights = {
        { coords = { 2996, 6269, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 118,
    },
    {
      id = "s894",
      highlights = {
        { coords = { 2974, 6266, 0 }, kind = "tile" },
      },
      text = "Open SOUTH wall's WEST door.",
      trackerValue = 119,
    },
    {
      id = "s895",
      highlights = {
        { coords = { 2985, 6260, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 120,
    },
    {
      id = "s896",
      highlights = {
        { coords = { 2978, 6258, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 121,
    },
    {
      id = "s897",
      highlights = {
        { coords = { 2980, 6251, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 122,
    },
    {
      id = "s898",
      highlights = {
        { coords = { 2987, 6251, 0 }, kind = "tile" },
      },
      text = "Investigate the statue twice.",
      trackerValue = 123,
    },
    {
      id = "s899",
      highlights = {
        { coords = { 2988, 6253, 0 }, kind = "tile" },
      },
      text = "Open EAST secret door to a safe room.",
      trackerValue = 124,
    },
    {
      id = "s900",
      highlights = {
        { coords = { 2986, 6267, 0 }, kind = "tile" },
        { coords = { 2987, 6267, 0 }, kind = "tile" },
      },
      text = "Take the mother's hairbrush from the shrine of the son.",
      trackerValue = 125,
    },
    {
      id = "s901",
      highlights = {
        { coords = { 2985, 6266, 0 }, kind = "tile" },
      },
      text = "Open WEST secret door.",
      trackerValue = 126,
    },
    {
      id = "s902",
      highlights = {
        { coords = { 2985, 6251, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 127,
    },
    {
      id = "s903",
      highlights = {
        { coords = { 2978, 6253, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 128,
    },
    {
      id = "s904",
      highlights = {
        { coords = { 2980, 6260, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 129,
    },
    {
      id = "s905",
      highlights = {
        { coords = { 2987, 6261, 0 }, kind = "tile" },
      },
      text = "Open NORTH door to leave the statue room.",
      trackerValue = 130,
    },
    {
      id = "s906",
      highlights = {
        { coords = { 2968, 6267, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 131,
    },
    {
      id = "s907",
      highlights = {
        { coords = { 2970, 6250, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 132,
    },
    {
      id = "s908",
      highlights = {
        { coords = { 2993, 6251, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 133,
    },
    {
      id = "s909",
      highlights = {
        { coords = { 2947, 6243, 0 }, kind = "tile" },
      },
      text = "Ascend the stairs.",
      trackerValue = 134,
    },
    {
      id = "s910",
      highlights = {
        { id = 20214, coords = { 2957, 6243, 0 }, kind = "npc", name = "Lenian" },
      },
      text = "Talk to the emaciated spirit and finish the dialogue for the noose key.",
      trackerValue = 135,
    },
    {
      id = "s911",
      highlights = {
        { coords = { 2948, 6243, 0 }, kind = "tile" },
      },
      info = {
        "Warning: The monster will now chase you through most corridors, but not the grand hall. Contact with it will kill you. Keep going as fast as you can. You will not be hurt if you're interacting with doors or other objects.",
      },
      text = "Open EAST door.",
      trackerValue = 136,
    },
    {
      id = "s912",
      highlights = {
        { coords = { 3004, 6251, 0 }, kind = "tile" },
      },
      text = "Open EAST door to purple area.",
      trackerValue = 137,
    },
    {
      id = "s913",
      highlights = {
        { coords = { 2962, 6267, 0 }, kind = "tile" },
      },
      text = "Open NORTH door (unbolt).",
      trackerValue = 138,
    },
    {
      id = "s914",
      highlights = {
        { coords = { 2972, 6244, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 139,
    },
    {
      id = "s915",
      highlights = {
        { coords = { 2982, 6242, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door (noose key).",
      trackerValue = 140,
    },
    {
      id = "s916",
      highlights = {
        { coords = { 2981, 6233, 0 }, kind = "tile" },
        { coords = { 2981, 6234, 0 }, kind = "tile" },
      },
      text = "Open and climb into the cupboard.",
      trackerValue = 141,
    },
    {
      id = "s917",
      highlights = {
        { coords = { 2955, 6155, 0 }, kind = "tile" },
      },
      info = { "After entering the hidden basement, the monster and ghost cannot attack you until leaving the basement." },
      text = 'Follow the corridor Peek through peephole along north wall and then click "Go Back".',
      trackerValue = 142,
    },
    {
      id = "s918",
      highlights = {
        { coords = { 2947, 6156, 0 }, kind = "tile" },
      },
      text = "Open NORTH walls WEST door (unbolt).",
      trackerValue = 143,
    },
    {
      id = "s919",
      highlights = {
        { coords = { 2948, 6196, 0 }, kind = "tile" },
        { coords = { 2954, 6206, 0 }, kind = "tile" },
        { coords = { 2948, 6187, 0 }, kind = "tile" },
      },
      info = {
        "Optional temporal chest:",
        "Open EAST wall's SOUTH door.",
        "Open and search the temporal chest, requires level 30 in all skills.",
        "Open WEST door.",
      },
      text = "Open EAST wall's NORTH door.",
      trackerValue = 144,
    },
    {
      id = "s920",
      highlights = {
        { coords = { 2961, 6191, 0 }, kind = "tile" },
      },
      info = {
        "Safe Room - Open NORTH wall's WEST door.",
        "Search the chest for mystery meat if you have not yet done so.",
        "Open SOUTH door.",
      },
      text = "Descend the stairs.",
      trackerValue = 145,
    },
    {
      id = "s921",
      highlights = {
        { coords = { 2994, 6199, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 146,
    },
    {
      id = "s922",
      highlights = {
        { coords = { 3004, 6202, 0 }, kind = "tile" },
      },
      text = "Descend the stairs.",
      trackerValue = 147,
    },
    {
      id = "s923",
      highlights = {
        { coords = { 2952, 6204, 0 }, kind = "tile" },
        { coords = { 2952, 6200, 0 }, kind = "tile" },
        { coords = { 2952, 6198, 0 }, kind = "tile" },
      },
      text = "Move all statues except the north statue.",
      trackerValue = 148,
    },
    {
      id = "s924",
      highlights = {
        { coords = { 2953, 6202, 0 }, kind = "tile" },
      },
      text = "Stand on the MIDDLE yellow pressure plate.",
      trackerValue = 149,
    },
    {
      id = "s925",
      highlights = {
        { coords = { 2961, 6202, 0 }, kind = "tile" },
      },
      text = "Descend the stairs behind the ancient door.",
      trackerValue = 150,
    },
    {
      id = "s926",
      highlights = {
        { coords = { 2957, 6183, 0 }, kind = "tile" },
        { coords = { 2954, 6188, 0 }, kind = "tile" },
      },
      info = { "temporal chest: Open and search the temporal chest, requires level 50 in all skills." },
      text = "Descend the stairs.",
      trackerValue = 151,
    },
    {
      id = "s927",
      highlights = {
        { coords = { 2947, 6178, 0 }, kind = "tile" },
      },
      text = "Descend the stairs.",
      trackerValue = 152,
    },
    {
      id = "s928",
      highlights = {
        { coords = { 2978, 6200, 0 }, kind = "tile" },
      },
      text = "Climb down the mountaineering gear to a safe room. (Chat 1)",
      trackerValue = 153,
    },
    {
      id = "s929",
      highlights = {
        { coords = { 2951, 6188, 0 }, kind = "tile" },
      },
      info = {
        "Temporal chest: Open and search the temporal chest in the south, requires level 60 in all skills.",
        "Search NORTH chest for mystery meat.",
      },
      text = "Open EAST door.",
      trackerValue = 154,
    },
    {
      id = "s930",
      highlights = {
        { coords = { 2977, 6191, 0 }, kind = "tile" },
      },
      text = "Search the reception desk for Nabor's notes on insanity and the chains key.",
      trackerValue = 155,
    },
    {
      id = "s931",
      highlights = {
        { coords = { 2976, 6195, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 156,
    },
    {
      id = "s932",
      highlights = {
        { coords = { 2947, 6179, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 157,
    },
    {
      id = "s933",
      highlights = {
        { coords = { 2958, 6179, 0 }, kind = "tile" },
        { coords = { 2969, 6171, 0 }, kind = "tile" },
      },
      info = { "Open and search the temporal chest in the north-west, requires level 70 in all skills." },
      text = "Open EAST door (chains key).",
      trackerValue = 158,
    },
    {
      id = "s934",
      highlights = {
        { coords = { 2979, 6169, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 159,
    },
    {
      id = "s935",
      highlights = {
        { coords = { 3000, 6179, 0 }, kind = "tile" },
      },
      text = "Open EAST door.",
      trackerValue = 160,
    },
    {
      id = "s936",
      highlights = {
        { coords = { 2991, 6147, 0 }, kind = "tile" },
        { coords = { 3000, 6163, 0 }, kind = "tile" },
      },
      info = { "Open and search the temporal chest in the north-east, requires level 80 in all skills." },
      text = "Head to the SOUTH-WEST cell to take the dagger key on the floor.",
      trackerValue = 161,
    },
    {
      id = "s937",
      highlights = {
        { coords = { 2986, 6155, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 162,
    },
    {
      id = "s938",
      highlights = {
        { coords = { 2989, 6179, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 163,
    },
    {
      id = "s939",
      highlights = {
        { coords = { 2977, 6180, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 164,
    },
    {
      id = "s940",
      highlights = {
        { coords = { 2954, 6171, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 165,
    },
    {
      id = "s941",
      highlights = {
        { coords = { 2946, 6172, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 166,
    },
    {
      id = "s942",
      highlights = {
        { coords = { 2970, 6192, 0 }, kind = "tile" },
      },
      text = "Open WEST door to a safe room.",
      trackerValue = 167,
    },
    {
      id = "s943",
      highlights = {
        { coords = { 2945, 6194, 0 }, kind = "tile" },
      },
      text = "Climb the rope.",
      trackerValue = 168,
    },
    {
      id = "s944",
      highlights = {
        { coords = { 2971, 6200, 0 }, kind = "tile" },
      },
      text = "Ascend the stairs.",
      trackerValue = 169,
    },
    {
      id = "s945",
      highlights = {
        { coords = { 2954, 6178, 0 }, kind = "tile" },
      },
      text = "Ascend the stairs.",
      trackerValue = 170,
    },
    {
      id = "s946",
      highlights = {
        { coords = { 2947, 6188, 0 }, kind = "tile" },
      },
      text = "Ascend the stairs to ancient door.",
      trackerValue = 171,
    },
    {
      id = "s947",
      highlights = {
        { coords = { 2945, 6195, 0 }, kind = "tile" },
      },
      text = "Ascend the stairs.",
      trackerValue = 172,
    },
    {
      id = "s948",
      highlights = {
        { coords = { 3003, 6199, 0 }, kind = "tile" },
      },
      text = "Open WEST door.",
      trackerValue = 173,
    },
    {
      id = "s949",
      highlights = {
        { coords = { 2993, 6202, 0 }, kind = "tile" },
      },
      text = "Ascend the stairs.",
      trackerValue = 174,
    },
    {
      id = "s950",
      highlights = {
        { coords = { 2957, 6195, 0 }, kind = "tile" },
        { coords = { 2957, 6189, 0 }, kind = "tile" },
      },
      info = {
        "Safe Room : Open NORTH wall's WEST door.",
        "Search the chest for mystery meat if you have not yet done so.",
        "Open SOUTH door.",
      },
      text = "Ascend the stairs.",
      trackerValue = 175,
    },
    {
      id = "s951",
      highlights = {
        { coords = { 3003, 6267, 0 }, kind = "tile" },
      },
      info = { "Warning: The monster chases you after this room." },
      text = "Open NORTH door.",
      trackerValue = 176,
    },
    {
      id = "s952",
      highlights = {
        { coords = { 2962, 6242, 0 }, kind = "tile" },
      },
      text = "Open SOUTH wall's WEST door.",
      trackerValue = 177,
    },
    {
      id = "s953",
      highlights = {
        { coords = { 2962, 6213, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door.",
      trackerValue = 178,
    },
    {
      id = "s954",
      highlights = {
        { coords = { 2946, 6219, 0 }, kind = "tile" },
      },
      text = "Open SOUTH door to a safe room.",
      trackerValue = 179,
    },
    {
      id = "s955",
      highlights = {
        { coords = { 2949, 6235, 0 }, kind = "tile" },
      },
      text = "Open EAST door to purple area.",
      trackerValue = 180,
    },
    {
      id = "s956",
      highlights = {
        { coords = { 2954, 6260, 0 }, kind = "tile" },
      },
      text = "Use the stairs in the CENTRE of the grand hall to purple area.",
      trackerValue = 181,
    },
    {
      id = "s957",
      highlights = {
        { coords = { 2963, 6264, 0 }, kind = "tile" },
      },
      text = "Move the servant next to the EAST door in purple area.",
      trackerValue = 182,
    },
    {
      id = "s958",
      highlights = {
        { coords = { 2963, 6264, 0 }, kind = "tile" },
      },
      info = { "The monster chases you after this room." },
      text = "Open EAST door.",
      trackerValue = 183,
    },
    {
      id = "s959",
      highlights = {
        { coords = { 2986, 6227, 0 }, kind = "tile" },
      },
      text = "Open SOUTH wall's WEST door (dagger key). You are safe in this room",
      trackerValue = 184,
    },
    {
      id = "s960",
      highlights = {
        { coords = { 2979, 6221, 0 }, kind = "tile" },
      },
      info = { "Combine the fragments and Nabor's notes on insanity to make a Break Curse scroll." },
      text = "Search Ingram's rantings for the last scroll fragment.",
      trackerValue = 185,
    },
    {
      id = "s961",
      highlights = {
        { coords = { 2977, 6238, 0 }, kind = "tile" },
      },
      text = "Open NORTH door.",
      trackerValue = 186,
    },
    {
      id = "s962",
      highlights = {
        { coords = { 2988, 6228, 0 }, kind = "tile" },
      },
      info = {
        "Temporal Chest lvl 90",
        "Open EAST door.",
        "Open and search the temporal chest, requires level 90 in all skills.",
        "Open WEST door.",
      },
      text = "Run east a tile to the left of the tear in the rug and use the scroll on the beast as it enters.",
      trackerValue = 187,
    },
    {
      id = "s963",
      highlights = {
        { id = 20221, coords = { 2985, 6228, 0 }, kind = "npc", name = "Senecianus" },
      },
      text = "Talk to the monster and choose an ending for Ormod. (Chat ~)",
      trackerValue = 188,
    },
    {
      id = "s964",
      text = "Open WEST door. You won't get hurt in this purple area.",
      trackerValue = 189,
    },
    {
      id = "s965",
      highlights = {
        { coords = { 2954, 6264, 0 }, kind = "tile" },
      },
      text = "Use the stairs in the CENTRE of the grand hall.",
      trackerValue = 190,
    },
    {
      id = "s966",
      highlights = {
        { id = 20214, coords = { 2954, 6255, 0 }, kind = "npc", name = "Lenian" },
      },
      text = 'Talk to "Lenian" and finish the dialogue. At this point you get a notification saying what challenges you have completed.',
      trackerValue = 191,
    },
    {
      id = "s967",
      highlights = {
        { coords = { 2954, 6250, 0 }, kind = "tile" },
      },
      text = "Exit the house through the south door. (Chat 1)",
      trackerValue = 192,
    },
    {
      id = "s968",
      highlights = {
        { id = 20205, coords = { 3360, 3481, 0 }, kind = "npc", name = "Maria" },
      },
      text = "Talk to Maria to claim your reward.",
      trackerValue = 193,
    },
    { id = "s969", text = "Quest Complete!", trackerValue = 194 },
  },
  spec = "1.0",
}
