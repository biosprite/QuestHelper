return {
  id = "azzanadrasquest",
  title = "Azzanadra's Quest",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Agility", level = 58, text = "58 Agility" },
      { skill = "Archaeology", level = 58, text = "58 Archaeology" },
      { skill = "Divination", level = 70, text = "70 Divination" }
    },
    quests = {
      { title = "The Vault of Shadows" },
      { title = "Raksha, The Shadow Colossus" },
      { title = "Desperate Creatures" },
      { title = "Desperate Measures" },
      { title = "Desperate Times" },
      { title = "The Needle Skips" },
      { title = "You Are It" }
    },
    other = {
      { text = "Ability to see the Shadow Realm inside Kharid-et" },
      { text = "Complete the base camp tutorial on Anachronia" }
    }
  },
  itemsRequired = {
    { name = "Slayer bell" }
  },
  recommended = {
    items = {
      {
        name = "Blank observation (if Heart of Stone has been completed. Given to the player during the quest if not already owned)"
      },
      { name = "Wicked hood or Traveller's necklace (for Wizards' Tower teleport)" },
      {
        name = "The Heart teleport (for Heart of Gielinor quick access, requires Tales of the God Wars (miniquest); alternatively, one can use desert amulet 2, 3, or 4 to teleport to Nardah and run south-west from there)"
      },
      {
        name = "Sixth-Age circuit (for World Gate quick access; alternatively, teleport to Eagles' Peak lodestone and run south), or five metallic dragon trinkets (rune dragon teleport, consumed)"
      },
      {
        name = "Master archaeologist's outfit (for Kharid-et Dig Site quick access; alternatively use Archaeology journal and use the table at the Archaeology guild to teleport to Kharid-et Dig Site)"
      },
      { name = "TokKul-Zo (if The Elder Kiln has been completed for TzHaar City quick access)" },
      { name = "Falador lodestone activated (for Falador teleport)" },
      { name = "Food (to survive the dangers of Freneskae)" },
      { name = "Enhanced Excalibur (to survive the dangers of Freneskae)" },
      {
        name = "Skeletal horror teleport, Wicked hood teleport to the Earth altar or Invitation box (for quick access to Paterdomus)"
      },
      { name = "Distorted engrammeter for damage reduction." },
      { name = "Memory strands (for quickest access to Hall of Memories)" },
      {
        name = "Ring of respawn (or Passage of the Abyss with ring of respawn charges for quick access to White Knights' Castle), or a Clan vexillum to teleport south of Falador then take the shortcut just north-west to the castle or walk through Falador's south entry."
      },
      {
        name = "Facemask/Slayer helmet to avoid taking damage from inhaling the volcanic ash when travelling on Freneskae"
      }
    }
  },
  rewards = {
    other = { "15,000 Archaeology XP lamp", "25,000 Divination XP lamp", "10,000 XP lamp", "Unlock the knowledge to restore the pontifex observation ring" }
  },
  steps = {
    {
      id = "s377",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2900, 3570, 0 }, kind = "tile" },
        { coords = { 2901, 3570, 0 }, kind = "tile" }
      },
      info = { "Make sure you have 4 free inventory slots." },
      text = "Go up the stairs in Burthorpe Castle (lodestone: Burthorpe). (Chat 1)",
      trackerValue = 0
    },
    {
      id = "s378",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 23746, coords = { 2890, 3569, 1 }, kind = "npc", name = "Azzanadra" }
      },
      info = { "Before continuing, make sure Azzanadra asks you to meet at Kharid-et Dig Site. Use the quest log if needed." },
      text = "Talk to Azzanadra at the north-west corner. (Chat OK)",
      trackerValue = 1
    },
    {
      id = "s379",
      highlights = {
        { id = 23746, coords = { 2466, 7593, 0 }, kind = "npc", name = "Azzanadra" },
        { coords = { 3371, 3179, 0 }, kind = "tile" },
        { coords = { 3373, 3179, 0 }, kind = "tile" },
        { coords = { 3372, 3179, 0 }, kind = "tile" },
        { coords = { 3374, 3179, 0 }, kind = "tile" },
        { coords = { 3375, 3179, 0 }, kind = "tile" }
      },
      info = { "Use the Archeology Journal to travel to the Guild and then travel to Kharid-et via the map table." },
      text = "Travel to Kharid-et Dig Site and enter the main fortress. Talk to Azzanadra near the Praetorium war table.",
      trackerValue = 2
    },
    {
      id = "s380",
      highlights = {
        { id = 23746, coords = { 2368, 3359, 0 }, kind = "npc", name = "Azzanadra" }
      },
      info = { "Use the Sixth-Age circuit to teleport straight there", "Run south from the Eagles' Peak lodestone (lodestone: Eagles' Peak)", "Teleport to the Outpost with a traveller's necklace and run west." },
      text = "Travel to the World Gate and talk to Azzanadra.",
      trackerValue = 3
    },
    {
      id = "s381",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2365, 3354, 0 }, kind = "tile" },
        { coords = { 2366, 3354, 0 }, kind = "tile" },
        { coords = { 2367, 3354, 0 }, kind = "tile" }
      },
      info = { "Equip a face mask or masked earmuffs to protect against volcanic ash.", "Having a slayer helmet on the slayer helmet stand counts for this.", "Teleporting, logging out or going to lobby will require starting this part over from this step." },
      text = "Enter the World Gate (Chat 1). Make sure to finish the dialogue with Azzanadra upon entry.",
      trackerValue = 4
    },
    {
      id = "s382",
      highlights = {
        { coords = { 3947, 6230, 0 }, kind = "tile" },
        { coords = { 3950, 6230, 0 }, kind = "tile" },
        { coords = { 3975, 6228, 0 }, kind = "tile" }
      },
      text = "Head east over the ledges, then up the cliffside.",
      trackerValue = 5
    },
    {
      id = "s383",
      dialog = { "Let's just keep going" },
      highlights = {
        { id = 23746, coords = { 4010, 6240, 0 }, kind = "npc", name = "Azzanadra" },
        { coords = { 3998, 6238, 0 }, kind = "tile" }
      },
      info = { "The blue archway heals you" },
      text = "Continue east, climbing down the drop, then talk to Azzanadra to the south-east. (Chat 4)",
      trackerValue = 6
    },
    {
      id = "s384",
      highlights = {
        { coords = { 4006, 6254, 0 }, kind = "tile" },
        { coords = { 3997, 6254, 0 }, kind = "tile" },
        { coords = { 3997, 6255, 0 }, kind = "tile" }
      },
      text = "Continue north, crossing the stepping stones and up the cliffside.",
      trackerValue = 7
    },
    {
      id = "s385",
      dialog = { "Let's just keep going" },
      highlights = {
        { id = 23746, coords = { 3994, 6289, 0 }, kind = "npc", name = "Azzanadra" },
        { coords = { 3996, 6283, 0 }, kind = "tile" }
      },
      text = "Continue north, wall run the overhang and talk to Azzanadra again. (Chat 4)",
      trackerValue = 8
    },
    {
      id = "s386",
      highlights = {
        { coords = { 3995, 6294, 0 }, kind = "tile" },
        { coords = { 3979, 6292, 0 }, kind = "tile" }
      },
      info = { "You can heal up by standing under the archway with the glowing crystals." },
      text = "Climb the cliffside, continue west and slide down the slope and head west.",
      trackerValue = 9
    },
    {
      id = "s387",
      highlights = {
        { coords = { 3955, 6285, 0 }, kind = "tile" },
        { coords = { 3954, 6285, 0 }, kind = "tile" }
      },
      text = "Continue south, wrapping around east and north, then climb the nearby cliffside which is south of the archway.",
      trackerValue = 10
    },
    {
      id = "s388",
      dialog = { "Let's just keep going" },
      highlights = {
        { id = 23746, coords = { 3958, 6299, 0 }, kind = "npc", name = "Azzanadra" },
        { coords = { 3954, 6289, 0 }, kind = "tile" }
      },
      text = "Walk across the rock formation and talk to Azzanadra again. (Chat 4)",
      trackerValue = 11
    },
    {
      id = "s389",
      highlights = {
        { coords = { 3989, 6315, 0 }, kind = "tile" },
        { coords = { 4014, 6318, 0 }, kind = "tile" }
      },
      text = "Continue east and climb down the drop, then traverse the rock bridge to the east.",
      trackerValue = 12
    },
    {
      id = "s390",
      highlights = {
        { id = 23746, coords = { 4014, 6305, 0 }, kind = "npc", name = "Azzanadra" }
      },
      text = "Talk to Azzanadra again.",
      trackerValue = 13
    },
    {
      id = "s391",
      highlights = {
        { coords = { 4017, 6302, 0 }, kind = "tile" },
        { coords = { 4017, 6303, 0 }, kind = "tile" },
        { coords = { 4017, 6304, 0 }, kind = "tile" },
        { coords = { 4017, 6306, 0 }, kind = "tile" },
        { coords = { 4017, 6305, 0 }, kind = "tile" }
      },
      text = "Enter the opening.",
      trackerValue = 14
    },
    {
      id = "s392",
      highlights = {
        { id = 23746, coords = { 4267, 6317, 0 }, kind = "npc", name = "Azzanadra" },
        { coords = { 4267, 6358, 0 }, kind = "tile" },
        { coords = { 4298, 6358, 0 }, kind = "tile" },
        { coords = { 4312, 6307, 0 }, kind = "tile" },
        { coords = { 4266, 6283, 0 }, kind = "tile" },
        { coords = { 4237, 6323, 0 }, kind = "tile" }
      },
      text = "Talk to Azzanadra.",
      trackerValue = 15
    },
    {
      id = "s393",
      highlights = {
        { coords = { 4267, 6358, 0 }, kind = "tile" },
        { coords = { 4298, 6358, 0 }, kind = "tile" },
        { coords = { 4312, 6307, 0 }, kind = "tile" },
        { coords = { 4266, 6283, 0 }, kind = "tile" },
        { coords = { 4237, 6323, 0 }, kind = "tile" }
      },
      text = "Inspect the fragmented sphere at each end of the halls.",
      trackerValue = 16
    },
    {
      id = "s394",
      highlights = {
        { id = 13929, coords = { 4269, 6325, 0 }, kind = "npc", name = "Ariane" }
      },
      info = { "Azzanadra will replace this if you lost yours." },
      text = "Talk to Ariane back at the centre, she gives you a blank observation.",
      trackerValue = 17
    },
    {
      id = "s395",
      highlights = {
        { coords = { 4268, 6344, 0 }, kind = "tile" },
        { coords = { 4297, 6336, 0 }, kind = "tile" },
        { coords = { 4264, 6296, 0 }, kind = "tile" },
        { coords = { 4251, 6324, 0 }, kind = "tile" }
      },
      info = { "Bik memory wisp (western hallway).", "Wen memory wisp (northern hallway).", "Ful memory wisp (north-eastern hallway).", "Jas memory wisp (south-western hallway)." },
      text = "Collect memories from the elder god memory wisps (50 each).",
      trackerValue = 18
    },
    { id = "s396", text = "Inspect the blank observation in your backpack.", trackerValue = 19 },
    {
      id = "s397",
      highlights = {
        { id = 23746, coords = { 4267, 6317, 0 }, kind = "npc", name = "Azzanadra" }
      },
      text = "Talk to Azzanadra.",
      trackerValue = 20
    },
    {
      id = "s398",
      dialog = { "I've heard enough. I have a world to save." },
      text = "Light voice and Shadow voice will speak to you. (Chat 5)",
      trackerValue = 21
    },
    {
      id = "s399",
      highlights = {
        { id = 27582, coords = { 2962, 3351, 0 }, kind = "npc", name = "Sir Upticious" }
      },
      text = "Travel to White Knights' Castle in Falador (lodestone: Falador) and enter the courtyard. Talk to Sir Upticious near the entrance.",
      trackerValue = 22
    },
    {
      id = "s400",
      dialog = { "Azzanadra's Quest", "Any option" },
      highlights = {
        { id = 27596, coords = { 2982, 3342, 2 }, kind = "npc", name = "Father Frith" },
        { coords = { 2993, 3341, 0 }, kind = "tile" },
        { coords = { 2983, 3337, 1 }, kind = "tile" },
        { coords = { 2984, 3337, 1 }, kind = "tile" }
      },
      text = "Climb up the eastern ladder then up the staircase by Sir Renitee to the altar in the castle. (Chat 1) Talk to Father Frith. (Chat ~)",
      trackerValue = 23
    },
    {
      id = "s401",
      dialog = { "Any option" },
      highlights = {
        { id = 10108, coords = { 2987, 3337, 0 }, kind = "npc", name = "Sir Owen" }
      },
      text = "Go to the 1st floor^([US]), walk one room west from the ladder and talk to Sir Owen. (Chat ~)",
      trackerValue = 24
    },
    {
      id = "s402",
      highlights = {
        { id = 27596, coords = { 2982, 3342, 2 }, kind = "npc", name = "Father Frith" }
      },
      text = "Return upstairs and talk to Father Frith.",
      trackerValue = 25
    },
    {
      id = "s403",
      dialog = { "Ask about 'Azzanadra's Quest'.", "Any option" },
      highlights = {
        { id = 13277, coords = { 2959, 3336, 2 }, kind = "npc", name = "Sir Amik Varze" }
      },
      text = "Talk to Sir Amik Varze on the 3rd floor^([US]) in the west wing of the castle. (Chat 1-~)",
      trackerValue = 26
    },
    {
      id = "s404",
      dialog = { "Ask about Azzanadra's Quest.", "Any option" },
      highlights = {
        { id = 17420, coords = { 2976, 3342, 0 }, kind = "npc", name = "Padomenes" }
      },
      text = "Talk to Padomenes in the courtyard. (Chat 1-~)",
      trackerValue = 27
    },
    {
      id = "s405",
      dialog = { "Ask about Azzanadra's Quest." },
      highlights = {
        { id = 18944, coords = { 2981, 3335, 2 }, kind = "npc", name = "Sir Vyvin" }
      },
      text = "Talk to Sir Vyvin, found next to Father Frith on 3rd floor^([US]). (Chat 1)",
      trackerValue = 28
    },
    {
      id = "s406",
      highlights = {
        { id = 10108, coords = { 2987, 3337, 0 }, kind = "npc", name = "Sir Owen" }
      },
      text = "Talk to Sir Owen on the 1st floor^([US]), in the room west of the ladder.",
      trackerValue = 29
    },
    {
      id = "s407",
      dialog = { "Look for ritual documents." },
      highlights = {
        { coords = { 2985, 3337, 0 }, kind = "tile" }
      },
      text = "Search the nearby drawers. (Chat 1)",
      trackerValue = 30
    },
    {
      id = "s408",
      highlights = {
        { coords = { 2982, 3346, 1 }, kind = "tile" }
      },
      text = "Climb up the ladder into Sir Renitee's room and crack open the safe.",
      trackerValue = 31
    },
    {
      id = "s409",
      text = "*Right-click* cut clapper on the slayer bell to create a silent bell.",
      trackerValue = 32
    },
    {
      id = "s410",
      highlights = {
        { coords = { 3404, 3505, 0 }, kind = "tile" }
      },
      info = { "Use the Skeletal horror Teleport or an invitation box", "Alternatively, Fort Forinthry lodestone (lodestone: Fort Forinthry) and run east" },
      text = "Travel to the Paterdomus and enter the Mausoleum to the north.",
      trackerValue = 33
    },
    {
      id = "s411",
      highlights = {
        { coords = { 3422, 9890, 0 }, kind = "tile" }
      },
      text = "Use the silent bell on the well to create a silent bell (blessed).",
      trackerValue = 34
    },
    {
      id = "s412",
      highlights = {
        { coords = { 2979, 3340, 2 }, kind = "tile" },
        { coords = { 2979, 3341, 2 }, kind = "tile" },
        { coords = { 2979, 3342, 2 }, kind = "tile" },
        { coords = { 2980, 3342, 2 }, kind = "tile" },
        { coords = { 2980, 3341, 2 }, kind = "tile" },
        { coords = { 2980, 3340, 2 }, kind = "tile" }
      },
      text = "Return to Saradomin's throne in the White Knights' Castle by the altar and next to Father Frith on 3rd floor^([US]).",
      trackerValue = 35
    },
    {
      id = "s413",
      dialog = { "Saradomin!" },
      text = "Ring the bell *three times*, calling Saradomin's name each time. (Chat 1)",
      trackerValue = 36
    },
    {
      id = "s414",
      dialog = { "The world is in danger.", "Any option", "We need to find the eggs.", "We need your crown." },
      highlights = {
        { id = 14341, coords = { 2979, 3341, 0 }, kind = "npc", name = "Saradomin" },
        { coords = { 0, 0, 0 }, kind = "tile" }
      },
      text = "Speak to Saradomin. (Chat 3-~-2-1)",
      trackerValue = 37
    },
    {
      id = "s415",
      dialog = { "Any option" },
      highlights = {
        { id = 23746, coords = { 2466, 7593, 0 }, kind = "npc", name = "Azzanadra" }
      },
      text = "Travel to Kharid-et and talk to Azzanadra at the Praetorium war table. (Chat ~)",
      trackerValue = 38
    },
    {
      id = "s416",
      dialog = { "Yes.", "Any option", "Any option" },
      highlights = {
        { coords = { 2272, 3553, 0 }, kind = "tile" },
        { coords = { 2273, 3553, 0 }, kind = "tile" },
        { coords = { 2271, 3553, 0 }, kind = "tile" },
        { coords = { 2270, 3553, 0 }, kind = "tile" },
        { coords = { 2269, 3553, 0 }, kind = "tile" },
        { coords = { 2268, 3553, 0 }, kind = "tile" },
        { coords = { 2268, 3552, 0 }, kind = "tile" },
        { coords = { 2269, 3552, 0 }, kind = "tile" },
        { coords = { 2270, 3552, 0 }, kind = "tile" },
        { coords = { 2271, 3552, 0 }, kind = "tile" },
        { coords = { 2272, 3552, 0 }, kind = "tile" },
        { coords = { 2273, 3552, 0 }, kind = "tile" },
        { coords = { 2274, 3552, 0 }, kind = "tile" },
        { coords = { 2274, 3553, 0 }, kind = "tile" },
        { coords = { 2274, 3554, 0 }, kind = "tile" },
        { coords = { 2274, 3555, 0 }, kind = "tile" },
        { coords = { 2273, 3555, 0 }, kind = "tile" },
        { coords = { 2271, 3555, 0 }, kind = "tile" },
        { coords = { 2270, 3555, 0 }, kind = "tile" },
        { coords = { 2269, 3555, 0 }, kind = "tile" },
        { coords = { 2268, 3555, 0 }, kind = "tile" },
        { coords = { 2268, 3554, 0 }, kind = "tile" },
        { coords = { 2269, 3554, 0 }, kind = "tile" },
        { coords = { 2270, 3554, 0 }, kind = "tile" },
        { coords = { 2271, 3554, 0 }, kind = "tile" },
        { coords = { 2272, 3554, 0 }, kind = "tile" },
        { coords = { 2272, 3555, 0 }, kind = "tile" },
        { coords = { 2273, 3554, 0 }, kind = "tile" }
      },
      info = { "Use the Sixth-Age circuit or memory strands to teleport to Memorial to Guthix" },
      text = "Enter the pool at the Memorial to Guthix. (Chat 1-~-~)",
      trackerValue = 39
    },
    {
      id = "s417",
      dialog = { "Any option", "Any option" },
      highlights = {
        { id = 25556, coords = { 2204, 9104, 0 }, kind = "npc", name = "The Archivist" }
      },
      text = "Capture the 6 Archivist's memories, then talk to the Archivist . (Chat ~-~)",
      trackerValue = 40
    },
    { id = "s418", text = "Capture the 6 restricted memories.", trackerValue = 41 },
    {
      id = "s419",
      highlights = {
        { coords = { 2219, 9131, 0 }, kind = "tile" },
        { coords = { 2218, 9132, 0 }, kind = "tile" },
        { coords = { 2217, 9133, 0 }, kind = "tile" },
        { coords = { 2194, 9131, 0 }, kind = "tile" },
        { coords = { 2195, 9132, 0 }, kind = "tile" },
        { coords = { 2196, 9133, 0 }, kind = "tile" }
      },
      text = "Interact with each of the plinths in the north-west and north-east.",
      trackerValue = 42
    },
    {
      id = "s420",
      highlights = {
        { coords = { 2206, 9117, 0 }, kind = "tile" },
        { coords = { 2206, 9116, 0 }, kind = "tile" },
        { coords = { 2207, 9116, 0 }, kind = "tile" },
        { coords = { 2207, 9117, 0 }, kind = "tile" }
      },
      info = { "Capture the 6 restricted memories.", "Interact with each of the plinths at the north-west and north-east.", "Search the memory bud in the centre to receive a Restricted engram." },
      text = "Search the memory bud in the centre to receive a restricted engram.",
      trackerValue = 43
    },
    {
      id = "s421",
      highlights = {
        { coords = { 2267, 3554, 0 }, kind = "tile" },
        { coords = { 2267, 3553, 0 }, kind = "tile" },
        { coords = { 2268, 3553, 0 }, kind = "tile" },
        { coords = { 2268, 3554, 0 }, kind = "tile" }
      },
      text = "Leave the Hall of Memories and use the restricted engram on the fountain of energy.",
      trackerValue = 44
    },
    {
      id = "s422",
      info = { "Use the TokKul-Zo to teleport to the main plaza then run south and exit the volcano.", "Alternatively, fairy ring BLP is located near the fight cave. From here, leave the city through the exit to the south." },
      text = "Travel to the entrance of the TzHaar City.",
      trackerValue = 45
    },
    {
      id = "s423",
      highlights = {
        { id = 29379, coords = { 2843, 3168, 0 }, kind = "npc", name = "Trindine" }
      },
      text = "Talk to Trindine on the surface of Karamja (lodestone: Karamja) Volcano.",
      trackerValue = 46
    },
    {
      id = "s424",
      dialog = { "Any option" },
      highlights = {
        { id = 16218, coords = { 4666, 5069, 0 }, kind = "npc", name = "Ga'al" }
      },
      text = "Enter the city, talk to Ga'al just north of the entrance. (Chat ~)",
      trackerValue = 47
    },
    {
      id = "s425",
      highlights = {
        {
          id = 23665,
          coords = { 4668, 5151, 0 },
          kind = "npc",
          name = "Trindine (Tzhaar City Main Plaza)"
        }
      },
      text = "Go north to the main plaza, talk to Trindine.",
      trackerValue = 48
    },
    {
      id = "s426",
      highlights = {
        { id = 15195, coords = { 4676, 5156, 0 }, kind = "npc", name = "TokHaar-Hok" }
      },
      info = { "Travel to the TzHaar City library (north-west of the Main Plaza), go inside." },
      text = "Talk to TokHaar-Hok.",
      trackerValue = 49
    },
    {
      id = "s427",
      highlights = {
        { coords = { 4621, 5171, 0 }, kind = "tile" },
        { coords = { 4621, 5170, 0 }, kind = "tile" },
        { coords = { 4621, 5169, 0 }, kind = "tile" },
        { coords = { 4621, 5168, 0 }, kind = "tile" }
      },
      text = "Travel to the TzHaar City library (north-west of the main plaza), go inside.",
      trackerValue = 50
    },
    {
      id = "s428",
      highlights = {
        { id = 23665, coords = { 4436, 5072, 0 }, kind = "npc", name = "Trindine ( Tzhaar Library )" }
      },
      text = "Talk to Trindine.",
      trackerValue = 51
    },
    {
      id = "s20085",
      dialog = { "Any option" },
      highlights = {
        { id = 27618, coords = { 3103, 3171, 0 }, kind = "npc", name = "Wizard Trindy" }
      },
      info = { "Use the wicked hood, stardust, or traveller's necklace to teleport" },
      text = "Talk to Wizard Trindy on 1st floor^([US]) at the entrance of the Wizards' Tower. (Chat ~)",
      trackerValue = 52
    },
    {
      id = "s20086",
      highlights = {
        { coords = { 3096, 3156, 0 }, kind = "tile" },
        { coords = { 3096, 3155, 0 }, kind = "tile" },
        { coords = { 3097, 3155, 0 }, kind = "tile" },
        { coords = { 3097, 3156, 0 }, kind = "tile" },
        { coords = { 3093, 3153, 0 }, kind = "tile" },
        { coords = { 3094, 3153, 0 }, kind = "tile" },
        { coords = { 3093, 3152, 0 }, kind = "tile" },
        { coords = { 3094, 3152, 0 }, kind = "tile" },
        { coords = { 3092, 3156, 0 }, kind = "tile" },
        { coords = { 3092, 3155, 0 }, kind = "tile" },
        { coords = { 3091, 3155, 0 }, kind = "tile" },
        { coords = { 3091, 3156, 0 }, kind = "tile" },
        { coords = { 3093, 3159, 0 }, kind = "tile" },
        { coords = { 3093, 3158, 0 }, kind = "tile" },
        { coords = { 3094, 3158, 0 }, kind = "tile" },
        { coords = { 3094, 3159, 0 }, kind = "tile" }
      },
      text = "Search four bookcases to the west.",
      trackerValue = 53
    },
    {
      id = "s20087",
      highlights = {
        {
          id = 27618,
          coords = { 3108, 3153, 0 },
          kind = "npc",
          name = "Wizard Trindy ( at Eastern Bookcases )"
        }
      },
      text = "Talk to Wizard Trindy at the eastern bookcases.",
      trackerValue = 54
    },
    {
      id = "s20088",
      highlights = {
        { id = 23746, coords = { 2466, 7593, 0 }, kind = "npc", name = "Azzanadra" }
      },
      text = "Talk to Azzanadra at the Kharid-et Dig Site's praetorium war table.",
      trackerValue = 55
    },
    {
      id = "s20089",
      highlights = {
        { id = 23746, coords = { 3373, 2877, 0 }, kind = "npc", name = "Azzanadra" }
      },
      info = { "Use The Heart teleport and leave by the wooden lift.", "Desert amulet 2 and above to Nardah and run west" },
      text = "Talk to Azzanadra at the Heart of Gielinor.",
      trackerValue = 56
    },
    {
      id = "s20090",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3375, 2885, 0 }, kind = "tile" },
        { coords = { 3375, 2884, 0 }, kind = "tile" },
        { coords = { 3374, 2884, 0 }, kind = "tile" },
        { coords = { 3374, 2883, 0 }, kind = "tile" },
        { coords = { 3374, 2882, 0 }, kind = "tile" },
        { coords = { 3374, 2881, 0 }, kind = "tile" },
        { coords = { 3374, 2880, 0 }, kind = "tile" },
        { coords = { 3374, 2879, 0 }, kind = "tile" },
        { coords = { 3375, 2879, 0 }, kind = "tile" },
        { coords = { 3375, 2878, 0 }, kind = "tile" },
        { coords = { 3376, 2878, 0 }, kind = "tile" },
        { coords = { 3377, 2878, 0 }, kind = "tile" },
        { coords = { 3378, 2878, 0 }, kind = "tile" },
        { coords = { 3379, 2878, 0 }, kind = "tile" },
        { coords = { 3380, 2878, 0 }, kind = "tile" },
        { coords = { 3380, 2879, 0 }, kind = "tile" },
        { coords = { 3381, 2879, 0 }, kind = "tile" },
        { coords = { 3381, 2880, 0 }, kind = "tile" },
        { coords = { 3381, 2881, 0 }, kind = "tile" },
        { coords = { 3381, 2882, 0 }, kind = "tile" },
        { coords = { 3381, 2883, 0 }, kind = "tile" },
        { coords = { 3381, 2884, 0 }, kind = "tile" },
        { coords = { 3380, 2884, 0 }, kind = "tile" },
        { coords = { 3380, 2885, 0 }, kind = "tile" },
        { coords = { 3379, 2885, 0 }, kind = "tile" },
        { coords = { 3378, 2885, 0 }, kind = "tile" },
        { coords = { 3377, 2885, 0 }, kind = "tile" },
        { coords = { 3376, 2885, 0 }, kind = "tile" },
        { coords = { 3376, 2884, 0 }, kind = "tile" },
        { coords = { 3377, 2884, 0 }, kind = "tile" },
        { coords = { 3378, 2884, 0 }, kind = "tile" },
        { coords = { 3379, 2884, 0 }, kind = "tile" },
        { coords = { 3380, 2883, 0 }, kind = "tile" },
        { coords = { 3379, 2883, 0 }, kind = "tile" },
        { coords = { 3378, 2883, 0 }, kind = "tile" },
        { coords = { 3376, 2883, 0 }, kind = "tile" },
        { coords = { 3375, 2883, 0 }, kind = "tile" },
        { coords = { 3375, 2882, 0 }, kind = "tile" },
        { coords = { 3375, 2881, 0 }, kind = "tile" },
        { coords = { 3375, 2880, 0 }, kind = "tile" },
        { coords = { 3376, 2879, 0 }, kind = "tile" },
        { coords = { 3376, 2881, 0 }, kind = "tile" },
        { coords = { 3376, 2882, 0 }, kind = "tile" },
        { coords = { 3377, 2883, 0 }, kind = "tile" },
        { coords = { 3377, 2882, 0 }, kind = "tile" },
        { coords = { 3378, 2882, 0 }, kind = "tile" },
        { coords = { 3379, 2882, 0 }, kind = "tile" },
        { coords = { 3380, 2882, 0 }, kind = "tile" },
        { coords = { 3380, 2881, 0 }, kind = "tile" },
        { coords = { 3379, 2881, 0 }, kind = "tile" },
        { coords = { 3378, 2881, 0 }, kind = "tile" },
        { coords = { 3377, 2881, 0 }, kind = "tile" },
        { coords = { 3376, 2880, 0 }, kind = "tile" },
        { coords = { 3377, 2880, 0 }, kind = "tile" },
        { coords = { 3377, 2879, 0 }, kind = "tile" },
        { coords = { 3378, 2879, 0 }, kind = "tile" },
        { coords = { 3378, 2880, 0 }, kind = "tile" },
        { coords = { 3379, 2880, 0 }, kind = "tile" },
        { coords = { 3380, 2880, 0 }, kind = "tile" },
        { coords = { 3379, 2879, 0 }, kind = "tile" }
      },
      text = "Enter the Heart and continue the dialogue. (Chat 1)",
      trackerValue = 57
    },
    {
      id = "s20091",
      highlights = {
        { coords = { 3437, 7253, 0 }, kind = "tile" },
        { coords = { 3468, 7253, 0 }, kind = "tile" },
        { coords = { 3404, 7220, 0 }, kind = "tile" }
      },
      info = { "Bik's egg.", "Wen's egg.", "Ful's egg." },
      text = "Observe each of the eggs at the end of the corridors.",
      trackerValue = 58
    },
    {
      id = "s20092",
      highlights = {
        { id = 13929, coords = { 3440, 7219, 0 }, kind = "npc", name = "Ariane" }
      },
      text = "Talk to Ariane.",
      trackerValue = 59
    },
    {
      id = "s20093",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3371, 3179, 0 }, kind = "tile" },
        { coords = { 3373, 3179, 0 }, kind = "tile" },
        { coords = { 3372, 3179, 0 }, kind = "tile" },
        { coords = { 3374, 3179, 0 }, kind = "tile" },
        { coords = { 3375, 3179, 0 }, kind = "tile" }
      },
      text = "Return to Kharid-et and enter to the main fortress. (Chat 1)",
      trackerValue = 60
    },
    {
      id = "s20094",
      highlights = {
        { coords = { 2465, 7589, 0 }, kind = "tile" },
        { coords = { 2465, 7590, 0 }, kind = "tile" },
        { coords = { 2465, 7591, 0 }, kind = "tile" },
        { coords = { 2465, 7592, 0 }, kind = "tile" },
        { coords = { 2466, 7592, 0 }, kind = "tile" },
        { coords = { 2466, 7591, 0 }, kind = "tile" },
        { coords = { 2466, 7590, 0 }, kind = "tile" },
        { coords = { 2466, 7589, 0 }, kind = "tile" },
        { coords = { 2467, 7589, 0 }, kind = "tile" },
        { coords = { 2467, 7590, 0 }, kind = "tile" },
        { coords = { 2467, 7591, 0 }, kind = "tile" },
        { coords = { 2467, 7592, 0 }, kind = "tile" },
        { coords = { 2468, 7592, 0 }, kind = "tile" },
        { coords = { 2468, 7591, 0 }, kind = "tile" },
        { coords = { 2468, 7590, 0 }, kind = "tile" },
        { coords = { 2468, 7589, 0 }, kind = "tile" }
      },
      info = { "You need to walk into the room where the table is to start the dialogue" },
      text = "Walk to the praetorium war table.",
      trackerValue = 61
    },
    {
      id = "s20095",
      highlights = {
        { coords = { 2439, 7594, 0 }, kind = "tile" },
        { coords = { 2463, 7604, 0 }, kind = "tile" },
        { coords = { 2480, 7601, 0 }, kind = "tile" },
        { coords = { 2498, 7599, 0 }, kind = "tile" },
        { coords = { 2499, 7572, 0 }, kind = "tile" },
        { coords = { 2485, 7564, 0 }, kind = "tile" },
        { coords = { 2474, 7562, 0 }, kind = "tile" },
        { coords = { 2435, 7569, 0 }, kind = "tile" }
      },
      text = "Stand next to any four shadow anchors around Kharid-et (see the map).",
      trackerValue = 62
    },
    { id = "s20096", text = "Harvest Trindine wisps until you get 50 memories.", trackerValue = 63 },
    {
      id = "s20097",
      text = "Inspect the blank observation and *finish the dialogue or Ga'al will not spawn for the next step.*",
      trackerValue = 64
    },
    {
      id = "s20098",
      highlights = {
        { id = 16218, coords = { 4670, 5146, 0 }, kind = "npc", name = "Ga'al" }
      },
      text = "Return to the TzHaar City main plaza and talk to Ga'al.",
      trackerValue = 65
    },
    {
      id = "s20099",
      highlights = {
        { coords = { 3101, 3169, 0 }, kind = "tile" }
      },
      text = "Walk to the Wizards' Tower entrance to trigger the dialogue.",
      trackerValue = 66
    },
    {
      id = "s20100",
      dialog = { "Yes." },
      highlights = {
        { id = 25556, coords = { 2204, 9104, 0 }, kind = "npc", name = "The Archivist" },
        { coords = { 3377, 2882, 0 }, kind = "tile" }
      },
      text = "Return to the Hall of Memories and enter the pool (Chat 1) and talk to the Archivist.",
      trackerValue = 67
    },
    {
      id = "s20101",
      dialog = { "Yes.", "Any option" },
      highlights = {
        { id = 13929, coords = { 3445, 7214, 0 }, kind = "npc", name = "Ariane" }
      },
      info = { "Enter from the normal entrance, don't teleport straight in." },
      text = "Return to the Heart of Gielinor. (Chat 1) and talk to Ariane. A cutscene will follow. (Chat ~)",
      trackerValue = 68
    },
    {
      id = "s20102",
      highlights = {
        { id = 13929, coords = { 3445, 7214, 0 }, kind = "npc", name = "Ariane" }
      },
      text = "Talk to Ariane again.",
      trackerValue = 69
    },
    {
      id = "s20103",
      highlights = {
        { id = 13929, coords = { 2963, 3354, 0 }, kind = "npc", name = "Ariane" }
      },
      text = "Return to the White Knights' Castle, talk to Ariane on the bridge.",
      trackerValue = 70
    },
    {
      id = "s20104",
      dialog = { "Any option" },
      text = "A cutscene will follow. (Chat ~)",
      trackerValue = 71
    },
    {
      id = "s20105",
      highlights = {
        { id = 23746, coords = { 2466, 7593, 0 }, kind = "npc", name = "Azzanadra" }
      },
      info = { "You need 3 free backpack spaces upon quest completion for the experience lamps rewarded." },
      text = "Return to Kharid-et, talk to Azzanadra at the praetorium war table to complete the quest.",
      trackerValue = 72
    },
    { id = "s20106", text = "Quest complete!", trackerValue = 73 }
  },
  spec = "1.0"
}
