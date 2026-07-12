return {
  id = "dishonouramongthieves",
  title = "Dishonour among Thieves",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 30, text = "30 Agility" },
      { skill = "Thieving", level = 30, text = "30 Thieving" }
    },
    quests = {
      { title = "Hazeel Cult" },
      { title = "Missing, Presumed Death" },
      { title = "Priest in Peril" }
    }
  },
  itemsRequired = {
    { id = 29742, name = "Invitation Box" }
  },
  recommended = {
    items = {
      { name = "61 Combat" },
      { name = "2 free inventory slots" },
      { name = "Combat equipment and food" },
      { name = "Easy Ardougne achievements" },
      "masterArchaeologyOutfit",
      { id = 21576, name = "Drakan's Medallion or Barrows portal at War's Retreat" },
      { id = 41076, name = "Portable fairy ring" },
      { id = 1052, name = "TokKul-Zo or Cape of legends" },
      { oneOf = { { id = 27096, name = "Desert amulet 4" }, { id = 27094, name = "Desert amulet 2" } }, name = "Desert amulet 4 or player-owned house in Pollnivneach or Desert amulet 2" }
    }
  },
  enemies = {
    { name = "6 Armoured zombies (level 84)" },
    { name = "Foreshadow (level 84, scales to player's level)" },
    {
      name = "Various apparitions: Moia, Jerrod, General Khazard, Enakhra, Hazeel, Zemouregal, Lord Daquarius, Nomad"
    }
  },
  rewards = {
    other = {
      "1,500 combat XP lamp",
      "1,500 Thieving XP",
      "1,500 Agility XP",
      "500 Dungeoneering XP",
      "Jerrod's cape (item and cosmetic)",
      "Permanent Jerrod's cape effect",
      "Tiny Hazeel pet",
      "Upgraded Mask of Sliske"
    }
  },
  steps = {
    {
      id = "s2277",
      text = "Needed: Invitation box, 1 free inventory space. Open the invitation box to teleport to the Empyrean Citadel. (Chat 1)",
      trackerValue = 0
    },
    { id = "s2278", text = "Talk to Moia. (Chat ~-OK-~)", trackerValue = 1 },
    { id = "s2279", text = "Talk to Sliske. (Chat 3-~)", trackerValue = 2 },
    {
      id = "s2280",
      text = "Activate the communication device in your backpack. (Chat 2)",
      trackerValue = 3
    },
    { id = "s2281", text = "Continue dialogue with Zamorak. (Chat ~-1-1)", trackerValue = 4 },
    { id = "s2282", text = "Talk to Moia. (Chat 4-2-1-1)", trackerValue = 5 },
    { id = "s2283", text = "Kill the armoured zombies.", trackerValue = 6 },
    {
      id = "s2284",
      text = "Go upstairs and talk to Zemouregal or Enakhra. (Chat 1-3)",
      trackerValue = 7
    },
    {
      id = "s2285",
      text = "Enter the cave entrance north-west of the Kandarin Monastery.",
      trackerValue = 8
    },
    { id = "s2286", text = "Board the raft.", trackerValue = 9 },
    { id = "s2287", text = "Talk to Hazeel. (Chat 3)", trackerValue = 10 },
    {
      id = "s2288",
      text = "Go down the trapdoor behind Lord Handelmort's mansion.",
      trackerValue = 11
    },
    { id = "s2289", text = "Talk to Jerrod. (Chat 2-3)", trackerValue = 12 },
    { id = "s2290", text = "Search the dead butler for a cell key.", trackerValue = 13 },
    { id = "s2291", text = "Unlock the cell door.", trackerValue = 14 },
    {
      id = "s2292",
      text = "Go to the Ruins of Uzer (fairy ring DLQ, then north-east).",
      trackerValue = 15
    },
    { id = "s2293", text = "Enter and talk to General Khazard. (Chat 3-1)", trackerValue = 16 },
    { id = "s2294", text = "In the shadow realm, search Palkeera's corpse.", trackerValue = 17 },
    { id = "s2295", text = "Speak to Khazard.", trackerValue = 18 },
    {
      id = "s2296",
      text = "Go to the Black Knights' Base in the Taverley Dungeon. Fastest way to get there via the Master archaeologist's outfit to Isaura, an artefact collector in the base. (Chat 0-4), via an Archaeology teleport purchased from Ezreal in the Archaeology Guild for 250 chronotes, or via a hoardstalker ring or dungeoneering cape (Chat 0-1) and running south.",
      trackerValue = 19
    },
    {
      id = "s2297",
      text = "Talk to Lord Daquarius in the south-west corner. (Chat 1)",
      trackerValue = 20
    },
    {
      id = "s2298",
      text = "Talk to the Preaching Black Knight in the middle. (Chat ~)",
      trackerValue = 21
    },
    {
      id = "s2299",
      text = "Speak to the group of black knights in the north-east corner. (Chat ~)",
      trackerValue = 22
    },
    {
      id = "s2300",
      text = "Get the poison from the chest in the north-west corner.",
      trackerValue = 23
    },
    { id = "s2301", text = "Talk to Lord Daquarius.", trackerValue = 24 },
    { id = "s2302", text = "Enter Death's office.", trackerValue = 25 },
    { id = "s2303", text = "Continue dialogue with Death and Nomad. (Chat 2-~)", trackerValue = 26 },
    {
      id = "s2304",
      text = "If ready for combat, accept the teleport to the hideout. (Chat 1)",
      trackerValue = 27
    },
    {
      id = "s2305",
      text = "Needed: Combat equipment and food if lower levelled go and activate the Communication device to return to Zamorak's Hideout. (Chat 2) Then Continue the dialogue. (Chat 1-~)",
      trackerValue = 28
    },
    {
      id = "s2306",
      text = "Teleport to the Barrows via Drakan's medallion (Chat 1) or any other preferred method",
      trackerValue = 29
    },
    {
      id = "s2307",
      text = "Go south-east of the Barrows Brother's mounds (outside the stone wall).",
      trackerValue = 30
    },
    {
      id = "s2308",
      text = "Enter Sliske's lair (you cannot enter with a familiar summoned).",
      trackerValue = 31
    },
    {
      id = "s2309",
      text = "From the first room, enter the cave entrances as follows: Blue (blue paint above the entrance) (western door)",
      trackerValue = 32
    },
    {
      id = "s2310",
      text = "5 (V) (on the floor) (south door)- players that use \"low detail\" may have some trouble seeing the V-shape. You can examine the slabs to be told which number is engraved on it, if it is unclear.",
      trackerValue = 33
    },
    { id = "s2311", text = "A sinister green face (northern most door).", trackerValue = 34 },
    { id = "s2312", text = "Triangle (north-eastern most door).", trackerValue = 35 },
    {
      id = "s2313",
      text = "Red (red paint above the door) (south-eastern door).",
      trackerValue = 36
    },
    { id = "s2314", text = "Complete face (On the floor) (north-eastern door).", trackerValue = 37 },
    {
      id = "s2315",
      text = "Grey (may also appear as a white colour; western door in the north-eastern corner) and watch a cutscene. (Chat ~)",
      trackerValue = 38
    },
    {
      id = "s2316",
      text = "Room 1 (Read This Whole Thing) Wait for the Wight to face away from you and forward dive behind them to close the gap. Left-click to assassinate them, Wait for the masks to scan 3 times, Move quickly to the middle of the room and pull the lever, Get caught, walk west to room 2 (pull the lever).",
      trackerValue = 39
    },
    {
      id = "s2317",
      text = "Room 2 (Read This Whole Thing) Stand on the right side of the hallway with the shadow and forward dive to the doorway on the east, avoiding the shadow along the way (use the crevices on the sides of the hallway to hide), It may be very hard to see the shadow. It is a pulsating black light on the floor, moving up and down the corridor, Assassinate the Wight and pull the lever, Go through the passageway now open at the beginning of the room, forward dive past the Wight, and assassinate them, Proceed up the hallway and dive past the last two masks to the lever then enter room 3.",
      trackerValue = 40
    },
    {
      id = "s2318",
      text = "Room 3 (Read This Whole Thing) Forward dive behind the Wight to the east and left-click to assassinate them, travel through the pathway in the middle of the two masks and assassinate the Wight to the west, then pull the lever to the south-east. This will open the first gate blocking Jerrod, Continue to the north and assassinate the next Wight, stand in the doorway and wait for the Wight in the hallway to come to you and assassinate them (watch out for the shadow on the floor), Quickly dodge past the shadow into the doorway and assassinate the Wight in the north-east room, Wait for the shadow to move south and head north of it. Pull the lever on the wall (The shadow does not quite reach the square from which you can pull the lever). This will open the second gate blocking Jerrod",
      trackerValue = 41
    },
    {
      id = "s2319",
      text = "Go back south of the shadow using the doorway as a safe spot, and approach the crossroads in the middle of the area. The long central hallway has a shadow moving a long path north/south, and a Wight patrolling a shorter path north/south. Cross the hallway when neither are a threat, and wait out of view of the Wight patrolling around the pillar there and Assassinate the Wight walking around the pillar. Continue through to the west.",
      trackerValue = 42
    },
    {
      id = "s2320",
      text = "There are two levers and a Wight in the north-west room. Pull the closest lever, which will cause rocks to drop and attract the Wight to stand in a vulnerable position. Assassinate them, and pull the other lever. This will open the last gate blocking Jerrod. Jerrod will kill the Wight by the exit, Make your way to the east side by getting caught or crossing the hallway. Get to the central crossroads, avoid the shadow moving through the central hallway, and assassinate the final patrolling Wight.",
      trackerValue = 43
    },
    {
      id = "s2321",
      text = "Pull the lever next to the door, Once inside, finish the dialogue. (Chat 1)",
      trackerValue = 44
    },
    {
      id = "s2322",
      text = "You'll be interacting with 3 NPCs in parallel. Read the substeps below for awareness before proceeding. The most important thing to pay attention to during the encounter is keeping the light and shadow levels fairly balanced Start by right-clicking track with Jerrod to have him follow the tracks. (Chat 1-2-3)",
      trackerValue = 45
    },
    {
      id = "s2323",
      text = "An interface is shown at the top of your screen with the light and shadow levels. Over time, their levels will trend in opposite directions. To maintain their balance, simply right-click switch on either Nomad or Enakhra to swap their positions. This will cause the light and dark to trend in the other direction, re-balancing the levels. Keep an eye on the levels throughout the duration of the encounter, swapping Nomad with Enakhra as needed.",
      trackerValue = 46
    },
    {
      id = "s2324",
      text = "Right-click read mind with Moia in the centre. If she doesn't let you, simply wait a moment - Jerrod has to be in position.",
      trackerValue = 47
    },
    {
      id = "s2325",
      text = "Mouse around the interface until you find the position such that the probe blinks fast (approximately twice per second), then left-click to probe the memory.",
      trackerValue = 48
    },
    {
      id = "s2326",
      text = "Look at each of the four passageways on the western and eastern walls. You'll see glowing yellow eyes. Take note of both of their locations, then talk to Zemouregal. In the interface, de-select and select the corresponding positions as it relates where the glowing eyes were.",
      trackerValue = 49
    },
    {
      id = "s2327",
      text = "Keeping an eye on the light and shadow levels, repeat this process 5 times: track with Jerrod, read mind with Moia, then select the corresponding locations for the glowing eyes with Zemouregal.",
      trackerValue = 50
    },
    {
      id = "s2328",
      text = "After all 5 memories are retrieved, open the large vault door. Watch the cutscene. (Chat ~-~)",
      trackerValue = 51
    },
    {
      id = "s2329",
      text = "Fight and kill your shadow apparition. Run off the platform when teleported to the centre and move out of the path of the smoke. It travels straight down the stairs.",
      trackerValue = 52
    },
    {
      id = "s2330",
      text = "Stand near the boss when he summons darkness or you will take massive damage. Click rapidly to escape cocoons.",
      trackerValue = 53
    },
    {
      id = "s2331",
      text = "Kill 30 wights around the room. Use Nomad's special attacks to kill multiple wights with a single hit.",
      trackerValue = 54
    },
    {
      id = "s2332",
      text = "Touch the Stone of Jas. (Chat 1) Kill everyone's apparition.",
      trackerValue = 55
    },
    {
      id = "s2333",
      text = "All damage is increased to 10,000 and above, capping at 25,000. As such, bleed attacks are helpful here as well as EoC.",
      trackerValue = 56
    },
    {
      id = "s2334",
      text = "Stop Nomad. (Chat 1-1) YOU MUST CHOOSE TO STOP HIM, otherwise he becomes powerful in future quests.",
      trackerValue = 57
    },
    {
      id = "s2335",
      text = "Make sure to watch the final cutscene without skipping; Otherwise, you will need to re-enter the hideout (Chat 3-2-3-2)",
      trackerValue = 58
    },
    { id = "s2336", text = "Quest complete!", trackerValue = 59 }
  },
  spec = "1.0"
}
