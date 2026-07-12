return {
  id = "sliskesendgame",
  title = "Sliske's Endgame",
  members = true,
  questPoints = 3,
  requirements = {
    quests = {
      { title = "The Death of Chivalry" },
      { title = "One of a Kind" },
      { title = "A Tail of Two Cats" },
      { title = "King's Ransom" },
      { title = "The World Wakes" },
      { title = "Missing, Presumed Death" },
      { title = "Nomad's Elegy" },
      { title = "Dishonour among Thieves" },
      { title = "Nomad's Requiem" },
      { title = "Heart of Stone" },
      { title = "The Mighty Fall" },
      { title = "Throne of Miscellania" },
      { title = "The Void Stares Back" },
      { title = "Kindred Spirits" },
      { title = "Hero's Welcome" },
      { title = "Lunar Diplomacy" },
      { title = "Tai Bwo Wannai Trio" },
      { title = "Children of Mah" },
      { title = "Fate of the Gods" },
      { title = "The Light Within" },
      { title = "Dishonour among Thieves" }
    },
    other = {
      { text = "Master Barbarian Training" }
    }
  },
  itemsRequired = {
    { name = "A disguise with which to enter the Black Knights' Fortress" },
    {
      name = "Alternatively, the Dulcin armour cosmetic override or the teleport option on the Skull of Remembrance can be used"
    },
    {
      name = "Alternatively, the Communication device from Dishonour among Thieves may be used to teleport to Zamorak"
    }
  },
  recommended = {
    items = {
      { name = "Combat equipment and food" },
      { id = 27094,
        name = "Heart of Gielinor quick access; such as The Heart teleport or a desert amulet 2 or above"
      },
      { id = 20709, name = "Armadyl's tower quick access; an Armadylean token or clan vexillum" },
      { id = 28927,
        name = "Black Knight's Fortress quick access; a charged wicked hood, mind altar teleport or a Skull of Remembrance"
      }
    }
  },
  enemies = {
    { name = "Multiple wight footsoldiers" },
    { name = "Multiple wight archers" },
    { name = "Multiple imbued wight footsoldiers" },
    { name = "Multiple unstable wight footsoldiers" },
    { name = "Nomad twice (level 799)" },
    { name = "Linza the Disgraced (level 150)" },
    { name = "Gregorovic (level 1,000)" },
    { name = "Sliske" }
  },
  rewards = {
    other = { "5x 250,000 XP lamps", "Ring of Whispers", "Necklace of Shadows", "3 off-hand Catalyst fragments that aid Hunter, Farming and Runecrafting", "Tiny Sliske bobblehead pet" }
  },
  steps = {
    { id = "s7601", text = "Items needed: Weapon to defeat Nomad", trackerValue = 0 },
    {
      id = "s7602",
      text = "Items recommended: Armour, food, a teleport to the Heart of Gielinor (such as The Heart teleport or a Desert amulet 2 or above), an Armadylean token or Clan vexillum for quick access to Armadyl's tower, a charged Wicked hood or Mind altar teleport for quick access to the Black Knight's Fortress",
      trackerValue = 1
    },
    { id = "s7603", text = "Speak to Relomia in Draynor Village. (Chat 1-1-OK)", trackerValue = 2 },
    { id = "s7604", text = "Speak to each of the gods.", trackerValue = 3 },
    {
      id = "s7605",
      text = "Speak to Seren and Zaros up in the Tower of Voices by using the stairs north-east of the Prifddinas lodestone. (Chat 1)",
      trackerValue = 4
    },
    {
      id = "s7606",
      text = "Speak to Saradomin on the east side of the 3rd floor^([US]) of White Knights' Castle. He will not speak to you if you are holding the Skull of Remembrance or have the \"Of Zamorak\" title active (Lobbying may be necessary if he only insults you).",
      trackerValue = 5
    },
    {
      id = "s7607",
      text = "Speak to Armadyl on the roof of his tower south-east of the Clan Camp.",
      trackerValue = 6
    },
    {
      id = "s7608",
      text = "Speak to Zamorak on the 2nd floor^([US]) of Black Knights' Fortress or at Zamorak's hideout (Use the wicked hood to Mind altar, or a Skull of Remembrance). Speak to Icthlarin in Death's office by entering through portal in Draynor Village (War's Retreat will not work). (Chat 2) Return to Relomia. (Chat 1)",
      trackerValue = 7
    },
    {
      id = "s7609",
      text = "Dismiss any familiar or follower you may have following you.",
      trackerValue = 8
    },
    {
      id = "s7610",
      text = "Speak to Relomia in Heart of Gielinor campsite (west of the entrance). (Chat 1-~-~)",
      trackerValue = 9
    },
    {
      id = "s7611",
      text = "Defeat Nomad. He uses melee/mage and doesn't use special attacks.",
      trackerValue = 10
    },
    { id = "s7612", text = "Maze", trackerValue = 11 },
    {
      id = "s7613",
      text = "Run through both the mazes to the exit on the north-east. The solutions are given below.",
      trackerValue = 12
    },
    {
      id = "s7614",
      text = "The green lines show the main path to follow, and the blue lines lead to puzzle rooms off the main map that must be completed.",
      trackerValue = 13
    },
    {
      id = "s7615",
      text = "See the puzzles section below with help solving the puzzles.",
      trackerValue = 14
    },
    {
      id = "s7616",
      text = "Return to the green paths after completing the puzzles.",
      trackerValue = 15
    },
    { id = "s7617", text = "The orange lines lead to optional cutscenes.", trackerValue = 16 },
    {
      id = "s7618",
      text = "These maps and your minimap may not line up exactly until the puzzle rooms have been completed as completing puzzle rooms rotates parts of the labyrinth.",
      trackerValue = 17
    },
    { id = "s7619", text = "Use the table below to find the Solution", trackerValue = 18 },
    {
      id = "s7620",
      text = "Rotate the Shadow casters till they match the solution.",
      trackerValue = 19
    },
    { id = "s7621", text = "Clue -> Solution", trackerValue = 20 },
    {
      id = "s7622",
      text = "Misery loves company. -> All four casters need sad faces",
      trackerValue = 21
    },
    {
      id = "s7623",
      text = "You and I are beautifully broken. The others resent our superiority -> Sad faces on the south casters and broken faces on the north casters.",
      trackerValue = 22
    },
    {
      id = "s7624",
      text = "When the sun rises, we are happy. When the sun sets, we are sad. -> Happy faces on both of the east casters, sad faces on the west casters.",
      trackerValue = 23
    },
    {
      id = "s7625",
      text = "I'm bored of helping you, you can figure this one out on your own -> North-west: Neutral - north-east: Happy - south-east: Sad - south-west: Broken",
      trackerValue = 24
    },
    {
      id = "s7626",
      text = "I'm not a morning person; nor am I a mourning person -> Sad faces on the eastern wall, leave the western two without masks.",
      trackerValue = 25
    },
    {
      id = "s7627",
      text = "Never let anyone see how you truly feel, they will use it against you -> All neutral expressions on all four casters",
      trackerValue = 26
    },
    { id = "s7628", text = "Projection puzzles", trackerValue = 27 },
    { id = "s7629", text = "An unsolved version of a projection puzzle.", trackerValue = 28 },
    { id = "s7630", text = "The solved version of a projection puzzle.", trackerValue = 29 },
    {
      id = "s7631",
      text = "If you get a projection puzzle (one large Sliske face on the floor), then you need to:",
      trackerValue = 30
    },
    {
      id = "s7632",
      text = "Kill any wights in the room to obtain missing Masks (they will drop a Mask of Glee, Mask of Sorrow or Mask of Indifference)",
      trackerValue = 31
    },
    {
      id = "s7633",
      text = "Click the Viewing panel to begin the projection mode",
      trackerValue = 32
    },
    {
      id = "s7634",
      text = "If it says one of the projectors are damaged, repair them",
      trackerValue = 33
    },
    {
      id = "s7635",
      text = "Rotate the Shadow casters till it forms the solution image shown on the right (a complete Sliske mask)",
      trackerValue = 34
    },
    { id = "s7636", text = "Mask replacement puzzles", trackerValue = 35 },
    {
      id = "s7637",
      text = "If you get a room with shadow casters and the command Take Mask is visible when you rollover a caster, then you need to do the below steps.",
      trackerValue = 36
    },
    {
      id = "s7638",
      text = "If you drop items from your inventory to make room for the masks, they will be permanently lost upon completion of the puzzle if they are still on the ground.",
      trackerValue = 37
    },
    {
      id = "s7639",
      text = "Click the solution panel to view the Clue, then view the Solution from the table in the section above",
      trackerValue = 38
    },
    {
      id = "s7640",
      text = "Kill any wights in the room to obtain missing Masks (they will drop a Mask of Glee, Mask of Sorrow or Mask of Indifference)",
      trackerValue = 39
    },
    {
      id = "s7641",
      text = "Take the mask from all the casters that don't match the description, and re-attach the mask on another caster till it matches",
      trackerValue = 40
    },
    {
      id = "s7642",
      text = "When all the casters are matching the solution, the puzzle will be solved",
      trackerValue = 41
    },
    { id = "s7643", text = "Spotlight puzzles", trackerValue = 42 },
    {
      id = "s7644",
      text = "If you get a room with a spotlight, you need to stand in the spotlight until the bar fills up.",
      trackerValue = 43
    },
    { id = "s7645", text = "Stand in the spotlight", trackerValue = 44 },
    { id = "s7646", text = "Reaching the stone", trackerValue = 45 },
    { id = "s7647", text = "At the end of the maze, ascend the stairs", trackerValue = 46 },
    {
      id = "s7648",
      text = "Participate in the race and go through the dialogue and cutscenes (Chat ~)",
      trackerValue = 47
    },
    { id = "s7649", text = "Fight", trackerValue = 48 },
    {
      id = "s7650",
      text = "Note: There is a teleblock in place. You can leave the arena by using the portal's right-click option.",
      trackerValue = 49
    },
    {
      id = "s7651",
      text = "Use the purple exit portal to leave, and prepare for a tough fight with the best combat gear you have.",
      trackerValue = 50
    },
    {
      id = "s7652",
      text = "Tier 90 armour like masterwork equipment greatly helps.",
      trackerValue = 51
    },
    { id = "s7653", text = "Bring a beast of burden with high healing foods.", trackerValue = 52 },
    {
      id = "s7654",
      text = "Return to Relomia using The Heart teleports and resume the battle against Sliske",
      trackerValue = 53
    },
    {
      id = "s7655",
      text = "The fight is divided into 3 phases, at the end of each phase you can bank and return to resume from that checkpoint",
      trackerValue = 54
    },
    { id = "s7656", text = "Phase 1", trackerValue = 55 },
    {
      id = "s7657",
      text = "Fight against wights of increasing difficulty, kill enough of them to increase the progress bar on top.",
      trackerValue = 56
    },
    {
      id = "s7658",
      text = "Use Deflect Melee or Deflect Missiles depending on the types of wights you are fighting",
      trackerValue = 57
    },
    {
      id = "s7659",
      text = "Be aware that all remaining unstable wight footsoldiers will explode at the end of the wave, potentially causing death if the player is surrounded but you will continue onto the next wave when you return.",
      trackerValue = 58
    },
    { id = "s7660", text = "Phase 2", trackerValue = 59 },
    {
      id = "s7661",
      text = "Note: This part of the fight can be extremely difficult. It is highly recommended to stand between the middle and western rifts at all times, beginning while Sliske is talking. This prevents Linza from attacking throughout the fight.",
      trackerValue = 60
    },
    { id = "s7662", text = "Kill Nomad.", trackerValue = 61 },
    { id = "s7663", text = "Use Deflect Ranged while fighting him", trackerValue = 62 },
    {
      id = "s7664",
      text = "Nomad plants mines and Gregorovic rains damage on the arena. Make sure to walk off of marked tiles.",
      trackerValue = 63
    },
    { id = "s7665", text = "Kill Linza the Disgraced.", trackerValue = 64 },
    { id = "s7666", text = "Use Deflect Melee while fighting her", trackerValue = 65 },
    {
      id = "s7667",
      text = "Linza reflects damage which is less deadly after she's the only surviving boss.",
      trackerValue = 66
    },
    {
      id = "s7668",
      text = "She also has a blue charged bar that appears above her head and does a very high damage move. She will also bind before she does this move so have surge or freedom ready. It is recommended to dodge this attack.",
      trackerValue = 67
    },
    { id = "s7669", text = "Kill Gregorovic.", trackerValue = 68 },
    { id = "s7670", text = "Use Deflect Ranged while fighting him", trackerValue = 69 },
    {
      id = "s7671",
      text = "The spirits that spawn towards Gregorovic will heal him if they reach him. Kill them before they touch him.",
      trackerValue = 70
    },
    { id = "s7672", text = "Phase 3", trackerValue = 71 },
    {
      id = "s7673",
      text = "Kill Sliske. You cannot use Deathtouched darts to kill Sliske.",
      trackerValue = 72
    },
    {
      id = "s7674",
      text = "Use Deflect Magic throughout the fight as the majority of the damage will be magic classed. Keep in mind that prayer points are drained faster than normal in this fight.",
      trackerValue = 73
    },
    {
      id = "s7675",
      text = "If you are having trouble, wearing the Armour of Trials and wielding Vanquish can help greatly has it can provide a 25% defensive and offensive bonus during the fight if you die 5 times in a row.",
      trackerValue = 74
    },
    {
      id = "s7676",
      text = "Beware of his special attack where several shadow pits will appear below your feet. Step away to avoid significant damage. He will summon 4 shadow pits in the first round, 5 in the second, and 4 in the subsequent two rounds. On rounds 3 and 4, Sliske's attacks will predict where you are walking towards on the 4th and final shadow pit.",
      trackerValue = 75
    },
    {
      id = "s7677",
      text = "Attack Sliske until he reaches 10,000 health, he will teleport away.",
      trackerValue = 76
    },
    {
      id = "s7678",
      text = "Destroy the Power Source in the centre of the room.",
      trackerValue = 77
    },
    {
      id = "s7679",
      text = "Attack Sliske until he reaches 10,000 health again.",
      trackerValue = 78
    },
    {
      id = "s7680",
      text = "Enter one of the rifts. Sliske will bring you back into the arena.",
      trackerValue = 79
    },
    {
      id = "s7681",
      text = "Attack Sliske until he reaches 10,000 health again.",
      trackerValue = 80
    },
    { id = "s7682", text = "Jump on the rock formation in front of Sliske.", trackerValue = 81 },
    {
      id = "s7683",
      text = "Attack Sliske until he reaches 10,000 health again.",
      trackerValue = 82
    },
    {
      id = "s7684",
      text = "Defeat Sliske one final time. You have unlimited life points and adrenaline and all ability cooldowns are halved. (If you have Onslaught Ability you can kill him automatically)",
      trackerValue = 83
    },
    {
      id = "s7685",
      text = "Talk to Jas. (Chat ~-~) (Except insulting Jas - does not allow you to continue)",
      trackerValue = 84
    },
    { id = "s7686", text = "Talk to the gods on the surface. (Chat ~-~-~)", trackerValue = 85 },
    { id = "s7687", text = "Return to Relomia in Draynor. (Chat 1-~)", trackerValue = 86 },
    { id = "s7688", text = "Quest complete!", trackerValue = 87 }
  },
  spec = "1.0"
}
