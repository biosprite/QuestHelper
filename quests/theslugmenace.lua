return {
  id = "the_slug_menace",
  title = "The Slug Menace",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "QUEST_SLUG2" },
  requirements = {
    quests = {
      { title = "Wanted" },
      { title = "Sea Slug" },
    },
    skills = {
      { level = 30, skill = "Crafting" },
      { level = 30, skill = "Runecrafting" },
      { level = 30, skill = "Slayer" },
      { level = 30, skill = "Thieving" },
    },
  },
  recommended = {
    items = {
      { id = 14759, name = "Teleport near Air Altar" },
      { id = 14806, name = "Teleport near Earth Altar" },
      { id = 2566, name = "Teleport near Fire Altar" },
      { name = "Teleport near Water Altar" },
      { id = 14759, name = "Teleport near Mind Altar" },
    },
  },
  enemies = {
    { name = "Slug Prince (level 62) (can only be hurt by melee)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "3500 Runecraft XP",
      "3500 Crafting XP",
      "3500 Thieving XP",
      "Ability to purchase and equip Proselyte equipment.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 9681, name = "Commorb (can get another from Sir Tiffy)" },
      },
      steps = { "talkToTiffy" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 9681, name = "Commorb v2" },
      },
      steps = {
        "talkToNiall",
        "talkToMaledict",
        "talkToHobb",
        "talkToHolgart",
        "talkToNiall2",
        "enterDungeon",
        "pushFalseWall",
        "tryToOpenImposingDoor",
        "scanWithComm",
        "pickUpDeadSlug",
      },
      name = "Investigating",
    },
    {
      requirements = {
        { id = 9682, name = "Door transcription" },
        { id = 9681, name = "Commorb v2" },
        { id = 9683, name = "Dead sea slug" },
        { id = 1941, name = "Swamp paste" },
        { id = 1755, name = "Chisel" },
        { name = "Rune/pure essence, 15 to be safe", quantity = 5 },
        { name = "Access to the Air, Water, Earth, Fire, and Mind runecrafting altars" },
      },
      steps = {
        "talkToJorral",
        "talkToNiall3",
        "talkToMaledict2",
        "searchMayorsDesk",
        "talkToLovecraft",
        "talkToNiall4",
        "useSwampPasteOnFragments",
        "talkToJeb",
        "talkToBailey",
        "useGlueOnFragment",
        "solvePuzzle",
        "useEmptyRunes",
      },
      name = "Uncovering the truth",
    },
    {
      requirements = {
        { id = -1, name = "Melee weapon to fight the Slug Prince", quantity = -1 },
        { id = 556, name = "Air rune" },
        { id = 555, name = "Water rune" },
        { id = 557, name = "Earth rune" },
        { id = 554, name = "Fire rune" },
        { id = 558, name = "Mind rune" },
        { id = 9681, name = "Commorb v2" },
      },
      steps = { "enterDungeonAgain", "enterWallAgain", "useEmptyRunesOnDoor", "killSlugPrince", "reportBackToTiffy" },
      name = "Facing the prince",
    },
  },
  stepDefs = {
    enterDungeon = {
      id = "enterDungeon",
      dialog = { "That's enough for now." },
      highlights = {
        { coords = { 2696, 3283, 0 }, kind = "object", name = "SLUG2_RUIN_ENTRANCE" },
      },
      text = "Enter the old ruin entrance west of Witchaven.",
    },
    enterDungeonAgain = {
      id = "enterDungeonAgain",
      highlights = {
        { coords = { 2696, 3283, 0 }, kind = "object", name = "SLUG2_RUIN_ENTRANCE" },
      },
      requires = {
        { id = -1, name = "Melee weapon to fight the Slug Prince", quantity = -1 },
        { id = 556, name = "Air rune" },
        { id = 555, name = "Water rune" },
        { id = 557, name = "Earth rune" },
        { id = 554, name = "Fire rune" },
        { id = 558, name = "Mind rune" },
      },
      text = "Prepare to fight the Slug Prince (level 62). Only melee can hurt it. Then, enter the old ruin entrance west of Witchaven.",
    },
    enterWallAgain = {
      id = "enterWallAgain",
      highlights = {
        { coords = { 2701, 9688, 0 }, kind = "object", name = "SLUG2_HIDDEN_ENTRANCE" },
      },
      text = "Enter the wall just east of where you come down.",
    },
    killSlugPrince = {
      id = "killSlugPrince",
      highlights = {
        { coords = { 2351, 5093, 0 }, kind = "npc", name = "SLUG2_THE_SLUG_PRINCE" },
      },
      text = "Kill the Slug Prince. Only melee can hurt it.",
    },
    pickUpDeadSlug = {
      id = "pickUpDeadSlug",
      requires = {
        { id = 9683, name = "Dead sea slug" },
      },
      text = "Pick up the dead sea slug next to the imposing door.",
    },
    pushFalseWall = {
      id = "pushFalseWall",
      highlights = {
        { coords = { 2701, 9688, 0 }, kind = "object", name = "SLUG2_HIDDEN_ENTRANCE" },
      },
      text = "Push the wall just east of where you come down.",
    },
    reportBackToTiffy = {
      id = "reportBackToTiffy",
      dialog = { "Slug Menace." },
      highlights = {
        { coords = { 2996, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      text = "Report back to Sir Tiffy Cashien in Falador Park.",
    },
    scanWithComm = {
      id = "scanWithComm",
      requires = {
        { id = 9681, name = "Commorb (can get another from Sir Tiffy)" },
      },
      text = "Try scanning with the commorb.",
    },
    searchMayorsDesk = {
      id = "searchMayorsDesk",
      highlights = {
        { coords = { 2709, 3294, 0 }, kind = "object", name = "SLUG2_MAYORS_DESK" },
      },
      text = "Search the study desk in the Mayor's house for a page.",
    },
    solvePuzzle = { id = "solvePuzzle", text = "Click the boxes to move the pieces to the correct spots." },
    talkToBailey = {
      id = "talkToBailey",
      highlights = {
        { coords = { 2764, 3275, 0 }, kind = "npc", name = "BAILEY" },
      },
      requires = {
        { id = 9683, name = "Dead sea slug" },
      },
      text = "Talk to Bailey on the Fishing Platform.",
    },
    talkToHobb = {
      id = "talkToHobb",
      dialog = { "I'm just looking around.", "Nothing at the moment thanks." },
      highlights = {
        { coords = { 2709, 3291, 0 }, kind = "npc", name = "SLUG2_HOBB_STAGE2" },
      },
      text = "Talk to Mayor Hobb in north west Witchaven.",
    },
    talkToHolgart = {
      id = "talkToHolgart",
      dialog = { "Nothing at the moment thanks." },
      highlights = {
        { coords = { 2721, 3304, 0 }, kind = "tile" },
      },
      text = "Talk to Holgart north of Witchaven.",
    },
    talkToJeb = {
      id = "talkToJeb",
      highlights = {
        { coords = { 2721, 3304, 0 }, kind = "npc", name = "SLUG2_JEB_STAGE2" },
      },
      requires = {
        { id = 9683, name = "Dead sea slug" },
      },
      text = "Talk to Jeb north of Witchaven to travel to the Fishing Platform.",
    },
    talkToJorral = {
      id = "talkToJorral",
      dialog = { "Translations" },
      highlights = {
        { coords = { 2436, 3347, 0 }, kind = "npc", name = "MAKINGHISTORY_JORRAL" },
      },
      requires = {
        { id = 9682, name = "Door transcription" },
        { id = 9083, name = "Necklace of Passage" },
      },
      text = "Talk to Jorral north of West Ardougne.",
    },
    talkToLovecraft = {
      id = "talkToLovecraft",
      highlights = {
        { coords = { 2734, 3291, 0 }, kind = "npc", name = "SLUG2_LOVECRAFT" },
      },
      text = "Talk to Ezekial Lovecraft in the fishing shop in east Witchaven for a page.",
    },
    talkToMaledict = {
      id = "talkToMaledict",
      dialog = { "That's enough for now." },
      highlights = {
        { coords = { 2724, 3283, 0 }, kind = "npc", name = "SLUG2_MALEDICT_STAGE1" },
      },
      text = "Talk to Brother Maledict in the church.",
    },
    talkToMaledict2 = {
      id = "talkToMaledict2",
      highlights = {
        { coords = { 2724, 3283, 0 }, kind = "npc", name = "SLUG2_MALEDICT_STAGE1" },
      },
      text = "Talk to Brother Maledict in the church.",
    },
    talkToNiall = {
      id = "talkToNiall",
      dialog = { "Who are the important people in Witchaven?", "Nothing at the moment thanks." },
      highlights = {
        { coords = { 2739, 3311, 0 }, kind = "npc", name = "SLUG2_ONIALL_STAGE1" },
      },
      text = "Talk to Col. O'Niall on the pier in Witchaven, east of Ardougne.",
    },
    talkToNiall2 = {
      id = "talkToNiall2",
      highlights = {
        { coords = { 2739, 3311, 0 }, kind = "npc", name = "SLUG2_ONIALL_STAGE1" },
      },
      text = "Return to Col. O'Niall on the pier in Witchaven.",
    },
    talkToNiall3 = {
      id = "talkToNiall3",
      highlights = {
        { coords = { 2739, 3311, 0 }, kind = "npc", name = "SLUG2_ONIALL_STAGE1" },
      },
      text = "Return to Col. O'Niall on the pier in Witchaven.",
    },
    talkToNiall4 = {
      id = "talkToNiall4",
      highlights = {
        { coords = { 2739, 3311, 0 }, kind = "npc", name = "SLUG2_ONIALL_STAGE2" },
      },
      text = "Talk to Col. O'Niall on the pier in Witchaven for a page.",
    },
    talkToTiffy = {
      id = "talkToTiffy",
      dialog = { "Do you have any jobs for me yet?" },
      highlights = {
        { coords = { 2996, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      requires = {
        { id = 9681, name = "Commorb (can get another from Sir Tiffy)" },
      },
      text = "Talk to Sir Tiffy Cashien in Falador Park.",
    },
    tryToOpenImposingDoor = {
      id = "tryToOpenImposingDoor",
      highlights = {
        { coords = { 2351, 5093, 0 }, kind = "object", name = "SLUG2_CAVE_DOORS_CLOSED" },
      },
      requires = {
        { id = 9681, name = "Commorb v2" },
      },
      text = "Follow the path until you reach an imposing door, and try opening it. After, try scanning with the commorb v2.",
    },
    useEmptyRunes = {
      id = "useEmptyRunes",
      requires = {
        { id = 9684, name = "Page 1" },
        { id = 9685, name = "Page 2" },
        { id = 9686, name = "Page 3" },
        { name = "Rune or Pure Essence" },
        { id = 1755, name = "Chisel" },
      },
      text = "Right-click each page to turn rune/pure essence into empty runes. Take each empty rune and use it on its respective Runecrafting Altar. Bring extra essence (~10 extra) as it is possible to accidentally destroy the essence upon creation.",
    },
    useEmptyRunesOnDoor = {
      id = "useEmptyRunesOnDoor",
      highlights = {
        { coords = { 2351, 5093, 0 }, kind = "object", name = "SLUG2_CAVE_DOORS_CLOSED" },
      },
      requires = {
        { id = 556, name = "Air rune" },
        { id = 555, name = "Water rune" },
        { id = 557, name = "Earth rune" },
        { id = 554, name = "Fire rune" },
        { id = 558, name = "Mind rune" },
      },
      text = "Use the runes on the imposing doors at the end of the path.",
    },
    useGlueOnFragment = {
      id = "useGlueOnFragment",
      requires = {
        { id = 9680, name = "Sea slug glue" },
        { id = 9687, name = "Fragment 1" },
      },
      text = "Use the slug glue on one of the fragments.",
    },
    useSwampPasteOnFragments = {
      id = "useSwampPasteOnFragments",
      requires = {
        { id = 1941, name = "Swamp paste" },
        { id = 9687, name = "Fragment 1" },
        { id = 9688, name = "Fragment 2" },
        { id = 9689, name = "Fragment 3" },
      },
      text = "Use some swamp paste on one of the page fragments.",
    },
  },
  steps = {
    { id = "talkToTiffy", trackerValue = 0 },
    { id = "talkToNiall", trackerValue = 1 },
    {
      rules = {
        {
          id = "talkToNiall2",
          when = {
            { eq = 7, varbit = "SLUG2_NPC_ALLTRACK" },
          },
        },
        {
          id = "talkToHolgart",
          when = {
            {
              all = {
                { eq = 1, varbit = "SLUG2_NPC_TRACK3" },
                { eq = 1, varbit = "SLUG2_NPC_TRACK2" },
              },
            },
          },
        },
        {
          id = "talkToHobb",
          when = {
            { eq = 1, varbit = "SLUG2_NPC_TRACK3" },
          },
        },
        { id = "talkToMaledict", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "tryToOpenImposingDoor",
          when = {
            { box = { 2304, 5059, 2377, 5124, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2701, 9688, 0 }, kind = "object", name = "SLUG2_HIDDEN_ENTRANCE" },
          },
          text = "Enter the secret room.",
          when = {
            {
              all = {
                { box = { 2691, 9665, 2749, 9720, 0 } },
                { eq = 1, varbit = "SLUG2_DOORBIT" },
              },
            },
          },
        },
        {
          id = "pushFalseWall",
          when = {
            { box = { 2691, 9665, 2749, 9720, 0 } },
          },
        },
        { id = "enterDungeon", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToJorral",
          when = {
            {
              any = {
                { has = 9683 },
                { eq = 1, varbit = "SLUG2_HAVESLUG" },
              },
            },
          },
        },
        { id = "pickUpDeadSlug", when = {} },
      },
      trackerValue = 4,
    },
    { id = "talkToNiall3", trackerValue = 5 },
    { id = "talkToNiall3", trackerValue = 6 },
    { id = "talkToMaledict2", trackerValue = 7 },
    {
      highlights = {
        { coords = { 2724, 3283, 0 }, kind = "npc", name = "SLUG2_MALEDICT_STAGE2" },
      },
      text = "Talk to Brother Maledict in the church.",
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "useSwampPasteOnFragments",
          when = {
            { eq = 1, varbit = "SLUG2_TORNPAGES" },
          },
        },
        {
          id = "talkToNiall4",
          when = {
            {
              all = {
                { has = 9684 },
                { has = 9685 },
              },
            },
          },
        },
        {
          id = "talkToLovecraft",
          when = {
            { has = 9684 },
          },
        },
        { id = "searchMayorsDesk", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "talkToBailey",
          when = {
            { box = { 2760, 3271, 2795, 3293, 0 } },
          },
        },
        { id = "talkToJeb", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "killSlugPrince",
          when = {
            {
              all = {
                { box = { 2304, 5059, 2377, 5124, 0 } },
                { eq = 31, varbit = "SLUG2_USED_RUNES" },
              },
            },
          },
        },
        {
          id = "useEmptyRunesOnDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 556 },
                    { eq = 1, varbit = "SLUG2_USED_AIR_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 557 },
                    { eq = 1, varbit = "SLUG2_USED_EARTH_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 554 },
                    { eq = 1, varbit = "SLUG2_USED_FIRE_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 558 },
                    { eq = 1, varbit = "SLUG2_USED_MIND_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 555 },
                    { eq = 1, varbit = "SLUG2_USED_WATER_RUNE" },
                  },
                },
                { box = { 2304, 5059, 2377, 5124, 0 } },
              },
            },
          },
        },
        {
          id = "enterWallAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 556 },
                    { eq = 1, varbit = "SLUG2_USED_AIR_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 557 },
                    { eq = 1, varbit = "SLUG2_USED_EARTH_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 554 },
                    { eq = 1, varbit = "SLUG2_USED_FIRE_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 558 },
                    { eq = 1, varbit = "SLUG2_USED_MIND_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 555 },
                    { eq = 1, varbit = "SLUG2_USED_WATER_RUNE" },
                  },
                },
                { box = { 2691, 9665, 2749, 9720, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2696, 3283, 0 }, kind = "object", name = "SLUG2_RUIN_ENTRANCE" },
          },
          requires = {
            { id = -1, name = "Melee weapon to fight the Slug Prince", quantity = -1 },
          },
          text = "Prepare to fight the Slug Prince (level 62). Only melee can hurt it. Then, enter the old ruin entrance west of Witchaven.",
          when = {
            { eq = 31, varbit = "SLUG2_USED_RUNES" },
          },
        },
        {
          id = "enterDungeonAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 556 },
                    { eq = 1, varbit = "SLUG2_USED_AIR_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 557 },
                    { eq = 1, varbit = "SLUG2_USED_EARTH_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 554 },
                    { eq = 1, varbit = "SLUG2_USED_FIRE_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 558 },
                    { eq = 1, varbit = "SLUG2_USED_MIND_RUNE" },
                  },
                },
                {
                  any = {
                    { has = 555 },
                    { eq = 1, varbit = "SLUG2_USED_WATER_RUNE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useEmptyRunes",
          when = {
            { eq = 1, varbit = "SLUG2_FIXED_PAGE" },
          },
        },
        {
          id = "solvePuzzle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "useGlueOnFragment", when = {} },
      },
      trackerValue = 11,
    },
    { id = "reportBackToTiffy", trackerValue = 12 },
  },
  spec = "1.0",
}
