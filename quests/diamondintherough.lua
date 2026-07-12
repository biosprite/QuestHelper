return {
  id = "diamondintherough",
  title = "Diamond in the Rough",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Stolen Hearts" }
    }
  },
  recommended = {
    items = {
      { name = "Food and armour" },
      { name = "Desert heat protection (four full waterskins provided)" }
    }
  },
  enemies = {
    { name = "5 Bandit (level 2)" },
    { name = "Bandit king (level 3)" },
    { name = "Apep (level 5)" },
    { name = "Heru (level 5)" }
  },
  rewards = {
    other = { "250 combat XP lamp", "250 Agility XP", "250 Thieving XP", "250 Constitution XP lamp", "Access to the Kalphite Nursery (and a new weapon and shield)" }
  },
  steps = {
    {
      id = "s2023",
      text = "Talk to Osman in Al Kharid palace without a follower or pet. (Chat OK)",
      trackerValue = 0
    },
    { id = "s2024", text = "Talk to Ozan just outside the palace.", trackerValue = 1 },
    {
      id = "s2025",
      text = "After the cutscene, inspect the Het scales to receive the Heavy weight.",
      trackerValue = 2
    },
    {
      id = "s2026",
      text = "Climb the rope and head north-west, \"Drop-off\" the roof.",
      trackerValue = 3
    },
    {
      id = "s2027",
      text = "Shimmy across the rope then \"Parrot drop\" off the rug to the south.",
      trackerValue = 4
    },
    { id = "s2028", text = "Head south-east to the Shantay Pass.", trackerValue = 5 },
    { id = "s2029", text = "Talk to Shantay.", trackerValue = 6 },
    { id = "s2030", text = "Go through the pass. (Chat 4)", trackerValue = 7 },
    {
      id = "s2031",
      text = "It is possible to break the cutscene which will require you to go back to the palace to get Ozan.",
      trackerValue = 8
    },
    { id = "s2032", text = "Click Inspect on the Sun Dial", trackerValue = 9 },
    {
      id = "s2033",
      text = "Use the outer ring to align the sundial to the symbol of Het. (Human face)",
      trackerValue = 10
    },
    { id = "s2034", text = "Talk to Ozan.", trackerValue = 11 },
    {
      id = "s2035",
      text = "Head south-west to the next sundial for a cutscene.",
      trackerValue = 12
    },
    {
      id = "s2036",
      text = "After the cutscene, inspect the sundial again, another cutscene will play. (Chat 1)",
      trackerValue = 13
    },
    { id = "s2037", text = "Kill the Bandits and the Bandit king.", trackerValue = 14 },
    {
      id = "s2038",
      text = "Pick up the Sundial gnomon (right click and select take) that will be dropped by the last bandit.",
      trackerValue = 15
    },
    { id = "s2039", text = "Use it on the sundial.", trackerValue = 16 },
    {
      id = "s2040",
      text = "Align the sundial to the symbol of Apmeken. (Monkey head)",
      trackerValue = 17
    },
    { id = "s2041", text = "Talk to Ozan.", trackerValue = 18 },
    { id = "s2042", text = "Head north-west for a cutscene.", trackerValue = 19 },
    {
      id = "s2043",
      text = "During the cutscene, select any of the options. Do not skip it. (Chat ~-~-~-~)",
      trackerValue = 20
    },
    {
      id = "s2044",
      text = "After the cutscene, keep entering any of the tunnels.",
      trackerValue = 21
    },
    {
      id = "s2045",
      text = "Ozan will eventually tell you that he is sitting on something uncomfortable.",
      trackerValue = 22
    },
    {
      id = "s2046",
      text = "Inspect the third sundial after Ozan fixes it and align it to the symbol of Crondis. (Crocodile head)",
      trackerValue = 23
    },
    { id = "s2047", text = "Enter the tunnel that the sunbeam points to.", trackerValue = 24 },
    { id = "s2048", text = "Walk through the tunnel and enter the next tunnel.", trackerValue = 25 },
    {
      id = "s2049",
      text = "Slice open the dung kalphites until the Kharid-ib is found.",
      trackerValue = 26
    },
    {
      id = "s2050",
      text = "Slashing weapon can be found near cave entrance if not equipped.",
      trackerValue = 27
    },
    {
      id = "s2051",
      text = "Look for the sparkling ones which will hold the gems that are needed. Note that you must slice open any three kalphites before they will begin to sparkle. Put your light settings to low to spot the sparkling ones easily.",
      trackerValue = 28
    },
    {
      id = "s2052",
      text = "The sparkling kalphite will also play a twinkle sound that can be heard if the ambient audio is turned on in the settings.",
      trackerValue = 29
    },
    { id = "s2053", text = "Climb up the rope to exit The Kalphite Cavern.", trackerValue = 30 },
    { id = "s2054", text = "Talk to Ozan or Leela.", trackerValue = 31 },
    {
      id = "s2055",
      text = "Align the sundial to the symbol of Scabaras. (Scarab)",
      trackerValue = 32
    },
    { id = "s2056", text = "Head south-west.", trackerValue = 33 },
    { id = "s2057", text = "Talk to Lady Keli to start a cutscene.", trackerValue = 34 },
    {
      id = "s2058",
      text = "During the cutscene, select any of the options. (Chat ~-~-~)",
      trackerValue = 35
    },
    { id = "s2059", text = "Kill Apep and Heru.", trackerValue = 36 },
    { id = "s2060", text = "Talk to Prince Ali Mirza.", trackerValue = 37 },
    { id = "s2061", text = "Click through the dialogue and watch the cutscene.", trackerValue = 38 },
    { id = "s2062", text = "Talk-to Osman.", trackerValue = 39 },
    { id = "s2063", text = "Quest complete!", trackerValue = 40 }
  },
  spec = "1.0"
}
