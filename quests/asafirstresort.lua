return {
  id = "asafirstresort",
  title = "As a First Resort",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Firemaking", level = 51, text = "51 Firemaking" },
      { skill = "Hunter", level = 48, text = "48 Hunter" },
      { skill = "Woodcutting", level = 58, text = "58 Woodcutting" }
    },
    quests = {
      { title = "Big Chompy Bird Hunting" },
      { title = "Jungle Potion" }
    }
  },
  itemsRequired = {
    { id = 10008, name = "Box trap" },
    { id = 10006, name = "Bird snare" },
    { id = 2862, name = "8 Achey Tree Logs (can be obtained during quest)" },
    { id = 12581, name = "26 Eucalyptus Logs (can be obtained during quest)" },
    { id = 2876, name = "2 Raw Chompy" },
    { id = 10087, name = "8 Stripy feathers (can be obtained during quest)" },
    { oneOf = { { id = 10095, name = "Larupia Furs", quantity = 8 }, { id = 10093, name = "Tatty Larupia Furs" } }, name = "8 Larupia Furs or Tatty Larupia Furs" },
    { id = 2859, name = "4 Wolf Bones (can be obtained during quest)" },
    { id = 12574, name = "11-14 Fever Grass (can be obtained during quest)" },
    { id = 12572, name = "7-11 Lavender (can be obtained during quest)" },
    { id = 12588, name = "6 Primweed (can be obtained during quest)" },
    { id = 12590, name = "6 Stinkbloom (can be obtained during quest)" },
    { id = 12576, name = "8-12 tansymum (can be obtained during quest)" },
    {
      name = "4x spears, for irons, bone spears can be used. at 600 gp ea or bronze spears from warriors guild at 1.6k each"
    }
  },
  recommended = {
    items = {
      { name = "Teleport via Oo'glog lodestone (Fastest)" },
      { name = "Archaeology teleport to Chief Tess" },
      {
        name = "Runes for South Feldip Hills Teleport, (or Ring of Duelling) which is a short run from Oo'glog"
      },
      { name = "Fairy ring AKS is north of Oo'glog" },
      { name = "Spirit Tree at South Feldip Hills Teleport" },
      { name = "Teasing stick to catch larupias" }
    }
  },
  enemies = {
    { name = "None, but lower-levelled players should avoid the level 42 wolves outside the city." }
  },
  rewards = {
    other = {
      "15,000 Firemaking XP",
      "15,000 Hunter XP",
      "15,000 Woodcutting XP",
      "Access to spa facilities and the Oo'glog Hunter area",
      "Food shop and gift shop",
      "Platypus Summoning pet",
      "4 caskets or oysters",
      "Ability to travel to Oo'glog using charter ships",
      "Ability to create robust glass and crystal glass"
    }
  },
  steps = {
    {
      id = "s343",
      dialog = { "What exactly is going on around here?", "Accept Quest", "So about this 'business venture'..", "Can I help at all?" },
      highlights = {
        { id = 7088, coords = { 2547, 2853, 0 }, kind = "npc", name = "Chief Tess" }
      },
      text = "Head to Oo'glog (lodestone: Oo'glog) and talk to Chief Tess. (Chat 1-OK-1-1)",
      trackerValue = 0
    },
    {
      id = "s344",
      dialog = { "Um, yes. So, what's going on around here?", "What's the problem?", "Okay, I'll bite. Tell me more.", "But of course!", "Well, why not? I've nothing better to do.", "Sure thing." },
      highlights = {
        { id = 7087, coords = { 2557, 2839, 0 }, kind = "npc", name = "Balnea" }
      },
      text = "Talk to Balnea in the Oo'glog (lodestone: Oo'glog) bank. (Chat 1-2-1-1-1-1)",
      trackerValue = 1
    },
    {
      id = "s345",
      dialog = { "I think I could get that stuff for you." },
      highlights = {
        { id = 7089, coords = { 2558, 2852, 0 }, kind = "npc", name = "Chargurr" }
      },
      text = "Talk to Chargurr north of the bank. (Chat 1)",
      trackerValue = 2
    },
    {
      id = "s346",
      highlights = {
        { coords = { 2558, 2853, 0 }, kind = "tile" },
        { coords = { 2558, 2854, 0 }, kind = "tile" },
        { coords = { 2558, 2855, 0 }, kind = "tile" },
        { coords = { 2559, 2855, 0 }, kind = "tile" },
        { coords = { 2559, 2853, 0 }, kind = "tile" },
        { coords = { 2559, 2854, 0 }, kind = "tile" },
        { coords = { 2560, 2853, 0 }, kind = "tile" },
        { coords = { 2560, 2855, 0 }, kind = "tile" },
        { coords = { 2560, 2854, 0 }, kind = "tile" }
      },
      text = "Use the eucalyptus and achey logs on the fire pit.",
      trackerValue = 3
    },
    {
      id = "s347",
      dialog = { "Fine, I'll get some spears for you" },
      highlights = {
        { id = 7089, coords = { 2558, 2852, 0 }, kind = "npc", name = "Chargurr" }
      },
      text = "Talk to Chargurr. (Chat 2)",
      trackerValue = 4
    },
    {
      id = "s348",
      dialog = { "Yes, I'd like to give 4 spears to Chargurr." },
      highlights = {
        { id = 7089, coords = { 2558, 2852, 0 }, kind = "npc", name = "Chargurr" }
      },
      text = "Give her four spears. (Chat 2)",
      trackerValue = 5
    },
    {
      id = "s349",
      dialog = { "But of course! I'll bring you some chompy birds." },
      highlights = {
        { id = 7089, coords = { 2558, 2852, 0 }, kind = "npc", name = "Chargurr" }
      },
      text = "Talk to Chargurr. (Chat 2)",
      trackerValue = 6
    },
    {
      id = "s350",
      highlights = {
        { id = 7089, coords = { 2558, 2852, 0 }, kind = "npc", name = "Chargurr" }
      },
      text = "Use two raw chompies on Chargurr.",
      trackerValue = 7
    },
    {
      id = "s351",
      highlights = {
        { id = 7089, coords = { 2558, 2852, 0 }, kind = "npc", name = "Chargurr" },
        { coords = { 2558, 2853, 0 }, kind = "tile" },
        { coords = { 2559, 2853, 0 }, kind = "tile" },
        { coords = { 2560, 2853, 0 }, kind = "tile" },
        { coords = { 2560, 2854, 0 }, kind = "tile" },
        { coords = { 2560, 2855, 0 }, kind = "tile" },
        { coords = { 2559, 2855, 0 }, kind = "tile" },
        { coords = { 2558, 2855, 0 }, kind = "tile" },
        { coords = { 2558, 2854, 0 }, kind = "tile" },
        { coords = { 2559, 2854, 0 }, kind = "tile" }
      },
      text = "Talk to Chargurr, then light the unlit fire.",
      trackerValue = 8
    },
    {
      id = "s352",
      highlights = {
        { id = 7089, coords = { 2558, 2852, 0 }, kind = "npc", name = "Chargurr" }
      },
      text = "Talk to Chargurr.",
      trackerValue = 9
    },
    {
      id = "s353",
      dialog = { "Right-ho. I'll go and see Snurgh at the hotel and 'transition' away." },
      highlights = {
        { id = 7087, coords = { 2557, 2839, 0 }, kind = "npc", name = "Balnea" }
      },
      text = "Talk to Balnea. (Chat 1)",
      trackerValue = 10
    },
    {
      id = "s354",
      dialog = { "Sure, I'll bring you some feathers." },
      highlights = {
        { id = 7057, coords = { 2596, 2845, 0 }, kind = "npc", name = "Snurgh" }
      },
      text = "Talk to Snurgh who is in the easternmost building of Oo'glog (lodestone: Oo'glog). (Chat 1)",
      trackerValue = 11
    },
    {
      id = "s355",
      highlights = {
        { id = 7057, coords = { 2596, 2845, 0 }, kind = "npc", name = "Snurgh" }
      },
      info = { "You can obtain the feathers using a bird snare to catch tropical wagtail in the Feldip Hunter area, north of the Oo'glog lodestone (lodestone: Oo'glog)." },
      text = "Give her 8 stripy feathers.",
      trackerValue = 12
    },
    {
      id = "s356",
      dialog = { "You're going to ask me to go to the salon, right?", "Yeah, sure, I'll go to the salon." },
      highlights = {
        { id = 7087, coords = { 2557, 2839, 0 }, kind = "npc", name = "Balnea" }
      },
      text = "Talk to Balnea. (Chat 1-1)",
      trackerValue = 13
    },
    {
      id = "s357",
      dialog = { "Why, sure, I'd be happy to help." },
      highlights = {
        { id = 7063, coords = { 2585, 2844, 0 }, kind = "npc", name = "Kringk" }
      },
      text = "Talk to Kringk in the building east of the bank. (Chat 2)",
      trackerValue = 14
    },
    {
      id = "s358",
      dialog = { "You sure can!" },
      highlights = {
        { id = 7063, coords = { 2585, 2844, 0 }, kind = "npc", name = "Kringk" }
      },
      info = { "You can catch larupias to the north", "You can kill wolves to the north-east" },
      text = "Give her the wolf bones and larupia furs. (Chat 1)",
      trackerValue = 15
    },
    {
      id = "s359",
      highlights = {
        { id = 7087, coords = { 2557, 2839, 0 }, kind = "npc", name = "Balnea" }
      },
      info = { "All the flowers can be picked west and north of Oo'glog" },
      text = "Talk to Balnea.",
      trackerValue = 16
    },
    {
      id = "s360",
      highlights = {
        { id = 7052, coords = { 2571, 2855, 0 }, kind = "npc", name = "Seegud" }
      },
      text = "Talk to Seegud in the building north-east of the bank.",
      trackerValue = 17
    },
    {
      id = "s361",
      highlights = {
        { coords = { 2570, 2862, 0 }, kind = "tile" },
        { coords = { 2570, 2863, 0 }, kind = "tile" },
        { coords = { 2570, 2864, 0 }, kind = "tile" },
        { coords = { 2570, 2865, 0 }, kind = "tile" },
        { coords = { 2570, 2866, 0 }, kind = "tile" },
        { coords = { 2570, 2867, 0 }, kind = "tile" },
        { coords = { 2571, 2867, 0 }, kind = "tile" },
        { coords = { 2572, 2867, 0 }, kind = "tile" },
        { coords = { 2573, 2867, 0 }, kind = "tile" },
        { coords = { 2575, 2867, 0 }, kind = "tile" },
        { coords = { 2574, 2867, 0 }, kind = "tile" },
        { coords = { 2576, 2867, 0 }, kind = "tile" },
        { coords = { 2577, 2867, 0 }, kind = "tile" },
        { coords = { 2577, 2866, 0 }, kind = "tile" },
        { coords = { 2577, 2865, 0 }, kind = "tile" },
        { coords = { 2577, 2864, 0 }, kind = "tile" },
        { coords = { 2577, 2863, 0 }, kind = "tile" },
        { coords = { 2577, 2862, 0 }, kind = "tile" },
        { coords = { 2576, 2862, 0 }, kind = "tile" },
        { coords = { 2575, 2862, 0 }, kind = "tile" },
        { coords = { 2573, 2862, 0 }, kind = "tile" },
        { coords = { 2574, 2862, 0 }, kind = "tile" },
        { coords = { 2572, 2862, 0 }, kind = "tile" },
        { coords = { 2571, 2862, 0 }, kind = "tile" }
      },
      info = { "Shows up as green on minimap" },
      text = "Head north-east of Seegud to the thermal spring.",
      trackerValue = 18
    },
    {
      id = "s362",
      highlights = {
        { coords = { 2578, 2865, 0 }, kind = "tile" },
        { coords = { 2578, 2866, 0 }, kind = "tile" },
        { coords = { 2579, 2866, 0 }, kind = "tile" },
        { coords = { 2579, 2865, 0 }, kind = "tile" }
      },
      info = { "This is supposed to fail" },
      text = "Use eucalyptus logs and a tansymum on the fire pit nearby and light it.",
      trackerValue = 19
    },
    {
      id = "s363",
      dialog = { "I think I'm a little stuck.", "Can you explain what I should be doing again?" },
      highlights = {
        { id = 7052, coords = { 2571, 2855, 0 }, kind = "npc", name = "Seegud" }
      },
      text = "Talk to Seegud. (Chat 2-1)",
      trackerValue = 20
    },
    {
      id = "s364",
      highlights = {
        { id = 15248, coords = { 2581, 2866, 0 }, kind = "npc", name = "Snarrk" }
      },
      text = "Head back to the spring and talk to Snarrk.",
      trackerValue = 21
    },
    {
      id = "s365",
      highlights = {
        { coords = { 2578, 2865, 0 }, kind = "tile" },
        { coords = { 2578, 2866, 0 }, kind = "tile" },
        { coords = { 2579, 2866, 0 }, kind = "tile" },
        { coords = { 2579, 2865, 0 }, kind = "tile" }
      },
      info = { "The 'solution' is different for each player", "Long brown rock always represents an eucalyptus log.", "Try each flower with a pile of eucalyptus logs on the fire pit to see which one disperses the insects", "Mark the flower that worked down as the yellow egg plant" },
      text = "Move to the thermal bath, north-east of Seegud. Light the fire pit with the correct combination to disperse the insects.",
      trackerValue = 22
    },
    {
      id = "s366",
      highlights = {
        { coords = { 2602, 2861, 0 }, kind = "tile" },
        { coords = { 2602, 2860, 0 }, kind = "tile" },
        { coords = { 2603, 2860, 0 }, kind = "tile" },
        { coords = { 2603, 2861, 0 }, kind = "tile" }
      },
      info = { "Since you now know what long brown (eucalyptus) and yellow egg mean, always use an eucalyptus and yellow egg plant on each attempt.", "Figure out what plant red sphere stands for by testing each flower one by one", "Mark the flower that worked down as the red sphere plant." },
      text = "Move to the mud bath to the east. Light the fire pit with the correct combination to disperse the insects.",
      trackerValue = 23
    },
    {
      id = "s367",
      highlights = {
        { coords = { 2561, 2866, 0 }, kind = "tile" },
        { coords = { 2561, 2865, 0 }, kind = "tile" },
        { coords = { 2562, 2865, 0 }, kind = "tile" },
        { coords = { 2562, 2866, 0 }, kind = "tile" }
      },
      info = { "The combination is one long brown (eucalyptus), one red sphere and green gumdrop", "Using the same method, figure out green gumdrop and mark it down" },
      text = "Move to the salt-water spring west of the thermal bath. Light the fire pit with the correct combination to disperse the insects.",
      trackerValue = 24
    },
    {
      id = "s368",
      highlights = {
        { coords = { 2533, 2851, 0 }, kind = "tile" },
        { coords = { 2533, 2850, 0 }, kind = "tile" },
        { coords = { 2534, 2850, 0 }, kind = "tile" },
        { coords = { 2534, 2851, 0 }, kind = "tile" }
      },
      info = { "The combination is long brown, green gumball and purple tall", "Using the same method, figure out purple tall and mark it down" },
      text = "Head west to the yellow sulphur spring. Light the fire pit with the correct combination to disperse the insects.",
      trackerValue = 25
    },
    {
      id = "s369",
      highlights = {
        { coords = { 2518, 2846, 0 }, kind = "tile" },
        { coords = { 2518, 2845, 0 }, kind = "tile" },
        { coords = { 2519, 2845, 0 }, kind = "tile" },
        { coords = { 2519, 2846, 0 }, kind = "tile" }
      },
      info = { "By this point you should know all the plants and this shouldn't be a guess" },
      text = "Head to the Bandos pool. Light the fire pit with the correct combination to disperse the insects.",
      trackerValue = 26
    },
    {
      id = "s370",
      highlights = {
        { id = 7052, coords = { 2571, 2855, 0 }, kind = "npc", name = "Seegud" }
      },
      text = "After all of the bugs are taken care of, talk to Seegud.",
      trackerValue = 27
    },
    {
      id = "s371",
      dialog = { "Sure, anything to avoid talking to you for a while." },
      highlights = {
        { id = 7087, coords = { 2557, 2839, 0 }, kind = "npc", name = "Balnea" }
      },
      text = "Talk to Balnea. (Chat 1)",
      trackerValue = 28
    },
    {
      id = "s372",
      dialog = { "I know how to smoke a trap to remove my scent." },
      highlights = {
        { id = 7088, coords = { 2547, 2853, 0 }, kind = "npc", name = "Chief Tess" }
      },
      text = "Talk to Chief Tess. (Chat 1)",
      trackerValue = 29
    },
    {
      id = "s373",
      highlights = {
        { id = 7039, coords = { 2549, 2862, 0 }, kind = "npc", name = "Diseased kebbit" },
        { id = 7039, coords = { 2565, 2862, 0 }, kind = "npc", name = "Diseased kebbit" },
        { coords = { 2550, 2864, 0 }, kind = "tile" },
        { coords = { 2551, 2864, 0 }, kind = "tile" },
        { coords = { 2548, 2860, 0 }, kind = "tile" },
        { coords = { 2549, 2860, 0 }, kind = "tile" },
        { coords = { 2545, 2862, 0 }, kind = "tile" },
        { coords = { 2545, 2861, 0 }, kind = "tile" },
        { coords = { 2566, 2866, 0 }, kind = "tile" },
        { coords = { 2566, 2865, 0 }, kind = "tile" },
        { coords = { 2567, 2863, 0 }, kind = "tile" },
        { coords = { 2568, 2863, 0 }, kind = "tile" }
      },
      info = { "First set up a deadfall trap using a set of logs", "Next, *right-click* use fever grass on the trap", "Next, unequip your weapon and light a fever grass", "This can easily take a full inventory of fever grass and logs or might just take 8" },
      text = "Catch 4 diseased kebbits north of Tess",
      trackerValue = 30
    },
    {
      id = "s374",
      highlights = {
        { id = 7031, coords = { 2533, 2840, 0 }, kind = "npc", name = "Wimpy bird" }
      },
      info = { "Lay a bird snare", "Light a tansymum from your invetory", "This can take a very long time, as the birds rarely attempt the snare and have a low capture rate" },
      text = "Catch all 5 wimpy birds west of the bank.",
      trackerValue = 31
    },
    {
      id = "s375",
      highlights = {
        { id = 7027, coords = { 2525, 2853, 0 }, kind = "npc", name = "Patrick" },
        { id = 7028, coords = { 2527, 2854, 0 }, kind = "npc", name = "Penelope" },
        { id = 50000, coords = { 2527, 2852, 0 }, kind = "npc", name = "Peter (platypus)" },
        { id = 7030, coords = { 2525, 2852, 0 }, kind = "npc", name = "Peanut" }
      },
      info = { "Lay a box trap", "Light a lavender" },
      text = "Catch all 4 platybuses (Patrick, Penelope, Peter, Peanut) west of Chief Tess and the sulphur spring.",
      trackerValue = 32
    },
    {
      id = "s376",
      highlights = {
        { coords = { 2613, 2863, 0 }, kind = "tile" }
      },
      info = { "They throw caskets at you", "Now is a good time to dismiss any followers" },
      text = "Head to the north-east corner of the village and release them next to the plants in the water.",
      trackerValue = 33
    },
    {
      id = "s16133",
      highlights = {
        { id = 7087, coords = { 2557, 2839, 0 }, kind = "npc", name = "Balnea" }
      },
      info = { "Do not skip the cutscene." },
      text = "Talk to Balnea.",
      trackerValue = 34
    },
    { id = "s16134", text = "Quest complete!", trackerValue = 35 }
  },
  spec = "1.0"
}
