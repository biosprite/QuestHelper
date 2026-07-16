return {
  id = "desertslayerdungeonminiquest",
  title = "Desert Slayer Dungeon (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Smoking Kills" },
      { title = "The Restless Ghost" },
      { title = "Icthlarin's Little Helper" },
      { title = "Gertrude's Cat" },
      { title = "Diamond in the Rough" },
      { title = "Stolen Hearts" },
    },
  },
  itemsRequired = {
    {
      name = "Full slayer helmet, slayer helmet, masked earmuffs or face mask. Having a slayer helmet stored on the slayer helmet stand also works.",
    },
    { name = "Leaf-bladed sword, spear or slayer staff with runes for slayer dart spell" },
    { id = 4156, name = "Mirror shield" },
  },
  recommended = {
    items = {
      { name = "43 Prayer" },
      { name = "50 Magic" },
      { id = 179, name = "Antipoison" },
      { id = 131, name = "Restore potion" },
      { id = 20958, name = "Poison purge aura" },
    },
  },
  enemies = {
    { name = "Monstrous cave crawler (level 96)" },
    { name = "Basilisk boss (level 96)" },
    { name = "Mightiest turoth (level 96)" },
    { name = "Kurask overlord (level 96)" },
  },
  rewards = {
    other = {
      "4,000 Slayer XP (1,000 XP from defeating each of the four bosses)",
      "Access to cave crawler, basilisk, turoth and kurask rooms",
    },
  },
  steps = {
    { id = "s11080", text = "Enter the well in Pollnivneach.", trackerValue = 0 },
    {
      id = "s11081",
      text = "In the room with mighty banshees, pass the mystic barrier to the southwest and climb down the stairs. The quest is just about killing 4 bosses in their specific locations. Below is a recommended order.",
      trackerValue = 1,
    },
    { id = "s11082", text = "Mightiest turoth (SW - bottom left barrier)", trackerValue = 2 },
    {
      id = "s11083",
      text = "Use Slayer dart and Protect from Melee prayer. If you stand far away from the Mightiest turoth, it will use Ranged-based attacks on you. Ignore the minions.",
      trackerValue = 3,
    },
    {
      id = "s11084",
      text = "If you choose to use melee, do not forget to bring a leaf-bladed spear or sword.",
      trackerValue = 4,
    },
    { id = "s11085", text = "Kurask overlord (NW - top left barrier)", trackerValue = 5 },
    { id = "s11086", text = "Use same strategies as above.", trackerValue = 6 },
    { id = "s11087", text = "Basilisk boss (SE - bottom right barrier)", trackerValue = 7 },
    { id = "s11088", text = "Use melee and wield the mirror shield.", trackerValue = 8 },
    {
      id = "s11089",
      text = "Use Protect from Magic prayer. Also watch your stats as they will be drained with each attack. Bring a restore potion.",
      trackerValue = 9,
    },
    {
      id = "s11090",
      text = "Take a dose of Super strength potion and Super attack potion, a Combat potion, or Super warmaster's potion to help.",
      trackerValue = 10,
    },
    { id = "s11091", text = "Monstrous cave crawler (NE - top right barrier)", trackerValue = 11 },
    {
      id = "s11092",
      text = "Use melee and Protect from Ranged prayer. The poison from its ranged attack severely reduces the duration of any antipoison potions, including super antipoison. Every second or third hit poisons the player even with potions. An anti-poison totem will not work. The only way to negate the poison is by using a poison purge aura.",
      trackerValue = 12,
    },
    { id = "s11093", text = "Miniquest Complete!", trackerValue = 13 },
  },
  spec = "1.0",
}
