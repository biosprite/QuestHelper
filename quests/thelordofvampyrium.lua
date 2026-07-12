return {
  id = "thelordofvampyrium",
  title = "The Lord of Vampyrium",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Attack", level = 75, text = "75 Attack" },
      { skill = "Constitution", level = 75, text = "75 Constitution" },
      { skill = "Construction", level = 79, text = "79 Construction" },
      { skill = "Defence", level = 75, text = "75 Defence" },
      { skill = "Hunter", level = 76, text = "76 Hunter" },
      { skill = "Slayer", level = 78, text = "78 Slayer" },
      { skill = "Strength", level = 75, text = "75 Strength" }
    },
    quests = {
      { title = "The Branches of Darkmeyer" },
      { title = "Priest in Peril" }
    }
  },
  itemsRequired = {
    { name = "Darkmeyer disguise" },
    { id = 13117, name = "Blisterwood weaponry or Ivandis flail" }
  },
  recommended = {
    items = {
      { name = "110 Combat" },
      { id = 21576, name = "Drakan's Medallion" }
    }
  },
  enemies = {
    { name = "Lowerniel Drakan (level 666)" },
    { name = "Venators (level 126)" }
  },
  rewards = {
    other = {
      "XP tome with three 75,000 XP chapters",
      "75,000 Construction XP",
      "50,000 Slayer XP",
      "50,000 Hunter XP",
      "The ability to create new blisterwood weapons",
      "House Drakan vyrewatch disguise",
      "A unique blisterwood weapon",
      "Cosmetic Drakan wings override",
      "Two titles"
    }
  },
  steps = {
    {
      id = "s9385",
      text = "Talk to Vanescula Drakan at the docks south-east of Burgh de Rott. (Chat OK)",
      trackerValue = 0
    },
    { id = "s9386", text = "Board the nearby boat to Icyene graveyard. (Chat 2)", trackerValue = 1 },
    { id = "s9387", text = "Talk to Safalaan.", trackerValue = 2 },
    {
      id = "s9388",
      text = "Solve the ring puzzle by rotating the rings until they turn blue and their markings join together.",
      trackerValue = 3
    },
    {
      id = "s9389",
      text = "Inspect the statue of Queen Efaritay to receive Efaritay's pendant.",
      trackerValue = 4
    },
    { id = "s9390", text = "Talk to Safalaan.", trackerValue = 5 },
    {
      id = "s9391",
      text = "Travel to the Myreque Hideout with Drakan's medallion (Chat 3) , use the Meiyerditch teleport option, and walk into the central room.",
      trackerValue = 6
    },
    {
      id = "s9392",
      text = "After the cutscene, talk to Safalaan in the northern room.",
      trackerValue = 7
    },
    { id = "s9393", text = "Equip your Darkmeyer disguise.", trackerValue = 8 },
    {
      id = "s9394",
      text = "Use your Drakan's medallion to teleport to Darkmeyer (Chat 4)",
      trackerValue = 9
    },
    {
      id = "s9395",
      text = "Talk to Veliaf Hurtz inside the Arboretum. He will not appear until you walk into the central chamber. At this point you are able to craft more types of blisterwood weapons.",
      trackerValue = 10
    },
    {
      id = "s9396",
      text = "Head south-west inside Vanstrom's former mansion. Search the Vyrewatch crate in the large house (Vanstrom's former mansion) south-east of the vyrewatch to obtain Vyrewatch uniforms.",
      trackerValue = 11
    },
    { id = "s9397", text = "Return to Veliaf. (Chat 1)", trackerValue = 12 },
    {
      id = "s9398",
      text = "No items other than the Darkmeyer outfit, House Drakan outfit, Drakan medallion, runes, Ivandis flail, and blisterwood weapons and ammo can be taken to Castle Drakan.",
      trackerValue = 13
    },
    {
      id = "s9399",
      text = "Equip the House Drakan outfit, unequip any weapons, and talk to Vanescula near Overwatch Mornid.",
      trackerValue = 14
    },
    {
      id = "s9400",
      text = "Gain status by going North-west, talk to Lady Nadezhda Shadum. (Chat 4)",
      trackerValue = 15
    },
    { id = "s9401", text = "West, talk to Lord Alexei Jovkai. (Chat 1)", trackerValue = 16 },
    { id = "s9402", text = "East, talk to Lord Mischa Myrmel. (Chat 4)", trackerValue = 17 },
    {
      id = "s9403",
      text = "Shoo all three bats (Though OP Tech only shooed One and got enough Reputation).",
      trackerValue = 18
    },
    { id = "s9404", text = "Talk to Vanescula. (Chat ~-~-~-~)", trackerValue = 19 },
    {
      id = "s9405",
      text = "Exit your cell and unlock the five other cells. Make sure you talk to the Myreque while doing this or the portcullis will not open.",
      trackerValue = 20
    },
    {
      id = "s9406",
      text = "Go to the next chamber and solve the ring puzzle. This is similar to the earlier puzzle with the addition that rotating a ring causes the smaller, adjacent ring to rotate as well. Rotating the centre ring causes the outer ring to rotate.",
      trackerValue = 21
    },
    { id = "s9407", text = "Start from the outside and work your way in.", trackerValue = 22 },
    { id = "s9408", text = "Go to the next chamber and talk to Safalaan.", trackerValue = 23 },
    {
      id = "s9409",
      text = "Go up the stairs and leave the dungeon. Go to the eastern room and take all the mysterious jerky you are able to from the butchery table.",
      trackerValue = 24
    },
    {
      id = "s9410",
      text = "Eat to full health, you can take more after eating.",
      trackerValue = 25
    },
    { id = "s9411", text = "Talk to Vanescula and Mornid in the western room.", trackerValue = 26 },
    {
      id = "s9412",
      text = "Go to the southern room and investigate each blood lock Use the image at this step for the correct matches. DO NOT FOLLOW THE RED BOX IF IT SHOWS.",
      trackerValue = 27
    },
    {
      id = "s9413",
      text = "Unlock the tithing door and escape through the cellar exit.",
      trackerValue = 28
    },
    { id = "s9414", text = "Enter the tunnel and Lowerniel Drakan will appear.", trackerValue = 29 },
    {
      id = "s9415",
      text = "If you die at any point you will continue from where you died at or just before. You may not bring any potions in, but you can drink them for the potion's effect and then enter. If you log out, you will be returned to Darkmeyer, and to return to the quest go west and enter the gatehouse doors. You will be returned to the last room you were in.",
      trackerValue = 30
    },
    {
      id = "s9416",
      text = "Vandalise the Statue of Lord Drakan to obtain a statue spear (if the option to vandalise doesn't appear then enter the east door for a cutscene).",
      trackerValue = 31
    },
    { id = "s9417", text = "Brace the entrance door.", trackerValue = 32 },
    {
      id = "s9418",
      text = "Defeat the venator and climb the stairs. (READ AHEAD BEFORE CLIMBING STAIRS!!)",
      trackerValue = 33
    },
    {
      id = "s9419",
      text = "Defeat the venator if time runs out and one appears.",
      trackerValue = 34
    },
    {
      id = "s9420",
      text = "When you climb the stairs a timer will start. You will need to smash furniture and collect debris to barricade the windows. If you don't succeed before the timer runs out, a venator will attack.",
      trackerValue = 35
    },
    {
      id = "s9421",
      text = "Smash 2 tables and 3 chairs and collect 9 furniture debris. Barricade the three windows.",
      trackerValue = 36
    },
    {
      id = "s9422",
      text = "You can collect 3 extra debris from smashing the remaining chairs in this room to make subsequent rooms easier.",
      trackerValue = 37
    },
    {
      id = "s9423",
      text = "Unlock the blood lock and enter the second room. Another timer will start.",
      trackerValue = 38
    },
    {
      id = "s9424",
      text = "Smash the table. You should have 6 furniture debris.",
      trackerValue = 39
    },
    { id = "s9425", text = "Barricade the two windows.", trackerValue = 40 },
    {
      id = "s9426",
      text = "Defeat the venator if time runs out and one appears.",
      trackerValue = 41
    },
    { id = "s9427", text = "Unlock the blood lock and enter the third room.", trackerValue = 42 },
    { id = "s9428", text = "Lift the table.", trackerValue = 43 },
    { id = "s9429", text = "Defeat the venator.", trackerValue = 44 },
    { id = "s9430", text = "Lift the table.", trackerValue = 45 },
    { id = "s9431", text = "Unlock the blood lock and enter the fourth room.", trackerValue = 46 },
    {
      id = "s9432",
      text = "Barricade the two windows. Defeat the venator if time runs out and one appears.",
      trackerValue = 47
    },
    {
      id = "s9433",
      text = "Solve the puzzle by making the following moves (if you mess up, you can reset the puzzle by talking to Polmafi)",
      trackerValue = 48
    },
    { id = "s9434", text = "Rotate ring 'A' clockwise once.", trackerValue = 49 },
    { id = "s9435", text = "Rotate ring 'B' clockwise twice.", trackerValue = 50 },
    { id = "s9436", text = "Rotate ring 'C' clockwise twice.", trackerValue = 51 },
    { id = "s9437", text = "Rotate ring 'D' clockwise three times.", trackerValue = 52 },
    { id = "s9438", text = "Rotate ring 'E' clockwise once.", trackerValue = 53 },
    { id = "s9439", text = "Climb upstairs.", trackerValue = 54 },
    { id = "s9440", text = "Second and third floors", trackerValue = 55 },
    { id = "s9441", text = "Talk to Veliaf.", trackerValue = 56 },
    {
      id = "s9442",
      text = "Climb the stairs on both sides and open the blood valves in each room.",
      trackerValue = 57
    },
    {
      id = "s9443",
      text = "After defeating the venator in the western room, check on Ivan.",
      trackerValue = 58
    },
    {
      id = "s9444",
      text = "Back on the 3rd floor^([US]), enter the northern door and open the blood valve.",
      trackerValue = 59
    },
    {
      id = "s9445",
      text = "Solve the puzzle by making the following moves (if you mess up, you can reset the puzzle by talking to Polmafi)",
      trackerValue = 60
    },
    { id = "s9446", text = "Rotate ring A anticlockwise once.", trackerValue = 61 },
    { id = "s9447", text = "Rotate ring B clockwise three times.", trackerValue = 62 },
    { id = "s9448", text = "Rotate ring C clockwise once.", trackerValue = 63 },
    { id = "s9449", text = "Rotate ring D anticlockwise three times.", trackerValue = 64 },
    { id = "s9450", text = "Rotate ring E anticlockwise three times.", trackerValue = 65 },
    {
      id = "s9451",
      text = "Before entering the fight you can use stat-boosting potions and prayer restoration potions to make the fight easier, but these items cannot be brought to the fight.",
      trackerValue = 66
    },
    {
      id = "s9452",
      text = "Climb the stairs in the ring puzzle room and prepare to fight Lowerniel Drakan.",
      trackerValue = 67
    },
    {
      id = "s9453",
      text = "Kill the three venators. (Note: you can stand behind Vertida, Veliaf and Safalaan when attacking each of the venators and they won't attack you, saving you from needing to eat)",
      trackerValue = 68
    },
    { id = "s9454", text = "Fight Lowerniel Drakan.", trackerValue = 69 },
    {
      id = "s9455",
      text = "Run away from bombs which appear after he says \"Ha ha ha!\".",
      trackerValue = 70
    },
    {
      id = "s9456",
      text = "When he says things like \"Still trying to run?\" or \"You think you can escape?\" use Anticipation to avoid being stunned and dealt high damage.",
      trackerValue = 71
    },
    { id = "s9457", text = "Fight Lowerniel Drakan again.", trackerValue = 72 },
    {
      id = "s9458",
      text = "When he says \"Fear me!\" and transforms into a cloud of dust, run away from the cloud.",
      trackerValue = 73
    },
    {
      id = "s9459",
      text = "When he says \"Embrace darkness\", stand within the sphere of lightning surrounding Safalaan.",
      trackerValue = 74
    },
    {
      id = "s9460",
      text = "When he says \"Graaah!\", use Anticipation or Freedom if you get stunned.",
      trackerValue = 75
    },
    {
      id = "s9461",
      text = "Jump into the portal and fight Lowerniel Drakan again - he will use the same attacks as in the previous fights.",
      trackerValue = 76
    },
    {
      id = "s9462",
      text = "Talk to Lowerniel Drakan and then fight him for the final time.",
      trackerValue = 77
    },
    {
      id = "s9463",
      text = "Avoid bombs as before. Move away from him when he is doing a special attack (rapid melee attacks) to avoid taking damage. Select the \"finish\" option on Lowerniel Drakan.",
      trackerValue = 78
    },
    { id = "s9464", text = "Talk to Ivan. Cutscene will follow.", trackerValue = 79 },
    { id = "s9465", text = "Talk to Ivan again. (Chat 1)", trackerValue = 80 },
    {
      id = "s9466",
      text = "Go to Varrock Palace and talk to King Roald. (Chat 1)",
      trackerValue = 81
    },
    { id = "s9467", text = "Quest complete!", trackerValue = 82 },
    {
      id = "s9468",
      text = "Start In Memory of the Myreque (miniquest) now by talking to Veliaf Hurtz north-west of the Canifis lodestone.",
      trackerValue = 83
    }
  },
  spec = "1.0"
}
