return {
  id = "thedeathofchivalry",
  title = "The Death of Chivalry",
  members = false,
  questPoints = 3,
  itemsRequired = {
    { name = "5 free inventory slots" },
    {
      name = "Combat equipment (not required from the start, able to retrieve from the bank when necessary)",
    },
  },
  recommended = {
    items = {
      {
        name = "Speak to the Saradominist preacher at Lumbridge Castle and watch the opening and finale cutscenes from the Battle of Lumbridge.",
      },
      { name = "Food due to level scaling" },
    },
  },
  enemies = {
    { name = "5 black knights" },
    { name = "Fern" },
    { name = "Dawn, and several groups of summoned skeletons" },
    { name = "Sir Owen" },
  },
  rewards = {
    other = {
      "250 Magic XP and 250 Strength XP (during quest)",
      "500 combat XP lamp",
      "250 Prayer XP lamp",
      "Black Knight captain armour (cosmetic)",
      "Access to 2,500 coins, Sir Owen Sonde's shield, the Skull of Remembrance and elemental runes",
      "4 knight titles",
      "Ability to re-plant the Edgeville cabbage patch for 250 Farming XP (requires 7 Farming and 12 cabbage seeds)",
      "Access to Templar cosmetic override outfit in the Saradominist crypt",
      "Access to 3,500 combat XP lamp (requires 40 Strength and 40 in chosen skill)",
      "Access to 10,000 bonus Prayer XP (requires 60 Strength)",
      "Access to 60,000 Prayer XP lamp (requires 80 Strength and 65 Prayer)",
    },
  },
  steps = {
    {
      id = "s8665",
      dialog = { "The who with the what now?", "I guess I have one of those faces.", "Saradomin must have had a good reason..." },
      highlights = {
        { id = 28444, coords = { 3051, 3502, 0 }, kind = "npc", name = "Sir Owen" },
      },
      text = "Speak to Sir Owen in the garden north of the Edgeville (lodestone: Edgeville) Monastery. (Chat 1-1-1)",
      trackerValue = 0,
    },
    {
      id = "s8666",
      dialog = { "(Kneel before Saradomin.)", "How can I help?", "[Accept Quest]" },
      highlights = {
        { id = 29313, coords = { 3051, 3505, 0 }, kind = "npc", name = "Saradomin" },
      },
      info = { "Alternatively if aligned with another god. (Chat 1-~-~-OK)" },
      text = "Talk to Saradomin after the cutscene. (Chat 1-2-OK)",
      trackerValue = 1,
    },
    {
      id = "s8667",
      dialog = { "(Remain standing.)", "Any option", "Any option", "Accept Quest" },
      text = "Alternatively if aligned with another god. (Chat 1-~-~-OK)",
      trackerValue = 2,
    },
    {
      id = "s8668",
      text = "Pick up the suit of armour just south-west of you and equip it.",
      trackerValue = 3,
    },
    {
      id = "s8669",
      dialog = { "Yes, teleport us to the Black Knights' Fortress." },
      highlights = {
        { id = 29313, coords = { 3051, 3505, 0 }, kind = "npc", name = "Saradomin" },
      },
      text = "Talk to Saradomin. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s8670",
      highlights = {
        { coords = { 3022, 3538, 0 }, kind = "tile" },
      },
      text = "Open the Portcullis.",
      trackerValue = 5,
    },
    {
      id = "s8671",
      dialog = { "Any option", "He is my prisoner.", "No, I have something... special planned for him." },
      info = { "It is required to dismiss pets and familiars before proceeding." },
      text = "Fortress guard: (guaranteed suspicion on first chat option) (Chat ~-1-1)",
      trackerValue = 6,
    },
    {
      id = "s8672",
      dialog = { "Are you suggesting I cannot handle a mere knight of Saradomin?" },
      highlights = {
        { id = 18040, coords = { 3022, 3558, 0 }, kind = "npc", name = "Lieutenant York" },
      },
      text = "Head north, to Lieutenant York. (Chat 2)",
      trackerValue = 7,
    },
    {
      id = "s8673",
      dialog = { "What do you want, maggot?", "This prisoner is to be sacrificed." },
      highlights = {
        { coords = { 3001, 3579, 0 }, kind = "tile" },
      },
      text = "Head north-west, and climb up staircase. The fortress guard will stop you. (Chat 1-2)",
      trackerValue = 8,
    },
    {
      id = "s8674",
      dialog = { "Yes.", "I shall return after I deal with this Temple Knight." },
      highlights = {
        { id = 18044, coords = { 3022, 3546, 1 }, kind = "npc", name = "Hierophant Marius" },
      },
      text = "Head to the 2nd floor^([US]) to the south, talk to Hierophant Marius. (Chat 2-3)",
      trackerValue = 9,
    },
    {
      id = "s8675",
      dialog = { "I am bringing him to the tallest tower.", "We need him to recover the weapon of power, as you know." },
      highlights = {
        { coords = { 3031, 3539, 1 }, kind = "tile" },
      },
      text = "Head south-east of the room, and climb up staircase. The fortress guard will stop you. (Chat 2-1)",
      trackerValue = 10,
    },
    {
      id = "s8676",
      dialog = { "Stand aside. I will handle this.", "The prisoner stays with me." },
      highlights = {
        { id = 18048, coords = { 3022, 3553, 2 }, kind = "npc", name = "Lieutenant Graves" },
      },
      text = "Go upstairs, head north to Lieutenant Graves. (Chat 3-1)",
      trackerValue = 11,
    },
    {
      id = "s8677",
      highlights = {
        { coords = { 3022, 3553, 2 }, kind = "tile" },
      },
      text = "Search the Lieutenant's body, and choose whether you want to kill him or not. It doesn't matter.",
      trackerValue = 12,
    },
    {
      id = "s8678",
      highlights = {
        { coords = { 3031, 3578, 2 }, kind = "tile" },
      },
      text = "Head up the stairs in the north-east to the ritual chamber.",
      trackerValue = 13,
    },
    {
      id = "s8679",
      highlights = {
        { coords = { 3025, 3574, 3 }, kind = "tile" },
      },
      text = "Search the wardrobe for a Letter from Lord Daquarius.",
      trackerValue = 14,
    },
    {
      id = "s8680",
      highlights = {
        { coords = { 3026, 3571, 3 }, kind = "tile" },
      },
      text = "Search the box of candles for three red candles.",
      trackerValue = 15,
    },
    {
      id = "s8681",
      highlights = {
        { coords = { 3025, 3576, 3 }, kind = "tile" },
      },
      text = "Search the shelf for chalk.",
      trackerValue = 16,
    },
    {
      id = "s8682",
      dialog = { "Read the book." },
      highlights = {
        { coords = { 3028, 3576, 3 }, kind = "tile" },
      },
      text = "Pick up the Grimoire and read it. (Chat 1)",
      trackerValue = 17,
    },
    {
      id = "s8683",
      dialog = { "Use the chalk to repair the magic circle." },
      highlights = {
        { coords = { 3031, 3581, 3 }, kind = "tile" },
        { coords = { 3034, 3581, 3 }, kind = "tile" },
        { coords = { 3034, 3578, 3 }, kind = "tile" },
        { coords = { 3032, 3579, 3 }, kind = "tile" },
      },
      text = "Use a candle on each stand, and fix the symbol on the floor. (Chat 1)",
      trackerValue = 18,
    },
    {
      id = "s8684",
      highlights = {
        { coords = { 3031, 3581, 3 }, kind = "tile" },
        { coords = { 3034, 3581, 3 }, kind = "tile" },
        { coords = { 3034, 3578, 3 }, kind = "tile" },
      },
      text = "Light the candles.",
      trackerValue = 19,
    },
    {
      id = "s8685",
      dialog = { "Arom.", "Nahrea.", "Imperium." },
      highlights = {
        { coords = { 3031, 3581, 3 }, kind = "tile" },
      },
      text = "Chant over the north-west candle. (Chat 3-4-2)",
      trackerValue = 20,
    },
    {
      id = "s8686",
      dialog = { "Feritas.", "Silenti.", "Sepulchrum." },
      highlights = {
        { coords = { 3034, 3581, 3 }, kind = "tile" },
      },
      text = "Chant over the north-east candle. (Chat 2-4-2)",
      trackerValue = 21,
    },
    {
      id = "s8687",
      dialog = { "Igasac.", "Perdimit.", "Ebulam." },
      highlights = {
        { coords = { 3034, 3578, 3 }, kind = "tile" },
      },
      text = "Chant over the south-east candle. (Chat 4-2-4)",
      trackerValue = 22,
    },
    {
      id = "s8688",
      dialog = { "Yes, enter the portal." },
      highlights = {
        { coords = { 3033, 3579, 3 }, kind = "tile" },
      },
      info = { "You must remove the suit of armour that was equipped at the beginning of the quest." },
      text = "Enter the portal. (Chat 1)",
      trackerValue = 23,
    },
    { id = "s8689", text = "Defeat the three Black Knights.", trackerValue = 24 },
    { id = "s8690", text = "Search their bodies for Cage door key.", trackerValue = 25 },
    {
      id = "s8691",
      text = "Unlock the hanging cage to the north, freeing the Damsel.",
      trackerValue = 26,
    },
    {
      id = "s8692",
      dialog = { "Where are we?", "Who's Saint Elspeth?", "How did the Kinshra capture you?", "Continue.", "Let's take her with us." },
      text = "Talk to Dawn and learn all she knows. (Chat 1-2-3-4-1)",
      trackerValue = 27,
    },
    { id = "s8693", text = "Search the supply crate south of the portal.", trackerValue = 28 },
    { id = "s8694", text = "Enter the doorway to the east.", trackerValue = 29 },
    { id = "s8695", text = "Inspect the coffins or the heaps of bones.", trackerValue = 30 },
    { id = "s8696", text = "Open the portcullis to the south.", trackerValue = 31 },
    { id = "s8697", text = "Search the Black Knight's bodies.", trackerValue = 32 },
    {
      id = "s8698",
      dialog = {
        "I am ready to be judged.",
        "I fight to protect the innocent.",
        "I'm ready.",
        "I am ready to be judged.",
        "I fight to protect the innocent.",
        "I'm ready.",
      },
      info = { "If The Restless Ghost has been completed, (Chat 4-1-2)", "Dodge her charge ability." },
      text = "Talk to Fern and defeat her. (Chat 3-1-2)",
      trackerValue = 33,
    },
    { id = "s8699", text = "Head south, to the Wand of Resurrection.", trackerValue = 34 },
    {
      id = "s8700",
      info = { "The image of the completed puzzle is taken with the compass facing south." },
      text = "Solve the puzzle by matching the tiles to lower the barrier. (Solution)",
      trackerValue = 35,
    },
    {
      id = "s8701",
      dialog = { "I shall sacrifice my own blood.", "Yes." },
      text = "Try to take the wand. A chat option appears. Select offer to risk your life. (Chat 2-1)",
      trackerValue = 36,
    },
    {
      id = "s8702",
      dialog = { "Give me the wand or you won't live to regret it.", "Continue" },
      text = "Head north. Talk to Dawn. (Chat 3-2)",
      trackerValue = 37,
    },
    { id = "s8703", text = "Defeat the Black Knights and Sir Owen.", trackerValue = 38 },
    { id = "s8704", text = "Go north and open the portcullis.", trackerValue = 39 },
    {
      id = "s8705",
      text = "Kill Dawn. Refer to the full guide if you're having trouble.",
      trackerValue = 40,
    },
    { id = "s8706", text = "Search Dawn's body.", trackerValue = 41 },
    {
      id = "s8707",
      dialog = {
        "I've made my decision.",
        "I will give you the wand.",
        "Were we too late?",
        "Any option",
        "Why would you help us?",
        "Any option",
      },
      text = "Head south, enter the Portcullis and speak with Saradomin. (Chat 4-2-2-~-2-~)",
      trackerValue = 42,
    },
    {
      id = "s8708",
      text = "When Saradomin asks if the player wants to be teleported back to Edgeville (lodestone: Edgeville), it is recommended to stay in the tombs, to claim the extra post-quest rewards which require level 40 Strength and two other coffins requiring level 60 and 80 Strength.",
      trackerValue = 43,
    },
    { id = "s8709", text = "Quest complete!", trackerValue = 44 },
  },
  spec = "1.0",
}
