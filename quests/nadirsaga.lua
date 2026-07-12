return {
  id = "nadirsaga",
  title = "Nadir (saga)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Dungeoneering", level = 35, text = "35 Dungeoneering" }
    },
    other = {
      { text = "Find and free Skaldrun from the frozen floors in Daemonheim" }
    }
  },
  itemsRequired = {
    { name = "Ring of kinship to find the damaged device" }
  },
  recommended = {
    items = {
      { name = "Only standard spells could be used for completing this saga" },
      { name = "Persistent Rage relic power may trivialise some of this content" }
    }
  },
  rewards = { other = { "Dungeoneering XP (saga completion)", "Access to saga replays from Skaldrun" } },
  steps = {
    {
      id = "s11524",
      highlights = {
        { coords = { 3454, 3723, 0 }, kind = "tile" }
      },
      info = { "Having audio turned on helps a lot. You cannot switch it during the quest so it is recommended to turn all audio on beforehand.", "You might want to check whether the Nadir saga is already unlocked (see next step).", "This guide is for 100% completion and to receive the unabridged tome." },
      text = "Start by finding a damaged device on Daemonheim floors 18-22.",
      trackerValue = 0
    },
    {
      id = "s11525",
      dialog = { "Yes", "Yes, tell me a story.", "Yes" },
      highlights = {
        { id = 4661, coords = { 3429, 3701, 0 }, kind = "npc", name = "Skaldrun" }
      },
      text = "Then ask Skaldrun south-west of the Daemonheim entrance to share their story. (Chat 1-1) Select the Nadir saga (4th) and Start saga (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s11526",
      text = "Wait approximately *one minute* for Zemouregal and Lucien to finish their conversation.",
      trackerValue = 2
    },
    {
      id = "s11527",
      text = "Finish the dialogue and cutscene then continue north to interrogate the merchant.",
      trackerValue = 3
    },
    {
      id = "s11528",
      info = {
        "Move your mouse around until the orange circle rapidly beats on one spot and click.",
        "There are *three speeds*--you want to click at the fastest, highest-pitched ping out of the three.",
        "Repeat until all *three* memories are recovered.",
        "If only half the memory is recovered, you did not do this step correctly and as a result an unabridged tome will not be awarded, you can lobby to restart the saga.",
        "A pinging sound will play if game sounds are turned on: a slow hum (level 1), a moderately fast ping (level 2, indicating you are close to the correct position), and a fast, high-frequency ping that plays ~2 times a second. This is the correct location for full memory retrieval.",
        "The correct location does not always correspond to the centre of a memory you can see. It can also be an empty space.",
        "There is no time limit, it's better to take your time and get it right."
      },
      text = "Hunt for the three memories.",
      trackerValue = 4
    },
    { id = "s11529", text = "Continue north and climb-down the entrance.", trackerValue = 5 },
    { id = "s11530", text = "Enter the east door.", trackerValue = 6 },
    {
      id = "s11531",
      info = { "Again, you have to get it perfect or it won't count for 100%." },
      text = "Attempt to pass the captain and probe three memories again.",
      trackerValue = 7
    },
    { id = "s11532", text = "Enter the east door then south twice.", trackerValue = 8 },
    {
      id = "s11533",
      text = "Enter the north door. Walk to the middle of the room to get a *message*, then leave the room.",
      trackerValue = 9
    },
    {
      id = "s11534",
      dialog = { "Got something to get off your chest, soldier? Be my guest." },
      info = { "For the next conversations, the exact chat option will be different for each player.", "Got something to get off your chest, soldier? Be my guest." },
      text = "Enter the south door and finish the dialogue with the soldier.",
      trackerValue = 10
    },
    {
      id = "s11535",
      dialog = { "Ask me later, Druf. I have no time for you right now." },
      info = { "Ask me later, Druf. I have no time for you right now." },
      text = "Enter the south door and then west. Finish dialogue with the mage.",
      trackerValue = 11
    },
    {
      id = "s11536",
      dialog = { "Tell them to wait there, and no practice until I return." },
      info = { "Tell them to wait there, and no practice until I return." },
      text = "Enter the south door and finish dialogue with the soldier.",
      trackerValue = 12
    },
    {
      id = "s11537",
      info = { "If you enter combat in this room then you have failed the dialogue options before, lobby and try again from step(11){step 11}." },
      text = "Continue east.",
      trackerValue = 13
    },
    { id = "s11538", text = "Continue east, south, and south.", trackerValue = 14 },
    { id = "s11539", text = "Probe three memories again.", trackerValue = 15 },
    { id = "s11540", text = "Kill the necrolord and enter the south door.", trackerValue = 16 },
    { id = "s11541", text = "Go east twice for a cutscene.", trackerValue = 17 },
    {
      id = "s11542",
      dialog = { "Cut off their hands." },
      info = { "Same as before, the options are scrambled.", "Cut off their hands." },
      text = "Exit the room and continue south, then finish the dialogue with the necrolord.",
      trackerValue = 18
    },
    {
      id = "s11543",
      dialog = { "Kill him, or I will kill you." },
      info = { "Kill him, or I will kill you." },
      text = "Continue south, west and finish dialogue with the necrolord again.",
      trackerValue = 19
    },
    {
      id = "s11544",
      text = "Continue west and drain power from both portals by standing near them.",
      trackerValue = 20
    },
    {
      id = "s11545",
      dialog = { "His body is on the floor above. Fetch it yourself, I am busy." },
      info = { "His body is on the floor above. Fetch it yourself, I am busy." },
      text = "Continue south then finish dialogue with the necrolord again.",
      trackerValue = 21
    },
    {
      id = "s11546",
      info = { "If you enter combat in this room then you have failed the dialogue options above, lobby and try again from step(15){step 15}." },
      text = "Continue east.",
      trackerValue = 22
    },
    {
      id = "s11547",
      info = { "After the NPC kill in the next room, your adrenaline will become a portal charge instead.", "The charge will slowly go down", "Combat usually maintains it", "Draining portals refills it", "If it reaches 0, you won't get 100% again", "*It goes down rather slowly, so unless you go AFK, you probably won't go below 50% charge*" },
      text = "Continue east, south, and then east.",
      trackerValue = 23
    },
    { id = "s11548", text = "Kill the Hooved Mage and then drain the portal.", trackerValue = 24 },
    {
      id = "s11549",
      text = "Continue east, kill the four soldiers and two rangers, and then enter the east door.",
      trackerValue = 25
    },
    {
      id = "s11550",
      text = "Drain the power from the portal, then enter south door.",
      trackerValue = 26
    },
    { id = "s11551", text = "Kill the two rangers and three soldiers.", trackerValue = 27 },
    {
      id = "s11552",
      text = "Enter the east door and unlock the Silver shield door, then drain the north-west portal.",
      trackerValue = 28
    },
    {
      id = "s11553",
      text = "Enter the east door and kill the three soldiers, one ranger, and one mage.",
      trackerValue = 29
    },
    { id = "s11554", text = "Drain the portal and continue south,", trackerValue = 30 },
    { id = "s11555", text = "Drain this portal, and then continue south again.", trackerValue = 31 },
    { id = "s11556", text = "Kill the two hellhounds and two soldiers.", trackerValue = 32 },
    {
      id = "s11557",
      text = "Unlock the green pentagon door and drain the portal.",
      trackerValue = 33
    },
    {
      id = "s11558",
      info = { "Your adrenaline will stay constant and will no longer drain. Your adrenaline may drain during the following cutscene, but full completion is still awarded." },
      text = "Enter the west door and kill the three soldiers, one ranger, and one mage.",
      trackerValue = 34
    },
    { id = "s11559", text = "Drain the portals and continue west.", trackerValue = 35 },
    {
      id = "s11560",
      dialog = { "Any option" },
      text = "Continue east, finish the dialogue and investigate the Ritual marker. (Chat ~)",
      trackerValue = 36
    },
    {
      id = "s11561",
      dialog = {
        "Why is the Ritual Marker here?",
        "What is this place? What is it for?",
        "How long have you been here?",
        "Tell me of the portals and their power.",
        "How did you know I was talking to Lucien?",
        "What happens now?",
        "Any option"
      },
      text = "Talk to Bilrach. (Chat 5-4-3-2-1-5-~)",
      trackerValue = 37
    },
    { id = "s11562", text = "Saga complete!", trackerValue = 38 }
  },
  spec = "1.0"
}
