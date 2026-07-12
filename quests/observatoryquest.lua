return {
  id = "observatory_quest",
  title = "Observatory Quest",
  members = true,
  questPoints = 0,
  itemsRequired = {
    { id = 960, name = "Plank", quantity = 3 },
    { id = 2349, name = "Bronze bar" },
    { id = 1775, name = "Molten glass" }
  },
  recommended = {
    items = {
      { id = 2566, name = "Ring of dueling" },
      { id = 179, name = "Antipoison (there is a spawn of superantipoison near the Observatory)" },
      { name = "Food", quantity = -1 }
    }
  },
  enemies = {
    { name = "Goblin Guard (level 42, or you can lure it/have someone else kill it)" }
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "2250 Crafting XP", "A reward depending on which constellation you observed." }
  },
  sections = {
    {
      requirements = {
        { id = 960, name = "Plank", quantity = 3 },
        { id = 2349, name = "Bronze bar" },
        { id = 1775, name = "Molten glass" }
      },
      steps = {
        "talkToProfessor",
        "giveProfessorPlanks",
        "giveProfessorBar",
        "giveProfessorGlass",
        "enterDungeon",
        "searchChests",
        "prodGuard",
        "inspectStove",
        "leaveDungeon",
        "giveProfessorMould",
        "useGlassOnMould",
        "giveProfessorLensAndMould",
        "enterDungeonAgain",
        "enterObservatory",
        "goToF2Observatory",
        "viewTelescope",
        "pwTellProfessorConstellation"
      },
      name = "Helping the Professor"
    }
  },
  shared = {
    pwTellProfessorConstellation = {
      rules = {
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 0, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 1, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 2, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 3, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 4, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 5, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 6, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 7, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 8, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 9, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 10, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {
            { eq = 11, varbit = "OBSERVATORY_STARSIGN" }
          }
        },
        {
          dialog = {
            "Talk about the Observatory quest.",
            "Aquarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Capricorn",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Sagittarius",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Scorpio",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Libra",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Virgo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Leo",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Cancer",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Gemini",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Taurus",
            "~ next ~",
            "~ previous ~",
            "Talk about the Observatory quest.",
            "Aries",
            "~ next ~",
            "Talk about the Observatory quest.",
            "Pisces",
            "~ next ~"
          },
          highlights = {
            { coords = { 2440, 3159, 1 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
          },
          text = "Tell the professor which constellation you observed.",
          when = {}
        }
      }
    }
  },
  stepDefs = {
    enterDungeon = {
      id = "enterDungeon",
      highlights = {
        { coords = { 2458, 3186, 0 }, kind = "object", name = "QIP_OBS_VSTAIRS2" }
      },
      text = "Enter the dungeon east of the Professor."
    },
    enterDungeonAgain = {
      id = "enterDungeonAgain",
      highlights = {
        { coords = { 2458, 3186, 0 }, kind = "object", name = "QIP_OBS_VSTAIRS2" }
      },
      text = "Enter the dungeon east of the Professor."
    },
    enterObservatory = {
      id = "enterObservatory",
      highlights = {
        { coords = { 2335, 9352, 0 }, kind = "object", name = "QIP_OBS_STAIRS1_DUNGEON" }
      },
      substeps = {
        { id = "watchCutscene" }
      },
      text = "Follow the dungeon around anti-clockwise to a staircase, then climb it."
    },
    giveProfessorBar = {
      id = "giveProfessorBar",
      dialog = { "Talk about the Observatory quest." },
      highlights = {
        { coords = { 2442, 3186, 0 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
      },
      requires = {
        { id = 2349, name = "Bronze bar" }
      },
      text = "Give the professor a bronze bar."
    },
    giveProfessorGlass = {
      id = "giveProfessorGlass",
      dialog = { "Talk about the Observatory quest." },
      highlights = {
        { coords = { 2442, 3186, 0 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
      },
      requires = {
        { id = 1775, name = "Molten glass" }
      },
      text = "Give the professor some molten glass."
    },
    giveProfessorLensAndMould = {
      id = "giveProfessorLensAndMould",
      dialog = { "Talk about the Observatory quest." },
      highlights = {
        { coords = { 2442, 3186, 0 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
      },
      requires = {
        { id = 603, name = "Observatory lens" }
      },
      text = "Give the professor the lens mould and lens."
    },
    giveProfessorMould = {
      id = "giveProfessorMould",
      dialog = { "Talk about the Observatory quest." },
      highlights = {
        { coords = { 2442, 3186, 0 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
      },
      requires = {
        { id = 602, name = "Lens mould" }
      },
      text = "Give the professor the lens mould. If you don't have it, check your bank."
    },
    giveProfessorPlanks = {
      id = "giveProfessorPlanks",
      dialog = { "Talk about the Observatory quest." },
      highlights = {
        { coords = { 2442, 3186, 0 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
      },
      requires = {
        { id = 960, name = "Plank", quantity = 3 }
      },
      text = "Give the professor 3 planks."
    },
    goToF2Observatory = {
      id = "goToF2Observatory",
      highlights = {
        { coords = { 2444, 3160, 0 }, kind = "object", name = "QIP_OBS_STAIRS1" }
      },
      text = "Climb up the stairs in the observatory."
    },
    inspectStove = {
      id = "inspectStove",
      highlights = {
        { coords = { 2327, 9389, 0 }, kind = "object", name = "QIP_OBS_DUNGEON_STOVE_TOP_MULTI" },
        { coords = { 2327, 9399, 0 }, kind = "tile" }
      },
      text = "Either kill or trap the guard on the marked tile to the north, then search the goblin stove."
    },
    leaveDungeon = {
      id = "leaveDungeon",
      highlights = {
        { coords = { 2355, 9396, 0 }, kind = "object", name = "QIP_OBS_STAIRS1_DUNGEON" }
      },
      text = "Climb the stairs back to the surface."
    },
    prodGuard = {
      id = "prodGuard",
      highlights = {
        { coords = { 2327, 9394, 0 }, kind = "npc", name = "QIP_OBS_GOBLIN_GUARD" },
        { coords = { 2327, 9399, 0 }, kind = "tile" }
      },
      text = "Prod the sleeping guard in the north of the dungeon. He'll attack you. You need to then either kill him, or get him in the marked spot to the north of the gate."
    },
    searchChests = {
      id = "searchChests",
      highlights = {
        { kind = "object", name = "QIP_OBS_DUNGEON_CHEST_CLOSED" },
        { kind = "object", name = "QIP_OBS_DUNGEON_CHEST_OPEN" },
        { kind = "object", name = "QIP_OBS_DUNGEON_CHEST_CLOSED2" },
        { kind = "object", name = "QIP_OBS_DUNGEON_CHEST_OPEN2" },
        { kind = "object", name = "QIP_OBS_DUNGEON_CHEST_CLOSED3" },
        { kind = "object", name = "QIP_OBS_DUNGEON_CHEST_OPEN3" }
      },
      text = "Search only the marked chests in the dungeon. Unmarked chests contain monsters and may poison you."
    },
    talkToProfessor = {
      id = "talkToProfessor",
      dialog = { "Talk about the Observatory quest.", "An Observatory?", "Yes." },
      highlights = {
        { coords = { 2442, 3186, 0 }, kind = "npc", name = "OBSERVATORY_PROFESSOR" }
      },
      requires = {
        { id = 960, name = "Plank", quantity = 3 },
        { id = 1775, name = "Molten glass" },
        { id = 2349, name = "Bronze bar" }
      },
      text = "Talk to the Observatory professor north of Castle Wars."
    },
    useGlassOnMould = {
      id = "useGlassOnMould",
      requires = {
        { id = 1775, name = "Molten glass" },
        { id = 602, name = "Lens mould" }
      },
      text = "Use the molten glass on the mould."
    },
    viewTelescope = {
      id = "viewTelescope",
      highlights = {
        { coords = { 2441, 3162, 1 }, kind = "object", name = "QIP_OBS_TELE_GEAR_UPPER_MULTI" }
      },
      text = "Use the telescope."
    },
    watchCutscene = { id = "watchCutscene", text = "Watch the cutscene." }
  },
  steps = {
    { id = "talkToProfessor", trackerValue = 0 },
    { id = "giveProfessorPlanks", trackerValue = 1 },
    { id = "giveProfessorBar", trackerValue = 2 },
    { id = "giveProfessorGlass", trackerValue = 3 },
    {
      rules = {
        {
          id = "leaveDungeon",
          when = {
            {
              all = {
                { box = { 2295, 9340, 2370, 9410, 0 } },
                { eq = 1, varbit = "OBSERVATORY_MOULD_PRES" }
              }
            }
          }
        },
        {
          id = "giveProfessorMould",
          when = {
            { eq = 1, varbit = "OBSERVATORY_MOULD_PRES" }
          }
        },
        {
          id = "prodGuard",
          when = {
            {
              all = {
                { box = { 2295, 9340, 2370, 9410, 0 } },
                {
                  any = {
                    { has = 601 },
                    { eq = 1, varbit = "OBSERVATORY_GATELOCK" }
                  }
                },
                { UNSUPPORTED = true }
              }
            }
          }
        },
        {
          id = "inspectStove",
          when = {
            {
              all = {
                { box = { 2295, 9340, 2370, 9410, 0 } },
                {
                  any = {
                    { has = 601 },
                    { eq = 1, varbit = "OBSERVATORY_GATELOCK" }
                  }
                }
              }
            }
          }
        },
        {
          id = "searchChests",
          when = {
            { box = { 2295, 9340, 2370, 9410, 0 } }
          }
        },
        { id = "enterDungeon", when = {} }
      },
      trackerValue = 4
    },
    {
      rules = {
        {
          id = "giveProfessorLensAndMould",
          when = {
            { has = 603 }
          }
        },
        {
          id = "leaveDungeon",
          when = {
            {
              all = {
                { box = { 2295, 9340, 2370, 9410, 0 } },
                { eq = 1, varbit = "OBSERVATORY_MOULD_PRES" }
              }
            }
          }
        },
        {
          id = "useGlassOnMould",
          when = {
            { eq = 1, varbit = "OBSERVATORY_MOULD_PRES" }
          }
        },
        {
          id = "prodGuard",
          when = {
            {
              all = {
                { box = { 2295, 9340, 2370, 9410, 0 } },
                { eq = 1, varbit = "OBSERVATORY_GATELOCK" },
                { UNSUPPORTED = true }
              }
            }
          }
        },
        {
          id = "inspectStove",
          when = {
            {
              all = {
                { box = { 2295, 9340, 2370, 9410, 0 } },
                { eq = 1, varbit = "OBSERVATORY_GATELOCK" }
              }
            }
          }
        },
        { id = "enterDungeon", when = {} }
      },
      trackerValue = 5
    },
    {
      rules = {
        {
          ["goto"] = "pwTellProfessorConstellation",
          when = {
            {
              all = {
                { eq = 1, varbit = "OBSERVATORY_SCOPELOOKED" },
                { box = { 2433, 3154, 2448, 3169, 1 } }
              }
            }
          }
        },
        {
          id = "watchCutscene",
          when = {
            { eq = 1, varbit = "CUTSCENE_STATUS" }
          }
        },
        {
          id = "viewTelescope",
          when = {
            { box = { 2433, 3154, 2448, 3169, 1 } }
          }
        },
        {
          id = "goToF2Observatory",
          when = {
            { box = { 2433, 3154, 2448, 3169, 0 } }
          }
        },
        {
          id = "enterObservatory",
          when = {
            { box = { 2295, 9340, 2370, 9410, 0 } }
          }
        },
        { id = "enterDungeonAgain", when = {} }
      },
      trackerValue = 6
    }
  },
  spec = "1.0"
}
