return {
  id = "the_knight_s_sword",
  title = "The Knight's Sword",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SQUIRE" },
  requirements = {
    skills = {
      { boostable = true, level = 10, skill = "Mining" },
    },
  },
  itemsRequired = {
    { id = "REDBERRY_PIE", name = "Redberry pie" },
    { id = "IRON_BAR", name = "Iron bar", quantity = 2 },
    { id = "PICKAXES", name = "Any pickaxe" },
  },
  recommended = {
    items = {
      { id = "POH_TABLET_VARROCKTELEPORT", name = "A teleport to Varrock" },
      { id = "POH_TABLET_FALADORTELEPORT", name = "Teleports to Falador", quantity = 3 },
      {
        id = "NZONE_TELETAB_RIMMINGTON",
        name = "A teleport near Mudskipper Point, such as POH teleport or Fairy Ring to AIQ",
        quantity = 2,
      },
    },
  },
  enemies = {
    { name = "Able to survive attacks from Ice Warriors (level 57) and Ice Giants (level 53)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "12725 Smithing XP", "The ability to smelt Blurite ore.", "The ability to smith Blurite bars." },
  },
  sections = {
    { steps = { "topStep", "talkToReldo" }, name = "Starting off" },
    {
      requirements = {
        { id = "REDBERRY_PIE", name = "Redberry pie" },
      },
      steps = { "talkToThurgo", "talkToThurgoAgain" },
      name = "Finding an Imcando",
    },
    {
      steps = { "talkToSquire2", "goUpCastle1", "goUpCastle2", "searchCupboard" },
      name = "Find the portrait",
    },
    {
      requirements = {
        { id = "PICKAXES", name = "Any pickaxe" },
        { id = "IRON_BAR", name = "Iron bar", quantity = 2 },
      },
      -- the portrait hand-in is the last stop near a bank before the mining trip
      steps = { "givePortraitToThurgo", "enterDungeon", "mineBlurite", "bringThurgoOre" },
      name = "Making the sword",
    },
    { steps = { "finishQuest" }, name = "Return the sword" },
  },
  stepDefs = {
    bringThurgoOre = {
      id = "bringThurgoOre",
      dialog = { "Something else.", "Can you make that replacement sword now?" },
      highlights = {
        { coords = { 3000, 3145, 0 }, kind = "npc", name = "THURGO" },
      },
      requires = {
        { id = "BLURITE_ORE", name = "Blurite ore" },
        { id = "IRON_BAR", name = "Iron bar", quantity = 2 },
      },
      text = "Return to Thurgo with a blurite ore and two iron bars.",
    },
    enterDungeon = {
      id = "enterDungeon",
      highlights = {
        { coords = { 3008, 3150, 0 }, kind = "object", name = "FAI_TRAPDOOR" },
      },
      requires = {
        { id = "PICKAXES", name = "Any pickaxe" },
        { id = "IRON_BAR", name = "Iron bar", quantity = 2 },
      },
      text = "Go down the ladder south of Port Sarim. Be prepared for ice giants and ice warriors to attack you.",
    },
    finishQuest = {
      id = "finishQuest",
      dialog = { "Chat" },
      highlights = {
        { coords = { 2978, 3341, 0 }, kind = "npc", name = "SQUIRE" },
      },
      requires = {
        { id = "FALADIAN_SWORD", name = "Blurite sword" },
      },
      text = "Return to the Squire with the sword to finish the quest.",
    },
    givePortraitToThurgo = {
      id = "givePortraitToThurgo",
      dialog = { "Something else.", "About that sword..." },
      highlights = {
        { coords = { 3000, 3145, 0 }, kind = "npc", name = "THURGO" },
      },
      requires = {
        { id = "PICKAXES", name = "Any pickaxe" },
        { id = "IRON_BAR", name = "Iron bar", quantity = 2 },
        { id = "KNIGHTS_PORTRAIT", name = "Portrait" },
      },
      text = "Bring Thurgo the portrait.",
    },
    goUpCastle1 = {
      id = "goUpCastle1",
      highlights = {
        { coords = { 2994, 3341, 0 }, kind = "object", name = "FAI_FALADOR_CASTLE_LADDER_UP" },
      },
      text = "Climb up the east ladder in Falador Castle.",
    },
    goUpCastle2 = {
      id = "goUpCastle2",
      highlights = {
        { coords = { 2984, 3337, 1 }, kind = "object", name = "FAI_FALADOR_CASTLE_STAIRS" },
      },
      text = "Go up the staircase west of the ladder on the 1st floor.",
    },
    mineBlurite = {
      id = "mineBlurite",
      highlights = {
        { coords = { 3050, 9565, 0 }, kind = "object", name = "MINING_ROCK_BLURITE_LARGE" },
        { kind = "object", name = "MINING_ROCK_BLURITE_SMALL_01" },
        { kind = "object", name = "MINING_ROCK_BLURITE_SMALL_02" },
      },
      requires = {
        { id = "PICKAXES", name = "Any pickaxe" },
      },
      text = "Mine a blurite ore in the eastern cavern.",
    },
    searchCupboard = {
      id = "searchCupboard",
      highlights = {
        { coords = { 2984, 3336, 2 }, kind = "object", name = "VYVINCUPBOARDOPEN" },
        { kind = "object", name = "VYVINCUPBOARDSHUT" },
      },
      text = "Search the cupboard in the room south of the staircase. You'll need Sir Vyvin to be in the other room.",
    },
    talkToReldo = {
      id = "talkToReldo",
      dialog = { "What do you know about the Imcando dwarves?" },
      highlights = {
        { coords = { 3211, 3494, 0 }, kind = "npc", name = "RELDO_NORMAL" },
      },
      text = "Talk to Reldo in Varrock Castle's library.",
    },
    talkToSquire2 = {
      id = "talkToSquire2",
      dialog = { "Chat" },
      highlights = {
        { coords = { 2978, 3341, 0 }, kind = "npc", name = "SQUIRE" },
      },
      text = "Talk to the Squire in Falador Castle's courtyard.",
    },
    talkToThurgo = {
      id = "talkToThurgo",
      dialog = { "Something else.", "Would you like some redberry pie?" },
      highlights = {
        { coords = { 3000, 3145, 0 }, kind = "npc", name = "THURGO" },
      },
      requires = {
        { id = "REDBERRY_PIE", name = "Redberry pie" },
      },
      text = "Talk to Thurgo south of Port Sarim and give him a redberry pie.",
    },
    talkToThurgoAgain = {
      id = "talkToThurgoAgain",
      dialog = { "Something else.", "Can you make a special sword for me?" },
      highlights = {
        { coords = { 3000, 3145, 0 }, kind = "npc", name = "THURGO" },
      },
      text = "Talk to Thurgo again.",
    },
    topStep = {
      id = "topStep",
      dialog = {
        "Chat",
        "And how is life as a squire?",
        "I can make a new sword if you like...",
        "So would these dwarves make another one?",
        -- this option skips the Reldo trip (tracker 1) and goes straight to Thurgo
        "I'll help, I know an Imcando dwarf!",
        "Yes.",
      },
      highlights = {
        { coords = { 2978, 3341, 0 }, kind = "npc", name = "SQUIRE" },
      },
      text = "Talk to the Squire in Falador Castle's courtyard.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToReldo", trackerValue = 1 },
    { id = "talkToThurgo", trackerValue = 2 },
    { id = "talkToThurgoAgain", trackerValue = 3 },
    { id = "talkToSquire2", trackerValue = 4 },
    {
      rules = {
        {
          id = "givePortraitToThurgo",
          when = {
            { has = "KNIGHTS_PORTRAIT" },
          },
        },
        {
          id = "searchCupboard",
          when = {
            { box = { 2980, 3331, 2986, 3346, 2 } },
          },
        },
        {
          id = "goUpCastle2",
          when = {
            { box = { 2954, 3328, 2997, 3353, 1 } },
          },
        },
        { id = "goUpCastle1", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            { has = "FALADIAN_SWORD" },
          },
        },
        {
          id = "bringThurgoOre",
          when = {
            { has = "BLURITE_ORE" },
          },
        },
        {
          id = "mineBlurite",
          when = {
            { box = { 2979, 9538, 3069, 9602, 0 } },
          },
        },
        { id = "enterDungeon", when = {} },
      },
      trackerValue = 6,
    },
  },
  spec = "1.0",
}
