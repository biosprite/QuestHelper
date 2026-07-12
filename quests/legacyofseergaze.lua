return {
  id = "legacyofseergaze",
  title = "Legacy of Seergaze",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 29, text = "29 Agility" },
      { skill = "Construction", level = 20, text = "20 Construction" },
      { skill = "Crafting", level = 47, text = "47 Crafting" },
      { skill = "Firemaking", level = 40, text = "40 Firemaking" },
      { skill = "Magic", level = 49, text = "49 Magic" },
      { skill = "Mining", level = 35, text = "35 Mining" },
      { skill = "Slayer", level = 31, text = "31 Slayer" }
    },
    quests = {
      { title = "The Darkness of Hallowvale" },
      { title = "Priest in Peril" }
    }
  },
  itemsRequired = {
    { name = "Teak or higher-level pyre logs" },
    { name = "Enchant emerald tablet (if not on the standard spellbook)" },
    { name = "Necromancy or two different combat styles" },
    { id = 56392, name = "10 Nails" },
    { id = 453, name = "1 coal (can be obtained during quest)" },
    { id = 564, name = "1 cosmic rune" },
    { id = 556, name = "3 air runes" },
    { id = 2359, name = "1 mithril bar (can be obtained during quest)" },
    { id = 2355, name = "1 silver bar (can be obtained during quest)" },
    { id = 2961, name = "1 silver sickle (b) (can be obtained during quest)" },
    { id = 1605, name = "1 emerald" }
  },
  recommended = {
    items = {
      { name = "Teleport to Canifis" },
      { id = 29742, name = "Invitation Box" },
      { id = 9662, name = "Shortcut key" },
      { name = "Completion of Desert Treasure" },
      { oneOf = { { id = 2957, name = "Druid pouches" }, { id = 21451, name = "ouroboros pouch" } }, name = "Druid pouches or ouroboros pouch" },
      { name = "Food" },
      { id = 7648, name = "Rod of Ivandis" }
    }
  },
  enemies = {
    { name = "Fistandantilus level 77" },
    { name = "Zaromark Sliver level 77" },
    { name = "Vyrewatch level 70, 72, 75, or 78" }
  },
  rewards = {
    other = {
      "Tome of XP (three chapters, 2.5k XP each)",
      "3,000 Magic XP",
      "2,000 Agility XP",
      "4,000 Crafting XP",
      "2,000 Mining XP",
      "1,000 Construction XP",
      "2,000 Slayer XP",
      "Ivandis flail",
      "Blood talisman",
      "Ability to craft blood runes (77 Runecrafting)",
      "Access to Meiyerditch dungeon and a shortcut between Canifis and Meiyerditch",
      "Access to a furnace in Meiyerditch",
      "Access to the columbarium beneath Paterdomus and the ability to cremate vyre corpses",
      "Access to the vyrewatch event in Temple Trekking"
    }
  },
  steps = {
    {
      id = "s4436",
      text = "Items needed: Rod of Ivandis, or another silver weapon.",
      trackerValue = 0
    },
    {
      id = "s4437",
      text = "Items recommended: 2 different combat styles and equipment",
      trackerValue = 1
    },
    {
      id = "s4438",
      text = "Talk to the Mercenary Adventurer at the Temple Trekking ending point (west of Canifis). CKS or the Canifis lodestone are good options to reach the area quickly. (Chat OK)",
      trackerValue = 2
    },
    { id = "s4439", text = "Enter the Mausoleum west of the Adventurer.", trackerValue = 3 },
    { id = "s4440", text = "Talk to Drezel. (Chat 2-4)", trackerValue = 4 },
    {
      id = "s4441",
      text = "Go through the gate west of Drezel and climb down the stairs north of the well.",
      trackerValue = 5
    },
    {
      id = "s4442",
      text = "Search the broken wall storage unit east of the stairs, then go back up the stairs.",
      trackerValue = 6
    },
    {
      id = "s4443",
      text = "Exit the Mausoleum via the west entrance ladder, enter Paterdomus and head to the top floor.",
      trackerValue = 7
    },
    {
      id = "s4444",
      text = "After the cutscene, kill Fistandantilus and Zaromark Sliver (or wait until they time out and teleport away).",
      trackerValue = 8
    },
    {
      id = "s4445",
      text = "Both enemies have 2,750 life points, a combat level of 77, and a max hit of 220 in magic and ranged. These enemies will use prayer to become immune to your combat style, but do not protect against necromancy. Necromancy or multiple combat styles are recommended for this fight.",
      trackerValue = 9
    },
    { id = "s4446", text = "Search the crude table north-west of the room.", trackerValue = 10 },
    { id = "s4447", text = "Return to Drezel. (Chat 2)", trackerValue = 11 },
    {
      id = "s4448",
      text = "Talk to the Mercenary Adventurer and escort him the same way as any Burgh de Rott Ramble. (Chat 2-1)",
      trackerValue = 12
    },
    {
      id = "s4449",
      text = "Easy path recommended for least time and effort. Be sure to remove any melee-reducing equipment like ranged and magic armour. If you encounter juvinates, you will require your Rod of Ivandis or another silver weapon. If you end up at the swamp with the uncrossable river, trim the swamp tree with 3 vines, combine them and swing on the top branch.",
      trackerValue = 13
    },
    {
      id = "s4450",
      text = "Once in Burgh de Rott, if the dialogue does not automatically start, talk to the Mercenary Adventurer.",
      trackerValue = 14
    },
    {
      id = "s4451",
      text = "If no one with that name is present in Burgh de Rott, skip to the next step.",
      trackerValue = 15
    },
    { id = "s4452", text = "Climb down the trapdoor in the old inn (pub).", trackerValue = 16 },
    {
      id = "s4453",
      text = "Talk to Veliaf Hurtz until he gives you a crate. (Chat 2-3)",
      trackerValue = 17
    },
    { id = "s4454", text = "Climb up the ladder.", trackerValue = 18 },
    {
      id = "s4455",
      text = "Go south of Burgh de Rott and take the boat to Meiyerditch.",
      trackerValue = 19
    },
    {
      id = "s4456",
      text = "Go to the Meiyerditch Myreque base. Refer to the Meiyerditch shortcut guide for help. Being caught by the vyrewatch and sent to mines provides a fast and reliable route.",
      trackerValue = 20
    },
    {
      id = "s4457",
      text = "Talk to Flaygian Screwte, in the same room, and offer him your help. (Chat 3-4-5)",
      trackerValue = 21
    },
    {
      id = "s4458",
      text = "Ask Andiess Juip or Kael Forshaw in the same room about weapons. (Chat 2)",
      trackerValue = 22
    },
    {
      id = "s4459",
      text = "Search the middle bunk bed on the north wall (eastern section) of the room south of the NPCs near Mekritus for a book.",
      trackerValue = 23
    },
    { id = "s4460", text = "Read it and remember which page mentioned flails.", trackerValue = 24 },
    {
      id = "s4461",
      text = "Give the book to Flaygian, giving him the proper page number. He will give you 10 nails.",
      trackerValue = 25
    },
    {
      id = "s4462",
      text = "Head to the northernmost part of Meiyerditch and enter the house south of the house with the furnace (\"mass of debris\"). Refer to the image for the map location.",
      trackerValue = 26
    },
    { id = "s4463", text = "Use the Make-ladder option on the centre post.", trackerValue = 27 },
    { id = "s4464", text = "Climb up the post.", trackerValue = 28 },
    {
      id = "s4465",
      text = "Jump across the floorboards to the east, then to the north.",
      trackerValue = 29
    },
    { id = "s4466", text = "Jump west through the damaged wall.", trackerValue = 30 },
    { id = "s4467", text = "Climb up the ladder and search the trough.", trackerValue = 31 },
    { id = "s4468", text = "Take a piece of coal from the coal barrel.", trackerValue = 32 },
    {
      id = "s4469",
      text = "Go to the bottom floor and select \"dig\" on the mass of debris (right click).",
      trackerValue = 33
    },
    {
      id = "s4470",
      text = "If the \"dig\" option doesn't appear, you must go back to the top floor and search the trough",
      trackerValue = 34
    },
    {
      id = "s4471",
      text = "Use the coal on the furnace, then light the furnace.",
      trackerValue = 35
    },
    {
      id = "s4472",
      text = "Return and talk to Flaygian, then in the same room;",
      trackerValue = 36
    },
    {
      id = "s4473",
      text = "Take 2 silver and 2 mithril bars from the barrel on the northern wall.",
      trackerValue = 37
    },
    {
      id = "s4474",
      text = "Take a blessed sickle from the shelf on the south-western wall.",
      trackerValue = 38
    },
    { id = "s4475", text = "Go to the room east of the entrance.", trackerValue = 39 },
    {
      id = "s4476",
      text = "Search the crate for a chain link mould and add it to your tool belt.",
      trackerValue = 40
    },
    {
      id = "s4477",
      text = "Return to the furnace and make the Silvthril chain . It can be found by clicking on the silver bar in the smithing interface.",
      trackerValue = 41
    },
    {
      id = "s4478",
      text = "You do not need to make 2, you will have 1 bar of each type left. These are not used at any point in the quest.",
      trackerValue = 42
    },
    {
      id = "s4479",
      text = "Talk to Flaygian, then use the blessed sickle on him. (Chat 2)",
      trackerValue = 43
    },
    { id = "s4480", text = "Talk to Safalaan.", trackerValue = 44 },
    {
      id = "s4481",
      text = "Proceed to the laboratory; the building south-east of the furnace, third from the top on the east wall and through the slashed tapestry.",
      trackerValue = 45
    },
    { id = "s4482", text = "Dismiss any followers and climb down the stairs.", trackerValue = 46 },
    {
      id = "s4483",
      text = "After the cutscene, Look at one of the bodies. (Chat 2-3)",
      trackerValue = 47
    },
    {
      id = "s4484",
      text = "Search the door to the south and use the saw in your tool belt.",
      trackerValue = 48
    },
    {
      id = "s4485",
      text = "Go through the door, then after the cutscene continue down the long and winding tunnel.",
      trackerValue = 49
    },
    {
      id = "s4486",
      text = "Proceed north past the west mutated bloodveld (level 91, 95) and the east skeletal hands (level 70, 75) chambers.",
      trackerValue = 50
    },
    {
      id = "s4487",
      text = "Continue down the path to the large chamber where a raised coffin sits in the middle.",
      trackerValue = 51
    },
    {
      id = "s4488",
      text = "If you need runes for enchant emerald, search the corpse next to the rocks before continuing.",
      trackerValue = 52
    },
    {
      id = "s4489",
      text = "Search the strange stones in the northern part of the cavern.",
      trackerValue = 53
    },
    {
      id = "s4490",
      text = "Talk to Safalaan. There will be a cutscene and a fight against vyrewatches in which you cannot deal any damage, but the fight will end in another cutscene with Safalaan being attacked.",
      trackerValue = 54
    },
    {
      id = "s4491",
      text = "Make sure you have 4 free inventory spaces, then talk to Safalaan.",
      trackerValue = 55
    },
    { id = "s4492", text = "Use the emerald on the sickle.", trackerValue = 56 },
    { id = "s4493", text = "Use the Enchant Level 2 Jewellery spell on it.", trackerValue = 57 },
    { id = "s4494", text = "Use the chain on it.", trackerValue = 58 },
    { id = "s4495", text = "Talk to Safalaan.", trackerValue = 59 },
    {
      id = "s4496",
      text = "Go to the surface, equip the Ivandis flail, kill a vyrewatch, and pick up its corpse.",
      trackerValue = 60
    },
    { id = "s4497", text = "Return to Safalaan.", trackerValue = 61 },
    { id = "s4498", text = "Items needed: Teak pyre logs or better", trackerValue = 62 },
    {
      id = "s4499",
      text = "Return to the basement of the pub in Burgh de Rott and talk to Veliaf. Ask him what to do. (Chat 1-4-5)",
      trackerValue = 63
    },
    {
      id = "s4500",
      text = "Return to and talk to Drezel at the Paterdomus temple. (Chat 2-4)",
      trackerValue = 64
    },
    {
      id = "s4501",
      text = "Go through the gate, then down the stairs north of the well.",
      trackerValue = 65
    },
    {
      id = "s4502",
      text = "Use the pyre logs on a funeral pyre, then the vyre corpse. Light it.",
      trackerValue = 66
    },
    { id = "s4503", text = "Take the ornate tomb key.", trackerValue = 67 },
    {
      id = "s4504",
      text = "Use it on the wall storage unit from the beginning of the quest on the north-eastern side of the room (it is now sparkling) to acquire a blood talisman.",
      trackerValue = 68
    },
    {
      id = "s4505",
      text = "After the cutscene, go upstairs and ask Drezel what to do. If you still have the library key: (Chat 2-3). Otherwise, to bypass getting a new key. (Chat 2-2-3)",
      trackerValue = 69
    },
    { id = "s4506", text = "Report to Veliaf.", trackerValue = 70 },
    { id = "s4507", text = "Quest complete!", trackerValue = 71 }
  },
  spec = "1.0"
}
