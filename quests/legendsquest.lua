return {
  id = "legends_quest",
  title = "Legends Quest",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "LEGENDSQUEST" },
  requirements = {
    other = {
      { text = "(QuestPointRequirement — unsupported)" },
    },
    quests = {
      { title = "Family Crest" },
      { title = "Heroes Quest" },
      { title = "Shilo Village" },
      { title = "Underground Pass" },
      { title = "Waterfall Quest" },
    },
    skills = {
      { boostable = true, level = 50, skill = "Agility" },
      { boostable = true, level = 50, skill = "Crafting" },
      { boostable = true, level = 45, skill = "Herblore" },
      { boostable = true, level = 56, skill = "Magic" },
      { boostable = true, level = 52, skill = "Mining" },
      { boostable = true, level = 42, skill = "Prayer" },
      { boostable = true, level = 50, skill = "Smithing" },
      { boostable = true, level = 50, skill = "Strength" },
      { boostable = true, level = 50, skill = "Thieving" },
      { boostable = true, level = 50, skill = "Woodcutting" },
    },
  },
  itemsRequired = {
    { id = 714, name = "Radimus notes" },
    { id = 973, name = "Charcoal" },
    { id = 970, name = "Papyrus", quantity = 3 },
    {
      name = "A machete",
      oneOf = {
        { id = 975, name = "Machete" },
        { id = 6313, name = "Opal machete" },
        { id = 6315, name = "Jade machete" },
        { id = 6317, name = "Red topaz machete" },
      },
    },
    { name = "Rune or Dragon axe" },
    { id = 2357, name = "Gold bar", quantity = 2 },
    { id = 2347, name = "Hammer" },
    { id = 954, name = "Rope" },
    { id = 1523, name = "Lockpick (multiple in case they break)" },
    {
      name = "Any pickaxe",
      oneOf = {
        { id = 1265, name = "Bronze pickaxe" },
        { id = 1267, name = "Iron pickaxe" },
        { id = 45467, name = "Steel pickaxe" },
        { id = 45494, name = "Mithril pickaxe" },
        { id = 45521, name = "Adamant pickaxe" },
        { id = 45548, name = "Rune pickaxe" },
        { id = 15259, name = "Dragon pickaxe" },
        { id = 32646, name = "Crystal pickaxe" },
        { id = 29522, name = "Imcando pickaxe" },
        { id = 14107, name = "Sacred clay pickaxe" },
        { id = 14099, name = "Volatile clay pickaxe" },
      },
    },
    { id = 227, name = "Vial of water" },
    { name = "Ardrigal" },
    { id = 1526, name = "Snake weed" },
    { id = 1607, name = "Sapphire" },
    { id = 1605, name = "Emerald" },
    { id = 1603, name = "Ruby" },
    { id = 1601, name = "Diamond" },
    { id = 1609, name = "Opal" },
    { id = 1611, name = "Jade" },
    { id = 1613, name = "Red topaz" },
    { id = 566, name = "Soul rune" },
    { id = 558, name = "Mind rune" },
    { id = 557, name = "Earth rune" },
    { id = 563, name = "Law rune", quantity = 2 },
    { id = 567, name = "Unpowered orb" },
    { name = "Runes for any charge orb spell you have the level to cast" },
    { id = -1, name = "Combat gear, food and potions", quantity = -1 },
  },
  enemies = {
    { name = "Nezikchened (level 187) 3 times" },
    { name = "Ranalph Devere (level 92)" },
    { name = "Irvig Senay (level 100)" },
    { name = "San Tojalon (level 106)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "4 Quest Points",
      "4 x 30,000 experience in four skills of your choice (limited to Attack, Defence, Strength, Hitpoints, Prayer, Magic, Woodcutting, Crafting, Smithing, Herblore, Agility or Thieving",
      "Ability to wield the dragon sq shield",
      "Ability to charge your Skills necklace or Combat bracelet at the Legends' Guild",
      "Access to the Kharazi Jungle",
    },
  },
  sections = {
    {
      requirements = {
        { name = "Fairy ring BLR, or Ardougne Teleport then run north-east" },
      },
      steps = { "talkToGuard", "talkToRadimus" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 970, name = "Papyrus", quantity = 3 },
        { id = 973, name = "Charcoal" },
        { name = "Radimus notes" },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { id = 566, name = "Soul rune" },
        { id = 558, name = "Mind rune" },
        { id = 557, name = "Earth rune" },
        { id = 563, name = "Law rune", quantity = 2 },
        { id = 1609, name = "Opal" },
        { id = 1611, name = "Jade" },
        { id = 1613, name = "Red topaz" },
        { id = 1607, name = "Sapphire" },
        { id = 1605, name = "Emerald" },
        { id = 1603, name = "Ruby" },
        { id = 1601, name = "Diamond" },
      },
      recommended = {
        {
          id = 995,
          name = "Fairy ring CKR then run south, or take Hajedy's cart from Brimhaven to Shilo Village for 200 coins (by Brimhaven teleport or Amulet of Glory [2])",
        },
      },
      steps = { "enterJungle", "sketchWest", "sketchMiddle", "sketchEast", "useNotes" },
      name = "Mapping Kharazi",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        { id = 716, name = "Bullroarer" },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { id = 566, name = "Soul rune" },
        { id = 558, name = "Mind rune" },
        { id = 557, name = "Earth rune" },
        { id = 563, name = "Law rune", quantity = 2 },
        { id = 1609, name = "Opal" },
        { id = 1611, name = "Jade" },
        { id = 1613, name = "Red topaz" },
        { id = 1607, name = "Sapphire" },
        { id = 1605, name = "Emerald" },
        { id = 1603, name = "Ruby" },
        { id = 1601, name = "Diamond" },
      },
      steps = {
        "enterJungleWithRoarer",
        "spinBull",
        "talkToGujuo",
        "enterMossyRock",
        "investigateFireWall",
        "leaveCave",
        "spinBullAgain",
        "talkToGujuoAgain",
      },
      name = "Contacting the locals",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        { id = 716, name = "Bullroarer" },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { id = 566, name = "Soul rune" },
        { id = 558, name = "Mind rune" },
        { id = 557, name = "Earth rune" },
        { id = 563, name = "Law rune", quantity = 2 },
        { id = 1609, name = "Opal" },
        { id = 1611, name = "Jade" },
        { id = 1613, name = "Red topaz" },
        { id = 1607, name = "Sapphire" },
        { id = 1605, name = "Emerald" },
        { id = 1603, name = "Ruby" },
        { id = 1601, name = "Diamond" },
      },
      steps = {
        "enterMossyRockAgain",
        "enterBookcase",
        "enterGate1",
        "enterGate2",
        "searchMarkedWall",
        "useSoul",
        "useMind",
        "useEarth",
        "useLaw",
        "useLaw2",
      },
      name = "Unlocking the caves",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        { id = 716, name = "Bullroarer" },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { id = 1609, name = "Opal" },
        { id = 1611, name = "Jade" },
        { id = 1613, name = "Red topaz" },
        { id = 1607, name = "Sapphire" },
        { id = 1605, name = "Emerald" },
        { id = 1603, name = "Ruby" },
        { id = 1601, name = "Diamond" },
      },
      steps = {
        "useSapphire",
        "useDiamond",
        "useRuby",
        "useTopaz",
        "useJade",
        "useEmerald",
        "useOpal",
        "pickUpBook",
      },
      name = "Getting a binding book",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        { id = 716, name = "Bullroarer" },
        { id = 2357, name = "Gold bar", quantity = 2 },
        { id = 2347, name = "Hammer" },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { id = 730, name = "Binding book" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      recommended = {
        { id = 143, name = "Prayer potions for blessing the gold bowl" },
        {
          name = "Fairy ring CKR then run south, or take Hajedy's cart from Brimhaven to Shilo Village for 200 coins (by Brimhaven teleport or Amulet of Glory [2])",
        },
      },
      steps = {
        "makeBowl",
        "enterJungleWithBowl",
        "spinBullToBless",
        "talkToGujuoWithBowl",
        "useMacheteOnReeds",
        "useReedOnPool",
        "enterMossyRockWithBowl",
        "useBowlOnFireWall",
        "useBindingBookOnUngadulu",
        "fightNezikchenedInFire",
        "talkToUngadulu",
      },
      name = "Freeing Ungadulu",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        { id = 726, name = "Golden bowl" },
        { id = 735, name = "Yommi tree seeds" },
        { id = 716, name = "Bullroarer" },
      },
      steps = {
        "useBowlOnSeeds",
        "leaveCaveWithSeed",
        "useMacheteOnReedsAgain",
        "useReedOnPoolAgain",
        "spinBullAfterSeeds",
        "talkToGujuoAfterSeeds",
      },
      name = "Attempted planting",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        { name = "Ardrigal" },
        { id = 1526, name = "Snake weed" },
        { id = 227, name = "Vial of water" },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { name = "Rune or Dragon axe" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { name = "Runes for any charge orb spell you have the level to cast" },
        { id = 567, name = "Unpowered orb" },
        { id = 954, name = "Rope" },
        { id = 722, name = "Blessed gold bowl" },
        { id = 735, name = "Yommi tree seeds" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      steps = {
        "addArdrigal",
        "enterJungleToGoToSource",
        "enterMossyRockToSource",
        "enterBookcaseToSource",
        "enterGate1ToSource",
        "enterGate2ToSource",
        "searchMarkedWallToSource",
        "useSpellOnDoor",
        "useRopeOnWinch",
        "drinkBraveryPotionAndClimbDown",
      },
      name = "To the source",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { name = "Rune or Dragon axe" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { name = "Runes for any charge orb spell you have the level to cast" },
        { id = 567, name = "Unpowered orb" },
        { id = 722, name = "Blessed gold bowl" },
        { id = 735, name = "Yommi tree seeds" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      steps = {
        "useCrystalsOnFurnace",
        "useHeartOnRock",
        "useHeartOnRecess",
        "pushBoulder",
        "talkToEchned",
        "pickUpHat",
      },
      name = "Unlocking the source",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { name = "Rune or Dragon axe" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { name = "Runes for any charge orb spell you have the level to cast" },
        { id = 567, name = "Unpowered orb" },
        { id = 722, name = "Blessed gold bowl" },
        { id = 735, name = "Yommi tree seeds" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      steps = { "killViyeldi", "pushBoulderAgain", "giveDaggerToEchned" },
      name = "Option 1: Kill",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { name = "Rune or Dragon axe" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { name = "Runes for any charge orb spell you have the level to cast" },
        { id = 567, name = "Unpowered orb" },
        { id = 722, name = "Blessed gold bowl" },
        { id = 735, name = "Yommi tree seeds" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      steps = {
        "enterMossyRockHolyForce",
        "talkToUngaduluForForce",
        "enterBookcaseHolyForce",
        "enterGate1HolyForce",
        "enterGate2HolyForce",
        "searchMarkedWallHolyForce",
        "useSpellOnDoorHolyForce",
        "climbDownWinchHolyForce",
        "pushBoulderWithForce",
      },
      name = "Option 2: Save",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { name = "Rune or Dragon axe" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { name = "Runes for any charge orb spell you have the level to cast" },
        { id = 567, name = "Unpowered orb" },
        { id = 722, name = "Blessed gold bowl" },
        { id = 735, name = "Yommi tree seeds" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      steps = {
        "fightNezikchenedAtSource",
        "pushBoulderAfterFight",
        "useBowlOnSacredWater",
        "returnToSurface",
      },
      name = "The water",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { name = "Rune or Dragon axe" },
        { id = 722, name = "Blessed gold bowl" },
        { id = 735, name = "Yommi tree seeds" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      steps = {
        "enterJungleToPlant",
        "useMacheteOnReedsEnd",
        "useReedOnPoolEnd",
        "plantSeed",
        "useWaterOnTree",
        "useAxe",
        "useAxeAgain",
        "craftTree",
        "pickUpTotem",
      },
      name = "Making a totem",
    },
    {
      requirements = {
        { name = "Radimus notes" },
        {
          name = "A machete",
          oneOf = {
            { id = 975, name = "Machete" },
            { id = 6313, name = "Opal machete" },
            { id = 6315, name = "Jade machete" },
            { id = 6317, name = "Red topaz machete" },
          },
        },
        { name = "Rune or Dragon axe" },
        { id = 749, name = "Yommi totem" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      steps = {
        "useTotemOnTotem",
        "killSan",
        "killIrvig",
        "killRanalph",
        "defeatDemon",
        "useTotemOnTotemAgain",
      },
      name = "Placing the totem",
    },
    {
      requirements = {
        { id = 750, name = "Gilded totem" },
        { name = "Radimus notes" },
      },
      steps = {
        "summonGujou",
        "talkToGujouForTotem",
        "returnToRadimus",
        "talkToRadimusInGuild",
        "talkToRadimusInGuildAgain",
      },
      name = "Finishing off",
    },
  },
  shared = {
    blessBowl = {
      rules = {
        {
          id = "useReedOnPool",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { has = { 722, 726 } },
                { has = 727 },
              },
            },
          },
        },
        {
          id = "useMacheteOnReeds",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { has = { 722, 726 } },
              },
            },
          },
        },
        {
          id = "talkToGujuoWithBowl",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { has = 721 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spinBullToBless",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { has = 721 },
              },
            },
          },
        },
        {
          id = "enterJungleWithBowl",
          when = {
            { has = 721 },
          },
        },
        { id = "makeBowl", when = {} },
      },
    },
    enterGate2 = {
      rules = {
        {
          id = "enterGate2Boulder1",
          when = {
            { box = { 2807, 9329, 2811, 9331, 0 } },
          },
        },
        {
          id = "enterGate2Boulder2",
          when = {
            { box = { 2807, 9325, 2811, 9328, 0 } },
          },
        },
        {
          id = "enterGate2Boulder3",
          when = {
            { box = { 2807, 9321, 2811, 9324, 0 } },
          },
        },
        { id = "enterGate2Door", when = {} },
      },
      text = "Smash through the boulders and enter the gate at the end of the corridor.",
    },
    enterGate2HolyForce = {
      rules = {
        {
          id = "enterGate2Boulder1",
          when = {
            { box = { 2807, 9329, 2811, 9331, 0 } },
          },
        },
        {
          id = "enterGate2Boulder2",
          when = {
            { box = { 2807, 9325, 2811, 9328, 0 } },
          },
        },
        {
          id = "enterGate2Boulder3",
          when = {
            { box = { 2807, 9321, 2811, 9324, 0 } },
          },
        },
        { id = "enterGate2Door", when = {} },
      },
      text = "Smash through the boulders and enter the gate at the end of the corridor.",
    },
    enterGate2ToSource = {
      rules = {
        {
          id = "enterGate2Boulder1",
          when = {
            { box = { 2807, 9329, 2811, 9331, 0 } },
          },
        },
        {
          id = "enterGate2Boulder2",
          when = {
            { box = { 2807, 9325, 2811, 9328, 0 } },
          },
        },
        {
          id = "enterGate2Boulder3",
          when = {
            { box = { 2807, 9321, 2811, 9324, 0 } },
          },
        },
        { id = "enterGate2Door", when = {} },
      },
      text = "Smash through the boulders and enter the gate at the end of the corridor.",
    },
    gemPuzzle = {
      rules = {
        {
          id = "pickUpBook",
          when = {
            {
              all = {
                { npc = 730 },
              },
            },
          },
        },
        {
          id = "waitForBook",
          when = {
            {
              all = {
                { dialog = "You feel a powerful force picking you up...." },
              },
            },
          },
        },
        {
          id = "useOpal",
          when = {
            {
              all = {
                {
                  all = {
                    { npc = 1607 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1601 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1603 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1613 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1611 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1605 },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useEmerald",
          when = {
            {
              all = {
                {
                  all = {
                    { npc = 1607 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1601 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1603 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1613 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1611 },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useJade",
          when = {
            {
              all = {
                {
                  all = {
                    { npc = 1607 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1601 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1603 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1613 },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useTopaz",
          when = {
            {
              all = {
                {
                  all = {
                    { npc = 1607 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1601 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1603 },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useRuby",
          when = {
            {
              all = {
                {
                  all = {
                    { npc = 1607 },
                  },
                  once = true,
                },
                {
                  all = {
                    { npc = 1601 },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useDiamond",
          when = {
            {
              all = {
                {
                  all = {
                    { npc = 1607 },
                  },
                  once = true,
                },
              },
            },
          },
        },
        { id = "useSapphire", when = {} },
      },
    },
    killViy = {
      rules = {
        {
          id = "fightNezikchenedAtSource",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        {
          id = "giveDaggerToEchned",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 747 },
              },
            },
          },
        },
        {
          id = "pushBoulderAgain",
          when = {
            {
              all = {
                { box = { 2369, 4672, 2430, 4736, 0 } },
                { has = 747 },
              },
            },
          },
        },
        {
          id = "killViyeldi",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pickUpHat",
          when = {
            { box = { 2369, 4672, 2430, 4736, 0 } },
          },
        },
        {
          id = "climbDownWinch",
          when = {
            {
              any = {
                { box = { 2754, 9316, 2771, 9340, 0 } },
                { box = { 2772, 9316, 2779, 9330, 0 } },
              },
            },
          },
        },
        {
          id = "useSpellOnDoor",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          id = "searchMarkedWallToSource",
          when = {
            {
              any = {
                { box = { 2785, 9276, 2823, 9313, 0 } },
                { box = { 2779, 9300, 2784, 9313, 0 } },
                { box = { 2774, 9307, 2778, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "enterGate2ToSource",
          when = {
            { box = { 2807, 9314, 2812, 9331, 0 } },
          },
        },
        {
          id = "enterGate1ToSource",
          when = {
            {
              any = {
                { box = { 2804, 9332, 2812, 9342, 0 } },
                { box = { 2799, 9336, 2803, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "talkToUngaduluForForce",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2780, 9317, 2803, 9335, 0 } },
                    { box = { 2770, 9336, 2797, 9343, 0 } },
                  },
                },
                { has = 746 },
              },
            },
          },
        },
        {
          id = "enterBookcaseToSource",
          when = {
            {
              any = {
                { box = { 2780, 9317, 2803, 9335, 0 } },
                { box = { 2770, 9336, 2797, 9343, 0 } },
              },
            },
          },
        },
        { id = "enterMossyRockForViyeldi", when = {} },
      },
    },
    runePuzzle = {
      rules = {
        {
          id = "searchMarkedWall",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2785, 9276, 2823, 9313, 0 } },
                    { box = { 2779, 9300, 2784, 9313, 0 } },
                    { box = { 2774, 9307, 2778, 9313, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useLaw2",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2785, 9276, 2823, 9313, 0 } },
                    { box = { 2779, 9300, 2784, 9313, 0 } },
                    { box = { 2774, 9307, 2778, 9313, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useLaw",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2785, 9276, 2823, 9313, 0 } },
                    { box = { 2779, 9300, 2784, 9313, 0 } },
                    { box = { 2774, 9307, 2778, 9313, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useEarth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2785, 9276, 2823, 9313, 0 } },
                    { box = { 2779, 9300, 2784, 9313, 0 } },
                    { box = { 2774, 9307, 2778, 9313, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useMind",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2785, 9276, 2823, 9313, 0 } },
                    { box = { 2779, 9300, 2784, 9313, 0 } },
                    { box = { 2774, 9307, 2778, 9313, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useSoul",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2785, 9276, 2823, 9313, 0 } },
                    { box = { 2779, 9300, 2784, 9313, 0 } },
                    { box = { 2774, 9307, 2778, 9313, 0 } },
                  },
                },
                { dialog = "You search the wall." },
              },
            },
          },
        },
        {
          id = "searchMarkedWall",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2785, 9276, 2823, 9313, 0 } },
                    { box = { 2779, 9300, 2784, 9313, 0 } },
                    { box = { 2774, 9307, 2778, 9313, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "enterGate2",
          when = {
            {
              all = {
                { box = { 2807, 9314, 2812, 9331, 0 } },
              },
            },
          },
        },
        {
          id = "enterGate1",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2804, 9332, 2812, 9342, 0 } },
                    { box = { 2799, 9336, 2803, 9341, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterBookcase",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2780, 9317, 2803, 9335, 0 } },
                    { box = { 2770, 9336, 2797, 9343, 0 } },
                  },
                },
              },
            },
          },
        },
        { id = "enterMossyRockAgain", when = {} },
      },
    },
    saveViy = {
      rules = {
        {
          id = "fightNezikchenedAtSource",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        {
          id = "pushBoulderAgain",
          when = {
            {
              all = {
                { box = { 2369, 4672, 2430, 4736, 0 } },
                { has = 747 },
              },
            },
          },
        },
        {
          id = "castForce",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pushBoulderWithForce",
          when = {
            { box = { 2369, 4672, 2430, 4736, 0 } },
          },
        },
        {
          id = "climbDownWinchHolyForce",
          when = {
            {
              any = {
                { box = { 2754, 9316, 2771, 9340, 0 } },
                { box = { 2772, 9316, 2779, 9330, 0 } },
              },
            },
          },
        },
        {
          id = "useSpellOnDoorHolyForce",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          id = "searchMarkedWallHolyForce",
          when = {
            {
              any = {
                { box = { 2785, 9276, 2823, 9313, 0 } },
                { box = { 2779, 9300, 2784, 9313, 0 } },
                { box = { 2774, 9307, 2778, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "enterGate2HolyForce",
          when = {
            { box = { 2807, 9314, 2812, 9331, 0 } },
          },
        },
        {
          id = "enterGate1HolyForce",
          when = {
            {
              any = {
                { box = { 2804, 9332, 2812, 9342, 0 } },
                { box = { 2799, 9336, 2803, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "enterBookcaseHolyForce",
          when = {
            {
              any = {
                { box = { 2780, 9317, 2803, 9335, 0 } },
                { box = { 2770, 9336, 2797, 9343, 0 } },
              },
            },
          },
        },
        { id = "enterMossyRockHolyForce", when = {} },
      },
    },
    sketchEast = {
      rules = {
        {
          dialog = { "Start Mapping Kharazi Jungle." },
          highlights = {
            { coords = { 2910, 2916, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Radimus notes" },
            { id = 970, name = "Papyrus" },
            { id = 973, name = "Charcoal" },
          },
          text = "",
          when = {
            { box = { 2880, 2880, 2985, 2940, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2910, 2916, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Radimus notes" },
            { id = 970, name = "Papyrus" },
            { id = 973, name = "Charcoal" },
          },
          text = "",
          when = {},
        },
      },
      text = "Stand in the east of the Kharazi Jungle and right-click complete the Radimus note.",
    },
    sketchMiddle = {
      rules = {
        {
          dialog = { "Start Mapping Kharazi Jungle." },
          highlights = {
            { coords = { 2862, 2930, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Radimus notes" },
            { id = 970, name = "Papyrus" },
            { id = 973, name = "Charcoal" },
          },
          text = "",
          when = {
            { box = { 2816, 2880, 2879, 2940, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2852, 2915, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Radimus notes" },
            { id = 970, name = "Papyrus" },
            { id = 973, name = "Charcoal" },
          },
          text = "",
          when = {},
        },
      },
      text = "Stand in the middle of the Kharazi Jungle and right-click complete the Radimus note.",
    },
    sketchWest = {
      rules = {
        {
          dialog = { "Start Mapping Kharazi Jungle." },
          highlights = {
            { coords = { 2791, 2917, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Radimus notes" },
            { id = 970, name = "Papyrus" },
            { id = 973, name = "Charcoal" },
          },
          text = "",
          when = {
            { box = { 2753, 2880, 2815, 2940, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2791, 2917, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Radimus notes" },
            { id = 970, name = "Papyrus" },
            { id = 973, name = "Charcoal" },
          },
          text = "",
          when = {},
        },
      },
      text = "Stand in the west of the Kharazi Jungle and right-click complete the Radimus note.",
    },
  },
  stepDefs = {
    addArdrigal = {
      id = "addArdrigal",
      requires = {
        { name = "Ardrigal" },
        { id = 227, name = "Vial of water" },
      },
      substeps = {
        { id = "addSnake" },
        { id = "addArdrigalToSnake" },
      },
      text = "Add ardrigal and snake weed to a vial of water to make a bravery potion.",
    },
    addArdrigalToSnake = {
      id = "addArdrigalToSnake",
      requires = {
        { id = 737, name = "Snakeweed mixture" },
        { name = "Ardrigal" },
      },
      text = "Add ardrigal to the snakeweed mixture.",
    },
    addSnake = {
      id = "addSnake",
      requires = {
        { id = 738, name = "Ardrigal mixture" },
        { id = 1526, name = "Snake weed" },
      },
      text = "Add snake weed to the ardigal mixture.",
    },
    castForce = {
      id = "castForce",
      requires = {
        { id = 748, name = "Holy force" },
      },
      text = "Cast holy force.",
    },
    climbDownWinch = {
      id = "climbDownWinch",
      dialog = { "I'm not scared. Let's go!", "Yes, I'll shimmy down the rope into possible doom." },
      highlights = {
        { coords = { 2761, 9331, 0 }, kind = "object", name = "LG_WINCHDOWN_NOROPE" },
        { kind = "object", name = "LG_WINCHDOWN_ROPE" },
      },
      text = "Climb down the winch.",
    },
    climbDownWinchHolyForce = {
      id = "climbDownWinchHolyForce",
      dialog = { "I'm not scared. Let's go!", "Yes, I'll shimmy down the rope into possible doom." },
      highlights = {
        { coords = { 2761, 9331, 0 }, kind = "object", name = "LG_WINCHDOWN_NOROPE" },
        { kind = "object", name = "LG_WINCHDOWN_ROPE" },
      },
      text = "Climb down the winch.",
    },
    craftTree = {
      id = "craftTree",
      highlights = {
        { kind = "object", name = "YOMMITREE_TRIMMED" },
      },
      requires = {
        { name = "Rune or Dragon axe" },
      },
      text = "Use your axe once more on the tree.",
    },
    defeatDemon = {
      id = "defeatDemon",
      highlights = {
        { kind = "npc", name = "NEZIKCHENED" },
      },
      text = "Defeat Nezikchened.",
    },
    drinkBraveryPotionAndClimbDown = {
      id = "drinkBraveryPotionAndClimbDown",
      dialog = {
        "Yes, I'll bravely drink the Bravery Potion.",
        "Yes, I'll shimmy down the rope into possible doom.",
        "I'm not scared. Let's go!",
      },
      highlights = {
        { coords = { 2761, 9331, 0 }, kind = "object", name = "LG_WINCHDOWN_NOROPE" },
        { kind = "object", name = "LG_WINCHDOWN_ROPE" },
      },
      requires = {
        { id = 739, name = "Bravery potion" },
      },
      substeps = {
        { id = "climbDownWinch" },
      },
      text = "Drink the bravery potion, then climb down the winch.",
    },
    enterBookcase = {
      id = "enterBookcase",
      dialog = { "Yes please, I love crevices!" },
      highlights = {
        { coords = { 2796, 9339, 0 }, kind = "object", name = "SHAMAN_BOOKCASE" },
      },
      text = "Search the bookcase and slide past it.",
    },
    enterBookcaseHolyForce = {
      id = "enterBookcaseHolyForce",
      dialog = { "Yes please, I love crevices!" },
      highlights = {
        { coords = { 2796, 9339, 0 }, kind = "object", name = "SHAMAN_BOOKCASE" },
      },
      text = "Search the bookcase and slide past it.",
    },
    enterBookcaseToSource = {
      id = "enterBookcaseToSource",
      dialog = { "Yes please, I love crevices!" },
      highlights = {
        { coords = { 2796, 9339, 0 }, kind = "object", name = "SHAMAN_BOOKCASE" },
      },
      text = "Search the bookcase and slide past it.",
    },
    enterFireAfterFight = {
      id = "enterFireAfterFight",
      highlights = {
        { coords = { 2790, 9333, 0 }, kind = "object", name = "LQFIREWALL_STRAIGHT" },
      },
      text = "Touch the wall of fire to pass it.",
    },
    enterGate1 = {
      id = "enterGate1",
      highlights = {
        { coords = { 2810, 9332, 0 }, kind = "object", name = "LGLOCKPICKGATEBOTTOML" },
      },
      requires = {
        { id = 1523, name = "Lockpick (multiple in case they break)" },
      },
      text = "Right-click search the gate.",
    },
    enterGate1HolyForce = {
      id = "enterGate1HolyForce",
      highlights = {
        { coords = { 2810, 9332, 0 }, kind = "object", name = "LGLOCKPICKGATEBOTTOML" },
      },
      requires = {
        { id = 1523, name = "Lockpick (multiple in case they break)" },
      },
      text = "Right-click search the gate.",
    },
    enterGate1ToSource = {
      id = "enterGate1ToSource",
      highlights = {
        { coords = { 2810, 9332, 0 }, kind = "object", name = "LGLOCKPICKGATEBOTTOML" },
      },
      requires = {
        { id = 1523, name = "Lockpick (multiple in case they break)" },
      },
      text = "Right-click search the gate.",
    },
    enterGate2Boulder1 = {
      id = "enterGate2Boulder1",
      highlights = {
        { coords = { 2810, 9328, 0 }, kind = "object", name = "MINE_TEST_BOULDER1" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "",
    },
    enterGate2Boulder2 = {
      id = "enterGate2Boulder2",
      highlights = {
        { coords = { 2810, 9324, 0 }, kind = "object", name = "MINE_TEST_BOULDER2" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "",
    },
    enterGate2Boulder3 = {
      id = "enterGate2Boulder3",
      highlights = {
        { coords = { 2810, 9320, 0 }, kind = "object", name = "MINE_TEST_BOULDER3" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "",
    },
    enterGate2Door = {
      id = "enterGate2Door",
      dialog = { "Yes, I'm very strong, I'll force them open." },
      highlights = {
        { coords = { 2810, 9314, 0 }, kind = "object", name = "LGSTRENGTHTRIALGATEL" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "",
    },
    enterJungle = {
      id = "enterJungle",
      highlights = {
        { coords = { 2791, 2917, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Radimus notes" },
        { name = "Any axe" },
        { name = "A machete" },
        { id = 970, name = "Papyrus", quantity = 3 },
        { id = 973, name = "Charcoal" },
      },
      text = "Travel to the Kharazi Jungle in south Karamja. You'll need to cut through some trees and bushes to enter. Bring everything from the section's item requirements.",
    },
    enterJungleAfterSeeds = {
      id = "enterJungleAfterSeeds",
      requires = {
        { name = "Radimus notes" },
        { id = 716, name = "Bullroarer" },
        { name = "Rune or Dragon axe" },
        { name = "A machete" },
        { name = "Any pickaxe" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        { id = 227, name = "Vial of water" },
        { id = 1526, name = "Snake weed" },
        { name = "Ardrigal" },
        { id = 567, name = "Unpowered orb" },
        { id = 954, name = "Rope" },
        { id = 722, name = "Blessed gold bowl" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Return to the Kharazi Jungle with your Bullroarer, and be prepared for some fights.",
    },
    enterJungleToGoToSource = {
      id = "enterJungleToGoToSource",
      requires = {
        { name = "Radimus notes" },
        { name = "Rune or Dragon axe" },
        { name = "A machete" },
        { name = "Any pickaxe" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        { id = 739, name = "Bravery potion" },
        { id = 567, name = "Unpowered orb" },
        { id = 954, name = "Rope" },
        { id = 722, name = "Blessed gold bowl" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Return to the Kharazi Jungle and be prepared for some fights.",
    },
    enterJungleToPlant = {
      id = "enterJungleToPlant",
      requires = {
        { name = "Radimus notes" },
        { name = "Rune or Dragon axe" },
        { name = "A machete" },
        { id = 722, name = "Blessed gold bowl" },
        { id = 735, name = "Yommi tree seeds" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Return to the Kharazi Jungle and be prepared for some fights.",
    },
    enterJungleWithBowl = {
      id = "enterJungleWithBowl",
      highlights = {
        { coords = { 2791, 2917, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Radimus notes" },
        { id = 716, name = "Bullroarer" },
        { id = 721, name = "Gold bowl" },
        { id = 730, name = "Binding book" },
        { name = "Any axe" },
        { name = "A machete" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
        { id = 143, name = "Prayer potions for blessing the gold bowl" },
      },
      text = "Return to the Kharazi Jungle with your gold bowl, and be prepared for a fight.",
    },
    enterJungleWithRoarer = {
      id = "enterJungleWithRoarer",
      requires = {
        { name = "Radimus notes" },
        { id = 716, name = "Bullroarer" },
        { name = "Any axe" },
        { name = "A machete" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        { name = "Any pickaxe" },
        { id = 566, name = "Soul rune" },
        { id = 558, name = "Mind rune" },
        { id = 557, name = "Earth rune" },
        { id = 563, name = "Law rune", quantity = 2 },
        { id = 1609, name = "Opal" },
        { id = 1611, name = "Jade" },
        { id = 1613, name = "Red topaz" },
        { id = 1607, name = "Sapphire" },
        { id = 1605, name = "Emerald" },
        { id = 1603, name = "Ruby" },
        { id = 1601, name = "Diamond" },
      },
      text = "Re-enter the Kharazi Jungle. You'll need to cut through some trees and bushes to enter.",
    },
    enterMossyRock = {
      id = "enterMossyRock",
      dialog = { "Yes, I'll crawl through. I'm very athletic." },
      highlights = {
        { coords = { 2782, 2937, 0 }, kind = "object", name = "LGSHAMANCAVEROCK1" },
      },
      text = "Search and then enter the Mossy Rocks in the north west of the Kharazi.",
    },
    enterMossyRockAfterFight = {
      id = "enterMossyRockAfterFight",
      dialog = { "Yes, I'll crawl through. I'm very athletic." },
      highlights = {
        { coords = { 2782, 2937, 0 }, kind = "object", name = "LGSHAMANCAVEROCK1" },
      },
      requires = {
        { id = 726, name = "Golden bowl" },
      },
      text = "Search and then enter the Mossy Rocks in the north west of the Kharazi.",
    },
    enterMossyRockAgain = {
      id = "enterMossyRockAgain",
      dialog = { "Yes, I'll crawl through. I'm very athletic." },
      highlights = {
        { coords = { 2782, 2937, 0 }, kind = "object", name = "LGSHAMANCAVEROCK1" },
      },
      requires = {
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        { name = "Any pickaxe" },
        { id = 566, name = "Soul rune" },
        { id = 558, name = "Mind rune" },
        { id = 557, name = "Earth rune" },
        { id = 563, name = "Law rune", quantity = 2 },
        { id = 1609, name = "Opal" },
        { id = 1611, name = "Jade" },
        { id = 1613, name = "Red topaz" },
        { id = 1607, name = "Sapphire" },
        { id = 1605, name = "Emerald" },
        { id = 1603, name = "Ruby" },
        { id = 1601, name = "Diamond" },
      },
      text = "Search and then enter the Mossy Rocks in the north west of the Kharazi.",
    },
    enterMossyRockForViyeldi = {
      id = "enterMossyRockForViyeldi",
      dialog = { "Yes, I'll crawl through. I'm very athletic." },
      highlights = {
        { coords = { 2782, 2937, 0 }, kind = "object", name = "LGSHAMANCAVEROCK1" },
      },
      requires = {
        { name = "Rune or Dragon axe" },
        { name = "A machete" },
        { name = "Any pickaxe" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        { id = 567, name = "Unpowered orb" },
        { id = 722, name = "Blessed gold bowl" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Search and then enter the Mossy Rocks in the north west of the Kharazi.",
    },
    enterMossyRockHolyForce = {
      id = "enterMossyRockHolyForce",
      dialog = { "Yes, I'll crawl through. I'm very athletic." },
      highlights = {
        { coords = { 2782, 2937, 0 }, kind = "object", name = "LGSHAMANCAVEROCK1" },
      },
      requires = {
        { id = 746, name = "Dark dagger" },
        { name = "Rune or Dragon axe" },
        { name = "A machete" },
        { name = "Any pickaxe" },
        { id = 1523, name = "Lockpick (multiple in case they break)" },
        { id = 567, name = "Unpowered orb" },
        { id = 722, name = "Blessed gold bowl" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Search and then enter the Mossy Rocks in the north west of the Kharazi.",
    },
    enterMossyRockToSource = {
      id = "enterMossyRockToSource",
      dialog = { "Yes, I'll crawl through. I'm very athletic." },
      highlights = {
        { coords = { 2782, 2937, 0 }, kind = "object", name = "LGSHAMANCAVEROCK1" },
      },
      text = "Search and then enter the Mossy Rocks in the north west of the Kharazi.",
    },
    enterMossyRockWithBowl = {
      id = "enterMossyRockWithBowl",
      dialog = { "Yes, I'll crawl through. I'm very athletic." },
      highlights = {
        { coords = { 2782, 2937, 0 }, kind = "object", name = "LGSHAMANCAVEROCK1" },
      },
      requires = {
        { id = 726, name = "Golden bowl" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Search and then enter the Mossy Rocks in the north west of the Kharazi.",
    },
    fightNezikchenedAtSource = {
      id = "fightNezikchenedAtSource",
      highlights = {
        { coords = { 2391, 4678, 0 }, kind = "npc", name = "NEZIKCHENED" },
      },
      text = "Defeat Nezikchened.",
    },
    fightNezikchenedInFire = {
      id = "fightNezikchenedInFire",
      highlights = {
        { coords = { 2793, 9329, 0 }, kind = "npc", name = "NEZIKCHENED" },
      },
      text = "Fight Nezikchened.",
    },
    giveDaggerToEchned = {
      id = "giveDaggerToEchned",
      highlights = {
        { coords = { 2385, 4681, 0 }, kind = "npc", name = "ECHNED_ZEKIN" },
        { id = 747, kind = "item" },
      },
      substeps = {
        { id = "castForce" },
      },
      text = "Use the glowing dagger on Echned Zekin.",
    },
    investigateFireWall = {
      id = "investigateFireWall",
      dialog = { "How can I extinguish the flames?", "Where do I get pure water from?" },
      highlights = {
        { coords = { 2790, 9333, 0 }, kind = "object", name = "LQFIREWALL_STRAIGHT" },
      },
      text = "Right-click investigate the fire wall.",
    },
    killIrvig = {
      id = "killIrvig",
      highlights = {
        { kind = "npc", name = "IRVIG_SENAY" },
      },
      text = "Kill Irvig.",
    },
    killRanalph = {
      id = "killRanalph",
      highlights = {
        { kind = "npc", name = "RANALPH_DEVERE" },
      },
      text = "Kill Ranalph.",
    },
    killSan = {
      id = "killSan",
      highlights = {
        { kind = "npc", name = "SAN_TOJALON" },
      },
      text = "Kill San.",
    },
    killViyeldi = {
      id = "killViyeldi",
      highlights = {
        { coords = { 2379, 4712, 0 }, kind = "npc", name = "VIYELDI" },
        { id = 746, kind = "item" },
      },
      requires = {
        { id = 746, name = "Dark dagger" },
      },
      text = "Kill Viyeldi.",
    },
    leaveCave = {
      id = "leaveCave",
      highlights = {
        { coords = { 2773, 9342, 0 }, kind = "object", name = "SHAMAN_ENTRANCE_CAVER" },
      },
      text = "Leave the cave back to the surface.",
    },
    leaveCaveWithSeed = {
      id = "leaveCaveWithSeed",
      highlights = {
        { coords = { 2773, 9342, 0 }, kind = "object", name = "SHAMAN_ENTRANCE_CAVER" },
      },
      text = "Leave the cave back to the surface.",
    },
    makeBowl = {
      id = "makeBowl",
      dialog = { "Yes." },
      requires = {
        { id = 2357, name = "Gold bar", quantity = 2 },
        { id = 720, name = "Sketch" },
        { id = 2347, name = "Hammer" },
      },
      text = "Travel to an anvil and make a gold bowl.",
    },
    pickUpBook = {
      id = "pickUpBook",
      requires = {
        { id = 730, name = "Binding book" },
      },
      substeps = {
        { id = "waitForBook" },
      },
      text = "Pick up the binding book",
    },
    pickUpHat = {
      id = "pickUpHat",
      dialog = { "Ok, I'll do it." },
      highlights = {
        { coords = { 2379, 4712, 0 }, kind = "tile" },
      },
      requires = {
        { id = 746, name = "Dark dagger" },
      },
      substeps = {
        { id = "killViyeldi" },
      },
      text = "If you wish to keep Viyeldi alive, teleport out now, and you'll be guided to get the holy force. Otherwise, attempt to pick up the wizard hat near the rope down and kill Viyeldi with the dark dagger. If he doesn't appear, you'll need to talk to Ungadulu for a holy force spell.",
    },
    pickUpTotem = {
      id = "pickUpTotem",
      highlights = {
        { kind = "object", name = "YOMMITREE_TOTEM" },
      },
      text = "Pick up the totem pole.",
    },
    plantSeed = {
      id = "plantSeed",
      highlights = {
        { coords = { 2779, 2917, 0 }, kind = "object", name = "FERTILESOIL" },
        { id = 735, kind = "item" },
      },
      requires = {
        { id = 735, name = "Yommi tree seeds" },
      },
      text = "Plant the seeds in fertile soil.",
    },
    pushBoulder = {
      id = "pushBoulder",
      highlights = {
        { coords = { 2393, 4679, 0 }, kind = "npc", name = "BOULDER_LEGENDS" },
      },
      text = "Enter the south room and attempt to push one of the boulders to the west.",
    },
    pushBoulderAfterFight = {
      id = "pushBoulderAfterFight",
      highlights = {
        { coords = { 2393, 4679, 0 }, kind = "npc", name = "BOULDER_LEGENDS" },
      },
      text = "Push one of the boulders in the south room.",
    },
    pushBoulderAgain = {
      id = "pushBoulderAgain",
      highlights = {
        { coords = { 2393, 4679, 0 }, kind = "npc", name = "BOULDER_LEGENDS" },
      },
      requires = {
        { id = 747, name = "Glowing dagger" },
      },
      text = "Return to Echned in the south room with the dagger. Be prepared for a fight with Nezikchened again.",
    },
    pushBoulderWithForce = {
      id = "pushBoulderWithForce",
      dialog = {
        "Yes, I can think of nothing more exciting!",
        "Yes, I want to climb over the rocks.",
      },
      highlights = {
        { coords = { 2393, 4679, 0 }, kind = "npc", name = "BOULDER_LEGENDS" },
      },
      requires = {
        { id = 748, name = "Holy force" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Return to Echned in the south room with the holy force. Be prepared for a fight with Nezikchened again.",
    },
    returnToRadimus = {
      id = "returnToRadimus",
      highlights = {
        { coords = { 2725, 3368, 0 }, kind = "npc", name = "RADIMUS_ERKLE" },
      },
      requires = {
        { id = 750, name = "Gilded totem" },
        { name = "Radimus notes" },
      },
      text = "Return to Radimus Erkle inside the Legends' Guild's grounds.",
    },
    returnToSurface = {
      id = "returnToSurface",
      text = "Return to the surface. Teleporting out will evaporate the water but the pool above ground is restored and can be used.",
    },
    searchMarkedWall = {
      id = "searchMarkedWall",
      dialog = {
        "Investigate the outline of the door.",
        "Yes, I'll go through!",
        "Yes, I'll read it.",
      },
      highlights = {
        { coords = { 2779, 9305, 0 }, kind = "object", name = "LGANCIENTWALLDOOR" },
      },
      text = "Follow the cave around until you reach a marked wall. Right-click search it. Kill a Deathwing for the Karamja Achievement Diary whilst you're here.",
    },
    searchMarkedWallHolyForce = {
      id = "searchMarkedWallHolyForce",
      dialog = { "Investigate the outline of the door.", "Yes, I'll go through!" },
      highlights = {
        { coords = { 2779, 9305, 0 }, kind = "object", name = "LGANCIENTWALLDOOR" },
      },
      text = "Follow the cave around until you reach a marked wall. Use it.",
    },
    searchMarkedWallToSource = {
      id = "searchMarkedWallToSource",
      dialog = { "Investigate the outline of the door.", "Yes, I'll go through!" },
      highlights = {
        { coords = { 2779, 9305, 0 }, kind = "object", name = "LGANCIENTWALLDOOR" },
      },
      text = "Follow the cave around until you reach a marked wall. Use it.",
    },
    spinBull = {
      id = "spinBull",
      requires = {
        { id = 716, name = "Bullroarer" },
      },
      text = "Swing the bullroarer until Gujuo appears.",
    },
    spinBullAfterSeeds = {
      id = "spinBullAfterSeeds",
      requires = {
        { id = 716, name = "Bullroarer" },
      },
      text = "Swing the Bullroarer until Gujuo appears.",
    },
    spinBullAgain = {
      id = "spinBullAgain",
      requires = {
        { id = 716, name = "Bullroarer" },
      },
      text = "Swing the Bullroarer until Gujuo appears.",
    },
    spinBullToBless = {
      id = "spinBullToBless",
      requires = {
        { id = 716, name = "Bullroarer" },
        { id = 721, name = "Gold bowl" },
      },
      text = "Swing the Bullroarer until Gujuo appears.",
    },
    summonGujou = {
      id = "summonGujou",
      requires = {
        { id = 716, name = "Bullroarer" },
      },
      text = "Swing the Bullroarer until Gujuo appears.",
    },
    talkToEchned = {
      id = "talkToEchned",
      dialog = {
        "Who's asking?",
        "Yes, I need it for my quest.",
        "What can I do about that?",
        "I'll do what I must to get the water.",
        "Ok, I'll do it.",
      },
      highlights = {
        { coords = { 2385, 4681, 0 }, kind = "npc", name = "ECHNED_ZEKIN" },
      },
      text = "Talk to Echned Zekin.",
    },
    talkToGuard = {
      id = "talkToGuard",
      dialog = {
        "Can I speak to someone in charge?",
        "Can I go on the quest?",
        "Yes, I'd like to talk to Grand Vizier Erkle.",
      },
      highlights = {
        { coords = { 2729, 3348, 0 }, kind = "npc", name = "LEGENDS_GUILD_GUARD1" },
      },
      text = "Talk to one of the guards outside the Legends' Guild.",
    },
    talkToGujouForTotem = {
      id = "talkToGujouForTotem",
      highlights = {
        { kind = "npc", name = "GUJUO" },
      },
      text = "Talk to Gujuo for a gilded totem.",
    },
    talkToGujuo = {
      id = "talkToGujuo",
      dialog = {
        "I was hoping to attract the attention of a Kharazi tribe member.",
        "I've been sent by the Legends' Guild.",
        "Can you get everyone together?",
        "Is there any way I could help?",
        "How do we make the totem pole?",
        "I'll go find Ungadulu.",
      },
      highlights = {
        { kind = "npc", name = "GUJUO" },
      },
      text = "Talk to Gujuo.",
    },
    talkToGujuoAfterSeeds = {
      id = "talkToGujuoAfterSeeds",
      dialog = {
        "The water pool has dried up, but I need more water.",
        "Where's the source of the pure water?",
      },
      highlights = {
        { kind = "npc", name = "GUJUO" },
      },
      text = "Talk to Gujuo about what's happened to the water pool.",
    },
    talkToGujuoAgain = {
      id = "talkToGujuoAgain",
      dialog = {
        "I need some pure water to douse some magic flames.",
        "What kind of vessel?",
        "Where is this sacred pool of yours?",
      },
      highlights = {
        { kind = "npc", name = "GUJUO" },
      },
      text = "Talk to Gujuo about pure water and the vessel needed for it.",
    },
    talkToGujuoWithBowl = {
      id = "talkToGujuoWithBowl",
      dialog = { "Yes, I'd like you to bless my gold bowl.", "Yes please!" },
      highlights = {
        { kind = "npc", name = "GUJUO" },
      },
      requires = {
        { id = 143, name = "Prayer potions for blessing the gold bowl" },
      },
      text = "Talk to Gujuo to bless the gold bowl.",
    },
    talkToRadimus = {
      id = "talkToRadimus",
      dialog = { "Yes actually, what's involved?", "Yes, it sounds great!", "Yes." },
      highlights = {
        { coords = { 2725, 3368, 0 }, kind = "npc", name = "RADIMUS_ERKLE" },
      },
      text = "Talk to Radimus Erkle inside the Legends' Guild's grounds.",
    },
    talkToRadimusInGuild = {
      id = "talkToRadimusInGuild",
      dialog = { "Yes, I'll train now." },
      highlights = {
        { coords = { 2729, 3382, 0 }, kind = "npc", name = "RADIMUS_ERKLE" },
      },
      text = "Talk to Radimus Erkle inside the Legends' Guild.",
    },
    talkToRadimusInGuildAgain = {
      id = "talkToRadimusInGuildAgain",
      highlights = {
        { coords = { 2729, 3382, 0 }, kind = "npc", name = "RADIMUS_ERKLE" },
      },
      text = "Talk to Radimus Erkle inside the Legends' Guild once more.",
    },
    talkToUngadulu = {
      id = "talkToUngadulu",
      dialog = {
        "I need to collect some Yommi tree seeds for Gujuo.",
        "How do I grow the Yommi tree?",
        "What will you do now?",
        "Ok, thanks...",
        "How do I get out of here?",
      },
      highlights = {
        { coords = { 2792, 9328, 0 }, kind = "npc", name = "UNGADULU_GOOD" },
      },
      substeps = {
        { id = "enterMossyRockAfterFight" },
        { id = "enterFireAfterFight" },
      },
      text = "Right-click talk to Ungadulu.",
    },
    talkToUngaduluForForce = {
      id = "talkToUngaduluForForce",
      highlights = {
        { coords = { 2792, 9328, 0 }, kind = "npc", name = "UNGADULU_GOOD" },
        { id = 746, kind = "item" },
      },
      text = "Use the dark dagger on Ungadulu for the holy force.",
    },
    useAxe = {
      id = "useAxe",
      highlights = {
        { kind = "object", name = "YOMMITREE_ADULT" },
      },
      requires = {
        { name = "Rune or Dragon axe" },
      },
      text = "Use your axe on the adult yommi tree.",
    },
    useAxeAgain = {
      id = "useAxeAgain",
      highlights = {
        { kind = "object", name = "YOMMITREE_FELLED" },
      },
      requires = {
        { name = "Rune or Dragon axe" },
      },
      text = "Use your axe on the felled yommi tree.",
    },
    useBindingBookOnUngadulu = {
      id = "useBindingBookOnUngadulu",
      highlights = {
        { coords = { 2792, 9328, 0 }, kind = "npc", name = "UNGADULU_GOOD" },
        { kind = "npc", name = "UNGADULU_BAD" },
        { id = 730, kind = "item" },
      },
      requires = {
        { id = 730, name = "Binding book" },
      },
      text = "Use the binding book on Ungadulu.",
    },
    useBowlOnFireWall = {
      id = "useBowlOnFireWall",
      highlights = {
        { coords = { 2790, 9333, 0 }, kind = "object", name = "LQFIREWALL_STRAIGHT" },
        { id = 726, kind = "item" },
      },
      requires = {
        { id = 726, name = "Golden bowl" },
      },
      text = "Use the golden bowl on the wall of fire.",
    },
    useBowlOnSacredWater = {
      id = "useBowlOnSacredWater",
      highlights = {
        { kind = "object", name = "LGWATERPOOL" },
        { id = 722, kind = "item" },
      },
      requires = {
        { id = 722, name = "Blessed gold bowl" },
      },
      text = "Use the blessed bowl on the sacred water.",
    },
    useBowlOnSeeds = {
      id = "useBowlOnSeeds",
      requires = {
        { id = 735, name = "Yommi tree seeds" },
        { id = 726, name = "Golden bowl" },
      },
      text = "Use the blessed bowl of water on the yommi seeds.",
    },
    useCrystalsOnFurnace = {
      id = "useCrystalsOnFurnace",
      dialog = {
        "Yes, I can think of nothing more exciting!",
        "Yes, I want to climb over the rocks.",
      },
      highlights = {
        { coords = { 2427, 4727, 0 }, kind = "object", name = "FURNACE_LEGENDSQUEST" },
      },
      requires = {
        { id = 743, name = "Lump of crystal" },
        { id = 741, name = "Chunk of crystal" },
        { id = 742, name = "Hunk of crystal" },
      },
      text = "Follow the path down, and kill each of the 3 skeletons (Irvig, San, and Ranalph) for crystal pieces. Use them on the furnace in the north east of the area.",
    },
    useDiamond = {
      id = "useDiamond",
      highlights = {
        { coords = { 2774, 9287, 0 }, kind = "object", name = "LG_GEMPLACEROCK" },
        { id = 1601, kind = "item" },
      },
      requires = {
        { id = 1601, name = "Diamond" },
      },
      text = "Use a diamond on the south carved rock. If you have already, search it instead.",
    },
    useEarth = {
      id = "useEarth",
      highlights = {
        { coords = { 2779, 9305, 0 }, kind = "object", name = "LGANCIENTWALLDOOR" },
        { id = 557, kind = "item" },
      },
      requires = {
        { id = 557, name = "Earth rune" },
      },
      text = "Use a Earth Rune on the marked wall.",
    },
    useEmerald = {
      id = "useEmerald",
      highlights = {
        { coords = { 2757, 9297, 0 }, kind = "object", name = "LG_GEMPLACEROCK" },
        { id = 1605, kind = "item" },
      },
      requires = {
        { id = 1605, name = "Emerald" },
      },
      text = "Use a emerald on the west carved rock. If you have already, search it instead.",
    },
    useHeartOnRecess = {
      id = "useHeartOnRecess",
      highlights = {
        { coords = { 2422, 4691, 0 }, kind = "object", name = "HEART_RECESS_EMPTY" },
        { id = 744, kind = "item" },
      },
      requires = {
        { id = 744, name = "Heart crystal" },
      },
      text = "Use the heart on the recess next to the barrier to the south.",
    },
    useHeartOnRock = {
      id = "useHeartOnRock",
      highlights = {
        { coords = { 2411, 4716, 0 }, kind = "object", name = "DRAGONS_EYE_ROCK" },
        { id = 744, kind = "item" },
      },
      requires = {
        { id = 744, name = "Heart crystal" },
      },
      text = "Use the crystal heart on the mossy rock in the centre of the area.",
    },
    useJade = {
      id = "useJade",
      highlights = {
        { coords = { 2771, 9303, 0 }, kind = "object", name = "LG_GEMPLACEROCK" },
        { id = 1611, kind = "item" },
      },
      requires = {
        { id = 1611, name = "Jade" },
      },
      text = "Use a jade on the north-east carved rock. If you have already, search it instead.",
    },
    useLaw = {
      id = "useLaw",
      highlights = {
        { coords = { 2779, 9305, 0 }, kind = "object", name = "LGANCIENTWALLDOOR" },
        { id = 563, kind = "item" },
      },
      requires = {
        { id = 563, name = "Law rune" },
      },
      text = "Use a Law Rune on the marked wall.",
    },
    useLaw2 = {
      id = "useLaw2",
      highlights = {
        { coords = { 2779, 9305, 0 }, kind = "object", name = "LGANCIENTWALLDOOR" },
        { id = 563, kind = "item" },
      },
      requires = {
        { id = 563, name = "Law rune" },
      },
      text = "Use another Law Rune on the marked wall.",
    },
    useMacheteOnReeds = {
      id = "useMacheteOnReeds",
      highlights = {
        { coords = { 2836, 2916, 0 }, kind = "object", name = "TALL_REEDS" },
      },
      requires = {
        { name = "A machete" },
      },
      text = "Use a machete on the tall reeds next the Kharazi's water pool.",
    },
    useMacheteOnReedsAgain = {
      id = "useMacheteOnReedsAgain",
      highlights = {
        { coords = { 2836, 2916, 0 }, kind = "object", name = "TALL_REEDS" },
      },
      requires = {
        { name = "A machete" },
      },
      substeps = {
        { id = "enterJungleAfterSeeds" },
      },
      text = "Use a machete on the tall reeds next the Kharazi's water pool.",
    },
    useMacheteOnReedsEnd = {
      id = "useMacheteOnReedsEnd",
      highlights = {
        { coords = { 2836, 2916, 0 }, kind = "object", name = "TALL_REEDS" },
      },
      requires = {
        { name = "A machete" },
        { id = 722, name = "Blessed gold bowl" },
      },
      text = "Use a machete on the tall reeds next the Kharazi's water pool.",
    },
    useMind = {
      id = "useMind",
      highlights = {
        { coords = { 2779, 9305, 0 }, kind = "object", name = "LGANCIENTWALLDOOR" },
        { id = 558, kind = "item" },
      },
      requires = {
        { id = 558, name = "Mind rune" },
      },
      text = "Use a Mind Rune on the marked wall.",
    },
    useNotes = {
      id = "useNotes",
      dialog = { "Go ahead, make a copy!" },
      highlights = {
        { coords = { 2867, 2942, 0 }, kind = "npc", name = "JUNGLEFORESTER_M" },
        { kind = "npc", name = "JUNGLEFORESTER_F" },
      },
      requires = {
        { name = "Radimus notes" },
      },
      text = "Use the Radimus notes on a Jungle Forester outside the Kharazi Jungle. Whilst in the jungle, consider grabbing a Vanilla Pod from a Vanilla plant in the south west of the Kharazi.",
    },
    useOpal = {
      id = "useOpal",
      highlights = {
        { coords = { 2764, 9309, 0 }, kind = "object", name = "LG_GEMPLACEROCK" },
        { id = 1609, kind = "item" },
      },
      requires = {
        { id = 1609, name = "Opal" },
      },
      text = "Use an opal on the far west carved rock. If you have already, search it instead.",
    },
    useReedOnPool = {
      id = "useReedOnPool",
      highlights = {
        { coords = { 2838, 2916, 0 }, kind = "object", name = "SACRED_WATER" },
        { id = 727, kind = "item" },
      },
      requires = {
        { id = 727, name = "Hollow reed" },
        { id = 722, name = "Blessed gold bowl" },
      },
      text = "Use the reed on the water pool.",
    },
    useReedOnPoolAgain = {
      id = "useReedOnPoolAgain",
      highlights = {
        { coords = { 2838, 2916, 0 }, kind = "object", name = "SACRED_WATER" },
        { kind = "object", name = "SACRED_WATER_POLLUTED" },
        { id = 727, kind = "item" },
      },
      requires = {
        { id = 727, name = "Hollow reed" },
        { id = 722, name = "Blessed gold bowl" },
      },
      text = "Use the reed on the water pool.",
    },
    useReedOnPoolEnd = {
      id = "useReedOnPoolEnd",
      highlights = {
        { coords = { 2838, 2916, 0 }, kind = "object", name = "SACRED_WATER" },
        { id = 727, kind = "item" },
      },
      requires = {
        { id = 727, name = "Hollow reed" },
        { id = 722, name = "Blessed gold bowl" },
      },
      text = "Use the reed on the water pool.",
    },
    useRopeOnWinch = {
      id = "useRopeOnWinch",
      highlights = {
        { coords = { 2761, 9331, 0 }, kind = "object", name = "LG_WINCHDOWN_NOROPE" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the winch. If you've already done so, search it instead.",
    },
    useRuby = {
      id = "useRuby",
      highlights = {
        { coords = { 2767, 9289, 0 }, kind = "object", name = "LG_GEMPLACEROCK" },
        { id = 1603, kind = "item" },
      },
      requires = {
        { id = 1603, name = "Ruby" },
      },
      text = "Use a ruby on the south-west carved rock. If you have already, search it instead.",
    },
    useSapphire = {
      id = "useSapphire",
      highlights = {
        { coords = { 2781, 9291, 0 }, kind = "object", name = "LG_GEMPLACEROCK" },
        { id = 1607, kind = "item" },
      },
      requires = {
        { id = 1607, name = "Sapphire" },
      },
      text = "Use a sapphire on the south-east carved rock. If you have already, search it instead.",
    },
    useSoul = {
      id = "useSoul",
      highlights = {
        { coords = { 2779, 9305, 0 }, kind = "object", name = "LGANCIENTWALLDOOR" },
        { id = 566, kind = "item" },
      },
      requires = {
        { id = 566, name = "Soul rune" },
      },
      text = "Use a Soul Rune on the marked wall.",
    },
    useSpellOnDoor = {
      id = "useSpellOnDoor",
      highlights = {
        { coords = { 2763, 9314, 0 }, kind = "object", name = "LGMAGICTRIALGATECLOSED" },
      },
      requires = {
        { id = 567, name = "Unpowered orb" },
      },
      text = "Cast a charge orb spell on the ancient gate.",
    },
    useSpellOnDoorHolyForce = {
      id = "useSpellOnDoorHolyForce",
      highlights = {
        { coords = { 2763, 9314, 0 }, kind = "object", name = "LGMAGICTRIALGATECLOSED" },
      },
      requires = {
        { id = 567, name = "Unpowered orb" },
      },
      text = "Cast a charge orb spell on the ancient gate.",
    },
    useTopaz = {
      id = "useTopaz",
      highlights = {
        { coords = { 2772, 9295, 0 }, kind = "object", name = "LG_GEMPLACEROCK" },
        { id = 1613, kind = "item" },
      },
      requires = {
        { id = 1613, name = "Red topaz" },
      },
      text = "Use a topaz on the east carved rock. If you have already, search it instead.",
    },
    useTotemOnTotem = {
      id = "useTotemOnTotem",
      highlights = {
        { coords = { 2852, 2917, 0 }, kind = "object", name = "LG_TOTEM_POLE_EVIL" },
        { kind = "object", name = "LG_ORD_TOTEM_POLE" },
        { id = 749, kind = "item" },
      },
      requires = {
        { id = 749, name = "Yommi totem" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Put Protect from Melee on, and use the new totem on one of the corrupted totems. If you investigated the totem accidentally, wait for a few seconds before trying again.",
    },
    useTotemOnTotemAgain = {
      id = "useTotemOnTotemAgain",
      highlights = {
        { coords = { 2852, 2917, 0 }, kind = "object", name = "LG_TOTEM_POLE_EVIL" },
        { kind = "object", name = "LG_ORD_TOTEM_POLE" },
        { id = 749, kind = "item" },
      },
      requires = {
        { id = 749, name = "Yommi totem" },
      },
      text = "Use the new totem on one of the corrupted totems.",
    },
    useWaterOnTree = {
      id = "useWaterOnTree",
      highlights = {
        { kind = "object", name = "YOMMITREE_SAPLING" },
        { id = 726, kind = "item" },
      },
      requires = {
        { id = 726, name = "Golden bowl" },
      },
      text = "Use the golden bowl on the sapling.",
    },
    waitForBook = { id = "waitForBook", text = "Wait for the binding book to appear." },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToRadimus",
          when = {
            {
              any = {
                { box = { 2726, 3350, 2731, 3382, 0 } },
                { box = { 2721, 3363, 2725, 3382, 0 } },
                { box = { 2731, 3363, 2736, 3382, 0 } },
              },
            },
          },
        },
        { id = "talkToGuard", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          ["goto"] = "sketchEast",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                {
                  any = {
                    { widget = { "western kharazi jungle- *** completed" } },
                    {
                      all = {
                        { box = { 2753, 2880, 2815, 2940, 0 } },
                        { widget = { "you have already completed this part of the map." } },
                      },
                    },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "middle kharazi jungle- *** completed" } },
                    {
                      all = {
                        { box = { 2816, 2880, 2879, 2940, 0 } },
                        { widget = { "you have already completed this part of the map." } },
                      },
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "sketchMiddle",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                {
                  any = {
                    { widget = { "western kharazi jungle- *** completed" } },
                    {
                      all = {
                        { box = { 2753, 2880, 2815, 2940, 0 } },
                        { widget = { "you have already completed this part of the map." } },
                      },
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "sketchWest",
          when = {
            {
              any = {
                { box = { 2941, 2875, 2985, 2948, 0 } },
                { box = { 2753, 2873, 2940, 2938, 0 } },
                { box = { 2801, 2939, 2814, 2939, 0 } },
                { box = { 2757, 2939, 2784, 2939, 0 } },
              },
            },
          },
        },
        { id = "enterJungle", when = {} },
      },
      trackerValue = 1,
    },
    { id = "useNotes", trackerValue = 2 },
    {
      rules = {
        {
          id = "talkToGujuo",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "spinBull",
          when = {
            {
              any = {
                { box = { 2941, 2875, 2985, 2948, 0 } },
                { box = { 2753, 2873, 2940, 2938, 0 } },
                { box = { 2801, 2939, 2814, 2939, 0 } },
                { box = { 2757, 2939, 2784, 2939, 0 } },
              },
            },
          },
        },
        { id = "enterJungleWithRoarer", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToGujuo",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "spinBull",
          when = {
            {
              any = {
                { box = { 2941, 2875, 2985, 2948, 0 } },
                { box = { 2753, 2873, 2940, 2938, 0 } },
                { box = { 2801, 2939, 2814, 2939, 0 } },
                { box = { 2757, 2939, 2784, 2939, 0 } },
              },
            },
          },
        },
        { id = "enterJungleWithRoarer", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToGujuoAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spinBullAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveCave",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2749, 9275, 2817, 9345, 0 } },
                    { box = { 2369, 4672, 2430, 4736, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "investigateFireWall",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        {
          id = "enterMossyRock",
          when = {
            {
              any = {
                { box = { 2941, 2875, 2985, 2948, 0 } },
                { box = { 2753, 2873, 2940, 2938, 0 } },
                { box = { 2801, 2939, 2814, 2939, 0 } },
                { box = { 2757, 2939, 2784, 2939, 0 } },
              },
            },
          },
        },
        { id = "enterJungleWithRoarer", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToGujuoAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spinBullAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveCave",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2749, 9275, 2817, 9345, 0 } },
                    { box = { 2369, 4672, 2430, 4736, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "investigateFireWall",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        {
          id = "enterMossyRock",
          when = {
            {
              any = {
                { box = { 2941, 2875, 2985, 2948, 0 } },
                { box = { 2753, 2873, 2940, 2938, 0 } },
                { box = { 2801, 2939, 2814, 2939, 0 } },
                { box = { 2757, 2939, 2784, 2939, 0 } },
              },
            },
          },
        },
        { id = "enterJungleWithRoarer", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToGujuoAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spinBullAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveCave",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2749, 9275, 2817, 9345, 0 } },
                    { box = { 2369, 4672, 2430, 4736, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "investigateFireWall",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        {
          id = "enterMossyRock",
          when = {
            {
              any = {
                { box = { 2941, 2875, 2985, 2948, 0 } },
                { box = { 2753, 2873, 2940, 2938, 0 } },
                { box = { 2801, 2939, 2814, 2939, 0 } },
                { box = { 2757, 2939, 2784, 2939, 0 } },
              },
            },
          },
        },
        { id = "enterJungleWithRoarer", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "fightNezikchenedInFire",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2789, 9325, 2796, 9332, 0 } },
                    { box = { 2788, 9328, 2797, 9329, 0 } },
                    { box = { 2792, 9324, 2793, 9333, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useBindingBookOnUngadulu",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2789, 9325, 2796, 9332, 0 } },
                    { box = { 2788, 9328, 2797, 9329, 0 } },
                    { box = { 2792, 9324, 2793, 9333, 0 } },
                  },
                },
                { has = 730 },
              },
            },
          },
        },
        {
          id = "useBowlOnFireWall",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2749, 9275, 2817, 9345, 0 } },
                    { box = { 2369, 4672, 2430, 4736, 0 } },
                  },
                },
                { has = 730 },
                { has = 726 },
              },
            },
          },
        },
        {
          id = "enterMossyRockWithBowl",
          when = {
            {
              all = {
                { has = 730 },
                { has = 726 },
              },
            },
          },
        },
        {
          ["goto"] = "blessBowl",
          when = {
            { has = 730 },
          },
        },
        {
          ["goto"] = "gemPuzzle",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "runePuzzle",
          when = {
            {
              any = {
                { has = 720 },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToGujuoAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spinBullAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveCave",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        { id = "enterJungleWithRoarer", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "fightNezikchenedInFire",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2789, 9325, 2796, 9332, 0 } },
                    { box = { 2788, 9328, 2797, 9329, 0 } },
                    { box = { 2792, 9324, 2793, 9333, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useBindingBookOnUngadulu",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2789, 9325, 2796, 9332, 0 } },
                    { box = { 2788, 9328, 2797, 9329, 0 } },
                    { box = { 2792, 9324, 2793, 9333, 0 } },
                  },
                },
                { has = 730 },
              },
            },
          },
        },
        {
          id = "useBowlOnFireWall",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2749, 9275, 2817, 9345, 0 } },
                    { box = { 2369, 4672, 2430, 4736, 0 } },
                  },
                },
                { has = 730 },
                { has = 726 },
              },
            },
          },
        },
        {
          id = "enterMossyRockWithBowl",
          when = {
            {
              all = {
                { has = 730 },
                { has = 726 },
              },
            },
          },
        },
        {
          ["goto"] = "blessBowl",
          when = {
            { has = 730 },
          },
        },
        {
          ["goto"] = "gemPuzzle",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "runePuzzle",
          when = {
            {
              any = {
                { has = 720 },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToGujuoAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spinBullAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveCave",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        { id = "enterJungleWithRoarer", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "fightNezikchenedInFire",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2789, 9325, 2796, 9332, 0 } },
                    { box = { 2788, 9328, 2797, 9329, 0 } },
                    { box = { 2792, 9324, 2793, 9333, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useBindingBookOnUngadulu",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2789, 9325, 2796, 9332, 0 } },
                    { box = { 2788, 9328, 2797, 9329, 0 } },
                    { box = { 2792, 9324, 2793, 9333, 0 } },
                  },
                },
                { has = 730 },
              },
            },
          },
        },
        {
          id = "useBowlOnFireWall",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2749, 9275, 2817, 9345, 0 } },
                    { box = { 2369, 4672, 2430, 4736, 0 } },
                  },
                },
                { has = 730 },
                { has = 726 },
              },
            },
          },
        },
        {
          id = "enterMossyRockWithBowl",
          when = {
            {
              all = {
                { has = 730 },
                { has = 726 },
              },
            },
          },
        },
        {
          ["goto"] = "blessBowl",
          when = {
            { has = 730 },
          },
        },
        {
          ["goto"] = "gemPuzzle",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "runePuzzle",
          when = {
            {
              any = {
                { has = 720 },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToGujuoAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spinBullAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveCave",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        { id = "enterJungleWithRoarer", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "fightNezikchenedInFire",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2789, 9325, 2796, 9332, 0 } },
                    { box = { 2788, 9328, 2797, 9329, 0 } },
                    { box = { 2792, 9324, 2793, 9333, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useBindingBookOnUngadulu",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2789, 9325, 2796, 9332, 0 } },
                    { box = { 2788, 9328, 2797, 9329, 0 } },
                    { box = { 2792, 9324, 2793, 9333, 0 } },
                  },
                },
                { has = 730 },
              },
            },
          },
        },
        {
          id = "useBowlOnFireWall",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2749, 9275, 2817, 9345, 0 } },
                    { box = { 2369, 4672, 2430, 4736, 0 } },
                  },
                },
                { has = 730 },
                { has = 726 },
              },
            },
          },
        },
        {
          id = "enterMossyRockWithBowl",
          when = {
            {
              all = {
                { has = 730 },
                { has = 726 },
              },
            },
          },
        },
        {
          ["goto"] = "blessBowl",
          when = {
            { has = 730 },
          },
        },
        {
          ["goto"] = "gemPuzzle",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "runePuzzle",
          when = {
            {
              any = {
                { has = 720 },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToGujuoAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "spinBullAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveCave",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        { id = "enterJungleWithRoarer", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "useBowlOnSeeds",
          when = {
            { has = 735 },
          },
        },
        {
          id = "talkToUngadulu",
          when = {
            {
              any = {
                { box = { 2789, 9325, 2796, 9332, 0 } },
                { box = { 2788, 9328, 2797, 9329, 0 } },
                { box = { 2792, 9324, 2793, 9333, 0 } },
              },
            },
          },
        },
        {
          id = "enterFireAfterFight",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        { id = "enterMossyRockAfterFight", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "useReedOnPool",
          when = {
            { has = 727 },
          },
        },
        {
          id = "leaveCaveWithSeed",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        { id = "useMacheteOnReedsAgain", when = {} },
      },
      trackerValue = 13,
    },
    {
      rules = {
        {
          id = "talkToGujuoAfterSeeds",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "spinBullAfterSeeds",
          when = {
            {
              any = {
                { box = { 2941, 2875, 2985, 2948, 0 } },
                { box = { 2753, 2873, 2940, 2938, 0 } },
                { box = { 2801, 2939, 2814, 2939, 0 } },
                { box = { 2757, 2939, 2784, 2939, 0 } },
              },
            },
          },
        },
        { id = "enterJungleAfterSeeds", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          id = "drinkBraveryPotionAndClimbDown",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2754, 9316, 2771, 9340, 0 } },
                    { box = { 2772, 9316, 2779, 9330, 0 } },
                  },
                },
                {
                  all = {
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useRopeOnWinch",
          when = {
            {
              any = {
                { box = { 2754, 9316, 2771, 9340, 0 } },
                { box = { 2772, 9316, 2779, 9330, 0 } },
              },
            },
          },
        },
        {
          id = "useSpellOnDoor",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          id = "searchMarkedWallToSource",
          when = {
            {
              any = {
                { box = { 2785, 9276, 2823, 9313, 0 } },
                { box = { 2779, 9300, 2784, 9313, 0 } },
                { box = { 2774, 9307, 2778, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "enterGate2ToSource",
          when = {
            { box = { 2807, 9314, 2812, 9331, 0 } },
          },
        },
        {
          id = "enterGate1ToSource",
          when = {
            {
              any = {
                { box = { 2804, 9332, 2812, 9342, 0 } },
                { box = { 2799, 9336, 2803, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "enterBookcaseToSource",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2780, 9317, 2803, 9335, 0 } },
                    { box = { 2770, 9336, 2797, 9343, 0 } },
                  },
                },
                { has = 739 },
              },
            },
          },
        },
        {
          id = "enterMossyRockToSource",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { has = 739 },
              },
            },
          },
        },
        {
          id = "enterJungleToGoToSource",
          when = {
            { has = 739 },
          },
        },
        {
          id = "addArdrigalToSnake",
          when = {
            { has = 737 },
          },
        },
        {
          id = "addSnake",
          when = {
            { has = 738 },
          },
        },
        { id = "addArdrigal", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "useCrystalsOnFurnace",
          when = {
            { box = { 2369, 4672, 2430, 4736, 0 } },
          },
        },
        {
          id = "climbDownWinch",
          when = {
            {
              any = {
                { box = { 2754, 9316, 2771, 9340, 0 } },
                { box = { 2772, 9316, 2779, 9330, 0 } },
              },
            },
          },
        },
        {
          id = "useSpellOnDoor",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          id = "searchMarkedWallToSource",
          when = {
            {
              any = {
                { box = { 2785, 9276, 2823, 9313, 0 } },
                { box = { 2779, 9300, 2784, 9313, 0 } },
                { box = { 2774, 9307, 2778, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "enterGate2ToSource",
          when = {
            { box = { 2807, 9314, 2812, 9331, 0 } },
          },
        },
        {
          id = "enterGate1ToSource",
          when = {
            {
              any = {
                { box = { 2804, 9332, 2812, 9342, 0 } },
                { box = { 2799, 9336, 2803, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "enterBookcaseToSource",
          when = {
            {
              any = {
                { box = { 2780, 9317, 2803, 9335, 0 } },
                { box = { 2770, 9336, 2797, 9343, 0 } },
              },
            },
          },
        },
        { id = "enterMossyRockForViyeldi", when = {} },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          id = "useHeartOnRecess",
          when = {
            {
              all = {
                { box = { 2369, 4672, 2430, 4736, 0 } },
                { has = 744 },
              },
            },
          },
        },
        {
          id = "useHeartOnRock",
          when = {
            { box = { 2369, 4672, 2430, 4736, 0 } },
          },
        },
        {
          id = "climbDownWinch",
          when = {
            {
              any = {
                { box = { 2754, 9316, 2771, 9340, 0 } },
                { box = { 2772, 9316, 2779, 9330, 0 } },
              },
            },
          },
        },
        {
          id = "useSpellOnDoor",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          id = "searchMarkedWallToSource",
          when = {
            {
              any = {
                { box = { 2785, 9276, 2823, 9313, 0 } },
                { box = { 2779, 9300, 2784, 9313, 0 } },
                { box = { 2774, 9307, 2778, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "enterGate2ToSource",
          when = {
            { box = { 2807, 9314, 2812, 9331, 0 } },
          },
        },
        {
          id = "enterGate1ToSource",
          when = {
            {
              any = {
                { box = { 2804, 9332, 2812, 9342, 0 } },
                { box = { 2799, 9336, 2803, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "enterBookcaseToSource",
          when = {
            {
              any = {
                { box = { 2780, 9317, 2803, 9335, 0 } },
                { box = { 2770, 9336, 2797, 9343, 0 } },
              },
            },
          },
        },
        { id = "enterMossyRockForViyeldi", when = {} },
      },
      trackerValue = 17,
    },
    {
      rules = {
        {
          id = "talkToEchned",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pushBoulder",
          when = {
            { box = { 2369, 4672, 2430, 4736, 0 } },
          },
        },
        {
          id = "climbDownWinch",
          when = {
            {
              any = {
                { box = { 2754, 9316, 2771, 9340, 0 } },
                { box = { 2772, 9316, 2779, 9330, 0 } },
              },
            },
          },
        },
        {
          id = "useSpellOnDoor",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          id = "searchMarkedWallToSource",
          when = {
            {
              any = {
                { box = { 2785, 9276, 2823, 9313, 0 } },
                { box = { 2779, 9300, 2784, 9313, 0 } },
                { box = { 2774, 9307, 2778, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "enterGate2ToSource",
          when = {
            { box = { 2807, 9314, 2812, 9331, 0 } },
          },
        },
        {
          id = "enterGate1ToSource",
          when = {
            {
              any = {
                { box = { 2804, 9332, 2812, 9342, 0 } },
                { box = { 2799, 9336, 2803, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "enterBookcaseToSource",
          when = {
            {
              any = {
                { box = { 2780, 9317, 2803, 9335, 0 } },
                { box = { 2770, 9336, 2797, 9343, 0 } },
              },
            },
          },
        },
        { id = "enterMossyRockForViyeldi", when = {} },
      },
      trackerValue = 18,
    },
    {
      rules = {
        {
          id = "talkToEchned",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pushBoulder",
          when = {
            { box = { 2369, 4672, 2430, 4736, 0 } },
          },
        },
        {
          id = "climbDownWinch",
          when = {
            {
              any = {
                { box = { 2754, 9316, 2771, 9340, 0 } },
                { box = { 2772, 9316, 2779, 9330, 0 } },
              },
            },
          },
        },
        {
          id = "useSpellOnDoor",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          id = "searchMarkedWallToSource",
          when = {
            {
              any = {
                { box = { 2785, 9276, 2823, 9313, 0 } },
                { box = { 2779, 9300, 2784, 9313, 0 } },
                { box = { 2774, 9307, 2778, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "enterGate2ToSource",
          when = {
            { box = { 2807, 9314, 2812, 9331, 0 } },
          },
        },
        {
          id = "enterGate1ToSource",
          when = {
            {
              any = {
                { box = { 2804, 9332, 2812, 9342, 0 } },
                { box = { 2799, 9336, 2803, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "enterBookcaseToSource",
          when = {
            {
              any = {
                { box = { 2780, 9317, 2803, 9335, 0 } },
                { box = { 2770, 9336, 2797, 9343, 0 } },
              },
            },
          },
        },
        { id = "enterMossyRockForViyeldi", when = {} },
      },
      trackerValue = 19,
    },
    {
      rules = {
        {
          ["goto"] = "saveViy",
          when = {
            { has = 748 },
          },
        },
        { ["goto"] = "killViy", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "useBowlOnSacredWater",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pushBoulderAfterFight",
          when = {
            { box = { 2369, 4672, 2430, 4736, 0 } },
          },
        },
        {
          id = "climbDownWinch",
          when = {
            {
              any = {
                { box = { 2754, 9316, 2771, 9340, 0 } },
                { box = { 2772, 9316, 2779, 9330, 0 } },
              },
            },
          },
        },
        {
          id = "useSpellOnDoor",
          when = {
            {
              any = {
                { box = { 2753, 9281, 2785, 9299, 0 } },
                { box = { 2754, 9300, 2778, 9307, 0 } },
                { box = { 2754, 9308, 2771, 9313, 0 } },
              },
            },
          },
        },
        {
          id = "searchMarkedWallToSource",
          when = {
            {
              any = {
                { box = { 2785, 9276, 2823, 9313, 0 } },
                { box = { 2779, 9300, 2784, 9313, 0 } },
                { box = { 2774, 9307, 2778, 9313, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "enterGate2ToSource",
          when = {
            { box = { 2807, 9314, 2812, 9331, 0 } },
          },
        },
        {
          id = "enterGate1ToSource",
          when = {
            {
              any = {
                { box = { 2804, 9332, 2812, 9342, 0 } },
                { box = { 2799, 9336, 2803, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "enterBookcaseToSource",
          when = {
            {
              any = {
                { box = { 2780, 9317, 2803, 9335, 0 } },
                { box = { 2770, 9336, 2797, 9343, 0 } },
              },
            },
          },
        },
        { id = "enterMossyRockForViyeldi", when = {} },
      },
      trackerValue = 22,
    },
    {
      rules = {
        {
          id = "pickUpTotem",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "craftTree",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useAxeAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useAxe",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useWaterOnTree",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "plantSeed",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { has = 726 },
              },
            },
          },
        },
        {
          id = "useReedOnPoolEnd",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { has = 727 },
              },
            },
          },
        },
        {
          id = "useMacheteOnReedsEnd",
          when = {
            {
              any = {
                { box = { 2941, 2875, 2985, 2948, 0 } },
                { box = { 2753, 2873, 2940, 2938, 0 } },
                { box = { 2801, 2939, 2814, 2939, 0 } },
                { box = { 2757, 2939, 2784, 2939, 0 } },
              },
            },
          },
        },
        {
          id = "returnToSurface",
          when = {
            {
              any = {
                { box = { 2749, 9275, 2817, 9345, 0 } },
                { box = { 2369, 4672, 2430, 4736, 0 } },
              },
            },
          },
        },
        { id = "enterJungleToPlant", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "killRanalph",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killIrvig",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killSan",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "defeatDemon",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "useTotemOnTotem", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "killRanalph",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killIrvig",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killSan",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "defeatDemon",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "useTotemOnTotem", when = {} },
      },
      trackerValue = 31,
    },
    {
      rules = {
        {
          id = "killRanalph",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killIrvig",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killSan",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "defeatDemon",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "useTotemOnTotem", when = {} },
      },
      trackerValue = 32,
    },
    {
      rules = {
        {
          id = "killRanalph",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killIrvig",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killSan",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "defeatDemon",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "useTotemOnTotem", when = {} },
      },
      trackerValue = 33,
    },
    {
      rules = {
        {
          id = "killRanalph",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killIrvig",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killSan",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "defeatDemon",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2941, 2875, 2985, 2948, 0 } },
                    { box = { 2753, 2873, 2940, 2938, 0 } },
                    { box = { 2801, 2939, 2814, 2939, 0 } },
                    { box = { 2757, 2939, 2784, 2939, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "useTotemOnTotem", when = {} },
      },
      trackerValue = 34,
    },
    { id = "useTotemOnTotemAgain", trackerValue = 35 },
    {
      rules = {
        {
          id = "returnToRadimus",
          when = {
            { has = 750 },
          },
        },
        {
          id = "talkToGujouForTotem",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "summonGujou", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "returnToRadimus",
          when = {
            { has = 750 },
          },
        },
        {
          id = "talkToGujouForTotem",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "summonGujou", when = {} },
      },
      trackerValue = 45,
    },
    { id = "talkToRadimusInGuild", trackerValue = 50 },
    { id = "talkToRadimusInGuild", trackerValue = 55 },
    { id = "talkToRadimusInGuild", trackerValue = 60 },
    { id = "talkToRadimusInGuild", trackerValue = 65 },
    { id = "talkToRadimusInGuildAgain", trackerValue = 70 },
  },
  spec = "1.0",
}
