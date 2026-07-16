return {
  id = "birthrightofthedwarves",
  title = "Birthright of the Dwarves",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Mining", level = 80, text = "80 Mining" },
      { skill = "Smithing", level = 82, text = "82 Smithing" },
      { skill = "Strength", level = 85, text = "85 Strength" },
    },
    quests = {
      { title = "King of the Dwarves" },
      { title = "Forgiveness of a Chaos Dwarf" },
      { title = "Forgettable Tale of a Drunken Dwarf" },
      { title = "The Giant Dwarf" },
      { title = "Fishing Contest" },
      { title = "Between a Rock..." },
      { title = "Dwarf Cannon" },
      { title = "Fishing Contest" },
      { title = "My Arm's Big Adventure" },
      { title = "Eadgar's Ruse" },
      { title = "Troll Stronghold" },
      { title = "Death Plateau" },
      { title = "Druidic Ritual" },
      { title = "The Feud" },
      { title = "Jungle Potion" },
    },
    other = {
      { text = "Rescue Mad Eadgar from the Troll Stronghold" },
      { text = "Work on the Tai Bwo Wannai Cleanup" },
    },
  },
  itemsRequired = {
    { name = "7 free inventory spaces" },
  },
  recommended = {
    items = {
      { name = "Watchtower" },
      { name = "The Fremennik Isles" },
      { name = "Combat gear and food" },
      {
        name = "Watchtower teleport runes, Watchtower teleport (item) tablet or Yanille lodestone (if Watchtower spell isn't unlocked)",
      },
    },
  },
  enemies = {
    { name = "3 Chaos dwarf (level 108)" },
    { name = "7 Red Axe director (levels 84-90)" },
    { name = "Ikadia the Exile (level 126)" },
    { name = "Hreidmar (level 111)" },
    { name = "Colonel Grimsson (level 107 and then level 111)" },
  },
  rewards = {
    other = {
      "100,000 Mining XP",
      "100,000 Smithing XP",
      "200,000 Strength XP",
      "30 rune bars",
      "30 adamant bars",
      "30 mithril bars",
      "Ability to buy dragon warhammers from the Keldagrim warhammer seller and dragon battlestaves from the Keldagrim quality weapons store.",
      "Ability to fight chaos giants in the Red Axe base",
      "Ability to freeze lava geysers in the Lava Flow Mine and earn the Imcando Pickaxe",
      "Ability to mine the ancient ruins in north-west Keldagrim",
    },
  },
  steps = {
    {
      id = "s669",
      dialog = { "Hello, Veldaban.", "So you're king - what now?", "So what are you going to do?", "Accept Quest", "Okay, bye." },
      highlights = {
        { id = 2228, coords = { 2877, 10194, 3 }, kind = "npc", name = "King Veldaban" },
      },
      info = { "If you have just finished King of the Dwarves, you must leave Keldagrim and come back or re-log to make Veldaban appear." },
      text = "Talk to King Veldaban on the top floor of Keldagrim Palace. (Chat 1-1-3-OK-2)",
      trackerValue = 0,
    },
    {
      id = "s670",
      highlights = {
        { coords = { 2818, 10212, 0 }, kind = "tile" },
      },
      text = "Enter the records chamber cave to the west of the bank (along the west wall).",
      trackerValue = 1,
    },
    {
      id = "s671",
      dialog = { "He's not coming. He sent me instead.", "Thanks." },
      highlights = {
        { id = 13361, coords = { 1954, 5844, 0 }, kind = "npc", name = "Lieutenant Brae" },
      },
      text = "Talk to Lieutenant Brae. (Chat 1-)",
      trackerValue = 2,
    },
    {
      id = "s672",
      highlights = {
        { id = 18434, coords = { 1948, 5846, 0 }, kind = "npc", name = "Vigr" },
      },
      text = "Talk to Vigr.",
      trackerValue = 3,
    },
    {
      id = "s673",
      dialog = { "Why did King Sorvott say you were from the Red Axe?", "I'll come back." },
      highlights = {
        { id = 18252, coords = { 1948, 5837, 0 }, kind = "npc", name = "Brendt" },
      },
      text = "Talk to Brendt. (Chat 2-2)",
      trackerValue = 4,
    },
    {
      id = "s674",
      dialog = { "What was the nickname of your ship's captain?" },
      highlights = {
        { id = 18254, coords = { 1948, 5851, 0 }, kind = "npc", name = "Grundt" },
      },
      text = "Talk to Grundt. (Chat 3)",
      trackerValue = 5,
    },
    {
      id = "s675",
      dialog = { "Grundt says the ship's captain was Sigridsdottir.", "Any option", "Any option" },
      highlights = {
        { id = 18252, coords = { 1948, 5837, 0 }, kind = "npc", name = "Brendt" },
      },
      text = "Talk to Brendt. (Chat 3-~-~)",
      trackerValue = 6,
    },
    {
      id = "s676",
      dialog = {
        "Calling for the overthrow of the king is treason.",
        "How do you know Veldaban isn't the rightful king?",
        "I think the Red Axe told you to say this.",
        "I'll come back.",
      },
      highlights = {
        { id = 13357, coords = { 1948, 5846, 0 }, kind = "npc", name = "Klaas" },
      },
      text = "Talk to Klaas. (Chat 1-1-2-3)",
      trackerValue = 7,
    },
    {
      id = "s677",
      highlights = {
        { coords = { 2872, 10211, 0 }, kind = "tile" },
      },
      text = "Go to the western 1st floor^([US]) of the Consortium and search the furnace in the north-eastern room.",
      trackerValue = 8,
    },
    {
      id = "s678",
      highlights = {
        { id = 13411, coords = { 2837, 10196, 0 }, kind = "npc", name = "Meike" },
      },
      text = "Read the bundle of letters.",
      trackerValue = 9,
    },
    {
      id = "s679",
      dialog = {
        "Klaas is calling for a revolution.",
        "Why does Klaas think Veldaban isn't the rightful king?",
        "Could he have got the idea from the Red Axe?",
        "Goodbye.",
      },
      highlights = {
        { id = 18434, coords = { 1948, 5846, 0 }, kind = "npc", name = "Vigr" },
      },
      text = "Go to the King's Axe Inn, south of the bank, and talk to Meike. (Chat 1-1-1-2)",
      trackerValue = 10,
    },
    {
      id = "s680",
      highlights = {
        { id = 13357, coords = { 1948, 5846, 0 }, kind = "npc", name = "Klaas" },
      },
      info = { "Don't forget to judge all the dwarfs and make sure they are gone. Otherwise you won't find Veldaban in the cave later on." },
      text = "Return to the cave the suspects are in.",
      trackerValue = 11,
    },
    {
      id = "s681",
      dialog = { "Here are some letters I found in your workshop.", "Any option" },
      highlights = {
        { id = 2228, coords = { 2877, 10194, 0 }, kind = "npc", name = "King Veldaban" },
      },
      text = "Talk to Vigr. (Chat 1-~)",
      trackerValue = 12,
    },
    {
      id = "s682",
      dialog = { "I spoke to Meike. She vouched for you.", "Any option" },
      highlights = {
        { coords = { 2923, 9766, 0 }, kind = "tile" },
        { coords = { 2923, 9765, 0 }, kind = "tile" },
        { coords = { 2924, 9765, 0 }, kind = "tile" },
        { coords = { 2924, 9766, 0 }, kind = "tile" },
      },
      text = "Talk to Klaas. (Chat 1-~)",
      trackerValue = 13,
    },
    {
      id = "s683",
      highlights = {
        { id = 18318, coords = { 2930, 9852, 0 }, kind = "npc", name = "Ikadia the Exile" },
      },
      text = "Don't forget to judge all the dwarves and make sure they are gone. Otherwise you won't find Veldaban in the cave later on.",
      trackerValue = 14,
    },
    {
      id = "s684",
      dialog = { "I've dealt with the suspected spies.", "Vigr said the Red Axe broke off contact with him.", "Goodbye." },
      highlights = {
        { id = 18318, coords = { 2933, 9849, 0 }, kind = "npc", name = "Ikadia the Exile" },
      },
      text = "Return to King Veldaban. (Chat 1-1-2)",
      trackerValue = 15,
    },
    {
      id = "s685",
      highlights = {
        { coords = { 2545, 3113, 0 }, kind = "tile" },
        { coords = { 2544, 3119, 0 }, kind = "tile" },
      },
      info = { "If you do not have the Watchtower quest completed, Climb-up the Trellis on the northern side of the Watchtower." },
      text = "Go to the Taverley Dungeon and kill chaos dwarves (south of the Lesser demons) until Ikadia the Exile appears.",
      trackerValue = 16,
    },
    {
      id = "s686",
      dialog = { "I am ready." },
      highlights = {
        { id = 18370, coords = { 2544, 3116, 0 }, kind = "npc", name = "Watchtower Wizard" },
      },
      text = "After she talks to you and teleports away, go to the chaos druid circle in the north-eastern corner of the dungeon and talk to her. (Chat 2)",
      trackerValue = 17,
    },
    {
      id = "s687",
      dialog = { "Any option", "Any option" },
      text = "Defeat her and talk to her again. (Chat ~-~)",
      trackerValue = 18,
    },
    {
      id = "s688",
      highlights = {
        { coords = { 1875, 4949, 0 }, kind = "tile" },
        { coords = { 1876, 4949, 0 }, kind = "tile" },
        { coords = { 1888, 4949, 0 }, kind = "tile" },
        { coords = { 1889, 4949, 0 }, kind = "tile" },
        { coords = { 1875, 4947, 0 }, kind = "tile" },
        { coords = { 1876, 4947, 0 }, kind = "tile" },
        { coords = { 1870, 4950, 0 }, kind = "tile" },
        { coords = { 1871, 4950, 0 }, kind = "tile" },
      },
      info = {
        "Investigate each memory void. Based on the text that appears, use the corresponding memory fragment on the memory void following the table provided with the Image at step.",
      },
      text = "Go to the Yanille's Watchtower",
      trackerValue = 19,
    },
    {
      id = "s689",
      dialog = { "King Veldaban sent me...", "Any option", "I'm ready." },
      highlights = {
        { id = 2228, coords = { 2876, 10194, 0 }, kind = "npc", name = "King Veldaban" },
      },
      info = {
        "After this step you go to the caves but before that make sure you have talked to suspects in the record chamber and talk to Veldaban in his palace then in the caves.",
      },
      text = "Dismiss any Summoning familiar you have, and talk to the Watchtower Wizard on the top floor. (Chat 1-~-1)",
      trackerValue = 20,
    },
    {
      id = "s690",
      highlights = {
        { coords = { 2876, 10119, 0 }, kind = "tile" },
      },
      info = {
        'The caves can be accessed by selecting "Travel" on the Dwarven Boatman on the eastern side of Keldagrim near the northern bridge.',
        'By choosing "Cross-river" on the Dwarven Ferryman to the south of western Keldagrim can also take you to the caves.',
      },
      text = "Use the wand on the 4 floating objects.",
      trackerValue = 21,
    },
    {
      id = "s691",
      highlights = {
        { coords = { 1714, 5884, 0 }, kind = "tile" },
      },
      text = "Catch all the loose memory fragments. There will be 16 fragments total, 4 of each type.",
      trackerValue = 22,
    },
    {
      id = "s692",
      highlights = {
        { id = 2228, coords = { 1894, 6258, 0 }, kind = "npc", name = "King Veldaban" },
      },
      text = "Investigate each memory void. Based on the text that appears, use the corresponding memory fragment on the memory void following the table below:",
      trackerValue = 23,
    },
    {
      id = "s693",
      dialog = {
        "I investigated Taverley dungeon.",
        "Any option",
        "I got a wand from the Watchtower Wizard.",
        "I'll keep hold of it.",
        "I'll meet you in the Barendir caves.",
      },
      highlights = {
        { id = 18309, coords = { 1892, 6255, 0 }, kind = "npc", name = "Nulodion" },
        { coords = { 1892, 6253, 0 }, kind = "tile" },
        { coords = { 1891, 6253, 0 }, kind = "tile" },
        { coords = { 1891, 6252, 0 }, kind = "tile" },
        { coords = { 1892, 6252, 0 }, kind = "tile" },
      },
      info = { "This next part is not a safe death. Should you die, your gravestone will be a short walk inside the Barendir caves." },
      text = "After the cutscene, return to King Veldaban. (Chat 1-~-1-2-2)",
      trackerValue = 24,
    },
    {
      id = "s694",
      highlights = {
        { coords = { 1866, 6156, 0 }, kind = "tile" },
        { coords = { 1907, 6169, 0 }, kind = "tile" },
        { coords = { 1875, 6166, 0 }, kind = "tile" },
        { coords = { 1898, 6166, 0 }, kind = "tile" },
        { coords = { 1902, 6179, 0 }, kind = "tile" },
        { coords = { 1891, 6187, 0 }, kind = "tile" },
        { coords = { 1882, 6187, 0 }, kind = "tile" },
      },
      info = { "The first one is to the west.", "Do not stand near a cannon if it is about to explode, as it will hit for 5,000+ damage." },
      text = 'Enter the Barendir caves southeast of west Keldagrim. The caves can be accessed by selecting "Travel" on the Dwarven Boatman on the eastern side of Keldagrim near the northern bridge, or selecting "Cross-river" on the Dwarven Ferryman to the south of western Keldagrim.',
      trackerValue = 25,
    },
    {
      id = "s695",
      highlights = {
        { id = 13420, coords = { 1870, 6179, 0 }, kind = "npc", name = "Colonel Grimsson" },
      },
      text = "Proceed to the north end of the tunnel and enter the cave at the end.",
      trackerValue = 26,
    },
    {
      id = "s696",
      highlights = {
        { coords = { 1870, 6179, 0 }, kind = "tile" },
        { coords = { 1733, 6154, 0 }, kind = "tile" },
      },
      text = "Talk to Veldaban. If Veldaban isn't there, make sure the cave with suspects is empty.",
      trackerValue = 27,
    },
    {
      id = "s697",
      highlights = {
        { coords = { 1673, 5834, 0 }, kind = "tile" },
        { coords = { 1672, 5833, 0 }, kind = "tile" },
        { coords = { 1672, 5832, 0 }, kind = "tile" },
      },
      info = {
        "Investigate each memory void. Based on the text that appears, use the corresponding memory fragment on the memory void following the table provided",
      },
      text = "Talk to Nulodion. He'll give you explosive gears.",
      trackerValue = 28,
    },
    {
      id = "s698",
      highlights = {
        { id = 2228, coords = { 1676, 5834, 0 }, kind = "npc", name = "King Veldaban" },
      },
      text = "Fire the cannon. This part is not a safe death. Should you die, your gravestone will be a short walk inside the Barendir caves.",
      trackerValue = 29,
    },
    {
      id = "s699",
      highlights = {
        {
          id = 18375,
          coords = { 1690, 5853, 0 },
          kind = "npc",
          name = "Small Troll ( Birthright of the Dwarves )",
        },
        {
          id = 18374,
          coords = { 1692, 5854, 0 },
          kind = "npc",
          name = "Dwarf Bone ( Birthright of the Dwarves )",
        },
      },
      text = "After the cutscene, stand behind the pillars to get the cannons to shoot them down, and sabotage the cannons as you progress. The first one is to the west. Do not stand near a cannon if it is about to explode, as it will hit for 5,000+ damage. Praying against range is strongly recommended.",
      trackerValue = 30,
    },
    {
      id = "s700",
      highlights = {
        { id = 13420, coords = { 1691, 5854, 0 }, kind = "npc", name = "Colonel Grimsson" },
      },
      text = "After destroying all 5 cannons, walk up onto the platform with Colonel Grimsson.",
      trackerValue = 31,
    },
    {
      id = "s701",
      highlights = {
        { id = 17423, coords = { 1686, 6258, 0 }, kind = "npc", name = "Zamorak" },
      },
      text = "Pull the lever that's on top of the platform above the minecart, then get into the mine cart.",
      trackerValue = 32,
    },
    {
      id = "s702",
      highlights = {
        {
          id = 18350,
          coords = { 1753, 6171, 0 },
          kind = "npc",
          name = "Chaos Dwarf ( Birthright of the Dwarves )",
        },
        {
          id = 18292,
          coords = { 1753, 6173, 0 },
          kind = "npc",
          name = "Grumpy Dwarf ( Birthright of the Dwarves )",
        },
        {
          id = 18293,
          coords = { 1753, 6175, 0 },
          kind = "npc",
          name = "Beardless Dwarf ( Birthright of the Dwarves )",
        },
      },
      text = "After getting in the cart, there will be a cutscene and you will end up in another memory.",
      trackerValue = 33,
    },
    {
      id = "s703",
      highlights = {
        { id = 18306, coords = { 1759, 6174, 0 }, kind = "npc", name = "Grunsh" },
      },
      text = "Use the Memory wand on the royal Red Axe standard (flag, west of Veldaban), the Zamorakian Chaplain, and the chaos dwarf standing next to him.",
      trackerValue = 34,
    },
    {
      id = "s704",
      highlights = {
        { coords = { 1509, 4502, 0 }, kind = "tile" },
      },
      text = "Catch all the loose memory fragments. There will be 9 fragments total, 3 of each type.",
      trackerValue = 35,
    },
    {
      id = "s705",
      highlights = {
        { coords = { 1828, 6250, 0 }, kind = "tile" },
      },
      text = "Investigate each memory void. Based on the text that appears, use the corresponding memory fragment on the memory void following the table below:",
      trackerValue = 36,
    },
    {
      id = "s706",
      highlights = {
        { id = 2107, coords = { 1832, 6243, 0 }, kind = "npc", name = "Red Axe Director" },
      },
      text = "Talk to Veldaban. You will then be put into the next memory.",
      trackerValue = 37,
    },
    {
      id = "s707",
      highlights = {
        { id = 2107, coords = { 1810, 6257, 0 }, kind = "npc", name = "Red Axe Director" },
        { id = 2107, coords = { 1811, 6256, 0 }, kind = "npc", name = "Red Axe Director" },
        { id = 2107, coords = { 1810, 6246, 0 }, kind = "npc", name = "Red Axe Director" },
        { id = 2107, coords = { 1810, 6240, 0 }, kind = "npc", name = "Red Axe Director" },
        { id = 2107, coords = { 1832, 6243, 0 }, kind = "npc", name = "Red Axe Director" },
        { id = 2107, coords = { 1831, 6238, 0 }, kind = "npc", name = "Red Axe Director" },
        { id = 2107, coords = { 1833, 6247, 0 }, kind = "npc", name = "Red Axe Director" },
      },
      text = "In the next memory, use the wand on the two trolls directly next to Grimsson (each provide 6 memory fragments) and repeat the memory fragment process following the table below:",
      trackerValue = 38,
    },
    {
      id = "s708",
      highlights = {
        { id = 2107, coords = { 1832, 6258, 0 }, kind = "npc", name = "Redaxe Director" },
      },
      text = "Talk to Grimsson (his dialogue won't appear while he's busy fending the trolls).",
      trackerValue = 39,
    },
    {
      id = "s709",
      highlights = {
        { coords = { 1823, 6244, 0 }, kind = "tile" },
      },
      info = {
        "You can teleport out at any time. When you return, the fight will resume from after the last person you killed.",
        "If you place a dominion marker during the first phase of the fight, you will lose it. To retrigger the fight, enter the north cave in the Barendir tunnels.",
      },
      text = "In the next memory, use the wand on Zamorak and repeat the memory fragment process.",
      trackerValue = 40,
    },
    {
      id = "s710",
      highlights = {
        { id = 17226, coords = { 1822, 6244, 0 }, kind = "npc", name = "Chaos Grimsson" },
      },
      text = 'In the next memory, use the wand on the 3 dwarves, catch the memory fragments only when they\'re not labelled "dangerous", and repeat the process following the table below:',
      trackerValue = 41,
    },
    {
      id = "s711",
      highlights = {
        { coords = { 1823, 6245, 0 }, kind = "tile" },
      },
      info = {
        "Use the Provoke defensive ability when he is attacking Veldaban to make him attack you instead.",
        "If Veldaban dies, you will respawn outside the cave and need to re-enter and try again from the start.",
      },
      text = "Kill Grunsh or let him go.",
      trackerValue = 42,
    },
    {
      id = "s712",
      highlights = {
        { coords = { 1823, 6245, 0 }, kind = "tile" },
      },
      info = {
        "Try to lure and isolate him on the side with the stairs, just outside the main room.",
        "When his adrenaline bar fills up and he's about to charge you, go down the stairs and wait for 10 seconds before coming back up.",
      },
      text = "Enter the eastern doorway behind King Veldaban, then enter the palace and go up to the 2nd floor^([US]).",
      trackerValue = 43,
    },
    {
      id = "s713",
      highlights = {
        { coords = { 2878, 10199, 0 }, kind = "tile" },
      },
      text = "Try to open the door with the chaos dwarf behind it.",
      trackerValue = 44,
    },
    {
      id = "s714",
      dialog = { "My friend here would like to join the Red Axe." },
      text = "Right click and talk to one of the directors. (Chat 4)",
      trackerValue = 45,
    },
    { id = "s14762", text = "Kill 7 of the 8 directors.", trackerValue = 46 },
    { id = "s14763", text = "Talk to the remaining director.", trackerValue = 47 },
    { id = "s14764", text = "Go upstairs to the top floor of the palace.", trackerValue = 48 },
    {
      id = "s14765",
      dialog = { "All right, Grimsson - bring it on." },
      info = {
        "You can teleport out at any time. When you return, the fight will resume from after the last person you killed (Grimsson, Chaos Grimsson, or Chaos Hreidmar). If you place a dominion marker during the first phase of the fight, you will lose it. To retrigger the fight, enter the north cave in the Barendir tunnels.",
      },
      text = "Talk to Grimsson and begin the fight. (Chat 3)",
      trackerValue = 49,
    },
    {
      id = "s14766",
      text = "Kill Grimsson. If Veldaban dies, you will respawn outside the cave and need to re-enter and try again from the start.",
      trackerValue = 50,
    },
    {
      id = "s14767",
      text = "Kill Chaos Grimsson. Try to lure and isolate him on the side with the stairs, just outside the main room. When his adrenaline bar fills up and he's about to charge you, go down the stairs and wait for 10 seconds before coming back up.",
      trackerValue = 51,
    },
    { id = "s14768", text = "Kill Chaos Hreidmar.", trackerValue = 52 },
    {
      id = "s14769",
      dialog = { "Any option" },
      text = "Either kill or save Veldaban. (Chat ~)",
      trackerValue = 53,
    },
    { id = "s14770", text = "Speak with any director.", trackerValue = 54 },
    { id = "s14771", text = "Quest complete!", trackerValue = 55 },
  },
  spec = "1.0",
}
