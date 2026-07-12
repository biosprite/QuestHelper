return {
  id = "thechosencommander",
  title = "The Chosen Commander",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Agility", level = 46, text = "46 Agility" },
      { skill = "Strength", level = 46, text = "46 Strength" },
      { skill = "Thieving", level = 46, text = "46 Thieving" }
    },
    quests = {
      { title = "Land of the Goblins" },
      { title = "Another Slice of H.A.M." },
      { title = "Death to the Dorgeshuun" },
      { title = "The Lost Tribe" },
      { title = "Goblin Diplomacy" },
      { title = "The Dig Site" },
      { title = "The Giant Dwarf" },
      { title = "Fishing Contest" }
    }
  },
  itemsRequired = {
    { name = "A light source or any Seers' headband" },
    { name = "Full HAM robe set (obtained during quest - you are given a new set)" },
    { id = 995, name = "5,000 coins (if player wrongly accuses an innocent merchant)" }
  },
  recommended = {
    items = {
      { name = "Food, armour, and a weapon (mage or melee for fight with HAM agent)" },
      { name = "Ardougne/Fishing Guild teleports" },
      { id = 143, name = "Prayer potions" },
      { id = 11061, name = "Ancient mace" },
      { id = 10972, name = "Dorgesh-kaan sphere" }
    }
  },
  enemies = {
    { name = "Goblin statue (level 70)" },
    { name = "Ork statue (level 71)" },
    { name = "Ogre statue (level 75)" },
    { name = "HAM agent Walton (level 49)" },
    { name = "Sigmund (level 65)" },
    { name = "Zanik (level 65), 5 times in succession" },
    { name = "Bandos avatar (level 77), twice" }
  },
  rewards = {
    other = { "20,000 Agility XP", "20,000 Strength XP", "20,000 Thieving XP", "Zanik's crossbow", "Ability to buy teleport spheres from Oldak to Bandos's throne room" }
  },
  steps = {
    {
      id = "s8418",
      text = "Talk to Captain Undak, east of the bank (by the eastern water fountain) in Dorgesh-Kaan. (You must dismiss any follower or pet you have or he will not go with you.) (Chat 2-1-2-OK)",
      trackerValue = 0
    },
    {
      id = "s8419",
      text = "Climb the nearby stairs (north) and talk to Mernik in the nursery. She is the adult in the building.",
      trackerValue = 1
    },
    { id = "s8420", text = "Talk to Torzek outside. (Chat 4-1-1)", trackerValue = 2 },
    { id = "s8421", text = "Talk to any child about what they ate.", trackerValue = 3 },
    {
      id = "s8422",
      text = "Andil: (Chat #) The chat options may vary from person to person.",
      trackerValue = 4
    },
    { id = "s8423", text = "Delgon: (Chat 1)", trackerValue = 5 },
    {
      id = "s8424",
      text = "Gerdi: (Chat 1) Talk to Captain Undak. (Chat 3) (If you are unable to talk with Captain Undak, make sure you do not have \"Hide Familiar options\" checked under Settings>Combat & Action Bar>Choose Option Menu and log out and back in)",
      trackerValue = 6
    },
    { id = "s8425", text = "Go down the stairs and head south to the market.", trackerValue = 7 },
    {
      id = "s8426",
      text = "Talk to Markog, at the south-eastern-most stall of the market. (Chat 1)",
      trackerValue = 8
    },
    {
      id = "s8427",
      text = "Talk to Turgok, at the south-western-most stall of the market. (Chat 1)",
      trackerValue = 9
    },
    {
      id = "s8428",
      text = "Talk to Merchant Walton, just outside of the market to the south-east. (Chat 1-1-3-1) Proceed to kill the merchant (cannot be ranged).",
      trackerValue = 10
    },
    { id = "s8429", text = "Talk to Zanik. (Chat ~-~-1)", trackerValue = 11 },
    { id = "s8430", text = "Jump on the goblin south-west of the bowl statue.", trackerValue = 12 },
    {
      id = "s8431",
      text = "Jump on statues to reach the statue holding the bowl of water.",
      trackerValue = 13
    },
    {
      id = "s8432",
      text = "If the jump-on option does not appear, try clicking on the head.",
      trackerValue = 14
    },
    {
      id = "s8433",
      text = "Continue jumping north and take the crossbow from the ledge.",
      trackerValue = 15
    },
    {
      id = "s8434",
      text = "Grapple the spear of the north-eastern statue and take the pendant.",
      trackerValue = 16
    },
    { id = "s8435", text = "Look into the bowl.", trackerValue = 17 },
    {
      id = "s8436",
      text = "Enter the western portal (the statues will move out of the way) for a cutscene.",
      trackerValue = 18
    },
    { id = "s8437", text = "Continue conversation with Zanik. (Chat 1)", trackerValue = 19 },
    {
      id = "s8438",
      text = "With Zanik following, go to the north end of Dorgesh-Kaan and up the northern most set of stairs.",
      trackerValue = 20
    },
    { id = "s8439", text = "Go to the largest building (The Council Building)", trackerValue = 21 },
    { id = "s8440", text = "Watch the cutscene. (Chat ~-3-1-~)", trackerValue = 22 },
    {
      id = "s8441",
      text = "Continue conversation with Captain Undak. (Chat 1-4)",
      trackerValue = 23
    },
    {
      id = "s8442",
      text = "Run south of the city, up and over staircases until you reach the agility course.",
      trackerValue = 24
    },
    { id = "s8443", text = "Descend the ladder top and head all the way south.", trackerValue = 25 },
    { id = "s8444", text = "Talk to Zanik. (Chat 4-4-4-4-2-~-4-1)", trackerValue = 26 },
    { id = "s8445", text = "Watch the cutscene. (Chat ~-3)", trackerValue = 27 },
    { id = "s8446", text = "After the cutscene talk to Zanik. (Chat 4)", trackerValue = 28 },
    {
      id = "s8447",
      text = "Talk to Captain Undak for a set of H.A.M. robes. (Chat 1-1)",
      trackerValue = 29
    },
    {
      id = "s8448",
      text = "Prepare for battle, but only wear the H.A.M. robes.",
      trackerValue = 30
    },
    { id = "s8449", text = "Enter the H.A.M. headquarters in Lumbridge.", trackerValue = 31 },
    {
      id = "s8450",
      text = "Talk to Johanhus Ulsbrecht in the centremost of the three southern rooms. (Chat 3-3-3-1)",
      trackerValue = 32
    },
    {
      id = "s8451",
      text = "Before you do, make sure to wear all of the H.A.M. robes",
      trackerValue = 33
    },
    {
      id = "s8452",
      text = "Take off your HAM clothes and talk to Milton in the windmill near the Fishing Guild. (Chat 1-1)",
      trackerValue = 34
    },
    { id = "s8453", text = "Climb down the ladder inside the windmill.", trackerValue = 35 },
    {
      id = "s8454",
      text = "Run directly east through the door, continuing east through stacks of crates.",
      trackerValue = 36
    },
    {
      id = "s8455",
      text = "Talk to the guard next to the prison. (Chat 1-1-3-3)",
      trackerValue = 37
    },
    {
      id = "s8456",
      text = "Enter the main area (back through the doors to the west) and pickpocket Sam.",
      trackerValue = 38
    },
    { id = "s8457", text = "Return to the prison guard. (Chat 1)", trackerValue = 39 },
    { id = "s8458", text = "Enter the prison and take the key, open the gate.", trackerValue = 40 },
    { id = "s8459", text = "Escape with Grubfoot:", trackerValue = 41 },
    { id = "s8460", text = "Talk to the prisoner, Grubfoot. (Chat 4)", trackerValue = 42 },
    { id = "s8461", text = "Run into the kitchen, squeeze through the hole.", trackerValue = 43 },
    { id = "s8462", text = "Open 1 of the 2 doors.", trackerValue = 44 },
    { id = "s8463", text = "Go back through and open the other door as well.", trackerValue = 45 },
    { id = "s8464", text = "Return to Grubfoot. (Chat 1-3)", trackerValue = 46 },
    {
      id = "s8465",
      text = "Stand north of the guard, talk to him to face you and have his back turned. (Chat ~)",
      trackerValue = 47
    },
    { id = "s8466", text = "Talk to Grubfoot in the next room. (Chat 2)", trackerValue = 48 },
    {
      id = "s8467",
      text = "Squeeze into the kitchen. Take the dirty plates from the sink, and wait for the H.A.M. guard to come talk to you. (Chat 1-~)",
      trackerValue = 49
    },
    { id = "s8468", text = "Talk to Grubfoot in the bedroom. (Chat 1)", trackerValue = 50 },
    {
      id = "s8469",
      text = "Exit the east door and run to the big doors north. (Chat 1)",
      trackerValue = 51
    },
    {
      id = "s8470",
      text = "Watch the cutscene and wait for Sigmund to confront you. (Chat 3)",
      trackerValue = 52
    },
    { id = "s8471", text = "Kill Sigmund. (Chat ~)", trackerValue = 53 },
    {
      id = "s8472",
      text = "If Zanik doesn't attack Sigmund, climb up the ladder, then back down.",
      trackerValue = 54
    },
    { id = "s8473", text = "Kill Zanik repeatedly. (Chat 1-3-3-1-2-3-2)", trackerValue = 55 },
    {
      id = "s8474",
      text = "Turn off revolution in combat settings and avoid using bleeds and channelled abilities as they cancel the dialogue forcing you to repeat the phase.",
      trackerValue = 56
    },
    { id = "s8475", text = "Run west for an earthquake.", trackerValue = 57 },
    { id = "s8476", text = "Right click Clear the fallen rocks.", trackerValue = 58 },
    { id = "s8477", text = "Talk to Zanik. (Chat 4-1-2-2-1-1-1-1)", trackerValue = 59 },
    { id = "s8478", text = "Go through the cave and talk to Juna.", trackerValue = 60 },
    { id = "s8479", text = "Run north-west to exit the cave.", trackerValue = 61 },
    {
      id = "s8480",
      text = "Go over the stepping stones and run directly north.",
      trackerValue = 62
    },
    { id = "s8481", text = "Squeeze through the hole.", trackerValue = 63 },
    {
      id = "s8482",
      text = "If you don't have the shortcut unlocked, you'll have to go all the way around towards Lumbridge Castle's Cellar.",
      trackerValue = 64
    },
    {
      id = "s8483",
      text = "If at any point Zanik stops following you, she can be found back at Juna.",
      trackerValue = 65
    },
    { id = "s8484", text = "Right click Follow Kazgar. (Chat 1)", trackerValue = 66 },
    { id = "s8485", text = "Items needed: 2 free inventory spaces", trackerValue = 67 },
    {
      id = "s8486",
      text = "Enter Dorgesh-Kaan and talk to Captain Undak north of the market (between the fountains). (Chat 4-4)",
      trackerValue = 68
    },
    {
      id = "s8487",
      text = "Climb the northern stairs for a cutscene (close the Bandos's Ultimatum screen that pops up). (Chat ~)",
      trackerValue = 69
    },
    {
      id = "s8488",
      text = "Climb back up the stairs, talk to the Goblin scribe. (Chat 1-2-1)",
      trackerValue = 70
    },
    {
      id = "s8489",
      text = "Climb down the stairs and run slightly south-east through a corridor (near the quest start point).",
      trackerValue = 71
    },
    { id = "s8490", text = "Talk to Tegdak in the north room. (Chat 2)", trackerValue = 72 },
    { id = "s8491", text = "Return to the Goblin scribe upstairs. (Chat 1-1)", trackerValue = 73 },
    {
      id = "s8492",
      text = "Exit the city through the bone door north-east, downstairs.",
      trackerValue = 74
    },
    { id = "s8493", text = "Talk to Mistag. (Chat 1)", trackerValue = 75 },
    {
      id = "s8494",
      text = "Return to the city and talk to Oldak north of the bank. (Chat 1-~-1-1)",
      trackerValue = 76
    },
    { id = "s8495", text = "(Chat 2) if invention has been unlocked.", trackerValue = 77 },
    {
      id = "s8496",
      text = "Return to the agility course (south end of Dorgesh-Kaan) - do not climb down the ladder.",
      trackerValue = 78
    },
    {
      id = "s8497",
      text = "Run east to the power station and climb down the stairs",
      trackerValue = 79
    },
    {
      id = "s8498",
      text = ". Talk to Turgall, make sure you have at least 2 free inventory spots . (Chat 2)",
      trackerValue = 80
    },
    {
      id = "s8499",
      text = "Talk to Oldak, now south-east of the market. (Chat 1)",
      trackerValue = 81
    },
    { id = "s8500", text = "Talk to Zanik. (Chat 1-1-3)", trackerValue = 82 },
    {
      id = "s8501",
      text = "Talk to Mernik in the children's nursery north-east upstairs. (Chat 1-1)",
      trackerValue = 83
    },
    {
      id = "s8502",
      text = "Talk to Ambassador Alvijar in the house just north-west. (Chat 2-1)",
      trackerValue = 84
    },
    { id = "s8503", text = "Return to Mernik. (Chat 1-1)", trackerValue = 85 },
    { id = "s8504", text = "Prepare to fight enemies weak to magic", trackerValue = 86 },
    {
      id = "s8505",
      text = ". Talk to Zanik, south-east of the market. (Chat 2)",
      trackerValue = 87
    },
    { id = "s8506", text = "Defeat the Bandos avatar. (Chat 4)", trackerValue = 88 },
    {
      id = "s8507",
      text = "Pick up all 4 parts of the crossbow while killing statues.",
      trackerValue = 89
    },
    { id = "s8508", text = "Use the crossbow pieces on each other. (Chat 5)", trackerValue = 90 },
    { id = "s8509", text = "Kill the avatar again. (Chat 4)", trackerValue = 91 },
    { id = "s8510", text = "Take the avatar's pendant.", trackerValue = 92 },
    { id = "s8511", text = "Talk to Zanik. (Chat 4-4-3-2-3-3)", trackerValue = 93 },
    { id = "s8512", text = "Follow Zanik through the portal.", trackerValue = 94 },
    { id = "s8513", text = "Click the screen to exit cutscene.", trackerValue = 95 },
    { id = "s8514", text = "Quest complete!", trackerValue = 96 }
  },
  spec = "1.0"
}
