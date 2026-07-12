return {
  id = "evildavesbigdayout",
  title = "Evil Dave's Big Day Out",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 30, text = "30 Agility" },
      { skill = "Cooking", level = 30, text = "30 Cooking" },
      { skill = "Herblore", level = 30, text = "30 Herblore" },
      { skill = "Magic", level = 30, text = "30 Magic" }
    },
    quests = {
      { title = "Recipe for Disaster: Freeing Evil Dave" },
      { title = "Recipe for Disaster: Another Cook's Quest" },
      { title = "Cook's Assistant" },
      { title = "Gertrude's Cat" },
      { title = "Shadow of the Storm" },
      { title = "Demon Slayer" },
      { title = "The Golem" }
    }
  },
  itemsRequired = {
    { name = "An empty backpack." },
    { name = "No familiar or pet summoned." }
  },
  rewards = {
    other = {
      "50,000 Magic XP lamp",
      "20,000 Herblore XP lamp",
      "20,000 Agility XP lamp",
      "20,000 Cooking XP lamp",
      "Ability to catch hell-rats with your bare hands in Evil Dave's Basement",
      "Eating spicy stews now has a better chance of giving you positive stat boosts and will always boost the stat by 2 when a positive boost is given",
      "Ability to 'chip' teleport tablets to alternate teleport destinations"
    }
  },
  steps = {
    {
      id = "s2924",
      text = "Go to the Basement of Doom, located under a house west of Edgeville bank.",
      trackerValue = 0
    },
    { id = "s2925", text = "Talk to Evil Dave. (Chat 1-1-OK)", trackerValue = 1 },
    { id = "s2926", text = "After the cutscene, admire the mirror to the west.", trackerValue = 2 },
    { id = "s2927", text = "Go upstairs and talk to Doris.", trackerValue = 3 },
    {
      id = "s2928",
      text = "Search the wardrobe for a broom and bed bug cleaner.",
      trackerValue = 4
    },
    { id = "s2929", text = "Sweep the rug.", trackerValue = 5 },
    { id = "s2930", text = "Search the shelf for a bar of soap.", trackerValue = 6 },
    { id = "s2931", text = "Wash the dishes.", trackerValue = 7 },
    { id = "s2932", text = "Right-click take knife from the sink.", trackerValue = 8 },
    { id = "s2933", text = "Chop the vegetables.", trackerValue = 9 },
    { id = "s2934", text = "Go downstairs and clean your bed.", trackerValue = 10 },
    {
      id = "s2935",
      text = "After the cutscene go back upstairs and talk to Doris.",
      trackerValue = 11
    },
    {
      id = "s2936",
      text = "Go back downstairs and search the bookcase by the stairs. (Chat 2)",
      trackerValue = 12
    },
    { id = "s2937", text = "Search behind the boiler in the southeast corner.", trackerValue = 13 },
    { id = "s2938", text = "Search the drapes by the bed.", trackerValue = 14 },
    { id = "s2939", text = "Investigate Dave's spellbook.", trackerValue = 15 },
    {
      id = "s2940",
      text = "Investigate it again to teleport to the Makeover Mage. (Note: If you interact with Dave's spellbook again and get the message \"I don't need to use the spellbook right now\", interact with the drapes once more and the option to teleport to Makeover Mage will appear.) (Chat 1)",
      trackerValue = 16
    },
    {
      id = "s2941",
      text = "Talk to one of the bankers and withdraw the law rune, stew, and old rug from Dave's bank.",
      trackerValue = 17
    },
    { id = "s2942", text = "Talk to one of the Grand Exchange clerks. (Chat 3)", trackerValue = 18 },
    {
      id = "s2943",
      text = "Drink the stew and refill the flask from any of the water fountains around the Grand Exchange.",
      trackerValue = 19
    },
    {
      id = "s2944",
      text = "Go to one of the Exchange clerks (Clark or Kent) to exchange the water flask for an air rune.",
      trackerValue = 20
    },
    {
      id = "s2945",
      text = "Teleport to the makeover mage and ask to turn into a girl.",
      trackerValue = 21
    },
    {
      id = "s2946",
      text = "After you teleport back, talk to Doris. (Chat ~-~-~)",
      trackerValue = 22
    },
    { id = "s2947", text = "Attempt to redo the following chores.", trackerValue = 23 },
    { id = "s2948", text = "Sweep the rug.", trackerValue = 24 },
    { id = "s2949", text = "Wash the dishes.", trackerValue = 25 },
    { id = "s2950", text = "Chop the vegetables.", trackerValue = 26 },
    {
      id = "s2951",
      text = "After attempting the chores, talk to Doris, she will tell you to go to the general store to replace broken tools.",
      trackerValue = 27
    },
    {
      id = "s2952",
      text = "Open the door and go north to the general store and speak to the shopkeeper. (Chat 1)",
      trackerValue = 28
    },
    { id = "s2953", text = "Return to the house and redo all the chores again.", trackerValue = 29 },
    { id = "s2954", text = "Sweep the rug.", trackerValue = 30 },
    { id = "s2955", text = "Wash the dishes.", trackerValue = 31 },
    { id = "s2956", text = "Chop the vegetables.", trackerValue = 32 },
    { id = "s2957", text = "Go downstairs and clean your bed.", trackerValue = 33 },
    { id = "s2958", text = "After the cutscene, go upstairs and talk to Doris", trackerValue = 34 },
    { id = "s2959", text = "Open the door. (Chat 2-1)", trackerValue = 35 },
    { id = "s2960", text = "Pickup the hand-written note in front of you.", trackerValue = 36 },
    {
      id = "s2961",
      text = "Search the suit of armour to the west for a knight's helmet.",
      trackerValue = 37
    },
    { id = "s2962", text = "Search the crates in the west for some gunpowder.", trackerValue = 38 },
    { id = "s2963", text = "Use the gunpowder on the helmet.", trackerValue = 39 },
    { id = "s2964", text = "Use the hand-written note on the helmet.", trackerValue = 40 },
    { id = "s2965", text = "Use the helmet with fuse on the torch on the wall.", trackerValue = 41 },
    {
      id = "s2966",
      text = "Get close to the guard and throw the lit decoy bomb.",
      trackerValue = 42
    },
    {
      id = "s2967",
      text = "Sneak past the guards and enter the door to the tower where you will meet a drunken Sir Amik (the easiest way is to go past them once the third guard turns east).",
      trackerValue = 43
    },
    {
      id = "s2968",
      text = "Talk to Sir Amik to determine you need to give him more to drink.",
      trackerValue = 44
    },
    {
      id = "s2969",
      text = "Click the barrel to open the drinks menu and wait for the on screen prompt to show which drink you need. Take the drink and talk to Amik, as soon as the drink is removed from your inventory go back to the barrel and wait for the next on screen prompt. Repeat 5 times until Amik starts a new dialogue. (If you have trouble completing this part, take a drink, drop it, take one again and before the time runs out use loot area to grab them; you will be able to stack the drinks hence having more chance to complete this part.)",
      trackerValue = 45
    },
    { id = "s2970", text = "Talk to Doris. (Chat ~-~)", trackerValue = 46 },
    { id = "s2971", text = "Redo your chores again", trackerValue = 47 },
    { id = "s2972", text = "Sweep the rug", trackerValue = 48 },
    { id = "s2973", text = "Wash the dishes", trackerValue = 49 },
    { id = "s2974", text = "Chop the vegetables", trackerValue = 50 },
    { id = "s2975", text = "Go downstairs and clean your bed", trackerValue = 51 },
    { id = "s2976", text = "Talk to Felicity or Margaret the hell-rats.", trackerValue = 52 },
    {
      id = "s2977",
      text = "If they appear as normal hell-rats: go up the stairs for a dialog and go back down.",
      trackerValue = 53
    },
    { id = "s2978", text = "Recruit any 3 of the other hell-rats.", trackerValue = 54 },
    { id = "s2979", text = "Climb up the stairs to get to Shantay Pass.", trackerValue = 55 },
    { id = "s2980", text = "Talk to Shantay.", trackerValue = 56 },
    {
      id = "s2981",
      text = "Shake the palm tree and pick up the coconut that falls out.",
      trackerValue = 57
    },
    { id = "s2982", text = "Use the coconut on Shantay.", trackerValue = 58 },
    { id = "s2983", text = "Click the empty shell to add a hell-rat to it.", trackerValue = 59 },
    {
      id = "s2984",
      text = "Climb up the rope on the northeastern wall and throw the Shell-rat.",
      trackerValue = 60
    },
    {
      id = "s2985",
      text = "Climb back down and try to open the Jail door. You will then hand the Coconut drink to the Shady man inside.",
      trackerValue = 61
    },
    {
      id = "s2986",
      text = "Once inside, talk to him to receive a jewel. Search the barrel inside of the jail cell to take one.",
      trackerValue = 62
    },
    {
      id = "s2987",
      text = "Talk to the border guards to exchange the jewel for a rope. Use the rope on the coconut tree.",
      trackerValue = 63
    },
    {
      id = "s2988",
      text = "Click the barrel in your inventory to load the last hell-rat into it.",
      trackerValue = 64
    },
    {
      id = "s2989",
      text = "Use the old rug (you got from the bank earlier) on the barrel.",
      trackerValue = 65
    },
    {
      id = "s2990",
      text = "Roll the barrel past the Shantay pass and talk to Shantay.",
      trackerValue = 66
    },
    {
      id = "s2991",
      text = "Search the hole that has a slight twinkle to it. As a hell-rat, enter the sparkling holes. You can also hover your mouse over the holes until you spot the hole with a little rat icon next to it. You will have to repeat this 4 times.",
      trackerValue = 67
    },
    {
      id = "s2992",
      text = "Attempt to enter the mysterious entrance as a hell-rat.",
      trackerValue = 68
    },
    { id = "s2993", text = "Enter the mysterious entrance.", trackerValue = 69 },
    { id = "s2994", text = "Grab Dave from the empty cooking range south-east.", trackerValue = 70 },
    { id = "s2995", text = "Select the Clean Bed option.", trackerValue = 71 },
    {
      id = "s2996",
      text = "Gather 5 hell-rats. If cutscene does not begin, gather a 6th hell-rat.",
      trackerValue = 72
    },
    { id = "s2997", text = "Talk to Doris.", trackerValue = 73 },
    { id = "s2998", text = "Quest complete!", trackerValue = 74 }
  },
  spec = "1.0"
}
