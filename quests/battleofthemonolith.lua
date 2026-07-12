return {
  id = "battleofthemonolith",
  title = "Battle of the Monolith",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Archaeology", level = 5, text = "5 Archaeology" }
    },
    quests = {
      { title = "Azzanadra's Quest" },
      { title = "The Vault of Shadows" },
      { title = "Raksha, the Shadow Colossus" },
      { title = "Desperate Creatures" },
      { title = "Desperate Measures" },
      { title = "Desperate Times" },
      { title = "The Needle Skips" },
      { title = "You Are It" }
    },
    other = {
      { text = "Ability to see the Shadow Realm inside Kharid-et" },
      { text = "Complete the base camp tutorial on Anachronia" }
    }
  },
  recommended = {
    items = {
      { id = 49429, name = "Archaeology journal (For easy teleport to the start & replays of the quest)" },
      {
        name = "TokKul-Zo (For quick teleport to the TzHaar City during the third battle of the quest)"
      },
      { name = "Combat gear and food" }
    }
  },
  enemies = {
    {
      name = "The player is never required to engage in combat in order to complete this quest, as long as allies are placed correctly."
    },
    { name = "First battle:" },
    { name = "Temple Knights (scales with your combat level)" },
    { name = "Abyssal Prowlers (scales with your combat level)" },
    { name = "Second and third battles:" },
    { name = "Shadow Cacklers (level 107 and 14,000 health)" },
    { name = "Elite Shadow Cacklers (level 111 and 24,000 health)" },
    { name = "Fourth battle:" },
    { name = "TokHaar-Kets (level 119)" },
    { name = "TokHaar-Mejs (level 119)" },
    { name = "TokHaar-Xils (level 119)" },
    { name = "TokHaar-Yt-MejKots (level 112)" }
  },
  rewards = { other = { "The Shard of Erebus" } },
  steps = {
    {
      id = "s485",
      dialog = { "Accept Quest" },
      info = { "Each of the battles can last around 10 minutes.", "Position your allies in the positions indicated for each battle, then start the battles.", "It is recommended to train skills at the bank chest during the battles to make good use of time." },
      text = "Talk to Ali the Wise or Wizard Trindy found north west of the mysterious monolith (Archaeology Guild). (Chat OK)",
      trackerValue = 0
    },
    {
      id = "s486",
      highlights = {
        { coords = { 3336, 3358, 0 }, kind = "tile" },
        { coords = { 3335, 3358, 0 }, kind = "tile" },
        { coords = { 3335, 3359, 0 }, kind = "tile" },
        { coords = { 3336, 3359, 0 }, kind = "tile" },
        { coords = { 3337, 3359, 0 }, kind = "tile" },
        { coords = { 3337, 3358, 0 }, kind = "tile" },
        { coords = { 3337, 3357, 0 }, kind = "tile" },
        { coords = { 3336, 3357, 0 }, kind = "tile" },
        { coords = { 3334, 3357, 0 }, kind = "tile" },
        { coords = { 3335, 3357, 0 }, kind = "tile" },
        { coords = { 3335, 3356, 0 }, kind = "tile" },
        { coords = { 3334, 3356, 0 }, kind = "tile" },
        { coords = { 3334, 3358, 0 }, kind = "tile" },
        { coords = { 3334, 3359, 0 }, kind = "tile" },
        { coords = { 3336, 3356, 0 }, kind = "tile" },
        { coords = { 3337, 3356, 0 }, kind = "tile" }
      },
      text = "Move Thaerisk Cemphier, Commander Zilyana, and Helwyr south-west of the barricade.",
      trackerValue = 1
    },
    { id = "s487", text = "Press the start button to begin the battle.", trackerValue = 2 },
    {
      id = "s488",
      highlights = {
        { id = 27916, coords = { 3345, 3398, 0 }, kind = "npc", name = "Ali the Wise" }
      },
      text = "Talk to Ali the Wise.",
      trackerValue = 3
    },
    {
      id = "s489",
      highlights = {
        { id = 31521, coords = { 3362, 3369, 0 }, kind = "npc", name = "Helwyr" },
        { id = 29319, coords = { 3372, 3380, 0 }, kind = "npc", name = "Nex" },
        { coords = { 3333, 3356, 0 }, kind = "tile" },
        { coords = { 3334, 3356, 0 }, kind = "tile" },
        { coords = { 3334, 3357, 0 }, kind = "tile" },
        { coords = { 3333, 3357, 0 }, kind = "tile" },
        { coords = { 3334, 3355, 0 }, kind = "tile" },
        { coords = { 3335, 3355, 0 }, kind = "tile" },
        { coords = { 3335, 3356, 0 }, kind = "tile" },
        { coords = { 3335, 3357, 0 }, kind = "tile" },
        { coords = { 3333, 3355, 0 }, kind = "tile" }
      },
      text = "Move Helwyr and Nex just inside the southern barricade.",
      trackerValue = 4
    },
    {
      id = "s490",
      highlights = {
        { id = 29751, coords = { 3345, 3390, 0 }, kind = "npc", name = "Commander Zilyana" },
        { id = 28101, coords = { 3358, 3396, 0 }, kind = "npc", name = "Thaerisk Cemphier" },
        { coords = { 3328, 3399, 0 }, kind = "tile" },
        { coords = { 3328, 3398, 0 }, kind = "tile" },
        { coords = { 3328, 3397, 0 }, kind = "tile" },
        { coords = { 3329, 3397, 0 }, kind = "tile" },
        { coords = { 3329, 3398, 0 }, kind = "tile" },
        { coords = { 3329, 3399, 0 }, kind = "tile" },
        { coords = { 3330, 3399, 0 }, kind = "tile" },
        { coords = { 3330, 3398, 0 }, kind = "tile" },
        { coords = { 3330, 3397, 0 }, kind = "tile" }
      },
      text = "Move Zilyana and Thaerisk just inside the northern barricade.",
      trackerValue = 5
    },
    { id = "s491", text = "Start the battle.", trackerValue = 6 },
    {
      id = "s492",
      dialog = { "The TokHaar?" },
      highlights = {
        { id = 27916, coords = { 3345, 3398, 0 }, kind = "npc", name = "Ali the Wise" }
      },
      text = "Talk to Wizard Trindy or Ali the Wise. (Chat 3)",
      trackerValue = 7
    },
    {
      id = "s493",
      dialog = { "The Battle of the Monolith." },
      highlights = {
        { coords = { 4741, 5175, 0 }, kind = "tile" },
        { coords = { 4742, 5175, 0 }, kind = "tile" },
        { coords = { 4743, 5175, 0 }, kind = "tile" },
        { coords = { 4744, 5175, 0 }, kind = "tile" }
      },
      info = { "BLP" },
      text = "Head to the Fight Kiln and enter it. (Chat 1)",
      trackerValue = 8
    },
    {
      id = "s494",
      dialog = { "Begin the third battle." },
      highlights = {
        { id = 27916, coords = { 3345, 3398, 0 }, kind = "npc", name = "Ali the Wise" }
      },
      text = "Return to the Archaeology Guild and talk to Ali the Wise again. (Chat 1)",
      trackerValue = 9
    },
    {
      id = "s495",
      highlights = {
        { id = 31521, coords = { 3291, 3376, 0 }, kind = "npc", name = "Helwyr" },
        { id = 29751, coords = { 3299, 3342, 0 }, kind = "npc", name = "Commander Zilyana" },
        { coords = { 3265, 3362, 0 }, kind = "tile" },
        { coords = { 3266, 3362, 0 }, kind = "tile" },
        { coords = { 3266, 3363, 0 }, kind = "tile" },
        { coords = { 3265, 3363, 0 }, kind = "tile" }
      },
      text = "Move Helwyr and Commander Zilyana just outside the northern barricade of the Gower farm.",
      trackerValue = 10
    },
    {
      id = "s496",
      highlights = {
        { id = 28101, coords = { 3301, 3337, 0 }, kind = "npc", name = "Thaerisk Cemphier" },
        { id = 29319, coords = { 3296, 3332, 0 }, kind = "npc", name = "Nex" },
        { coords = { 3265, 3344, 0 }, kind = "tile" },
        { coords = { 3266, 3344, 0 }, kind = "tile" },
        { coords = { 3266, 3343, 0 }, kind = "tile" },
        { coords = { 3265, 3343, 0 }, kind = "tile" }
      },
      text = "Move Thaerisk and Nex just outside the southern barricade of the Gower Farm.",
      trackerValue = 11
    },
    {
      id = "s497",
      highlights = {
        { id = 27887, coords = { 3289, 3416, 0 }, kind = "npc", name = "TokHaar-Xil" },
        { id = 27888, coords = { 3298, 3428, 0 }, kind = "npc", name = "TokHaar-Mej" },
        { id = 27914, coords = { 3286, 3448, 0 }, kind = "npc", name = "TokHaar-Hok" },
        { coords = { 3274, 3428, 0 }, kind = "tile" },
        { coords = { 3274, 3429, 0 }, kind = "tile" },
        { coords = { 3275, 3429, 0 }, kind = "tile" },
        { coords = { 3275, 3428, 0 }, kind = "tile" }
      },
      text = "Move the 3 TokHaar just outside the Varrock (lodestone: Varrock) east gate.",
      trackerValue = 12
    },
    { id = "s20174", text = "Start the battle.", trackerValue = 13 },
    {
      id = "s20175",
      highlights = {
        { id = 27916, coords = { 3345, 3398, 0 }, kind = "npc", name = "Ali the Wise" }
      },
      text = "Talk to Ali the Wise.",
      trackerValue = 14
    },
    {
      id = "s20176",
      highlights = {
        { id = 31521, coords = { 3301, 3354, 0 }, kind = "npc", name = "Helwyr" },
        { coords = { 3332, 3354, 0 }, kind = "tile" },
        { coords = { 3331, 3354, 0 }, kind = "tile" },
        { coords = { 3331, 3353, 0 }, kind = "tile" },
        { coords = { 3332, 3353, 0 }, kind = "tile" },
        { coords = { 3333, 3353, 0 }, kind = "tile" },
        { coords = { 3333, 3354, 0 }, kind = "tile" },
        { coords = { 3333, 3352, 0 }, kind = "tile" },
        { coords = { 3332, 3352, 0 }, kind = "tile" },
        { coords = { 3331, 3352, 0 }, kind = "tile" }
      },
      info = { "Helwyr is located west of the south barriers." },
      text = "Move Helwyr to the southern barricade.",
      trackerValue = 15
    },
    {
      id = "s20177",
      highlights = {
        { id = 29319, coords = { 3299, 3368, 0 }, kind = "npc", name = "Nex" },
        { id = 28101, coords = { 3329, 3432, 0 }, kind = "npc", name = "Thaerisk Cemphier" },
        { coords = { 3281, 3429, 0 }, kind = "tile" },
        { coords = { 3281, 3428, 0 }, kind = "tile" },
        { coords = { 3282, 3428, 0 }, kind = "tile" },
        { coords = { 3284, 3428, 0 }, kind = "tile" },
        { coords = { 3283, 3428, 0 }, kind = "tile" },
        { coords = { 3285, 3428, 0 }, kind = "tile" },
        { coords = { 3285, 3429, 0 }, kind = "tile" },
        { coords = { 3284, 3429, 0 }, kind = "tile" },
        { coords = { 3283, 3429, 0 }, kind = "tile" },
        { coords = { 3282, 3429, 0 }, kind = "tile" },
        { coords = { 3281, 3430, 0 }, kind = "tile" },
        { coords = { 3282, 3430, 0 }, kind = "tile" },
        { coords = { 3283, 3430, 0 }, kind = "tile" },
        { coords = { 3284, 3430, 0 }, kind = "tile" },
        { coords = { 3285, 3430, 0 }, kind = "tile" }
      },
      info = { "Nex is located south-east of Varrock (lodestone: Varrock)." },
      text = "Move Thaerisk and Nex to the crossroads outside Varrock (lodestone: Varrock)'s east gate. (Sometimes an enemy can slip the crossroads defence and start attacking the north-western barricade.)",
      trackerValue = 16
    },
    {
      id = "s20178",
      highlights = {
        { id = 29751, coords = { 3323, 3402, 0 }, kind = "npc", name = "Commander Zilyana" },
        { coords = { 3342, 3392, 0 }, kind = "tile" },
        { coords = { 3343, 3392, 0 }, kind = "tile" },
        { coords = { 3343, 3391, 0 }, kind = "tile" },
        { coords = { 3342, 3391, 0 }, kind = "tile" }
      },
      text = "Move Commander Zilyana to the northern barricade.",
      trackerValue = 17
    },
    { id = "s20179", text = "Start the final battle.", trackerValue = 18 },
    {
      id = "s20180",
      dialog = { "Leave.", "Yes!" },
      highlights = {
        { id = 27916, coords = { 3347, 3376, 0 }, kind = "npc", name = "Ali the Wise" }
      },
      text = "Talk to Ali the Wise for a cutscene. (Chat 3-1)",
      trackerValue = 19
    },
    { id = "s20181", text = "Quest Complete!", trackerValue = 20 }
  },
  spec = "1.0"
}
