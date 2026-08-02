return {
  id = "thetaleofthemuspah",
  title = "The Tale of the Muspah",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Firemaking", level = 6, text = "6 Firemaking" },
      { skill = "Magic", level = 10, text = "10 Magic" },
      { skill = "Mining", level = 8, text = "8 Mining" },
      { skill = "Woodcutting", level = 10, text = "10 Woodcutting" },
    },
  },
  itemsRequired = {
    {
      name = "4 cut sapphires (can be mined and cut during the quest if you have the recommended crafting level)",
    },
    {
      name = "8 cosmic runes and 8 water runes (or a staff which provides water runes, such as a water staff) to cast Enchant Level 1 Jewellery 8 times (or 8 enchant sapphire tablets)",
    },
  },
  recommended = {
    items = {
      { name = "20 Crafting to cut the mined sapphires" },
      { name = "Activated lodestone in the Fremennik Province" },
      {
        name = "A dramen or lunar staff and access to the fairy rings (Unless A Fairy Tale III: Battle at Ork's Rift is completed)",
      },
      {
        name = "A Pollnivneach Teleport scroll, a slayer ring to teleport to Pollnivneach, else a Broomstick to get close to Shantay Pass and then take a magic carpet.",
      },
      {
        name = "Desert clothing, waterskins, an enchanted water tiara or completion of Crocodile Tears",
      },
      { name = "Weight-reducing clothing, energy potions or a charged explorer's ring" },
    },
  },
  rewards = { other = { "1,000 Magic XP", "800 Mining XP", "800 Woodcutting XP", "500 Firemaking XP" } },
  steps = {
    {
      id = "s9730",
      dialog = { "[Accept Quest]", "Okay, your secret is safe with me." },
      text = "Talk to Erjolf on the mountain north-east of Rellekka. (Fairy ring DKS) (Chat OK-1)",
      trackerValue = 0,
    },
    { id = "s9731", text = "Jump the flat rock to cross the river.", trackerValue = 1 },
    { id = "s9732", text = "Enter the Cave opening to the north-west.", trackerValue = 2 },
    {
      id = "s9733",
      dialog = { "Tell me more about your Trials.", "Perhaps I can help with your Trials.", "I'm ready to learn how to melt the ice." },
      text = "Talk to Erjolf about his progress and offer to help. (Chat 2-2-2)",
      trackerValue = 3,
    },
    { id = "s9734", text = "Take at least 14 driftwood from the driftwood pile.", trackerValue = 4 },
    {
      id = "s9735",
      text = "Make-fireraft with the driftwood you picked up. Turn all your driftwood into firerafts.",
      trackerValue = 5,
    },
    {
      id = "s9736",
      info = {
        "The cave is navigable by jumping the flat rocks.",
        "Click Block-stream on the ice mounds by each cave water exit to block the streams.",
        "You may also unblock-stream where necessary.",
        "The lit rafts will melt the icicles when pushed near them.",
      },
      text = "You have to set 5 rafts alight quickly from the northern shore of the pool. Light them from a spot such that when they float south, they end up across the east side of the frozen armour and are blocked from leaving the cave by a rock.",
      trackerValue = 6,
    },
    {
      id = "s9737",
      text = "You have to set 3 rafts alight quickly from the northern shore of the pool. Light them on 3 spots that, when they float south, they end up on the north side of the frozen armour.",
      trackerValue = 7,
    },
    {
      id = "s9738",
      text = "You have to set 4 rafts alight quickly from the south-east edge of the pool. Light them on a spot that, when they float west, they end up across the south side of the frozen armour.",
      trackerValue = 8,
    },
    {
      id = "s9739",
      info = { "You'll need to light the rafts in the western stream, not against the pool shore." },
      text = "You have to set 2 rafts alight from the western edges of the pool. Light them on 2 spots that, when they float east, they end up on the west side of the frozen armour.",
      trackerValue = 9,
    },
    {
      id = "s9740",
      dialog = { "What should we do now?", "Yes, look at the creature." },
      text = "Talk to Erjolf. (Chat 2-1)",
      trackerValue = 10,
    },
    {
      id = "s9741",
      text = "Exit the cave, climb down the mountain and go north across the narrow strip of land.",
      trackerValue = 11,
    },
    {
      id = "s9742",
      dialog = {
        "Don't you know what a yeti looks like?",
        "Are you any good at identifying creatures?",
        "Okay, I can start describing it now.",
      },
      text = "Ascend the steps to the icy platform, head north-east and speak to the Natural historian. (Chat 1-1-1)",
      trackerValue = 12,
    },
    {
      id = "s9743",
      dialog = {
        "It's yellow.",
        "It has four arms.",
        "It has no legs, like a snail.",
        "It has spikes, which run down its spine.",
        "It has a spiky tail, with vicious spines.",
        "It has pincers, like a crab.",
      },
      text = "Describe the creature to him. (Chat 3-2-1-2-2-1)",
      trackerValue = 13,
    },
    {
      id = "s9744",
      dialog = { "What is the creature I described?", "Where can I find out more about this creature?" },
      text = "Continue dialogue with the historian. (Chat 1-2)",
      trackerValue = 14,
    },
    {
      id = "s9745",
      text = "Head north of Pollnivneach to a sand pile and dig the sand pile.",
      trackerValue = 15,
    },
    {
      id = "s9746",
      dialog = {
        "I've found a creature just like this statue.",
        "Why do you think the creature I've found is a myth?",
        "If the Muspah is a myth, how could I have found it?",
        "How can I clear the ice from around the Muspah?",
        "Can you help me get back to the Muspah cave?",
      },
      text = "After Ali the Wise speaks, talk again and ask about the Muspah. (Chat 3-3-3-3-4)",
      trackerValue = 16,
    },
    {
      id = "s9747",
      text = "Head back to the cave with the Muspah Fairy Ring DKS is the fastest way.",
      trackerValue = 17,
    },
    {
      id = "s9748",
      text = "If you haven't obtained sapphires yet, mine the sapphire rocks nearby.",
      trackerValue = 18,
    },
    {
      id = "s9749",
      info = { "You do NOT need to be on the Standard Spellbook for this to work." },
      text = "Cross the floating bridge. Left-click bore-sapphires on the ice block, then enchant-sapphires.",
      trackerValue = 19,
    },
    {
      id = "s9750",
      text = "Pick up your sapphires from the ground, or more will have to be obtained.",
      trackerValue = 20,
    },
    {
      id = "s9751",
      dialog = {
        "I only wanted to help!",
        "That's okay.",
        "What were you doing in the ice?",
        "Tell me about the rejuvenation ritual.",
        "So what do you need now?",
        "Never mind.",
      },
      text = "Talk to the Muspah and offer to help. (Chat 1-1-3-1-1-5)",
      trackerValue = 21,
    },
    { id = "s9752", text = "Talk to Erjolf just outside the chamber.", trackerValue = 22 },
    {
      id = "s9753",
      text = "Exit the cave. Go to the north-west corner (near the Transportation icon) of the Rellekka Hunter area.",
      trackerValue = 23,
    },
    {
      id = "s9754",
      text = "Make-canoe with the fallen log, then travel with the canoe.",
      trackerValue = 24,
    },
    {
      id = "s9755",
      info = { "Dismiss any followers you have." },
      text = "Enter the cavern.",
      trackerValue = 25,
    },
    {
      id = "s9756",
      dialog = { "Yes, follow me. We'll find somewhere you can rest." },
      text = "Slightly south, talk to Jhallan. (Chat 1)",
      trackerValue = 26,
    },
    { id = "s9757", text = "Lead him to the south-west corner of the cave.", trackerValue = 27 },
    {
      id = "s9758",
      dialog = { "Is this spot peaceful enough for you?" },
      text = "At the end of the path, talk to Jhallan. (Chat 1)",
      trackerValue = 28,
    },
    {
      id = "s9759",
      text = "After speaking, bore-sapphires on Jhallan, then enchant-sapphires on him.",
      trackerValue = 29,
    },
    {
      id = "s9760",
      text = "Exit the cave and take the canoe back, or take the Fremennik Province lodestone and run back to the hunter area.",
      trackerValue = 30,
    },
    { id = "s9761", text = "Talk to Erjolf to give him the Muspah tail.", trackerValue = 31 },
    { id = "s9762", text = "Quest complete!", trackerValue = 32 },
  },
  spec = "1.0",
}
