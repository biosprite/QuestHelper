return {
  id = "dealingwithscabaras",
  title = "Dealing with Scabaras",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Agility", level = 50, text = "50 Agility" },
      { skill = "Firemaking", level = 21, text = "21 Firemaking" },
      { skill = "Strength", level = 60, text = "60 Strength" },
      { skill = "Thieving", level = 60, text = "60 Thieving" },
    },
    quests = {
      { title = "Contact!" },
      { title = "Icthlarin's Little Helper" },
      { title = "Gertrude's Cat" },
      { title = "Diamond in the Rough" },
      { title = "Stolen Hearts" },
      { title = "Big Chompy Bird Hunting" },
      { title = "Jungle Potion" },
    },
  },
  itemsRequired = {
    {
      name = "Equipment and good food (lobsters or better) to deal with several high level monsters (including a level 92)",
    },
    { id = 4601, name = "Ugthanki dung (not consumed)" },
    {
      name = "10 gold artefacts from the Pyramid Plunder activity, the gold artefacts are tradeable and can be purchased from the Grand Exchange (gold seal, golden scarab, and golden statuette), not noted",
    },
    { name = "1 pyramid top from the Agility Pyramid" },
    { name = "up to 36 bronze bars to smith any randomly assigned bronze items" },
  },
  recommended = {
    items = {
      { name = "60 Crafting" },
      { name = "43 Prayer" },
      {
        name = "The higher your Agility, Thieving and Strength levels are above the required levels, the easier and shorter the quest becomes",
      },
      { name = "Some waterskins" },
      { id = 954, name = "Rope (for use on an optional agility shortcut)" },
      { id = 2349, name = "36 bronze bars (used to make the random items asked for in the quest)" },
      { name = "Coins for carpet rides" },
      { name = "Ring of charos for cheaper carpet rides" },
      { name = "Desert amulet 2 for unlimited teleports to Nardah." },
      { name = "3-6 logs lightable at your Firemaking level minus 20" },
      { name = "Keris to help damage scabarites and the Giant scarab (level 92)" },
      { id = 17566, name = "Antipoison or super antipoison" },
      { id = 143, name = "Prayer potions" },
      { name = "One-click teleport (such as ectophial)" },
      { id = 7218, name = "summer pie or Agility Potion, super strength potion" },
      { name = "High-healing food like monkfish" },
    },
  },
  enemies = {
    {
      name = "Giant scarab (level 92) (possibly many times depending on luck and power allocation)",
    },
    {
      name = "skeletons (level 70), dried zombies (level 67), scabarites (level 77), and mummies (level 74)",
    },
    { name = "High Priest of Scabaras (level 92)" },
  },
  rewards = {
    other = {
      "7,000 Strength XP",
      "7,000 Thieving XP",
      "7,000 Agility XP",
      "7,000 Prayer XP",
      "Ability to craft an enchanted water tiara (protects against desert heat)",
    },
  },
  steps = {
    {
      id = "s1660",
      dialog = { "What news?", "[Accept Quest]" },
      highlights = {
        { id = 50000, coords = { 3310, 2729, 0 }, kind = "npc", name = "High Priest (Sophanem)" },
      },
      text = "Talk to the High Priest in Sophanem. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s1661",
      highlights = {
        { coords = { 3316, 2729, 0 }, kind = "tile" },
      },
      text = "Climb the ladder behind the altar.",
      trackerValue = 1,
    },
    {
      id = "s1662",
      dialog = { "Why are you here?" },
      highlights = {
        { id = 32154, coords = { 3315, 2728, 0 }, kind = "npc", name = "Maisa" },
      },
      text = "After the cutscene, talk to Maisa. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s1663",
      highlights = {
        { id = 50000, coords = { 3310, 2729, 0 }, kind = "npc", name = "High Priest (Sophanem)" },
      },
      text = "Talk to the High Priest.",
      trackerValue = 3,
    },
    {
      id = "s1664",
      highlights = {
        { coords = { 3381, 2825, 0 }, kind = "tile" },
      },
      info = {
        "If you haven't unlocked this shortcut, enter to the swamp south-east of Sophanem and go north, then climb the fallen pillar and the low wall. Last, use the rope on the rock.",
      },
      text = "Go to the south-east of the Agility Pyramid, take the rope shortcut just to the east.",
      trackerValue = 4,
    },
    {
      id = "s1665",
      dialog = { "I've had dealings with his sort before; feel free to test me." },
      highlights = {
        { id = 6786, coords = { 3408, 2812, 0 }, kind = "npc", name = "Lead archaeologist Abigail" },
        { id = 6787, coords = { 3407, 2813, 0 }, kind = "npc", name = "Assistant archaeologist Kerner" },
        { coords = { 3390, 2818, 0 }, kind = "tile" },
      },
      text = "Climb over the low wall and talk to Lead archaeologist Abigail and Assistant archaeologist Kerner by the tents. Read their questions carefully and always round down the answer. (Chat 1)",
      trackerValue = 5,
    },
    { id = "s1666", text = "Talk to them again for an empty crate.", trackerValue = 6 },
    {
      id = "s1667",
      info = { "If you have 60 Crafting, skip to step(11){step 11}" },
      text = "Fetch the bronze items that listed in your quest journal.",
      trackerValue = 7,
    },
    {
      id = "s1668",
      info = { "If you have 60 Crafting, skip to step(11){step 11}" },
      text = "Use the bronze gear on the crate.",
      trackerValue = 8,
    },
    {
      id = "s1669",
      dialog = { "Indeed, I am.", "Indeed, I would." },
      info = { "Once done, skip to step(17){step 17}" },
      text = "Return to the archaeologists. This will take 3 hours so if 60 Crafting is achievable by any boosts within that time frame it is highly recommended to do that instead. (Chat 1-1)",
      trackerValue = 9,
    },
    {
      id = "s1670",
      info = { "If you already have Ugthanki dung, skip to step(15){step 15}", "Pollnivneach Teleport or Magic carpet network are easiest" },
      text = "Travel to Pollnivneach.",
      trackerValue = 10,
    },
    {
      id = "s1671",
      dialog = { "Would you sell me that bottle of special kebab sauce?" },
      highlights = {
        { id = 1865, coords = { 3352, 2974, 0 }, kind = "npc", name = "Isma'il the Kebab seller" },
      },
      text = "Enter the kebab shop north-west of the well in the center of the town. Talk to Isma'il the Kebab seller and purchase Red hot sauce (Chat 3)",
      trackerValue = 11,
    },
    {
      id = "s1672",
      highlights = {
        { coords = { 3341, 2960, 0 }, kind = "tile" },
        { coords = { 3342, 2960, 0 }, kind = "tile" },
      },
      text = "Head to the fenced area of the building south-west with two Jasim the Camels and use the Red hot sauce on the trough to the south.",
      trackerValue = 12,
    },
    {
      id = "s1673",
      highlights = {
        { coords = { 3341, 2962, 0 }, kind = "tile" },
      },
      info = { "If the dung is green, repeat the last step." },
      text = "Use a bucket on the dung produced by Jasim the Camel to get Ugthanki dung.",
      trackerValue = 13,
    },
    {
      id = "s1674",
      text = "While standing in the desert, use Ugthanki dung on the bronze items.",
      trackerValue = 14,
    },
    { id = "s1675", text = "Use the oxidized bronze items on the crate.", trackerValue = 15 },
    {
      id = "s1676",
      dialog = {
        "Some archaeologists asked me to deliver some artefacts to you.",
        "I'd like to supply some gold objects from Pyramid Plunder.",
        "I'd like to supply a golden Agility Pyramid artefact.",
        "I'd like to supply a crate of bronze antiquities.",
      },
      highlights = {
        { id = 3123, coords = { 3349, 2827, 0 }, kind = "npc", name = "Simon Templeton" },
      },
      text = "Talk to Simon Templeton at the Agility Pyramid. (Chat 1-1-1-1)",
      trackerValue = 16,
    },
    {
      id = "s1677",
      highlights = {
        { id = 6787, coords = { 3407, 2813, 0 }, kind = "npc", name = "Assistant archaeologist Kerner" },
        { id = 6786, coords = { 3408, 2812, 0 }, kind = "npc", name = "Lead archaeologist Abigail" },
      },
      info = { "Back at the campfire along the shortcut to the east" },
      text = "Talk to the archaeologists for the scabaras research book.",
      trackerValue = 17,
    },
    {
      id = "s1678",
      highlights = {
        { id = 20364, coords = { 3385, 2820, 0 }, kind = "npc", name = "Mummy" },
      },
      info = {
        "Dried zombies and skeletons to the north.",
        "Mummies to the west.",
        "Locust lancers, rangers, scabaras lancers, and rangers in the swamp to the south-east.",
      },
      text = "Kill undead creatures nearby until you get 4 *different* scabarite notes. They should have *different* examine texts.",
      trackerValue = 18,
    },
    { id = "s1679", text = "Copy the notes to the scabaras research.", trackerValue = 19 },
    {
      id = "s1680",
      highlights = {
        { id = 6787, coords = { 3407, 2813, 0 }, kind = "npc", name = "Assistant archaeologist Kerner" },
        { id = 6786, coords = { 3408, 2812, 0 }, kind = "npc", name = "Lead archaeologist Abigail" },
      },
      text = "Talk to the archaeologists for a scabarite key.",
      trackerValue = 20,
    },
    {
      id = "s1681",
      highlights = {
        { coords = { 3410, 2847, 0 }, kind = "tile" },
        { coords = { 3410, 2848, 0 }, kind = "tile" },
        { coords = { 3410, 2849, 0 }, kind = "tile" },
      },
      text = "Run north and enter the northernmost dungeon.",
      trackerValue = 21,
    },
    {
      id = "s1682",
      highlights = {
        { coords = { 3440, 9259, 0 }, kind = "tile" },
        { coords = { 3441, 9259, 0 }, kind = "tile" },
        { coords = { 3442, 9259, 0 }, kind = "tile" },
      },
      info = {
        "This section is a race against time.",
        "Read steps 23 - 29 fully before continuing.",
        "You need to pass all challenges successfully in one go, otherwise you need to tell the clay golem to reset the levers so you can try again and relight the furnace",
        "It is quite likely you'll run out of logs in the storage box or be unable to light them. You can leave and come with more between attempts.",
      },
      text = "Use the logs on the furnace to stoke the furnace.",
      trackerValue = 22,
    },
    {
      id = "s1683",
      dialog = {
        "I am ready for you to operate the levers.",
        "Set the mysterious box room to the highest power.",
        "Set the empty room to the second highest power.",
        "Set the narrow walkway room to the second lowest power.",
      },
      highlights = {
        { id = 10487, coords = { 0, 0, 0 }, kind = "npc", name = "New NPC" },
        {
          id = 50000,
          coords = { 3441, 9245, 0 },
          kind = "npc",
          name = "Clay golem (Dealing with Scabaras)",
        },
      },
      text = "Talk to the clay golem. (Chat 3-4-1-2)",
      trackerValue = 23,
    },
    {
      id = "s1684",
      highlights = {
        { coords = { 3440, 9259, 0 }, kind = "tile" },
        { coords = { 3441, 9259, 0 }, kind = "tile" },
        { coords = { 3442, 9259, 0 }, kind = "tile" },
      },
      text = "Relight the furnace.",
      trackerValue = 24,
    },
    {
      id = "s1685",
      highlights = {
        { coords = { 3432, 9260, 0 }, kind = "tile" },
        { coords = { 3432, 9261, 0 }, kind = "tile" },
        { coords = { 3432, 9262, 0 }, kind = "tile" },
        { coords = { 3432, 9263, 0 }, kind = "tile" },
        { coords = { 3432, 9265, 0 }, kind = "tile" },
      },
      info = { "Cross the pipe and pull the lever." },
      text = "Enter the narrow walkway room.",
      trackerValue = 25,
    },
    {
      id = "s1686",
      highlights = {
        { coords = { 3432, 9242, 0 }, kind = "tile" },
      },
      info = { "Pull the lever." },
      text = "Enter the empty room.",
      trackerValue = 26,
    },
    {
      id = "s1687",
      highlights = {
        { id = 17299, coords = { 3422, 9261, 0 }, kind = "npc", name = "Giant scarab" },
        { coords = { 3424, 9265, 0 }, kind = "tile" },
      },
      info = { "Kill the level 92 giant scarab.", "Pull the lever." },
      text = "Enter the scarab room.",
      trackerValue = 27,
    },
    {
      id = "s1688",
      highlights = {
        { coords = { 3425, 9244, 0 }, kind = "tile" },
      },
      info = {
        "Investigate the mysterious mechanism to start the puzzle. Clicking outside of the interface will fail the attempt and you'll have to start the whole process over.",
        "Starting from the upper left corner, click on each rune and note them down (first 2 letters are enough), flipping three runes in a row. Do this for all rows until all runes are known. You should finish with 8 attempts left.",
        "On the right side of the interface *click *on the cog, mechanical screw parts and dial (three areas) and you will receive an extra 15 attempts giving 35 in total. If you don't, you will fail partway through the puzzle in the next section!",
        "Flip the rune in the upper left corner. Use your notes to identify the locations of other matching runes and flip them over (You are matching groups of 3 runes).",
        "Continue until all runes have been flipped.",
        "If all is well, you should get kicked out of the room and the dungeon should expand.",
      },
      text = "Enter the mysterious box room.",
      trackerValue = 28,
    },
    {
      id = "s1689",
      highlights = {
        { id = 32156, coords = { 3367, 9263, 0 }, kind = "npc", name = "High Priest of Scabaras" },
      },
      info = { "You can disarm the traps along the way." },
      text = "Run to the High Priest of Scabaras in the north-west room in the dungeon.",
      trackerValue = 29,
    },
    {
      id = "s1690",
      dialog = { "Conversion, eh?", "I do not fear your pathetic beetle-brained magics." },
      highlights = {
        { id = 32156, coords = { 3367, 9263, 0 }, kind = "npc", name = "High Priest of Scabaras" },
      },
      text = "Talk to the High Priest. (Chat 2-2)",
      trackerValue = 30,
    },
    {
      id = "s1691",
      highlights = {
        { id = 32156, coords = { 3367, 9263, 0 }, kind = "npc", name = "High Priest of Scabaras" },
      },
      text = "Defeat him.",
      trackerValue = 31,
    },
    {
      id = "s1692",
      dialog = { "By all the deities, what is going on here?", "I sense the hand of the Devourer in this. Am I correct?" },
      highlights = {
        { id = 32156, coords = { 3367, 9263, 0 }, kind = "npc", name = "High Priest of Scabaras" },
      },
      text = "Talk to him again. (Chat 4-1)",
      trackerValue = 32,
    },
    {
      id = "s1693",
      highlights = {
        { id = 32156, coords = { 3367, 9263, 0 }, kind = "npc", name = "High Priest of Scabaras" },
      },
      info = { "Some of these fight scenes will get skipped automatically" },
      text = "Defeat him.",
      trackerValue = 33,
    },
    {
      id = "s1694",
      dialog = { "By all the deities, what is going on here?", "Sounds like the Devourer dragged you into heresy for her own ends." },
      highlights = {
        { id = 32156, coords = { 3367, 9263, 0 }, kind = "npc", name = "High Priest of Scabaras" },
      },
      text = "Talk to him once more. (Chat 4-2)",
      trackerValue = 34,
    },
    {
      id = "s1695",
      highlights = {
        { id = 32156, coords = { 3367, 9263, 0 }, kind = "npc", name = "High Priest of Scabaras" },
      },
      info = { "Some of these fight scenes will get skipped automatically" },
      text = "Defeat him.",
      trackerValue = 35,
    },
    {
      id = "s1696",
      dialog = { "Conversion, eh?", "I sense the hand of the Devourer in this. Am I correct?" },
      highlights = {
        { id = 32156, coords = { 3367, 9263, 0 }, kind = "npc", name = "High Priest of Scabaras" },
      },
      info = { "The textbox should say 'The High Priest talks with you at some length; you record his words in your journal'" },
      text = "Talk to him once more. (Chat 2-1)",
      trackerValue = 36,
    },
    {
      id = "s1697",
      highlights = {
        { id = 50000, coords = { 3310, 2729, 0 }, kind = "npc", name = "High Priest (Sophanem)" },
      },
      text = "Return to the High Priest in Sophanem.",
      trackerValue = 37,
    },
    { id = "s1698", text = "Quest complete!", trackerValue = 38 },
  },
  spec = "1.0",
}
