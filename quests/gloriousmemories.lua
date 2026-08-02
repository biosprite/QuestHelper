return {
  id = "gloriousmemories",
  title = "Glorious Memories",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Agility", level = 50, text = "50 Agility" },
      { skill = "Herblore", level = 43, text = "43 Herblore" },
      { skill = "Hunter", level = 41, text = "41 Hunter" },
      { skill = "Magic", level = 57, text = "57 Magic" },
    },
    quests = {
      { title = "Mountain Daughter" },
      { title = "The Fremennik Isles" },
      { title = "The Fremennik Trials" },
      { title = "Royal Trouble" },
      { title = "Throne of Miscellania" },
      { title = "The Fremennik Trials" },
      { title = "Heroes' Quest" },
      { title = "Shield of Arrav" },
      { title = "Dragon Slayer" },
      { title = "Druidic Ritual" },
      { title = "Lost City" },
      { title = "Merlin's Crystal" },
    },
    other = {
      { text = "Access to the standard spellbook spells (tablets cannot be used)" },
    },
  },
  itemsRequired = {
    { id = 960, name = "Plank" },
    { oneOf = { { id = 1379, name = "Staff" }, { id = 4494, name = "pole" } }, name = "Staff or pole" },
    { id = 259, name = "Clean irit" },
    { id = 9085, name = "An empty vial" },
    { id = 557, name = "10 Earth runes or a staff which provides earth runes, such as an earth staff." },
    { id = 564, name = "Cosmic rune" },
    { name = "At least 4 free inventory spaces" },
  },
  recommended = {
    items = {
      {
        id = 19477,
        name = "Miscellania teleports or a Ring of Wealth (or its higher-tier variants) for quick teleports to King Vargas.",
      },
      { name = "Multiple ways to teleport around the Fremennik Province:" },
      { name = "Activated Fremennik Province lodestone" },
      { id = 51275, name = "Enchanted lyre" },
      { name = "House Teleport runes or a Rellekka tablet with a home in Rellekka" },
      { id = 2572, name = "A ring of wealth" },
      {
        name = "Dramen staff/Lunar staff (not necessary if A Fairy Tale III: Battle at Ork's Rift is completed)",
      },
    },
  },
  enemies = {
    { name = "Nial Swiftfling (Level 81)" },
  },
  rewards = {
    other = {
      "10,000 Magic XP",
      "5,000 Herblore XP",
      "The Tome of Glorious Deeds (3x 5,000 XP in Attack, Strength, Constitution, Defence or Ranged)",
      "Unfinished astral rune that can be traded with Baba Yaga for extra rewards",
    },
  },
  steps = {
    {
      id = "s3397",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 13283, coords = { 2658, 3674, 0 }, kind = "npc", name = "Manni the Reveller" },
      },
      text = "Talk to Manni the Reveller in Rellekka longhall. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s3398",
      highlights = {
        { id = 9316, coords = { 2500, 3860, 1 }, kind = "npc", name = "King Vargas" },
      },
      info = { "Ring of wealth, Ring of fortune and Luck of the Dwarves teleport you right in front of him" },
      text = "Talk to King Vargas in Miscellania.",
      trackerValue = 1,
    },
    {
      id = "s3399",
      highlights = {
        { id = 13283, coords = { 2658, 3674, 0 }, kind = "npc", name = "Manni the Reveller" },
      },
      text = "Talk to Manni the Reveller in Rellekka longhall.",
      trackerValue = 2,
    },
    {
      id = "s3400",
      dialog = { "Ask about the birthday feast." },
      highlights = {
        { id = 29647, coords = { 2658, 3667, 0 }, kind = "npc", name = "Brundt the Chieftain" },
      },
      info = {
        "Don't skip the cutscene or Brundt will scold you and you will have to rewatch.",
        "You should get cave directions after the cutscene",
      },
      text = "Talk to Brundt the Chieftain in Rellekka Longhall. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s3401",
      info = { "Don't skip the cutscene or King Vargas will call you a coward and you'll have to rewatch." },
      text = "Return to Miscellania and talk to King Vargas.",
      trackerValue = 4,
    },
    {
      id = "s3402",
      dialog = { "Chieftain Brundt's birthday feast." },
      highlights = {
        { id = 9337, coords = { 2334, 3799, 0 }, kind = "npc", name = "Mawnis Burowgar" },
      },
      info = { "Don't skip the cutscene or Mawnis says you dishonor yourself and you'll have to rewatch." },
      text = "After the cutscene, talk to Mawnis Burowgar on Neitiznot, south of the bank. (Chat 2)",
      trackerValue = 5,
    },
    {
      id = "s3403",
      highlights = {
        {
          id = 50000,
          coords = { 2708, 3829, 0 },
          kind = "npc",
          name = "Hunting expert (Rellekka Hunter area)",
        },
      },
      text = "Travel north from the Fremennik (lodestone: Fremennik Province) lodestone, up the the icy region near the hunting expert",
      trackerValue = 6,
    },
    {
      id = "s3404",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2710, 3832, 0 }, kind = "tile" },
        { coords = { 2714, 3833, 0 }, kind = "tile" },
        { coords = { 2718, 3834, 0 }, kind = "tile" },
        { coords = { 2720, 3834, 0 }, kind = "tile" },
        { coords = { 2721, 3835, 0 }, kind = "tile" },
        { coords = { 2721, 3836, 0 }, kind = "tile" },
        { coords = { 2722, 3836, 0 }, kind = "tile" },
      },
      text = "Inspect the tracks in the north-west corner of the platform and follow them to a mound of ice in the north-east corner. Inspect the tracks directly in front of the ice mound, then dig through the ice mound, then climb-down inside. (Chat 1)",
      trackerValue = 7,
    },
    {
      id = "s3405",
      highlights = {
        { coords = { 3422, 4374, 0 }, kind = "tile" },
      },
      text = "Run to the southern wall and enter the tunnel.",
      trackerValue = 8,
    },
    {
      id = "s3406",
      highlights = {
        { id = 20440, coords = { 3405, 4368, 0 }, kind = "npc", name = "Nial Swiftfling" },
      },
      info = { "You should have: herb pouch, Nial's throwing axe, Unfinished astral rune, Yeti hair" },
      text = "Kill Nial Swiftfling and take all of his items.",
      trackerValue = 9,
    },
    {
      id = "s3407",
      dialog = { "Talk about Nial." },
      highlights = {
        { id = 5493, coords = { 2389, 3796, 0 }, kind = "npc", name = "Freygerd" },
      },
      info = { "Freygerd can wander around the whole south-west part of the town" },
      text = "Talk to Freygerd in Jatizso near the west gate. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s3408",
      dialog = { "Talk about Freygerd and the new tax." },
      highlights = {
        { id = 5478, coords = { 2407, 3802, 0 }, kind = "npc", name = "King Gjuki Sorvott IV" },
      },
      text = "Talk to King Gjuki Sorvott IV in the central building. (Chat 2)",
      trackerValue = 11,
    },
    {
      id = "s3409",
      dialog = { "Talk about Nial." },
      highlights = {
        { id = 5493, coords = { 2389, 3796, 0 }, kind = "npc", name = "Freygerd" },
      },
      text = "Talk to Freygerd near the west gate. (Chat 1)",
      trackerValue = 12,
    },
    {
      id = "s3410",
      dialog = { "Chieftain Brundt's birthday feast." },
      highlights = {
        { id = 9337, coords = { 2334, 3799, 0 }, kind = "npc", name = "Mawnis Burowgar" },
      },
      info = { "Quest log should now say Mawnis is happy to come to the feast" },
      text = "Talk to Mawnis Burowgar in Neitiznot, south of the bank. (Chat 2)",
      trackerValue = 13,
    },
    {
      id = "s3411",
      highlights = {
        { id = 9316, coords = { 2500, 3860, 0 }, kind = "npc", name = "King Vargas" },
      },
      info = { "Make sure you're on the standard spellbook" },
      text = "Talk to King Vargas in the throne room in Miscellania.",
      trackerValue = 14,
    },
    {
      id = "s3412",
      highlights = {
        { coords = { 2769, 3683, 0 }, kind = "tile" },
        { coords = { 2770, 3692, 0 }, kind = "tile" },
        { coords = { 2772, 3695, 0 }, kind = "tile" },
      },
      info = {
        "fairy code AJR and run north",
        "east of the Fremennik (lodestone: Fremennik Province) lodestone",
        "the pole and plank can be found near the goats if you didn't bring any",
      },
      text = "In the Mountain Camp, climb the tall tree next to the lake, use the staff/pole on the clump of rocks, then use the plank on the flat stone.",
      trackerValue = 15,
    },
    {
      id = "s3413",
      highlights = {
        { coords = { 2777, 3695, 0 }, kind = "tile" },
        { coords = { 2781, 3694, 0 }, kind = "tile" },
        { coords = { 2781, 3693, 0 }, kind = "tile" },
        { coords = { 2782, 3693, 0 }, kind = "tile" },
        { coords = { 2782, 3694, 0 }, kind = "tile" },
        { coords = { 2781, 3695, 0 }, kind = "tile" },
        { coords = { 2780, 3695, 0 }, kind = "tile" },
        { coords = { 2780, 3694, 0 }, kind = "tile" },
      },
      info = { "If the diamond root was not placed in your backpack, open the herb pouch with at least one available backpack space." },
      text = "Stand south of the rocks and listen-to a shining pool in the water.",
      trackerValue = 16,
    },
    {
      id = "s3414",
      highlights = {
        { coords = { 2777, 3696, 0 }, kind = "tile" },
      },
      text = "Use your vial on the spring that appeared on the rock north of you.",
      trackerValue = 17,
    },
    {
      id = "s3415",
      text = "Use a clean irit on the vial of mountain water for a mountain irit potion (unfinished).",
      trackerValue = 18,
    },
    {
      id = "s3416",
      text = "Grind the diamond root, cast *Lvl-4 Enchant* on the diamond root dust.",
      trackerValue = 19,
    },
    {
      id = "s3417",
      text = "Use the enchanted diamond root dust and yeti hair on the unfinished vial to make yeti curse cure.",
      trackerValue = 20,
    },
    {
      id = "s3418",
      highlights = {
        { id = 9316, coords = { 2500, 3860, 0 }, kind = "npc", name = "King Vargas" },
      },
      info = { "He should turn back into a human now." },
      text = "Return and talk to King Vargas.",
      trackerValue = 21,
    },
    {
      id = "s3419",
      dialog = { "Ask about the birthday feast." },
      highlights = {
        { id = 29647, coords = { 2658, 3667, 0 }, kind = "npc", name = "Brundt the Chieftain" },
      },
      info = { "Don't skip the cutscene" },
      text = "Talk to Brundt the Chieftain in the Rellekka longhall (Chat 1)",
      trackerValue = 22,
    },
    {
      id = "s15952",
      highlights = {
        { id = 13283, coords = { 2658, 3674, 0 }, kind = "npc", name = "Manni the Reveller" },
      },
      info = { "Don't skip the cutscene" },
      text = "After the cutscene, talk to Manni the Reveller for another cutscene.",
      trackerValue = 23,
    },
    { id = "s15953", text = "Quest complete!", trackerValue = 24 },
    {
      id = "s15977",
      dialog = { "Talk about astral runes.", "I have some information that might be of use in your displays." },
      info = {
        "Take the unfinished astral rune to Baba Yaga on Lunar Isle (lodestone: Lunar Isle).",
        "Take the prophecy tablet to Historian Minas on the 1st floor^(UK) / 2nd floor^(US)[UK]2nd floor^(UK) / 3rd floor^(US)[US] of the Varrock (lodestone: Varrock) Museum.",
      },
      text = "Optionally after the quest: (Chat 2)",
      trackerValue = 25,
    },
  },
  spec = "1.0",
}
