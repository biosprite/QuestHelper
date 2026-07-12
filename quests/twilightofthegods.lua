return {
  id = "twilightofthegods",
  title = "Twilight of the Gods",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Divination", level = 80, text = "80 Divination" },
      { skill = "Thieving", level = 60, text = "60 Thieving" }
    },
    quests = {
      { title = "Twilight of the Gods" },
      { title = "Extinction" },
      { title = "Sins of the Father" },
      { title = "Desperate Measures" },
      { title = "Desperate Times" },
      { title = "The Needle Skips" },
      { title = "You Are It" },
      { title = "Eye of Het II" },
      { title = "Eye of Het I" },
      { title = "City of Senntisten" },
      { title = "Battle of the Monolith" },
      { title = "Broken Home" }
    },
    other = {
      { text = "Complete the base camp tutorial on Anachronia" },
      { text = "Complete the Eyes in Their Stars mystery" },
      { text = "Meet Naressa in Senntisten" }
    }
  },
  itemsRequired = {
    { id = 20268, name = "Infernal ashes (obtainable during the quest)" },
    { id = 229, name = "Vial (obtainable during the quest)" },
    { name = "At least three free spaces in backpack" }
  },
  recommended = {
    items = {
      { oneOf = { { id = 49429, name = "Archaeology journal" }, "masterArchaeologyOutfit" }, name = "Master archaeologist's outfit or Archaeology journal" },
      { name = "Activated Fort Forinthry lodestone or Varrock lodestone" },
      { name = "Quick access to fairy rings" },
      { id = 39486,
        name = "Memory strand (in currency pouch) or Sixth-Age circuit for a quick teleport to Memorial to Guthix"
      },
      { name = "Enriched pontifex shadow ring for a quick teleport to Senntisten" },
      { name = "Invitation Box for a quick teleport to the Empyrean Citadel" }
    }
  },
  enemies = {
    { name = "You may optionally Defeat multiple demons, so combat equipment is recommended." }
  },
  rewards = {
    other = {
      "Divination XP lamp (30,000 Divination XP)",
      "Magic XP lamp (30,000 Magic XP)",
      "Ring of the Abyss",
      "Order of Dis robes override",
      "5 x Chaos die reroll tokens",
      "Ability to use Chaos die reroll tokens.",
      "10% reduction of damage received in the Zamorak: Lord of Chaos encounter."
    }
  },
  steps = {
    {
      id = "s10251",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 29296, coords = { 3328, 3446, 0 }, kind = "npc", name = "Sir Cadian" }
      },
      info = { "To get there, you may use the Archaeology journal teleport and run north." },
      text = "Talk to Sir Cadian outside of the Senntisten surface entrance (Chat OK). Afterwards, talk to Sir Cadian again and finish the conversation.",
      trackerValue = 0
    },
    {
      id = "s10252",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3331, 3453, 0 }, kind = "tile" },
        { coords = { 3331, 3454, 0 }, kind = "tile" },
        { coords = { 3331, 3452, 0 }, kind = "tile" },
        { coords = { 3331, 3455, 0 }, kind = "tile" }
      },
      info = { "Do not use the pontifex ring's Senntisten teleport as it will exit the instance." },
      text = "Enter the nearby Ancient door. (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s10253",
      dialog = { "Any option", "I'll come with you now." },
      info = { "You can run past the enemies." },
      text = "Talk to Naressa or Gregorovic in the house near the southwest corner of Senntisten and agree to go with them to the asylum. (Chat ~-1)",
      trackerValue = 2
    },
    { id = "s10254", text = "Talk to Naressa or Gregorovic once inside.", trackerValue = 3 },
    {
      id = "s10255",
      info = { "Make sure to click-through the dialogue till it says \"Was that a clunk I heard upstairs?\" or you will not be able to find the key." },
      text = "Talk to them a second time and pull the crane lever under the desk, not the lever on the wall.",
      trackerValue = 4
    },
    {
      id = "s10256",
      info = { "If you cannot find the keys still, search the crate, then the bookcase upstairs, the drawer on the filing cabinet will be clickable after that." },
      text = "Head up the stairs, Search the drawer of the filing cabinet for a chain of keys (right top corner of cabinet).",
      trackerValue = 5
    },
    {
      id = "s10257",
      text = "To the east Search the notes on the ground near the northeastern bookcase for key instructions",
      trackerValue = 6
    },
    {
      id = "s10258",
      dialog = { "Short Purple Key" },
      info = { "The long or short purple key is usually the key to unlock the asylum gate. (Chat 6)", "This differs depending on a randomly generated riddle but can be brute-forced by testing each key." },
      text = "Head downstairs, Read the key instructions in order to figure out which key opens the gate.",
      trackerValue = 7
    },
    {
      id = "s10259",
      text = "Walk through the gate, Operate the asylum elevator inside for a short cutscene",
      trackerValue = 8
    },
    { id = "s10260", text = "Talk to Naressa and Gregorovic inside", trackerValue = 9 },
    {
      id = "s10261",
      text = "Enter the room to the east to be arrested by an abyssal savage",
      trackerValue = 10
    },
    {
      id = "s10262",
      dialog = { "Any option" },
      text = "Talk to Yk'Lagor, Cyrillus, or Dahaka in the room. (Chat ~)",
      trackerValue = 11
    },
    {
      id = "s10263",
      text = "Collect the following items from the area. Syringe from the crate of syringes in the incinerator room (south).",
      trackerValue = 12
    },
    {
      id = "s10264",
      text = "Infernal ashes from the spiky chair several rooms later (west). It is in small rectangular room with a single abyssal savage.",
      trackerValue = 13
    },
    {
      id = "s10265",
      text = "Vial from the crate of vials in the room directly north-east of Senecianus.",
      trackerValue = 14
    },
    {
      id = "s10266",
      text = "As you are collecting items you will have followed Rowena throughout the asylum until they reach a final room.",
      trackerValue = 15
    },
    {
      id = "s10267",
      text = "Speak to Senecianus (appearing as Rowena) in the north-western-most room, who will give you a Break Curse scroll.",
      trackerValue = 16
    },
    {
      id = "s10268",
      text = "Use the syringe on Senecianus to obtain a Syringe of Chthonian blood.",
      trackerValue = 17
    },
    {
      id = "s10269",
      text = "Start returning back to starting room where Yk'Lagor is located. Along the way you will be creating the cure.",
      trackerValue = 18
    },
    {
      id = "s10270",
      text = "Fill the vial using the sink in the southwestern operating room to obtain Vial of vile water.",
      trackerValue = 19
    },
    {
      id = "s10271",
      text = "*Right-click* use the Infernal ashes on the vial to obtain Experimental potion 6. Be careful not to scatter the infernal ashes.",
      trackerValue = 20
    },
    {
      id = "s10272",
      text = "Use the blood syringe on the Experimental potion 6 to create the SIPD cure.",
      trackerValue = 21
    },
    {
      id = "s10273",
      dialog = { "Yes." },
      text = "Talk to Yk'Lagor with the SIPD cure. (Chat 1)",
      trackerValue = 22
    },
    {
      id = "s10274",
      dialog = { "This is for the best, Greg." },
      text = "Talk to Yk'Lagor again and watch the cutscene. (Chat 1)",
      trackerValue = 23
    },
    {
      id = "s10275",
      text = "Continue the dialogue and the group will agree to go to Falador (lodestone: Falador).",
      trackerValue = 24
    },
    {
      id = "s10276",
      dialog = { "Yes." },
      highlights = {
        { id = 29313, coords = { 2980, 3341, 2 }, kind = "npc", name = "Saradomin" }
      },
      text = "Speak to Saradomin on his throne in the White Knights' Castle in Falador (lodestone: Falador) and agree to continue the quest. (Chat 1)",
      trackerValue = 25
    },
    {
      id = "s10277",
      highlights = {
        { id = 29313, coords = { 2980, 3341, 2 }, kind = "npc", name = "Saradomin" }
      },
      info = { "You may need to speak multiple times until your quest journal states \"The White Knights in the Jolly Boar Inn\" as the next step." },
      text = "Speak to Saradomin again.",
      trackerValue = 26
    },
    {
      id = "s10278",
      info = { "Sir Cull", "Sir Berus", "Sir Dated", "Sir Plus" },
      text = "Talk to the four white knights at the Jolly Boar Inn near the Fort Forinthry lodestone. (lodestone: Fort Forinthry)",
      trackerValue = 27
    },
    {
      id = "s10279",
      dialog = { "Yes." },
      text = "Enter the Infernal Source Dig Site archaeology dungeon just west of the inn. (Chat 1)",
      trackerValue = 28
    },
    {
      id = "s10280",
      dialog = { "Growth through chaos.", "Philippa Wharton.", "Dagon." },
      text = "Talk to Blythe. (Chat 1-3-2)",
      trackerValue = 29
    },
    {
      id = "s10281",
      text = "Put on the cultists robes and climb down the secret passage to the north.",
      trackerValue = 30
    },
    {
      id = "s10282",
      text = "Pickpocket cultists until you get a cast iron key. *Can be done by repeatedly pickpocketing the same cultist.*",
      trackerValue = 31
    },
    {
      id = "s10283",
      dialog = { "Yes.", "Domine fortis chaos", "In sanguine et in morte", "Honoramus tibi hoc sacrificium" },
      text = "Collect information about the cult; Go north, talk to Wilona and join the ritual circle (Chat 1-2-2-3)",
      trackerValue = 32
    },
    { id = "s10284", text = "Talk to Audrey in the same room as Wilona.", trackerValue = 33 },
    { id = "s10285", text = "Talk to Ridley in the hallway.", trackerValue = 34 },
    { id = "s10286", text = "Talk to Edda in the southeast room.", trackerValue = 35 },
    {
      id = "s10287",
      text = "In the south-east room search the crate against the southern wall for spare cultist robes, and talk to Tyne in the cell in the south central room.",
      trackerValue = 36
    },
    {
      id = "s10288",
      text = "Once all 5 pieces of information are obtained, return to Saradomin in the White Knights' Castle in Falador (lodestone: Falador).",
      trackerValue = 37
    },
    {
      id = "s10289",
      dialog = { "Yes.", "Any option" },
      text = "Talk to Saradomin and agree to continue the quest. then speak to him again for a skippable cutscene. (Chat 1)",
      trackerValue = 38
    },
    {
      id = "s10290",
      text = "Talk to Saradomin after the cutscene and go through all the dialogue options. (Chat 1-2-3)",
      trackerValue = 39
    },
    {
      id = "s10291",
      highlights = {
        { id = 29789, coords = { 2977, 3332, 1 }, kind = "npc", name = "Adrasteia" }
      },
      text = "Go down one floor, and talk to Adrasteia on the southern side near the bookcase; east of the interrogation racks. (If she is not there, check the next room or lobby and return.)",
      trackerValue = 40
    },
    {
      id = "s10292",
      dialog = { "Yes" },
      info = { "Use the Archaeology journal teleport and run south-west" },
      text = "Talk to the Tree of Balance, south-west of the Archaeology Campus (Archaeology Tutor). (Chat 1)",
      trackerValue = 41
    },
    { id = "s10293", text = "Talk to the guardians of Guthix for a cutscene.", trackerValue = 42 },
    {
      id = "s10294",
      highlights = {
        { id = 29313, coords = { 2980, 3341, 2 }, kind = "npc", name = "Saradomin" }
      },
      text = "Return to Saradomin in the White Knights' Castle (lodestone: Falador) and talk to him for an Energy scanner.",
      trackerValue = 43
    },
    {
      id = "s10295",
      info = { "You can teleport directly to the Memorial using either Sixth-Age circuit or by using memory strand from the currency pouch" },
      text = "Scan with the energy scanner, then go to the Memorial to Guthix",
      trackerValue = 44
    },
    {
      id = "s10296",
      text = "Stand in front of the pool and talk to the Archivist.",
      trackerValue = 45
    },
    {
      id = "s10297",
      info = { "You can use the elder divination outfit for a direct teleport to the gleaming wisp colony, or Karamja gloves 3 or higher to teleport nearby to the Shilo Village mine." },
      text = "Scan with the energy scanner, then go to the gleaming wisp divination site south-east of the Karamja lodestone (lodestone: Karamja) and interact with the green mystical wisp.",
      trackerValue = 46
    },
    {
      id = "s10298",
      text = "Talk to the confused automaton and complete all the dialogue.",
      trackerValue = 47
    },
    {
      id = "s10299",
      dialog = { "Yes", "Yes - please send me in." },
      info = { "You can use the Boss portal to Solak, fairy ring BJS if repaired (Take 5 Bittercap mushroom to repair it if you have not) and then interact with the magical mushrooms, the elder divination outfit to the incandescent wisp colony, or BKP and then run west to the standstone to get to the Lost Grove." },
      text = "Exit the unstable rift and scan with the energy scanner again, then talk to Merethiel at the Lost Grove. (Chat 1-1)",
      trackerValue = 48
    },
    { id = "s10300", text = "Talk to the Guardians of Guthix once inside.", trackerValue = 49 },
    {
      id = "s10301",
      dialog = { "Yes" },
      info = { "You can quickly get to her using the Archaeology teleport or the master archaeologist's outfit teleport to Collectors, then Isaura. (0→4)" },
      text = "Talk to Isaura at the Black Knights' Base (northeastern corner of the base, next to the kitchen) in the Taverley Dungeon (lodestone: Taverley) for a crate of birds. (Chat 1)",
      trackerValue = 50
    },
    {
      id = "s10302",
      dialog = { "Yes", "Yes - please send me in." },
      text = "Return to The Lost Grove, then talk to Merethiel. (Chat 1-1)",
      trackerValue = 51
    },
    { id = "s10303", text = "Speak to Juna once inside.", trackerValue = 52 },
    {
      id = "s10304",
      text = "Place effigy on the stone circle in the middle of the arena.",
      trackerValue = 53
    },
    {
      id = "s10305",
      text = "Harvest from the energy spring until you have 52 Guthixian energy.",
      trackerValue = 54
    },
    {
      id = "s10306",
      text = "Create all of the letters at the offering cradle (the large orb in the middle of the area).",
      trackerValue = 55
    },
    {
      id = "s10307",
      text = "Collect four stone circle building kits from the material cart slightly north-east of Juna and construct four empty stone circles starting from the west.",
      trackerValue = 56
    },
    {
      id = "s10308",
      info = { "For each ritual phase, the order of words is random per player.", "To spell words, add a rune (letter) on each of the stone circles you've just constructed.", "Words are spelled in clockwise orientation on the stone circles along the perimeter of the arena.", "To attempt the word you spelled, place effigy on stone circle, followed by \"start ritual\".", "Each successful ritual phase will yield the chat message: Ritual #: #/3 words completed.", "Unsuccessful attempts will result in a message sent in chat, it uses \"wordle\" highlighting. If none of the runes are correct it will be Gray, If one rune is correct, but in the wrong location, it will be Orange. If that rune is correct it will be Green." },
      text = "Start completing the rituals. Additional Information contains tips.",
      trackerValue = 57
    },
    {
      id = "s10309",
      info = { "H A L T", "W A R D", "G O D S" },
      text = "In the first ritual, the words are; in no certain order:",
      trackerValue = 58
    },
    { id = "s10310", text = "Talk to Juna.", trackerValue = 59 },
    {
      id = "s10311",
      text = "Collect from the material cart again and build the 5th stone circle.",
      trackerValue = 60
    },
    {
      id = "s10312",
      info = { "L E A V E", "A N I M A", "A E G I S" },
      text = "In the second ritual, the words are; in no certain order:",
      trackerValue = 61
    },
    { id = "s10313", text = "Talk to Juna.", trackerValue = 62 },
    {
      id = "s10314",
      text = "Collect from the material cart again and build the 6th stone circle.",
      trackerValue = 63
    },
    {
      id = "s10315",
      info = { "B A N I S H", "S H I E L D", "D I V I N E" },
      text = "In the third ritual, the words are; in no certain order:",
      trackerValue = 64
    },
    { id = "s10316", text = "Talk to Juna.", trackerValue = 65 },
    {
      id = "s10317",
      dialog = { "Yes." },
      text = "Return to Saradomin's throne at the White Knights' Castle at Falador (lodestone: Falador) and speak to Adrasteia. (Chat 1)",
      trackerValue = 66
    },
    { id = "s10318", text = "Talk to Adrasteia again.", trackerValue = 67 },
    {
      id = "s10319",
      dialog = { "Yes please.", "Yes", "Yes" },
      info = { "Alternatively use the invitation box. (Chat 1-1)" },
      text = "Go to the Empyrean Citadel (Adrasteia offers to teleport you). (Chat 1)",
      trackerValue = 68
    },
    { id = "s10320", text = "Talk to the gods.", trackerValue = 69 },
    {
      id = "s10321",
      text = "Interact with the fake quest completion certificate and talk to the voices in your head.",
      trackerValue = 70
    },
    { id = "s10322", text = "Quest Complete!", trackerValue = 71 }
  },
  spec = "1.0"
}
