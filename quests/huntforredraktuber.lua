return {
  id = "huntforredraktuber",
  title = "Hunt for Red Raktuber",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 45, text = "45 Construction" },
      { skill = "Hunter", level = 45, text = "45 Hunter" },
      { skill = "Thieving", level = 38, text = "38 Thieving" }
    },
    quests = {
      { title = "Cold War" },
      { title = "Sea Slug" }
    }
  },
  itemsRequired = {
    { id = 10595,
      name = "Clockwork suit (also known as penguin suit) or 1 silk, 1 plank and 1 clockwork to make one"
    },
    { id = 950, name = "8 silk" },
    { name = "4 normal planks (Protean does not work)" },
    { id = 1734, name = "1 thread" },
    { name = "Keep 6 inventory spaces free" },
    { name = "Don't wear anything in the hand slot or cape slot" }
  },
  recommended = {
    items = {
      { name = "Clocktower Teleport scrolls for quick access to Larry" },
      { id = 9084,
        name = "Lunar staff or dramen staff for fairy ring teleport to the Snowy Hunter area (DKS), unless you have completed A Fairy Tale III: Battle at Ork's Rift."
      },
      {
        name = "Teleport runes to Ardougne and Yanille Watchtower Teleport or Ring of duelling to Castle Wars or Yanille tablet (from Love Story quest) are also useful."
      },
      { name = "Activated Fremennik Province lodestone" },
      {
        name = "A way to recover run energy, such as resting, an Explorer ring, or (super) energy potions."
      },
      {
        name = "If As a First Resort is completed, the salt-water spring in the Oo'glog spa gives unlimited run energy for up to 24 minutes (the spa in the Anachronia base camp also works)."
      },
      { name = "The Endurance Archaeology relic is another option." },
      {
        name = "It is recommended that you do not take armour or weapons as no combat is involved. Familiars are also not recommended as they cannot be taken into some of the quest areas."
      }
    }
  },
  rewards = {
    other = { "3,000 Construction XP", "2,000 Thieving XP", "1,500 Hunter XP", "Access to the penguin hunting area", "Polar bear to spot each week in Penguin Hide and Seek", "4 aquatically-themed hats" }
  },
  steps = {
    {
      id = "s3894",
      text = "Talk to Larry in the south-west of the Ardougne Zoo and agree to help. (Chat 1-OK)",
      trackerValue = 0
    },
    {
      id = "s3895",
      text = "Go east to the south coast of Witchaven, and inspect one of the giant footprints on the western side of the southern coast.",
      trackerValue = 1
    },
    { id = "s3896", text = "Return to Larry for a cutscene. (Chat 1)", trackerValue = 2 },
    {
      id = "s3897",
      text = "Items needed: Penguin suit, 8 Silk, 4 (regular) Planks and 1 Thread",
      trackerValue = 3
    },
    {
      id = "s3898",
      text = "North-east of Rellekka (north of Fremennik lodestone), travel via the small boat to the Iceberg.",
      trackerValue = 4
    },
    {
      id = "s3899",
      text = "Talk to Larry and make sure you enter the penguin suit. (Chat 1)",
      trackerValue = 5
    },
    { id = "s3900", text = "North-west, investigate the avalanche.", trackerValue = 6 },
    {
      id = "s3901",
      text = "Enter the west room, speak to KGP Interrogator. (Chat 1-1-2-1-3-2-1-3-2-1-2-1)",
      trackerValue = 7
    },
    {
      id = "s3902",
      text = "Talk to captured penguin and note down the three dance emotes.",
      trackerValue = 8
    },
    {
      id = "s3903",
      text = "Search the crate behind you to get a conch shell, puffer, octopus, monkfish, and a ray.",
      trackerValue = 9
    },
    {
      id = "s3904",
      text = "Take note of which headwear the captured penguin is wearing. The fish hat will either be a puffer, octopus, monkfish, or ray fish.",
      trackerValue = 10
    },
    {
      id = "s3905",
      text = "Talk to Ping & Pong. (north-east from interrogation room)",
      trackerValue = 11
    },
    {
      id = "s3906",
      text = "Talk to the KGP Agent by the control panel to the north.",
      trackerValue = 12
    },
    { id = "s3907", text = "Return to Ping & Pong. (Chat 4-5-1-3-4-2-1)", trackerValue = 13 },
    {
      id = "s3908",
      text = "Return to the KGP Agent by the control panel. Sing him the lullaby. (Chat 2)",
      trackerValue = 14
    },
    {
      id = "s3909",
      text = "Operate the control panel. Head north-east into the war room.",
      trackerValue = 15
    },
    { id = "s3910", text = "Talk to any dwarf. (Chat 1)", trackerValue = 16 },
    { id = "s3911", text = "Speak to the dwarf again.", trackerValue = 17 },
    { id = "s3912", text = "Exit war room to get caught.", trackerValue = 18 },
    { id = "s3913", text = "Talk to Larry. Talk again. (Chat 1)", trackerValue = 19 },
    { id = "s3914", text = "Return to the dwarves. (Chat 1)", trackerValue = 20 },
    {
      id = "s3915",
      text = "Talk to them again and give them the supplies to get a toolbox.",
      trackerValue = 21
    },
    {
      id = "s3916",
      text = "Perform practice run on the engine panel north of the dwarves.",
      trackerValue = 22
    },
    { id = "s3917", text = "Wrench -> wirebox.", trackerValue = 23 },
    { id = "s3918", text = "Wire cutter -> wirebox.", trackerValue = 24 },
    { id = "s3919", text = "Wire -> wirebox.", trackerValue = 25 },
    { id = "s3920", text = "Tape -> wirebox.", trackerValue = 26 },
    { id = "s3921", text = "Bellows -> pipe.", trackerValue = 27 },
    { id = "s3922", text = "Click bellows until pressure gauge is in the red.", trackerValue = 28 },
    {
      id = "s3923",
      text = "Turn valve wheel until pressure gauge arrow points straight up in the green.",
      trackerValue = 29
    },
    { id = "s3924", text = "Pull lever.", trackerValue = 30 },
    { id = "s3925", text = "Talk to a dwarf again. (Chat 2)", trackerValue = 31 },
    { id = "s3926", text = "Exit war room to get caught.", trackerValue = 32 },
    { id = "s3927", text = "Talk to Larry. (Chat 1)", trackerValue = 33 },
    { id = "s3928", text = "Northwest, talk to Noodle. (Chat 1)", trackerValue = 34 },
    {
      id = "s3929",
      text = "Re-enter the hideout via the avalanche. Enter first room to the east.",
      trackerValue = 35
    },
    {
      id = "s3930",
      text = "Navigate to the sorting table without being spotted using the picture at the step",
      trackerValue = 36
    },
    {
      id = "s3931",
      text = "Search sorting table to get a telegram. Exit the small room and ensure the door is closed before you move further.",
      trackerValue = 37
    },
    {
      id = "s3932",
      text = "Navigate back out of the office the way you came, without being spotted. Once back in the main hall, exit using the southern door. If you are caught you will lose the item and have to repeat the process.",
      trackerValue = 38
    },
    { id = "s3933", text = "Return to Larry.", trackerValue = 39 },
    { id = "s3934", text = "Exit your penguin suit and talk to Larry.", trackerValue = 40 },
    {
      id = "s3935",
      text = "Items needed: The toolbox, the fish hats, the conch shell, penguin suit",
      trackerValue = 41
    },
    {
      id = "s3936",
      text = "South-east of Yanille just outside the city walls, talk to Larry. (Chat 1)",
      trackerValue = 42
    },
    {
      id = "s3937",
      text = "Enter the penguin suit and wear the fish hat the captured penguin was wearing.",
      trackerValue = 43
    },
    {
      id = "s3938",
      text = "Blow the conch shell, then perform the three emotes.",
      trackerValue = 44
    },
    {
      id = "s3939",
      text = "Talk with a penguin, and they will tell you to report to Captain Marlin.",
      trackerValue = 45
    },
    {
      id = "s3940",
      text = "Climb up the ladder and walk all the way to the east, opening doors along the way.",
      trackerValue = 46
    },
    { id = "s3941", text = "Talk to Captain Marlin.", trackerValue = 47 },
    { id = "s3942", text = "Pick either honest or lie.(Chat ~)", trackerValue = 48 },
    {
      id = "s3943",
      text = "In the brig, walk west and search the hatstand to get an Electric eel, Shark tooth, Crab claw, Seaweed, and a Swordfish.",
      trackerValue = 49
    },
    { id = "s3944", text = "Open the east door.", trackerValue = 50 },
    { id = "s3945", text = "Inspect the engine panel.", trackerValue = 51 },
    { id = "s3946", text = "Crab claw -> wirebox.", trackerValue = 52 },
    { id = "s3947", text = "Shark tooth -> wirebox.", trackerValue = 53 },
    { id = "s3948", text = "Electric eel -> wirebox.", trackerValue = 54 },
    { id = "s3949", text = "Seaweed -> wirebox.", trackerValue = 55 },
    { id = "s3950", text = "Pufferfish -> pipe.", trackerValue = 56 },
    { id = "s3951", text = "Click pufferfish until arrow is in the red.", trackerValue = 57 },
    {
      id = "s3952",
      text = "Octopus -> valve wheel (repeat until arrow is pointing straight up).",
      trackerValue = 58
    },
    { id = "s3953", text = "Swordfish -> lever.", trackerValue = 59 },
    { id = "s3954", text = "Pull the lever.", trackerValue = 60 },
    {
      id = "s3955",
      text = "Talk to Chuck towards the east side of the island to leave the island and get a cutscene.",
      trackerValue = 61
    },
    { id = "s3956", text = "Quest complete!", trackerValue = 62 }
  },
  spec = "1.0"
}
