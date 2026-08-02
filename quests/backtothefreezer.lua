return {
  id = "backtothefreezer",
  title = "Back to the Freezer",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Divination", level = 50, text = "50 Divination" },
      { skill = "Runecrafting", level = 45, text = "45 Runecrafting" },
      { skill = "Slayer", level = 37, text = "37 Slayer" },
    },
    quests = {
      { title = "Some Like It Cold" },
      { title = "Hunt for Red Raktuber" },
      { title = "Cold War" },
      { title = "Sea Slug" },
      { title = "Ernest the Chicken" },
    },
  },
  itemsRequired = {
    { name = "Combat equipment" },
    { id = 10595, name = "Clockwork suit (given to you if you don't have it)" },
    { id = 7159, name = "Insulated boots" },
    { id = 6696, name = "Ice cooler (Needed as an item, Ice shaker will not work)" },
    { id = 29314, name = "50 Flickering energy" },
    { id = 29315, name = "50 Bright energy" },
    { id = 29317, name = "50 Sparkling energy" },
    { id = 29318, name = "50 Gleaming energy" },
    { name = "8-12 free backpack spaces" },
  },
  recommended = {
    items = {
      { name = "Protection against desert heat" },
      { name = "Food" },
      {
        name = "Pollnivneach teleportation methods (e.g. Chipped Teleport to house tablets, Ring of slaying teleport to Sumona, or a Pollnivneach Teleport scroll), or the Bandit Camp lodestone unlocked",
      },
      {
        id = 772,
        name = "Ardougne easy achievements for quick teleports to Chuck using the Kandarin monastery Teleport spell, or Clocktower Teleport scrolls, or Dramen staff or Lunar staff for access to the fairy ring code DJP",
      },
      { name = "A charged Enchanted lyre, for immediate access to the market in Rellekka" },
    },
  },
  enemies = {
    { name = "10 Killerwatt (level 61)" },
  },
  rewards = {
    other = { "25,000 Divination XP", "25,000 Runecrafting XP", "15,000 Slayer XP", "15,000 Agility XP", "10,000 Invention XP" },
  },
  steps = {
    {
      id = "s443",
      dialog = { "Back to the Freezer Quest", "[Accept Quest]" },
      highlights = {
        { id = 12188, coords = { 2613, 3260, 0 }, kind = "npc", name = "Chuck" },
      },
      info = { "Note down the blue text.", "Alternatively, the passphrase may also be found in your quest journal." },
      text = "Talk to Chuck in the Ardougne Zoo (lodestone: Ardougne) (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s444",
      highlights = {
        { id = 18122, coords = { 2645, 3686, 0 }, kind = "npc", name = "Skot" },
        { id = 18124, coords = { 2646, 3687, 0 }, kind = "npc", name = "Mundsen" },
      },
      info = { "When prompted, tell them the passphrase from Chuck.", "After telling the passphrase, finish the dialogue and cutscene." },
      text = "In the Rellekka (lodestone: Fremennik Province) marketplace, talk to Skot or Mundsen.",
      trackerValue = 1,
    },
    {
      id = "s445",
      dialog = { "Ask about the penguins." },
      highlights = {
        { id = 24068, coords = { 3317, 2939, 0 }, kind = "npc", name = "Dundee" },
      },
      info = { "Equip the crocspeak amulet." },
      text = "South-west of Pollnivneach, talk to Dundee, who will give you a crocspeak amulet. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s446",
      dialog = { "Bye" },
      highlights = {
        { id = 24069, coords = { 3314, 2939, 0 }, kind = "npc", name = "Croc" },
      },
      text = "Equip the crocspeak amulet and talk to Croc west of Dundee. (Chat 4)",
      trackerValue = 3,
    },
    {
      id = "s447",
      highlights = {
        { coords = { 3284, 2919, 0 }, kind = "tile" },
      },
      text = "South-west, investigate the T.A.R.D.I.S.",
      trackerValue = 4,
    },
    {
      id = "s448",
      dialog = { "Back to the Freezer Quest" },
      highlights = {
        { id = 12188, coords = { 2613, 3260, 0 }, kind = "npc", name = "Chuck" },
      },
      info = { "Note down the agent's favourite food Chuck tells you.", "Favourite food can also be found in your quest journal." },
      text = "Return to Chuck in Ardougne (lodestone: Ardougne). (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s449",
      highlights = {
        { coords = { 3284, 2919, 0 }, kind = "tile" },
      },
      info = {
        "Unequip any item in your cape and weapon slot.",
        "With your clockwork suit in your backpack talk to any named penguin and you will automatically equip your clockwork suit.",
        "If you don't have a clockwork suit with you return to the zoo and speak with Chuck. Chuck will give you a clockwork suit.",
      },
      text = "Return to the T.A.R.D.I.S.",
      trackerValue = 6,
    },
    {
      id = "s450",
      dialog = { "Remind me what happened.", "What happened to you at the party?" },
      highlights = {
        { id = 24070, coords = { 3286, 2916, 0 }, kind = "npc", name = "Emperor Wing" },
      },
      text = "Talk to Emperor Wing (Chat 1-2)",
      trackerValue = 7,
    },
    {
      id = "s451",
      dialog = { "What happened to you at the party?" },
      highlights = {
        { id = 24072, coords = { 3289, 2921, 0 }, kind = "npc", name = "Elon" },
      },
      text = "Talk to Elon (Chat 2)",
      trackerValue = 8,
    },
    {
      id = "s452",
      dialog = { "What happened to you at the party?" },
      highlights = {
        { id = 24073, coords = { 3285, 2916, 0 }, kind = "npc", name = "Hugh" },
      },
      text = "Talk to Hugh (Chat 2)",
      trackerValue = 9,
    },
    {
      id = "s453",
      dialog = { "What happened to you at the party?", "Are you a spy?" },
      highlights = {
        { id = 24071, coords = { 3284, 2914, 0 }, kind = "npc", name = "Gordon" },
      },
      info = { "Gordon will give you a G.P.S. If he does not, simply talk to him again." },
      text = "Talk to Gordon (Chat 2-3)",
      trackerValue = 10,
    },
    {
      id = "s454",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2708, 3733, 0 }, kind = "tile" },
      },
      text = "Head to the pier north of Fremennik Province lodestone (lodestone: Fremennik Province) and north-east of Rellekka, travel to the Iceberg via the smaller boat. (Chat 1)",
      trackerValue = 11,
    },
    {
      id = "s455",
      highlights = {
        { coords = { 2652, 4002, 0 }, kind = "tile" },
      },
      text = "Locate with the G.P.S., follow the directions until you find the Mysterious Hatch.",
      trackerValue = 12,
    },
    {
      id = "s456",
      highlights = {
        { id = 17617, coords = { 2670, 4004, 0 }, kind = "npc", name = "Jim" },
      },
      text = "To the north-east, *right-click* Jim the polar bear and choose Tuxedo-Time.",
      trackerValue = 13,
    },
    {
      id = "s457",
      highlights = {
        { coords = { 2652, 4002, 0 }, kind = "tile" },
      },
      text = "Enter the hatch and type in the CHIP and FIN code 1234 to enter.",
      trackerValue = 14,
    },
    {
      id = "s458",
      highlights = {
        { coords = { 4983, 124, 0 }, kind = "tile" },
      },
      info = {
        "Exit the room and then head south to end of the hall.",
        "Head west and go to the first hall to north.",
        "Enter the large door leading to the large room in the centre of the bunker.",
        "Enter the locker room to your west.",
      },
      text = "Search the interactable cupboard in the north-east room for a hat.",
      trackerValue = 15,
    },
    {
      id = "s459",
      highlights = {
        { coords = { 4947, 93, 0 }, kind = "tile" },
      },
      info = { "Exit the large door to go back to the main hall" },
      text = "Exit room head south, go through the big doors in the middle. First room on the left rummage in Gordon's locker on the west side for the de-lore-ing device parts list and de-lore-ing device (incomplete).",
      trackerValue = 16,
    },
    {
      id = "s460",
      highlights = {
        { coords = { 4941, 77, 0 }, kind = "tile" },
        { coords = { 4944, 74, 0 }, kind = "tile" },
        { coords = { 4948, 74, 0 }, kind = "tile" },
        { coords = { 4951, 74, 0 }, kind = "tile" },
        { coords = { 4951, 69, 0 }, kind = "tile" },
      },
      text = "Exit the large door to go back to the main hall Enter the southwest room full of crates and search or look in them until you find both a hammer and flax.",
      trackerValue = 17,
    },
    {
      id = "s461",
      highlights = {
        { coords = { 4936, 113, 0 }, kind = "tile" },
        { coords = { 4937, 113, 0 }, kind = "tile" },
        { coords = { 4938, 113, 0 }, kind = "tile" },
      },
      text = "In the north-western room, peruse the ice shelf (looks like a normal shelf) for The Penguin Book of Gielinor.",
      trackerValue = 18,
    },
    {
      id = "s462",
      highlights = {
        { coords = { 4938, 117, 0 }, kind = "tile" },
      },
      info = {
        "Use the hammer on the ice cubes to create the flax cap-ice-i-tor.",
        "Use the flax cap-ice-i-tor on the de-lore-ing device (incomplete) for the de-lore-ing device.",
        "Operate the de-lore-ing device. Images at this step are from the (past) bunker.",
      },
      text = "Behind you, get ice from the Ice Maker to take ice cubes.",
      trackerValue = 19,
    },
    {
      id = "s463",
      text = "Use the hammer on the ice cubes to create the flax cap-ice-i-tor.",
      trackerValue = 20,
    },
    {
      id = "s464",
      text = "Use the flax cap-ice-i-tor on the de-lore-ing device (incomplete) for the de-lore-ing device.",
      trackerValue = 21,
    },
    { id = "s465", text = "Operate the de-lore-ing device.", trackerValue = 22 },
    {
      id = "s466",
      highlights = {
        { coords = { 4961, 229, 0 }, kind = "tile" },
      },
      text = "Take the monkey wrench (north & slightly east), use it on the de-lore-ing device then operate the device again.",
      trackerValue = 23,
    },
    {
      id = "s467",
      highlights = {
        { coords = { 4965, 303, 0 }, kind = "tile" },
        { coords = { 4966, 303, 0 }, kind = "tile" },
      },
      info = { "Pick cabbage, use it on the device, operate the device again." },
      text = "Take the penguin bongos and cowbells in the north-west corner, use either on the device, operate the device again.",
      trackerValue = 24,
    },
    {
      id = "s468",
      text = "Pick a cabbage, use it on the device, operate the device again.",
      trackerValue = 25,
    },
    {
      id = "s469",
      highlights = {
        { coords = { 4967, 277, 0 }, kind = "tile" },
      },
      text = "Speak to the man with a dragon pickaxe, use worthless old boots on the device, operate the device one last time.",
      trackerValue = 26,
    },
    {
      id = "s470",
      highlights = {
        { id = 24071, coords = { 4934, 93, 0 }, kind = "npc", name = "Gordon" },
      },
      text = "Talk to Gordon in the south-western room.",
      trackerValue = 27,
    },
    {
      id = "s471",
      highlights = {
        { id = 24072, coords = { 4950, 113, 0 }, kind = "npc", name = "Elon" },
      },
      text = "Talk to Elon in the centre of the bunker.",
      trackerValue = 28,
    },
    {
      id = "s472",
      highlights = {
        { coords = { 4954, 67, 0 }, kind = "tile" },
      },
      text = "Get the fishing rod from the room south of the big door.",
      trackerValue = 29,
    },
    {
      id = "s473",
      highlights = {
        { coords = { 4941, 77, 0 }, kind = "tile" },
        { coords = { 4944, 74, 0 }, kind = "tile" },
        { coords = { 4948, 74, 0 }, kind = "tile" },
        { coords = { 4951, 74, 0 }, kind = "tile" },
        { coords = { 4951, 69, 0 }, kind = "tile" },
      },
      info = { "Use the cog on the fishing rod to create the 'fishvention' rod." },
      text = "Go to the crate room and search until you have both the cog and coolant holder. Use the cog on the fishing rod to create the 'fishvention' rod.",
      trackerValue = 30,
    },
    {
      id = "s474",
      highlights = {
        { coords = { 4936, 101, 0 }, kind = "tile" },
      },
      info = { "This takes about a *minute*" },
      text = "Gather Pure S-now in the western room - wait until you have gathered all 2,000.",
      trackerValue = 31,
    },
    {
      id = "s475",
      highlights = {
        { id = 15458, coords = { 4933, 110, 0 }, kind = "npc", name = "Crate ( Past Penguin Base )" },
      },
      text = "Search the crate north of the Mysterious Ice Block for a lemon.",
      trackerValue = 32,
    },
    {
      id = "s476",
      highlights = {
        { coords = { 4932, 107, 0 }, kind = "tile" },
      },
      text = "Use the Mysterious ice block to craft 2000 lemon sole runes.",
      trackerValue = 33,
    },
    {
      id = "s477",
      highlights = {
        { coords = { 4938, 117, 0 }, kind = "tile" },
      },
      text = "*Click* on the Ice Maker twice in the north-western room to create cool-ant and an ice box.",
      trackerValue = 34,
    },
    {
      id = "s478",
      highlights = {
        { id = 24100, coords = { 4986, 108, 0 }, kind = "npc", name = "Buzz" },
      },
      info = { "Leave the bunker via the door to the north." },
      text = "Talk to Buzz in the prison to the east for 21 killerwatt energy.",
      trackerValue = 35,
    },
    {
      id = "s479",
      dialog = { "Yes" },
      highlights = {
        { id = 17617, coords = { 2670, 4004, 0 }, kind = "npc", name = "Jim ( The Polar Bear )" },
      },
      text = "Leave the bunker via the door to the north. Walk east, talk to Jim the polar bear to exit your disguise. (Chat 1)",
      trackerValue = 36,
    },
    {
      id = "s480",
      highlights = {
        { coords = { 3109, 3362, 0 }, kind = "tile" },
        { coords = { 3110, 3362, 0 }, kind = "tile" },
      },
      text = "Equip your insulated boots and prepare for combat. Make your way to the top floor of Draynor Manor (lodestone: Draynor) (staircase then ladder).",
      trackerValue = 37,
    },
    {
      id = "s481",
      highlights = {
        { coords = { 3109, 3363, 2 }, kind = "tile" },
      },
      text = "Enter the eastern room, then the Interdimensional Rift. Kill 10 Killerwatts until you have 121 killerwatt energy.",
      trackerValue = 38,
    },
    {
      id = "s482",
      highlights = {
        { id = 17617, coords = { 2670, 4004, 0 }, kind = "npc", name = "Jim" },
      },
      info = {
        "Head to a pier north of Fremennik Province lodestone (lodestone: Fremennik Province) and north-east of Rellekka, travel to the Iceberg via the smaller boat.",
      },
      text = "Return to the Iceberg. Head to north-east of the Iceberg, talk with Jim the polar bear, *right-click* Tuxedo-Time.",
      trackerValue = 39,
    },
    {
      id = "s483",
      highlights = {
        { id = 24072, coords = { 4950, 113, 0 }, kind = "npc", name = "Elon ( The Past )" },
      },
      info = { "Fill the energy container to the north-west with your divination energy." },
      text = "Re-enter the bunker via the Mysterious Hatch. In the centre of the bunker, talk to Elon to give him all the items.",
      trackerValue = 40,
    },
    {
      id = "s484",
      highlights = {
        { coords = { 4947, 119, 0 }, kind = "tile" },
      },
      text = "Fill the energy container to the north-west with your divination energies.",
      trackerValue = 41,
    },
    {
      id = "s18693",
      highlights = {
        { coords = { 4947, 120, 0 }, kind = "tile" },
      },
      info = {
        "Solve the puzzle",
        "Do not reset until you have failed to 10 or you'll start again from the beginning with a different puzzle.",
        "You have 10 tries to get the pattern correct.",
        "A Grey Square means a energy is in the correct spot.",
        "A White Square mean a energy is correct but in the wrong spot.",
        "Grey squares are not in the same 'positions' as what they indicate",
        "Look in quest images to see an example and solution.",
      },
      text = "Configure the battery control station, north-west.",
      trackerValue = 42,
    },
    {
      id = "s18694",
      highlights = {
        { id = 24072, coords = { 4950, 113, 0 }, kind = "npc", name = "Elon" },
      },
      text = "Talk to Elon, in the same (central) room, roaming around T.A.R.D.I.S.",
      trackerValue = 43,
    },
    {
      id = "s18695",
      highlights = {
        { id = 24071, coords = { 4934, 92, 0 }, kind = "npc", name = "Gordon ( The Past )" },
      },
      text = "Talk to Gordon in the south-western room.",
      trackerValue = 44,
    },
    {
      id = "s18696",
      highlights = {
        { id = 24073, coords = { 4932, 121, 0 }, kind = "npc", name = "Hugh" },
      },
      text = "Talk to Hugh roaming around the north-west room.",
      trackerValue = 45,
    },
    {
      id = "s18697",
      highlights = {
        { id = 24070, coords = { 4961, 105, 0 }, kind = "npc", name = "Emperor Wing" },
      },
      text = "Talk to Emperor Wing, in the central room again, easy to recognise due to his size.",
      trackerValue = 46,
    },
    {
      id = "s18698",
      highlights = {
        { coords = { 4958, 115, 0 }, kind = "tile" },
      },
      text = "*Click* the T.A.R.D.I.S. in the centre for a cutscene.",
      trackerValue = 47,
    },
    {
      id = "s18699",
      dialog = { "Back to the Freezer Quest" },
      highlights = {
        { id = 12188, coords = { 2613, 3260, 0 }, kind = "npc", name = "Chuck" },
      },
      text = "Return to Chuck. (Chat 1)",
      trackerValue = 48,
    },
    { id = "s18700", text = "Quest complete!", trackerValue = 49 },
  },
  spec = "1.0",
}
