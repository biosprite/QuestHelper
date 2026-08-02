return {
  id = "dimensionofdisastercurseofarrav",
  title = "Dimension of Disaster: Curse of Arrav",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Dimension of Disaster: Coin of the Realm" },
      { title = "Dimension of Disaster: Shield of Arrav" },
      { title = "Shield of Arrav" },
      { title = "Dimension of Disaster: Demon Slayer" },
      { title = "Demon Slayer" },
      { title = "Shadow of the Storm" },
      { title = "Dimension of Disaster: Defender of Varrock" },
      { title = "Defender of Varrock" },
      { title = "The Curse of Arrav" },
      { title = "The Tale of the Muspah" },
      { title = "Missing My Mummy" },
      { title = "Defender of Varrock" },
      { title = "Troll Romance" },
      { title = "Shades of Mort'ton" },
    },
    other = {
      { text = "Ironmen: 43 Crafting" },
      { text = "Ironmen: 40 Smithing" },
      { text = "Ironmen: 57 Magic" },
    },
  },
  itemsRequired = {
    { id = 2570, name = "Ring of life (or gold ore, diamond, 10 earth runes and 1 cosmic rune)" },
    { id = 6746, name = "Darklight" },
    { id = 7594, name = "Zombie mask" },
    { id = 7592, name = "Zombie shirt" },
    { id = 7593, name = "Zombie trousers" },
    { id = 7595, name = "Zombie gloves" },
    { id = 7596, name = "Zombie boots" },
    { name = "The cosmetic override reward from the quest series also works." },
    { name = "After starting a new replay, these items are either given or not necessary:" },
    { id = 227, name = "2 Vials of water" },
    { id = 1957, name = "Onion" },
    { id = 9419, name = "Mithril grapple (toolbelt doesn't work)" },
    { id = 9181, name = "Mithril crossbow (toolbelt doesn't work)" },
    { id = 1523, name = "Lockpick" },
    { id = 34419, name = "3 Vials of red mist" },
  },
  enemies = {
    { name = "2 Armoured zombie (level 42)" },
    { name = "Sharathteerk (level 98)" },
    { name = "Zemouregal (level 98)" },
  },
  rewards = {
    other = {
      "170 zemomarks",
      "30,000 combat XP lamp",
      "14,000 Thieving XP lamp",
      "9,000 Ranged XP lamp",
      "9,000 Agility XP lamp",
      "9,000 Crafting XP lamp",
    },
  },
  steps = {
    {
      id = "s2086",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 21325, coords = { 3723, 9122, 0 }, kind = "npc", name = "Arrav" },
      },
      text = "Talk to Arrav in the centre of the New Varrock castle to start the quest. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s2087",
      dialog = { "Arrav said you might have a canopic jar." },
      highlights = {
        { id = 22838, coords = { 3773, 9032, 1 }, kind = "npc", name = "Ernie" },
      },
      info = {
        "If you have an active urn in your bank in the real dimension, it might get teleported to you and will count towards the quest progression.",
      },
      text = "Talk to Ernie upstairs in a pottery building south of the east bank in New Varrock and east of Aubury's Rune Shop to get a decorated cooking urn. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s2088",
      highlights = {
        { id = 20928, coords = { 3779, 9049, 0 }, kind = "npc", name = "Zombie cow" },
      },
      info = { "The exact number of meat needed varies" },
      text = "Go to the zombie cow pen south-east of the eastern bank, kill roughly 11 cows, and collect the raw undead beef.",
      trackerValue = 2,
    },
    {
      id = "s2089",
      highlights = {
        { coords = { 3748, 9041, 0 }, kind = "tile" },
        { coords = { 3749, 9041, 0 }, kind = "tile" },
      },
      info = {
        "A range can be used. There's one in a building south-west of the bank.",
        "*You need to have a free inventory space for the urn to start filling.*",
        "If you have a started decorated cooking urn in your real bank, you might need another free inventory space for it to teleport into your inventory when you start cooking.",
        "There is still a bug with this quest where sometimes you will receive a stackable urn whilst having a partially filled one in your inventory. You may need to go to the real Varrock (lodestone: Varrock) to check your bank.",
      },
      text = "Cook the meat to fill your cooking urn. Teleport the full urn if it doesn't automatically do it.",
      trackerValue = 3,
    },
    {
      id = "s2090",
      dialog = { "Now will you give me the canopic jar?", "Farewell." },
      highlights = {
        { id = 22838, coords = { 3773, 9032, 1 }, kind = "npc", name = "Ernie" },
      },
      text = "Talk to Ernie to get an empty canopic jar. (Chat 1-4)",
      trackerValue = 4,
    },
    {
      id = "s2091",
      highlights = {
        { id = 27443, coords = { 3764, 9034, 0 }, kind = "npc", name = "Aubury" },
      },
      info = { "Optional: sell the cooked meat to the general store." },
      text = "Stop at Aubury's Magic Shop for 1 cosmic and 10 earth runes (a staff of earth also works).",
      trackerValue = 5,
    },
    {
      id = "s2092",
      highlights = {
        { id = 20779, coords = { 3733, 9056, 0 }, kind = "npc", name = "Urist Loric" },
      },
      text = "Buy a diamond from Urist Loric in New Varrock square and cut it.",
      trackerValue = 6,
    },
    {
      id = "s2093",
      highlights = {
        { id = 50000, coords = { 3698, 9056, 0 }, kind = "npc", name = "Sani (New Varrock)" },
      },
      text = "Buy gold ore from Sani at the furnace west of New Varrock square.",
      trackerValue = 7,
    },
    {
      id = "s2094",
      info = { "Smelt the gold ore into a bar", "Smelt the bar into a diamond ring", "Enchant the ring with Lvl-4 Enchant" },
      text = "Make a ring of life.",
      trackerValue = 8,
    },
    {
      id = "s2095",
      highlights = {
        { id = 20857, coords = { 3765, 9116, 0 }, kind = "npc", name = "Father Lawrence" },
      },
      info = {
        "If you don't already have one, buy a watering can at the general store in New Varrock Square and fill it up. Alternatively, you can pick up an already filled watering can in the atrium (centre room) of the castle.",
        "If you are using Ancient Curse prayers, switch to normal prayers by praying at the altar.",
      },
      text = "Go to the church in north-east of New Varrock and speak with Father Lawrence.",
      trackerValue = 9,
    },
    {
      id = "s2096",
      highlights = {
        { id = 20857, coords = { 3765, 9116, 0 }, kind = "npc", name = "Father Lawrence" },
      },
      info = { "Note: All prayers except mystic might can be enabled at once to progress each dialogue without swapping every time." },
      text = "Activate a prayer depending on what Father Lawrence says.",
      trackerValue = 10,
    },
    {
      id = "s2097",
      highlights = {
        { id = 20857, coords = { 3765, 9116, 0 }, kind = "npc", name = "Father Lawrence" },
      },
      text = "After activating the correct prayer five times, Father Lawrence will give you the sacred oil.",
      trackerValue = 11,
    },
    {
      id = "s2098",
      highlights = {
        { coords = { 3736, 9112, 0 }, kind = "tile" },
      },
      text = "Go to the south-eastern corner of the 1st floor^([US]) in New Varrock Castle and pass through the north red barrier.",
      trackerValue = 12,
    },
    {
      id = "s2099",
      highlights = {
        { coords = { 3737, 9114, 0 }, kind = "tile" },
      },
      text = "Search the corpse of Ambassador Ferrnook to obtain dwellberries.",
      trackerValue = 13,
    },
    {
      id = "s2100",
      info = { "If you accidentally eat the dwellberries, simply search the corpse again." },
      text = "Use the sacred oil, ring of life, and dwellberries to the canopic jar and make a prepared canopic jar.",
      trackerValue = 14,
    },
    {
      id = "s2101",
      dialog = { "Where is your heart?", "How do I get into the vault?", "How do I get through orange and purple barriers?", "Farewell." },
      highlights = {
        { id = 21325, coords = { 3723, 9122, 0 }, kind = "npc", name = "Arrav" },
      },
      info = {
        "Replay: Use the canopic jar on Arrav and then skip to step(24){step 24}. If you followed this guide before, then the code should be in your Notes",
      },
      text = "Show the canopic jar to Arrav. (Chat 1-2-3-4)",
      trackerValue = 15,
    },
    {
      id = "s2102",
      highlights = {
        {
          id = 50000,
          coords = { 3731, 9106, 0 },
          kind = "npc",
          name = "Ellamaria (Dimension of Disaster)",
        },
      },
      info = { "Get two vials from the easternmost room and fill them with water." },
      text = "Talk to Ellamaria in the south-easternmost room near the steel cages to get Delphinium seeds.",
      trackerValue = 16,
    },
    {
      id = "s2103",
      highlights = {
        { coords = { 3727, 9121, 0 }, kind = "tile" },
        { coords = { 3727, 9122, 0 }, kind = "tile" },
        { coords = { 3727, 9123, 0 }, kind = "tile" },
        { coords = { 3726, 9123, 0 }, kind = "tile" },
        { coords = { 3725, 9123, 0 }, kind = "tile" },
        { coords = { 3725, 9124, 0 }, kind = "tile" },
        { coords = { 3726, 9124, 0 }, kind = "tile" },
        { coords = { 3727, 9124, 0 }, kind = "tile" },
        { coords = { 3728, 9124, 0 }, kind = "tile" },
        { coords = { 3728, 9123, 0 }, kind = "tile" },
        { coords = { 3728, 9122, 0 }, kind = "tile" },
        { coords = { 3728, 9121, 0 }, kind = "tile" },
        { coords = { 3726, 9122, 0 }, kind = "tile" },
      },
      info = {
        "If you don't have three vials of red mist yet:",
        "Head to the 2nd floor, kill armoured zombies and collect the red mist",
        "Vials are sold in the general store",
      },
      text = "Rake the Delphinium patch that's east of Arrav in the courtyard and plant the seeds, then water the patch and pick them.",
      trackerValue = 17,
    },
    {
      id = "s2104",
      highlights = {
        { id = 20858, coords = { 3719, 9065, 0 }, kind = "npc", name = "Xuan" },
      },
      text = "Buy an onion from Xuan north-west of the fountain, or pickpocket zombie citizens until you get one.",
      trackerValue = 18,
    },
    {
      id = "s2105",
      dialog = {
        "Arrav said you can make some dye.",
        "I have the ingredients to make yellow dye.",
        "I have the ingredients to make blue dye.",
      },
      highlights = {
        { id = 29764, coords = { 3716, 9049, 0 }, kind = "npc", name = "Thessalia" },
      },
      text = "Talk to Thessalia and have her make a yellow dye and a blue dye. (Chat 1-1-2)",
      trackerValue = 19,
    },
    {
      id = "s2106",
      text = "Use the yellow and blue dyes on separate vials of red mist to get a vial of orange mist and a vial of purple mist.",
      trackerValue = 20,
    },
    {
      id = "s2107",
      highlights = {
        { coords = { 3709, 9132, 0 }, kind = "tile" },
        { coords = { 3709, 9133, 0 }, kind = "tile" },
        { coords = { 3709, 9134, 0 }, kind = "tile" },
        { coords = { 3709, 9135, 0 }, kind = "tile" },
        { coords = { 3708, 9135, 0 }, kind = "tile" },
        { coords = { 3708, 9134, 0 }, kind = "tile" },
        { coords = { 3708, 9132, 0 }, kind = "tile" },
        { coords = { 3708, 9133, 0 }, kind = "tile" },
      },
      info = { "Optional: Search the chest in this room (90 thieving and a lockpick required) to complete an elite task/achievement." },
      text = "Go back to the New Varrock castle and enter the north-west room (orange barrier) on the 1st floor^([US]) and search the desk to get a code key.",
      trackerValue = 21,
    },
    {
      id = "s2108",
      info = { "Grab some decoder strips if you need some" },
      text = "Talk to Arrav twice.",
      trackerValue = 22,
    },
    {
      id = "s2109",
      highlights = {
        { coords = { 3738, 9127, 1 }, kind = "tile" },
        { coords = { 3739, 9127, 1 }, kind = "tile" },
      },
      text = "Enter the north-easternmost room on the 3rd floor^([US]) (purple barrier). Search the footlocker near the bed to get a vault key.",
      trackerValue = 23,
    },
    {
      id = "s2110",
      highlights = {
        { coords = { 3731, 9107, 1 }, kind = "tile" },
        { coords = { 3731, 9106, 1 }, kind = "tile" },
      },
      info = {
        "Before proceeding across the light beams, it is highly recommended that you deface the 3 paintings on the north wall of this room to complete the Bank-Z achievement. If you don't do it now, you need to replay all 4 New Varrock quests in order to complete this New Varrock achievement.",
      },
      text = "Head to the south-westernmost room, unlock the large vault door to the west, and enter the room.",
      trackerValue = 24,
    },
    {
      id = "s2111",
      highlights = {
        { coords = { 3719, 9106, 1 }, kind = "tile" },
      },
      info = { "If you've lost your crossbow and grapple, you can reclaim them from your respective gang, Black arm or Phoenix." },
      text = "Equip the mithril crossbow and mithril grapple, and grapple the chandelier on the ceiling to cross the beams of light.",
      trackerValue = 25,
    },
    {
      id = "s2112",
      highlights = {
        { coords = { 3706, 9104, 0 }, kind = "tile" },
      },
      info = {
        "It is highly recommended to leave this as a permanent note on your account to speed up future replays. You can use the Notes UI to do so.",
        "The code is different for each player, but persist the same across replays",
      },
      text = "Fill in the code using the decoding strips and the code you got from Zemouregal's desk in the downstairs study to unlock the door.",
      trackerValue = 26,
    },
    {
      id = "s2113",
      highlights = {
        { coords = { 3703, 9102, 1 }, kind = "tile" },
        { coords = { 3703, 9101, 1 }, kind = "tile" },
        { coords = { 3704, 9101, 1 }, kind = "tile" },
        { coords = { 3704, 9102, 1 }, kind = "tile" },
      },
      text = "Enter the vault and take the heart from the pedestal.",
      trackerValue = 27,
    },
    {
      id = "s2114",
      highlights = {
        { id = 21325, coords = { 3723, 9122, 0 }, kind = "npc", name = "Arrav" },
      },
      text = "Return to Arrav and talk to him.",
      trackerValue = 28,
    },
    { id = "s2115", text = "Go to the Museum in east New Varrock.", trackerValue = 29 },
    {
      id = "s2116",
      highlights = {
        { coords = { 3771, 9078, 0 }, kind = "tile" },
      },
      text = "Press the big red button (near the rock remains) to distract Orlando Smith (choose any option).",
      trackerValue = 30,
    },
    {
      id = "s2117",
      highlights = {
        { id = 27540, coords = { 3766, 9077, 0 }, kind = "npc", name = "Curator Haig Halen" },
      },
      text = "Pickpocket the key from Curator Haig Halen",
      trackerValue = 31,
    },
    {
      id = "s2118",
      highlights = {
        { coords = { 3773, 9084, 0 }, kind = "tile" },
      },
      info = {
        "If you have not completed the elite achievement Dark Imperator-ment, pressing the button again and using the remaining three options will do so (requires 91 Constitution and 75 in each of Attack, Magic and Ranged).",
      },
      text = "Then take the shield of Arrav from the display case.",
      trackerValue = 32,
    },
    {
      id = "s2119",
      highlights = {
        { id = 21325, coords = { 3723, 9122, 0 }, kind = "npc", name = "Arrav" },
      },
      text = "Head back to Arrav and talk to him to give him the shield and Darklight.",
      trackerValue = 33,
    },
    {
      id = "s2120",
      highlights = {
        { coords = { 3722, 9125, 0 }, kind = "tile" },
        { coords = { 3723, 9125, 0 }, kind = "tile" },
        { coords = { 3724, 9125, 0 }, kind = "tile" },
      },
      info = { "If you skip the cutscenes, you'll have to rewatch from beginning" },
      text = "Open the throne room door (behind Arrav) and enter the room by pressing OK",
      trackerValue = 34,
    },
    {
      id = "s2121",
      highlights = {
        { id = 20890, coords = { 3723, 9138, 0 }, kind = "npc", name = "Sharathteerk" },
      },
      text = "Talk to Sharathteerk.",
      trackerValue = 35,
    },
    {
      id = "s2122",
      highlights = {
        { id = 20890, coords = { 3723, 9138, 0 }, kind = "npc", name = "Sharathteerk" },
      },
      info = { "Pick-up the healing orb to heal yourself back to full health.", "You can spare or kill him, it doesn't matter." },
      text = "Defeat Sharathteerk.",
      trackerValue = 36,
    },
    {
      id = "s2123",
      highlights = {
        { coords = { 3740, 9140, 0 }, kind = "tile" },
      },
      info = { "The next step has a ton of additional information to read - best check that out before." },
      text = "Go up the north-east stairs.",
      trackerValue = 37,
    },
    {
      id = "s2124",
      info = {
        "For the Moo-er of All Bombs achievement",
        "it is *highly *recommended that you lure the five cows to him in order to complete the achievement on your first time through so you can skip the fight in the future (assuming you purchased this option from Aris' Reward Shop).",
        "This can be easily completed in the final phase of the fight, during which he spawns many cows continuously, thus be wary of attacking him in this final phase before getting the achievement.",
        "You must destroy all the Protection Portals before the cows will damage Zemouregal (and count towards your achievement).",
        "If you are having troubles remember the following:",
        "You can use the cows to help you destroy the portals.",
        "Each portal you have tagged before being exploded will still drop healing orbs, so if HP is a problem you should try to hit as many portals as you can 1-2 times and moving on to the next.",
        "It is better to die and try the fight again than to accidentally kill Zemouregal because completing this fight will force you to replay through the entirety of Dimension of Disaster again including all four of the quests again.",
      },
      text = "Defeat Zemouregal",
      trackerValue = 38,
    },
    {
      id = "s2125",
      dialog = { "I guess this is goodbye." },
      text = "Final cutscene. (Chat 4)",
      trackerValue = 39,
    },
    {
      id = "s2126",
      highlights = {
        { id = 26831, coords = { 3201, 3424, 0 }, kind = "npc", name = "Aris" },
      },
      text = "Be sure to talk to Aris and complete the main quest to earn your silver pennies.",
      trackerValue = 40,
    },
    { id = "s2127", text = "Quest complete!", trackerValue = 41 },
  },
  spec = "1.0",
}
