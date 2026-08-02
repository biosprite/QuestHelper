return {
  id = "afairytaleiiibattleatorksrift",
  title = "A Fairy Tale III: Battle at Ork's Rift",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Farming", level = 54, text = "54 Farming" },
      { skill = "Thieving", level = 51, text = "51 Thieving" },
      { skill = "Crafting", level = 36, text = "36 Crafting" },
    },
    quests = {
      { title = "A Fairy Tale II: Cure a Queen" },
    },
  },
  itemsRequired = {
    { id = 1927, name = "Bucket of milk" },
    { oneOf = { { id = 772, name = "Dramen staff" }, { id = 9084, name = "Lunar staff" } }, name = "Dramen staff or Lunar staff" },
    { id = 5329, name = "Secateurs (can be obtained during the quest)" },
    { id = 2347, name = "Hammer (can be obtained during the quest)" },
  },
  recommended = {
    items = {
      { name = "37 Prayer for Protect from Magic" },
      { name = "1-3 Prayer potions" },
      { name = "Potions that improve your combat abilities" },
      { name = "Good weapon and armour (Dragon equipment or better)" },
      { name = "Some food, beltfish or better" },
      { id = 1519, name = "8 Willow logs (85 Firemaking required for this optional step)" },
      { name = "4 regular planks and 8 nails of any kind to repair the bridge" },
    },
  },
  enemies = {
    { name = "General Gromblod, General Shredflesh, and General Bre'egth (level 85)" },
    {
      name = "A number of Ork warriors (level 79) (can be avoided entirely by attacking General Gromblod immediately)",
    },
    { name = "Fairy Godfather (level 84)" },
  },
  rewards = {
    other = { "11,000 Farming XP", "11,000 Thieving XP", "11,000 Magic XP", "1,000 Summoning XP", "1,000 Crafting XP" },
  },
  steps = {
    {
      id = "s55",
      dialog = { "Of course I'll help. What do I need to do?", "Please teleport me there right away!" },
      highlights = {
        { id = 11435, coords = { 2452, 4397, 0 }, kind = "npc", name = "Fairy Very Wise" },
      },
      info = {
        "If you cannot start the quest, enter and leave Zanaris via fairy rings repeatedly until Fairy Very Wise appears and talks to you.",
        "It may require up to *30 minutes* after completing A Fairy Tale II - Cure a Queen.",
        "If you've declined her before, you have to travel by fairy ring BIR to reach her.",
        "If you mess up the chat options, use the fairy ring to get to the Fairy Resistance headquarters (AIR, DLR, DJQ, AJS)",
      },
      text = "Use any fairy ring to travel to Zanaris. Talk to Fairy Very Wise and accept her offer (Chat 4-1).",
      trackerValue = 0,
    },
    {
      id = "s56",
      dialog = { "Yes, I'll help.", "[Accept Quest]" },
      highlights = {
        { id = 11380, coords = { 1578, 4241, 0 }, kind = "npc", name = "Fairy Queen" },
        { coords = { 1584, 4241, 0 }, kind = "tile" },
      },
      info = { "The Tooth Fairy talks to you automatically" },
      text = "Talk to the Fairy Queen south-east in the headquarters and then finish talking to the Tooth Fairy. (Chat 2-OK)",
      trackerValue = 1,
    },
    {
      id = "s57",
      dialog = { "Show a non-flickering briefing." },
      highlights = {
        { coords = { 1584, 4241, 0 }, kind = "tile" },
      },
      text = "Be wary of cutscenes that may trigger epilepsy. Turn-on the projector to watch the first briefing. (Chat 2)",
      trackerValue = 2,
    },
    {
      id = "s58",
      dialog = { "Right, I understand about fairy tooth magic now.", "Yes, I'm ready." },
      highlights = {
        { id = 11376, coords = { 1583, 4242, 0 }, kind = "npc", name = "Tooth Fairy" },
        { coords = { 1584, 4241, 0 }, kind = "tile" },
      },
      info = { "Don't skip the cutscenes or you'll just have to repeat them" },
      text = "The Tooth Fairy will talk to you again after the briefing. (Chat 5-1) Turn-on the projector to watch the second briefing.",
      trackerValue = 3,
    },
    {
      id = "s59",
      dialog = { "Yes, I'll go and collect your wand." },
      text = "After both briefings, agree to collect her wand. (Chat 3)",
      trackerValue = 4,
    },
    {
      id = "s60",
      highlights = {
        { coords = { 1567, 4261, 0 }, kind = "tile" },
        { coords = { 1568, 4263, 0 }, kind = "tile" },
      },
      info = { "Run north-west and take a hammer and secateurs if you didn't bring any." },
      text = "Use the hammer on the secateurs.",
      trackerValue = 5,
    },
    {
      id = "s61",
      highlights = {
        { coords = { 2379, 4468, 0 }, kind = "tile" },
      },
      text = "Go to the house north-west of Zanaris bank. Use your tooth extractor on the door to pick the lock on it.",
      trackerValue = 6,
    },
    {
      id = "s62",
      dialog = { "Can I do something for you...in return for the wand?" },
      highlights = {
        { id = 11309, coords = { 2376, 4468, 0 }, kind = "npc", name = "Gnarly" },
      },
      text = "Talk to Gnarly. (Chat 4)",
      trackerValue = 7,
    },
    {
      id = "s63",
      dialog = {
        "You're a wonderful guard tooth with lovely cusps.",
        "I can see your bicuspid ancestry is an example to all molar-kind.",
        "Your enamel shimmers like a river of silver in the moonlight.",
        "I've never seen such amazing, inspired and dream-like toothiness.",
      },
      highlights = {
        { id = 11309, coords = { 2376, 4468, 0 }, kind = "npc", name = "Gnarly" },
      },
      info = {
        "You're a wonderful guard tooth with lovely cusps.",
        "I can see your bicuspid ancestry is an example to all molar-kind.",
        "Your enamel shimmers like a river of silver in the moonlight.",
        "I've never seen such amazing, inspired and dream-like toothiness.",
      },
      text = "Give Gnarly 3 compliments from* the Additional Info - the order can be random*",
      trackerValue = 8,
    },
    {
      id = "s64",
      dialog = { "Okay, I'll close my eyes.", "Okay, okay! Keep your enamel on, I'll pick you up." },
      highlights = {
        { id = 11309, coords = { 2376, 4468, 0 }, kind = "npc", name = "Gnarly" },
      },
      text = "Use the bucket of milk on him, (Chat 2-2). Gnarly should jump into your inventory.",
      trackerValue = 9,
    },
    {
      id = "s65",
      highlights = {
        { id = 11376, coords = { 1583, 4243, 0 }, kind = "npc", name = "Tooth Fairy" },
        { coords = { 1584, 4241, 0 }, kind = "tile" },
      },
      text = "Talk to the Tooth Fairy (Fairy Resistance HQ) in the south-east room and watch another briefing by turning on the projector.",
      trackerValue = 10,
    },
    {
      id = "s66",
      dialog = { "Yes, I understand all of that.", "Yes, I accept.", "Pain? Bring it on! Replace my tooth.", "Okay, thanks." },
      text = "After the briefing, agree to the tooth extraction. (Chat 2-2-3-4)",
      trackerValue = 11,
    },
    {
      id = "s67",
      highlights = {
        { coords = { 1583, 4237, 0 }, kind = "tile" },
      },
      text = "Step onto the yellow flowers and use the wave emote. There will be a cutscene.",
      trackerValue = 12,
    },
    {
      id = "s68",
      dialog = { "What's wrong with your mouth?" },
      highlights = {
        { id = 11318, coords = { 2401, 4453, 0 }, kind = "npc", name = "General Bre'egth" },
      },
      text = "Talk to General Bre'egth outside of the Zanaris mill, north-west of the fairy ring. (Chat 3)",
      trackerValue = 13,
    },
    {
      id = "s69",
      dialog = { "Do you know anything about K'Chunk?" },
      highlights = {
        { coords = { 2396, 4456, 0 }, kind = "tile" },
      },
      text = "Talk to any other Ork about K'Chunk. (Chat 4)",
      trackerValue = 14,
    },
    {
      id = "s70",
      dialog = { "What do you know about K'Chunk?" },
      highlights = {
        { id = 4455, coords = { 2414, 4434, 0 }, kind = "npc", name = "Fairy Fixit" },
      },
      info = { "Before leaving it is highly recommended to go to Zanaris Bank and pull out the Recommended Items" },
      text = "Run to the fairy ring, talk to Fairy Fixit about K'Chunk. (Chat 2)",
      trackerValue = 15,
    },
    {
      id = "s71",
      dialog = { "You knocked out Bre'egth's tooth, didn't you?" },
      highlights = {
        { id = 11320, coords = { 3763, 2922, 0 }, kind = "npc", name = "K'Chunk" },
      },
      text = "Teleport to DIP and talk to K'Chunk. (Chat 4)",
      trackerValue = 16,
    },
    {
      id = "s72",
      highlights = {
        { id = 11320, coords = { 3763, 2923, 0 }, kind = "npc", name = "K'Chunk" },
      },
      info = {
        "If you have the 4 regular planks and 8 nails of any kind, you can fix one of the bridges by using a plank on the bridge. The other side must be fixed from the other side.",
        "IF you have 85 Firemaking, you can light the fire for 10k xp",
      },
      text = "Pickpocket him for the tooth. Before leaving for the next step read Additional Info.",
      trackerValue = 17,
    },
    {
      id = "s73",
      dialog = { "Have you seen Gromblod?" },
      highlights = {
        { id = 4441, coords = { 3027, 4520, 0 }, kind = "npc", name = "Wood Dryad" },
      },
      text = "Teleport to BKQ and run down the waterfall to talk to the Wood Dryad to the south-west. (Chat 2)",
      trackerValue = 18,
    },
    {
      id = "s74",
      highlights = {
        { id = 11312, coords = { 3034, 4509, 0 }, kind = "npc", name = "General Gromblod" },
      },
      text = "Talk to General Gromblod.",
      trackerValue = 19,
    },
    {
      id = "s75",
      highlights = {
        { id = 4441, coords = { 3027, 4520, 0 }, kind = "npc", name = "Wood Dryad" },
      },
      text = "Talk to the Wood Dryad again.",
      trackerValue = 20,
    },
    {
      id = "s76",
      highlights = {
        { coords = { 2730, 2744, 0 }, kind = "tile" },
        { coords = { 2730, 2745, 0 }, kind = "tile" },
        { coords = { 2731, 2745, 0 }, kind = "tile" },
        { coords = { 2731, 2744, 0 }, kind = "tile" },
        { coords = { 2738, 2740, 0 }, kind = "tile" },
      },
      text = "Teleport to CLR, pick a mango and then unblock the Hollow log to the south-east.",
      trackerValue = 21,
    },
    {
      id = "s77",
      highlights = {
        { id = 11312, coords = { 3034, 4509, 0 }, kind = "npc", name = "General Gromblod" },
      },
      text = "Travel via fairy ring back to BKQ and talk to Grombold, giving him the mango.",
      trackerValue = 22,
    },
    {
      id = "s78",
      highlights = {
        { coords = { 3032, 4490, 0 }, kind = "tile" },
      },
      text = "Pick up the mango with tooth and use the tooth extractor on it.",
      trackerValue = 23,
    },
    {
      id = "s79",
      dialog = {
        "Can I help with something?",
        "So your tooth is really hurting, is it?",
        "Which tooth is it that's so terribly painful and hurting?",
        "And the pain is very high is it?",
        "I'm a dentist; I can extract it for you!",
      },
      highlights = {
        { id = 11314, coords = { 2467, 4204, 0 }, kind = "npc", name = "General Shredflesh" },
      },
      info = {
        '"What\'s a bit of pain for a huge ork hero like you?"',
        '"If the tooth isn\'t pulled out, all your teeth will hurt much worse!"',
        '"Let me pull it! What are you, an ork or a goblin?"',
        "\"I'll make sure it doesn't hurt a bit; I'm a professional.\"",
      },
      text = "Teleport to ALP and talk to General Shredflesh. (Chat 4-1-2-3-4). You have to calm him down with the *responses in Additional Info*. Then use the tooth extractactor on him.",
      trackerValue = 24,
    },
    {
      id = "s80",
      highlights = {
        { coords = { 2467, 4209, 0 }, kind = "tile" },
      },
      text = "Clear-rocks the pile of rock behind him if you haven't yet already.",
      trackerValue = 25,
    },
    {
      id = "s81",
      dialog = { "Okay, thanks." },
      highlights = {
        { id = 11376, coords = { 1584, 4243, 0 }, kind = "npc", name = "Tooth Fairy" },
      },
      info = { "You should have a wand at the end" },
      text = "Go back and talk to the Tooth Fairy in the hideout and turn on the projector to watch another briefing (Chat 5)",
      trackerValue = 26,
    },
    { id = "s82", text = "Prepare for combat, Read the Additional Info", trackerValue = 27 },
    {
      id = "s83",
      highlights = {
        { coords = { 1636, 4134, 0 }, kind = "tile" },
      },
      info = {
        "You will not use the fairy wand as a weapon, but you will need it during the fight to heal the farming patches and the friendly generals.",
        "You can also use the fairy wand to access the fairy ring system, so you can bank your Dramen or Lunar staff at this point.",
        "If the fairy ring at BIR does not appear, lobby and start over.",
      },
      text = "Prepare for combat and teleport to BIR, DIP, CLR, ALP. Look through fairy tree where you'll encounter a cutscene.",
      trackerValue = 28,
    },
    {
      id = "s84",
      highlights = {
        { id = 11376, coords = { 1633, 4134, 0 }, kind = "npc", name = "Tooth Fairy" },
      },
      text = "After the cutscene talk to the Tooth Fairy.",
      trackerValue = 29,
    },
    {
      id = "s85",
      highlights = {
        { coords = { 1575, 4121, 0 }, kind = "tile" },
        { coords = { 1583, 4123, 0 }, kind = "tile" },
        { coords = { 1589, 4130, 0 }, kind = "tile" },
      },
      info = {
        "Use all 3 teeth on the farming patches.",
        "Stand by the patches and kill the generals and ork warriors.",
        "Once the teeth have grown, instruct them to fight.",
        "Focus on ork warriors while the teeth focus on killing the generals.",
        "After you and the teeth kill the generals, kill the godfather",
        "let the teeth attack the godfather to reduce the shields.",
        "Ensure all 3 teeth are attacking the godfather at once, as each one removes a layer of his 3-layer shield",
        "if all 3 teeth aren't attacking the godfather, you will not land hits as his shield will still be active",
      },
      text = "Kill the Fairy Godfather.",
      trackerValue = 30,
    },
    {
      id = "s86",
      dialog = { "Yes, please teleport me there now." },
      highlights = {
        { id = 11323, coords = { 1582, 4139, 0 }, kind = "npc", name = "Fairy Godfather" },
      },
      text = "Talk to the Fairy Godfather for a cutscene and continue dialogue with the Fairy Queen, then accept her teleport. (Chat 1)",
      trackerValue = 31,
    },
    {
      id = "s87",
      dialog = { "Talk about farming problems and fairies." },
      highlights = {
        { id = 15854, coords = { 3075, 3258, 0 }, kind = "npc", name = "Martin the Master Gardener" },
      },
      text = "Talk to Martin the Master Gardener. (Chat 2)",
      trackerValue = 32,
    },
    { id = "s88", text = "Quest complete!", trackerValue = 33 },
  },
  spec = "1.0",
}
