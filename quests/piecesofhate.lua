return {
  id = "piecesofhate",
  title = "Pieces of Hate",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 83, text = "83 Agility" },
      { skill = "Construction", level = 81, text = "81 Construction" },
      { skill = "Firemaking", level = 82, text = "82 Firemaking" },
      { skill = "Thieving", level = 85, text = "85 Thieving" }
    },
    quests = {
      { title = "A Clockwork Syringe" },
      { title = "Rocking Out" },
      { title = "The Great Brain Robbery" },
      { title = "Creature of Fenkenstrain" },
      { title = "The Restless Ghost" },
      { title = "Priest in Peril" },
      { title = "Cabin Fever" },
      { title = "Pirate's Treasure" },
      { title = "Rum Deal" },
      { title = "Recipe for Disaster: Freeing Pirate Pete" },
      { title = "Recipe for Disaster: Another Cook's Quest" },
      { title = "Gertrude's Cat" }
    }
  },
  itemsRequired = {
    { name = "Two pieces of leather" },
    { id = 2357, name = "Gold bar" },
    { id = 2064, name = "Blurberry Special (premade works)" },
    { id = 2092, name = "Drunk Dragon (premade works)" },
    { id = 2074, name = "Chocolate Saturday (premade works)" }
  },
  recommended = {
    items = {
      { name = "110 Combat" },
      { id = 18809, name = "Rimmington tablet" },
      { id = 8007, name = "Varrock Teleport or teleport to Cook's Guild" },
      { name = "Activated Karamja lodestone and Varrock lodestone" },
      { id = 4251, name = "Ectophial" },
      {
        name = "Pirate spell sheet is helpful on its own but more helpful with Dungeoneering Cape for Braindeath Island 'Rum'-geon teleport."
      },
      {
        name = "Salve amulet (e) is helpful for clearing Rabid Jack's Invasion but doesn't aid in the final fight."
      }
    }
  },
  enemies = {
    { name = "Zogoth" },
    { name = "DKSs and barrelchests" },
    { name = "Many zombie captains" },
    { name = "Many zombie pirates" },
    { name = "Rabid Jack (level 200)" }
  },
  rewards = {
    other = {
      "50,000 Agility XP lamp",
      "50,000 Construction XP lamp",
      "50,000 Firemaking XP lamp",
      "50,000 Thieving XP lamp",
      "5x Zogoth black pearls",
      "Rabid Jack hat and sword cosmetic overrides",
      "The Big Book o' Piracy!",
      "Improved pirate impling loot",
      "A chance at master clues from the Skeletal Horror",
      "Holy wrench prayer regain boost when using Dungeoneering necklaces/ectoplasmator and prayer potions"
    }
  },
  steps = {
    {
      id = "s6134",
      text = "Enter the player-owned house portal. Postie Pete will appear and give you a letter from Bill Teach.",
      trackerValue = 0
    },
    {
      id = "s6135",
      dialog = { "Accept Quest" },
      text = "Read the letter. (Chat OK)",
      trackerValue = 1
    },
    {
      id = "s6137",
      dialog = { "Talk about Pieces of Hate.", "I would like to confess!", "Any option" },
      info = { "There is a bank deposit box located in the customs office. Click Store on the lockers." },
      text = "Go to the Rimmington Customs Office without any items, then talk to the Customs Sergeant. You will be sent to the Rock. (Chat 1-4-~)",
      trackerValue = 2
    },
    { id = "s6138", text = "Talk to Bill Teach in the adjacent jail cell.", trackerValue = 3 },
    {
      id = "s6139",
      dialog = { "Two-Eyed Eric", "Can you give me a hand?", "Goodbye." },
      text = "Shout to Two-Eyed Eric through barred window. (Chat 1-3-4)",
      trackerValue = 4
    },
    {
      id = "s6140",
      text = "Use the hook on the bed, then use the cloth with the hook.",
      trackerValue = 5
    },
    {
      id = "s6141",
      text = "Go outside and use the cloth-hook on the fishing spot.",
      trackerValue = 6
    },
    {
      id = "s6142",
      text = "Use the fish on the perch rock to attract a seagull.",
      trackerValue = 7
    },
    {
      id = "s6143",
      text = "Use the fish on the door, then use the hook on the door.",
      trackerValue = 8
    },
    {
      id = "s6144",
      text = "Push the barrels by the door to block out the guards.",
      trackerValue = 9
    },
    { id = "s6145", text = "Use the hook on Bill Teach's cell door.", trackerValue = 10 },
    {
      id = "s6146",
      text = "Search the desk and locker. Put the customs uniform on.",
      trackerValue = 11
    },
    {
      id = "s6147",
      text = "Investigate the pile of crates to take a small crate.",
      trackerValue = 12
    },
    {
      id = "s6148",
      text = "Use the spoon on the crate to make a trap, then use the sandwich on it to bait it.",
      trackerValue = 13
    },
    {
      id = "s6149",
      dialog = { "Firmly admonish the rat.", "Inform the rat of your plight.", "Introduce yourself properly.", "Ask for a way to free the others." },
      text = "Use the trap on the rat hole in Bill Teach's cell. (Chat 3-4-2-4)",
      trackerValue = 14
    },
    {
      id = "s6150",
      text = "Use the guard's keys on any remaining prisoner's cell door.",
      trackerValue = 15
    },
    {
      id = "s6151",
      text = "Attempt to open the door in the middle of the prison (leading to the stairs).",
      trackerValue = 16
    },
    { id = "s6152", text = "Talk to Madame Shih.", trackerValue = 17 },
    { id = "s6153", text = "Talk to Jimmy the Parrot (one of the pirates).", trackerValue = 18 },
    {
      id = "s6154",
      text = "Open the door in the middle of the prison (leading to the stairs).",
      trackerValue = 19
    },
    {
      id = "s6155",
      info = { "If the \"investigate\" option doesn't appear on the bed, make sure you have checked the poster downstairs." },
      text = "Investigate the poster next to the stairs, then climb the stairs wearing the customs outfit.",
      trackerValue = 20
    },
    {
      id = "s6157",
      text = "Search the lockers (to the north). Use the pineapple on the puddle of slime in the corner, then use it on Wilson (the rat).",
      trackerValue = 21
    },
    {
      id = "s6158",
      text = "Use Pineapple Wilson on the door to the south room.",
      trackerValue = 22
    },
    {
      id = "s6159",
      text = "Enter the room and investigate the east bed to find first floor keys.",
      trackerValue = 23
    },
    { id = "s6160", text = "Open the north door between the beds.", trackerValue = 24 },
    {
      id = "s6161",
      dialog = { "Yes - I am the god of hellfire." },
      info = { "If you drink the 'rum' accidentally, then you can get a new one from the lockers to the east." },
      text = "*Right-click* \"Use\" the 'rum' on the strange egg. (Chat 1)",
      trackerValue = 25
    },
    { id = "s6163", text = "Climb up the stairs to the east.", trackerValue = 26 },
    { id = "s6164", text = "After the cutscene, dive off the pier.", trackerValue = 27 },
    {
      id = "s6165",
      dialog = { "Any option", "Yes." },
      text = "Speak to anyone. This is the first point where you can leave the quest and save progress. (Chat ~-1)",
      trackerValue = 28
    },
    {
      id = "s6168",
      dialog = { "A Long Drop." },
      text = "Sit in the chair in the north-east corner of Harpoon Joe's House of 'Rum'. (Chat 1)",
      trackerValue = 29
    },
    {
      id = "s6169",
      dialog = { "Any option", "Kind interrogation.", "Maybe we can come to an arrangement.", "We can make that work.", "Deal." },
      text = "Speak to the Zombie pirate head. (Chat ~-2-3-2-1)",
      trackerValue = 30
    },
    {
      id = "s6170",
      dialog = { "Ask about a pet for the zombie head.", "Ask about a pet for the zombie head." },
      text = "Go to the west of Varrock (lodestone: Varrock) and speak to Gertrude in her house. (Chat 4)",
      trackerValue = 31
    },
    { id = "s6171", text = "Talk to Philop or Kanel inside Gertrude's house.", trackerValue = 32 },
    {
      id = "s6172",
      dialog = { "Yes - I fear nothing.", "Yes - it's probably fine." },
      text = "Go to the abandoned house northwest of the apothecary (Apothecary) in south-west Varrock (lodestone: Varrock) and search the jiggling crate to find Wilson. (Chat 1-1)",
      trackerValue = 33
    },
    {
      id = "s6174",
      dialog = { "Put the zombie head down." },
      text = "Travel to the Karamja lodestone (lodestone: Karamja) and head about 10 paces south of the deposit chest; the head will tell you to stop. (Chat 1)",
      trackerValue = 34
    },
    {
      id = "s6175",
      dialog = { "Yes.", "Yes.", "Yes.", "Yes.", "Any option" },
      text = "Talk to the head again. A cutscene of the sunset will start. (Chat 1-1-1-1)",
      trackerValue = 35
    },
    {
      id = "s6176",
      dialog = { "A Long Drop." },
      info = { "If Bill Teach tells you to come back. Try talking to the zombie head in your inventory." },
      text = "Prepare for combat. Return to Harpoon Joe's House of 'Rum' and return to the Interrogation Room by sitting in the north-east chair. (Chat 1)",
      trackerValue = 36
    },
    {
      id = "s6177",
      dialog = { "Yes!" },
      text = "Exit the hideout via the ladder, head south-west of Harpoon Joe's House of 'Rum' and row the rowboat. (Chat 1)",
      trackerValue = 37
    },
    { id = "s6178", text = "Enter the door to the south.", trackerValue = 38 },
    { id = "s6179", text = "Kill all four tentacles; a cutscene follows.", trackerValue = 39 },
    {
      id = "s6180",
      info = { "Stay within melee range to avoid a typeless damage attack from the tentacles.", "Move away from the water jet attack to avoid being pushed to the back of the boat.", "Move away from shadows when Zogoth shields itself to avoid acid spray attacks (occurs at 50% and 25% health). The acid will follow you around until the attack ends." },
      text = "Kill Zogoth; a cutscene follows.",
      trackerValue = 40
    },
    {
      id = "s6184",
      text = "Once on Mos Le'Harmless, during Rabid Jack's Invasion, the player must clear two waves of enemies.",
      trackerValue = 41
    },
    {
      id = "s25402",
      info = { "Kill the barrelchest and zombie captains at the main gate to the north and repair the barricades.", "Kill the zombie captains up the ramp (on the western wall), then help up the pirate on the wall.", "Kill the zombie captains at the south-east coast of the town, then repair the cannons and sink the zomboats.", "Kill the zombie captains at the south-west coast of the town, then repair the cannons and sink the zomboats." },
      text = "Wave 1 (initial attack):",
      trackerValue = 42
    },
    {
      id = "s25403",
      info = {
        "Kill the DKS and the zombie captains at the main gate and repair the barricades.",
        "Kill the zombie captains up the ramp (on the western wall), then help up the pirate on the wall.",
        "Kill the zombie captains at the south-east coast of the town, then repair the cannons and sink the zomboats.",
        "Kill the zombie captains at the south-west coast of the town, then repair the cannons and sink the zomboats.",
        "Kill the zombie captains at river east of the town, then destroy the makeshift bridges.",
        "Kill the DKS and the zombie captains at the wheat field north of the town, then destroy the cannon.",
        "Kill the DKS and the zombie captains at the coast north-west of the town, then destroy the grounded ship. This should be done last."
      },
      text = "Wave 2 (next attack):",
      trackerValue = 43
    },
    {
      id = "s25404",
      text = "Finish the conversation with the pirates in the invasion. You will not be able to progress without doing so.",
      trackerValue = 44
    },
    {
      id = "s6192",
      dialog = { "Travel to Braindeath Island (Pieces of Hate).", "Braindeath Island", "Travel to Braindeath Island (Pieces of Hate).", "Braindeath Island", "Travel to Braindeath Island (Pieces of Hate)." },
      info = { "You can also use the pirate spell sheet or Dungeoneering cape." },
      text = "Head to Braindeath Island via Pirate Pete north of Port Phasmatys. (Chat 1)",
      trackerValue = 45
    },
    {
      id = "s6193",
      text = "Head south, and down the wooden stairs. Run west along the building and up the wooden stairs on the west of the bunkroom.",
      trackerValue = 46
    },
    {
      id = "s6194",
      text = "Head through the bunkroom to the east side, then north-east. Listen at the window to the room with Captain Braindeath.",
      trackerValue = 47
    },
    {
      id = "s6195",
      text = "After the dialogue, head back to the bunkroom, and talk to Davey.",
      trackerValue = 48
    },
    {
      id = "s6196",
      dialog = { "Mi-Gor is in need of some witchwood." },
      text = "Head down the wooden stairs, put on the barrelchest disguise then talk to Captain Donnie south-east. (Chat 3)",
      trackerValue = 49
    },
    {
      id = "s25405",
      text = "Head up the nearby wooden stairs, and talk to the Barrelchest Mk I.",
      trackerValue = 50
    },
    {
      id = "s25406",
      dialog = { "Mi-Gor wants to see you right now!" },
      text = "Return to Captain Donnie again to learn the passphrase (Chat 2)",
      trackerValue = 51
    },
    {
      id = "s6205",
      dialog = { "'How appropriate. You fight like a zombie sea cow.'" },
      text = "Head back up the wooden stairs, and once again talk with the Barrelchest Mk I. (Chat 5)",
      trackerValue = 52
    },
    { id = "s6197", text = "Remove the disguise, for speed.", trackerValue = 53 },
    {
      id = "s6206",
      text = "Climb the ladder in the south-east corner of the building.",
      trackerValue = 54
    },
    {
      id = "s6207",
      text = "Head west, and take the Barrels of 'rum' from on top of the crate, head north and do the same again.",
      trackerValue = 55
    },
    {
      id = "s6208",
      text = "Block the pressure barrel (just south-east of the second of the barrels of 'rum'), then overload the pressure lever beside it.",
      trackerValue = 56
    },
    { id = "s25407", text = "Return down the ladder, and then the stairs.", trackerValue = 57 },
    {
      id = "s6198",
      info = { "You cannot use the dungeoneering cape teleport here to get to the north of the island." },
      text = "Head north-west and pass through the gate by 66.6...% Luke.",
      trackerValue = 58
    },
    {
      id = "s6200",
      text = "Head north, up the mountain to the pool (Stagnant Water) on the minimap) and investigate the perch rock.",
      trackerValue = 59
    },
    {
      id = "s6201",
      dialog = { "Unleash!" },
      text = "Baron von Hattenkrapper will appear. Complete the dialogue, then select Unleash! (Chat 1)",
      trackerValue = 60
    },
    {
      id = "s6210",
      text = "Guide Baron von Hattenkrapper and hit the mysterious entrance to the south-west and drop a bomb on it 3 times; a cutscene follows.",
      trackerValue = 61
    },
    {
      id = "s6211",
      dialog = { "Set sail...for Kraken Tooth Island." },
      text = "Talk with Mi-Gor, and set sail. (Chat 1)",
      trackerValue = 62
    },
    {
      id = "s6212",
      text = "Head south and equip gear from the crate of diving gear, then head north and dive into the cracked hull.",
      trackerValue = 63
    },
    { id = "s6213", text = "Head south-west, and jump off the edge.", trackerValue = 64 },
    {
      id = "s6214",
      info = { "EPILEPSY WARNING: If you suffer from epilepsy, talk to the shimmering kitten to prevent aggravating symptoms.", "You need to prepare for combat for the next part." },
      text = "Head south, then west, then north to the shimmering barrier.",
      trackerValue = 65
    },
    {
      id = "s6217",
      info = { "Note: If you choose to re-gear use the rowboat in the south-west of Mos Le'Harmless to get back to the temple." },
      text = "Pass through the shimmering barrier; a cutscene follows. The next fight is an unsafe death.",
      trackerValue = 66
    },
    {
      id = "s6219",
      info = { "Stand at the north, south, west, east walls or doorway to avoid being damaged and stunned by the black hand in the centre of the room.", "Use Freedom or Anticipation if stunned by Jack's stun attack. Avoid running from Jack to reduce the frequency of this attack.", "Drink 'rum' from barrels in the room to reduce \"insanity\". Insanity is indicated by the black cat debuff icon and will cause Jack hallucinations to spawn and the camera to spin if it becomes too high. Drink as soon as the debuff icon appears.", "If you die you can return to fight Rabid Jack by travelling back to Mos Le'Harmless and taking the small rowboat." },
      text = "Reduce Jack's health to 0 -> Loosen an ancient chain -> Repeat this process for the 3 other chains; a cutscene follows.",
      trackerValue = 67
    },
    {
      id = "s6227",
      dialog = { "Let's go!" },
      text = "Speak with Madame Shih. (Chat 5)",
      trackerValue = 68
    },
    {
      id = "s6228",
      dialog = { "A Long Drop." },
      text = "Sit in the chair in Harpoon Joe's House of 'Rum' (Chat 1)",
      trackerValue = 69
    },
    {
      id = "s6229",
      text = "Talk to Bill Teach with 6 free inventory spaces; a cutscene follows.",
      trackerValue = 70
    },
    { id = "s6230", text = "Quest complete!", trackerValue = 71 }
  },
  spec = "1.0"
}
