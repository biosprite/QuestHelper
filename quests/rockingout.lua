return {
  id = "rockingout",
  title = "Rocking Out",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 60, text = "60 Agility" },
      { skill = "Crafting", level = 66, text = "66 Crafting" },
      { skill = "Smithing", level = 69, text = "69 Smithing" },
      { skill = "Thieving", level = 63, text = "63 Thieving" },
    },
    quests = {
      { title = "The Great Brain Robbery" },
      { title = "Creature of Fenkenstrain" },
      { title = "The Restless Ghost" },
      { title = "Priest in Peril" },
      { title = "Cabin Fever" },
      { title = "Pirate's Treasure" },
      { title = "Rum Deal" },
      { title = "Zogre Flesh Eaters" },
      { title = "Big Chompy Bird Hunting" },
      { title = "Jungle Potion" },
      { title = "Recipe for Disaster: Freeing Pirate Pete" },
      { title = "Recipe for Disaster: Another Cook's Quest" },
      { title = "Cook's Assistant" },
    },
  },
  itemsRequired = {
    { name = "3 pieces of pirate clothing" },
    { name = "Book o' piracy (can be obtained during quest)" },
    { id = 7534, name = "Fishbowl helmet" },
    { id = 7535, name = "Diving apparatus" },
    { id = 552, name = "Ghostspeak amulet (or cramulet) (unless you have completed the Hard Morytania achievements)" },
    { name = "2 rolls of bronze wire" },
    { id = 973, name = "Charcoal (can be obtained during quest)" },
    { id = 995, name = "20 coins (or more, depending on how you travel to Port Phasmatys)" },
  },
  recommended = {
    items = {
      { name = "Activated lodestones in Port Sarim, Karamja, and Canifis" },
      { name = "Again, retrieve these after you escape jail:" },
      { id = 4251, name = "The ectophial" },
      { id = 6465, name = "Ring of charos (a)" },
      { name = "Arc journal for fast travel to Port Sarim's Rusty Anchor" },
    },
  },
  enemies = {
    { name = "2x Customs Officer (level 37) without any equipment or food" },
  },
  rewards = {
    other = {
      "25,000 Thieving XP",
      "25,000 Smithing XP",
      "25,000 Agility XP",
      "25,000 Crafting XP",
      "Free access to the Brimhaven Agility Arena",
      "Access to the Rock Island Prison (and customs evidence files)",
      "Access to a bank deposit box in Rimmington",
      "Ability to buy braindeath 'rum' from the Rusty Anchor Inn",
      "Ability to understand Mos Le'Harmless pirates without the book o' piracy",
      "Ability to catch pirate implings and steal from customs lockers",
      "Ability to raise an ex-ex-parrot",
    },
  },
  steps = {
    {
      id = "s6986",
      dialog = { "Speak about Rocking Out.", "Accept Quest" },
      highlights = {
        { id = 25303, coords = { 3666, 2980, 0 }, kind = "npc", name = "Bill Teach" },
      },
      info = {
        "Fairy ring DIP if you have repaired the bridge with 8 planks and 16 nails and partial completion of A Fairy Tale III",
        "If you have lost your Little Book o' Piracy, talk to him to get a new one.",
      },
      text = "Talk to Bill Teach in The Other Inn (Pub) on Mos Le'Harmless. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s6987",
      highlights = {
        { id = 27378, coords = { 3694, 2979, 0 }, kind = "npc", name = "Mike" },
      },
      text = "Buy three pieces of pirate clothing from Dodgy Mike's Second-hand Clothing, just east.",
      trackerValue = 1,
    },
    {
      id = "s6988",
      highlights = {
        { id = 7831, coords = { 2966, 3194, 0 }, kind = "npc", name = "Customs Sergeant" },
      },
      text = "Go to house in south-east Rimmington with the Customs Sergeant while wearing three pieces of pirate clothing.",
      trackerValue = 2,
    },
    {
      id = "s6989",
      highlights = {
        { coords = { 2964, 3197, 0 }, kind = "tile" },
        { coords = { 2963, 3197, 0 }, kind = "tile" },
      },
      info = { "The answers to the trick questions are different for everyone." },
      text = "Read the noticeboard next to the entrance door for information on the answers to the trick questions.",
      trackerValue = 3,
    },
    {
      id = "s6990",
      dialog = { "Any option.", "Varies - match noticeboard." },
      highlights = {
        { id = 7831, coords = { 2966, 3194, 0 }, kind = "npc", name = "Customs Sergeant" },
      },
      info = { "Taking note of the ship name/s he references, select the answers that match the story on noticeboard." },
      text = "Talk to the Customs Sergeant (Chat ~-#)",
      trackerValue = 4,
    },
    {
      id = "s6991",
      highlights = {
        { coords = { 2966, 3196, 0 }, kind = "tile" },
        { coords = { 2967, 3196, 0 }, kind = "tile" },
      },
      info = { "You need to store all the items you are wearing as well.", "Deactivate all auras and dismiss any familiars." },
      text = "Deposit all your items in the locker on the north side of the room.",
      trackerValue = 5,
    },
    {
      id = "s6992",
      highlights = {
        { id = 7831, coords = { 2966, 3194, 0 }, kind = "npc", name = "Customs Sergeant" },
      },
      text = "Talk to the Customs Sergeant again.",
      trackerValue = 6,
    },
    {
      id = "s6993",
      highlights = {
        { coords = { 3033, 2987, 0 }, kind = "tile" },
      },
      text = "Once in the prison, shout-through the barred window to your east.",
      trackerValue = 7,
    },
    {
      id = "s6994",
      highlights = {
        { coords = { 3033, 2987, 0 }, kind = "tile" },
        { coords = { 3032, 2986, 0 }, kind = "tile" },
      },
      text = "Pick up the tin cup in the cell and use it on the cell door 3 times until Heavy-Handed Harry throws stew on you, turning your prison uniform top into a fishy prison uniform top.",
      trackerValue = 8,
    },
    {
      id = "s6995",
      highlights = {
        { coords = { 3033, 2987, 0 }, kind = "tile" },
      },
      text = "*Right-click* tap the pipes on the eastern wall to receive a pipe.",
      trackerValue = 9,
    },
    {
      id = "s6996",
      highlights = {
        { coords = { 3032, 2986, 0 }, kind = "tile" },
      },
      text = "Shout-through your cell door until you receive a quill, paper, and ink bottle.",
      trackerValue = 10,
    },
    {
      id = "s6997",
      highlights = {
        { coords = { 3031, 2988, 0 }, kind = "tile" },
      },
      text = "Leave your cell through the hole to the north and search the rubble to receive an accordion (broken).",
      trackerValue = 11,
    },
    {
      id = "s6998",
      text = "Use the ink bottle on the paper to receive inky paper and ink bottle (empty).",
      trackerValue = 12,
    },
    {
      id = "s6999",
      highlights = {
        { coords = { 3039, 2980, 0 }, kind = "tile" },
      },
      text = "Use the ink bottle (empty) on the sharp rock outside on the east-most wall near the pier to get a smashed bottle.",
      trackerValue = 13,
    },
    {
      id = "s7000",
      text = "In order, use the smashed bottle, pipe, and inky paper on the accordion to get a vacuum pump.",
      trackerValue = 14,
    },
    {
      id = "s7001",
      highlights = {
        { coords = { 3036, 2989, 0 }, kind = "tile" },
      },
      text = "Use your fishy prison uniform top on the perch rock just east of the hole in the wall.",
      trackerValue = 15,
    },
    {
      id = "s7002",
      highlights = {
        { coords = { 3036, 2989, 0 }, kind = "tile" },
      },
      text = "*Right-click* use the vacuum pump on the perch rock once the seagull appears.",
      trackerValue = 16,
    },
    {
      id = "s7003",
      highlights = {
        { coords = { 3033, 2987, 0 }, kind = "tile" },
      },
      text = "*Right-click* use the vacuum pump and gull on the barred window.",
      trackerValue = 17,
    },
    {
      id = "s7004",
      dialog = { "Dive" },
      highlights = {
        { coords = { 3052, 2979, 0 }, kind = "tile" },
        { coords = { 3052, 2980, 0 }, kind = "tile" },
        { coords = { 3051, 2980, 0 }, kind = "tile" },
        { coords = { 3051, 2979, 0 }, kind = "tile" },
      },
      text = "Dive off the pier on the east side of the island. (Chat 1)",
      trackerValue = 18,
    },
    {
      id = "s7005",
      dialog = { "Braindeath Island, please!" },
      highlights = {
        { id = 19722, coords = { 3679, 3537, 0 }, kind = "npc", name = "Pirate Pete" },
      },
      text = "Travel to Braindeath Island by speaking to Pirate Pete north of Port Phasmatys. (Chat 1)",
      trackerValue = 19,
    },
    {
      id = "s7006",
      dialog = { "Talk about Rocking Out" },
      highlights = {
        { id = 25363, coords = { 2143, 5109, 1 }, kind = "npc", name = "Captain Braindeath" },
      },
      text = "Go west and speak to Captain Braindeath. He will give you the fake beard, fake moustache and nose, fake monocle, moustache and nose, curly wig, and straight wig disguises. (Chat 1)",
      trackerValue = 20,
    },
    {
      id = "s7007",
      dialog = { "Ask about 'rum'." },
      highlights = {
        { id = 11676, coords = { 3044, 3257, 0 }, kind = "npc", name = "Bartender (Rusty Anchor)" },
      },
      text = "Talk to the Bartender in The Rusty Anchor (Pub) in north Port Sarim (lodestone: Port Sarim). (Chat 2)",
      trackerValue = 21,
    },
    {
      id = "s7008",
      dialog = { "I'll have a drink... and you have one too!" },
      highlights = {
        { id = 11676, coords = { 3044, 3257, 0 }, kind = "npc", name = "Bartender (Rusty Anchor)" },
      },
      info = { "Repeat this about five times until he says he's tired." },
      text = "Talk to the Bartender again. (Chat 3)",
      trackerValue = 22,
    },
    {
      id = "s7009",
      dialog = { "Ask about 'rum'." },
      highlights = {
        { id = 11676, coords = { 3044, 3257, 0 }, kind = "npc", name = "Bartender (Rusty Anchor)" },
      },
      info = { "Repeat this step with each disguise." },
      text = "Go outside, put on a disguise, and then ask about the rum again. (Chat 2)",
      trackerValue = 23,
    },
    {
      id = "s7010",
      dialog = { "Ask about 'rum'." },
      highlights = {
        { id = 11676, coords = { 3044, 3257, 0 }, kind = "npc", name = "Bartender (Rusty Anchor)" },
      },
      text = "Talk to the bartender again, this time with no disguise, and he will give you an order slip. (Chat 2)",
      trackerValue = 24,
    },
    {
      id = "s7011",
      dialog = { "Speak about Rocking Out." },
      highlights = {
        { id = 6672, coords = { 3048, 3253, 0 }, kind = "npc", name = "Redbeard Frank" },
      },
      text = "Speak to Redbeard Frank outside of The Rusty Anchor in Port Sarim (lodestone: Port Sarim). (Chat 3)",
      trackerValue = 25,
    },
    {
      id = "s7012",
      dialog = { "Talk about the letter for Frank." },
      highlights = {
        { id = 6690, coords = { 3681, 2961, 0 }, kind = "npc", name = "Brother Tranquillity" },
      },
      info = { "DIP" },
      text = "Travel to Mos Le'Harmless and talk to Brother Tranquillity to receive a letter. (Chat 3)",
      trackerValue = 26,
    },
    {
      id = "s7013",
      dialog = { "Speak about Rocking Out." },
      highlights = {
        { id = 6672, coords = { 3048, 3253, 0 }, kind = "npc", name = "Redbeard Frank" },
      },
      text = "Return to Redbeard Frank on the Port Sarim (lodestone: Port Sarim) dock and deliver the letter. (Chat 3)",
      trackerValue = 27,
    },
    {
      id = "s7014",
      highlights = {
        { id = 19722, coords = { 3679, 3537, 0 }, kind = "npc", name = "Pirate Pete" },
      },
      text = "Put on your pirate clothing and head back to Braindeath Island.",
      trackerValue = 28,
    },
    {
      id = "s7015",
      dialog = { "Talk about Rocking Out." },
      highlights = {
        { id = 25363, coords = { 2143, 5109, 1 }, kind = "npc", name = "Captain Braindeath" },
      },
      text = "Talk to Captain Braindeath for his mark. (Chat 1)",
      trackerValue = 29,
    },
    {
      id = "s7016",
      highlights = {
        { id = 25368, coords = { 2150, 5078, 0 }, kind = "npc", name = "Captain Donnie" },
        { coords = { 2148, 5088, 1 }, kind = "tile" },
      },
      text = "Go down the southern stairs, and talk to Captain Donnie to get plans.",
      trackerValue = 30,
    },
    {
      id = "s7017",
      highlights = {
        { id = 25365, coords = { 2119, 5096, 0 }, kind = "npc", name = "50% Luke" },
      },
      info = { "There is charcoal in a crate on the other side of the gate near 50% Luke." },
      text = "Head north-west to 50% Luke by the bridge and use charcoal on him.",
      trackerValue = 31,
    },
    {
      id = "s7018",
      dialog = { "Speak about Rocking Out.", "Ask about 'rum'." },
      highlights = {
        { id = 6672, coords = { 3048, 3253, 0 }, kind = "npc", name = "Redbeard Frank" },
      },
      info = {
        "Optional: Talk to the bartender and ask about 'rum' once more to complete the Rusty Reward achievement required for the master quest cape. (Chat 2)",
      },
      text = "Return to Redbeard Frank on the Port Sarim (lodestone: Port Sarim) docks and exchange the Charcoal rubbing for Frank's mark. (Chat 3)",
      trackerValue = 32,
    },
    {
      id = "s7019",
      dialog = { "Speak about Rocking Out." },
      highlights = {
        { id = 25303, coords = { 3666, 2980, 0 }, kind = "npc", name = "Bill Teach" },
      },
      info = { "DIP" },
      text = "Talk to Bill Teach in The Other Inn (Pub) on Mos Le'Harmless to obtain an introduction letter. (Chat 1)",
      trackerValue = 33,
    },
    {
      id = "s7020",
      dialog = { "Yes! Where do I sign up?" },
      highlights = {
        { id = 7825, coords = { 3667, 2990, 1 }, kind = "npc", name = "50 Ships Mufassah" },
        { coords = { 3663, 2993, 0 }, kind = "tile" },
      },
      text = "Climb-up the bamboo ladder in Harpoon Joe's House of 'Rum' (Pub) just north and speak with 50 Ships Mufassah. (Chat 1)",
      trackerValue = 34,
    },
    {
      id = "s7021",
      highlights = {
        { id = 25341, coords = { 3668, 2994, 1 }, kind = "npc", name = "Brass Hand Harry" },
      },
      text = "Talk to Brass Hand Harry for 5 broken hands.",
      trackerValue = 35,
    },
    { id = "s7022", text = "Take-apart the five broken hands.", trackerValue = 36 },
    {
      id = "s7023",
      text = "With the two bronze wires in your inventory, use any piece of the hand on another to trigger a puzzle.",
      trackerValue = 37,
    },
    {
      id = "s7024",
      info = {
        "The interface will close automatically when the puzzle has been completed.",
        "Try flipping the brace (bottom) piece if you're having trouble completing the puzzle.",
        "The location of the hand is as important as the components; make sure you're constructing the hand atop the silhouette.",
      },
      text = "Complete the puzzle to obtain a brass hand.",
      trackerValue = 38,
    },
    {
      id = "s7025",
      highlights = {
        { id = 25341, coords = { 3668, 2994, 1 }, kind = "npc", name = "Brass Hand Harry" },
      },
      text = "Talk to Brass Hand Harry (nearby) to receive an ink pad. Use the ink pad on the brass hand to get a inky hand. Then use the inky hand on the paper.",
      trackerValue = 39,
    },
    {
      id = "s7026",
      highlights = {
        { id = 25341, coords = { 3668, 2994, 1 }, kind = "npc", name = "Brass Hand Harry" },
      },
      info = { "If you haven't done so yet, feel free to destroy the ink pad and hand." },
      text = "Talk to Brass Hand Harry again to show him the completed Brass Hand Harry's mark.",
      trackerValue = 40,
    },
    {
      id = "s7027",
      text = "For the following part, you must weigh under 28 kg.",
      trackerValue = 41,
    },
    {
      id = "s7028",
      dialog = { "Please take me to Dragontooth Island!" },
      highlights = {
        { id = 1705, coords = { 3702, 3487, 0 }, kind = "npc", name = "Ghost captain" },
      },
      info = { "He is at the south-eastern end of the docks." },
      text = "Equip your ghostspeak amulet, diving apparatus, and fishbowl helmet and travel to Dragontooth Island by talking to the Ghost captain at the small boat in Port Phasmatys. (Chat 1)",
      trackerValue = 42,
    },
    {
      id = "s7029",
      highlights = {
        { coords = { 3817, 3571, 0 }, kind = "tile" },
      },
      info = { "You will need both hands free to dive." },
      text = "Travel to the north-east part of Dragontooth Island and dive via the chain.",
      trackerValue = 43,
    },
    {
      id = "s7030",
      highlights = {
        { id = 7827, coords = { 3818, 9946, 0 }, kind = "npc", name = "Karamthulhu" },
      },
      info = { "It is the only fish that appears on the mini map." },
      text = "Swim around until you find a Karamthulhu and catch it.",
      trackerValue = 44,
    },
    {
      id = "s7031",
      highlights = {
        { coords = { 3803, 9953, 1 }, kind = "tile" },
        { coords = { 3803, 9954, 1 }, kind = "tile" },
        { coords = { 3803, 9955, 1 }, kind = "tile" },
      },
      text = "Head over to the ship and climb-up the stairs.",
      trackerValue = 45,
    },
    {
      id = "s7032",
      highlights = {
        { coords = { 3797, 9952, 2 }, kind = "tile" },
        { coords = { 3797, 9953, 2 }, kind = "tile" },
      },
      info = { "An aggressive giant lobster may attack you. You can open and search the chest while being attacked." },
      text = "Open and search the chest to get a crowbar.",
      trackerValue = 46,
    },
    {
      id = "s7033",
      highlights = {
        { coords = { 3807, 9954, 1 }, kind = "tile" },
      },
      text = "Return down the stairs and climb down the ladder.",
      trackerValue = 47,
    },
    {
      id = "s7034",
      highlights = {
        { coords = { 3796, 9953, 0 }, kind = "tile" },
      },
      info = {
        "You can wield weapons while down there digging, so you can kill any aggressive giant crabs or lobsters that may be hindering you from digging successfully.",
      },
      text = "Go west and dig the mess a *several times* to uncover the idol of many heads buried in the pile of planks and sand. Pick it up.",
      trackerValue = 48,
    },
    {
      id = "s7035",
      dialog = { "Speak about Rocking Out." },
      highlights = {
        { id = 25303, coords = { 3666, 2980, 0 }, kind = "npc", name = "Bill Teach" },
      },
      info = { "DIP" },
      text = "Bring the idol back to Bill Teach to receive Bill Teach's mark. (Chat 1)",
      trackerValue = 49,
    },
    {
      id = "s7036",
      dialog = { "Talk about Rocking Out." },
      highlights = {
        { id = 25342, coords = { 2806, 3192, 0 }, kind = "npc", name = "Cap'n Izzy No-Beard" },
      },
      text = "Speak to Cap'n Izzy No-Beard at the Brimhaven Agility Arena. (Chat 1)",
      trackerValue = 50,
    },
    {
      id = "s7037",
      highlights = {
        { id = 7831, coords = { 2966, 3194, 0 }, kind = "npc", name = "Customs Sergeant" },
      },
      text = "Return to the Rimmington Customs Office. Deposit all of your items in the locker and get arrested by talking to the Customs Sergeant.",
      trackerValue = 51,
    },
    {
      id = "s7038",
      highlights = {
        { coords = { 3031, 2987, 0 }, kind = "tile" },
        { coords = { 3032, 2986, 0 }, kind = "tile" },
      },
      text = "Search the bed for a crude lockpick and use it on your cell door.",
      trackerValue = 52,
    },
    {
      id = "s7039",
      highlights = {
        { id = 7839, coords = { 3035, 2981, 0 }, kind = "npc", name = "Customs officer" },
      },
      info = {
        "You can withdraw your pickaxe from your tool belt to use as a weapon.",
        "Make sure you do not have lootshare enabled, as this can prevent the uniform from being dropped. If you do not get the loot, try relogging.",
      },
      text = "Kill one of the customs officers, loot the uniform and equip it to disguise yourself.",
      trackerValue = 53,
    },
    {
      id = "s7040",
      highlights = {
        { coords = { 3032, 2981, 0 }, kind = "tile" },
        { coords = { 3032, 2982, 0 }, kind = "tile" },
        { coords = { 3033, 2982, 0 }, kind = "tile" },
        { coords = { 3033, 2981, 0 }, kind = "tile" },
        { coords = { 3036, 2981, 1 }, kind = "tile" },
        { coords = { 3036, 2982, 1 }, kind = "tile" },
        { coords = { 3037, 2982, 1 }, kind = "tile" },
        { coords = { 3037, 2981, 1 }, kind = "tile" },
      },
      text = "Climb the stairs twice to the top floor.",
      trackerValue = 54,
    },
    {
      id = "s7041",
      highlights = {
        { coords = { 3033, 2979, 2 }, kind = "tile" },
      },
      text = "Open the door to the room with the cabinets.",
      trackerValue = 55,
    },
    {
      id = "s7042",
      dialog = { "Yes. Wanda the Fish" },
      highlights = {
        { coords = { 3028, 2982, 2 }, kind = "tile" },
      },
      text = 'Search the northernmost cabinet on the second column from the west for "Wanda the Fish". (Chat 1)',
      trackerValue = 56,
    },
    {
      id = "s7043",
      highlights = {
        { id = 7843, coords = { 3030, 2978, 2 }, kind = "npc", name = "Locker Officer" },
      },
      text = "Talk to the Locker Officer and receive the brooch.",
      trackerValue = 57,
    },
    {
      id = "s7044",
      dialog = { "Talk about Rocking Out." },
      highlights = {
        { id = 25342, coords = { 2806, 3192, 0 }, kind = "npc", name = "Cap'n Izzy No-Beard" },
      },
      text = "Return to Cap'n Izzy No-Beard in Brimhaven (lodestone: Karamja) to receive Izzy's mark. (Chat 1)",
      trackerValue = 58,
    },
    {
      id = "s7045",
      highlights = {
        { id = 7831, coords = { 2966, 3194, 0 }, kind = "npc", name = "Customs Sergeant" },
      },
      text = "Talk to the Customs Sergeant in Rimmington with the *five* marks. He will give you a file.",
      trackerValue = 59,
    },
    { id = "s7046", text = "Use one of the marks on the file.", trackerValue = 60 },
    {
      id = "s7047",
      highlights = {
        { id = 7831, coords = { 2966, 3194, 0 }, kind = "npc", name = "Customs Sergeant" },
      },
      text = "Talk to the Customs Sergeant to give him the filled file.",
      trackerValue = 61,
    },
    {
      id = "s7048",
      highlights = {
        { id = 7831, coords = { 2966, 3194, 0 }, kind = "npc", name = "Customs Sergeant" },
      },
      text = "Talk to him again to get sent back to prison.",
      trackerValue = 62,
    },
    {
      id = "s7049",
      highlights = {
        { id = 7839, coords = { 3035, 2981, 0 }, kind = "npc", name = "Customs officer" },
        { coords = { 3031, 2987, 0 }, kind = "tile" },
      },
      info = { "You may get a message saying that the lock is rusty, and the lockpick does not work. Continue trying until it works." },
      text = "Search the bed for the crude lockpick and break out of your cell. Kill the Customs Officer(s) for another uniform, equip it, then head to the top floor.",
      trackerValue = 63,
    },
    {
      id = "s7050",
      highlights = {
        { id = 7843, coords = { 3030, 2978, 2 }, kind = "npc", name = "Locker Officer" },
      },
      text = "Talk to the Locker Officer to get back the filled file.",
      trackerValue = 64,
    },
    {
      id = "s7051",
      highlights = {
        { coords = { 3032, 2985, 0 }, kind = "tile" },
      },
      info = { "If you do not have the option to open the cell door, hop to a different world." },
      text = "Return to your cell and *right-click* open the door.",
      trackerValue = 65,
    },
    {
      id = "s7052",
      highlights = {
        { coords = { 3033, 2987, 0 }, kind = "tile" },
      },
      info = { "Do not skip the cutscene." },
      text = "Shout-through the barred window to Young Ralph. A cutscene will follow.",
      trackerValue = 66,
    },
    { id = "s7053", text = "Quest complete!", trackerValue = 67 },
  },
  spec = "1.0",
}
