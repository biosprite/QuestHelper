return {
  id = "theworldwakes",
  title = "The World Wakes",
  members = true,
  questPoints = 3,
  recommended = {
    items = {
      {
        name = "100 Combat Combat, it is recommended that you have balanced combat stats at around level 70 each."
      },
      { name = "Food (Monkfish or a higher tier food is recommended), weapons and armour" },
      { id = 1515, name = "Yew logs or better for a bonfire boost" },
      { name = "Super set potions" },
      { name = "Super ranging or Super magic" },
      { name = "Prayer potion or Super Restore" },
      { name = "[uncheck all]" }
    }
  },
  enemies = {
    { name = "Godwar Bosses" }
  },
  rewards = {
    other = {
      "3x 100,000 XP lamps (usable on three individual skills above level 75)",
      "3x 50,000 XP lamps (usable on combat skills above level 65)",
      "110,000 Slayer XP lamp (with 70 Slayer)",
      "250,000 XP Prayer lamp (with 80 Prayer)",
      "5 ultimate combat abilities",
      "Choice of 3 cosmetic tops (exchangeable)",
      "Access to Guthix's shrine",
      "Ability to offer Divination chronicle fragments at the shrine: offer 100 to unlock 'of Guthix' title",
      "Access to 100,000 Prayer XP (requires level 90 Prayer) at the shrine",
      "Access to 50,000 Firemaking XP (requires level 74 Firemaking) at the shrine",
      "Access to the memory of Naragun from fairy ring AIS",
      "After completing the suggested requirements, you can access:",
      "- 'the World Guardian' title",
      "- Sixth Age circuit ring",
      "- The cresbots area and cresbots as a Slayer target"
    }
  },
  steps = {
    {
      id = "s9979",
      dialog = { "Can I help at all?", "So you just need me to open the doors?", "Accept Quest" },
      highlights = {
        { id = 16881, coords = { 2705, 3372, 0 }, kind = "npc", name = "Orlando Smith" }
      },
      info = { "Fairy code BLR, Legends cape, or use the Ardougne lodestone (lodestone: Ardougne)", "If you die during a battle, your gravestone will be placed outside the temple. You can take back all of your items easily.", "Do not click out of dialogue early, or it will force you to restart scenes." },
      text = "Talk to Orlando Smith, west of the Legends' Guild. (Chat 1-1-OK)",
      trackerValue = 0
    },
    {
      id = "s9980",
      highlights = {
        { coords = { 2707, 3372, 0 }, kind = "tile" },
        { coords = { 2707, 3371, 0 }, kind = "tile" }
      },
      text = "Open the ancient door.",
      trackerValue = 1
    },
    {
      id = "s9981",
      highlights = {
        { coords = { 1738, 6053, 0 }, kind = "tile" }
      },
      text = "Investigate the inactive obelisk (north-west)",
      trackerValue = 2
    },
    {
      id = "s9982",
      highlights = {
        { coords = { 1741, 6055, 0 }, kind = "tile" },
        { coords = { 1742, 6055, 0 }, kind = "tile" },
        { coords = { 1743, 6055, 0 }, kind = "tile" }
      },
      text = "Investigate the stone carvings (north)",
      trackerValue = 3
    },
    {
      id = "s9983",
      highlights = {
        { coords = { 1747, 6055, 0 }, kind = "tile" },
        { coords = { 1748, 6055, 0 }, kind = "tile" },
        { coords = { 1749, 6055, 0 }, kind = "tile" }
      },
      text = "Investigate the other stone carvings (north-east)",
      trackerValue = 4
    },
    {
      id = "s9984",
      highlights = {
        { coords = { 1751, 6054, 0 }, kind = "tile" }
      },
      text = "Investigate the clouded vials (north-east)",
      trackerValue = 5
    },
    {
      id = "s9985",
      highlights = {
        { coords = { 1751, 6039, 0 }, kind = "tile" }
      },
      text = "Investigate the dusty parchment (south-east)",
      trackerValue = 6
    },
    {
      id = "s9986",
      highlights = {
        { coords = { 1744, 6040, 0 }, kind = "tile" },
        { coords = { 1745, 6040, 0 }, kind = "tile" }
      },
      text = "Investigate the shattered blade (south)",
      trackerValue = 7
    },
    {
      id = "s9987",
      highlights = {
        { coords = { 1767, 5992, 0 }, kind = "tile" }
      },
      text = "Investigate the Guthixian statue to the east.",
      trackerValue = 8
    },
    {
      id = "s9988",
      highlights = {
        { id = 26617, coords = { 2025, 6049, 0 }, kind = "npc", name = "Automaton" }
      },
      info = { "Warning: Automatons can kill you quickly with their special attack if you are too close. For this reason, you should be using ranged, magic or necromany to fight them." },
      text = "Enter the next room to the east and kill the 3 automatons.",
      trackerValue = 9
    },
    {
      id = "s9989",
      dialog = { "I, [Player], stand before you! Do your worst!", "What does this mean?", "What do you mean, trouble?", "Okay then." },
      text = "Talk to Sliske. (Chat 3-1-1-1)",
      trackerValue = 10
    },
    {
      id = "s9990",
      dialog = { "What do you gain from telling me this?", "So how do I come into this?", "I already know my decision.", "Any option" },
      text = "Continue talking to Sliske after the cutscene. (Chat 1-2-1-~)",
      trackerValue = 11
    },
    {
      id = "s9991",
      dialog = { "Why are you following Zilyana, then?", "If you want to get rid of me, you'll have to do it the hard way." },
      highlights = {
        { id = 28089, coords = { 2025, 6048, 0 }, kind = "npc", name = "Kree'arra" }
      },
      info = { "If Kree'arra and Commander Zilyana don't spawn, talk to Sliske again." },
      text = "After the cutscenes, talk to Kree'arra. (Chat 3-3)",
      trackerValue = 12
    },
    {
      id = "s9992",
      highlights = {
        { id = 28089, coords = { 2025, 6048, 0 }, kind = "npc", name = "Kree'arra" }
      },
      info = { "Avoid standing on the tornadoes." },
      text = "Defeat Kree'arra.",
      trackerValue = 13
    },
    {
      id = "s9993",
      highlights = {
        { coords = { 2040, 6049, 0 }, kind = "tile" },
        { coords = { 2040, 6048, 0 }, kind = "tile" },
        { coords = { 2040, 6047, 0 }, kind = "tile" },
        { coords = { 2040, 6046, 0 }, kind = "tile" }
      },
      text = "Pass through the door (east).",
      trackerValue = 14
    },
    {
      id = "s9994",
      dialog = { "Guthix is in trouble. I'm here to protect him." },
      highlights = {
        { coords = { 1882, 6045, 0 }, kind = "tile" },
        { coords = { 1882, 6046, 0 }, kind = "tile" }
      },
      text = "Run to the other side of the room and activate the control panel. (Chat 1)",
      trackerValue = 15
    },
    {
      id = "s9995",
      info = { "Make sure you have no followers out or it will not let you do the puzzle" },
      text = "While using the control panel you can release a boulder by clicking on the dispenser in the corner of the screen. The goal is to get the boulder from the dispenser to the receptacle tile (circular cavity with a green dot).",
      trackerValue = 16
    },
    {
      id = "s9996",
      info = { "Rotate the tracks to create a path from the dispenser to the green hole, matching the solutions attached to each step", "*Click* the appropriate dispenser to release the boulder", "When the boulder halts at a gate, wait for the next tile to auto-rotate such that the path continues, and *click *the gates to release the boulder at the right time" },
      text = "To solve the puzzle:",
      trackerValue = 17
    },
    {
      id = "s9997",
      info = { "Click the top-right dispenser." },
      text = "Solve the *first* puzzle.",
      trackerValue = 18
    },
    {
      id = "s9998",
      info = { "Click the bottom-right dispenser." },
      text = "Solve the *second* puzzle.",
      trackerValue = 19
    },
    {
      id = "s9999",
      info = { "Click the top-left dispenser." },
      text = "Solve the *third* puzzle.",
      trackerValue = 20
    },
    {
      id = "s10000",
      info = { "Click the bottom-left dispenser." },
      text = "Solve the *last* puzzle.",
      trackerValue = 21
    },
    {
      id = "s10001",
      highlights = {
        { coords = { 1850, 5986, 0 }, kind = "tile" },
        { coords = { 1850, 5985, 0 }, kind = "tile" }
      },
      text = "After the cutscenes (skippable), view the strange map to the east.",
      trackerValue = 22
    },
    {
      id = "s10002",
      text = "Answer four randomised questions to balance the pillars (Chaos, Order, Good, and Evil must all be exactly 50%). Refer to the attached tables and pick the appropriate answers. {{table|border:#5a4a3a|hbg:#2a2318|htx:#c4a87a|ebg:#1e1a14|obg:#2a2318|Question|Options|Chaos|Order|Good|Evil||You find a world without balance. Chaos triumphs and violence is rife. The naragi - inhabitants of this world - fight over limited resources. What is your first action to bring balance?|||||||Give the naragi rules to follow to live in peace.||25%|25%||||Introduce more resources.|25%||25%||||Impose rules on the naragi, smiting those who disobey.||25%||25%|||Give the naragi knowledge to advance their weapons.|25%|||25%||||||||||Soon a young warlord begins to gain power, earning respect through fear. If she were to rule, she would take all the resources for her court. Most naragi would have to fend for themselves. What do you do?|||||||Fully back her.|25%|||25%|||Encourage the naragi to choose a more peaceful leader.||25%|25%||||Encourage the naragi to stand against her forcefully.|25%||25%||||Persuade the warlord to enforce rules for resources.||25%||25%||||||||||You sense rumbling in the mountains. A volcano is preparing to explode. What action do you take in the wake of this threat?|||||||Warn them at the last minute.||25%||25%|||Stop the disaster and avoid destruction.||25%|25%||||Do nothing; let nature take its course.|25%|||25%|||Give the naragi plenty of warning to get to safety.|25%||25%|||||||||||Over the next few years, a sinister disease becomes evident in some areas. It is threatening to spread widely. What action do you take?|||||||Quarantine the areas that contain the disease.||25%|25%||||Destroy the areas that contain the disease.||25%||25%|||Encourage the naragi to take care of themselves.|25%|||25%|||Introduce medicines and knowledge to the naragi.|25%||25%|||||||||||A council of naragi are gaining popularity to rule. They would bring rules of honour and justice to the population. What action do you take during the election?|||||||Tell the council to use more drastic tactics.||25%||25%|||Encourage the naragi to peacefully stand against them.|25%||25%||||Kill the council.|25%|||25%|||Back the council fully.||25%|25%|||||||||||Aside from overpopulation, the earth itself is unstable. You sense an earthquake on the horizon. What action do you take?|||||||Give the naragi plenty of warning to get to safety.|25%||25%||||Warn them at the last minute.||25%||25%|||Stop the disaster and avoid destruction.||25%|25%||||Do nothing; let nature take its course.|25%|||25%||||||||||Tensions in the naragi society are building. Violence is flaring up. A full-blown war is liable to start at any moment. What do you do?|||||||Encourage the naragi warlords to meet diplomatically.||25%|25%||||Threaten the warlords if they break the peace.||25%||25%|||Seed violence between the naragi warlords.|25%|||25%|||Introduce a natural disaster to distract the naragi.|25%||25%|||||||||||As time passes, a warlord begins to increase in power. If he rules the naragi, he will enforce strict laws and harsh punishment. What action do you take?|||||||Kill the potential ruler.|25%|||25%|||Provide him with weapons to help him rule.||25%||25%|||Persuade him to give up his cause entirely.|25%||25%||}}",
      trackerValue = 23
    },
    {
      id = "s10003",
      dialog = { "Enthuse the group.", "Reinforce the importance of protecting the edicts.", "Highlight the strengths of the group." },
      text = "Give the group a motivational speech (Chat 1-1-1)",
      trackerValue = 24
    },
    {
      id = "s10004",
      text = "Drag the guardian icons to the correct threat based on the hover text in the top row.",
      trackerValue = 25
    },
    {
      id = "s10005",
      dialog = { "I've finished setting up.", "I'm happy with the formation for now." },
      highlights = {
        { id = 29135, coords = { 1836, 5986, 0 }, kind = "npc", name = "Juna" }
      },
      info = { "Finish the dialogue after the cutscene (including a pause in dialogue) or you will be forced to watch it again." },
      text = "Talk to Juna. (Chat 1-1)",
      trackerValue = 26
    },
    { id = "s10006", text = "", trackerValue = 27 },
    {
      id = "s10007",
      dialog = { "Yes, I'm sure. Let's go." },
      highlights = {
        { coords = { 1823, 5996, 0 }, kind = "tile" },
        { coords = { 1823, 5997, 0 }, kind = "tile" },
        { coords = { 1823, 5998, 0 }, kind = "tile" },
        { coords = { 1824, 5998, 0 }, kind = "tile" },
        { coords = { 1824, 5999, 0 }, kind = "tile" },
        { coords = { 1825, 6000, 0 }, kind = "tile" }
      },
      info = { "Drink from the elixirs if you need to restore your health or prayer.", "You can bank if you talk to Druidess. Look for the bank icon (Bank) on the minimap." },
      text = "Enter the north-west storage wing guarded by Chaeldar and Thaerisk Cemphier. (Chat 1)",
      trackerValue = 28
    },
    {
      id = "s10008",
      highlights = {
        { id = 28087, coords = { 1939, 6031, 0 }, kind = "npc", name = "General Graardor" }
      },
      info = { "Protect from Melee (Protect from Melee) is preferred.", "Be aware of his special attacks:", "He reflects your damage when he shouts \"Graardor protect!\".", "Move away from his charging path when he shouts \"Graardor mad!\".", "Avoid the falling debris by looking at the shadows when he shouts \"Graardor smash!\"." },
      text = "Defeat General Graardor.",
      trackerValue = 29
    },
    {
      id = "s10009",
      highlights = {
        { coords = { 1936, 6017, 0 }, kind = "tile" },
        { coords = { 1937, 6017, 0 }, kind = "tile" },
        { coords = { 1938, 6017, 0 }, kind = "tile" },
        { coords = { 1939, 6017, 0 }, kind = "tile" },
        { coords = { 1940, 6017, 0 }, kind = "tile" },
        { coords = { 1941, 6017, 0 }, kind = "tile" }
      },
      info = { "Be aware of his special attacks: He reflects your damage when he shouts \"Graardor protect!\". Move away from his charging path when he shouts \"Graardor mad!\". Avoid the falling debris by looking at the shadows when he shouts \"Graardor smash!\".", "He reflects your damage when he shouts \"Graardor protect!\".", "Move away from his charging path when he shouts \"Graardor mad!\".", "Avoid the falling debris by looking at the shadows when he shouts \"Graardor smash!\"." },
      text = "Enter the exit.",
      trackerValue = 30
    },
    {
      id = "s10010",
      dialog = { "Yes, I'm sure. Let's go." },
      highlights = {
        { coords = { 1830, 6007, 0 }, kind = "tile" },
        { coords = { 1831, 6007, 0 }, kind = "tile" },
        { coords = { 1831, 6008, 0 }, kind = "tile" },
        { coords = { 1832, 6008, 0 }, kind = "tile" },
        { coords = { 1833, 6008, 0 }, kind = "tile" },
        { coords = { 1833, 6009, 0 }, kind = "tile" },
        { coords = { 1834, 6009, 0 }, kind = "tile" },
        { coords = { 1834, 6008, 0 }, kind = "tile" },
        { coords = { 1832, 6007, 0 }, kind = "tile" },
        { coords = { 1830, 6008, 0 }, kind = "tile" },
        { coords = { 1832, 6009, 0 }, kind = "tile" },
        { coords = { 1830, 6006, 0 }, kind = "tile" }
      },
      text = "Enter the north storage wing guarded by Cres. (Chat 1)",
      trackerValue = 31
    },
    {
      id = "s10011",
      highlights = {
        { id = 31496, coords = { 1939, 6030, 0 }, kind = "npc", name = "Zemouregal" }
      },
      info = { "Protect from magic (Protect from Magic) works best here.", "Start by killing the two dark portals.", "Attack Zemouregal to about 70%.", "Kill 4 more dark portals.", "Finish Zemouregal." },
      text = "Defeat Zemouregal.",
      trackerValue = 32
    },
    {
      id = "s10012",
      highlights = {
        { coords = { 1936, 6017, 0 }, kind = "tile" },
        { coords = { 1937, 6017, 0 }, kind = "tile" },
        { coords = { 1938, 6017, 0 }, kind = "tile" },
        { coords = { 1939, 6017, 0 }, kind = "tile" },
        { coords = { 1940, 6017, 0 }, kind = "tile" },
        { coords = { 1941, 6017, 0 }, kind = "tile" }
      },
      text = "Enter the exit.",
      trackerValue = 33
    },
    {
      id = "s10013",
      dialog = { "Yes, I'm sure. Let's go." },
      highlights = {
        { coords = { 1822, 5975, 0 }, kind = "tile" },
        { coords = { 1823, 5974, 0 }, kind = "tile" },
        { coords = { 1823, 5973, 0 }, kind = "tile" },
        { coords = { 1824, 5972, 0 }, kind = "tile" },
        { coords = { 1824, 5971, 0 }, kind = "tile" },
        { coords = { 1824, 5970, 0 }, kind = "tile" },
        { coords = { 1825, 5970, 0 }, kind = "tile" },
        { coords = { 1823, 5972, 0 }, kind = "tile" },
        { coords = { 1824, 5973, 0 }, kind = "tile" },
        { coords = { 1822, 5974, 0 }, kind = "tile" },
        { coords = { 1823, 5975, 0 }, kind = "tile" }
      },
      text = "Enter the south-west storage wing guarded by Death. (Chat 1)",
      trackerValue = 34
    },
    {
      id = "s10014",
      highlights = {
        { id = 29623, coords = { 1937, 6029, 0 }, kind = "npc", name = "K'ril Tsutsaroth" }
      },
      info = { "When he shouts \"You cannot stand against Zamorakian might!\" avoid the spikes that appear under you.", "When he shouts \"You cannot stand against Zamorakian might!\" avoid the spikes that appear under you.", "When he shouts \"Run, coward!\" he will charge forwards, simply move out the way.", "When he shouts \"Guthix will die in the name of Zamorak!\" you will need to constantly run from K'ril otherwise he will hit you very rapidly." },
      text = "Defeat K'ril Tsutsaroth. Be aware of his special attacks.",
      trackerValue = 35
    },
    {
      id = "s10015",
      highlights = {
        { coords = { 1936, 6017, 0 }, kind = "tile" },
        { coords = { 1937, 6017, 0 }, kind = "tile" },
        { coords = { 1938, 6017, 0 }, kind = "tile" },
        { coords = { 1940, 6017, 0 }, kind = "tile" },
        { coords = { 1941, 6017, 0 }, kind = "tile" },
        { coords = { 1939, 6017, 0 }, kind = "tile" }
      },
      text = "Enter the exit.",
      trackerValue = 36
    },
    {
      id = "s10016",
      highlights = {
        { coords = { 1830, 5964, 0 }, kind = "tile" },
        { coords = { 1831, 5964, 0 }, kind = "tile" },
        { coords = { 1831, 5963, 0 }, kind = "tile" },
        { coords = { 1832, 5963, 0 }, kind = "tile" },
        { coords = { 1832, 5964, 0 }, kind = "tile" },
        { coords = { 1833, 5963, 0 }, kind = "tile" },
        { coords = { 1833, 5962, 0 }, kind = "tile" },
        { coords = { 1834, 5962, 0 }, kind = "tile" },
        { coords = { 1834, 5963, 0 }, kind = "tile" }
      },
      text = "Enter the south storage wing guarded by Fiara and Valluta.",
      trackerValue = 37
    },
    {
      id = "s10017",
      highlights = {
        { id = 29748, coords = { 1963, 6066, 0 }, kind = "npc", name = "Enakhra" }
      },
      info = { "Protect from Magic is preferred.", "She will sometimes start to steal from your health. Hide behind any obstacle to stop her. It may help to disable auto-retaliate since her ranged attacks can unintentionally draw you out of hiding.", "The lower your health, the less she heals. Low-healing food like cakes, pizzas, or a bunyip can keep you alive for a long time.", "She will occasionally stun you. Activating Freedom will free you." },
      text = "Defeat Enakhra.",
      trackerValue = 38
    },
    {
      id = "s10018",
      highlights = {
        { coords = { 1960, 6049, 0 }, kind = "tile" },
        { coords = { 1961, 6049, 0 }, kind = "tile" },
        { coords = { 1962, 6049, 0 }, kind = "tile" },
        { coords = { 1963, 6049, 0 }, kind = "tile" },
        { coords = { 1964, 6049, 0 }, kind = "tile" },
        { coords = { 1965, 6049, 0 }, kind = "tile" }
      },
      text = "Enter the exit.",
      trackerValue = 39
    },
    {
      id = "s10019",
      highlights = {
        { id = 25555, coords = { 1833, 5986, 0 }, kind = "npc", name = "Cres" }
      },
      text = "Talk to Cres in the center.",
      trackerValue = 40
    },
    {
      id = "s10020",
      highlights = {
        { id = 29135, coords = { 1844, 5986, 0 }, kind = "npc", name = "Juna" }
      },
      text = "Talk to Juna in the east.",
      trackerValue = 41
    },
    {
      id = "s10021",
      text = "Defend Juna from the spiritual enemies for 2 minutes.",
      trackerValue = 42
    },
    {
      id = "s10022",
      dialog = { "Any option", "Any option" },
      highlights = {
        { id = 23746, coords = { 1836, 5986, 0 }, kind = "npc", name = "Azzanadra" }
      },
      info = { "Jump over a barrier to safety near Juna and simply repair barriers as they slowly become half-broken.", "Alternatively, kill the enemies, which are fairly weak. Attacks that hit multiple enemies simultaneously are effective, such as Ancient Magicks." },
      text = "Talk to Azzanadra after the skippable cutscene. (Chat ~-~)",
      trackerValue = 43
    },
    {
      id = "s10023",
      highlights = {
        { coords = { 1850, 5986, 0 }, kind = "tile" },
        { coords = { 1850, 5985, 0 }, kind = "tile" }
      },
      info = { "The next area does not require combat, but contains environmental hazards that can easily lead to unsafe death, and does not allow teleporting out.", "You may wish to bank now. Teleport out to bank all gear and items.", "Bring high-healing food.", "Fireballs do 20% of your max life points rapidly while running under them.", "Do not bring life points boosting gear as it will be harder to out-eat them.", "Return via the Ardougne lodestone (lodestone: Ardougne) and run east to the entrance of the chamber." },
      text = "Enter the shattered wall.",
      trackerValue = 44
    },
    {
      id = "s10024",
      info = { "Follow the purple boulder as it goes down" },
      text = "Run down the path, avoiding the boulders and flames. If you get trapped between ice spikes, click them to break free.",
      trackerValue = 45
    },
    {
      id = "s10025",
      highlights = {
        { coords = { 1940, 5987, 0 }, kind = "tile" }
      },
      text = "After the skippable cutscene, walk east down to the pedestal in front of Guthix. He will teleport you.",
      trackerValue = 46
    },
    {
      id = "s10026",
      dialog = { "Any option" },
      highlights = {
        { id = 30967, coords = { 2000, 5971, 0 }, kind = "npc", name = "Guthix" },
        { id = 30967, coords = { 2025, 5986, 0 }, kind = "npc", name = "Guthix" },
        { id = 30967, coords = { 2028, 5999, 0 }, kind = "npc", name = "Guthix" },
        { id = 30967, coords = { 2025, 6010, 0 }, kind = "npc", name = "Guthix" },
        { id = 30967, coords = { 2014, 6010, 0 }, kind = "npc", name = "Guthix" },
        { id = 30967, coords = { 2001, 6005, 0 }, kind = "npc", name = "Guthix" },
        { id = 30967, coords = { 1995, 6006, 0 }, kind = "npc", name = "Guthix" }
      },
      text = "Walk between the islands, talking to Guthix along the way. (Chat ~)",
      trackerValue = 47
    },
    {
      id = "s10027",
      dialog = { "Any option", "Any option" },
      text = "On your return, talk to one of the guardians. (Chat ~-~)",
      trackerValue = 48
    },
    {
      id = "s10028",
      dialog = { "Any option", "Any option" },
      highlights = {
        { id = 29313, coords = { 1934, 5987, 0 }, kind = "npc", name = "Saradomin" }
      },
      text = "After a skippable cutscene, Saradomin will appear in front of you. Talk to him. (Chat ~-~)",
      trackerValue = 49
    },
    {
      id = "s10029",
      highlights = {
        { id = 29135, coords = { 1932, 5990, 0 }, kind = "npc", name = "Juna" }
      },
      info = { "10 free inventory slots are required" },
      text = "Talk to Juna.",
      trackerValue = 50
    },
    { id = "s10030", text = "Quest complete!", trackerValue = 51 }
  },
  spec = "1.0"
}
