return {
  id = "hopespears_will",
  title = "Hopespears Will",
  members = true,
  questPoints = 0,
  requirements = {
    other = {
      { text = "(QuestRequirement — unsupported)" },
    },
    quests = {
      { title = "Desert Treasure" },
      { title = "Fairytale II Cure A Queen" },
      { title = "Land Of The Goblins" },
    },
    skills = {
      { level = 50, skill = "Prayer" },
    },
  },
  itemsRequired = {
    { id = 552, name = "Ghostspeak amulet" },
    { id = 4657, name = "Ring of Visibility" },
    { name = "Goblin potion" },
    { id = 9084, name = "Dramen or lunar staff" },
    {
      id = -1,
      name = "Food and potions to defeat 5 enemies without armour, weapons, or magic",
      quantity = -1,
    },
  },
  recommended = {
    items = {
      { id = 11794, name = "Plain of mud sphere or charged Skills necklace" },
      { id = -1, name = "90+ combat", quantity = -1 },
    },
  },
  rewards = { questPoints = 0, experience = {}, other = { "38750 Prayer XP" } },
  sections = {
    {
      requirements = {
        { name = "Goblin potion" },
        { id = 4657, name = "Ring of Visibility" },
        { id = 552, name = "Ghostspeak amulet" },
        {
          id = -1,
          name = "Food and potions to defeat 5 enemies without armour, weapons, or magic",
          quantity = -1,
        },
      },
      recommended = {
        { name = "Plain of mud sphere or charged Skills necklace" },
      },
      steps = {
        "goToGoblinCave",
        "drinkGoblinPotion",
        "goDownStairsAfterStart",
        "openCryptDoorAfterStart",
        "talkToGhost",
        "defeatSnothead",
        "defeatSnailfeet",
        "defeatMosschin",
        "defeatRedeyes",
        "defeatStrongbones",
      },
      name = "Obtaining the Goblin Bones",
    },
    {
      requirements = {
        { name = "Dramen or lunar staff" },
        { name = "Snothead bones" },
        { name = "Snailfeet bones" },
        { name = "Mosschin bones" },
        { name = "Redeyes bones" },
        { name = "Strongbones bones" },
      },
      steps = { "goToYubiusk", "burySnothead", "burySnailfeet", "buryMosschin", "buryRedeyes", "buryStrongbones" },
      name = "Freeing the Goblin Souls",
    },
  },
  shared = {
    buryBones = {
      rules = {
        {
          id = "burySnothead",
          when = {
            {
              ["not"] = { eq = 1, varbit = "HOPESPEAR_PRIEST_1" },
            },
          },
        },
        {
          id = "burySnailfeet",
          when = {
            {
              ["not"] = { eq = 1, varbit = "HOPESPEAR_PRIEST_2" },
            },
          },
        },
        {
          id = "buryMosschin",
          when = {
            {
              ["not"] = { eq = 1, varbit = "HOPESPEAR_PRIEST_3" },
            },
          },
        },
        {
          id = "buryRedeyes",
          when = {
            {
              ["not"] = { eq = 1, varbit = "HOPESPEAR_PRIEST_4" },
            },
          },
        },
        {
          id = "buryStrongbones",
          when = {
            {
              ["not"] = { eq = 1, varbit = "HOPESPEAR_PRIEST_5" },
            },
          },
        },
        { id = "goToYubiusk", when = {} },
      },
    },
    defeatGoblins = {
      rules = {
        {
          id = "defeatSnothead",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST1" },
          },
        },
        {
          id = "defeatSnailfeet",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST2" },
          },
        },
        {
          id = "defeatMosschin",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST3" },
          },
        },
        {
          id = "defeatRedeyes",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST4" },
          },
        },
        {
          id = "defeatStrongbones",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST5" },
          },
        },
        {
          id = "pickUpSnotheadBone",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pickUpSnailfeetBone",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pickUpMosschinBone",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pickUpRedeyesBone",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pickUpStrongbonesBone",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "sayNameSnothead",
          when = {
            {
              ["not"] = {
                any = {
                  { UNSUPPORTED = true },
                  { eq = 1, varbit = "HOPESPEAR_PRIEST_1" },
                },
              },
            },
          },
        },
        {
          id = "sayNameSnailfeet",
          when = {
            {
              ["not"] = {
                any = {
                  { UNSUPPORTED = true },
                  { eq = 1, varbit = "HOPESPEAR_PRIEST_2" },
                },
              },
            },
          },
        },
        {
          id = "sayNameMosschin",
          when = {
            {
              ["not"] = {
                any = {
                  { UNSUPPORTED = true },
                  { eq = 1, varbit = "HOPESPEAR_PRIEST_3" },
                },
              },
            },
          },
        },
        {
          id = "sayNameRedeyes",
          when = {
            {
              ["not"] = {
                any = {
                  { UNSUPPORTED = true },
                  { eq = 1, varbit = "HOPESPEAR_PRIEST_4" },
                },
              },
            },
          },
        },
        {
          id = "sayNameStrongbones",
          when = {
            {
              ["not"] = {
                any = {
                  { UNSUPPORTED = true },
                  { eq = 1, varbit = "HOPESPEAR_PRIEST_5" },
                },
              },
            },
          },
        },
        { id = "openCryptDoor", when = {} },
      },
    },
  },
  stepDefs = {
    buryMosschin = {
      id = "buryMosschin",
      requires = {
        { name = "Mosschin bones" },
      },
      text = "Bury Mosschin's bone.",
    },
    buryRedeyes = {
      id = "buryRedeyes",
      requires = {
        { name = "Redeyes bones" },
      },
      text = "Bury Redeyes' bone.",
    },
    burySnailfeet = {
      id = "burySnailfeet",
      requires = {
        { name = "Snailfeet bones" },
      },
      text = "Bury Snailfeet's bone.",
    },
    burySnothead = {
      id = "burySnothead",
      requires = {
        { name = "Snothead bones" },
      },
      text = "Bury Snothead's bone.",
    },
    buryStrongbones = {
      id = "buryStrongbones",
      requires = {
        { name = "Strongbones bones" },
      },
      text = "Bury Strongbones' bone.",
    },
    confirmGoblin = { id = "confirmGoblin", text = "Confirm to become a goblin. Your selection doesn't matter." },
    defeatMosschin = {
      id = "defeatMosschin",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST3" },
      },
      substeps = {
        { id = "sayNameMosschin" },
        { id = "pickUpMosschinBone" },
      },
      text = "Defeat Mosschin WITHOUT using weapons, armour, or magic. He attacks using melee and magic.",
    },
    defeatRedeyes = {
      id = "defeatRedeyes",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST4" },
      },
      substeps = {
        { id = "sayNameRedeyes" },
        { id = "pickUpRedeyesBone" },
      },
      text = "Defeat Redeyes WITHOUT using weapons, armour, or magic. He attacks using melee and magic, and lowers your attack, strength, and defence.",
    },
    defeatSnailfeet = {
      id = "defeatSnailfeet",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST2" },
      },
      substeps = {
        { id = "sayNameSnailfeet" },
        { id = "pickUpSnailfeetBone" },
      },
      text = "Defeat Snailfeet WITHOUT using weapons, armour, or magic. He attacks using melee and range.",
    },
    defeatSnothead = {
      id = "defeatSnothead",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST1" },
      },
      substeps = {
        { id = "sayNameSnothead" },
        { id = "pickUpSnotheadBone" },
      },
      text = "Defeat Snothead WITHOUT using weapons, armour, or magic. He attacks using melee.",
    },
    defeatStrongbones = {
      id = "defeatStrongbones",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST5" },
      },
      substeps = {
        { id = "sayNameStrongbones" },
        { id = "pickUpStrongbonesBone" },
      },
      text = "Defeat Strongbones WITHOUT using weapons, armour, or magic. He attacks using all 3 combat styles, lowers your attack, strength and defence. Ignore the level 29 Skoblins he spawns.",
    },
    drinkGoblinPotion = {
      id = "drinkGoblinPotion",
      requires = {
        { name = "Goblin potion" },
      },
      substeps = {
        { id = "confirmGoblin" },
      },
      text = "Drink the goblin potion.",
    },
    goDownStairs = {
      id = "goDownStairs",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2581, 9853, 0 }, kind = "object", name = "LOTG_GOBLIN_STAIRCASE" },
      },
      requires = {
        { id = 4657, name = "Ring of Visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Go down the stairs to the goblin temple. WARNING: If you equip your items too early, you will turn back to human!",
    },
    goDownStairsAfterStart = {
      id = "goDownStairsAfterStart",
      highlights = {
        { coords = { 2581, 9853, 0 }, kind = "object", name = "LOTG_GOBLIN_STAIRCASE" },
      },
      substeps = {
        { id = "goDownStairs" },
      },
      text = "Go down the stairs to the goblin temple.",
    },
    goToGoblinCave = {
      id = "goToGoblinCave",
      highlights = {
        { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
      },
      requires = {
        { name = "Goblin potion" },
        { id = 4657, name = "Ring of Visibility" },
        { id = 552, name = "Ghostspeak amulet" },
        {
          id = -1,
          name = "Food and potions to defeat 5 enemies without armour, weapons, or magic",
          quantity = -1,
        },
      },
      substeps = {
        { id = "goToGoblinCaveAfterStart" },
      },
      text = "Enter the Goblin Cave next to the Fishing Guild. A plain of mud sphere will teleport you inside the cave.",
    },
    goToGoblinCaveAfterStart = {
      id = "goToGoblinCaveAfterStart",
      highlights = {
        { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
      },
      requires = {
        { name = "Goblin potion" },
        {
          id = -1,
          name = "Food and potions to defeat 5 enemies without armour, weapons, or magic",
          quantity = -1,
        },
      },
      text = "Enter the Goblin Cave next to the Fishing Guild. A plain of mud sphere will teleport you inside the cave.",
    },
    goToYubiusk = {
      id = "goToYubiusk",
      requires = {
        { name = "Snothead bones" },
        { name = "Snailfeet bones" },
        { name = "Mosschin bones" },
        { name = "Redeyes bones" },
        { name = "Strongbones bones" },
      },
      text = "Take all five bones to Yu'Biusk. You must get there via fairy ring BLQ.",
    },
    openCryptDoor = {
      id = "openCryptDoor",
      highlights = {
        { coords = { 3744, 4332, 0 }, kind = "object", name = "LOTG_TEMPLE_HUGE_DOOR" },
      },
      requires = {
        { id = 4657, name = "Ring of Visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Enter the door to the crypt. Don't equip your items yet!",
    },
    openCryptDoorAfterStart = {
      id = "openCryptDoorAfterStart",
      highlights = {
        { coords = { 3744, 4332, 0 }, kind = "object", name = "LOTG_TEMPLE_HUGE_DOOR" },
      },
      substeps = {
        { id = "openCryptDoor" },
      },
      text = "Enter the door to the crypt.",
    },
    pickUpMosschinBone = {
      id = "pickUpMosschinBone",
      requires = {
        { name = "Mosschin bones" },
      },
      text = "Pick up Mosschin's bone from the ground.",
    },
    pickUpRedeyesBone = {
      id = "pickUpRedeyesBone",
      requires = {
        { name = "Redeyes bones" },
      },
      text = "Pick up Redeyes's bone from the ground.",
    },
    pickUpSnailfeetBone = {
      id = "pickUpSnailfeetBone",
      requires = {
        { name = "Snailfeet bones" },
      },
      text = "Pick up Snailfeet's bone from the ground.",
    },
    pickUpSnotheadBone = {
      id = "pickUpSnotheadBone",
      requires = {
        { name = "Snothead bones" },
      },
      text = "Pick up Snothead's bone from the ground.",
    },
    pickUpStrongbonesBone = {
      id = "pickUpStrongbonesBone",
      requires = {
        { name = "Strongbones bones" },
      },
      text = "Pick up Strongbones's bone from the ground.",
    },
    sayNameMosschin = {
      id = "sayNameMosschin",
      dialog = { "Mosschin." },
      highlights = {
        { coords = { 3738, 4389, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE3" },
      },
      text = "Unequip all weapons and armour (the ring of visibility and ghostspeak amulet can stay on but you MUST unequip Morytania legs). Say Mosschin's name at the north-west grave.",
    },
    sayNameRedeyes = {
      id = "sayNameRedeyes",
      dialog = { "Redeyes." },
      highlights = {
        { coords = { 3746, 4389, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE4" },
      },
      text = "Unequip all weapons and armour (the ring of visibility and ghostspeak amulet can stay on but you MUST unequip Morytania legs). Say Redeyes's name at the north-east grave.",
    },
    sayNameSnailfeet = {
      id = "sayNameSnailfeet",
      dialog = { "Snailfeet." },
      highlights = {
        { coords = { 3746, 4385, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE2" },
      },
      text = "Unequip all weapons and armour (the ring of visibility and ghostspeak amulet can stay on but you MUST unequip Morytania legs). Say Snailfeet's name at the south-east grave.",
    },
    sayNameSnothead = {
      id = "sayNameSnothead",
      dialog = { "Snothead." },
      highlights = {
        { coords = { 3738, 4385, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE1" },
      },
      text = "Unequip all weapons and armour (the ring of visibility and ghostspeak amulet can stay on but you MUST unequip Morytania legs). Say Snothead's name at the south-west grave.",
    },
    sayNameStrongbones = {
      id = "sayNameStrongbones",
      dialog = { "Strongbones." },
      highlights = {
        { coords = { 3742, 4393, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE5" },
      },
      text = "Unequip all weapons and armour (the ring of visibility and ghostspeak amulet can stay on but you MUST unequip Morytania legs). Say Strongbones's name at the north grave.",
    },
    talkToGhost = {
      id = "talkToGhost",
      dialog = { "Why are you here?", "I visited Yu'biusk.", "It was a wasteland.", "What favour?", "Yes." },
      highlights = {
        { coords = { 3742, 4389, 0 }, kind = "npc", name = "LOTG_HOPESPEAR_THERE" },
      },
      requires = {
        { id = 4657, name = "Ring of Visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Equip your ring and ghostspeak item and talk to the ghost in the crypt.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "confirmGoblin",
          when = {
            { widget = { "select your goblin" } },
          },
        },
        {
          id = "talkToGhost",
          when = {
            { box = { 3712, 4352, 3775, 4415, 0 } },
          },
        },
        {
          id = "openCryptDoor",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        {
          id = "goDownStairs",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
              },
            },
          },
        },
        {
          id = "drinkGoblinPotion",
          when = {
            { box = { 2560, 9792, 2623, 9855, 0 } },
          },
        },
        { id = "goToGoblinCave", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          ["goto"] = "buryBones",
          when = {
            {
              all = {
                { box = { 3520, 4352, 3583, 4415, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_1" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_2" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_3" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_4" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_5" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToYubiusk",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_1" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_2" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_3" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_4" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "HOPESPEAR_PRIEST_5" },
                  },
                },
              },
            },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { widget = { "select your goblin" } },
          },
        },
        {
          ["goto"] = "defeatGoblins",
          when = {
            { box = { 3712, 4352, 3775, 4415, 0 } },
          },
        },
        {
          id = "openCryptDoorAfterStart",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        {
          id = "goDownStairsAfterStart",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
              },
            },
          },
        },
        {
          id = "drinkGoblinPotion",
          when = {
            { box = { 2560, 9792, 2623, 9855, 0 } },
          },
        },
        { id = "goToGoblinCaveAfterStart", when = {} },
      },
      trackerValue = 1,
    },
  },
  spec = "1.0",
}
