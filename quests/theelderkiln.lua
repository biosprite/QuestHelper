return {
  id = "theelderkiln",
  title = "The Elder Kiln",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 60, text = "60 Agility" },
      { skill = "Magic", level = 75, text = "75 Magic" },
      { skill = "Mining", level = 40, text = "40 Mining" }
    }
  },
  itemsRequired = {
    { id = 45521, name = "Adamant pickaxe (or better), or a melee weapon if the pickaxe is on the tool belt." },
    { name = "Melee, magic or ranged armour, weapons, potions, and food." },
    { name = "Necromancy may not work on TokTz-Ket-Dill." },
    { name = "A dwarf multicannon is not allowed in all encounters." },
    { name = "Summoning familiars are not allowed in last encounter." }
  },
  enemies = {
    { name = "Odischamp (level 91 (magic))" },
    { name = "LolthenKILL (level 91 (magic))" },
    { name = "FightpitPKer (level 91 (ranged))" },
    { name = "Firecapezorz (level 91 (melee))" },
    { name = "NoRemorse77 (level 91 (melee))" },
    { name = "2 TzHaar-Ket (Hardened) (level 98)" },
    { name = "2 TzHaar-Xil (Hardened) (level 98)" },
    { name = "TzHaar-Ket-Yit'tal (level 105)" },
    { name = "12 Lava monster (level 103)" },
    { name = "3 TokTz-Ket-Dill (level 100)" },
    { name = "2 Ket-Zek (level 109)" },
    { name = "Yt-MejKot (level 107)" },
    { name = "5 TokHaar-Hur (level 100)" },
    { name = "8 TokHaar-Xil (level 140)" },
    { name = "3 TokHaar-Ket (level 180)" },
    { name = "7 TokHaar-Mej (level 160)" },
    { name = "TokHaar-Ket Champion (level 105)" }
  },
  rewards = {
    other = { "100,000 XP lamp (for either Attack, Strength, Defence, Magic or Ranged)", "50,000 Magic XP", "30,000 Agility XP", "TokKul-Zo (boosts 10% damage when fighting against lava or obsidian creatures)", "Access to the Fight Kiln" }
  },
  steps = {
    {
      id = "s8754",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 27635, coords = { 4707, 5164, 0 }, kind = "npc", name = "TzHaar-Mej-Jeh" }
      },
      text = "Talk to TzHaar-Mej-Jeh at the Birthing Pool in TzHaar City. (Chat OK)",
      trackerValue = 0
    },
    {
      id = "s8755",
      info = { "The two TzHaar will also fire occasionally. Keep an eye on them as both may shoot fire spells at the egg simultaneously which could result in overheating." },
      text = "Keep the gauge within the two arrows using fire spells to heat it (*gauge go* up) and water spells to cool it (*gauge go* down) until the egg hatches.",
      trackerValue = 1
    },
    {
      id = "s8756",
      dialog = { "What's a Ga'al?", "Why do you do this?", "Can't you teach them your ways?" },
      highlights = {
        { id = 27635, coords = { 4707, 5164, 0 }, kind = "npc", name = "TzHaar-Mej-Jeh" }
      },
      text = "Talk to TzHaar-Mej-Jeh. (Chat 1-2-1)",
      trackerValue = 2
    },
    {
      id = "s8757",
      dialog = { "I've come for that Ga'al.", "Yes." },
      highlights = {
        { id = 17799, coords = { 4668, 5161, 0 }, kind = "npc", name = "TzHaar-Mej-Ak" }
      },
      text = "Go west to the main plaza and talk to TzHaar-Mej-Ak. (Chat 1-1)",
      trackerValue = 3
    },
    {
      id = "s8758",
      text = "Kill all enemies in the Fight Pits whilst protecting Ga'al-Jeh.",
      trackerValue = 4
    },
    { id = "s8759", text = "After the cutscene, kill TzHaar-Ket-Yit'tal.", trackerValue = 5 },
    {
      id = "s8760",
      dialog = { "It's the remains of your dead that you use as currency.", "Of course I'll help the TzHaar.", "Okay.", "I had better be on my way." },
      highlights = {
        { id = 17799, coords = { 4668, 5161, 0 }, kind = "npc", name = "TzHaar-Mej-Ak" },
        { id = 27635, coords = { 4672, 5161, 0 }, kind = "npc", name = "TzHaar-Mej-Jeh" }
      },
      text = "Talk to one of the TzHaar-Mejs. (Chat 1-2-2-3)",
      trackerValue = 6
    },
    {
      id = "s8761",
      dialog = { "Yes, follow me." },
      highlights = {
        { coords = { 4741, 5175, 0 }, kind = "tile" },
        { coords = { 4742, 5175, 0 }, kind = "tile" },
        { coords = { 4743, 5175, 0 }, kind = "tile" },
        { coords = { 4744, 5175, 0 }, kind = "tile" }
      },
      text = "Head east of the plaza to the kiln and enter the cave. (Chat 2)",
      trackerValue = 7
    },
    {
      id = "s8762",
      dialog = { "Come on, Xox!" },
      highlights = {
        { coords = { 4569, 5260, 0 }, kind = "tile" },
        { coords = { 4570, 5260, 0 }, kind = "tile" },
        { coords = { 4571, 5260, 0 }, kind = "tile" }
      },
      info = { "Do not use protection prayers and disable your auras until the TokTz-Ket-Dill's shell is broken as this will increase the frequency of making the rocks fall on you, dealing over 1,000 damage.", "You need a pickaxe to break the shell of TokTz-Ket-Dill, which is weak against water spell after its shell is broken." },
      text = "Jump the chasm and kill all of the monsters. (Chat 1)",
      trackerValue = 8
    },
    {
      id = "s8763",
      dialog = { "Reach in and take the book." },
      highlights = {
        { coords = { 4569, 5307, 0 }, kind = "tile" }
      },
      text = "Investigate the skeleton at the end of the cavern to receive Journal of Perjour. (Chat 1)",
      trackerValue = 9
    },
    { id = "s8764", text = "Proceed to the next room.", trackerValue = 10 },
    {
      id = "s8765",
      highlights = {
        { coords = { 4832, 5257, 0 }, kind = "tile" }
      },
      text = "Take the TokKul on the ground and kill all of the monsters.",
      trackerValue = 11
    },
    { id = "s8766", text = "Proceed to the next room.", trackerValue = 12 },
    {
      id = "s8767",
      dialog = { "Read the note." },
      info = { "The book should be in your backpack" },
      text = "Kill all of the monsters and read the note in the Journal of Perjour. (Chat 2)",
      trackerValue = 13
    },
    {
      id = "s8768",
      highlights = {
        { coords = { 4635, 5294, 0 }, kind = "tile" },
        { coords = { 4635, 5295, 0 }, kind = "tile" },
        { coords = { 4636, 5295, 0 }, kind = "tile" },
        { coords = { 4636, 5294, 0 }, kind = "tile" },
        { coords = { 4641, 5295, 0 }, kind = "tile" },
        { coords = { 4641, 5294, 0 }, kind = "tile" },
        { coords = { 4642, 5294, 0 }, kind = "tile" },
        { coords = { 4642, 5295, 0 }, kind = "tile" }
      },
      info = { "A Tzhaar number symbol can be higher than 15 that is shown in the picture of this guide on the right.", "Note that the numbering system is base 12, not base 10" },
      text = "Inspect the left scale. Use the picture to find its resulting sum and put that much tokkul on it. Repeat for the right scale.",
      trackerValue = 14
    },
    { id = "s8769", text = "Proceed to the next room.", trackerValue = 15 },
    {
      id = "s8770",
      highlights = {
        { id = 17310, coords = { 4716, 5267, 0 }, kind = "npc", name = "TokTz-Ket-Dill" },
        { coords = { 4679, 5257, 0 }, kind = "tile" },
        { coords = { 4680, 5257, 0 }, kind = "tile" },
        { coords = { 4681, 5257, 0 }, kind = "tile" },
        { coords = { 4694, 5264, 0 }, kind = "tile" },
        { coords = { 4694, 5265, 0 }, kind = "tile" },
        { coords = { 4694, 5266, 0 }, kind = "tile" },
        { coords = { 4704, 5264, 0 }, kind = "tile" },
        { coords = { 4704, 5265, 0 }, kind = "tile" },
        { coords = { 4704, 5266, 0 }, kind = "tile" },
        { coords = { 4721, 5277, 0 }, kind = "tile" },
        { coords = { 4722, 5277, 0 }, kind = "tile" },
        { coords = { 4723, 5277, 0 }, kind = "tile" },
        { coords = { 4714, 5294, 0 }, kind = "tile" },
        { coords = { 4714, 5295, 0 }, kind = "tile" },
        { coords = { 4714, 5296, 0 }, kind = "tile" }
      },
      text = "Go through the room, jumping over chasms and killing the TokTz-Ket-Dill along the way.",
      trackerValue = 16
    },
    { id = "s8771", text = "Proceed to the next room.", trackerValue = 17 },
    { id = "s8772", text = "Kill the monsters in this room.", trackerValue = 18 },
    {
      id = "s8773",
      dialog = { "I'm ready." },
      text = "Proceed to the next room. (Chat 1)",
      trackerValue = 19
    },
    { id = "s8774", text = "Complete all *seven waves* of the Kiln.", trackerValue = 20 },
    {
      id = "s8775",
      dialog = { "Let's see what rock you're forged from, then.", "I need your help.", "I think he should, so the Ga'al can live good lives." },
      highlights = {
        { id = 27914, coords = { 4062, 5093, 0 }, kind = "npc", name = "TokHaar-Hok" }
      },
      text = "Talk to TokHaar-Hok. (Chat 2-5-2)",
      trackerValue = 21
    },
    {
      id = "s8776",
      info = { "Teleporting away and attempting to avoid heading back through the caves will result in the player being forced to return where Ga'al Xox was left at the kiln, then head back through the caves as originally intended." },
      text = "Proceed back through the caves, ignoring monsters along the way.",
      trackerValue = 22
    },
    {
      id = "s8777",
      dialog = { "Even after all we've done, you can't trust the Ga'al?", "Let Ga'al-Xox fight", "I'm only interested in the power of that Kiln." },
      highlights = {
        { id = 17799, coords = { 4668, 5161, 0 }, kind = "npc", name = "TzHaar-Mej-Ak" },
        { id = 27635, coords = { 4672, 5161, 0 }, kind = "npc", name = "TzHaar-Mej-Jeh" }
      },
      text = "Return to the centre of the Main Plaza and talk to one of TzHaar-Mejs. (Chat 1-2-3)",
      trackerValue = 23
    },
    { id = "s8778", text = "Quest complete!", trackerValue = 24 }
  },
  spec = "1.0"
}
