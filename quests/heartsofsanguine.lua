return {
  id = "heartsofsanguine",
  title = "Hearts of Sanguine",
  members = false,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Visions of Havenhythe" },
    },
  },
  itemsRequired = {
    { id = 995, name = "A few coins" },
    { id = 436, name = "10 copper ore (obtainable during quest)" },
    { id = 438, name = "10 tin ore (obtainable during quest)" },
    { id = 60512, name = "Wendlewick ale (obtainable during quest)" },
  },
  recommended = {
    items = {
      { name = "Melee Armor" },
    },
  },
  enemies = {
    {
      name = "You will need to complete a story-based boss encounter, using tools provided during the quest.",
    },
    { name = "2 Hedgehogs" },
  },
  rewards = {
    other = {
      "Herblore XP lamp (250 Herblore XP)",
      "Smithing XP lamp (250 Smithing XP)",
      "Elegant parasol",
      "Access to Havensilver smithing",
      "Ability to mix antisanguine potions (members)",
      "Access to Siverquill, the Dreadhog (members)",
    },
  },
  steps = {
    {
      id = "s24438",
      dialog = { "Talk about 'Hearts of Sanguine'", "Accept Quest" },
      highlights = {
        { id = 20510, coords = { 3481, 1573, 0 }, kind = "npc", name = "Adam" },
      },
      text = "Talk to Adam in his house in Wendlewick(lodestone: Wendlewick), north of the centre well (Water Source). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s24439",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      highlights = {
        { id = 32558, coords = { 3574, 1640, 0 }, kind = "npc", name = "Raz" },
      },
      text = "Go north-east towards the Highweald Forest and talk to Raz in his cabin near the end of the river. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s24440",
      highlights = {
        {
          id = 50000,
          coords = { 3571, 1675, 0 },
          kind = "npc",
          name = "Dead bear (Hearts of Sanguine)",
        },
      },
      info = { "The bear is in-between the two agility shortcuts (Agility Shortcut) across the river" },
      text = "Go up the east side of the river, inspect the dead bear.",
      trackerValue = 2,
    },
    {
      id = "s24441",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      text = "After the cutscene, Return and talk to Raz (Chat 1).",
      trackerValue = 3,
    },
    {
      id = "s24442",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      highlights = {
        { id = 32524, coords = { 3498, 1498, 0 }, kind = "npc", name = "Bartender Gefen" },
      },
      info = { "You can buy a Wendlewick ale while you're here." },
      text = "Go back to Wendlewick(lodestone: Wendlewick) and talk to Bartender Gefen in the Burnt Lobster Tavern (Pub / Bar) to the south. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s24443",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      highlights = {
        { id = 50000, coords = { 3495, 1505, 0 }, kind = "npc", name = "Matthew (Wendlewick)" },
      },
      info = { "He is sitting at the north-western table in the tavern." },
      text = "Talk to Matthew. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s24444",
      dialog = { "Yes." },
      text = "Give Matthew a Wendlewick ale. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s24445",
      highlights = {
        { id = 32548, coords = { 3491, 1507, 0 }, kind = "npc", name = "Miriam" },
      },
      info = { "She is the musician (Resting Spot) outside of the tavern." },
      text = "Talk to Miriam.",
      trackerValue = 7,
    },
    {
      id = "s24446",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      highlights = {
        { id = 32578, coords = { 3489, 1502, 0 }, kind = "npc", name = "Jacob" },
      },
      info = { "He is sitting at a table just south-west of Miriam" },
      text = "Talk to Jacob. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s24447",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      highlights = {
        { id = 32524, coords = { 3498, 1498, 0 }, kind = "npc", name = "Bartender Gefen" },
      },
      text = "Talk to Bartender Gefen. (Chat 1)",
      trackerValue = 9,
    },
    {
      id = "s24448",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      highlights = {
        { id = 20510, coords = { 3481, 1573, 0 }, kind = "npc", name = "Adam" },
      },
      text = "Talk to Adam. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s24449",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      highlights = {
        { id = 32529, coords = { 3610, 1438, 0 }, kind = "npc", name = "Farmer Rachel" },
      },
      info = { "Not to be confused with the Marigold Farm" },
      text = "Go south-east to the Eastfold Farm and talk to Farmer Rachel. (Chat 1)",
      trackerValue = 11,
    },
    {
      id = "s24450",
      highlights = {
        { coords = { 3614, 1453, 0 }, kind = "tile" },
      },
      text = "Investigate the bloodsplatter to the north at the broken fence.",
      trackerValue = 12,
    },
    {
      id = "s24451",
      highlights = {
        { coords = { 3638, 1476, 0 }, kind = "tile" },
      },
      text = "Follow the bloodsplatters north-east and enter the cave entrance (Dungeon Entrance).",
      trackerValue = 13,
    },
    {
      id = "s24452",
      dialog = { "What are we dealing with? (Continue Quest)", "What do I need to do? (Continue Quest)" },
      text = "After the cutscene, Speak to Anya. (Chat 4-2)",
      trackerValue = 14,
    },
    {
      id = "s24453",
      dialog = { "Talk about 'Hearts of Sanguine'", "(Continue Quest)" },
      info = { "If you log out or dismiss Anya, you can ask her to follow you again from the cave." },
      text = "Go to the Wendlewick Lighthouse(lodestone: Wendlewick) and talk to Esther upstairs. (Chat 1-2)",
      trackerValue = 15,
    },
    {
      id = "s24454",
      text = "Go south of the Lighthouse towards the top of the hill and pick a Wendlewick poppy.",
      trackerValue = 16,
    },
    {
      id = "s24455",
      text = "Go east of the Shrine of Inanna and pick up the Wolf's tongue mushrooms near the fairy ring.",
      trackerValue = 17,
    },
    {
      id = "s24456",
      info = { "Pick up the hedgehog spines." },
      text = "Kill a hedgehog west of the Shrine, in the Jackalope hunter area (Hunter Training) and pick up the hedgehog spines it drops.",
      trackerValue = 18,
    },
    {
      id = "s24457",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      text = "Return to Esther. (Chat 1)",
      trackerValue = 19,
    },
    { id = "s24458", text = "Take a vial from the vial cabinet north.", trackerValue = 20 },
    {
      id = "s24459",
      dialog = { "Yes" },
      info = { "If at any point you have a black ruined potion, try again from step(21){step 21}." },
      text = "Fill it with oil from the vat of oil *south-west*. (Chat 1)",
      trackerValue = 21,
    },
    {
      id = "s24460",
      dialog = { "Yes." },
      info = { "If at any point you have a black ruined potion, try again from step(21){step 21}." },
      text = "Sterilise the vial of oil at the fireplace north-east. (Chat 1)",
      trackerValue = 22,
    },
    {
      id = "s24461",
      text = "Take hedgehog spines from the bucket of hedgehog spines east and grind them.",
      trackerValue = 23,
    },
    {
      id = "s24462",
      info = { "If at any point you have a black ruined potion, try again from step(21){step 21}." },
      text = "Mix the vial of oil (s) with the crushed hedgehog spines.",
      trackerValue = 24,
    },
    {
      id = "s24463",
      text = "Take a Wendlewick poppy from the sack of flowers south-east.",
      trackerValue = 25,
    },
    {
      id = "s24464",
      dialog = { "Press Wendlewick poppy." },
      text = "Press the poppy on the table in the middle. (Chat 1)",
      trackerValue = 26,
    },
    {
      id = "s24465",
      info = { "If at any point you have a black ruined potion, try again from step(21){step 21}." },
      text = "Mix the vial of oil (crushed hedgehog spine) with the pressed Wendlewick poppy.",
      trackerValue = 27,
    },
    {
      id = "s24466",
      text = "Take wolf's tongue from the sack of mushrooms south.",
      trackerValue = 28,
    },
    {
      id = "s24467",
      dialog = { "Weigh wolf's tongue.", "Weigh out 30g." },
      text = "Weigh out 30g on the desk north-west. (Chat 1-1)",
      trackerValue = 29,
    },
    {
      id = "s24468",
      info = { "You should now have Antisanguine.", "If at any point you have a black ruined potion, try again from step(21){step 21}." },
      text = "Mix the vial of oil (crushed hedgehog spine, pressed Wendlewick poppy) with the Wolf's tongue (30g).",
      trackerValue = 30,
    },
    {
      id = "s24469",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      text = "Talk to Esther. (Chat 1)",
      trackerValue = 31,
    },
    {
      id = "s24470",
      info = { "Kill it." },
      text = "Go to the lake south-east of the Shrine of Inanna and test antisanguine on the hedgehog.",
      trackerValue = 32,
    },
    {
      id = "s24471",
      text = "Go to the eastern side of the stepping stones (Agility Shortcut) and test antisanguine on the duck.",
      trackerValue = 33,
    },
    {
      id = "s24472",
      text = "Go north-east and test antisanguine on the badger near the tent.",
      trackerValue = 34,
    },
    {
      id = "s24473",
      text = "Go back to Wendlewick(lodestone: Wendlewick) and talk to Liat at the smithy (Furnace) to the east.",
      trackerValue = 35,
    },
    {
      id = "s24474",
      info = {
        "Mine 10 copper ore and 10 tin ore if you don't have them already.",
        "There is a furnace next to where these are needed, so an ore box is fine to use.",
      },
      text = "Go to the Highweald Forest mine (Mining Site) and speak to Gidon.",
      trackerValue = 36,
    },
    {
      id = "s24475",
      info = { "The ores need to be unnoted.", "There's a furnace right next to Liat." },
      text = "Return to Wendlewick (lodestone: Wendlewick) and give 10 copper ore and 10 tin ore to Liat.",
      trackerValue = 37,
    },
    {
      id = "s24476",
      text = "Return to where Gidon was and enter the cave entrance (Dungeon Entrance).",
      trackerValue = 38,
    },
    { id = "s24477", text = "Talk to Gidon.", trackerValue = 39 },
    { id = "s24478", text = "Mine 4 Havensilver ore.", trackerValue = 40 },
    { id = "s24479", text = "Return and talk to Liat.", trackerValue = 41 },
    {
      id = "s24480",
      text = "Smelt the ores and smith a Havensilver greatsword.",
      trackerValue = 42,
    },
    {
      id = "s24481",
      dialog = { "Any option" },
      info = { "It's recommended to wear melee gear for the next part." },
      text = "Return to the Blighted Cave and talk to Anya outside. (Chat ~)",
      trackerValue = 43,
    },
    {
      id = "s24482",
      info = {
        "The heart will spawn tumours 3 times during the fight which will make the heart immune to damage until they are destroyed.",
        "The heart will periodically launch an exploding pustule to the tile you are standing on, you need to move before it explodes to avoid damage. If you do get hit, take another sip of antisanguine.",
        "If the dialogue gets cut off, just click on the heart to re-start it.",
      },
      text = "Drink the antisanguine, equip the greatsword and and fight the Sanguine heart.",
      trackerValue = 44,
    },
    { id = "s24483", text = "Talk to Anya after the fight.", trackerValue = 45 },
    {
      id = "s24484",
      text = "Exit via the cave exit and talk to Anya again. (Chat ~)",
      trackerValue = 46,
    },
    {
      id = "s24485",
      dialog = { "Talk about 'Hearts of Sanguine'" },
      text = "Return to Wendlewick (lodestone: Wendlewick) and talk to Adam. (Chat 1)",
      trackerValue = 47,
    },
    { id = "s24581", text = "Quest complete!", trackerValue = 48 },
  },
  spec = "1.0",
}
