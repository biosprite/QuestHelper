return {
  id = "daughterofchaos",
  title = "Daughter of Chaos",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Archaeology", level = 40, text = "40 Archaeology" },
      { skill = "Divination", level = 40, text = "40 Divination" }
    }
  },
  recommended = {
    items = {
      {
        name = "Wilderness sword 1 or better for teleporting to Edgeville or activated Edgeville lodestone"
      },
      {
        name = "Falador Teleport, activated Falador lodestone, Ring of respawn, or Master archaeologist's outfit to get to the White Knights' Castle"
      }
    }
  },
  enemies = {
    {
      name = "Scaled, safe combat encounters where you control a different character with unique abilities. You cannot bring food, equipment or familiar."
    },
    { name = "Part 1 - 9 enemies" },
    { name = "Part 2 - 6 enemies" },
    { name = "Part 3 - Avaryss, the Unceasing" },
    { name = "2 greater demon reinforcements" }
  },
  rewards = {
    other = { "Divination XP lamp (30,000 Divination XP)", "Archaeology XP lamp (30,000 Archaeology XP)", "Order of Dis Armaments (dagger and mace cosmetic overrides)", "Infernal Puzzle Box Tier 2." }
  },
  steps = {
    {
      id = "s1531",
      dialog = { "Accept Quest", "I'll see it done." },
      text = "Speak to Adrasteia in the Falador Castle throne room 3rd floor^([US]), on the east side. Accept then (Chat 2)",
      trackerValue = 0
    },
    {
      id = "s1532",
      dialog = { "Any Option" },
      text = "Speak to Anne Dimitri in the interrogation room on the 2nd floor^([US]) (Chat ~)",
      trackerValue = 1
    },
    {
      id = "s1533",
      info = { "Make sure PVP is turned off. Most of the quest takes place in instances." },
      text = "Teleport to Edgeville and jump the Wilderness wall north of the Grand Exchange agility shortcut",
      trackerValue = 2
    },
    {
      id = "s1534",
      dialog = { "I'm ready." },
      info = { "This is a safe encounter.", "If you die, you will not lose any of your items." },
      text = "Talk to Anne Dimitri. She will lead you to various locations in the Wilderness. (Chat 1)",
      trackerValue = 3
    },
    {
      id = "s1535",
      text = "Talk to Anne Dimitri at the first location: the abandoned warbands camp east of the Red Dragon Isle.",
      trackerValue = 4
    },
    {
      id = "s1536",
      text = "Investigate the 3 points of interest. (yellow dots on the minimap)",
      trackerValue = 5
    },
    { id = "s1537", text = "Talk to Anne Dimitri.", trackerValue = 6 },
    { id = "s1538", text = "Capture the 6 memory fragments .png).", trackerValue = 7 },
    { id = "s1539", text = "Interact with Restored Memory twice.", trackerValue = 8 },
    {
      id = "s1540",
      info = { "Use Vault to escape the area of effect of chaos rifts.", "Use Drain as often as possible for healing. This ability is channeled.", "Use Blast as often as possible near enemies to deal extra damage." },
      text = "You will now play as Moia. She has the following abilities Vault, Drain, and Blast. In Additional Information you can see what you can do with the abilities. If you die, you can lower the combat difficulty at any point of the quest when restarting the battle at Anne Dimitri in Wilderness. Optionally, use the red health orbs.",
      trackerValue = 9
    },
    {
      id = "s1541",
      text = "Talk to Bilrach to the west then kill the 9 enemies and Talk to him again.",
      trackerValue = 10
    },
    {
      id = "s1542",
      dialog = { "We should move on." },
      text = "After the memory ends, talk to Anne Dimitri. (Chat 4)",
      trackerValue = 11
    },
    {
      id = "s1543",
      text = "Talk to Anne Dimitri again after she moves closer to the memory.",
      trackerValue = 12
    },
    {
      id = "s1544",
      text = "Investigate the 3 points of interest. (Yellow dots on the minimap)",
      trackerValue = 13
    },
    { id = "s1545", text = "Talk to Anne Dimitri.", trackerValue = 14 },
    { id = "s1546", text = "Capture the 6 memory fragments..png)", trackerValue = 15 },
    { id = "s1547", text = "Interact with Restored Memory twice.", trackerValue = 16 },
    {
      id = "s1548",
      info = { "Kill the 6 enemies as in the previous section.", "Talk to the wounded cultist in the south-western corner of the isle." },
      text = "You will now play as Moia. Do the following in Additional Information.",
      trackerValue = 17
    },
    {
      id = "s1549",
      text = "Interact with the communicator (purple orb with white glow)",
      trackerValue = 18
    },
    { id = "s1550", text = "Fight as Moia and kill the 6 enemies.", trackerValue = 19 },
    {
      id = "s1551",
      text = "Talk to the wounded cultist to extract information. (Found on the West side)",
      trackerValue = 20
    },
    { id = "s1552", text = "Talk to Trindine.", trackerValue = 21 },
    { id = "s1553", text = "After the memory ends, talk to Anne Dimitri again.", trackerValue = 22 },
    { id = "s1554", text = "Interact with the Restored Memory.", trackerValue = 23 },
    {
      id = "s1555",
      text = "As Moia, kill Avaryss, the Unceasing using the abilities as in previous sections. She periodically summons two greater demons that can be killed for health orbs.",
      trackerValue = 24
    },
    {
      id = "s1556",
      dialog = { "Any Option", "Any Option" },
      text = "After the fight ends, talk to Moia (Chat ~-~)",
      trackerValue = 25
    },
    {
      id = "s1557",
      dialog = { "I'll report back to Adrasteia." },
      text = "Talk to Trindine in the Wilderness (Chat 2)",
      trackerValue = 26
    },
    {
      id = "s1558",
      text = "Go back to Falador and talk to Adrasteia in the Falador Castle throne room",
      trackerValue = 27
    },
    { id = "s1559", text = "Quest complete!", trackerValue = 28 }
  },
  spec = "1.0"
}
