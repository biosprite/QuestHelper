return {
  id = "mahjarratmemoriesminiquest",
  title = "Mahjarrat Memories (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Divination", level = 60, text = "60 Divination" }
    },
    quests = {
      { title = "Koschei's Troubles" },
      { title = "Blood Runs Deep" },
      { title = "Horror from the Deep" },
      { title = "Dream Mentor" },
      { title = "Glorious Memories" },
      { title = "Ritual of the Mahjarrat" },
      { title = "The Temple at Senntisten" },
      { title = "While Guthix Sleeps" },
      { title = "Hazeel Cult" },
      { title = "Enakhra's Lament" },
      { title = "The Slug Menace" },
      { title = "A Fairy Tale III: Battle at Ork's Rift" },
      { title = "Rocking Out" },
      { title = "A Tail of Two Cats" },
      { title = "Fight Arena" },
      { title = "Missing, Presumed Death" }
    },
    other = {
      { text = "Completed easy, medium, and hard Fremennik achievements" }
    }
  },
  itemsRequired = {
    {
      name = "7500 Vibrant memories (or memories of a higher tier); enriched memories count for double"
    },
    { id = 29742, name = "Invitation box" },
    { id = 7159, name = "Insulated boots" },
    { oneOf = { { id = 12071, name = "Macaw pouch" }, { id = 12820, name = "Ravenous locust pouch" } }, name = "Macaw pouch or Ravenous locust pouch" }
  },
  recommended = {
    items = {
      { name = "Nightmare muspah familiar" },
      { id = 36100, name = "Elder divination outfit" },
      { name = "Prism of Dowsing" },
      { name = "Any tier of the enrichment aura" },
      { id = 31713, name = "Fading memory" },
      { name = "Ethereal Connection (World Gate engram) buff" },
      { name = "Enchanted Lyre, Fremennik sea boots 4 or activated Fremennik Province lodestone" },
      { id = 41083, name = "Divine-o-matic vacuum" }
    }
  },
  rewards = {
    other = {
      "375,000 Divination XP",
      "150,000 bonus XP in Divination",
      "Engrammeter",
      "Tiny Lucien (pet)",
      "Dr Nababik's old trilby (cosmetic override)",
      "15 lore books",
      "Pontifex title",
      "Legatus title."
    }
  },
  steps = {
    {
      id = "s11219",
      text = "Items recommended: Rellekka tablet or enchanted lyre",
      trackerValue = 0
    },
    {
      id = "s11220",
      text = "Speak to Kharshai, located under the helmet shop in Rellekka. Agree to help him. (Chat 3-1-OK-1)",
      trackerValue = 1
    },
    {
      id = "s11221",
      text = "With the engrammeter, head to any divination colony of vibrant wisps or higher. Fill it with 500 divine memories.",
      trackerValue = 2
    },
    {
      id = "s11222",
      text = "Visit the locations below, use the charged engrameter to collect the memory.",
      trackerValue = 3
    },
    {
      id = "s11223",
      text = "Return to Kharshai. Talk to him to give him the memory. (Chat 3)",
      trackerValue = 4
    },
    {
      id = "s11224",
      text = "Recharge the engrammeter with another 500 divine memories, and repeat for the remaining 14 memories.",
      trackerValue = 5
    },
    {
      id = "s11225",
      text = "You must visit Kharshai after finding each memory. The engrammeter cannot be recharged with divine memories until the previous Mahjarrat memory has been transcribed into a book.",
      trackerValue = 6
    },
    { id = "s11226", text = "Finding the memories", trackerValue = 7 },
    {
      id = "s11227",
      text = "Items needed: Macaw, insulated boots, and the invitation box.",
      trackerValue = 8
    },
    {
      id = "s11228",
      text = "Items recommended: Fremennik sea boots 4/14 Rellekka tablets/Enchanted lyre, desert amulet 2, pharaoh's sceptre/sceptre of the gods, camulet/cramulet, ring of kinship, Ardougne cloak, 2x Varrock Teleport runes, Dig Site pendant, and ring of slaying.",
      trackerValue = 9
    },
    { id = "s11229", text = "The memories can be done in any order.", trackerValue = 10 },
    { id = "s11230", text = "MEMORY: Kharshai", trackerValue = 11 },
    {
      id = "s11231",
      text = "LOCATION: Go to Kharshai's cave, where you begin the miniquest. Use the engrammeter inside. (Skip this if you already completed this earlier.)",
      trackerValue = 12
    },
    { id = "s11232", text = "MEMORY: Wahisietel", trackerValue = 13 },
    {
      id = "s11233",
      text = "LOCATION: Go to Nardah. Go to the Ali the Wise's house, the northern-most one from the Elidinis temple, and use the charged engrammeter there.",
      trackerValue = 14
    },
    { id = "s11234", text = "MEMORY: Azzanadra", trackerValue = 15 },
    {
      id = "s11235",
      text = "LOCATION: Go to the Jaldraocht Pyramid. Use the engrammeter in the altar room.",
      trackerValue = 16
    },
    { id = "s11236", text = "MEMORY: Enakhra", trackerValue = 17 },
    {
      id = "s11237",
      text = "LOCATION: Travel to Enakhra's temple. Use the engrammeter in the central room.",
      trackerValue = 18
    },
    { id = "s11238", text = "MEMORY: Akthanakos", trackerValue = 19 },
    {
      id = "s11239",
      text = "LOCATION: Travel to Enakhra's temple. Use the ladder in the central room, go through the magic barrier and up the ladder. Use the engrammeter in the first chamber.",
      trackerValue = 20
    },
    { id = "s11240", text = "MEMORY: Bilrach", trackerValue = 21 },
    {
      id = "s11241",
      text = "LOCATION: Go to Daemonheim. Use the engrammeter next to the banker.",
      trackerValue = 22
    },
    { id = "s11242", text = "MEMORY: Hazeel", trackerValue = 23 },
    {
      id = "s11243",
      text = "LOCATION: Go south of Ardougne. Go into the dungeon east of the clocktower. Take the raft, and enter the Hazeel Cult headquarters. Use the engrammeter.",
      trackerValue = 24
    },
    { id = "s11244", text = "MEMORY: Lucien", trackerValue = 25 },
    {
      id = "s11245",
      text = "LOCATION: Go to Lucien's house, just west of the Grand Exchange, quickest using fairy ring teleport 'DKR'. Use the engrammeter inside.",
      trackerValue = 26
    },
    { id = "s11246", text = "MEMORY: Zemouregal", trackerValue = 27 },
    {
      id = "s11247",
      text = "LOCATION: READ BEFORE GOING ON WARNING: this next section will take you into the wilderness.",
      trackerValue = 28
    },
    {
      id = "s11248",
      text = "Make sure you have a summoned macaw and are wearing insulated boots. Go to Varrock. Go to Hartwin in Varrock Castle, on the 3rd floor^([US]) of the north-west tower. Ask him to lead you to the chaos temple.",
      trackerValue = 29
    },
    {
      id = "s11249",
      text = "Go down the trapdoor, and follow the corridors full of armoured zombies.",
      trackerValue = 30
    },
    {
      id = "s11250",
      text = "Ignore the human detector corridor; squeeze through the pipe in the next room. Follow the passage around to another pipe.",
      trackerValue = 31
    },
    {
      id = "s11251",
      text = "Try to go through it. Then right-click on the summoned macaw and remote view.",
      trackerValue = 32
    },
    {
      id = "s11252",
      text = "Go into the south room in the corridor, use the engrammeter.",
      trackerValue = 33
    },
    { id = "s11253", text = "MEMORY: Sliske", trackerValue = 34 },
    {
      id = "s11254",
      text = "LOCATION: You do not need to go to where Brother Samwell is; just use the invitation box to be teleported to the Empyrean Citadel. Use the engrammeter in the podium/throne room.",
      trackerValue = 35
    },
    { id = "s11255", text = "MEMORY: Mizzarch", trackerValue = 36 },
    {
      id = "s11256",
      text = "LOCATION: Go to the Digsite. Go down into the Senntisten Temple (north-east winch). Use the engrammeter in the altar room.",
      trackerValue = 37
    },
    { id = "s11257", text = "MEMORY: Jhallan", trackerValue = 38 },
    {
      id = "s11258",
      text = "LOCATION: Go to the Tale of the Muspah cave (east of Olaf Hradson, above the entrance to Keldagrim). Cross the river and enter the cave opening to the west. Use the Engrammeter near the floating bridge to the centre island.",
      trackerValue = 39
    },
    { id = "s11259", text = "MEMORY: Palkeera", trackerValue = 40 },
    {
      id = "s11260",
      text = "LOCATION: Go to the ritual plateau. Use the Engrammeter next to the ritual marker.",
      trackerValue = 41
    },
    { id = "s11261", text = "MEMORY: Lamistard", trackerValue = 42 },
    {
      id = "s11262",
      text = "LOCATION: Go to Zemouregal's Fortress, west of the Ritual Plateau. Go inside using the left side of the large front door. Use the engrammeter.",
      trackerValue = 43
    },
    { id = "s11263", text = "MEMORY: Ralvash", trackerValue = 44 },
    {
      id = "s11264",
      text = "LOCATION: Go to Ghorrock. Go into the fortress courtyard, and use the engrammeter.",
      trackerValue = 45
    },
    {
      id = "s11265",
      text = "Take the final memory to Kharshai, receive your reward.",
      trackerValue = 46
    },
    { id = "s11266", text = "Miniquest Complete!", trackerValue = 47 }
  },
  spec = "1.0"
}
