return {
  id = "desperatemeasures",
  title = "Desperate Measures",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Agility", level = 50, text = "50 Agility" },
      { skill = "Archaeology", level = 50, text = "50 Archaeology" },
    },
    quests = {
      { title = "Desperate Times" },
      { title = "The Needle Skips" },
      { title = "You Are It" },
    },
    other = {
      { text = "Complete the base camp tutorial on Anachronia" },
    },
  },
  itemsRequired = {
    { id = 49454, name = "100 orthenglass" },
    { name = "The Measure (Obtained during quest if not in bank or inventory)" },
  },
  recommended = {
    items = {
      { name = "95 Combat" },
      { name = "Archaeology journal for quick access" },
      { id = 19478, name = "Phoenix Lair Teleport or memory strand teleport" },
      { id = 27094, name = "The Heart teleport tablet or desert amulet 2" },
      { name = "Grace of the elves necklace" },
      { name = "Around 10 empty inventory spaces" },
    },
  },
  enemies = {
    { name = "Black stone dragon (level 91)" },
  },
  rewards = {
    other = { "20,000 Archaeology XP lamp", "20,000 Combat XP lamp", "Cosmic focus", "Thok's Stick cosmetic override", "Remototem piece" },
  },
  steps = {
    {
      id = "s1898",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 29864, coords = { 2891, 3567, 1 }, kind = "npc", name = "Seren" },
      },
      text = "Speak to Seren) on the 2nd floor^([US]) of Burthorpe Castle (north of the lodestone). (Chat ~-OK-~)",
      trackerValue = 0,
    },
    {
      id = "s1899",
      dialog = { "Anachronia.", "Ask about Desperate Measures." },
      highlights = {
        { id = 30734, coords = { 5467, 2338, 0 }, kind = "npc", name = "Mr Mordaut" },
      },
      text = "Head to Anachronia to speak with Mr Mordaut in the base camp. (Chat 1-1)",
      trackerValue = 1,
    },
    {
      id = "s1900",
      highlights = {
        { coords = { 5414, 2397, 0 }, kind = "tile" },
        { coords = { 5414, 2398, 0 }, kind = "tile" },
      },
      text = "Go north of the base camp, and down the two flights of stairs to the dragonkin gate. Do not begin the Agility course.",
      trackerValue = 2,
    },
    {
      id = "s1901",
      dialog = { "Yes." },
      highlights = {
        { id = 9713, coords = { 5416, 2395, 0 }, kind = "npc", name = "Thok of Daemonheim" },
        { id = 29760, coords = { 5418, 2396, 0 }, kind = "npc", name = "Charos" },
      },
      info = { "Dismiss any pets and followers" },
      text = "Speak with Thok or Charos. (Chat 1)",
      trackerValue = 3,
    },
    { id = "s1902", text = "Go to Charos.", trackerValue = 4 },
    { id = "s1903", text = "Smash the feral dinosaurs.", trackerValue = 5 },
    {
      id = "s1904",
      info = { "Choose to remain in the memory if prompted (Chat 2)" },
      text = "Continue east along the path, smashing more dinosaurs as you go.",
      trackerValue = 6,
    },
    {
      id = "s1905",
      text = "Talk to Laniakea and then follow her across the bridge.",
      trackerValue = 7,
    },
    {
      id = "s1906",
      highlights = {
        { id = 29760, coords = { 5418, 2396, 0 }, kind = "npc", name = "Charos" },
      },
      text = "After Kerapac) leaves, finish the conversation with Charos. (Chat 2-3)",
      trackerValue = 8,
    },
    {
      id = "s1907",
      highlights = {
        { coords = { 5418, 2392, 0 }, kind = "tile" },
      },
      text = "Uncover and excavate the spot that appears 4 tiles south and 3 tiles east of Thok and Charos to obtain a dragonkin device (damaged).",
      trackerValue = 9,
    },
    {
      id = "s1908",
      highlights = {
        { id = 29760, coords = { 5418, 2396, 0 }, kind = "npc", name = "Charos" },
      },
      info = { "There's an archaeologist's workbench at the Anachronia base camp" },
      text = "Restore the dragonkin device at an archaeologist's workbench and return to Charos.",
      trackerValue = 10,
    },
    {
      id = "s1909",
      highlights = {
        { id = 29760, coords = { 5418, 2396, 0 }, kind = "npc", name = "Charos" },
        { coords = { 5417, 2401, 0 }, kind = "tile" },
      },
      text = "Talk to Charos and excavate the next spot, that appears about three paces north of him, to obtain a dragonkin tablet (damaged).",
      trackerValue = 11,
    },
    {
      id = "s1910",
      highlights = {
        { id = 29760, coords = { 5418, 2396, 0 }, kind = "npc", name = "Charos" },
      },
      info = { "There's an archaeologist's workbench at the Anachronia base camp" },
      text = "Restore the dragonkin tablet at an archaeologist's workbench and return to Charos.",
      trackerValue = 12,
    },
    {
      id = "s1911",
      highlights = {
        { id = 29760, coords = { 5418, 2396, 0 }, kind = "npc", name = "Charos" },
      },
      text = "Talk to Charos about the artefacts. (Chat 1-2)",
      trackerValue = 13,
    },
    {
      id = "s1912",
      dialog = { "[Leave]" },
      highlights = {
        { id = 29752, coords = { 5197, 2373, 0 }, kind = "npc", name = "Hannibus" },
      },
      info = { "From the Ardougne Manor Farm, go to the top floor of the manor and teleport using the mystical tree" },
      text = "Speak to Hannibus next to Prehistoric Potterington at the Anachronia Dinosaur Farm. (Chat 5)",
      trackerValue = 14,
    },
    {
      id = "s1913",
      highlights = {
        { id = 29752, coords = { 5685, 2451, 0 }, kind = "npc", name = "Hannibus" },
      },
      text = "Travel to the ruins on the north-eastern coast of Anachronia, east of the Herby Werby entrance and speak with Hannibus around the back of the ruins.",
      trackerValue = 15,
    },
    {
      id = "s1914",
      text = "Enter the door next to Hannibus using the dragonkin device you restored earlier.",
      trackerValue = 16,
    },
    { id = "s1915", dialog = { "Yes." }, text = "Talk with Hannibus inside. (Chat 1)", trackerValue = 17 },
    {
      id = "s1916",
      dialog = { "Yes." },
      text = "Speak with Hannibus again (Chat 1) to start a memory.",
      trackerValue = 18,
    },
    {
      id = "s1917",
      info = {
        "Make note of the symbols",
        "One of the Nodon caretakers will walk to the south-eastern corner of the room. Wait for the Nodon caretaker to finish putting in the passcode on the pylon, and you will be able to cycle the symbols.",
      },
      text = "Wait until you see '*You see the dragonkin enter some symbols into the pylon interface. Perhaps you should take a closer look*' in the chat. Then, click on the pylon in the south-east corner.",
      trackerValue = 19,
    },
    { id = "s1918", dialog = { "No.", "Yes." }, text = "Talk with Hannibus to exit the dream. (Chat 2-1)", trackerValue = 20 },
    {
      id = "s1919",
      info = {
        "Your character will interrupt when a symbol is input correctly.",
        "Continue that dialogue instead of exiting the chat box, otherwise, Hannibus won't recognise the correct sequence.",
      },
      text = "Cycle each of the three symbols outside of the dream until they match what you saw in the dream.",
      trackerValue = 21,
    },
    {
      id = "s1920",
      text = "Re-enter the dream and start the shared dream again. This time, follow the other dragonkin outside.",
      trackerValue = 22,
    },
    {
      id = "s1921",
      info = { "The passphrase will be in your chatbox" },
      text = "Follow him until he walks to the door at the front of the ruins and speak a passphrase.",
      trackerValue = 23,
    },
    {
      id = "s1922",
      info = { "You can lobby and log back to go faster" },
      text = "Speak to Hannibus again and exit the dream.",
      trackerValue = 24,
    },
    {
      id = "s1923",
      highlights = {
        { coords = { 5690, 2474, 0 }, kind = "tile" },
      },
      info = { "The phrase is in your chat" },
      text = "Return to the front of the ruins and enter the door with the passphrase you heard earlier.",
      trackerValue = 25,
    },
    {
      id = "s1924",
      dialog = { "Yes." },
      info = {
        "If the room is empty it means you actually do not have the right code, even if you cannot change it.",
        "Hannibus should also be now standing in front of the door (he wasn't before)",
      },
      text = "Once inside, speak with Hannibus (Chat 1) again to enter another shared dream.",
      trackerValue = 26,
    },
    {
      id = "s1925",
      dialog = { "Yes." },
      text = "Speak with Hannibus, east next to a water pool to start a shared memory. (Chat 1)",
      trackerValue = 27,
    },
    {
      id = "s1926",
      info = { "No damage will be done to or by you in the fight." },
      text = "Attack Kerapac until he flies off.",
      trackerValue = 28,
    },
    {
      id = "s1927",
      highlights = {
        { id = 29864, coords = { 2891, 3567, 1 }, kind = "npc", name = "Seren" },
      },
      text = "Return to Seren in Burthorpe.",
      trackerValue = 29,
    },
    {
      id = "s1928",
      highlights = {
        { id = 26327, coords = { 2195, 3694, 0 }, kind = "npc", name = "Primrose" },
      },
      info = {
        "Fairy ring AKQ",
        "Memory strand teleport",
        "Phoenix lair teleport",
        "Quest log should tell you to speak to Seren after chat",
      },
      text = "Speak to Primrose located in the house by the Needle. (Chat 1-1-1-1-1-2-4-1-1-4)",
      trackerValue = 30,
    },
    {
      id = "s1929",
      highlights = {
        { id = 29864, coords = { 2891, 3567, 0 }, kind = "npc", name = "Seren" },
      },
      text = "Return to Seren.",
      trackerValue = 31,
    },
    {
      id = "s1930",
      info = {
        "WARNING: It's highly recommended to limit your FPS to 5 before proceeding if you suffer from epilepsy or other vision problems.",
      },
      text = "This section contains effects that can be hazardous to people with epilepsy or other vision problems.",
      trackerValue = 32,
    },
    {
      id = "s1931",
      dialog = { "Yes." },
      highlights = {
        { id = 29864, coords = { 3372, 2886, 0 }, kind = "npc", name = "Seren" },
      },
      info = {
        "Heart Teleport tablet (requires miniquest)",
        "Desert Amulet 2 Nardah teleport and run south-west",
        "Travel to Nardah using the magic carpet network and run south-west",
      },
      text = "Speak with Seren outside the Heart of Gielinor in the Kharidian Desert. (Chat 1)",
      trackerValue = 33,
    },
    {
      id = "s1932",
      dialog = { "[Ask about Kerapac.]", "Can you intervene?", "Why not?", "Point out her power." },
      info = { "If you insult Jas you will immediately die" },
      text = "Speak to Jas about Kerapac. (Chat 1-2-1-1)",
      trackerValue = 34,
    },
    {
      id = "s1933",
      dialog = { "[Ask about something else.]", "[Ask about the Needle.]", "Can it be stopped?" },
      text = "Speak to Jas about the Needle. (Chat 5-2-2)",
      trackerValue = 35,
    },
    {
      id = "s1934",
      dialog = { "[Ask about something else.]", "Can you help?" },
      info = { "The Eye of Jas should be in your inventory." },
      text = "Ask for Jas' help (Chat 4-1) then exit the dialogue (Chat 2-5).",
      trackerValue = 36,
    },
    {
      id = "s1935",
      highlights = {
        { id = 29864, coords = { 3372, 2886, 0 }, kind = "npc", name = "Seren" },
      },
      text = "Talk to Seren.",
      trackerValue = 37,
    },
    {
      id = "s1936",
      highlights = {
        { id = 29760, coords = { 5427, 2339, 0 }, kind = "npc", name = "Charos" },
      },
      text = "Return to the Anachronia base camp and speak with Charos near the lodestone.",
      trackerValue = 38,
    },
    {
      id = "s1937",
      dialog = { "I'm ready." },
      highlights = {
        { id = 9713, coords = { 5430, 2342, 0 }, kind = "npc", name = "Thok of Daemonheim" },
      },
      info = { "You can't be wielding anything in your hands." },
      text = "After Kerapac turns up, speak with Thok to start the fight. (Chat 1)",
      trackerValue = 39,
    },
    {
      id = "s1938",
      info = { "If you exit dialogue with Charos too early you may need to reset the instance by right clicking Thok and clicking Leave." },
      text = "*Right-click* Charos and select Closest (Chat 1)",
      trackerValue = 40,
    },
    {
      id = "s1939",
      text = "*Move *Hannibus one square and then back after the conversation.",
      trackerValue = 41,
    },
    {
      id = "s1940",
      info = {
        "You should win without moving, but if you struggle then move your character around to get early hits on the bigger dinosaurs.",
      },
      text = "Stand two squares west of Charos and Start",
      trackerValue = 42,
    },
    {
      id = "s1941",
      highlights = {
        { id = 29760, coords = { 5427, 2339, 0 }, kind = "npc", name = "Charos" },
      },
      text = "After the fight is complete, speak with Charos next to the lodestone.",
      trackerValue = 43,
    },
    {
      id = "s1942",
      highlights = {
        { id = 29760, coords = { 5418, 2396, 0 }, kind = "npc", name = "Charos" },
      },
      info = {
        "The Measure should be in your inventory after speaking to him—if not, it may be in your bank; you will need to speak with Charos again before proceeding.",
      },
      text = "Go north past the Anachronia Agility Course and speak with Charos once more. (Chat ~)",
      trackerValue = 44,
    },
    {
      id = "s1943",
      info = {
        "If anytime during this Charos disappears or you are unable to interact properly with him, log out and back in or try hopping worlds.",
        "Charos will be standing right at the spot you need to use The Measure at. When you arrive at one of the spots where Charos is at, place The Measure.",
        "After placing the measure, it's unnecessary to fully finish speaking to Charos. Players may proceed to the next Measure.",
      },
      text = "You have to use The Measure near Charos a total of four times in the ruined areas surrounding the volcano. The image attached to this step shows the route",
      trackerValue = 45,
    },
    {
      id = "s1944",
      highlights = {
        { id = 29760, coords = { 5427, 2409, 0 }, kind = "npc", name = "Charos" },
      },
      info = { "You don't have to finish the dialogue, you can just click away" },
      text = "The first location is a bit north of the entrance where you talk to him. Place The Measure next to Charos.",
      trackerValue = 46,
    },
    {
      id = "s1945",
      highlights = {
        { id = 29760, coords = { 5488, 2489, 0 }, kind = "npc", name = "Charos" },
      },
      info = { "You don't have to finish the dialogue, you can just click away" },
      text = "For the second location, run up the stairs and start the Agility course, enter through the cave, cross the roots, and walk north till you reach the camouflaged jadinkos. Place The Measure next to Charos.",
      trackerValue = 47,
    },
    {
      id = "s1946",
      highlights = {
        { id = 29760, coords = { 5301, 2397, 0 }, kind = "npc", name = "Charos" },
      },
      info = {
        "Alternatively, players that have unlocked the Orthen teleportation device can teleport to the third location.",
        "You don't have to finish the dialogue, you can just click away",
      },
      text = "The third location can be reached by teleporting to the Anachronia lodestone, then head west past the bridge and north-west past the arcane apoterrasaur until you reach the dragonkin ruins. Place The Measure next to Charos.",
      trackerValue = 48,
    },
    {
      id = "s1947",
      highlights = {
        { id = 29760, coords = { 5355, 2396, 0 }, kind = "npc", name = "Charos" },
      },
      info = { "You don't have to finish the dialogue, you can just click away" },
      text = "The last location is directly east of the previous location, up a flight of stairs. Place The Measure next to Charos.",
      trackerValue = 49,
    },
    {
      id = "s1948",
      highlights = {
        { id = 29760, coords = { 5418, 2396, 0 }, kind = "npc", name = "Charos" },
      },
      info = { "Prepare for combat" },
      text = "Speak with Charos again (north of the base camp).",
      trackerValue = 50,
    },
    {
      id = "s1949",
      highlights = {
        { coords = { 5414, 2397, 0 }, kind = "tile" },
        { coords = { 5414, 2398, 0 }, kind = "tile" },
      },
      info = { "The door just west of Charos" },
      text = "Enter Kerapac's laboratory.",
      trackerValue = 51,
    },
    {
      id = "s1950",
      info = {
        "This is the same type of pylon as in the first memory sequence",
        "You can hover over the symbols to see the numbers",
        "You should get a chat message if successful",
      },
      text = "Head to the south-west room and enter 2-1-4 on the pylon",
      trackerValue = 52,
    },
    {
      id = "s1951",
      info = { "You should get a chat message if successful" },
      text = "Head to the north-west room and enter 7-1-5 on the pylon",
      trackerValue = 53,
    },
    {
      id = "s1952",
      info = { "You should get a chat message if successful" },
      text = "Head to the north-east room and enter 4-1-6 on the pylon",
      trackerValue = 54,
    },
    {
      id = "s1953",
      info = { "If done successfully, a cutscene plays" },
      text = "Head to the south-east room and enter 3-1-4 on the pylon",
      trackerValue = 55,
    },
    {
      id = "s1954",
      info = {
        "If you die while fighting the dragon, it is a safe death",
        "After defeating the dragon, the lab will start to collapse and you will get a timer on your screen and have to escape",
      },
      text = "Enter the room to the north that has now opened up and kill the black stone dragon.",
      trackerValue = 56,
    },
    {
      id = "s1955",
      info = { "Failing restarts the escape." },
      text = "Escape the lab. If you hit a dead end, turn around or interact with a nearby NPC",
      trackerValue = 57,
    },
    {
      id = "s1956",
      highlights = {
        { id = 29864, coords = { 2891, 3567, 0 }, kind = "npc", name = "Seren" },
      },
      text = "Return to Seren in Burthorpe.",
      trackerValue = 58,
    },
    { id = "s1957", text = "Quest complete!", trackerValue = 59 },
  },
  spec = "1.0",
}
