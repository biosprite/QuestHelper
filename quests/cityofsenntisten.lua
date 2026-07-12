return {
  id = "cityofsenntisten",
  title = "City of Senntisten",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Archaeology", level = 74, text = "74 Archaeology" },
      { skill = "Magic", level = 74, text = "74 Magic" },
      { skill = "Slayer", level = 75, text = "75 Slayer" }
    },
    quests = {
      { title = "Battle of the Monolith" },
      { title = "Azzanadra's Quest" },
      { title = "The Vault of Shadows" },
      { title = "Raksha, The Shadow Colossus" },
      { title = "Desperate Creatures" },
      { title = "Desperate Measures" },
      { title = "Desperate Times" }
    },
    other = {
      { text = "Ability to see the Shadow Realm inside Kharid-et" },
      { text = "Complete the base camp tutorial on Anachronia" }
    }
  },
  itemsRequired = {
    { id = 1615, name = "A cut dragonstone" },
    { name = "Combat gear" },
    { id = 4162, name = "A rock hammer (can be obtained during the quest, tool belt works)" },
    { name = "Ways to heal yourself (such as food and enhanced Excalibur)" }
  },
  recommended = {
    items = {
      { name = "Archaeology journal to teleport to the Archaeology Guild" },
      { id = 29742, name = "Invitation box or Skeletal horror Teleport to teleport to Paterdomus" },
      { name = "Signs of the porter or a grace of the elves for banking Archaeology materials" },
      { name = "Powerburst of acceleration to reset Surge and Bladed Dive abilities" },
      { name = "The Heart teleport to teleport quickly to the Heart of Gielinor" },
      { name = "Falador teleport to teleport to Falador castle." }
    }
  },
  enemies = {
    { name = "4 gargoyle sentinels (level 127)" },
    { name = "Blood Warden (level 114)" }
  },
  rewards = {
    other = { "50,000 Archaeology XP", "50,000 Slayer XP", "50,000 Magic XP", "50,000 XP combat lamp", "Unlock four new ancient magic spells, plus the knowledge to restore the pontifex shadow ring" }
  },
  steps = {
    {
      id = "s1198",
      dialog = { "Accept Quest", "Yes" },
      highlights = {
        { id = 29761, coords = { 3372, 2877, 0 }, kind = "npc", name = "Ariane" }
      },
      text = "Talk to Ariane at the entrance to the Heart of Gielinor and enter the Elder Halls. (Chat OK-1)",
      trackerValue = 0
    },
    {
      id = "s1199",
      dialog = { "Could we destroy them?", "Could we drain them?", "Could we hide them?", "Could we fight the elder gods?", "Could we move them?", "I'm stumped." },
      info = { "Go through all chat options about what to do with the eggs." },
      text = "Talk to Charos. (Chat 1-2-3-4-5-4)",
      trackerValue = 1
    },
    {
      id = "s1200",
      dialog = { "Any option" },
      text = "Talk to Azzanadra, after which a cutscene will play. (Chat ~)",
      trackerValue = 2
    },
    {
      id = "s1201",
      dialog = { "Any option" },
      text = "Talk to Charos and Ariane. (Chat ~)",
      trackerValue = 3
    },
    {
      id = "s1202",
      dialog = { "Any option" },
      highlights = {
        { id = 27815, coords = { 3332, 3378, 1 }, kind = "npc", name = "Dr Nabanik" }
      },
      text = "Go to the Archaeology Guild, upstairs onto the balcony. Talk to Dr Nabanik. (Chat ~)",
      trackerValue = 4
    },
    {
      id = "s1203",
      highlights = {
        { coords = { 2986, 3272, 0 }, kind = "tile" },
        { coords = { 2987, 3272, 0 }, kind = "tile" }
      },
      text = "Teleport to Port Sarim lodestone (lodestone: Port Sarim) and go north to the pillar to teleport up to Armadyl's Tower.",
      trackerValue = 5
    },
    { id = "s1204", text = "Climb up the stairs and talk to Armadyl.", trackerValue = 6 },
    {
      id = "s1205",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2900, 3570, 0 }, kind = "tile" },
        { coords = { 2901, 3570, 0 }, kind = "tile" }
      },
      text = "Go to Burthorpe Castle (lodestone: Burthorpe) and climb up the stone staircase. (Chat 1)",
      trackerValue = 7
    },
    {
      id = "s1206",
      highlights = {
        { id = 32246, coords = { 2897, 3566, 1 }, kind = "npc", name = "Icthlarin" }
      },
      text = "Talk to Icthlarin at the southeast of the table.",
      trackerValue = 8
    },
    {
      id = "s1207",
      highlights = {
        { id = 29864, coords = { 2891, 3567, 1 }, kind = "npc", name = "Seren" }
      },
      text = "Talk to Seren at the west of the table.",
      trackerValue = 9
    },
    {
      id = "s1208",
      dialog = { "Yes." },
      highlights = {
        { id = 30729, coords = { 2895, 3564, 1 }, kind = "npc", name = "Moia" }
      },
      text = "Talk to Moia at the south of the table. (Chat 1)",
      trackerValue = 10
    },
    {
      id = "s1209",
      dialog = { "Er, help?" },
      text = "Talk to Zamorak. (Chat 2)",
      trackerValue = 11
    },
    {
      id = "s1210",
      dialog = { "City of Senntisten" },
      highlights = {
        { id = 29313, coords = { 2980, 3341, 2 }, kind = "npc", name = "Saradomin" }
      },
      text = "Go to the throne room on the 3rd floor^([US]) (east side) of the White Knights' Castle and talk to Saradomin. (Chat 1)",
      trackerValue = 12
    },
    {
      id = "s1211",
      highlights = {
        { id = 27815, coords = { 3332, 3378, 1 }, kind = "npc", name = "Dr Nabanik" }
      },
      text = "Return to Dr Nabanik on the balcony of the main building at the Archaeology Guild.",
      trackerValue = 13
    },
    {
      id = "s1212",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3332, 3451, 0 }, kind = "tile" },
        { coords = { 3332, 3452, 0 }, kind = "tile" },
        { coords = { 3332, 3453, 0 }, kind = "tile" },
        { coords = { 3332, 3454, 0 }, kind = "tile" },
        { coords = { 3332, 3455, 0 }, kind = "tile" },
        { coords = { 3333, 3455, 0 }, kind = "tile" },
        { coords = { 3333, 3454, 0 }, kind = "tile" },
        { coords = { 3333, 3453, 0 }, kind = "tile" },
        { coords = { 3333, 3452, 0 }, kind = "tile" },
        { coords = { 3334, 3453, 0 }, kind = "tile" },
        { coords = { 3334, 3454, 0 }, kind = "tile" },
        { coords = { 3334, 3455, 0 }, kind = "tile" },
        { coords = { 3331, 3455, 0 }, kind = "tile" },
        { coords = { 3331, 3454, 0 }, kind = "tile" },
        { coords = { 3331, 3453, 0 }, kind = "tile" },
        { coords = { 3331, 3452, 0 }, kind = "tile" },
        { coords = { 3331, 3451, 0 }, kind = "tile" },
        { coords = { 3335, 3454, 0 }, kind = "tile" }
      },
      info = { "See the map at this step to reference to for items, statues and other needs." },
      text = "Enter the City of Senntisten through the ancient door to the north of the Archaeology Guild. (Chat 1)",
      trackerValue = 14
    },
    {
      id = "s1213",
      info = { "Porters work." },
      text = "Excavate the forum entrance.",
      trackerValue = 15
    },
    {
      id = "s1214",
      text = "Interact with the empty pedestal to obtain Pontifex Maximus figurine (damaged).",
      trackerValue = 16
    },
    { id = "s1215", dialog = { "Yes." }, text = "Exit via the pulley. (Chat 1)", trackerValue = 17 },
    {
      id = "s1216",
      highlights = {
        { id = 22440, coords = { 3329, 3456, 0 }, kind = "npc", name = "Intern Jimmy" }
      },
      text = "Talk to Intern Jimmy at the entrance to get materials.",
      trackerValue = 18
    },
    {
      id = "s1217",
      highlights = {
        { coords = { 3354, 3393, 0 }, kind = "tile" },
        { coords = { 3355, 3393, 0 }, kind = "tile" }
      },
      info = { "The one south by the guild is closest." },
      text = "Restore the Pontifex Maximus figurine at an archaeologist's workbench.",
      trackerValue = 19
    },
    {
      id = "s1218",
      text = "Return to Azzanadra, and interact with the pedestal to place the artefact upon it.",
      trackerValue = 20
    },
    {
      id = "s1219",
      dialog = { "No, let's bring in the eggs." },
      info = { "You may go directly to the cathedral and wait for him.", "Alternatively, you can turn off run and click on him once, following him all the way to the cathedral." },
      text = "Follow Azzanadra to the cathedral, and speak with him. (Chat 5)",
      trackerValue = 21
    },
    {
      id = "s1220",
      text = "Search the bookcases, chests, crates, and pews in the cathedral, including the upstairs balconies, for a light globe (see attached map).",
      trackerValue = 22
    },
    { id = "s1221", text = "Talk to Azzanadra.", trackerValue = 23 },
    { id = "s1222", text = "Pass through the western cathedral door.", trackerValue = 24 },
    {
      id = "s1223",
      info = {
        "Within the city, put light globes on the light pedestals to illuminate the immediate area.",
        "When outside of an illuminated area, you will receive stacks of Shadows of the Empire debuff.",
        "The more stacks you have, the more damage you are dealt.",
        "Standing in an illuminated area will remove stacks of the debuff.",
        "This includes stepping into houses with lights. the ward only dims the light from the globes.",
        "Light globes will persist when teleporting out and additional light globes are spread through the west district of the city.",
        "You don't need to obtain all light globes to complete the quest, so it may be more beneficial to juggle them as you explore new areas."
      },
      text = "See the map for ward and objective locations.",
      trackerValue = 25
    },
    {
      id = "s1224",
      dialog = { "Yes." },
      text = "Blood ward: Head to the blood bank (north-western building in southern section).",
      trackerValue = 26
    },
    {
      id = "s1225",
      text = "Inspect the blood bottle by the interior door leading to the blood ward.",
      trackerValue = 27
    },
    { id = "s1226", text = "Search the old desk.", trackerValue = 28 },
    {
      id = "s1227",
      text = "Search the pile of books on the table near the entrance.",
      trackerValue = 29
    },
    {
      id = "s1228",
      info = { "The correct house is marked with Bloodied Note on the map.", "It therefore has a red dot inside." },
      text = "Head north to the marketplace and enter the southern house south of the colosseum gateway.",
      trackerValue = 30
    },
    {
      id = "s1229",
      text = "Search the ransacked desk near the chimney for the Blood Bank Ledger.",
      trackerValue = 31
    },
    {
      id = "s1230",
      info = {
        "Bottle of blood (human)",
        "Bottle of blood (unicorn)",
        "Bottle of blood (dragon)",
        "Bottle of blood (aviansie)",
        "Be prepared for a dangerous boss fight immediately after finishing the puzzle.",
        "The Blood Warden will heal from any damage-over-time abilities.",
        "Additionally, its special attack will cause it to heal over time."
      },
      text = "Return to the blood bank and search the shelves for bottles of blood:",
      trackerValue = 32
    },
    {
      id = "s1231",
      info = { "2/8 human blood", "*3/8* unicorn blood", "1/8 dragon blood", "*2/8* aviansie blood" },
      text = "Inspect the blood bottle to start the puzzle, and add blood:",
      trackerValue = 33
    },
    { id = "s1232", text = "Kill the Blood Warden.", trackerValue = 34 },
    { id = "s1233", text = "Take the ward from the pedestal.", trackerValue = 35 },
    { id = "s1234", text = "Activate the blood bottle near the door to exit.", trackerValue = 36 },
    { id = "s1235", text = "Talk to Azzanadra with the ward. (Chat 1)", trackerValue = 37 },
    {
      id = "s1236",
      dialog = { "Yes." },
      text = "Ice ward: Go down two flights of stairs from the cathedral to the west, then enter to the house immediately to the south.",
      trackerValue = 38
    },
    { id = "s1237", text = "Take the ice ward from the pedestal.", trackerValue = 39 },
    {
      id = "s1238",
      text = "Go back to the cathedral and talk to Azzanadra with the ward. (Chat 1)",
      trackerValue = 40
    },
    {
      id = "s1239",
      dialog = { "Yes", "Yes." },
      info = { "Ensure you have enough healing ability with you as you will take a lot of damage while returning the shadow ward. Each open house is to lower said stacks of damage." },
      text = "Shadow ward: Go to the northern-most building, where the ward is located, and head upstairs.",
      trackerValue = 41
    },
    {
      id = "s1240",
      text = "Take the journal on the desk to get the Inquisition Profiles.",
      trackerValue = 42
    },
    {
      id = "s1241",
      text = "Read the Inquisition Profiles and complete the dialogue.",
      trackerValue = 43
    },
    {
      id = "s1242",
      info = { "Start from the bottom and work your way up or zoom in for ease.", "The drawers denoted by dark cells need to be opened, forming the shape of a capital letter I." },
      text = "Open the marked drawers as on image.",
      trackerValue = 44
    },
    {
      id = "s1243",
      text = "Head downstairs and take the ward from the pedestal.",
      trackerValue = 45
    },
    {
      id = "s1244",
      info = { "Using a powerburst of acceleration will make this easier." },
      text = "Return to Azzanadra as fast as possible. Talk to Azzanadra with the ward. (Chat 1)",
      trackerValue = 46
    },
    {
      id = "s1245",
      dialog = { "Yes." },
      text = "Smoke ward: Enter the large building directly south of the ice ward on the map. As you approach an animation with gargoyle sentinels should play.",
      trackerValue = 47
    },
    {
      id = "s1246",
      text = "Find and smash the stones to reveal the gargoyles sentinels. Smash them manually to complete the final blow, or automatically if relevant perk is available.",
      trackerValue = 48
    },
    { id = "s1247", text = "Directly outside the building with the ward. (1/4)", trackerValue = 49 },
    {
      id = "s1248",
      text = "Further west and south of the first, in a clearing in front of a house door. (2/4)",
      trackerValue = 50
    },
    {
      id = "s1249",
      text = "To the north in the market, the square containing the market stalls. (3/4)",
      trackerValue = 51
    },
    {
      id = "s22820",
      text = "West of the market, slightly south of the colosseum gateway. (4/4)",
      trackerValue = 52
    },
    {
      id = "s22821",
      text = "Return to the first building and take the ward from the pedestal.",
      trackerValue = 53
    },
    { id = "s22822", text = "Talk to Azzanadra with the ward. (Chat 1)", trackerValue = 54 },
    { id = "s22823", text = "Talk to Azzanadra and complete the dialogue.", trackerValue = 55 },
    { id = "s22824", text = "Quest complete!", trackerValue = 56 }
  },
  spec = "1.0"
}
