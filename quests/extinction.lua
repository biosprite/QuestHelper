return {
  id = "extinction",
  title = "Extinction",
  members = true,
  questPoints = 4,
  requirements = {
    quests = {
      { title = "Sins of the Father" },
      { title = "Eye of Het II" }
    }
  },
  itemsRequired = {
    { name = "The Measure (If you completed Fate of the Gods)" }
  },
  recommended = {
    items = {
      { name = "105 Combat, with balanced stats" },
      { id = 27477, name = "Sixth-Age circuit" },
      { name = "Food" },
      { id = 3030, name = "Super restore potions" },
      { name = "Combat equipment" },
      { name = "Equipment for Hunter, Mining, Fishing, and Woodcutting" },
      { name = "Runes for Crystal Mask spell for battle with Croesus" }
    }
  },
  enemies = {
    { name = "4 TzekHaar-Hur (level 91)" },
    { name = "4 TzekHaar-Mej (level 98)" },
    { name = "4 TzekHaar-Xil (level 95)" },
    { name = "A variant Croesus battle" },
    { name = "4 generating glacors (level 112) and their glacyte minions (level 115)" },
    {
      name = "Many Nodon siege engines (level 150; only some are fought conventionally and the majority are destroyed by commanding an abandoned siege engine)"
    },
    {
      name = "Light Lord and Dark Lord (level 175, fought together) alongside multiple shadows (level 120)"
    },
    { name = "9 muspah variants (up to level 250)" },
    {
      name = "Multiple aspects of Seren (level 175; you only need to survive them and not Defeat them all)"
    },
    { name = "The shard of Erebus will not protect you in combat during this quest" }
  },
  rewards = {
    other = { "4x XP Lamp (175,000 XP - requires level 75)", "Access to the Dream of Iaia", "A warped gem, recovered from Daemonheim by Vicendithas", "The ability to further upgrade your Pontifex Shadow Ring", "Access to Prehistoric Potterington's 'Accidental' Fletching & Firemaking Station (requires 82 Fletching or Firemaking) and Anachronia Dinosaur Farm teleport scrolls from the farmer's market." }
  },
  steps = {
    { id = "s2999", text = "Items needed: Combat equipment", trackerValue = 0 },
    {
      id = "s3000",
      text = "Talk to Moia outside of Senntisten, north of the Archaeology Guild (Chat OK)",
      trackerValue = 1
    },
    { id = "s3001", text = "Enter Senntisten (Chat 1)", trackerValue = 2 },
    { id = "s3002", text = "Kill 12 TzekHaar Monsters", trackerValue = 3 },
    { id = "s3003", text = "Enter the Cathedral door to the south", trackerValue = 4 },
    { id = "s3004", text = "Talk to Moia (Chat ~-3)", trackerValue = 5 },
    {
      id = "s3005",
      text = "Head out of the Cathedral to the east and continue east to the Bik Front",
      trackerValue = 6
    },
    {
      id = "s3006",
      info = {
        "1.) Yellow Smoke",
        "2.) Stun",
        "3.) Green Smoke",
        "4.) Blue Smoke",
        "5.) Slime",
        "6.) Red Smoke",
        "You may want to bring either super restore potions or the runes for Crystal Mask.",
        "If your stats get too low, Gorvek will save you by teleporting you back to the cathedral but your fungal removal process will be saved.",
        "Deplete all resource in any order",
        "Fishing",
        "Woodcutting",
        "Mining",
        "Hunter"
      },
      text = "Remove each fungus from the skilling node; Croesus will use mechanics from the boss fight in the following order in Additional Details",
      trackerValue = 7
    },
    {
      id = "s3007",
      info = { "Can't teleport back, but you can lobby and re-enter Senntisten for faster transportation." },
      text = "Return to the Cathedral and talk to Saradomin.",
      trackerValue = 8
    },
    {
      id = "s3008",
      text = "Head out of the Cathedral to the south and talk to Azzanadra",
      trackerValue = 9
    },
    {
      id = "s3009",
      info = { "Food is advised as whilst lighting the braziers the Arch-Glacor will use similar mechanics from the boss fight.", "Light only the east brazier, then enter portal to kill the glacor.", "Extinguish the east brazier and light only the middle brazier, then enter portal to kill the glacor.", "Extinguish the middle brazier and light only the west brazier, then enter portal to kill the glacor.", "Lastly, light both the west and middle braziers, then enter portal and kill the glacor." },
      text = "Light the braziers following the combinations below, after lighting, enter the portal and kill the Generating glacors. You can ignore the glacytes.",
      trackerValue = 10
    },
    {
      id = "s3010",
      info = { "You can lobby for faster transportation back to Saradomin." },
      text = "Return to the Cathedral and talk to Saradomin.",
      trackerValue = 11
    },
    {
      id = "s3011",
      text = "Head out of the Cathedral to the west and command the abandoned siege engine",
      trackerValue = 12
    },
    {
      id = "s3012",
      text = "Click attack on each of the siege engines to destroy them, and for the two at the back, click on the floor nearby",
      trackerValue = 13
    },
    {
      id = "s3013",
      text = "Repeat this a few times until you enter another dialogue with Kerapac",
      trackerValue = 14
    },
    {
      id = "s3014",
      text = "After the dialogue, kill the remaining siege engines",
      trackerValue = 15
    },
    { id = "s3015", text = "Return to the Cathedral and talk to Seren", trackerValue = 16 },
    {
      id = "s3016",
      info = { "If you have not completed Fate of the Gods or if The Measure is lost, upon finishing dialogue with Vicendithas, visit Mr Mordaut east of the Anachronia lodestone to reclaim it.", "Alternatively, teleport to the World Gate and travel to the Elder Halls where it can be picked up from the north of where you teleport in." },
      text = "Talk to Moia (Chat 4)",
      trackerValue = 17
    },
    {
      id = "s3017",
      text = "Teleport to the Anachronia lodestone, and head north to the Effigy Incubator D&D",
      trackerValue = 18
    },
    { id = "s3018", text = "Enter the door under the Dragonkin statue (Chat 1)", trackerValue = 19 },
    {
      id = "s3019",
      info = {
        "Talk to Vicendithas.",
        "Talk to Vicendithas again to give him the Measure.",
        "Talk to Hannibus.",
        "Talk to Vicendithas.",
        "Talk to Hannibus again.",
        "Talk to Vicendithas again.",
        "Wait a moment and talk to Vicendithas again.",
        "Activate the communication device and talk to Moia. (Chat 2)",
        "Talk to Vicendithas. (Chat 2)"
      },
      text = "Do the following in Additional Information once inside the Effigy Incubator area.",
      trackerValue = 20
    },
    {
      id = "s3020",
      info = { "Closest teleport is Sixth-Age Circuit" },
      text = "Go to the World Gate and talk to Moia or one of the other NPCs. (Chat 4)",
      trackerValue = 21
    },
    {
      id = "s3021",
      text = "Enter the World Gate to Tarddiad and talk to Hannibus or one of the other NPCs.",
      trackerValue = 22
    },
    {
      id = "s3022",
      info = { "First crystal: to the south-east, next to Vicendithas.", "Second crystal: just north-east of the first, next to Adrasteia and Moia.", "Third crystal: in the Stone Gazebo, west of the previous crystal." },
      text = "Investigate the three resonating crystals",
      trackerValue = 23
    },
    {
      id = "s3023",
      text = "Talk to Vicendithas or one of the other NPC's to the north over the bridge.",
      trackerValue = 24
    },
    {
      id = "s3024",
      info = { "Talk to Hannibus or one of the other NPC's just inside the World Gate.", "Continue up the path and talk to Adrasteia or Hannibus.", "Continue along the path and talk to Vicendithas or Moia.", "Continue to the end of the path and talk to Adrasteia or one of the other NPC's.", "Return to the World Gate. You can lobby.", "Talk to Moia or one of the other NPC's." },
      text = "Talk to Moia or one of the other NPC's and then enter the World Gate to Naragun and do the following in Additional Information",
      trackerValue = 25
    },
    {
      id = "s3025",
      text = "Enter the World Gate to Kethsi and continue the dialogue with Kerapac. (Chat ~-~-~)",
      trackerValue = 26
    },
    {
      id = "s3026",
      info = { "Talk to Adrasteia (or one of the other NPCs). (Chat 1)", "Descend ledge to the north. (Chat 1)", "Talk to Hannibus (or one of the other NPCs).", "Exit rock face to the west. (Chat 1)" },
      text = "Enter the World Gate again to Freneskae and do the following in Additional Information.",
      trackerValue = 27
    },
    {
      id = "s3027",
      text = "Talk to Adrasteia or one of the other NPC's (Chat 1)",
      trackerValue = 28
    },
    { id = "s3028", text = "Descend the ledge to the north (Chat 1)", trackerValue = 29 },
    { id = "s3029", text = "Talk to Hannibus or one of the other NPC's", trackerValue = 30 },
    { id = "s3030", text = "Exit the rock face to the west (Chat 1)", trackerValue = 31 },
    { id = "s3031", text = "Approach the dark portal", trackerValue = 32 },
    { id = "s3032", text = "Descend the ledge to the north again (Chat 1)", trackerValue = 33 },
    { id = "s3033", text = "Talk to Hannibus (or one of the other NPCs)", trackerValue = 34 },
    { id = "s3034", text = "Exit the rock face again (Chat 1)", trackerValue = 35 },
    {
      id = "s3035",
      text = "Talk to Moia or one of the other NPC's (Chat 4) and a cutscene will play",
      trackerValue = 36
    },
    { id = "s3036", text = "Approach the dark portal", trackerValue = 37 },
    {
      id = "s3037",
      info = {
        "You can initially explore Erebus for 1 minute before you are pulled out of the area.",
        "When you are pulled out of the area you will keep the level of Erebus Rift Attunement and any item that you gained, but some aspects of the environment reset to their initial state.",
        "As your attunement grows, you will gain the following benefits as listed",
        "1.) At 20% attunement your movement speed is increased slightly.",
        "2.) At 40% attunement you can stay in Erebus for an additional 15 seconds at a time (a minute and 15 seconds without the handicap).",
        "3.) At 60% attunement you can run in a normal way.",
        "4.) At 80% attunement you can stay in Erebus for an additional 30 seconds at a time (a minute and 30 seconds without the handicap).",
        "5.) After twenty attempts (entering and leaving) your available time can increase by one second for each time that you enter Erebus. Talk to Kerapac to toggle this."
      },
      text = "When inside Erebus your time and movement speed will be limited. Do the following in Additional Information to gain more time and increased movement speed",
      trackerValue = 38
    },
    {
      id = "s3038",
      info = {
        "When you are ready to start, approach dark portal. (Chat 1)",
        "Mine the two shadow animica rocks and crush the resulting shadow animica for a total of 8% attunement. 8% total attunement",
        "Capture the two motes of shadow anima for 8% attunement. 16% total attunement",
        "Enter the rift in the east.",
        "Capture the skittish mote of shadow anima for 4% attunement. 20% total attunement",
        "Capture the telekinetic soul remnant.",
        "Return back to the initial area.",
        "Levitate the boulder using the enduring soul remnant.",
        "Move the boulder out of the way to open the way north.",
        "Mine the shadow animica rock and crush the resulting shadow animica for 4% attunement. 24% total attunement",
        "Capture the abyssal soul remnant.",
        "Use the abyssal soul remnant to enter the rift in the south.",
        "Capture the regular and skittish motes of shadow anima for 8% attunement. 32% total attunement",
        "Leave via the extra action button or wait for the time to expire"
      },
      text = "First Visit should follow in Additional Information.",
      trackerValue = 39
    },
    {
      id = "s3039",
      info = {
        "Capture the telekinetic soul remnant.",
        "Use the abyssal soul remnant to enter the rift in the west.",
        "Capture the regular and skittish motes of shadow anima for 8% attunement. 40% total attunement",
        "Levitate the boulder using the enduring soul remnant.",
        "Move the boulder out of the way to open the way east.",
        "Mine the shadow animica rock and crush the resulting shadow animica for 4% attunement. 44% total attunement",
        "Capture the two regular and one skittish mote of shadow anima for 12% attunement. 56% total attunement",
        "Leave via the extra action button or wait for the time to expire"
      },
      text = "Second Visit Should follow the steps in Additional Information. Re-enter Erebus and re-obtain the abyssal soul remnant. The following must be done without exiting, so you may wish to re-enter again after obtaining the remnant to guarantee you have enough time. Do this here on out.",
      trackerValue = 40
    },
    {
      id = "s3040",
      info = {
        "Use the abyssal soul remnant to enter the rift in the west.",
        "Levitate the boulder using the enduring soul remnant.",
        "Move the boulder on one of the three circles on the timeworn lodestone in the east.",
        "Return to the initial area and capture another telekinetic soul remnant.",
        "Return to the area with the three circles and levitate the boulder (which has an abyssal soul remnant underneath) using the enduring soul remnant.",
        "Move the boulder to another of the circles of the timeworn lodestone.",
        "Capture the revealed abyssal soul remnant.",
        "Use the abyssal soul remnant to enter the rift in the east.",
        "Capture the mote of shadow anima for 4% attunement. 60% total attunement",
        "Capture the telekinetic soul remnant.",
        "Return to the previous area.",
        "Levitate the remaining boulder using the enduring soul remnant.",
        "Move the boulder to the last circle on the timeworn lodestone.",
        "Go on top of the timeworn lodestone. You will be teleported to an island and find the relic of the titans. Carrying this causes the western rift in the initial area to be active when entering Erebus, and automatically moves the three boulders on timeworn lodestone when entering any rifts.",
        "Mine the shadow animica rock and crush the resulting shadow animica for 4% attunement. 64% total attunement",
        "Capture the mote of shadow anima for 4% attunement. 68% total attunement",
        "Leave via the extra action button or wait for the time to expire"
      },
      text = "Third Visit to Erubus as you should follow in Additional Information.",
      trackerValue = 41
    },
    {
      id = "s3041",
      info = {
        "Navigate back to the island through the timeworn lodestone, ensuring you still have the soul remnants.",
        "Use the dark shadow anima bridge to traverse to the next island.",
        "Capture the two motes of shadow anima for 8% attunement. 76% total attunement",
        "Levitate the boulder next to the Boiling Rift using the enduring soul remnant.",
        "Move the boulder to open the way to the inactive rift.",
        "Enter the rift using the abyssal soul remnant.",
        "Mine the shadow animica rock and crush the resulting shadow animica for 4% attunement. 80% total attunement; you may now stay for a minute and 30 seconds at a time without the handicap.",
        "Capture the two motes of shadow anima for 8% attunement. 88% total attunement",
        "Use the dark shadow anima bridge to traverse to the next island.",
        "Capture the three motes of shadow anima for 12% attunement. 100% total attunement",
        "Harvest the font of unimaginable memories to receive an unimaginable memory.",
        "Re-enter Erebus and re-obtain an abyssal soul remnant.",
        "Navigate back to the Boiling Rift.",
        "Give the unimaginable memory to the Boiling Rift to transform it into a soul geyser.",
        "Activate the soul geyser to travel to the next island.",
        "Use the abyssal soul remnant to activate the inactive rift and travel through it.",
        "Activate the Idol of the Leviathan.",
        "A cutscene will play."
      },
      text = "The Fourth time Entering Erubus do the following in Additional Information.",
      trackerValue = 42
    },
    { id = "s3042", text = "Talk to Moia or one of the other NPC's", trackerValue = 43 },
    { id = "s3043", text = "Take the 5 Needle shards on the floor", trackerValue = 44 },
    { id = "s3044", text = "Talk to Hannibus", trackerValue = 45 },
    { id = "s3045", text = "Descend ledge to the north (Chat 1)", trackerValue = 46 },
    {
      id = "s3046",
      text = "Talk to Hannibus or one of the other NPC's (Chat ~-~)",
      trackerValue = 47
    },
    { id = "s3047", text = "Teleport through the portal", trackerValue = 48 },
    { id = "s3048", text = "Talk to Moia or one of the other NPC's", trackerValue = 49 },
    { id = "s3049", text = "Talk to Elder Chahoua to the south", trackerValue = 50 },
    {
      id = "s3050",
      text = "Talk to the Pastkeeper north of Elder Chahoua, next to Hannibus.",
      trackerValue = 51
    },
    { id = "s3051", text = "Talk to the Plantkeeper north of Seren.", trackerValue = 52 },
    {
      id = "s3052",
      info = { "1.) Just north-east of the Plantkeeper - flowering marsh plant.", "2.) West of the Plantkeeper - roundleaf marsh plant (slightly south and before the path continues west).", "3.) South-west of the Plantkeeper - marsh-fire plant.", "4.) Just east of Elder Chahoua - longleaf marsh plant." },
      text = "Take 4 different seeds from around Iaia",
      trackerValue = 53
    },
    { id = "s3053", text = "Talk to the Plantkeeper", trackerValue = 54 },
    {
      id = "s3054",
      info = { "Catch 4 fish in the fishing spot just north.", "Talk to the Pondkeeper." },
      text = "Talk to the Pondkeeper north-east of the Plantkeeper",
      trackerValue = 55
    },
    {
      id = "s3055",
      info = { "Collect the 3 Ilujankan tools nearby to the east.", "Talk to the Craftmaster." },
      text = "Talk to the Craftmaster (south-east of the Pondkeeper)",
      trackerValue = 56
    },
    {
      id = "s3056",
      info = { "Each phase serves as a checkpoint, so if you teleport or die during the fight, you will resume from the start of the phase you left off at.", "Re-gear if necessary and teleport back to the World Gate to resume, (Chat 1). Enter the World Gate twice." },
      text = "This is the final boss fight. Deaths are unsafe, so focus on surviving",
      trackerValue = 57
    },
    { id = "s3057", text = "Talk to Moia", trackerValue = 58 },
    { id = "s3058", text = "Talk to Seren", trackerValue = 59 },
    { id = "s3059", text = "Talk to Vicendithas", trackerValue = 60 },
    {
      id = "s3060",
      info = { "Kill the small shadows that spawn to gain a light core.", "Attack the Dark Lord while having a light core in your inventory and repeat.", "After the Dark Lord is dead, move the unstable energy to the Light Lord until it also dies." },
      text = "Place 2 Needle shards on any of the marked spots",
      trackerValue = 61
    },
    {
      id = "s3061",
      info = { "Kill the Small, Large, and Enraged muspahs; after each wave, damage Mah's Core (Mah wisp).", "Avoid the fire walls (magic damage), lightning and fire balls (typeless damage).", "Low level players may try to trap the melee muspah behind the core or Seren for semi safe-spotting." },
      text = "Place another Needle shard on any marked spot",
      trackerValue = 62
    },
    {
      id = "s3062",
      info = { "Avoid the fire, and then avoid the eggs (Surge and Bladed Dive can help).", "Focus on surviving for around 2 minutes; you do not need to kill everything.", "Defensive abilities such as Barricade and Reflect can help.", "A powerburst of vitality may be very helpful.", "Try staying in the south-west corner as the eggs won't go there.", "If you survive long enough, you can continue." },
      text = "Place another Needle shard on any marked spot",
      trackerValue = 63
    },
    {
      id = "s3063",
      info = { "Don't Surge or Bladed Dive as you may encounter a bug and have to talk to Seren again" },
      text = "Head south towards the World Gate.",
      trackerValue = 64
    },
    { id = "s3064", text = "Activate the World Gate for a cutscene", trackerValue = 65 },
    { id = "s3065", text = "Talk to Seren (Chat ~)", trackerValue = 66 },
    {
      id = "s3066",
      info = { "You are able to use the Pontifex shadow ring teleport option to teleport to the surface entrance" },
      text = "Return to Senntisten via the ancient door (Chat 1)",
      trackerValue = 67
    },
    {
      id = "s3067",
      text = "Head south, enter the Cathedral door, and talk to Azzanadra",
      trackerValue = 68
    },
    {
      id = "s3068",
      text = "Talk to Azzanadra again after Saradomin and Armadyl leave",
      trackerValue = 69
    },
    {
      id = "s3069",
      info = { "can leave quickly by lobbying or teleporting with your pontifex shadow ring" },
      text = "Exit Senntisten and talk to Azzanadra (Chat 4)",
      trackerValue = 70
    },
    { id = "s3070", text = "Quest Complete!", trackerValue = 71 }
  },
  spec = "1.0"
}
