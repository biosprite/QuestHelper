return {
  id = "ritualofthemahjarrat",
  title = "Ritual of the Mahjarrat",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Agility", level = 77, text = "77 Agility" },
      { skill = "Crafting", level = 76, text = "76 Crafting" }
    },
    quests = {
      { title = "The Temple at Senntisten" },
      { title = "While Guthix Sleeps" },
      { title = "Hazeel Cult" },
      { title = "Enakhra's Lament" },
      { title = "The Slug Menace" },
      { title = "A Fairy Tale II: Cure a Queen" },
      { title = "A Tail of Two Cats" },
      { title = "Fight Arena" },
      { title = "Cabin Fever" }
    },
    other = {
      { text = "125 Kudos" },
      { text = "Ability to enter the Warriors' Guild" },
      { text = "76 Mining Mining" }
    }
  },
  itemsRequired = {
    { id = 4657, name = "Ring of visibility" },
    { id = 954, name = "Rope" },
    { id = 952, name = "Spade (Can be acquired during the quest; the one on your tool belt will not work)" },
    { oneOf = { { id = 4677, name = "Catspeak amulet" }, { id = 20064, name = "cramulet" } }, name = "Catspeak amulet (e) or cramulet" }
  },
  recommended = {
    items = {
      { id = 1540, name = "Anti-dragon shield or an equivalent protection against dragonfire" },
      { name = "Activated Falador lodestone" },
      {
        name = "A Dig Site pendant, Varrock Teleport or the Archaeology journal to get to the digsite easily."
      },
      { id = 3105, name = "Rock climbing boots" },
      { name = "Combat gear and food" },
      { name = "Super energy potions" }
    }
  },
  enemies = {
    { name = "Armoured zombie (level 84)" },
    { name = "General Khazard (level 105)" },
    { name = "2 Enhanced ice titans (level 140)" },
    { name = "2 Ice demons (level 140)" },
    { name = "4 Armoured zombies (level 91)" },
    {
      name = "Glacor + Sapping glacyte, Unstable glacyte and Enduring glacyte (level 112, optional but recommended)"
    }
  },
  rewards = {
    other = {
      "110,000 Agility XP",
      "40,000 Crafting XP",
      "40,000 Mining XP",
      "3x 80,000 XP lamps",
      "Ability to fight a new Barrows brother and gain new Barrows equipment",
      "Access to mine banite ore, the lunar spell Tune Banite Ore, and the ability to make bane arrows and bolts",
      "Ability to gain combat bonuses in certain areas",
      "Ability to fight glacors",
      "Ability to runecraft Armadyl Runes",
      "Ability to create an Armadyl battle staff to enhance the Storm of Armadyl spell",
      "Access to an extra 3,000 Prayer XP from Arrav on the plateau"
    }
  },
  steps = {
    {
      id = "s6814",
      info = { "If you haven't completed Quiet Before the Swarm then (Chat 1-3-OK)" },
      text = "Talk to Sir Tiffy Cashien in Falador Park about the Ritual of the Mahjarrat. (Chat 2-3-OK)",
      trackerValue = 0
    },
    { id = "s6815", text = "Accept the teleport. (Chat 1-1)", trackerValue = 1 },
    {
      id = "s6816",
      text = "Talk to Sir Tendeth in the southern pub on Mos Le'Harmless. (Chat 1)",
      trackerValue = 2
    },
    { id = "s6817", text = "Talk to Sir Tendeth again after the cutscene.", trackerValue = 3 },
    {
      id = "s6818",
      text = "Talk to the injured pirates outside and other pirates outside.",
      trackerValue = 4
    },
    {
      id = "s6819",
      info = {
        "It is highly recommended to have auto-retaliate off for this portion of the quest.",
        "Minimum graphics may also make it easier to see the safe areas. Un-muting the game's music can also be helpful.",
        "The game will play a more ominous sound track as you are moving out of cover.",
        "When using this audio cue, make sure the ominous music is gone before moving back out of cover.",
        "Surge, the Magic ability may be used.",
        "The music will change when you are not behind cover.",
        "If hit by a fireball, heal by entering the nearby bank.",
        "Remaining in the open for too long will cause a fireball to do damage and reset the player to the town gates.",
        "If you misclick while going through the dialogue during the cutscene, you will exit it."
      },
      text = "Using the western side of the trees as cover and following the burnt areas, head to the east side of the island.",
      trackerValue = 5
    },
    {
      id = "s6820",
      text = "Hide west of tropical trees and jungle grass with the examine Looks good for hiding in.... Once north of Trouble Brewing, trees must be used.",
      trackerValue = 6
    },
    {
      id = "s6821",
      text = "Take one step to the west then step back behind the tree to re-trigger the cutscene if you accidently exited it.",
      trackerValue = 7
    },
    { id = "s6822", text = "After the cutscene, report back to Sir Tiffy.", trackerValue = 8 },
    {
      id = "s6823",
      info = { "If you have completed Quiet before the Swarm then (Chat 2-3)" },
      text = "Talk to Sir Tiffy and explain the situation to him. (Chat 1-3)",
      trackerValue = 9
    },
    { id = "s6824", text = "Talk to Lady Table or Sir Tiffy.(Chat 1-2-1-3)", trackerValue = 10 },
    { id = "s6825", text = "Use the Catspeak Amulet to find Bob.", trackerValue = 11 },
    { id = "s6826", text = "Once found, ask him for his collar.", trackerValue = 12 },
    { id = "s6827", text = "Study Bob's collar — the back, too!", trackerValue = 13 },
    {
      id = "s6828",
      text = "Go through any fairy ring, dial DIR and teleport to the Gorak Plane.",
      trackerValue = 14
    },
    {
      id = "s6829",
      text = "Right-click on the fairy ring and click \"Select Destination\", dial AKS and teleport to Kethsi.",
      trackerValue = 15
    },
    {
      id = "s6830",
      text = "Head north-west and search the rubble west of the mural to get Tetrahedron 4.",
      trackerValue = 16
    },
    { id = "s6831", text = "Go south-east and climb up the ramp.", trackerValue = 17 },
    {
      id = "s6832",
      info = { "Press the up arrow once to submit your puzzle solution." },
      text = "Use Bob's collar on the wall design and solve the puzzle by positioning Bob's collar.",
      trackerValue = 18
    },
    {
      id = "s6833",
      text = "Investigate the Wall Design to get Tetrahedron 1, Statue arm, Note to you, Note to Robert and Robert's necklace. Robert's necklace has no purpose in the quest and may be destroyed or banked.",
      trackerValue = 19
    },
    { id = "s6834", text = "Go south-west and jump across the ledge.", trackerValue = 20 },
    { id = "s6835", text = "Use the Statue arm on the statue.", trackerValue = 21 },
    {
      id = "s6836",
      text = "Cross the fallen spire that appears and go down the ladder.",
      trackerValue = 22
    },
    { id = "s6837", text = "Go east and up the wall jump.", trackerValue = 23 },
    { id = "s6838", text = "Climb the wall to the west.", trackerValue = 24 },
    { id = "s6839", text = "Use the swing pole to the north.", trackerValue = 25 },
    { id = "s6840", text = "Walk across the beam.", trackerValue = 26 },
    { id = "s6841", text = "Jump east over the gap.", trackerValue = 27 },
    { id = "s6842", text = "Jump from the floor to the south.", trackerValue = 28 },
    { id = "s6843", text = "Go down the southern ladder twice.", trackerValue = 29 },
    { id = "s6844", text = "Squeeze through the pipe to the north.", trackerValue = 30 },
    {
      id = "s6845",
      text = "Use a pickaxe to mine the rocks or right-click and choose mine if using the pickaxe on your tool belt.",
      trackerValue = 31
    },
    {
      id = "s6846",
      text = "Climb the nearby wall and run across the walls to the west. If you fail either wall run or the handholds, go back to the pipe.",
      trackerValue = 32
    },
    {
      id = "s6847",
      text = "Climb across the handholds then go down the ladder.",
      trackerValue = 33
    },
    {
      id = "s6848",
      text = "Go east (along the northern coast) and search the rubble to find Tetrahedron 3 and a strange device.",
      trackerValue = 34
    },
    {
      id = "s6849",
      text = "Go back up the ladder twice and jump from the floor to the south.",
      trackerValue = 35
    },
    {
      id = "s6850",
      info = { "Grab the nearby spade if you didn't have one with you." },
      text = "Slide down the roof to the south",
      trackerValue = 36
    },
    { id = "s6851", text = "Walk across the plank to the south.", trackerValue = 37 },
    { id = "s6852", text = "Search the rubble to find Tetrahedron 2.", trackerValue = 38 },
    {
      id = "s6853",
      text = "Once all four tetrahedrons are collected, go down the stairs north of the area where Tetrahedron 2 was located.",
      trackerValue = 39
    },
    {
      id = "s6854",
      text = "Use each tetrahedron on an indentation (on the walls close to the entrance)",
      trackerValue = 40
    },
    {
      id = "s6855",
      text = "Check the quest journal for the code that must be found.",
      trackerValue = 41
    },
    {
      id = "s6856",
      text = "Find the coordinates received and dig there with a spade to receive a Kethsian key. The strange device tells you your current location.",
      trackerValue = 42
    },
    {
      id = "s6857",
      text = "Go back to the dungeon and through the door to the south.",
      trackerValue = 43
    },
    {
      id = "s6858",
      info = { "Optional: Search the south-east bookcase for the tune banite ore scroll." },
      text = "Search the southern bookcase for Dathana's message.",
      trackerValue = 44
    },
    {
      id = "s6859",
      info = { "If you have completed Quiet before the Swarm then (Chat 2)" },
      text = "Read the message, then take it to Sir Tiffy. (Chat 1)",
      trackerValue = 45
    },
    {
      id = "s6860",
      text = "Go to the White Knights' Castle and talk to either Idria, Thaerisk Cemphier, or Akrisae. (Chat 3-1-2-3)",
      trackerValue = 46
    },
    {
      id = "s6861",
      text = "Go to the north-eastern Varrock Dig Site winch, climb down and talk to Azzanadra. Ask him about the quest. (Chat 1)",
      trackerValue = 47
    },
    {
      id = "s6862",
      text = "From the Rellekka Hunter area take the canoe to the Mahjarrat Ritual Site Cavern, then squeeze-past the ice block to the east. This allows one to skip the Wilderness.",
      trackerValue = 48
    },
    {
      id = "s6863",
      text = "At Ghorrock, jump over the pillar to the south (it is outside of the building, look for the red line on the dark bottom part) then go through the tunnel.",
      trackerValue = 49
    },
    {
      id = "s6864",
      text = "Avoid the undead Broavs or the player will get thrown into Zemouregal's dungeon. To escape, search the bed and lift up the tiles to the east of the cell. Enter the tunnel to escape.",
      trackerValue = 50
    },
    {
      id = "s6865",
      info = { "Northern Beacon: Run west from the ice entrance at the north of the plateau. Place the beacon on the closest tree.", "Southern Beacon: Run directly south, and place the second beacon in the tree south-south-west of the ritual stone. If this is done correctly, you should have a message saying the south beacon is opposite the northern beacon.", "Arrav's Heart: Place Arrav's heart in the rocks south of the ritual stone. The site is several paces north of the marker and just a pace or two east. If you cannot place the heart in a pile of rocks, you are at the wrong place.", "Western Beacon: Run up the west side of the plateau until you find a tree just north of a central line. Place the beacon here. Using the tree just south of the central line will not work.", "Eastern Beacon: Run straight east and place the beacon on the tree directly opposite the western tree. You should have a message saying the east beacon is directly opposite the west beacon.", "Go to the north-west corner of the plateau and look for an Overhanging Tree above the Cavern entrance. Use a rope on it to create a rope climb from the beach to the plateau, turning it into a Snow-covered Tree with an attached rope. This will be used for your allies to climb to the ritual. (From now on, you can also use the rope yourself to get between the canoe landing site and the plateau without having to go past the dragons around Ghorrock.)" },
      text = "Several items will need to be placed around the ritual site found in the Additional Information section.",
      trackerValue = 51
    },
    {
      id = "s6866",
      text = "Head to Zemouregal's fort which is south-west of the ritual site.",
      trackerValue = 52
    },
    {
      id = "s6867",
      text = "Kill the Armoured zombie outside of the main entrance and pick up the Code key and Decoder strips.",
      trackerValue = 53
    },
    {
      id = "s6868",
      info = { "An example of the puzzle is found at this step. The code reads EIHC, thus the final strip must be placed on the C, revealing that the number is 2." },
      text = "Read the code key and open the main entrance by obtaining the code from the key and strips.",
      trackerValue = 54
    },
    {
      id = "s6869",
      text = "Go through the front door and search the crate by the north-eastern weapon rack for the storeroom's Code key.",
      trackerValue = 55
    },
    {
      id = "s6870",
      text = "Read it and use it to open the storeroom door to the west in the same manner as the front entrance.",
      trackerValue = 56
    },
    {
      id = "s6871",
      text = "In the northern part of the storeroom, search the crates (2 empty spaces required).",
      trackerValue = 57
    },
    { id = "s6872", text = "Read the Heart magic notes.", trackerValue = 58 },
    {
      id = "s6873",
      text = "Exit the room, head up the western stairs, and try to open the southern door to listen to Zemouregal and Sharathteerk.",
      trackerValue = 59
    },
    {
      id = "s6874",
      text = "Head back downstairs, then go up the eastern stairs. Use the previously acquired Code key to enter the reliquary.",
      trackerValue = 60
    },
    {
      id = "s6875",
      text = "Smash the black stone in the southern half of the room.",
      trackerValue = 61
    },
    {
      id = "s6876",
      text = "Exit the fortress and head to the south-eastern part of the ritual site.",
      trackerValue = 62
    },
    { id = "s6877", text = "Talk to Movario. (Chat 1-1)", trackerValue = 63 },
    {
      id = "s6878",
      text = "With the ring of visibility equipped, run west from Movario along southern wall of the site to find a shadow pedestal.",
      trackerValue = 64
    },
    {
      id = "s6879",
      text = "Go back inside the centre of the Ghorrock Castle courtyard (past the dragons), and climb the western stairs next to the statue of Khazard.",
      trackerValue = 65
    },
    { id = "s6880", text = "Go east and climb down the stairs.", trackerValue = 66 },
    { id = "s6881", text = "Scale the Damaged Wall next to the door.", trackerValue = 67 },
    {
      id = "s6882",
      text = "Run past the smashed pedestal, and climb down the smashed rampart on west side of the trapdoor in the courtyard.",
      trackerValue = 68
    },
    { id = "s6883", text = "Enter the trapdoor.", trackerValue = 69 },
    { id = "s6884", text = "Enter the room to the west and head south.", trackerValue = 70 },
    {
      id = "s6885",
      text = "Take the Heat globe and return to the shadow pedestal.",
      trackerValue = 71
    },
    {
      id = "s6886",
      info = { "Check the Steps below if you got the Message: \"That could be a good idea, but you've got other things to do first.\"", "1.) Check if the beacons are not aligned properly", "2.) Check if you have not placed Arrav's heart in the rocks to the south of the Ritual marker", "3.) Check if you haven't placed the rope to the north-west of the tunnel", "4.) Check if you have not talked to Movario after having done so.", "Additionally: A few players have removed a beacon from a tree and put in back in the tree—this also has worked. Some report that reading the notes/Dathana's message also fixes this." },
      text = "Put the globe on the pedestal. If you get a message that says \"That could be a good idea, but you've got other things to do first.\" Refer to the Additional Information Section.",
      trackerValue = 72
    },
    {
      id = "s6887",
      text = "If you are completely sure you have done all of these things, talk to Movario to the east of the shadow pedestal, and he will place the heat globe in the pedestal.",
      trackerValue = 73
    },
    {
      id = "s6888",
      info = { "Using an overload or any damage curses or normal damage prayers will cause you not to be able to hit, as it interferes with the Stone of Jas buff." },
      text = "Before doing this part, make sure to prepare for the final fight. Read the additional information section for more information on the fights for each opponent.",
      trackerValue = 74
    },
    {
      id = "s6889",
      text = "Enter the newly opened entrance, south of the shadowy pedestal.",
      trackerValue = 75
    },
    {
      id = "s6890",
      text = "Follow the open passageway and touch the Stone of Jas.",
      trackerValue = 76
    },
    {
      id = "s6891",
      info = { "It helps to pray against magic.", "When a Bouncer is summoned, lure him to Wahisietel so that he dies." },
      text = "After the cutscenes, defeat Khazard.",
      trackerValue = 77
    },
    {
      id = "s6892",
      info = {
        "Refrain from attacking Lucien for your own sake.",
        "You will only be able to damage the two enhanced ice titans that run at you.",
        "Your teammates must kill the rest of the Ice Titans left.",
        "Lucien will be casting spells at the player whilst fighting the ice titans.",
        "If a smoking black skull is flying towards you, move at least two squares away from your current position.",
        "If ice starts encasing the player, they should click rapidly on the ground around them to escape.",
        "Praying melee completely negates damage from the titans' normal attacks."
      },
      text = "Defeat the Enhanced ice titans.",
      trackerValue = 78
    },
    {
      id = "s6893",
      info = { "You will only be able to damage the two ice demons that run at you.", "Your teammates must kill the rest of the Ice Demons.", "Praying against magic helps limit the damage the demons can cause.", "They will summon icicles which will fall around the player. When this happens, run out of the icicles to avoid being trapped due to Lucien still casting the skull spell at the player.", "You are able to use Split Soul on the two that your teammates are meant to kill to speed up the process." },
      text = "Defeat the Ice Demons",
      trackerValue = 79
    },
    {
      id = "s6894",
      info = { "Attack the armoured zombies until Arrav is summoned.", "Attack Arrav until he follows you. You may have to attack the zombies before Arrav will follow you.", "Lure him over to where his heart is placed and wait for Arrav to fight Zemouregal before proceeding." },
      text = "Defeat Arrav. If you have a combat follower out, it is best to dismiss it when Arrav starts following you.",
      trackerValue = 80
    },
    { id = "s6895", text = "Head to where the southern beacon was.", trackerValue = 81 },
    {
      id = "s6896",
      text = "Turn on a prayer against ranged or magic attacks and pick up the beacon pieces.",
      trackerValue = 82
    },
    {
      id = "s6897",
      text = "Click on a piece to assemble all of them and then place the beacon back into the tree.",
      trackerValue = 83
    },
    { id = "s6898", text = "Watch the cutscenes.", trackerValue = 84 },
    {
      id = "s6899",
      text = "Go to the stalls area of the town (north-west of where the bank would be in Draynor Village) in the destroyed version of Draynor Village.",
      trackerValue = 85
    },
    { id = "s6900", text = "Watch the last cutscene.", trackerValue = 86 },
    {
      id = "s6901",
      info = { "If Quiet before the Swarm isn't completed (Chat 1)." },
      text = "Talk to Sir Tiffy. (Chat 2)",
      trackerValue = 87
    },
    { id = "s6902", text = "Quest complete!", trackerValue = 88 }
  },
  spec = "1.0"
}
