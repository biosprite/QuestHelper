return {
  id = "thehuntforsurokminiquest",
  title = "The Hunt for Surok (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Mining", level = 42, text = "42 Mining" },
      { skill = "Prayer", level = 43, text = "43 Prayer" },
    },
    quests = {
      { title = "What Lies Below" },
    },
  },
  itemsRequired = {
    { name = "Combat equipment to fight a strong level 107 ork" },
  },
  recommended = {
    items = {
      { id = 1540, name = "Anti-dragon shield or Anti-fire potion" },
      { name = "Super energy potions" },
      { id = 179, name = "Antipoisons" },
      { name = "One-click teleport (e.g., ectophial or magic tablets)" },
      { name = "Way to restore run energy (e.g., mint cakes or Explorer's ring)" },
      { name = "Salt-water spring spa in Oo'glog or salt-water treatment at Anachronia base camp" },
    },
  },
  enemies = {
    { name = "Bork (level 107)" },
  },
  rewards = {
    other = {
      "5,000 Slayer XP",
      "Ability to slay Bork daily (for 1,500 Slayer XP, Summoning charms, big bones and gems) in the Chaos Tunnels",
      "Ability to wear Dagon'hai robes",
    },
  },
  steps = {
    {
      id = "s11144",
      text = "Talk to Surok Magis outside the Tunnel of Chaos, at the Saradomin statue south of Jolly Boar Inn, south of Fort Forinthry. If he's not there, click dig on the statue, then enter and leave.",
      trackerValue = 0,
    },
    { id = "s11145", text = "After the cutscene, follow him into the tunnel.", trackerValue = 1 },
    {
      id = "s11146",
      text = "Follow him into the portal in the western room (where Dakh'thoulan Aegis is).",
      trackerValue = 2,
    },
    {
      id = "s11147",
      text = "Follow Surok through the Chaos Tunnels portals in the route in the above map.",
      trackerValue = 3,
    },
    {
      id = "s11148",
      text = "Be aware that there are aggressive monsters, dragons, and prayer-draining monsters on the way. It is recommended to bring food and combat equipment.",
      trackerValue = 4,
    },
    {
      id = "s11149",
      text = "You may be randomly teleported by a portal - if so, locate yourself on the map and make your way back to the route.",
      trackerValue = 5,
    },
    { id = "s11150", text = "You need to see three cutscenes along the route.", trackerValue = 6 },
    { id = "s11151", text = "Enter the final portal in the dagannoth room.", trackerValue = 7 },
    { id = "s11152", text = "Defeat Bork.", trackerValue = 8 },
    { id = "s11153", text = "Congratulations, miniquest complete!", trackerValue = 9 },
  },
  spec = "1.0",
}
