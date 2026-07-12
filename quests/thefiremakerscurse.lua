return {
  id = "thefiremakerscurse",
  title = "The Firemaker's Curse",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 64, text = "64 Agility" },
      { skill = "Constitution", level = 76, text = "76 Constitution" },
      { skill = "Firemaking", level = 74, text = "74 Firemaking" }
    }
  },
  itemsRequired = {
    { name = "A high accuracy weapon to kill Char" },
    { name = "4 free inventory spaces" }
  },
  recommended = {
    items = {
      { name = "A weapon which can be used from a distance" },
      { name = "Best food based on constitution level" },
      { name = "Weight-reducing clothing" },
      { name = "Warpriest of Zamorak armour, reduces damage taken if effect activates" },
      { name = "Enhanced Excalibur helps greatly with healing throughout the trek" }
    }
  },
  enemies = {
    { name = "Char (level 160)" }
  },
  rewards = {
    other = { "80,000 Firemaking XP", "30,000 Agility XP", "76,000 Constitution XP", "The Book of Char", "Access to two new Firemaking events in Balthazar's Bonanza", "Ability to unlock Char's training cave with a choice of fiery pet (with level 91 Firemaking)" }
  },
  steps = {
    {
      id = "s8853",
      dialog = { "Travelling firemaker? What does that involve?", "This seems dangerous. Why put your lives at risk?", "What are you waiting for?", "Accept Quest", "Yes, let's go." },
      highlights = {
        {
          id = 50000,
          coords = { 2360, 3375, 0 },
          kind = "npc",
          name = "Phoenix (The Firemaker's Curse)"
        }
      },
      text = "Talk to Phoenix south of Eagles' Peak (lodestone: Eagles' Peak). (Chat 1-1-2-OK-1)",
      trackerValue = 0
    },
    {
      id = "s8854",
      highlights = {
        { coords = { 2360, 3378, 0 }, kind = "tile" },
        { coords = { 2361, 3378, 0 }, kind = "tile" },
        { coords = { 2359, 3378, 0 }, kind = "tile" },
        { coords = { 2360, 3377, 0 }, kind = "tile" },
        { coords = { 2361, 3377, 0 }, kind = "tile" }
      },
      text = "Enter the tunnel.",
      trackerValue = 1
    },
    {
      id = "s8855",
      dialog = { "That's all, thanks." },
      highlights = {
        { id = 25462, coords = { 3731, 4746, 0 }, kind = "npc", name = "Flint" }
      },
      text = "Talk to Flint for a pitch can. (Chat 3)",
      trackerValue = 2
    },
    {
      id = "s8856",
      info = { "Use the pitch can to light fires by *right-clicking* make-fire-here to complete the arrow on the ground.", "If you mess up, you can *right-click* the fire to stamp it out.", "You can also drag the pitch can onto an action bar, and use a key-bind to light fires with it. However, this will light a fire one tile in front of you." },
      text = "Solve the first puzzle.",
      trackerValue = 3
    },
    {
      id = "s8857",
      highlights = {
        { coords = { 3758, 4779, 0 }, kind = "tile" },
        { coords = { 3758, 4778, 0 }, kind = "tile" },
        { coords = { 3759, 4778, 0 }, kind = "tile" },
        { coords = { 3759, 4779, 0 }, kind = "tile" }
      },
      text = "After the cutscene, light the fire pit.",
      trackerValue = 4
    },
    {
      id = "s8858",
      dialog = { "What plan?" },
      highlights = {
        { coords = { 3760, 4787, 0 }, kind = "tile" }
      },
      text = "Take the Firemaking journal on the rock. (Chat 2)",
      trackerValue = 5
    },
    {
      id = "s8859",
      dialog = { "What do you want from us?" },
      highlights = {
        { coords = { 3758, 4779, 0 }, kind = "tile" },
        { coords = { 3758, 4778, 0 }, kind = "tile" },
        { coords = { 3759, 4778, 0 }, kind = "tile" },
        { coords = { 3759, 4779, 0 }, kind = "tile" }
      },
      text = "Light the fire again. (Chat 2)",
      trackerValue = 6
    },
    {
      id = "s8860",
      dialog = { "We must continue through the caves." },
      highlights = {
        { coords = { 3767, 4784, 0 }, kind = "tile" },
        { coords = { 3767, 4783, 0 }, kind = "tile" },
        { coords = { 3767, 4782, 0 }, kind = "tile" }
      },
      text = "Enter the tunnel on the east side of the room. (Chat 1)",
      trackerValue = 7
    },
    { id = "s8861", text = "Complete the second puzzle.", trackerValue = 8 },
    {
      id = "s8862",
      highlights = {
        { coords = { 3733, 4782, 0 }, kind = "tile" },
        { coords = { 3733, 4781, 0 }, kind = "tile" },
        { coords = { 3733, 4780, 0 }, kind = "tile" }
      },
      info = { "Avoid falling boulders.", "Repeat this 6 times" },
      text = "Pick-up rocks one at a time, adding them to the rock pile to the east until you can climb the rock pile.",
      trackerValue = 9
    },
    {
      id = "s8863",
      highlights = {
        { coords = { 3854, 4747, 0 }, kind = "tile" },
        { coords = { 3854, 4746, 0 }, kind = "tile" },
        { coords = { 3855, 4746, 0 }, kind = "tile" },
        { coords = { 3855, 4747, 0 }, kind = "tile" }
      },
      text = "Light the fire pit.",
      trackerValue = 10
    },
    {
      id = "s8864",
      dialog = { "Did you say Zaros?", "Were you close to Zaros?", "What happened to you?" },
      highlights = {
        { coords = { 3856, 4755, 0 }, kind = "tile" }
      },
      text = "Take the journal. (Chat 3-1-1)",
      trackerValue = 11
    },
    {
      id = "s8865",
      dialog = { "Twig", "Yes!" },
      highlights = {
        { coords = { 3857, 4746, 0 }, kind = "tile" }
      },
      text = "Tie-up firemaker on the column, selecting Twig. (Chat 3-1)",
      trackerValue = 12
    },
    {
      id = "s8866",
      highlights = {
        { coords = { 3854, 4747, 0 }, kind = "tile" },
        { coords = { 3854, 4746, 0 }, kind = "tile" },
        { coords = { 3855, 4746, 0 }, kind = "tile" },
        { coords = { 3855, 4747, 0 }, kind = "tile" }
      },
      text = "Light the fire pit again.",
      trackerValue = 13
    },
    {
      id = "s8867",
      highlights = {
        { coords = { 3863, 4752, 0 }, kind = "tile" },
        { coords = { 3863, 4751, 0 }, kind = "tile" },
        { coords = { 3863, 4750, 0 }, kind = "tile" }
      },
      text = "Enter the tunnel to the east.",
      trackerValue = 14
    },
    {
      id = "s8868",
      info = { "The red and yellow bowls change the color of the flames." },
      text = "Complete the third puzzle.",
      trackerValue = 15
    },
    {
      id = "s8869",
      text = "Immediately after the puzzle, dodge 2 fire walls by standing in the open gaps.",
      trackerValue = 16
    },
    {
      id = "s8870",
      highlights = {
        { coords = { 3758, 4761, 0 }, kind = "tile" },
        { coords = { 3759, 4761, 0 }, kind = "tile" },
        { coords = { 3760, 4761, 0 }, kind = "tile" }
      },
      info = { "In the next section, the lights dim after a short time, dealing 50-100 damage every few seconds. Lighting fires postpones this effect.", "If you come close to dying in the next section, you will be rescued by the firemakers and restored to full health. If this happens, any activated pillars will remain activated, but all lit fires will be extinguished. You don't have to relight all the fires." },
      text = "Proceed to the next room north.",
      trackerValue = 17
    },
    {
      id = "s8871",
      highlights = {
        { coords = { 3737, 4694, 0 }, kind = "tile" },
        { coords = { 3733, 4694, 0 }, kind = "tile" },
        { coords = { 3729, 4694, 0 }, kind = "tile" },
        { coords = { 3726, 4694, 0 }, kind = "tile" },
        { coords = { 3727, 4693, 0 }, kind = "tile" }
      },
      text = "Go west, light the fire pit. Push nearby column switch.",
      trackerValue = 18
    },
    {
      id = "s8872",
      highlights = {
        { coords = { 3732, 4694, 0 }, kind = "tile" },
        { coords = { 3736, 4694, 0 }, kind = "tile" },
        { coords = { 3740, 4694, 0 }, kind = "tile" },
        { coords = { 3749, 4694, 0 }, kind = "tile" },
        { coords = { 3753, 4694, 0 }, kind = "tile" },
        { coords = { 3756, 4694, 0 }, kind = "tile" },
        { coords = { 3758, 4694, 0 }, kind = "tile" },
        { coords = { 3760, 4694, 0 }, kind = "tile" },
        { coords = { 3759, 4693, 0 }, kind = "tile" }
      },
      text = "Go far east, light the fire pit. Push nearby column switch.",
      trackerValue = 19
    },
    {
      id = "s8873",
      highlights = {
        { coords = { 3756, 4694, 0 }, kind = "tile" },
        { coords = { 3754, 4694, 0 }, kind = "tile" },
        { coords = { 3750, 4694, 0 }, kind = "tile" },
        { coords = { 3746, 4694, 0 }, kind = "tile" },
        { coords = { 3737, 4694, 0 }, kind = "tile" },
        { coords = { 3733, 4694, 0 }, kind = "tile" },
        { coords = { 3743, 4699, 0 }, kind = "tile" },
        { coords = { 3744, 4701, 0 }, kind = "tile" }
      },
      text = "Go back west and north to the centre and jump the pillar east of you. Push the nearby column switch.",
      trackerValue = 20
    },
    {
      id = "s8874",
      highlights = {
        { coords = { 3746, 4699, 0 }, kind = "tile" },
        { coords = { 3754, 4699, 0 }, kind = "tile" },
        { coords = { 3756, 4699, 0 }, kind = "tile" }
      },
      text = "Jump the ledge just south-east of you, jump the next ledge east. Light the fire pit.",
      trackerValue = 21
    },
    {
      id = "s8875",
      highlights = {
        { coords = { 3751, 4699, 0 }, kind = "tile" },
        { coords = { 3743, 4699, 0 }, kind = "tile" },
        { coords = { 3744, 4702, 0 }, kind = "tile" },
        { coords = { 3745, 4702, 0 }, kind = "tile" },
        { coords = { 3752, 4702, 0 }, kind = "tile" },
        { coords = { 3754, 4702, 0 }, kind = "tile" }
      },
      text = "North of you is the flame switch - loop around by going back west then east and push it.",
      trackerValue = 22
    },
    {
      id = "s8876",
      highlights = {
        { coords = { 3749, 4702, 0 }, kind = "tile" },
        { coords = { 3745, 4702, 0 }, kind = "tile" },
        { coords = { 3744, 4702, 0 }, kind = "tile" },
        { coords = { 3742, 4702, 0 }, kind = "tile" },
        { coords = { 3741, 4702, 0 }, kind = "tile" },
        { coords = { 3735, 4703, 0 }, kind = "tile" },
        { coords = { 3733, 4702, 0 }, kind = "tile" },
        { coords = { 3733, 4701, 0 }, kind = "tile" }
      },
      info = { "If hit by rocks, you'll be sent back to start." },
      text = "Head west, light the fire pit then push the switch.* Move fast here to avoid being hit by the rocks above you.*",
      trackerValue = 23
    },
    {
      id = "s8877",
      highlights = {
        { coords = { 3738, 4703, 0 }, kind = "tile" },
        { coords = { 3740, 4701, 0 }, kind = "tile" }
      },
      text = "Jump back to the centre and push the switch immediately south of you.",
      trackerValue = 24
    },
    {
      id = "s8878",
      highlights = {
        { coords = { 3741, 4703, 0 }, kind = "tile" },
        { coords = { 3742, 4703, 0 }, kind = "tile" },
        { coords = { 3740, 4709, 0 }, kind = "tile" },
        { coords = { 3736, 4709, 0 }, kind = "tile" },
        { coords = { 3728, 4710, 0 }, kind = "tile" },
        { coords = { 3729, 4709, 0 }, kind = "tile" }
      },
      text = "Head to the north-west corner and light the fire pit, push the switch just south. *Watch out for the path falling away.*",
      trackerValue = 25
    },
    {
      id = "s8879",
      highlights = {
        { coords = { 3739, 4710, 0 }, kind = "tile" },
        { coords = { 3743, 4710, 0 }, kind = "tile" },
        { coords = { 3746, 4710, 0 }, kind = "tile" },
        { coords = { 3750, 4710, 0 }, kind = "tile" },
        { coords = { 3757, 4713, 0 }, kind = "tile" },
        { coords = { 3758, 4713, 0 }, kind = "tile" },
        { coords = { 3759, 4713, 0 }, kind = "tile" }
      },
      text = "Enter the tunnel in the north-east corner.",
      trackerValue = 26
    },
    {
      id = "s8880",
      dialog = { "Zamorak!", "Yes, he's a terrible, hateful god." },
      highlights = {
        { coords = { 3854, 4779, 0 }, kind = "tile" },
        { coords = { 3854, 4778, 0 }, kind = "tile" },
        { coords = { 3855, 4778, 0 }, kind = "tile" },
        { coords = { 3855, 4779, 0 }, kind = "tile" },
        { coords = { 3856, 4787, 0 }, kind = "tile" }
      },
      text = "Light the fire and pick up the journal. (Chat 1-2)",
      trackerValue = 27
    },
    {
      id = "s8881",
      dialog = { "More options", "Sera", "Yes!" },
      highlights = {
        { coords = { 3857, 4779, 0 }, kind = "tile" },
        { coords = { 3857, 4778, 0 }, kind = "tile" }
      },
      text = "Tie-up firemaker on the column, selecting Sera. (Chat 5-1-1)",
      trackerValue = 28
    },
    {
      id = "s8882",
      highlights = {
        { coords = { 3854, 4779, 0 }, kind = "tile" },
        { coords = { 3854, 4778, 0 }, kind = "tile" },
        { coords = { 3855, 4778, 0 }, kind = "tile" },
        { coords = { 3855, 4779, 0 }, kind = "tile" },
        { coords = { 3863, 4784, 0 }, kind = "tile" },
        { coords = { 3863, 4783, 0 }, kind = "tile" },
        { coords = { 3863, 4782, 0 }, kind = "tile" }
      },
      text = "Light the fire again and proceed to the next room east.",
      trackerValue = 29
    },
    { id = "s8883", text = "Complete the fourth puzzle.", trackerValue = 30 },
    {
      id = "s8884",
      info = { "There might be a bug where 2 firewalls spawn at the same time, leaving no open gaps. A solution might be to stand in the far south-east corner of the room or run around the fire walls." },
      text = "Immediately after the puzzle, dodge 4 quicker fire walls by standing in the open gaps.",
      trackerValue = 31
    },
    {
      id = "s8885",
      highlights = {
        { coords = { 3823, 4754, 0 }, kind = "tile" },
        { coords = { 3824, 4754, 0 }, kind = "tile" }
      },
      text = "Proceed to the next room north.",
      trackerValue = 32
    },
    { id = "s8886", text = "Light one of the oil pools on the wall.", trackerValue = 33 },
    {
      id = "s8887",
      info = { "You can light the oil pool lines as a barricade.", "If you stay in the north-west corner and immediately light the oil pools as soon as they're ready you should stay safe. There is no guarantee however.", "If the fire balls start congregating on one side, run to opposite corner, placing a barricade behind you.", "Another tactic is to use the option on the oil pools and use \"right\" and \"left\" to perform a clockwise rotation of the edges of the pit." },
      text = "Avoiding being damaged by the fire balls. You have to hold on to all the waves for about 10 minutes.",
      trackerValue = 34
    },
    {
      id = "s8888",
      highlights = {
        { coords = { 3823, 4777, 0 }, kind = "tile" },
        { coords = { 3824, 4777, 0 }, kind = "tile" }
      },
      text = "Proceed to the next room north.",
      trackerValue = 35
    },
    {
      id = "s8889",
      highlights = {
        { coords = { 3886, 4779, 0 }, kind = "tile" },
        { coords = { 3886, 4778, 0 }, kind = "tile" },
        { coords = { 3887, 4778, 0 }, kind = "tile" },
        { coords = { 3887, 4779, 0 }, kind = "tile" },
        { coords = { 3888, 4787, 0 }, kind = "tile" }
      },
      text = "Light the fire and pick up the journal.",
      trackerValue = 36
    },
    {
      id = "s8890",
      dialog = { "Twig", "Yes!" },
      highlights = {
        { coords = { 3886, 4779, 0 }, kind = "tile" },
        { coords = { 3886, 4778, 0 }, kind = "tile" },
        { coords = { 3887, 4778, 0 }, kind = "tile" },
        { coords = { 3887, 4779, 0 }, kind = "tile" },
        { coords = { 3889, 4779, 0 }, kind = "tile" },
        { coords = { 3889, 4778, 0 }, kind = "tile" }
      },
      text = "Tie up Twig again and light the fire. (Chat 2-1)",
      trackerValue = 37
    },
    {
      id = "s8891",
      highlights = {
        { coords = { 3895, 4784, 0 }, kind = "tile" },
        { coords = { 3895, 4783, 0 }, kind = "tile" },
        { coords = { 3895, 4782, 0 }, kind = "tile" }
      },
      text = "Proceed to the next room east.",
      trackerValue = 38
    },
    { id = "s8892", text = "Complete the fifth puzzle.", trackerValue = 39 },
    {
      id = "s8893",
      highlights = {
        { coords = { 3791, 4755, 0 }, kind = "tile" },
        { coords = { 3791, 4754, 0 }, kind = "tile" },
        { coords = { 3792, 4754, 0 }, kind = "tile" },
        { coords = { 3792, 4755, 0 }, kind = "tile" }
      },
      text = "Light the fire pit.",
      trackerValue = 40
    },
    {
      id = "s8894",
      text = "Take-torch from the fire pit and continue down the path.",
      trackerValue = 41
    },
    {
      id = "s8895",
      info = { "Tendrils may hide behind your interface if you have panels on the edges of your screen.", "To make the tendrils more visible, *right click* on World Map and click \"Toggle High Contrast Mode\"." },
      text = "When there are dark tendrils, ward them off at the edge of your screen by *clicking* on them.",
      trackerValue = 42
    },
    {
      id = "s8896",
      highlights = {
        { coords = { 3835, 4793, 0 }, kind = "tile" },
        { coords = { 3835, 4792, 0 }, kind = "tile" },
        { coords = { 3835, 4791, 0 }, kind = "tile" }
      },
      text = "Proceed to the next room at the end of the path.",
      trackerValue = 43
    },
    {
      id = "s8897",
      highlights = {
        { coords = { 3886, 4747, 0 }, kind = "tile" },
        { coords = { 3886, 4746, 0 }, kind = "tile" },
        { coords = { 3887, 4746, 0 }, kind = "tile" },
        { coords = { 3887, 4747, 0 }, kind = "tile" },
        { coords = { 3888, 4755, 0 }, kind = "tile" }
      },
      text = "Light the fire and take the journal.",
      trackerValue = 44
    },
    {
      id = "s8898",
      dialog = { "Emmett", "Yes!" },
      highlights = {
        { coords = { 3886, 4747, 0 }, kind = "tile" },
        { coords = { 3886, 4746, 0 }, kind = "tile" },
        { coords = { 3887, 4746, 0 }, kind = "tile" },
        { coords = { 3887, 4747, 0 }, kind = "tile" },
        { coords = { 3889, 4747, 0 }, kind = "tile" },
        { coords = { 3889, 4746, 0 }, kind = "tile" }
      },
      text = "Tie-up Emmett and light the fire. (Chat 3-1)",
      trackerValue = 45
    },
    {
      id = "s8899",
      highlights = {
        { coords = { 3895, 4752, 0 }, kind = "tile" },
        { coords = { 3895, 4751, 0 }, kind = "tile" },
        { coords = { 3895, 4750, 0 }, kind = "tile" }
      },
      text = "Proceed to the next room east.",
      trackerValue = 46
    },
    {
      id = "s8900",
      text = "Teleport out, restock with plenty of food and return to this room.",
      trackerValue = 47
    },
    {
      id = "s8901",
      highlights = {
        { id = 25462, coords = { 3806, 4681, 0 }, kind = "npc", name = "Flint" }
      },
      text = "Talk to Flint to get another pitch can.",
      trackerValue = 48
    },
    {
      id = "s8902",
      dialog = { "That's a good idea.", "Any option" },
      highlights = {
        { coords = { 3809, 4688, 0 }, kind = "tile" }
      },
      text = "Take the journal. (Chat 2-~)",
      trackerValue = 49
    },
    {
      id = "s8903",
      highlights = {
        { id = 27913, coords = { 3808, 4712, 0 }, kind = "npc", name = "Char" }
      },
      info = {
        "During the fight, you should keep a distance from Char at all times.",
        "The amount of damage you deal is determined by the amount of flames you have lit (100 damage per active flame).",
        "Add your pitch can to your ability bar to make fires much more easily.",
        "Run around the edges of the arena lighting flames as fast as you can.",
        "When you have 10 active flames, run some distance from Char and attack her a few times, dealing 1,000-5,000 damage in total.",
        "Remember to avoid the firewalls by maneuvering through the gaps, or you'll be hit for 1,000-4,000 damage.",
        "While Char is glowing she is invincible, so focus on lighting flames during this period."
      },
      text = "Talk to Char to engage the fight.",
      trackerValue = 50
    },
    {
      id = "s8904",
      dialog = { "How do we get out?" },
      highlights = {
        { id = 27913, coords = { 3808, 4712, 0 }, kind = "npc", name = "Char" }
      },
      info = { "There may be a glitch where you cannot finish the dialogue, in this case leave the cave through the southern tunnel and come back in." },
      text = "After the battle ends, talk to Char. (Chat 2)",
      trackerValue = 51
    },
    {
      id = "s8905",
      highlights = {
        { coords = { 3807, 4729, 0 }, kind = "tile" },
        { coords = { 3808, 4729, 0 }, kind = "tile" },
        { coords = { 3809, 4729, 0 }, kind = "tile" }
      },
      text = "Exit through the tunnel to the north.",
      trackerValue = 52
    },
    { id = "s8906", text = "Quest complete!", trackerValue = 53 }
  },
  spec = "1.0"
}
