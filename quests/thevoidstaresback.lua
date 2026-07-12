return {
  id = "thevoidstaresback",
  title = "The Void Stares Back",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Attack", level = 78, text = "78 Attack" },
      { skill = "Construction", level = 70, text = "70 Construction" },
      { skill = "Crafting", level = 70, text = "70 Crafting" },
      { skill = "Defence", level = 25, text = "25 Defence" },
      { skill = "Firemaking", level = 71, text = "71 Firemaking" },
      { skill = "Magic", level = 80, text = "80 Magic" },
      { skill = "Smithing", level = 70, text = "70 Smithing" },
      { skill = "Strength", level = 78, text = "78 Strength" },
      { skill = "Summoning", level = 55, text = "55 Summoning" }
    },
    quests = {
      { title = "A Void Dance" },
      { title = "Quiet Before the Swarm" },
      { title = "Imp Catcher" },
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
  itemsRequired = {
    { name = "All items can be obtained during the quest." },
    { id = 1743, name = "Hard leather (obtainable during quest)" },
    { id = 3420, name = "Limestone brick (obtainable during quest)" },
    { id = 1511, name = "Logs (obtainable during quest)" },
    { name = "8 free inventory spaces" }
  },
  recommended = {
    items = {
      { name = "100 Combat" },
      { name = "High level food" },
      {
        name = "Armour and a weapon (for killing the pests) (two different combat style weapons if not using melee, for fighting the torcher pest)"
      },
      { id = 143, name = "Prayer potions" }
    }
  },
  enemies = {
    { name = "Torcher (level 70)" },
    { name = "Brawler (level 70)" },
    { name = "Defiler (level 49)" },
    { name = "Shifter (level 70)" },
    { name = "Spinner (level 70)" },
    { name = "2 Elite defilers (level 91) - suggested not to kill them, but evade them" },
    { name = "Pest Queen (level 599)" }
  },
  rewards = {
    other = { "2x Books of Equilibrium", "20,000 XP in Construction, Crafting, Firemaking, Magic, Smithing and Summoning", "Elite Void Knight torso", "Ability to upgrade Void Knight armour", "Korasi's sword" }
  },
  steps = {
    {
      id = "s9934",
      text = "Items needed: 3 free inventory spaces then talk to Korasi in Falador (lodestone: Falador) Park. (Chat OK)",
      trackerValue = 0
    },
    {
      id = "s9935",
      text = "Items needed: 5 free inventory spaces, limestone brick, hard leather, and bugged black armour and Items recommended: Food, armour, and a melee weapon then go to the Black Knights' Fortress north-west of the Edgeville (lodestone: Edgeville) Monastery (with 5 free inventory spaces).",
      trackerValue = 1
    },
    {
      id = "s9936",
      text = "Equip the Black armour and enter. Commander Colby will yell at you and teleport you.",
      trackerValue = 2
    },
    { id = "s9937", text = "Of note:", trackerValue = 3 },
    {
      id = "s9938",
      text = "Once you finally get to the storage room, your helmet will be taken.",
      trackerValue = 4
    },
    {
      id = "s9939",
      text = "If you leave the room at any point (including disconnect), or once your helmet is taken, you will no longer be able to use the Black Knights' Fortress to return to the storage area.",
      trackerValue = 5
    },
    {
      id = "s9940",
      text = "Instead, enter Via the Black Knights' Base inside the Taverley (lodestone: Taverley) Dungeon. Inside the Black Knights' Base enter the door south from the conquest map table. (found in the middle of the floor)",
      trackerValue = 6
    },
    { id = "s9941", text = "Room 1: Talk to Captain Gilroy.", trackerValue = 7 },
    { id = "s9942", text = "Attempt to take an item from any crate.", trackerValue = 8 },
    { id = "s9943", text = "Speak to Gilroy. (Chat 3)", trackerValue = 9 },
    {
      id = "s9944",
      text = "Give him the blocks in the indicated order. (Chat 3-1-5-2-4).",
      trackerValue = 10
    },
    {
      id = "s9945",
      text = "Balance the scale on the wall to the south, arrange the weights to make 15 on each side. (Top: 3-5-3-4 and Bottom: 2-2-5-6)",
      trackerValue = 11
    },
    { id = "s9946", text = "Proceed to the next room.", trackerValue = 12 },
    {
      id = "s9947",
      text = "Room 2: Kill the enemies in the room and pick up the security blocks that are dropped.",
      trackerValue = 13
    },
    { id = "s9948", text = "Talk to Gilroy. (Chat 2)", trackerValue = 14 },
    {
      id = "s9949",
      text = "Exit the room and head to the jail, northeast of the storage room, and search the crate for a piece of hard leather.",
      trackerValue = 15
    },
    {
      id = "s9950",
      text = "Search a crate in the kitchen for some logs, just north of the jail.",
      trackerValue = 16
    },
    {
      id = "s9951",
      text = "Head to the tiny forge on the west side of the room (icon on minimap).",
      trackerValue = 17
    },
    {
      id = "s9952",
      text = "Search the crate in the south-west corner of the forge room for a limestone brick.",
      trackerValue = 18
    },
    { id = "s9953", text = "Return to the forge and repair it.", trackerValue = 19 },
    { id = "s9954", text = "Use the logs on the forge to fuel it.", trackerValue = 20 },
    { id = "s9955", text = "Light the forge.", trackerValue = 21 },
    { id = "s9956", text = "Use the broken block on the forge to repair it.", trackerValue = 22 },
    {
      id = "s9957",
      text = "Go back into the room with Gilroy and place the blocks in the western wall.",
      trackerValue = 23
    },
    { id = "s9958", text = "Proceed to the next room.", trackerValue = 24 },
    {
      id = "s9959",
      text = "Room 3: Click on the control panel on the western wall. (Chat 2)",
      trackerValue = 25
    },
    { id = "s9960", text = "Open the panel.", trackerValue = 26 },
    {
      id = "s9961",
      text = "Drag the tiles into the panels so that a horizontal line is going across all three panels, while filling the empty spaces. Press confirm once completed.",
      trackerValue = 27
    },
    { id = "s9962", text = "Proceed to the next room.", trackerValue = 28 },
    {
      id = "s9963",
      text = "Reveal yourself and explain the danger to Lord Daquarius. Accept the allegiance. (Chat 1-3-1)",
      trackerValue = 29
    },
    { id = "s9964", text = "Talk to Korasi.", trackerValue = 30 },
    { id = "s9965", text = "Talk to Commodore Tyr. (Chat 1)", trackerValue = 31 },
    {
      id = "s9966",
      text = "At this point you can equip your own armour again instead of the Black Knight armour",
      trackerValue = 32
    },
    { id = "s9967", text = "Enter the portal and watch the cutscene. (Chat 1)", trackerValue = 33 },
    {
      id = "s9968",
      text = "A game of modified conquest must be played and won: Spinners are very powerful but do not heal like in Pest Control, Ravagers have the movement range of Scouts and the damage rate of a Knight, Shifters are less of a threat than other units and can be tanked if need be, Torchers are similar to Mages, Defilers are similar to Archers, Splatters will explode and deal 100 life points of damage to any adjacent unit that is within 1 square, Win the game and proceed to the next room. GOOD LUCK!",
      trackerValue = 34
    },
    { id = "s9969", text = "Sacrifice either Korasi or Jessika.", trackerValue = 35 },
    {
      id = "s9970",
      text = "Speak to Valluta before stocking for the fight or Sir Tiffy won't teleport you back.",
      trackerValue = 36
    },
    {
      id = "s9971",
      text = "( READ AHEAD! ) Make all necessary preparations to fight the Pest Queen. Korasi's sword will be the primary weapon during the fight and its Special attacks will be used a lot. It may be helpful to use manual attack abilities rather than Revolution or you can use necromancy to trivialise the encounter. Summon conjures prior to equipping Korasi's sword, and keep your necromancy offhand equipped. Ghost will provide full sustain without food, and skeleton will do the majority of the damage now go kill the Pest Queen... After you read these next couple steps",
      trackerValue = 37
    },
    {
      id = "s9972",
      text = "The Weapon Special attack is located under Constitution abilities.",
      trackerValue = 38
    },
    {
      id = "s9973",
      text = "If you die, talk to Sir Tiffy in Falador (lodestone: Falador) park and he will teleport you back to the portal. You will lose the weapon if you die. Reclaim this from Jessika/Korasi before you attack the Pest Queen again. (Chat 3)",
      trackerValue = 39
    },
    {
      id = "s9974",
      text = "Build your adrenaline up more than 60% then use the special attack \"Disrupt\" to stun the Pest Queen when she raises her head and starts shaking for several seconds.",
      trackerValue = 40
    },
    {
      id = "s9975",
      text = "Hurt but don't kill the spawning Elite defilers to defend Void Knight archers. They need to be focussed on you so more don't respawn and so they don't hurt your archers.",
      trackerValue = 41
    },
    {
      id = "s9976",
      text = "Talk to Korasi or Jessika. Decide who to let deal with Wizard Grayzag. (Chat ~)",
      trackerValue = 42
    },
    { id = "s9977", text = "Talk to Commodore Tyr.", trackerValue = 43 },
    { id = "s9978", text = "Quest complete!", trackerValue = 44 }
  },
  spec = "1.0"
}
