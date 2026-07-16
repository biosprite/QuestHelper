return {
  id = "the_feud",
  title = "The Feud",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MAIN_FEUD_VAR" },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 800 },
    { id = 1741, name = "Leather or Graceful Gloves" },
    { id = -1, name = "Combat Gear bring Range or Mage Gear if safe spotting.", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 2566, name = "Ring of dueling" },
      { id = 19475, name = "Pollnivneach teleport" },
    },
  },
  enemies = {
    { name = "Bandit Champion (level 70) - Safespottable" },
    { name = "Tough Guy (level 75) - Safespottable" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "15000 Thieving XP",
      "500 x Coins",
      "1 x Oak Blackjack",
      "1 x Desert Disguise",
      "1 x Willow Blackjack",
      "1 x An Adamant Scimitar",
      "Ability to blackjack.",
      "Access to the Rogue Trader minigame",
    },
  },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coins", quantity = -1 },
      },
      steps = { "topStep" },
      name = "Starting out",
    },
    {
      requirements = {
        { id = 995, name = "Coins", quantity = -1 },
      },
      steps = { "buyDisguiseGear", "createDisguise", "goToShantay", "talkToRugMerchant", "drunkenAli" },
      name = "Pollnivneach",
    },
    {
      requirements = {
        { id = 995, name = "Coins", quantity = -1 },
      },
      steps = { "talkToThug", "talkToBandit", "talkToCamelman", "talkToBanditReturnedCamel", "talkToMenaphiteReturnedCamel" },
      name = "Find the beef between the two factions",
    },
    {
      requirements = {
        { id = 995, name = "Coins", quantity = -1 },
      },
      steps = { "talkToAliTheOperator", "pickpocketVillager", "pickPocketVillagerWithUrchin", "getBlackjackFromAli", "blackjackVillager" },
      name = "First job",
    },
    {
      requirements = {
        { name = "Desert Disguise" },
        { name = "Leather or Graceful Gloves" },
      },
      steps = { "talkToAliToGetSecondJob", "hideBehindCactus", "openTheDoor", "goUpStairs", "crackTheSafe", "giveTheJewelsToAli" },
      name = "Second job",
    },
    {
      requirements = {
        { id = 995, name = "Coins", quantity = -1 },
      },
      steps = {
        "talkMenaphiteToFindTraitor",
        "tellAliYouFoundTraitor",
        "talkToAliTheBarman",
        "talkToAliTheHag",
        "giveCoinToSnakeCharmer",
        "catchSnake",
        "giveSnakeToHag",
        "talkToAliTheKebabSalesman",
        "getDung",
        "givenDungToHag",
        "poisonTheDrink",
        "tellAliOperatorPoisoned",
      },
      name = "Rising up",
    },
    {
      requirements = {
        { id = -1, name = "Combat Gear bring Range or Mage Gear if safe spotting.", quantity = -1 },
      },
      steps = {
        "talkToMenaphiteLeader",
        "talkToAVillager",
        "talkToBanditLeader",
        "talkToAVillagerToSpawnMayor",
        "talkToMayor",
        "finishQuest",
      },
      name = "Finishing off",
    },
  },
  stepDefs = {
    blackjackVillager = {
      id = "blackjackVillager",
      highlights = {
        { kind = "npc", name = "FEUD_VILLAGER_1_1" },
        { kind = "npc", name = "FEUD_VILLAGER_2_1" },
        { kind = "npc", name = "FEUD_VILLAGER_2_3" },
        { kind = "npc", name = "FEUD_VILLAGER_3_1" },
        { kind = "npc", name = "FEUD_VILLAGER_3_3" },
      },
      text = "Lure a villager to secluded place or an empty building, knock them out and then pickpocket them.",
    },
    buyDisguiseGear = {
      id = "buyDisguiseGear",
      dialog = { "Okay." },
      highlights = {
        { coords = { 3304, 3211, 0 }, kind = "npc", name = "FEUD_ALI_M" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = -1 },
      },
      text = "Buy a Kharidian Headpiece and a Fake Beard to create a disguise.",
    },
    catchSnake = {
      id = "catchSnake",
      highlights = {
        { coords = { 3332, 2958, 0 }, kind = "npc", name = "FEUD_DESERT_SNAKE" },
        { id = 4605, kind = "item" },
      },
      requires = {
        { id = 4605, name = "Snake Charm" },
        { id = 4606, name = "Snake Basket" },
      },
      text = "Use the Snake Charm on a snake to capture it.",
    },
    crackTheSafe = {
      id = "crackTheSafe",
      highlights = {
        { kind = "object", name = "FEUD_MAYORS_PICTURE" },
      },
      text = "Search the painting to reveal the safe. Enter the code 1, 1, 2, 3, 5, 8.",
    },
    createDisguise = {
      id = "createDisguise",
      requires = {
        { name = "Kharidian Headpiece" },
        { id = 4593, name = "Fake Beard" },
      },
      text = "Create a disguise by using the Kharidian Headpiece on the Fake Beard.",
    },
    drunkenAli = {
      id = "drunkenAli",
      highlights = {
        { coords = { 3360, 2957, 0 }, kind = "npc", name = "FEUD_JALAL_THE_DRUNK" },
        { id = 1917, kind = "item" },
      },
      requires = {
        { id = 1917, name = "Beer", quantity = 3 },
      },
      text = "Buy 3 beers from the bartender and use them on Drunken Ali to get him to explain where his son is. Talk with him between beers",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 3304, 3211, 0 }, kind = "npc", name = "FEUD_ALI_M" },
      },
      text = "Talk to Ali Morrisane in Al Kharid to finish the quest.",
    },
    getBlackjackFromAli = {
      id = "getBlackjackFromAli",
      dialog = { "Yeah, I could do with a bit of advice." },
      highlights = {
        { coords = { 3332, 2948, 0 }, kind = "npc", name = "FEUD_EGYPTIAN_MINDER" },
      },
      text = "Talk to Ali the Operator to get a blackjack.",
    },
    getDung = {
      id = "getDung",
      highlights = {
        { coords = { 3343, 2960, 0 }, kind = "object", name = "FEUD_FOODTROUGH2" },
      },
      requires = {
        { name = "Red Hot Sauce" },
      },
      text = 'Use the Red Hot Sauce on the Trough and wait for a Camel to poop out the dung.\n Only pickup brown/Ugthanki dung, if you plan to do "My Arm\'s Big Adventure" or "Forgettable Tale of a Drunken Dwarf" then you may want to grab four more Ugthanki dung.',
    },
    giveCoinToSnakeCharmer = {
      id = "giveCoinToSnakeCharmer",
      highlights = {
        { coords = { 3355, 2953, 0 }, kind = "object", name = "FEUD_MONEY_BOWL" },
        { id = 995, kind = "item" },
      },
      requires = {
        { id = 995, name = "Coins" },
      },
      text = "Use coins on the snake charmer's money pot to get a snake charm and a snake basket.",
    },
    giveSnakeToHag = {
      id = "giveSnakeToHag",
      highlights = {
        { coords = { 3345, 2986, 0 }, kind = "npc", name = "FEUD_HAG" },
      },
      requires = {
        { name = "Snake Basket (Full)" },
      },
      text = "Give the snake to Ali the Hag.",
    },
    giveTheJewelsToAli = {
      id = "giveTheJewelsToAli",
      highlights = {
        { coords = { 3332, 2948, 0 }, kind = "npc", name = "FEUD_EGYPTIAN_MINDER" },
      },
      text = "Give Ali the Operator the jewels to get your final task from him.",
    },
    givenDungToHag = {
      id = "givenDungToHag",
      highlights = {
        { coords = { 3345, 2986, 0 }, kind = "npc", name = "FEUD_HAG" },
      },
      requires = {
        { id = 4601, name = "Dung" },
      },
      text = "Talk to Ali the Hag and give her the dung.",
    },
    goToShantay = {
      id = "goToShantay",
      highlights = {
        { coords = { 3304, 3116, 0 }, kind = "object", name = "SHANTAY_PASS_HENGE_DOORWAY" },
      },
      requires = {
        { id = 1854, name = "Shantay Pass" },
      },
      text = "Go through Shantay Pass.",
    },
    goUpStairs = {
      id = "goUpStairs",
      highlights = {
        { kind = "object", name = "FEUD_INSIDESTAIRS_BASE" },
      },
      text = "Go up the stairs.",
    },
    hideBehindCactus = {
      id = "hideBehindCactus",
      highlights = {
        { coords = { 3364, 2968, 0 }, kind = "object", name = "FEUD_CACTUS_ROW" },
      },
      requires = {
        { name = "Leather or Graceful Gloves" },
        { name = "Desert Disguise" },
      },
      text = "Hide behind the cactus",
    },
    killMenaphiteThug = {
      id = "killMenaphiteThug",
      text = "Kill the Menaphite Thug. You can safespot him inside the tent by using a chair, if he's not spawned then talk to the Menaphite Leader again.",
    },
    openTheDoor = {
      id = "openTheDoor",
      highlights = {
        { kind = "object", name = "FEUD_CLOSED_DOOR_LEFT" },
        { id = 6240, kind = "object" },
        { id = 4589, kind = "item" },
      },
      requires = {
        { id = 4589, name = "Keys" },
      },
      text = "Open the door.",
    },
    pickPocketVillagerWithUrchin = {
      id = "pickPocketVillagerWithUrchin",
      highlights = {
        { kind = "npc", name = "FEUD_STREET_URCHIN" },
      },
      text = "Lure a villager then talk to a street urchin and get them to distract a villager, once he has them distracted pickpocket them from behind.",
    },
    pickpocketVillager = {
      id = "pickpocketVillager",
      highlights = {
        { coords = { 3356, 2962, 0 }, kind = "npc", name = "FEUD_VILLAGER_1_1" },
        { kind = "npc", name = "FEUD_VILLAGER_2_1" },
        { kind = "npc", name = "FEUD_VILLAGER_3_1" },
      },
      text = "Pickpocket a villager.",
    },
    poisonTheDrink = {
      id = "poisonTheDrink",
      highlights = {
        { coords = { 3356, 2957, 0 }, kind = "object", name = "FEUD_POISON_BEER_TABLE" },
      },
      requires = {
        { name = "Hag's Poison" },
      },
      text = "Use the poison on the beer glass to kill Traitorous Ali.",
    },
    talkMenaphiteToFindTraitor = {
      id = "talkMenaphiteToFindTraitor",
      highlights = {
        { coords = { 3347, 2955, 0 }, kind = "npc", name = "FEUD_EGYPTIAN_DOORMAN_1" },
      },
      text = "Talk to a Menaphite member to find the traitor.",
    },
    talkToAVillager = {
      id = "talkToAVillager",
      highlights = {
        { kind = "npc", name = "FEUD_VILLAGER_1_1" },
        { kind = "npc", name = "FEUD_VILLAGER_1_3" },
        { kind = "npc", name = "FEUD_VILLAGER_2_1" },
        { kind = "npc", name = "FEUD_VILLAGER_2_3" },
        { kind = "npc", name = "FEUD_VILLAGER_3_1" },
        { kind = "npc", name = "FEUD_VILLAGER_3_3" },
      },
      text = "Talk to a villager and they will be angry you broke the balance of power.",
    },
    talkToAVillagerToSpawnMayor = {
      id = "talkToAVillagerToSpawnMayor",
      highlights = {
        { kind = "npc", name = "FEUD_VILLAGER_1_1" },
        { kind = "npc", name = "FEUD_VILLAGER_1_3" },
        { kind = "npc", name = "FEUD_VILLAGER_2_1" },
        { kind = "npc", name = "FEUD_VILLAGER_2_3" },
        { kind = "npc", name = "FEUD_VILLAGER_3_1" },
        { kind = "npc", name = "FEUD_VILLAGER_3_3" },
      },
      text = "Talk to a villager and they will be angry still.",
    },
    talkToAliTheBarman = {
      id = "talkToAliTheBarman",
      dialog = { "I'm looking for Traitorous Ali.", "No thanks I'm ok." },
      highlights = {
        { coords = { 3361, 2956, 0 }, kind = "npc", name = "FEUD_FAISAL_THE_BARMAN" },
      },
      text = "Talk to Ali the Barman to find out where Traitorous Ali is.",
    },
    talkToAliTheHag = {
      id = "talkToAliTheHag",
      highlights = {
        { coords = { 3345, 2986, 0 }, kind = "npc", name = "FEUD_HAG" },
      },
      text = "Talk to Ali the Hag to ask her to make some poison for you.",
    },
    talkToAliTheKebabSalesman = {
      id = "talkToAliTheKebabSalesman",
      dialog = { "Would you sell me that bottle of special kebab sauce?", "No thanks, I'm good." },
      highlights = {
        { coords = { 3352, 2975, 0 }, kind = "npc", name = "FEUD_KEBABMAN" },
      },
      text = "Talk to Ali the Kebab Salesman to get a special sauce to use.",
    },
    talkToAliTheOperator = {
      id = "talkToAliTheOperator",
      dialog = { "Yes, of course, those bandits should be taught a lesson." },
      highlights = {
        { coords = { 3332, 2948, 0 }, kind = "npc", name = "FEUD_EGYPTIAN_MINDER" },
      },
      text = "Talk to Ali the Operator to get a job from him.",
    },
    talkToAliToGetSecondJob = {
      id = "talkToAliToGetSecondJob",
      highlights = {
        { coords = { 3332, 2948, 0 }, kind = "npc", name = "FEUD_EGYPTIAN_MINDER" },
      },
      text = "Talk to Ali the Operator to get the second job.",
    },
    talkToBandit = {
      id = "talkToBandit",
      highlights = {
        { coords = { 3362, 2993, 0 }, kind = "npc", name = "FEUD_ARABIAN_GUARD1_1" },
      },
      text = "Talk to a bandit to figure out their issues with the Menaphites.",
    },
    talkToBanditLeader = {
      id = "talkToBanditLeader",
      highlights = {
        { coords = { 3353, 3002, 0 }, kind = "npc", name = "FEUD_BANDIT_BOSS_VIS" },
      },
      text = "Talk to the Bandit Leader and be prepared to fight a Bandit Champion. You can safe spot him with the stool.",
    },
    talkToBanditReturnedCamel = {
      id = "talkToBanditReturnedCamel",
      highlights = {
        { coords = { 3362, 2993, 0 }, kind = "npc", name = "FEUD_ARABIAN_GUARD1_1" },
      },
      text = "Tell the bandits that the Menaphites have agreed to return the camel.",
    },
    talkToCamelman = {
      id = "talkToCamelman",
      dialog = {
        "Are those camels around the side for sale?",
        "What price do you want for both of them?",
        "Would 500 gold coins for the pair of them do?",
      },
      highlights = {
        { coords = { 3350, 2966, 0 }, kind = "npc", name = "FEUD_SAMI_THE_DISCOUNT_CAMEL_SELLER" },
      },
      text = "Talk to Ali the Camel Man to try and get two camels to solve the dispute",
    },
    talkToMayor = {
      id = "talkToMayor",
      highlights = {
        { coords = { 3360, 2972, 0 }, kind = "npc", name = "FEUD_MAYOR_GEOM" },
      },
      text = "Talk to Ali the Mayor and get your due congratulations.",
    },
    talkToMenaphiteLeader = {
      id = "talkToMenaphiteLeader",
      highlights = {
        { kind = "npc", name = "FEUD_MENAP_BOSS_VIS" },
      },
      substeps = {
        { id = "killMenaphiteThug" },
      },
      text = "Talk to the Menaphite Leader and prepare for a fight against a tough guy. You can safespot him inside the tent by using a chair.",
    },
    talkToMenaphiteReturnedCamel = {
      id = "talkToMenaphiteReturnedCamel",
      highlights = {
        { coords = { 3347, 2955, 0 }, kind = "npc", name = "FEUD_EGYPTIAN_DOORMAN_1" },
      },
      text = "Tell the Menaphites that the bandits have agreed to return the camel.",
    },
    talkToRugMerchant = {
      id = "talkToRugMerchant",
      dialog = { "Pollnivneach" },
      highlights = {
        { coords = { 3311, 3109, 0 }, kind = "npc", name = "MAGIC_CARPET_SELLER1" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = -1 },
      },
      text = "Talk to the rug merchant and travel to Pollnivneach via magic carpet.",
    },
    talkToThug = {
      id = "talkToThug",
      highlights = {
        { coords = { 3347, 2955, 0 }, kind = "npc", name = "FEUD_EGYPTIAN_DOORMAN_1" },
      },
      text = "Talk to a Menaphite Thug to figure out how their dispute started with the bandits.",
    },
    tellAliOperatorPoisoned = {
      id = "tellAliOperatorPoisoned",
      highlights = {
        { coords = { 3332, 2948, 0 }, kind = "npc", name = "FEUD_EGYPTIAN_MINDER" },
      },
      text = "Talk to Ali the Operator and tell him he is dead.",
    },
    tellAliYouFoundTraitor = {
      id = "tellAliYouFoundTraitor",
      highlights = {
        { coords = { 3332, 2948, 0 }, kind = "npc", name = "FEUD_EGYPTIAN_MINDER" },
      },
      text = "Talk to Ali and tell him you have found the traitor.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Are you really the greatest salesman in the world?", "I'd like to help you, but...", "Yes." },
      highlights = {
        { coords = { 3304, 3211, 0 }, kind = "npc", name = "FEUD_ALI_M" },
      },
      text = "Talk to Ali Morrisane in Al Kharid to start the quest.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "drunkenAli",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3320, 2926, 3381, 3006, 0 } },
              },
            },
          },
        },
        {
          id = "talkToRugMerchant",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3278, 3086, 3325, 3116, 0 } },
              },
            },
          },
        },
        {
          id = "buyDisguiseGear",
          when = {
            {
              all = {
                {
                  ["not"] = { box = { 3278, 3086, 3325, 3116, 0 } },
                },
                {
                  ["not"] = { UNSUPPORTED = true },
                },
                {
                  ["not"] = {
                    all = {
                      { has = 4593 },
                      { UNSUPPORTED = true },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "createDisguise",
          when = {
            {
              all = {
                {
                  ["not"] = { box = { 3278, 3086, 3325, 3116, 0 } },
                },
                {
                  ["not"] = { UNSUPPORTED = true },
                },
                { has = 4593 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goToShantay",
          when = {
            {
              all = {
                {
                  ["not"] = { box = { 3278, 3086, 3325, 3116, 0 } },
                },
                { has = 1854 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3310, 3109, 0 }, kind = "npc", name = "SHANTAY" },
          },
          requires = {
            { id = 995, name = "Coins", quantity = -1 },
          },
          text = "Buy a shantay pass from Shantay.",
          when = {},
        },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "talkToCamelman",
          when = {
            { eq = 3, varbit = "FEUD_VAR_TALK_GANGS" },
          },
        },
        {
          id = "talkToBandit",
          when = {
            { eq = 2, varbit = "FEUD_VAR_TALK_GANGS" },
          },
        },
        { id = "talkToThug", when = {} },
      },
      trackerValue = 2,
    },
    { id = "talkToCamelman", trackerValue = 3 },
    {
      rules = {
        {
          id = "talkToMenaphiteReturnedCamel",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToBanditReturnedCamel", when = {} },
      },
      trackerValue = 4,
    },
    { id = "talkToAliTheOperator", trackerValue = 5 },
    { id = "pickpocketVillager", trackerValue = 6 },
    { id = "pickPocketVillagerWithUrchin", trackerValue = 7 },
    { id = "pickPocketVillagerWithUrchin", trackerValue = 8 },
    {
      rules = {
        {
          id = "blackjackVillager",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          requires = {
            { name = "Oak Blackjack" },
          },
          text = "Equip your oak blackjack in your inventory.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getBlackjackFromAli", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "blackjackVillager",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          requires = {
            { name = "Oak Blackjack" },
          },
          text = "Equip your oak blackjack in your inventory.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getBlackjackFromAli", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "blackjackVillager",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          requires = {
            { name = "Oak Blackjack" },
          },
          text = "Equip your oak blackjack in your inventory.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getBlackjackFromAli", when = {} },
      },
      trackerValue = 11,
    },
    { id = "talkToAliToGetSecondJob", trackerValue = 12 },
    { id = "hideBehindCactus", trackerValue = 13 },
    {
      rules = {
        {
          id = "crackTheSafe",
          when = {
            { box = { 3366, 2965, 3375, 2979, 1 } },
          },
        },
        {
          id = "goUpStairs",
          when = {
            { eq = 1, varbit = "FEUD_VAR_MAYORSDOOR" },
          },
        },
        { id = "openTheDoor", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          highlights = {
            { kind = "object", name = "FEUD_INSIDESTAIRS_TOP" },
          },
          text = "Go down the stairs.",
          when = {
            { box = { 3366, 2965, 3375, 2979, 1 } },
          },
        },
        { id = "giveTheJewelsToAli", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "tellAliYouFoundTraitor",
          when = {
            { eq = 1, varbit = "FEUD_FOUND_TRAIT" },
          },
        },
        { id = "talkMenaphiteToFindTraitor", when = {} },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          id = "talkToAliTheKebabSalesman",
          when = {
            { eq = 2, varbit = "FEUD_HAG_LIST" },
          },
        },
        {
          id = "giveSnakeToHag",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "catchSnake",
          when = {
            {
              all = {
                { eq = 1, varbit = "FEUD_HAG_LIST" },
                { has = 4605 },
                { has = 4606 },
              },
            },
          },
        },
        {
          id = "giveCoinToSnakeCharmer",
          when = {
            { eq = 1, varbit = "FEUD_HAG_LIST" },
          },
        },
        {
          id = "talkToAliTheHag",
          when = {
            { eq = 1, varbit = "FEUD_VAR_DRINK_FOUND" },
          },
        },
        { id = "talkToAliTheBarman", when = {} },
      },
      trackerValue = 17,
    },
    {
      rules = {
        {
          id = "givenDungToHag",
          when = {
            {
              all = {
                { eq = 2, varbit = "FEUD_HAG_LIST" },
                { has = 4601 },
              },
            },
          },
        },
        {
          highlights = {
            { kind = "object", name = "FEUD_UGTHANKI_POOH" },
            { id = 1925, kind = "item" },
          },
          requires = {
            { id = 1925, name = "Bucket" },
          },
          text = "Use the bucket on the dung.",
          when = {
            {
              all = {
                { eq = 2, varbit = "FEUD_HAG_LIST" },
                { has = 1925 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getDung",
          when = {
            {
              all = {
                { eq = 2, varbit = "FEUD_HAG_LIST" },
                { UNSUPPORTED = true },
                { has = 1925 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3346, 2966, 0 }, kind = "tile" },
          },
          text = "Pick up a bucket to grab the dung",
          when = {
            {
              all = {
                { eq = 2, varbit = "FEUD_HAG_LIST" },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "talkToAliTheKebabSalesman", when = {} },
      },
      trackerValue = 18,
    },
    { id = "poisonTheDrink", trackerValue = 22 },
    { id = "tellAliOperatorPoisoned", trackerValue = 23 },
    {
      rules = {
        {
          id = "killMenaphiteThug",
          when = {
            { eq = 1, varbit = "FEUD_VAR_MENABOSS" },
          },
        },
        { id = "talkToMenaphiteLeader", when = {} },
      },
      trackerValue = 24,
    },
    {
      rules = {
        {
          text = "Kill the Bandit Champion, you can safe spot him with the stool. \n If he's not spawned then talk to the Bandit Leader again.",
          when = {
            { eq = 1, varbit = "FEUD_VAR_BANDITBOSS" },
          },
        },
        {
          id = "talkToBanditLeader",
          when = {
            { eq = 1, varbit = "FEUD_TALK_VILLAGER" },
          },
        },
        { id = "talkToAVillager", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "talkToMayor",
          when = {
            { eq = 2, varbit = "FEUD_TALK_VILLAGER" },
          },
        },
        { id = "talkToAVillagerToSpawnMayor", when = {} },
      },
      trackerValue = 26,
    },
    { id = "finishQuest", trackerValue = 27 },
  },
  spec = "1.0",
}
