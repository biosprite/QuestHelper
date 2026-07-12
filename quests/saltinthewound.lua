return {
  id = "saltinthewound",
  title = "Salt in the Wound",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Constitution", level = 50, text = "50 Constitution" },
      { skill = "Defence", level = 60, text = "60 Defence" },
      { skill = "Dungeoneering", level = 35, text = "35 Dungeoneering" },
      { skill = "Herblore", level = 47, text = "47 Herblore" },
      { skill = "Summoning", level = 45, text = "45 Summoning" }
    },
    quests = {
      { title = "Kennith's Concerns" },
      { title = "The Slug Menace" },
      { title = "Sea Slug" },
      { title = "Wanted!" },
      { title = "The Lost Tribe" },
      { title = "Goblin Diplomacy" },
      { title = "Priest in Peril" },
      { title = "Recruitment Drive" },
      { title = "Enter the Abyss (miniquest)" },
      { title = "Rune Mysteries" }
    },
    other = {
      { text = "33 quest points" }
    }
  },
  recommended = {
    items = {
      { name = "Access to protection prayers." },
      { name = "Some food for low-levelled players and possibly additional food to heal companions." },
      { name = "Armour and weapon. A long ranged weapon may prove useful." },
      { id = 15707, name = "Ring of kinship" }
    }
  },
  enemies = {
    { name = "Forgotten mage (level 60)" },
    { name = "Forgotten ranger (level 60)" },
    { name = "Brute (level 70)" },
    { name = "Risen knights" },
    { name = "Mages (level 60)" },
    { name = "Rangers (level 60)" },
    { name = "Warriors (level 60)" }
  },
  rewards = {
    other = { "15,000 Herblore XP", "12,500 Summoning XP", "5,000 Dungeoneering XP", "17,500 Constitution XP", "45,000 Defence XP", "+100 bound ammo/runes within Daemonheim" }
  },
  steps = {
    {
      id = "s7283",
      dialog = { "What are you doing here?", "Accept Quest" },
      highlights = {
        { id = 13766, coords = { 3505, 3696, 0 }, kind = "npc", name = "Kennith" }
      },
      text = "Talk to Kennith along the east coast of Daemonheim near the Fremennik ship (Shadow reef). (Chat 1-OK)",
      trackerValue = 0
    },
    {
      id = "s7284",
      highlights = {
        { id = 50000, coords = { 3489, 3702, 0 }, kind = "npc", name = "Kennith (Salt in the Wound)" }
      },
      text = "Go west, and talk to him again twice.",
      trackerValue = 1
    },
    {
      id = "s7285",
      dialog = { "Any option", "Any option", "I'm ready. Let's go!" },
      highlights = {
        { id = 7184, coords = { 3490, 3707, 0 }, kind = "npc", name = "Ezekial Lovecraft" },
        { id = 50000, coords = { 3489, 3704, 0 }, kind = "npc", name = "Eva (Temple Knight)" }
      },
      info = { "If the option doesn't appear, make sure you've talked to everyone" },
      text = "Talk to Ezekial then Eva (Temple Knight) and tell her you're ready to start. (Chat 3)",
      trackerValue = 2
    },
    {
      id = "s7286",
      info = { "This may just happen automatically" },
      text = "Enter the opening formed in the mountain nearby.",
      trackerValue = 3
    },
    { id = "s7287", text = "Head east two rooms", trackerValue = 4 },
    {
      id = "s7288",
      text = "Kill the three enemies in this room, then pick up the blue triangle key on the floor",
      trackerValue = 5
    },
    {
      id = "s7289",
      info = { "Choose any hero" },
      text = "Return to the first room and unlock and enter the blue triangle door south (Chat ~)",
      trackerValue = 6
    },
    {
      id = "s7290",
      info = {
        "Jump south across the first gap",
        "Jump west twice",
        "Jump south",
        "Jump north, back to the same spot",
        "Jump east three times",
        "Jump south twice and the puzzle is completed.",
        "Inspect the Seeker of Truth and return across the gap by getting caught"
      },
      text = "Solve the puzzle",
      trackerValue = 7
    },
    {
      id = "s7291",
      dialog = { "Teleport to Fishing Platform." },
      text = "Kennith will then teleport you to the Fishing Platform. (Chat 1)",
      trackerValue = 8
    },
    { id = "s7292", text = "Once on the platform talk to Kennith.", trackerValue = 9 },
    {
      id = "s7293",
      dialog = { "*Punch him*", "So, you don't feel pain?", "No pain? Prove it." },
      text = "Talk with Bailey. (Chat 3-2-2)",
      trackerValue = 10
    },
    {
      id = "s7294",
      text = "Lure the fishing spot to the east and go back to Kennith, a sea slug will follow you.",
      trackerValue = 11
    },
    {
      id = "s7295",
      text = "Talk to Kennith and he will give you a Seeker gland.",
      trackerValue = 12
    },
    {
      id = "s7296",
      text = "Combine the ingredients to make the anti-mind control serum.",
      trackerValue = 13
    },
    {
      id = "s7297",
      dialog = { "What should we do now?" },
      text = "Talk to Kennith, a little to the west. (Chat 1)",
      trackerValue = 14
    },
    {
      id = "s7298",
      dialog = { "Why can't we come in?", "I'm not a stranger.", "I seek enlightenment in the joining.", "I wish to hear..." },
      text = "Talk to the slug thralls. (Chat 2-2-3-3)",
      trackerValue = 15
    },
    {
      id = "s7299",
      info = { "Controlling your characters: Your party members will follow you automatically. If they are attacked, they will fight to the end unless you move them. To make a party member stay, go to a specific point, or perform an action, simply click on the character and click where you want them to go or on what you want them to interact with.", "If a party member dies, you will have to restart the room you are currently on." },
      text = "Leave one character by the Witchaven villager just north of the entrance and move the other 2 to the metal gate to the north-east and kill the Risen knight.",
      trackerValue = 16
    },
    {
      id = "s7300",
      text = "Use the character you left behind to knock out the Witchaven villager and proceed south with your player.",
      trackerValue = 17
    },
    { id = "s7301", text = "Go into the room with the lever and pull it.", trackerValue = 18 },
    {
      id = "s7302",
      text = "The metal door to the north will now be open. Send a character through.",
      trackerValue = 19
    },
    { id = "s7303", text = "Pull your player's lever again.", trackerValue = 20 },
    {
      id = "s7304",
      text = "Use the character you left near the Witchaven villager to knock out again, allowing your player to run north to the other characters you left by the gate.",
      trackerValue = 21
    },
    {
      id = "s7305",
      text = "Bring the character you left at the entrance to join your player. Use the character in the room to pull the lever to let you all in. Pull the lever again and run south, east, and then north to the exit while killing any risen knights in your path.",
      trackerValue = 22
    },
    {
      id = "s7306",
      text = "Send everyone to the north as far as they can go while avoiding the villager.",
      trackerValue = 23
    },
    {
      id = "s7307",
      text = "Pull the lever and send Kennith and your player into the room to the east. Send Ezekial to the western room and leave Eva in the central chamber.",
      trackerValue = 24
    },
    {
      id = "s7308",
      text = "Leave Kennith in the eastern room and send your player south to pull the lever.",
      trackerValue = 25
    },
    {
      id = "s7309",
      text = "After the lever is pulled send Kennith into the easternmost room to pull the lever.",
      trackerValue = 26
    },
    { id = "s7310", text = "Have your player pull the southern lever again.", trackerValue = 27 },
    { id = "s7311", text = "Send Ezekial all the way south to pull the lever.", trackerValue = 28 },
    {
      id = "s7312",
      text = "Make Kennith pull the lever again and then send him into the southernmost room on his side to pull the lever.",
      trackerValue = 29
    },
    {
      id = "s7313",
      text = "Send your player back to the central chamber with Eva.",
      trackerValue = 30
    },
    {
      id = "s7314",
      text = "Make Ezekial pull his lever again and then send Kennith back to the central chamber.",
      trackerValue = 31
    },
    {
      id = "s7315",
      text = "Make Ezekial pull the lever once more and send him back to the central chamber.",
      trackerValue = 32
    },
    {
      id = "s7316",
      text = "Now that your party is regrouped, go to the next room.",
      trackerValue = 33
    },
    { id = "s7317", text = "Kill all of the Risen Knights.", trackerValue = 34 },
    {
      id = "s7318",
      text = "Send a character to each of the rooms in the four corners.",
      trackerValue = 35
    },
    {
      id = "s7319",
      text = "Pull all four levers in the following order: north-east, south-east, south-west, & then north-west.",
      trackerValue = 36
    },
    {
      id = "s7320",
      text = "Run to the newly opened gates and 'regroup' all of the characters. Proceed to the next room.",
      trackerValue = 37
    },
    {
      id = "s7321",
      dialog = { "Put your arm in." },
      info = { "Be careful not to kill the two knights that spawn side-by-side at the same time, or a bug will occur that forces you to re-enter the dungeon." },
      text = "Use your player to investigate the strange device. Put your arm in. (Chat 1)",
      trackerValue = 38
    },
    {
      id = "s7322",
      info = { "Your player will then investigate the second hole." },
      text = "Kill the first wave of knights with Kennith, Ezekial, and Eva.",
      trackerValue = 39
    },
    {
      id = "s7323",
      info = { "Your player will investigate the third hole." },
      text = "Kill the second wave of knights.",
      trackerValue = 40
    },
    { id = "s7324", text = "Kill the third wave of knights.", trackerValue = 41 },
    { id = "s7325", text = "Enter the tunnel to the north.", trackerValue = 42 },
    {
      id = "s7326",
      text = "Use Kennith to speak to Brother Maledict to the west.",
      trackerValue = 43
    },
    {
      id = "s7327",
      info = { "Place him as close as possible to Mother Mallum while standing on the western ledge." },
      text = "Once the gate is open, knock down the wall in the west room with Ezekial and move Kennith north.",
      trackerValue = 44
    },
    {
      id = "s7328",
      text = "Take control of Ezekial and knock down the wall to the east and proceed north.",
      trackerValue = 45
    },
    {
      id = "s7329",
      text = "Kill the knight and position Ezekial directly opposite Kennith.",
      trackerValue = 46
    },
    { id = "s7330", text = "Take control of Kennith and attack Mother Mallum.", trackerValue = 47 },
    {
      id = "s7331",
      text = "You now have control of Eva. Talk to Mayor Hobbs and knock him out, then attack Mallum.",
      trackerValue = 48
    },
    { id = "s7332", text = "Move Eva north of the statue and topple it.", trackerValue = 49 },
    { id = "s7333", dialog = { "Any option" }, text = "Talk to Lucy. (Chat ~)", trackerValue = 50 },
    { id = "s7334", text = "Leave the Citadel using the cave exit.", trackerValue = 51 },
    { id = "s7335", text = "Quest complete!", trackerValue = 52 }
  },
  spec = "1.0"
}
