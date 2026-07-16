return {
  id = "in_aid_of_the_myreque",
  title = "In Aid Of The Myreque",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MYREQUE_2_MAIN_VAR" },
  requirements = {
    quests = {
      { title = "In Search Of The Myreque" },
    },
    skills = {
      { level = 25, skill = "Crafting" },
      { level = 15, skill = "Mining" },
      { level = 7, skill = "Magic" },
    },
  },
  itemsRequired = {
    { name = "Food to put in a chest, multiple pieces in case a Ghast eats some" },
    { id = 952, name = "Spade" },
    { id = 1925, name = "buckets (Can use 1 but is much slower)", quantity = 5 },
    {
      name = "Any pickaxe",
      oneOf = {
        { id = 1265, name = "Bronze pickaxe" },
        { id = 1267, name = "Iron pickaxe" },
        { id = 45467, name = "Steel pickaxe" },
        { id = 45494, name = "Mithril pickaxe" },
        { id = 45521, name = "Adamant pickaxe" },
        { id = 45548, name = "Rune pickaxe" },
        { id = 15259, name = "Dragon pickaxe" },
        { id = 32646, name = "Crystal pickaxe" },
        { id = 29522, name = "Imcando pickaxe" },
        { id = 14107, name = "Sacred clay pickaxe" },
        { id = 14099, name = "Volatile clay pickaxe" },
      },
    },
    { id = 2347, name = "Hammer" },
    { id = 960, name = "Plank", quantity = 11 },
    { name = "Any nails", quantity = 44 },
    { id = 1941, name = "Swamp paste", quantity = 2 },
    { id = 353, name = "10 Raw mackerel or raw snail meat (random for each player)" },
    { id = 1351, name = "Bronze axe", quantity = 10 },
    { id = 590, name = "Tinderbox", quantity = 4 },
    { id = 2353, name = "Steel bar", quantity = 2 },
    { id = 453, name = "Coal" },
    {
      name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
    },
    { id = 1761, name = "Soft clay" },
    { id = 954, name = "Rope" },
    { id = 2355, name = "Silver bar" },
    { id = 2359, name = "Mithril bar" },
    { id = 1607, name = "Sapphire" },
    { id = 564, name = "Cosmic rune" },
    { id = 555, name = "Water rune" },
  },
  recommended = {
    items = {
      { id = 45459, name = "Steel med helm" },
      { id = 45463, name = "Steel chainbody" },
      { id = 45460, name = "Steel platelegs" },
      { id = 2961, name = "Silver sickle" },
      { name = "Teleports to Mort'ton (minigame tele, teleport scroll)" },
      { id = 772, name = "Canifis teleports (ancients spell, nearby fairy ring bip)" },
    },
  },
  enemies = {
    { name = "Gadderanks (level 35)" },
    { name = "Vampyre Juvinates (levels 50-75)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "2000 Attack XP",
      "2000 Strength XP",
      "2000 Crafting XP",
      "2000 Defence XP",
      "Access to Temple Trekking Minigame.",
      "Ability to make the Rod of Ivandis",
    },
  },
  sections = {
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 6 },
        { name = "Nails", quantity = 24 },
      },
      steps = { "talkToAurel", "climbShopLadder", "fixRoof", "climbDownShopLadder", "fixShopWall", "talkToAurelForCrate" },
      name = "Repairing the shop",
    },
    {
      requirements = {
        { id = 590, name = "Tinderbox", quantity = 3 },
        { id = 1351, name = "Bronze axe", quantity = 10 },
        { name = "10 Raw mackerel or raw snail meat (random for each player)" },
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 5 },
        { name = "Nails", quantity = 20 },
        { id = 1941, name = "Swamp paste", quantity = 2 },
      },
      steps = { "fillCrate" },
      name = "Stocking the shop",
    },
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 5 },
        { name = "Nails", quantity = 20 },
        { id = 1941, name = "Swamp paste", quantity = 2 },
      },
      steps = { "talkToAurelWithCrate", "repairBooth", "repairBankWall", "talkToCornelius" },
      name = "Repairing the bank",
    },
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 2353, name = "Steel bar", quantity = 2 },
        { id = 453, name = "Coal" },
        { id = 590, name = "Tinderbox" },
      },
      steps = { "talkToRazvanAfterRepairs", "repairFurnace", "addCoalToFurnace", "lightFurnace" },
      name = "Repairing the furnace",
    },
    {
      requirements = {
        {
          name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
        },
      },
      steps = {
        "talkToGadderanks",
        "talkToJuvinate",
        "talkToWiskit",
        "killGadderanksAndJuvinates",
        "talkToGadderanksAgain",
        "talkToVeliafAfterFight",
      },
      name = "Defending Burgh de Rott",
    },
    {
      requirements = {
        {
          name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
        },
      },
      recommended = {
        { id = 45459, name = "Steel med helm" },
        { id = 45463, name = "Steel chainbody" },
        { id = 45460, name = "Steel platelegs" },
        { id = 2961, name = "Silver sickle" },
      },
      steps = { "returnToHideout", "goTalkToPolmafi", "travelWithIvan" },
      name = "Relocating",
    },
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 1761, name = "Soft clay" },
        { id = 2359, name = "Mithril bar" },
        { id = 2355, name = "Silver bar" },
        { id = 564, name = "Cosmic rune" },
        { id = 555, name = "Water rune" },
        { id = 954, name = "Rope" },
        { id = 1607, name = "Sapphire" },
      },
      steps = {
        "talkToDrezel",
        "useKeyOnHole",
        "enterLibrary",
        "searchBookcase",
        "readBook",
        "goIntoCavesAgain",
        "useHammerOnBoards",
        "enterCoffinRoom",
        "useClayOnCoffin",
        "makeRod",
        "enchantRod",
        "goBlessRod",
        "finishQuest",
      },
      name = "Ivandis' legacy",
    },
  },
  shared = {
    enterPaterToBless = {
      rules = {
        { id = "goDownToDrezel", when = {} },
      },
    },
    goBlessRod = {
      rules = {
        {
          highlights = {
            { coords = { 3423, 9890, 0 }, kind = "object", name = "PRIESTPERIL_WELL" },
            { id = 7637, kind = "item" },
          },
          requires = {
            { id = 7637, name = "Silvthrill rod" },
            { id = 954, name = "Rope" },
          },
          text = "",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { ["goto"] = "enterPaterToBless", when = {} },
      },
      text = "Go use the Silvthrill rod on the well in Paterdomus.",
    },
    goIntoCavesAgain = {
      rules = {
        { id = "climbDownCanifis", when = {} },
      },
      text = "Enter the trapdoor behind the Canifis pub.",
    },
    goToHollowBase = {
      rules = {
        {
          highlights = {
            { coords = { 3492, 9823, 0 }, kind = "object", name = "ROUTE_CAVEWALLTUNNEL" },
          },
          text = "Enter the cave on the east side.",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        { id = "climbDownCanifis", when = {} },
      },
    },
    returnToHideout = {
      rules = {
        {
          highlights = {
            { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_VELIAF_HURTZ" },
          },
          text = "Talk to Veliaf Hurtz.",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        { ["goto"] = "goToHollowBase", when = {} },
      },
      text = "Return the Myreque Hideout under the Canifis Pub and talk to Veliaf there. Bank any followers before going.",
    },
  },
  stepDefs = {
    addCoalToFurnace = {
      id = "addCoalToFurnace",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3528, 3210, 0 }, kind = "object", name = "BURGH_FURNACE_MULTILOC" },
      },
      requires = {
        { id = 453, name = "Coal" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Add coal to the furnace.",
    },
    clearTrapdoorRubble = {
      id = "clearTrapdoorRubble",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3490, 3232, 0 }, kind = "object", name = "BURGH_INN_COLAPSED_WALL_MULTILOC" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Use a pickaxe on the rubble in the building south of Razvan.",
    },
    climbDownCanifis = {
      id = "climbDownCanifis",
      highlights = {
        { coords = { 3495, 3464, 0 }, kind = "object", name = "THRT_TAVERN_TRAP_DOOR" },
      },
      text = "Enter the trapdoor behind the Canifis Pub.",
    },
    climbDownShopLadder = {
      id = "climbDownShopLadder",
      highlights = {
        { coords = { 3513, 3238, 2 }, kind = "object", name = "BURGH_LADDER_GENERALSTORE_DOWN" },
      },
      text = "Climb back down the ladder.",
    },
    climbShopLadder = {
      id = "climbShopLadder",
      highlights = {
        { coords = { 3513, 3238, 0 }, kind = "object", name = "BURGH_LADDER_GENERALSTORE_UP" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 3 },
        { name = "Nails", quantity = 12 },
      },
      text = "Go to the roof of Aurel's shop.",
    },
    enchantRod = {
      id = "enchantRod",
      requires = {
        { id = 7637, name = "Silvthrill rod" },
        { id = 555, name = "Water rune" },
        { id = 564, name = "Cosmic rune" },
      },
      text = "Cast Lvl-1 enchant on the rod.",
    },
    enterBurghPubBasement = {
      id = "enterBurghPubBasement",
      highlights = {
        { coords = { 3490, 3232, 0 }, kind = "object", name = "BURGH_INN_TRAPDOOR_MULTILOC" },
      },
      text = "Enter the trapdoor.",
    },
    enterCoffinRoom = {
      id = "enterCoffinRoom",
      highlights = {
        { coords = { 3484, 9832, 0 }, kind = "object", name = "BURGH_IVANDIS_TOMB_ENTRANCE" },
      },
      text = "Enter the cave.",
    },
    enterLibrary = {
      id = "enterLibrary",
      highlights = {
        { coords = { 3441, 9899, 0 }, kind = "object", name = "BURGH_TEMPLE_TRAPDOOR_MULTILOC" },
      },
      text = "Enter the library.",
    },
    fillCrate = {
      id = "fillCrate",
      requires = {
        { id = 590, name = "Tinderbox", quantity = 3 },
        { id = 1351, name = "Bronze axe", quantity = 10 },
      },
      text = "Fill the crate with 3 tinderboxes, 10 bronze axes, and either 10 raw snails or 10 raw mackerel.",
    },
    finishQuest = {
      id = "finishQuest",
      rules = {
        {
          highlights = {
            { coords = { 3494, 9628, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { id = "enterBurghPubBasement", when = {} },
      },
      text = "Bring the rod to Veliaf in the Burgh de Rott pub's basement to finish the quest.",
    },
    fixRoof = {
      id = "fixRoof",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3515, 3240, 2 }, kind = "object", name = "BURGH_GENERAL_STORE_ROOF_MULTILOC" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 3 },
        { name = "Nails", quantity = 12 },
      },
      text = "Repair the broken roof.",
    },
    fixShopWall = {
      id = "fixShopWall",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3517, 3238, 0 }, kind = "object", name = "BURGH_STONE_WALL_BROKEN" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 3 },
        { name = "Nails", quantity = 12 },
      },
      text = "Repair the shop's wall.",
    },
    goDownToDrezel = {
      id = "goDownToDrezel",
      highlights = {
        { coords = { 3422, 3485, 0 }, kind = "object", name = "PIPEASTSIDETRAPDOOR" },
        { kind = "object", name = "PIPEASTSIDETRAPDOOR_OPEN" },
      },
      text = "Talk to Drezel under the Paterdomus Temple.",
    },
    goTalkToPolmafi = {
      id = "goTalkToPolmafi",
      rules = {
        {
          highlights = {
            { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_POLMAFI_FERDYGRIS" },
          },
          text = "",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        { ["goto"] = "goToHollowBase", when = {} },
      },
      text = "Talk to Polmafi in the Myreque Hideout.",
    },
    killGadderanksAndJuvinates = {
      id = "killGadderanksAndJuvinates",
      highlights = {
        { coords = { 3515, 3241, 0 }, kind = "npc", name = "BURGH_GADDERANKS_ATTACKABLE" },
        { kind = "npc", name = "BURGH_VAMPIRE_JUVE_1_ATTACKABLE" },
        { kind = "npc", name = "BURGH_VAMPIRE_JUVE_2_ATTACKABLE" },
      },
      requires = {
        {
          name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
        },
      },
      text = "Defeat Gadderanks and the juvinates.",
    },
    leavePubBasement = {
      id = "leavePubBasement",
      highlights = {
        { coords = { 3490, 9632, 1 }, kind = "object", name = "BURGH_INN_BASEMENT_LADDERUP" },
      },
      text = "Leave the basement.",
    },
    lightFurnace = {
      id = "lightFurnace",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3528, 3210, 0 }, kind = "object", name = "BURGH_FURNACE_MULTILOC" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Light the furnace.",
    },
    makeRod = {
      id = "makeRod",
      requires = {
        { id = 7649, name = "Rod mould" },
        { id = 2359, name = "Mithril bar" },
        { id = 2355, name = "Silver bar" },
        { id = 1607, name = "Sapphire" },
      },
      text = "Make a silvthrill rod at any furnace.",
    },
    readBook = {
      id = "readBook",
      requires = {
        { id = 7633, name = "The sleeping seven" },
      },
      text = "Read 'The Sleeping Seven'.",
    },
    repairBankWall = {
      id = "repairBankWall",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3491, 3211, 0 }, kind = "object", name = "BURGH_STONE_WALL_BROKEN" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 3 },
        { name = "Nails", quantity = 12 },
      },
      text = "Repair the bank's outside wall.",
    },
    repairBooth = {
      id = "repairBooth",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3494, 3211, 0 }, kind = "object", name = "BURGH_BANK_BOOTH_MULTILOC" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 2 },
        { id = 1941, name = "Swamp paste", quantity = 2 },
        { name = "Nails", quantity = 8 },
      },
      text = "Repair the bank booth.",
    },
    repairFurnace = {
      id = "repairFurnace",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3528, 3210, 0 }, kind = "object", name = "BURGH_FURNACE_MULTILOC" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 2353, name = "Steel bar", quantity = 2 },
        { id = 453, name = "Coal" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Repair the furnace in the south east of Burgh de Rott. You can use the bank you just made to get items out.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 3354, 9902, 0 }, kind = "object", name = "BURGH_LIBRARY_BOOKCASE_IVANDIS" },
      },
      text = "Search the bookcases for 'The Sleeping Seven' book.",
    },
    talkToAurel = {
      id = "talkToAurel",
      dialog = { "I'd like to help fix up the town." },
      highlights = {
        { coords = { 3515, 3241, 0 }, kind = "npc", name = "BURGH_GENERAL_STORE_OWNER" },
      },
      substeps = {
        { id = "leavePubBasement" },
      },
      text = "Talk to Aurel in north east Burgh de Rott.",
    },
    talkToAurelForCrate = {
      id = "talkToAurelForCrate",
      dialog = { "What should I do now?" },
      highlights = {
        { coords = { 3515, 3241, 0 }, kind = "npc", name = "BURGH_GENERAL_STORE_OWNER" },
      },
      text = "Talk to Aurel again.",
    },
    talkToAurelWithCrate = {
      id = "talkToAurelWithCrate",
      highlights = {
        { coords = { 3515, 3241, 0 }, kind = "npc", name = "BURGH_GENERAL_STORE_OWNER" },
      },
      requires = {
        { name = "Crate" },
      },
      text = "Return to Aurel with the filled crate.",
    },
    talkToCornelius = {
      id = "talkToCornelius",
      dialog = { "What should I do now?" },
      highlights = {
        { coords = { 3496, 3211, 0 }, kind = "npc", name = "BURGH_POTENTIAL_BANK_TELLER" },
      },
      text = "Talk to Cornelius and ask him to be the banker.",
    },
    talkToDrezel = {
      id = "talkToDrezel",
      dialog = {
        "Veliaf told me about Ivandis.",
        "Is there somewhere that I might get more information on Ivandis?",
        "The lives of those pitiful few left in Morytania could rest on this!",
      },
      highlights = {
        { coords = { 3439, 9896, 0 }, kind = "npc", name = "PRIESTPERILTRAPPEDMONK" },
      },
      text = "Talk to Drezel under the Paterdomus Temple.",
    },
    talkToGadderanks = {
      id = "talkToGadderanks",
      highlights = {
        { coords = { 3515, 3241, 0 }, kind = "npc", name = "BURGH_GADDERANKS" },
      },
      text = "Talk to Gadderanks in the shop.",
    },
    talkToGadderanksAgain = {
      id = "talkToGadderanksAgain",
      highlights = {
        { coords = { 3515, 3241, 0 }, kind = "npc", name = "BURGH_GADDERANKS_WOUNDED" },
        { kind = "npc", name = "BURGH_GADDERANKS_ATTACKABLE" },
      },
      text = "Talk to Gadderanks.",
    },
    talkToJuvinate = {
      id = "talkToJuvinate",
      highlights = {
        { coords = { 3515, 3241, 0 }, kind = "npc", name = "BURGH_VAMPIRE_JUVE2_BLOOD_TITHE" },
      },
      text = "Talk to a juvinate in the shop.",
    },
    talkToRazvan = {
      id = "talkToRazvan",
      dialog = { "Are there any 'out of the way' places here?" },
      highlights = {
        { coords = { 3493, 3235, 0 }, kind = "npc", name = "BURGH_VILAGER_RAT_2" },
      },
      text = "Talk to Razvan in Burgh de Rott.",
    },
    talkToRazvanAfterRepairs = {
      id = "talkToRazvanAfterRepairs",
      dialog = { "What should I do now?" },
      highlights = {
        { coords = { 3493, 3235, 0 }, kind = "npc", name = "BURGH_VILAGER_RAT_2" },
      },
      text = "Talk to Razvan.",
    },
    talkToVeliafAfterFight = {
      id = "talkToVeliafAfterFight",
      highlights = {
        { coords = { 3515, 3241, 0 }, kind = "npc", name = "BURGH_RESCUE_VELIAF_HURTZ_TALK" },
      },
      text = "Talk to Veliaf in Burgh de Rott.",
    },
    talkToWiskit = {
      id = "talkToWiskit",
      highlights = {
        { coords = { 3515, 3241, 0 }, kind = "npc", name = "BURGH_VILLAGER_BLOOD_TITHE" },
      },
      requires = {
        {
          name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
        },
      },
      text = "Talk to Wiskit in the shop. Be prepared to fight the vampyres and Gadderanks.",
    },
    travelWithIvan = {
      id = "travelWithIvan",
      rules = {
        {
          highlights = {
            { coords = { 2839, 4589, 0 }, kind = "npc", name = "BURGH_IVAN_TEMPLE_VAMPIRE_JUVE_1" },
          },
          requires = {
            {
              name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
            },
          },
          text = "Kill the juvenates.",
          when = {
            { box = { 2824, 4576, 2847, 4599, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2859, 4564, 0 }, kind = "npc", name = "BURGH_IVAN_TEMPLE_VAMPIRE_JUVE_2" },
          },
          requires = {
            {
              name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
            },
          },
          text = "Kill the juvenates.",
          when = {
            { box = { 2845, 4550, 2872, 4575, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_IVAN_STROM" },
          },
          requires = {
            {
              name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
            },
          },
          text = "",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        { ["goto"] = "goToHollowBase", when = {} },
      },
      text = "Talk to Ivan in the Myreque Hideout to temple trek with him. The long route has 4 level 50 Juvinates and the short route has 2 level 75 Juvinates. You can give him a steel med helm / chainbody / platelegs, and salmon to help him survive.",
    },
    useClayOnCoffin = {
      id = "useClayOnCoffin",
      highlights = {
        { coords = { 3511, 9864, 0 }, kind = "object", name = "BURGH_ANCIENT_COFFIN" },
        { id = 1761, kind = "item" },
      },
      requires = {
        { id = 1761, name = "Soft clay" },
      },
      text = "Use a piece of soft clay on the coffin.",
    },
    useHammerOnBoards = {
      id = "useHammerOnBoards",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3483, 9832, 0 }, kind = "object", name = "BURGH_IVANDIS_TOMBDOOR_BOARD_MULTILOC" },
        { id = 2347, kind = "item" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
      },
      text = "Use a hammer on the boarded up cave.",
    },
    useKeyOnHole = {
      id = "useKeyOnHole",
      highlights = {
        { coords = { 3443, 9898, 0 }, kind = "object", name = "BURGH_LIBRARY_KEYHOLE" },
        { id = 7632, kind = "item" },
      },
      requires = {
        { id = 7632, name = "Temple library key" },
      },
      text = "Use the key on the keyhole near Drezel.",
    },
  },
  steps = {
    {
      rules = {
        {
          dialog = { "Yes." },
          highlights = {
            { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_VELIAF_HURTZ" },
          },
          text = "Talk to Veliaf Hurtz.",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        { ["goto"] = "goToHollowBase", when = {} },
      },
      text = "Enter the Myreque Hideout under the Canifis Pub and talk to Veliaf to start.",
      trackerValue = 0,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 3499, 3378, 0 }, kind = "object", name = "ROUTE_ROWBOAT_HOLLOWS" },
          },
          text = "Board the boat to the south to Mort'ton.",
          when = {
            { box = { 3480, 3373, 3530, 3429, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3502, 3431, 0 }, kind = "object", name = "SPOOKY_TREE_BASE_FORBRIDGE" },
          },
          text = "Cross the bridge to the south.",
          when = {
            { box = { 3426, 3430, 3513, 3464, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3505, 9831, 0 }, kind = "object", name = "ROUTE_CAVEWALLTUNNEL" },
          },
          text = "Leave the cave.",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3501, 9813, 0 }, kind = "object", name = "FREEDOMFIGHTERUNDERGROUNDENTRANCER" },
          },
          text = "Leave through the doors to the south.",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3484, 3242, 0 }, kind = "npc", name = "BURGH_VILAGER_8" },
          },
          text = "",
          when = {},
        },
      },
      text = "Travel to Burgh de Rott, south of Mort'ton, and talk to Florin at the entrance.",
      trackerValue = 20,
    },
    {
      highlights = {
        { coords = { 3483, 3246, 0 }, kind = "object", name = "BURGH_QUEST_FOOD_CHEST_OPEN" },
      },
      requires = {
        { name = "Any food" },
      },
      text = "Place some food in the nearby chest.",
      trackerValue = 30,
    },
    { id = "talkToRazvan", trackerValue = 40 },
    { id = "talkToRazvan", trackerValue = 50 },
    { id = "clearTrapdoorRubble", trackerValue = 60 },
    { id = "clearTrapdoorRubble", trackerValue = 70 },
    { id = "enterBurghPubBasement", trackerValue = 80 },
    { id = "enterBurghPubBasement", trackerValue = 90 },
    {
      rules = {
        {
          highlights = {
            { kind = "object", name = "BURGH_RUBBLE_A_1" },
            { kind = "object", name = "BURGH_RUBBLE_A_2" },
            { kind = "object", name = "BURGH_RUBBLE_A_3" },
            { kind = "object", name = "BURGH_RUBBLE_A_4" },
          },
          requires = {
            { name = "Any pickaxe" },
            { id = 952, name = "Spade" },
            { id = 1925, name = "Bucket" },
          },
          text = "Mine all the rubble in the room, and then clean it up with a spade. You'll need an empty bucket when using the spade. You can empty the buckets outside on the rubble pile.",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { id = "enterBurghPubBasement", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "leavePubBasement",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { id = "talkToAurel", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "fixRoof",
          when = {
            { box = { 3512, 3239, 3518, 3243, 2 } },
          },
        },
        { id = "climbShopLadder", when = {} },
      },
      trackerValue = 120,
    },
    {
      rules = {
        {
          id = "fixRoof",
          when = {
            { box = { 3512, 3239, 3518, 3243, 2 } },
          },
        },
        { id = "climbShopLadder", when = {} },
      },
      trackerValue = 130,
    },
    {
      rules = {
        {
          id = "fixRoof",
          when = {
            { box = { 3512, 3239, 3518, 3243, 2 } },
          },
        },
        { id = "climbShopLadder", when = {} },
      },
      trackerValue = 140,
    },
    {
      rules = {
        {
          id = "climbDownShopLadder",
          when = {
            { box = { 3512, 3239, 3518, 3243, 2 } },
          },
        },
        { id = "fixShopWall", when = {} },
      },
      trackerValue = 150,
    },
    { id = "talkToAurelForCrate", trackerValue = 160 },
    {
      rules = {
        {
          id = "talkToAurelWithCrate",
          when = {
            { eq = 938, varbit = "BURGH_CRATE_OVERSEER" },
          },
        },
        { id = "fillCrate", when = {} },
      },
      trackerValue = 165,
    },
    { id = "repairBooth", trackerValue = 170 },
    { id = "repairBankWall", trackerValue = 180 },
    { id = "talkToCornelius", trackerValue = 190 },
    { id = "talkToRazvanAfterRepairs", trackerValue = 200 },
    { id = "repairFurnace", trackerValue = 205 },
    {
      rules = {
        {
          id = "lightFurnace",
          when = {
            { eq = 2, varbit = "BURGH_FURNACE_FIX" },
          },
        },
        { id = "addCoalToFurnace", when = {} },
      },
      trackerValue = 210,
    },
    { id = "lightFurnace", trackerValue = 220 },
    {
      rules = {
        {
          id = "talkToWiskit",
          when = {
            {
              all = {
                { eq = 1, varbit = "GADDERANKS_BLOOD_TITHE_CHAT" },
                { eq = 1, varbit = "JUVE_BLOOD_TITHE_CHAT" },
              },
            },
          },
        },
        {
          id = "talkToJuvinate",
          when = {
            { eq = 1, varbit = "GADDERANKS_BLOOD_TITHE_CHAT" },
          },
        },
        { id = "talkToGadderanks", when = {} },
      },
      trackerValue = 230,
    },
    {
      rules = {
        {
          id = "talkToGadderanks",
          when = {
            {
              all = {
                { box = { 3512, 3239, 3518, 3243, 0 } },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "JUVINATE_DEATHS" },
              },
            },
          },
        },
        {
          id = "killGadderanksAndJuvinates",
          when = {
            {
              all = {
                { box = { 3512, 3239, 3518, 3243, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "talkToGadderanks", when = {} },
      },
      trackerValue = 240,
    },
    {
      rules = {
        {
          id = "talkToGadderanks",
          when = {
            {
              all = {
                { box = { 3512, 3239, 3518, 3243, 0 } },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "JUVINATE_DEATHS" },
              },
            },
          },
        },
        {
          id = "killGadderanksAndJuvinates",
          when = {
            {
              all = {
                { box = { 3512, 3239, 3518, 3243, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "talkToGadderanks", when = {} },
      },
      trackerValue = 250,
    },
    {
      rules = {
        {
          id = "talkToGadderanks",
          when = {
            {
              all = {
                { box = { 3512, 3239, 3518, 3243, 0 } },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "JUVINATE_DEATHS" },
              },
            },
          },
        },
        {
          id = "killGadderanksAndJuvinates",
          when = {
            {
              all = {
                { box = { 3512, 3239, 3518, 3243, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "talkToGadderanks", when = {} },
      },
      trackerValue = 260,
    },
    {
      rules = {
        {
          ["goto"] = "returnToHideout",
          when = {
            { gte = 3, varbit = "BLOOD_TITHE_VISIBLE" },
          },
        },
        { id = "talkToVeliafAfterFight", when = {} },
      },
      trackerValue = 280,
    },
    {
      id = "goTalkToPolmafi",
      rules = {
        {
          highlights = {
            { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_POLMAFI_FERDYGRIS" },
          },
          text = "",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        { ["goto"] = "goToHollowBase", when = {} },
      },
      text = "Talk to Polmafi in the Myreque Hideout.",
      trackerValue = 290,
    },
    {
      id = "travelWithIvan",
      rules = {
        {
          highlights = {
            { coords = { 2839, 4589, 0 }, kind = "npc", name = "BURGH_IVAN_TEMPLE_VAMPIRE_JUVE_1" },
          },
          requires = {
            {
              name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
            },
          },
          text = "Kill the juvenates.",
          when = {
            { box = { 2824, 4576, 2847, 4599, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2859, 4564, 0 }, kind = "npc", name = "BURGH_IVAN_TEMPLE_VAMPIRE_JUVE_2" },
          },
          requires = {
            {
              name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
            },
          },
          text = "Kill the juvenates.",
          when = {
            { box = { 2845, 4550, 2872, 4575, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_IVAN_STROM" },
          },
          requires = {
            {
              name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
            },
          },
          text = "",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        { ["goto"] = "goToHollowBase", when = {} },
      },
      text = "Talk to Ivan in the Myreque Hideout to temple trek with him. The long route has 4 level 50 Juvinates and the short route has 2 level 75 Juvinates. You can give him a steel med helm / chainbody / platelegs, and salmon to help him survive.",
      trackerValue = 300,
    },
    {
      id = "travelWithIvan",
      rules = {
        {
          highlights = {
            { coords = { 2839, 4589, 0 }, kind = "npc", name = "BURGH_IVAN_TEMPLE_VAMPIRE_JUVE_1" },
          },
          requires = {
            {
              name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
            },
          },
          text = "Kill the juvenates.",
          when = {
            { box = { 2824, 4576, 2847, 4599, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2859, 4564, 0 }, kind = "npc", name = "BURGH_IVAN_TEMPLE_VAMPIRE_JUVE_2" },
          },
          requires = {
            {
              name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
            },
          },
          text = "Kill the juvenates.",
          when = {
            { box = { 2845, 4550, 2872, 4575, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_IVAN_STROM" },
          },
          requires = {
            {
              name = "Silver weapon (including Silverlight + varieties), blessed axe or Efaritay's Aid to damage vampyres",
            },
          },
          text = "",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        { ["goto"] = "goToHollowBase", when = {} },
      },
      text = "Talk to Ivan in the Myreque Hideout to temple trek with him. The long route has 4 level 50 Juvinates and the short route has 2 level 75 Juvinates. You can give him a steel med helm / chainbody / platelegs, and salmon to help him survive.",
      trackerValue = 310,
    },
    {
      rules = {
        {
          id = "talkToDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goDownToDrezel", when = {} },
      },
      trackerValue = 315,
    },
    {
      rules = {
        {
          id = "talkToDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goDownToDrezel", when = {} },
      },
      trackerValue = 320,
    },
    {
      rules = {
        {
          id = "talkToDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goDownToDrezel", when = {} },
      },
      trackerValue = 330,
    },
    {
      rules = {
        {
          id = "talkToDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goDownToDrezel", when = {} },
      },
      trackerValue = 340,
    },
    {
      rules = {
        {
          id = "useKeyOnHole",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goDownToDrezel", when = {} },
      },
      trackerValue = 350,
    },
    {
      rules = {
        {
          id = "readBook",
          when = {
            { has = 7633 },
          },
        },
        {
          id = "searchBookcase",
          when = {
            { box = { 3351, 9899, 3362, 9905, 0 } },
          },
        },
        {
          id = "enterLibrary",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goDownToDrezel", when = {} },
      },
      trackerValue = 360,
    },
    {
      rules = {
        {
          id = "readBook",
          when = {
            { has = 7633 },
          },
        },
        {
          id = "searchBookcase",
          when = {
            { box = { 3351, 9899, 3362, 9905, 0 } },
          },
        },
        {
          id = "enterLibrary",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goDownToDrezel", when = {} },
      },
      trackerValue = 370,
    },
    {
      rules = {
        {
          ["goto"] = "goBlessRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "enchantRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "makeRod",
          when = {
            { has = 7649 },
          },
        },
        {
          id = "useClayOnCoffin",
          when = {
            { box = { 3490, 9858, 3517, 9882, 0 } },
          },
        },
        {
          id = "enterCoffinRoom",
          when = {
            {
              all = {
                { box = { 3450, 9792, 3504, 9847, 0 } },
                { eq = 1, varbit = "IVANDIS_TOMB_BOARDS" },
              },
            },
          },
        },
        {
          id = "useHammerOnBoards",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        { ["goto"] = "goIntoCavesAgain", when = {} },
      },
      trackerValue = 375,
    },
    {
      rules = {
        {
          ["goto"] = "goBlessRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "enchantRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "makeRod",
          when = {
            { has = 7649 },
          },
        },
        {
          id = "useClayOnCoffin",
          when = {
            { box = { 3490, 9858, 3517, 9882, 0 } },
          },
        },
        {
          id = "enterCoffinRoom",
          when = {
            {
              all = {
                { box = { 3450, 9792, 3504, 9847, 0 } },
                { eq = 1, varbit = "IVANDIS_TOMB_BOARDS" },
              },
            },
          },
        },
        {
          id = "useHammerOnBoards",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        { ["goto"] = "goIntoCavesAgain", when = {} },
      },
      trackerValue = 380,
    },
    {
      rules = {
        {
          ["goto"] = "goBlessRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "enchantRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "makeRod",
          when = {
            { has = 7649 },
          },
        },
        {
          id = "useClayOnCoffin",
          when = {
            { box = { 3490, 9858, 3517, 9882, 0 } },
          },
        },
        {
          id = "enterCoffinRoom",
          when = {
            {
              all = {
                { box = { 3450, 9792, 3504, 9847, 0 } },
                { eq = 1, varbit = "IVANDIS_TOMB_BOARDS" },
              },
            },
          },
        },
        {
          id = "useHammerOnBoards",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        { ["goto"] = "goIntoCavesAgain", when = {} },
      },
      trackerValue = 390,
    },
    {
      rules = {
        {
          ["goto"] = "goBlessRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "enchantRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "makeRod",
          when = {
            { has = 7649 },
          },
        },
        {
          id = "useClayOnCoffin",
          when = {
            { box = { 3490, 9858, 3517, 9882, 0 } },
          },
        },
        {
          id = "enterCoffinRoom",
          when = {
            {
              all = {
                { box = { 3450, 9792, 3504, 9847, 0 } },
                { eq = 1, varbit = "IVANDIS_TOMB_BOARDS" },
              },
            },
          },
        },
        {
          id = "useHammerOnBoards",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        { ["goto"] = "goIntoCavesAgain", when = {} },
      },
      trackerValue = 400,
    },
    {
      rules = {
        {
          ["goto"] = "goBlessRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "enchantRod",
          when = {
            { has = 7637 },
          },
        },
        {
          id = "makeRod",
          when = {
            { has = 7649 },
          },
        },
        {
          id = "useClayOnCoffin",
          when = {
            { box = { 3490, 9858, 3517, 9882, 0 } },
          },
        },
        {
          id = "enterCoffinRoom",
          when = {
            {
              all = {
                { box = { 3450, 9792, 3504, 9847, 0 } },
                { eq = 1, varbit = "IVANDIS_TOMB_BOARDS" },
              },
            },
          },
        },
        {
          id = "useHammerOnBoards",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        { ["goto"] = "goIntoCavesAgain", when = {} },
      },
      trackerValue = 410,
    },
    {
      id = "finishQuest",
      rules = {
        {
          highlights = {
            { coords = { 3494, 9628, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { id = "enterBurghPubBasement", when = {} },
      },
      text = "Bring the rod to Veliaf in the Burgh de Rott pub's basement to finish the quest.",
      trackerValue = 420,
    },
  },
  spec = "1.0",
}
