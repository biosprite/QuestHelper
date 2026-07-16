return {
  id = "bloodrunsdeep",
  title = "Blood Runs Deep",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Attack", level = 75, text = "75 Attack" },
      { skill = "Slayer", level = 65, text = "65 Slayer" },
      { skill = "Strength", level = 75, text = "75 Strength" },
    },
    quests = {
      { title = "Horror from the Deep" },
      { title = "Bar Crawl (miniquest)" },
      { title = "Dream Mentor" },
      { title = "Eadgar's Ruse" },
      { title = "Troll Stronghold" },
      { title = "Death Plateau" },
      { title = "Druidic Ritual" },
      { title = "Lunar Diplomacy" },
      { title = "The Fremennik Trials" },
      { title = "Lost City" },
      { title = "Shilo Village" },
      { title = "Jungle Potion" },
      { title = "Glorious Memories" },
      { title = "Mountain Daughter" },
      { title = "The Fremennik Isles" },
      { title = "The Fremennik Trials" },
      { title = "Royal Trouble" },
      { title = "Throne of Miscellania" },
      { title = "Heroes' Quest" },
      { title = "Shield of Arrav" },
      { title = "Dragon Slayer" },
      { title = "Druidic Ritual" },
      { title = "Lost City" },
      { title = "Merlin's Crystal" },
    },
    other = {
      { text = "Rescue Mad Eadgar from the Troll Stronghold" },
      { text = "56 quest points" },
    },
  },
  itemsRequired = {
    { id = 954, name = "Rope (obtained during the quest)" },
    { name = "Weapons for all three combat styles" },
    { name = "All four elemental spells: Blast, Wave, or Surge spells recommended" },
  },
  recommended = {
    items = {
      { name = "Food" },
      { id = 143, name = "Prayer potions" },
      {
        name = "Armour that provides minimal penalties to Ranged or Magic but still has good defensive properties. Hybrid armour is recommended because style switching is required",
      },
      { id = 52169, name = "Dwarf multicannon" },
    },
  },
  enemies = {
    { name = "At least 50 Dagannoths (level 78)" },
    { name = "2 Dagannoth sentinels (level 98)" },
    { name = "Dagannoth Mother (level 102)" },
  },
  rewards = {
    other = {
      "Balmung",
      "Access to Dagannoth guardians, Dagannoth Mother and her sentinels in the Dominion Tower",
      "Talk to Chieftain Brunt to receive 3x 150,000 XP in your choice of combat skills.",
    },
  },
  steps = {
    {
      id = "s715",
      dialog = { "Talk about the man in the bed.", "Accept Quest", "Is there anything we can do?", "Yes?", "An excellent idea!" },
      highlights = {
        { id = 21226, coords = { 3102, 4449, 0 }, kind = "npc", name = "Baba Yaga" },
      },
      text = "Talk to Baba Yaga on Lunar Isle (lodestone: Lunar Isle) about the man in the bed. (Chat 1-OK-1-1-1)",
      trackerValue = 0,
    },
    {
      id = "s716",
      dialog = { "Talk about the man in the bed.", "I am ready.", "I've no idea.", "I think I've got it." },
      highlights = {
        { id = 21226, coords = { 3102, 4449, 0 }, kind = "npc", name = "Baba Yaga" },
      },
      text = "Talk to Baba Yaga again to go to the Dream World. (Chat 1-1-1-1)",
      trackerValue = 1,
    },
    {
      id = "s717",
      dialog = { "He's crazy." },
      highlights = {
        { id = 9095, coords = { 4445, 5853, 0 }, kind = "npc", name = "Silas" },
      },
      text = "Listen Silas. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s718",
      highlights = {
        { coords = { 4446, 5859, 0 }, kind = "tile" },
        { coords = { 4447, 5859, 0 }, kind = "tile" },
      },
      text = "Search the bookcase to obtain a prophecy tablet.",
      trackerValue = 3,
    },
    {
      id = "s719",
      highlights = {
        { coords = { 4445, 5855, 0 }, kind = "tile" },
        { coords = { 4444, 5855, 0 }, kind = "tile" },
        { coords = { 4444, 5856, 0 }, kind = "tile" },
        { coords = { 4445, 5856, 0 }, kind = "tile" },
      },
      text = "Climb the stairs.",
      trackerValue = 4,
    },
    {
      id = "s720",
      dialog = { "She didn't count on us finding out." },
      highlights = {
        { id = 9095, coords = { 4467, 5840, 0 }, kind = "npc", name = "Silas" },
      },
      text = "Eavesdrop-on Silas. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s721",
      highlights = {
        { coords = { 4460, 5831, 0 }, kind = "tile" },
        { coords = { 4460, 5832, 0 }, kind = "tile" },
        { coords = { 4459, 5832, 0 }, kind = "tile" },
        { coords = { 4459, 5831, 0 }, kind = "tile" },
      },
      text = "Enter the tunnel west.",
      trackerValue = 6,
    },
    {
      id = "s722",
      dialog = { "I'm a friend of your nephew." },
      highlights = {
        { id = 9095, coords = { 4431, 5873, 0 }, kind = "npc", name = "Silas" },
      },
      text = "Talk to Silas. (Chat 1)",
      trackerValue = 7,
    },
    {
      id = "s723",
      dialog = { "What do you mean, 'not working'?" },
      highlights = {
        { coords = { 4429, 5871, 0 }, kind = "tile" },
        { coords = { 4429, 5870, 0 }, kind = "tile" },
        { coords = { 4430, 5870, 0 }, kind = "tile" },
        { coords = { 4430, 5871, 0 }, kind = "tile" },
      },
      info = {
        "Prepare to face multiple (4-7) Dagannoth at a time. This will go on for a few minutes.",
        "Do not use your dwarf multicannon in this area or you will lose it.",
      },
      text = "Read Our Lives. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s724",
      info = {
        "Do not use your dwarf multicannon or equivalent in this area or you will lose it.",
        "This will go on for a few minutes.",
        "The amount of sharks Baba Yaga has left is essentially a countdown timer.",
      },
      text = "Defend Baba Yaga from the dagannoth onslaught.",
      trackerValue = 9,
    },
    {
      id = "s725",
      dialog = { "Talk about the man in the bed.", "What is?", "I'm ready. What's your trick?" },
      highlights = {
        { id = 21226, coords = { 3102, 4450, 0 }, kind = "npc", name = "Baba Yaga" },
      },
      info = { "Prepare to face many Dagannoth." },
      text = "Talk to Baba Yaga to be teleported to Rellekka. (Chat 1-1-2)",
      trackerValue = 10,
    },
    {
      id = "s726",
      highlights = {
        { coords = { 4505, 5934, 0 }, kind = "tile" },
      },
      text = "After killing sufficient dagannoth, Brundt the Chieftain will command you to climb aboard his boat.",
      trackerValue = 11,
    },
    {
      id = "s727",
      dialog = { "What is the matter, Your Majesty?", "I'll set out right away." },
      highlights = {
        { id = 9088, coords = { 4506, 5858, 0 }, kind = "npc", name = "Queen Sigrid" },
      },
      text = "Talk to Queen Sigrid. (Chat 1-1)",
      trackerValue = 12,
    },
    {
      id = "s728",
      dialog = { "I'll go with you." },
      highlights = {
        { id = 18255, coords = { 4508, 5859, 0 }, kind = "npc", name = "Brundt the Chieftain" },
      },
      text = "Talk to Brundt to get another seal of passage. (Chat 2)",
      trackerValue = 13,
    },
    {
      id = "s729",
      highlights = {
        { id = 2437, coords = { 2620, 3683, 0 }, kind = "npc", name = "Jarvald" },
      },
      info = { "Bank before teleporting to Waterbirth. Bring prayer potions and a full load of food. Leave 1 space empty." },
      text = "Travel-Waterbirth on Jarvald (on the western pier) and head to Waterbirth Island.",
      trackerValue = 14,
    },
    {
      id = "s730",
      dialog = { "What kind of voices?", "Could it be an old man echoing from underground?" },
      highlights = {
        { coords = { 2503, 3729, 0 }, kind = "tile" },
        { coords = { 2502, 3729, 0 }, kind = "tile" },
        { coords = { 2502, 3728, 0 }, kind = "tile" },
        { coords = { 2503, 3728, 0 }, kind = "tile" },
      },
      info = { "Talk to Bardur near the main cave entrance for a rope if you forgot yours. (Chat 1-1)" },
      text = "Make your way to the southwestern tip of the island and tie the rope on the hole.",
      trackerValue = 15,
    },
    {
      id = "s731",
      highlights = {
        { coords = { 2503, 3728, 0 }, kind = "tile" },
        { coords = { 2503, 3729, 0 }, kind = "tile" },
        { coords = { 2502, 3729, 0 }, kind = "tile" },
        { coords = { 2502, 3728, 0 }, kind = "tile" },
      },
      text = "Climb-down the hole.",
      trackerValue = 16,
    },
    {
      id = "s732",
      dialog = {
        "We aren't out yet.",
        "Come on, this isn't the King Vargas I'm used to.",
        "No, I can imagine.",
        "Certainly, I've got some here.",
      },
      highlights = {
        { id = 5185, coords = { 4372, 5801, 0 }, kind = "npc", name = "King Vargas" },
      },
      text = "Talk to King Vargas. (Chat 1-1-1-1)",
      trackerValue = 17,
    },
    {
      id = "s733",
      highlights = {
        { coords = { 1889, 4407, 1 }, kind = "tile" },
      },
      info = {
        "Don't get too far ahead of King Vargas in the tunnels, or the dagannoth will get him and return him to the first chamber meaning you will have to start over. Staying close to King Vargas also ensures he will not be attacked so you won't have to feed him any food. It's recommended to turn off run while escorting King Vargas.",
      },
      text = "Lead King Vargas down the path to the north-east and climb down the ladder.",
      trackerValue = 18,
    },
    {
      id = "s734",
      highlights = {
        { coords = { 1956, 4371, 0 }, kind = "tile" },
      },
      text = "Continue to the far-east side of the next tunnel, past the small obelisk (Mini Obelisk), and climb up the ladder.",
      trackerValue = 19,
    },
    {
      id = "s735",
      highlights = {
        { coords = { 1931, 4378, 1 }, kind = "tile" },
      },
      text = "The next ladder to climb up is to the west, in this short tunnel dagannoth will spawn that prioritise attacking King Vargas, make sure you attack them so they will focus their attacks on you instead.",
      trackerValue = 20,
    },
    {
      id = "s736",
      dialog = { "Well, as quickly as you can, please.", "Don't touch anything!" },
      highlights = {
        { coords = { 1960, 4391, 2 }, kind = "tile" },
        { coords = { 1974, 4408, 3 }, kind = "tile" },
      },
      text = "Make your way through the last two short tunnels with rock lobsters and climb up the ladder. (Chat 1-1)",
      trackerValue = 21,
    },
    {
      id = "s737",
      dialog = { "Pardon?", "I'm not supposed to be here?", "Can you at least explain where I am?", "How do I get back then?" },
      highlights = {
        { id = 18893, coords = { 4382, 5922, 0 }, kind = "npc", name = "Eir" },
      },
      text = "Talk to Eir. (Chat 1-1-1-1)",
      trackerValue = 22,
    },
    {
      id = "s738",
      dialog = { "Say nothing", "The dagannoths are mounting a massive attack on nearby settlements.", "It's nothing I can't handle." },
      highlights = {
        { id = 17270, coords = { 4381, 5923, 0 }, kind = "npc", name = "Nial Swiftfling" },
      },
      text = "Talk to Nial Swiftfling. (Chat 1-1-1)",
      trackerValue = 23,
    },
    {
      id = "s739",
      dialog = {
        "Just passing through.",
        "You realise they're waiting for a huge battle?",
        "I don't recall that working out so well last time.",
      },
      highlights = {
        { id = 7389, coords = { 4380, 5923, 0 }, kind = "npc", name = "Asleif Hamalsdotter" },
      },
      text = "Talk to Asleif Hamalsdotter. (Chat 1-1-1)",
      trackerValue = 24,
    },
    {
      id = "s740",
      dialog = { "Yes, please." },
      highlights = {
        { id = 18893, coords = { 4382, 5922, 0 }, kind = "npc", name = "Eir" },
      },
      info = {
        "If the spiritual realm sequence is interrupted, speak with Brundt in the long hall in Rellekka to obtain a letter. Read the letter to return.",
      },
      text = "Talk to Eir. (Chat 1)",
      trackerValue = 25,
    },
    {
      id = "s741",
      dialog = { "Any option" },
      highlights = {
        { id = 18255, coords = { 4506, 5858, 0 }, kind = "npc", name = "Brundt the Chieftain" },
      },
      info = {
        "If the spiritual realm sequence is interrupted, speak with Brundt in the long hall in Rellekka to obtain a letter. Read the letter to return.",
      },
      text = "Speak to Brundt the Chieftain. (Chat ~)",
      trackerValue = 26,
    },
    {
      id = "s742",
      dialog = {
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Cut to the chase",
      },
      highlights = {
        { id = 9316, coords = { 4507, 5859, 0 }, kind = "npc", name = "King Vargas" },
      },
      text = "Talk to King Vargas. (Chat ~-~-~-~-~-~-~-~-2)",
      trackerValue = 27,
    },
    {
      id = "s743",
      dialog = { "Any option" },
      highlights = {
        { id = 3154, coords = { 4509, 5859, 0 }, kind = "npc", name = "Princess Astrid" },
        { id = 3918, coords = { 4509, 5857, 0 }, kind = "npc", name = "Prince Brand" },
      },
      info = { "Talk to whoever you tried to woo in the past.", "You can talk to Vargas to remind yourself who that was." },
      text = "Talk to Princess Astrid or Prince Brand. (Chat ~)",
      trackerValue = 28,
    },
    {
      id = "s744",
      dialog = { "Actually, could you drop me off at the bank on Etceteria?" },
      highlights = {
        { id = 18255, coords = { 4506, 5858, 0 }, kind = "npc", name = "Brundt the Chieftain" },
      },
      info = { "Prepare for a fight with Dagannoth sentinels and the Dagannoth Mother." },
      text = "Talk to Brundt to continue and bank. (Chat 2)",
      trackerValue = 29,
    },
    {
      id = "s745",
      dialog = { "Ask about the war against the daggermouths.", "Yes, let's go now." },
      highlights = {
        { id = 29647, coords = { 2658, 3667, 0 }, kind = "npc", name = "Brundt the Chieftain" },
      },
      info = { "If the spiritual realm sequence is interrupted, speak with Brundt in the long hall in Rellekka to return." },
      text = "Talk to Brundt in the long hall in Rellekka (lodestone: Fremennik Province) when you are ready. (Chat 2-1)",
      trackerValue = 30,
    },
    {
      id = "s746",
      dialog = { "Say nothing", "What do you think?", "Yes, I have.", "No, of course not!", "I'm ready." },
      highlights = {
        { id = 21226, coords = { 4448, 5921, 0 }, kind = "npc", name = "Baba Yaga" },
      },
      text = "Talk to Baba Yaga on the boat. (Chat 1-2-1-1-1)",
      trackerValue = 31,
    },
    {
      id = "s747",
      highlights = {
        { coords = { 2503, 3729, 0 }, kind = "tile" },
        { coords = { 2502, 3729, 0 }, kind = "tile" },
        { coords = { 2502, 3728, 0 }, kind = "tile" },
        { coords = { 2503, 3728, 0 }, kind = "tile" },
      },
      text = "Climb down the hole on the southwestern tip of the island.",
      trackerValue = 32,
    },
    {
      id = "s748",
      dialog = { "That sounds reasonable." },
      highlights = {
        { coords = { 4367, 5790, 0 }, kind = "tile" },
        { coords = { 4368, 5790, 0 }, kind = "tile" },
      },
      text = "Enter the southern tunnel. (Chat 1)",
      trackerValue = 33,
    },
    {
      id = "s749",
      dialog = { "Good luck." },
      highlights = {
        { id = 14467, coords = { 4362, 5830, 0 }, kind = "npc", name = "Dagannoth Sentinel" },
        { id = 14467, coords = { 4367, 5830, 0 }, kind = "npc", name = "Dagannoth Sentinel" },
        { coords = { 4360, 5844, 0 }, kind = "tile" },
        { coords = { 4361, 5844, 0 }, kind = "tile" },
      },
      info = {
        "Alternate attacks between the dagannoth, keeping their health within approximately 500 life points to prevent them from healing each other.",
        "High level players with good equipment can just kill one then the other, it is easy to deal more damage than the amount that they are healed.",
        "After defeating the sentinels, you can go to bank to get more food. You don't need to fight the sentinels again. Also you don't need the tablets or the seal of passage for the fights (saves you a few slots for food).",
      },
      text = "Enter the next tunnel to fight the Dagannoth sentinels. (Chat 1)",
      trackerValue = 34,
    },
    {
      id = "s750",
      highlights = {
        { coords = { 4364, 5829, 0 }, kind = "tile" },
        { coords = { 4365, 5829, 0 }, kind = "tile" },
      },
      text = "Continue to the next tunnel.",
      trackerValue = 35,
    },
    {
      id = "s751",
      highlights = {
        { coords = { 4456, 5727, 0 }, kind = "tile" },
      },
      info = { "Use the picture on the right for reference." },
      text = "Go to the south-east intersection and enter the tunnel entrance.",
      trackerValue = 36,
    },
    {
      id = "s752",
      highlights = {
        { coords = { 4470, 5701, 0 }, kind = "tile" },
        { coords = { 4471, 5701, 0 }, kind = "tile" },
      },
      text = "Proceed south and enter the tunnel.",
      trackerValue = 37,
    },
    {
      id = "s753",
      dialog = { "Any option" },
      highlights = {
        { coords = { 4393, 5846, 0 }, kind = "tile" },
        { coords = { 4394, 5846, 0 }, kind = "tile" },
      },
      text = "Go through the next tunnel and talk to the Dagannoth Mother. (Chat ~)",
      trackerValue = 38,
    },
    {
      id = "s754",
      highlights = {
        { id = 17289, coords = { 4396, 5838, 0 }, kind = "npc", name = "Dagannoth Mother" },
      },
      info = {
        "The Chatbox will also tell you what color the Dagannoth Mother will be.",
        "White - Air spells, including Smoke spells",
        "Blue - Water spells, including Ice spells",
        "Brown - Earth spells, including Shadow spells",
        "Red - Fire spells, including Blood spells",
        "Orange - Melee attacks with Balmung or any slashing weapon",
        "Green - Ranged attacks (officially weak to thrown)",
      },
      text = "Start the battle with Balmung and kill the Dagannoth Mother, switching styles according to her colour.",
      trackerValue = 39,
    },
    {
      id = "s755",
      highlights = {
        { coords = { 4391, 5852, 0 }, kind = "tile" },
        { coords = { 4392, 5851, 0 }, kind = "tile" },
        { coords = { 4396, 5848, 0 }, kind = "tile" },
      },
      text = "After the Dagannoth Mother has been defeated, go back to the previous room, pick up the pickaxe and plank and use them to collapse one of the pillars.",
      trackerValue = 40,
    },
    {
      id = "s24720",
      dialog = { "Excellent!", "I'll live.", "Yes, I am." },
      highlights = {
        { id = 18893, coords = { 4382, 5923, 0 }, kind = "npc", name = "Eir" },
      },
      text = "Talk to Eir. (Chat 1-2-1)",
      trackerValue = 41,
    },
    {
      id = "s24721",
      dialog = { "Any option" },
      highlights = {
        { coords = { 4373, 5800, 0 }, kind = "tile" },
        { coords = { 4367, 5796, 0 }, kind = "tile" },
      },
      text = "Check the bodies and finish chat. (Chat ~)",
      trackerValue = 42,
    },
    {
      id = "s24722",
      highlights = {
        { id = 21226, coords = { 4368, 5800, 0 }, kind = "npc", name = "Baba Yaga" },
        { id = 1290, coords = { 4369, 5799, 0 }, kind = "npc", name = "Koschei the Deathless" },
      },
      text = "Talk with Baba Yaga and Koschei. (Chat ~)",
      trackerValue = 43,
    },
    {
      id = "s24723",
      dialog = { "Any option", "Any option" },
      highlights = {
        { coords = { 4370, 5799, 0 }, kind = "tile" },
      },
      text = "Attempt to climb up the rope. (Chat ~-~)",
      trackerValue = 44,
    },
    { id = "s24724", text = "Quest complete!", trackerValue = 45 },
    {
      id = "s24725",
      dialog = { "Ask about the war against the daggermouths." },
      highlights = {
        { id = 29647, coords = { 2658, 3667, 0 }, kind = "npc", name = "Brundt the Chieftain" },
      },
      text = "Speak to Brundt three times to receive your reward. (Chat 2)",
      trackerValue = 46,
    },
  },
  spec = "1.0",
}
