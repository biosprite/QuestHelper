return {
  id = "riverofblood",
  title = "River of Blood",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Attack", level = 78, text = "78 Attack" },
      { skill = "Constitution", level = 80, text = "80 Constitution" },
      { skill = "Firemaking", level = 76, text = "76 Firemaking" },
      { skill = "Fletching", level = 75, text = "75 Fletching" },
      { skill = "Herblore", level = 80, text = "80 Herblore" },
      { skill = "Magic", level = 78, text = "78 Magic" },
      { skill = "Mining", level = 72, text = "72 Mining" },
      { skill = "Ranged", level = 78, text = "78 Ranged" }
    },
    quests = {
      { title = "The Lord of Vampyrium" },
      { title = "The Branches of Darkmeyer" },
      { title = "The Darkness of Hallowvale" },
      { title = "Legacy of Seergaze" },
      { title = "In Aid of the Myreque" },
      { title = "Defender of Varrock" },
      { title = "The Knight's Sword" },
      { title = "Shield of Arrav" },
      { title = "Family Crest" },
      { title = "What Lies Below" },
      { title = "All Fired Up" },
      { title = "Priest in Peril" }
    },
    other = {
      { text = "Claim Kudos from Historian Minas in Varrock Museum for completing Shield of Arrav" }
    }
  },
  itemsRequired = {
    { name = "Guthix balance potion or flask (any dose)" },
    { name = "Super restore (3)" },
    { name = "Any weapon that can harm Vampyres (e.g. Blisterwood weaponry)" },
    { id = 45459, name = "3 Steel med helms" },
    { id = 45462, name = "3 Steel platebodies" },
    { id = 45460, name = "3 Steel platelegs" },
    { id = 35695, name = "2 Blisterwood sickles" },
    { id = 21582,
      name = "Blisterwood polearm (Craft another one if you want to use the polearm for combat. This one will be given to an NPC)"
    },
    { id = 21600, name = "3 Blisterwood logs" },
    { id = 2952, name = "Wolfbane (obtainable during the quest)" },
    { id = 35710, name = "Sunspear (obtainable during the quest)" }
  },
  recommended = {
    items = {
      { name = "65 Agility for Paterdomus to Morytania shortcut" },
      { name = "100 Combat" },
      "darkmeyerOutfit",
      { id = 29742, name = "Invitation box or Skeletal horror Teleport for easy teleport to Paterdomus" },
      { id = 21576, name = "Drakan's medallion" },
      { id = 4251, name = "Ectophial" },
      { name = "Fang of Mohegan (if owned) for teleport to Nature Grotto" },
      { name = "Food and armour" }
    }
  },
  enemies = {
    { name = "3 Vyrewatch (level 70)" },
    { name = "10 Monks of Zamorak (level 23)" },
    { name = "Zamorakian leader (level 98)" },
    { name = "Zamorakian bodyguard (level 98)" },
    { name = "3 Feral vampyres (level 89)" },
    { name = "Wyrd (level 117)" },
    { name = "3x Vampyre juvinates (level 84)" },
    { name = "7x Skeleton Hellhounds (level 56)" }
  },
  rewards = {
    other = {
      "XP tome with three 75,000 XP chapters",
      "75,000 Herblore XP",
      "50,000 Firemaking XP",
      "50,000 Fletching XP",
      "50,000 Mining XP",
      "Reforged (augmentable) Sunspear",
      "Talk to Vanescula on Castle Drakan's roof to learn the secrets of haemalchemical blood essences"
    }
  },
  steps = {
    {
      id = "s6903",
      text = "Items needed: 3 steel med helms, 3 steel platebodies, 3 steel platelegs, 2 blisterwood sickles, blisterwood polearm, blisterwood logs, super restore (3), Guthix balance, Ectophial, food/armour",
      trackerValue = 0
    },
    { id = "s6904", text = "Talk to King Roald in Varrock Castle. (Chat 1-OK)", trackerValue = 1 },
    {
      id = "s6905",
      text = "Reclaim the wolfbane dagger if you had previously destroyed it from Drezel. Talk to Drezel under Paterdomus Temple west of Canifis.(Chat 2-~)",
      trackerValue = 2
    },
    { id = "s6906", text = "Talk to Aeonisig by the Paterdomus Beacon.", trackerValue = 3 },
    { id = "s6907", text = "Defeat the 3 Vyrewatches.", trackerValue = 4 },
    { id = "s6908", text = "Talk to Aeonisig. (Chat ~-4)", trackerValue = 5 },
    {
      id = "s6909",
      text = "Talk to Captain Rovin near the temple to supply him with armour.",
      trackerValue = 6
    },
    { id = "s6910", text = "Kill all Zamorak monks in the temple.", trackerValue = 7 },
    {
      id = "s6911",
      text = "Kill the Zamorakian leader and bodyguard on the top floor. They use abilities (Bring Food)",
      trackerValue = 8
    },
    { id = "s6912", text = "Return and talk to Aeonisig. (Chat ~)", trackerValue = 9 },
    { id = "s6913", text = "Return and talk to Drezel. (Chat 2)", trackerValue = 10 },
    {
      id = "s6914",
      text = "If the trapdoor isn't open, use the Temple Library key on the keyhole. Make sure you talk to Drezel again if you don't receive a key the first time you talk to him.",
      trackerValue = 11
    },
    { id = "s6915", text = "Climb-down the trapdoor.", trackerValue = 12 },
    {
      id = "s6916",
      text = "Pull 7 books off the bookcases in the correct order until you find the Blood of the Covenant. Use Image at step for Book Order.",
      trackerValue = 13
    },
    { id = "s6917", text = "Read the book.", trackerValue = 14 },
    { id = "s6918", text = "Climb-up the ladder.", trackerValue = 15 },
    { id = "s6919", text = "Talk to Ivan Strom.", trackerValue = 16 },
    {
      id = "s6920",
      text = "Enter the trapdoor behind Canifis pub, search the wall and take the first entrance to the east.",
      trackerValue = 17
    },
    {
      id = "s6921",
      text = "If players are taken to Mort'ton they need to go to the Temple Trekking noticeboard next to the temple west of Canifis, click on the medium NPC and on the right hand side, they'll see the NPC with level 99, which is rewarded with the ability to toggle a shortcut from the trapdoor.",
      trackerValue = 18
    },
    {
      id = "s6922",
      text = "After toggling it the door will function as normal or the boat can be taken back to the swamp and run to the cellar doors from here to access the tomb without toggling the function.",
      trackerValue = 19
    },
    {
      id = "s6923",
      text = "Use a Guthix balance on the tomb and open it. (Chat 1)",
      trackerValue = 20
    },
    {
      id = "s6924",
      text = "Open the scroll case and read the Scroll of Balance.",
      trackerValue = 21
    },
    {
      id = "s6925",
      text = "Burn a Blisterwood log and take the ashes. They spawn immediately upon lighting the fire.",
      trackerValue = 22
    },
    {
      id = "s6926",
      text = "Grind the Silvthril bar at the ectofuntus grinder. (Chat 1)",
      trackerValue = 23
    },
    {
      id = "s6927",
      text = "Use the Silvthril dust on the Altar of Nature in the Nature Grotto.",
      trackerValue = 24
    },
    {
      id = "s6928",
      text = "Use any of the three ingredients on a Super restore (3) to make a Super Guthix balance potion. Keep the Ivandis's serum in your inventory for later use.",
      trackerValue = 25
    },
    {
      id = "s6929",
      text = "Items needed: Super Guthix balance, blisterwood weapon, food, and combat supplies for battle with a Level 117 Wyrd Talk to Drezel. (Chat 2)",
      trackerValue = 26
    },
    {
      id = "s6930",
      text = "Pour the Super Guthix balance into the well in the main room to the west.",
      trackerValue = 27
    },
    {
      id = "s6931",
      text = "Talk to Aeonisig south of the church. You can use the invitation box to get there. Otherwise, exit the building on the west side and head towards the beacon. He is at the bottom of the stairs. If you have not armed the guards (Chat 3-2-~-1-3) else chat (3)",
      trackerValue = 28
    },
    { id = "s6932", text = "Talk to Vanescula on the bridge. (Chat ~-~)", trackerValue = 29 },
    {
      id = "s6933",
      text = "Use the agility shortcut to the east if you have 65 Agility.",
      trackerValue = 30
    },
    { id = "s6934", text = "Kill the feral vampyres.", trackerValue = 31 },
    {
      id = "s6935",
      text = "Kill the Wyrd while stepping away from its special attacks",
      trackerValue = 32
    },
    {
      id = "s6936",
      text = ". The Sonic Wave attack deals 7,500 damage when praying melee. Otherwise, it will deal 15,000 damage. This can be avoided by stepping at least two squares back. It is also important to note that if you step off the bridge at any time you will have to redo the fight.",
      trackerValue = 33
    },
    {
      id = "s6937",
      text = "Talk to Ivan Strom on the bridge over the salve river.",
      trackerValue = 34
    },
    {
      id = "s6938",
      text = "Items needed: Sunspear, wolfbane dagger, blisterwood logs, Ivandis's serum, food/armour and 1 free backpack space. optionally vampyre disguise",
      trackerValue = 35
    },
    {
      id = "s6939",
      text = "Travel to Burgh de Rott via Drakan's medallion. (Chat 2)",
      trackerValue = 36
    },
    {
      id = "s6940",
      text = "Travel on the boat south of Burgh de Rott to the Icyene graveyard. (Chat 2)",
      trackerValue = 37
    },
    { id = "s6941", text = "Talk to Efaritay.", trackerValue = 38 },
    { id = "s6942", text = "Inspect the northern crypt, and take the pendant.", trackerValue = 39 },
    { id = "s6943", text = "Talk to Efaritay.", trackerValue = 40 },
    {
      id = "s6944",
      text = "Craft a Blisterwood shaft from blisterwood logs then use the shaft on the sunspear with the wolfbane dagger and blisterwood shaft in your inventory.",
      trackerValue = 41
    },
    { id = "s6945", text = "Talk to Efaritay.", trackerValue = 42 },
    {
      id = "s6946",
      text = "Teleport to the Meiyerditch Laboratories via Drakan's medallion. (Chat 5)",
      trackerValue = 43
    },
    { id = "s6947", text = "Talk to Sarius.", trackerValue = 44 },
    {
      id = "s6948",
      text = "Run through the tunnel to the room with the Mutated Bloodveld.",
      trackerValue = 45
    },
    {
      id = "s6949",
      text = "Take the book from the research table on the north side and read it.",
      trackerValue = 46
    },
    { id = "s6950", text = "Talk to Sarius.", trackerValue = 47 },
    { id = "s6951", text = "Climb the stairs and run north-west into the mine.", trackerValue = 48 },
    {
      id = "s6952",
      text = "With your vampyre disguise on, talk to a guard about the refinery. (if you don't have your disguise on you must manually fill the cart up with 15 ores yourself)",
      trackerValue = 49
    },
    { id = "s6953", text = "Talk to one of the Juvinate guards. (Chat 1)", trackerValue = 50 },
    { id = "s6954", text = "Push the cart.", trackerValue = 51 },
    { id = "s6955", text = "Kill the juvinates.", trackerValue = 52 },
    { id = "s6956", text = "Open the 5 cell doors.", trackerValue = 53 },
    { id = "s6957", text = "Run north and talk to Emilia. (Chat 5)", trackerValue = 54 },
    { id = "s6958", text = "Talk to Sorin. (Chat 4)", trackerValue = 55 },
    { id = "s6959", text = "Talk to Ileana. (Chat 3)", trackerValue = 56 },
    { id = "s6960", text = "Talk to Razvan. (Chat 2)", trackerValue = 57 },
    { id = "s6961", text = "Talk to Florin. (Chat 1)", trackerValue = 58 },
    {
      id = "s6962",
      text = "Tithe the Shadum blood lock located on the south western part of the wall. (Chat 6)",
      trackerValue = 59
    },
    {
      id = "s6963",
      text = "Note: Make sure you are well equipped for this fight as it is long. (Bring Food, Potions, Enhancing Potions)",
      trackerValue = 60
    },
    {
      id = "s6964",
      text = "Extract the Refined daeyalt from the refined daeyalt mine.",
      trackerValue = 61
    },
    { id = "s6965", text = "Inspect the rejuvenation tank.", trackerValue = 62 },
    { id = "s6966", text = "Climb the stairs and talk to Safalaan.", trackerValue = 63 },
    { id = "s6967", text = "Kill the Skeleton Hellhounds.", trackerValue = 64 },
    { id = "s6968", text = "Climb the stairs.", trackerValue = 65 },
    {
      id = "s6969",
      text = "Go to the library room (the room accessed from the small corridor to the east) and take the bottle of holy water from the table. Continue east.",
      trackerValue = 66
    },
    {
      id = "s6970",
      text = "Throw the bottle of holy water on Harold and climb the stairs.",
      trackerValue = 67
    },
    { id = "s6971", text = "Cut a log from the blisterwood tree.", trackerValue = 68 },
    { id = "s6972", text = "Light the firepit in front of the Stone of Jas.", trackerValue = 69 },
    { id = "s6973", text = "Roll the barrel of gunpowder.", trackerValue = 70 },
    { id = "s6974", text = "Unlock the blood seal in the northern room.", trackerValue = 71 },
    { id = "s6975", text = "Climb the stairs.", trackerValue = 72 },
    { id = "s6976", text = "Kill Safalaan with the Sunspear.", trackerValue = 73 },
    {
      id = "s6977",
      text = "If you die, you will respawn safely in Darkmeyer, you can enter the boss fight again through the Gatehouse to the west. (This is a safe death for Hardcore Ironmen)",
      trackerValue = 74
    },
    { id = "s6978", text = "Talk to Efaritay.", trackerValue = 75 },
    {
      id = "s6979",
      text = "Use the daeyalt and Ivandis' serum on Safalaan's blood.",
      trackerValue = 76
    },
    { id = "s6980", text = "Talk to Efaritay.", trackerValue = 77 },
    {
      id = "s6981",
      text = "Pour the extreme Guthix balance potion into the Paterdomus well.",
      trackerValue = 78
    },
    { id = "s6982", text = "Talk to Vanescula on the bridge.", trackerValue = 79 },
    {
      id = "s6983",
      text = "Watch the cutscene and then talk to Vanescula once more.",
      trackerValue = 80
    },
    { id = "s6984", text = "Talk to King Roald. (Chat 1)", trackerValue = 81 },
    { id = "s6985", text = "Quest complete!", trackerValue = 82 }
  },
  spec = "1.0"
}
