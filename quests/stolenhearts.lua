return {
  id = "stolenhearts",
  title = "Stolen Hearts",
  members = false,
  questPoints = 3,
  recommended = {
    items = {
      { name = "For lower levels: Some food and iron armor or better." }
    }
  },
  enemies = {
    { name = "2 Skulls mercenaries (level 2)" },
    { name = "Mercenary Joe (level 2)" }
  },
  rewards = {
    other = { "250 combat XP lamp", "250 Agility XP lamp from Osman (members)", "250 Thieving XP lamp from Osman (members)", "250 Constitution XP lamp", "2,500 coins", "Talk to Khnum in Draynor jail for 4 thief titles" }
  },
  steps = {
    {
      id = "s7906",
      text = "Speak to Ozan in the northern part of Draynor Village. He is south of the potter near the water pump (Chat OK)",
      trackerValue = 0
    },
    {
      id = "s7907",
      text = "In the house to the west, click on the trapdoor. (Chat 3)",
      trackerValue = 1
    },
    { id = "s7908", text = "Talk to Khnum. (Chat 2-~-~-~-1)", trackerValue = 2 },
    {
      id = "s7909",
      text = "Talk to Ozan (dismiss any followers first). (Chat 1-1)",
      trackerValue = 3
    },
    {
      id = "s7910",
      text = "Follow Khnum. Ozan will warn of getting too close or too far.",
      trackerValue = 4
    },
    { id = "s7911", text = "Click on the door Khnum went through.", trackerValue = 5 },
    { id = "s7912", text = "Talk to Khnum. (Chat 4-3-3)", trackerValue = 6 },
    { id = "s7913", text = "Head south of the headquarters towards the river.", trackerValue = 7 },
    {
      id = "s7914",
      text = "Click on a Skulls mercenary or Mercenary Joe, and complete the dialogue until the mercenaries attack you.",
      trackerValue = 8
    },
    { id = "s7915", text = "Kill the mercenaries and pick up the Ransom note.", trackerValue = 9 },
    {
      id = "s7916",
      text = "Talk to Leela and remember the passphrase she gives you as you will need it later.",
      trackerValue = 10
    },
    { id = "s7917", text = "Agree to travel with Ozan to Al Kharid. (Chat 1)", trackerValue = 11 },
    {
      id = "s7918",
      text = "Home Teleport to Al Kharid (If you have the Lodestone unlocked, you must home teleport so Ozan follows you).",
      trackerValue = 12
    },
    {
      id = "s7919",
      text = "Head South into the palace and talk to the Palace guard.",
      trackerValue = 13
    },
    {
      id = "s7920",
      text = "Head northeast of the city to the Crafting shop, and climb the steps inside.",
      trackerValue = 14
    },
    { id = "s7921", text = "Climb the ladder.", trackerValue = 15 },
    { id = "s7922", text = "Walk across the plank to the south.", trackerValue = 16 },
    { id = "s7923", text = "Slide down the awning to the south.", trackerValue = 17 },
    {
      id = "s7924",
      text = "Head inside the room to the north, and then walk across the washing line to west.",
      trackerValue = 18
    },
    { id = "s7925", text = "Climb the ladder to the west.", trackerValue = 19 },
    { id = "s7926", text = "Cross the planks to the west.", trackerValue = 20 },
    { id = "s7927", text = "Head west and climb the ladder.", trackerValue = 21 },
    { id = "s7928", text = "Jump from the scaffold to the west.", trackerValue = 22 },
    { id = "s7929", text = "Climb down the rug to the south.", trackerValue = 23 },
    { id = "s7930", text = "Swing across the wooden frame to the west.", trackerValue = 24 },
    { id = "s7931", text = "Jump from the scaffold to the south.", trackerValue = 25 },
    { id = "s7932", text = "Bounce on the awning south.", trackerValue = 26 },
    { id = "s7933", text = "Climb up the brickwork.", trackerValue = 27 },
    {
      id = "s7934",
      text = "\"Leave it to Ozan\" on the flagpole, and then shimmy across the rope.",
      trackerValue = 28
    },
    { id = "s7935", text = "\"Climb up brickwork\" to activate a cutscene.", trackerValue = 29 },
    { id = "s7936", text = "After the cutscene, climb up the brickwork.", trackerValue = 30 },
    {
      id = "s7937",
      text = "Head south and \"Break in\" through the skylight. Don't log out once inside, or you will respawn outside the palace.",
      trackerValue = 31
    },
    { id = "s7938", text = "Open either of the chests and read the scroll.", trackerValue = 32 },
    { id = "s7939", text = "Kharid-ib", trackerValue = 33 },
    { id = "s7940", text = "Inspect the Het scales.", trackerValue = 34 },
    {
      id = "s7941",
      text = "You have exactly two weighings to determine which is the heaviest weight.",
      trackerValue = 35
    },
    { id = "s7942", text = "The heaviest weight will always be random.", trackerValue = 36 },
    {
      id = "s7943",
      text = "Drag two sets of three weights onto both sides of the scale and click the central green gem to weigh.",
      trackerValue = 37
    },
    {
      id = "s7944",
      text = "If one of the sides is heavier, you know the heaviest weight is part of the 3 weights that went down. Put one of those weights on the left side and one weight on the right side of the scale, the last one in the bottom row and click the green gem again. If either side went down you know the heaviest weight. If they are equal you know it's the one you put back in the bottom row.",
      trackerValue = 38
    },
    {
      id = "s7945",
      text = "If both sides were of equal weight, you know the remaining 3 weights in the bottom row are the heaviest. Put one of those weights on the left side and one weight on the right side of the scale, the last one in the bottom row and click the green gem again. If either side went down you know the heaviest weight. If they are equal you know it's the one you put back in the bottom row.",
      trackerValue = 39
    },
    {
      id = "s7946",
      text = "Once you've determined the heaviest weight drag it onto the backpack icon to grab it.",
      trackerValue = 40
    },
    { id = "s7947", text = "\"Place weight\" on the Kharid-ib display.", trackerValue = 41 },
    {
      id = "s7948",
      text = "Tell Osman the passphrase that was obtained from Leela. If you don't remember it, try all options as if you get it wrong enough times Osman will say the passphrase anyway.",
      trackerValue = 42
    },
    {
      id = "s7949",
      text = "During the cutscene, choose either option. (Chat ~)",
      trackerValue = 43
    },
    { id = "s7950", text = "Quest complete!", trackerValue = 44 }
  },
  spec = "1.0"
}
