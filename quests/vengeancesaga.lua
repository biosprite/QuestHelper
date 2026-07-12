return {
  id = "vengeancesaga",
  title = "Vengeance (saga)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Dungeoneering", level = 23, text = "23 Dungeoneering" }
    },
    other = {
      { text = "Find and free Skaldrun from the frozen floors in Daemonheim" }
    }
  },
  itemsRequired = {
    { id = 15707, name = "Ring of kinship" }
  },
  recommended = {
    items = {
      { name = "55 Agility" },
      { name = "55 Thieving" }
    }
  },
  enemies = {
    { name = "4 Forgotten Warriors ( Level 105 )" },
    { name = "Lotheria Seldorina ( Level 105 )" },
    { name = "Ican Haz ( Level 105 )" },
    { name = "Lola Wut ( Level 105 )" },
    { name = "Kay Thanxby ( Level 112 )" }
  },
  rewards = { other = { "You receive two new books.", "Abridged", "Unabridged" } },
  steps = {
    {
      id = "s11438",
      dialog = { "Yes", "Yes, tell me a story." },
      info = { "If you haven't already, find a collection of swords while raiding the 12-17 abandoned floors of Daemonheim, and recover memory of them.", "You need to bank everything, including the ring of kinship." },
      text = "Talk to Skaldrun and ask him to tell you a story. (Chat 1-1) Pick the second saga and press 'Play Saga'",
      trackerValue = 0
    },
    {
      id = "s11439",
      info = { "After this point, you have to pick either the step(3){Noble} or step(25){Ruthless} path", "Click on one of the above to jump to it" },
      text = "Head south through the door and kill all 4 Forgotten warriors.",
      trackerValue = 1
    },
    {
      id = "s11440",
      dialog = { "Give Orin the fish, he needs it more than you do." },
      text = "Noble path: As Vengeance (a forgotten warrior) head back to the starting room and talk to Orin. (Chat 2)",
      trackerValue = 2
    },
    {
      id = "s11441",
      text = "Continue south, unlock and open the silver crescent door with the newly acquired key.",
      trackerValue = 3
    },
    { id = "s11442", text = "Kill Lotheria Seldorina.", trackerValue = 4 },
    { id = "s11443", text = "Pick up the food and Lotheria's ring of kinship.", trackerValue = 5 },
    {
      id = "s11444",
      text = "Solve the puzzle by flipping all the tiles to one colour. Right click the tiles to force change them individually at the cost of life points.",
      trackerValue = 6
    },
    { id = "s11445", text = "Open the east door.", trackerValue = 7 },
    {
      id = "s11446",
      info = { "You can kill the spiders for extra food" },
      text = "Continue east through the door.",
      trackerValue = 8
    },
    { id = "s11447", text = "Kill Ican Haz and do not pull the lever.", trackerValue = 9 },
    {
      id = "s11448",
      text = "Pick up the food, Icans ring of kinship and the blue triangle key.",
      trackerValue = 10
    },
    {
      id = "s11449",
      text = "Head back west, unlock the Blue triangle door and enter through it.",
      trackerValue = 11
    },
    {
      id = "s11450",
      text = "Kill the hellhounds for antipoison elixir and drink it, this will only temporarily stop the poison.",
      trackerValue = 12
    },
    {
      id = "s11451",
      dialog = { "Let her die. She's earned her rest." },
      info = { "If Argax is missing, then you don't have all the skill requirements met" },
      text = "Continue north, kill the dungeon spider and talk to Argax. (Chat 1)",
      trackerValue = 13
    },
    {
      id = "s11452",
      text = "Continue east and then south to reach a lever room.",
      trackerValue = 14
    },
    {
      id = "s11453",
      info = { "Optional: Kill the hellhound for more antipoison elixir or the dungeon spider for food." },
      text = "Pull all five levers within the time limit and continue east then north.",
      trackerValue = 15
    },
    {
      id = "s11454",
      dialog = { "Let Korel go, he's learned his lesson." },
      text = "Talk to Korel. (Chat 2)",
      trackerValue = 16
    },
    {
      id = "s11455",
      text = "Continue north and kill Lola Wut, pick up the crimson rectangle key, food and Lola's ring of kinship.",
      trackerValue = 17
    },
    { id = "s11456", text = "Continue through the west door.", trackerValue = 18 },
    {
      id = "s11457",
      text = "Investigate Shianna's body then continue north and east.",
      trackerValue = 19
    },
    {
      id = "s11458",
      dialog = { "Lie to him. Give him comfort at the end." },
      text = "Talk to Peleas. (Chat 1)",
      trackerValue = 20
    },
    {
      id = "s11459",
      text = "Head west, unlock and enter through the Crimson rectangle door and then continue once more west.",
      trackerValue = 21
    },
    {
      id = "s11460",
      dialog = { "Confront Kay's lies, show her the corpses." },
      text = "Attack and then show Kay Thanxby the corpses. (Chat 1)",
      trackerValue = 22
    },
    { id = "s11461", text = "Saga completed!", trackerValue = 23 },
    {
      id = "s11462",
      dialog = { "Keep the fish, you need your strength." },
      text = "Ruthless path: As Vengeance (a forgotten warrior) head back to the starting room and talk to Orin. (Chat 1)",
      trackerValue = 24
    },
    {
      id = "s11463",
      text = "Continue south, unlock and open the silver crescent door with the newly acquired key.",
      trackerValue = 25
    },
    {
      id = "s11464",
      text = "Head inside and kill Lotheria Seldorina sneaking behind pillars.",
      trackerValue = 26
    },
    { id = "s11465", text = "Pick up the food and Lotheria's ring of kinship.", trackerValue = 27 },
    {
      id = "s11466",
      text = "Solve the puzzle by flipping all the tiles to one colour.",
      trackerValue = 28
    },
    {
      id = "s11467",
      info = { "Optional: Kill both dungeon spiders for extra food." },
      text = "Enter the east door.",
      trackerValue = 29
    },
    { id = "s11468", text = "Continue east through the door.", trackerValue = 30 },
    {
      id = "s11469",
      text = "Pull the lever, this summons a horde of skeletons to kill Ican Haz.",
      trackerValue = 31
    },
    {
      id = "s11470",
      text = "Pick up the food, Icans ring of kinship and the Blue triangle key.",
      trackerValue = 32
    },
    {
      id = "s11471",
      text = "Head back west, unlock the Blue triangle door and enter through it.",
      trackerValue = 33
    },
    {
      id = "s11472",
      text = "Kill the hellhounds for antipoison exlir and drink it, this is only temporarily stop the poison.",
      trackerValue = 34
    },
    {
      id = "s11473",
      dialog = { "Keep her awake. She has to fight for life." },
      text = "Continue north, kill the dungeon spider and talk to Argax. (Chat 2)",
      trackerValue = 35
    },
    {
      id = "s11474",
      text = "Continue east and then south to reach a lever room.",
      trackerValue = 36
    },
    {
      id = "s11475",
      info = { "Optional: Kill the hellhound for more antipoison exlir or the dungeon spider for food." },
      text = "Pull all five levers within the time limit and continue east then north.",
      trackerValue = 37
    },
    {
      id = "s11476",
      dialog = { "Kill Korel, prevent him from harming again." },
      text = "Talk to Korel. (Chat 1)",
      trackerValue = 38
    },
    {
      id = "s11477",
      text = "Continue north and search the table in the south-east corner.",
      trackerValue = 39
    },
    {
      id = "s11478",
      text = "Head west and use the poison on the fishing spot, then continue north and east to gain visibility of all four rooms. Return to the starting room and wait for Lola to do a full rotation and eat the poisoned fish. This will damage her for 1999 lifepoints and head back to the room to kill Lola Wut for 1 lifepoint. Pick up the crimson rectangle key, food and Lola's ring of kinship.",
      trackerValue = 40
    },
    {
      id = "s11479",
      text = "Investigate Shianna's body in the south-western part of the room then continue north and east.",
      trackerValue = 41
    },
    {
      id = "s11480",
      dialog = { "Tell him the truth. He must understand their brutality." },
      text = "Talk to Peleas. (Chat 2)",
      trackerValue = 42
    },
    {
      id = "s11481",
      text = "Head west, unlock and enter through the Crimson rectangle door and then continue once more west.",
      trackerValue = 43
    },
    {
      id = "s11482",
      dialog = { "Make her suffer." },
      text = "Kill Kay Thanxby. (Chat 4)",
      trackerValue = 44
    },
    { id = "s11483", text = "Saga completed!", trackerValue = 45 }
  },
  spec = "1.0"
}
