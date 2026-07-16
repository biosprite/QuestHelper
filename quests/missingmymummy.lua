return {
  id = "missingmymummy",
  title = "Missing My Mummy",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 35, text = "35 Construction" },
      { skill = "Cooking", level = 35, text = "35 Cooking" },
      { skill = "Crafting", level = 35, text = "35 Crafting" },
      { skill = "Magic", level = 35, text = "35 Magic" },
      { skill = "Prayer", level = 35, text = "35 Prayer" },
    },
    quests = {
      { title = "Icthlarin's Little Helper" },
      { title = "Diamond in the Rough" },
      { title = "The Golem" },
    },
  },
  itemsRequired = {
    { id = 1519, name = "1 willow log" },
    { id = 554, name = "20 fire runes" },
    { id = 1993, name = "Jug of wine" },
    { id = 2007, name = "Spice" },
    { id = 1947, name = "Wheat" },
    { id = 1931, name = "Empty pot" },
  },
  recommended = {
    items = {
      { name = "The explorer's ring 3 and above to teleport to Draynor" },
      { name = "Access to fairy rings (code DLQ)" },
      { name = "A charged ring of duelling, broomstick, or access to the Al Kharid lodestone" },
      { name = "Desert robes, an enchanted water tiara or waterskins" },
      { name = "Some food and prayer potions" },
    },
  },
  enemies = {
    { name = "3-11x Skeleton looters (level 42)" },
    { name = "Golem Guard (level 37)" },
    { name = "5x Tumeken's shadows (levels vary)" },
  },
  rewards = {
    other = {
      "7,000 Constitution XP lamp",
      "5,000 coins",
      "Increasing the Pharaoh Queen's completeness can be continued for further XP rewards",
    },
  },
  steps = {
    {
      id = "s4850",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 31712, coords = { 3121, 3259, 0 }, kind = "npc", name = "Leela" },
      },
      info = {
        "Players will need to kill monsters, bring armour and weapons appropriate for your combat level.",
        "If Leela does not show up in Draynor Village, you need to complete the Stolen Hearts and Diamond in the Rough quests first, even if Icthlarin's Little Helper is already completed.",
      },
      text = "Talk to Leela, north of the Draynor Village jail. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s4851",
      info = {
        "Quickest Transport: Fairy Ring - Code DLQ",
        "Second Quickest: Amulet of Glory to Shantay Pass and Carpet to Ruins of Uzer and run South.",
      },
      text = "Head to the pyramid, south of Uzer.",
      trackerValue = 1,
    },
    {
      id = "s4852",
      text = "Enter the Pyramid on the west side. In the initial east chamber, rummage and kill the skeleton for a canopic jar.",
      trackerValue = 2,
    },
    {
      id = "s4853",
      text = "Head north-west and through the imposing doors to the south.",
      trackerValue = 3,
    },
    {
      id = "s4854",
      text = "Kill the four skeletons in the room for a mummy hand and the scroll of the dead. The mummy hand and scroll of the dead don't appear in area loot, you need to right click to take them.",
      trackerValue = 4,
    },
    { id = "s4855", text = "Return to Leela in Draynor Village. (Chat 5)", trackerValue = 5 },
    {
      id = "s4856",
      info = {
        "Scroll of Praise Follow the steps below",
        "Get an Al Kharid flyer from Waseem the Leaflet Dropper north of the Al Kharid mine (at the entrance to the desert).",
        "With your Al Kharid flyer, talk to Reldo in the Varrock palace library about the pyramid. (Chat 3) or (Chat 4) He will give you a scroll of praise.",
        "Copied Name Papyrus and Mumm's Name Papyrus Follow the steps below.",
        "You need to use the sq'irkjuice on Ali Morrisane at his stall. Then talk with him. (Chat 3-1-4).",
        "Talk to him again with a ring of charos (a) equipped. (Chat 3-1-4).",
        "This step will only work after talking to the Wise Old Man during the Garden of Tranquillity, as the ring does not allow you to persuade people before this step.",
        "You should have received both a copied name papyrus and a mummy's name papyrus.",
        "Dont you dare destroy what you've obtained.",
      },
      text = "These steps are only required to rebuild the mummy to 100%. They are not needed to fully complete this quest. But you do need them to start The Curse of Arrav so just DO IT!",
      trackerValue = 6,
    },
    { id = "s4857", text = "Return to the pyramid with prayer points.", trackerValue = 7 },
    { id = "s4858", text = "Open the imposing door in the north-west corner.", trackerValue = 8 },
    {
      id = "s4859",
      info = {
        "You may be placed in the mummy's tomb after descending the stairs, past the puzzle. If so, you will need to cross the puzzle to do the next 4 steps.",
      },
      text = "Kill the golem and descend the stairs.",
      trackerValue = 9,
    },
    {
      id = "s4860",
      text = "Find a path of blue and green blocks or of red and yellow blocks all the way through.",
      trackerValue = 10,
    },
    {
      id = "s4861",
      info = { "If you spawn at the bottom of the northern staircase simply pick up the canopic jar to the west." },
      text = "Go across the tiled room and collect the first canopic jar to the west of the northern staircase.",
      trackerValue = 11,
    },
    {
      id = "s4862",
      info = {
        "One canopic jar can be found to the east and the other to the south next to the mummy with no hand.",
        'The fourth can be found on one of the skeleton bodies upstairs, "Rummage" them and defeat them.',
      },
      text = "Collect the two remaining canopic jars and mummy with no hand in the tunnels follow the steps in Additional Information.",
      trackerValue = 12,
    },
    {
      id = "s4863",
      info = { "You may go upstairs, and back downstairs to teleport to the tomb room to skip the tile puzzle." },
      text = "Use the mummy hand on the mummy with no hand. Return to the tiled room and cross towards the Empty Sarcophagus.",
      trackerValue = 13,
    },
    {
      id = "s4864",
      info = {
        "Place jar on the shelves 4 times.",
        "Fill the empty sarcophagus.",
        "Pray at the 5 broken statues.",
        "Repair the chair and table.",
        "Use spice on your jug of wine.",
        "Use wheat on your empty pot.",
        "Replace the pot and jug.",
        "Run east and kill the shadow. Then light the enchanted sconces in the following order: south, north, west, east. Shadows will spawn and must be killed between each sconce lighting.",
        "Return to the Queen's chamber and create the statue on the empty base, then carve it 2 times.",
      },
      text = "Rebuild the Tomb by follow the steps in Additional Information.",
      trackerValue = 14,
    },
    {
      id = "s4865",
      info = {
        "Not required for quest completion, only for 100% rebuild",
        "Right-click check-progress on your scroll of the dead or pyramid journal to verify you've rebuilt the mummy 75%, otherwise check any parts missed or 100% if you want to finish the mummy.",
      },
      text = "Talk to the Pharaoh Queen who has appeared in front of the table to give her the 3 papyri. (Chat 5)",
      trackerValue = 15,
    },
    { id = "s4866", text = "Talk to Leela in Draynor Village.", trackerValue = 16 },
    { id = "s4867", text = "Quest complete!", trackerValue = 17 },
  },
  spec = "1.0",
}
