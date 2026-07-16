return {
  id = "skippy_and_the_mogres",
  title = "Skippy And The Mogres",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { level = 20, skill = "Cooking" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "Ability to kill Mogres", "Ability to receive Mogres as a Slayer task" },
  },
  sections = {
    {
      requirements = {
        { id = 1929, name = "Bucket of water" },
        { id = 4239, name = "Nettle tea" },
        { id = 1927, name = "Bucket of milk" },
        { id = 1975, name = "Chocolate dust" },
        { id = 231, name = "Snape grass" },
      },
      steps = { "soberSkippy", "useTeaOnSkippy", "useChocolateDustOnMilk", "useSnapeGrassOnMilk", "useHangoverCure" },
      name = "Help Skippy",
    },
  },
  stepDefs = {
    soberSkippy = {
      id = "soberSkippy",
      dialog = { "Throw the water!" },
      highlights = {
        { coords = { 2982, 3194, 0 }, kind = "npc", name = "SKIPPY" },
        { id = 1929, kind = "item" },
      },
      requires = {
        { id = 1929, name = "Bucket of water" },
      },
      text = "Right-click 'sober-up' on Skippy south west of Port Sarim.",
    },
    useChocolateDustOnMilk = {
      id = "useChocolateDustOnMilk",
      requires = {
        { id = 1975, name = "Chocolate dust" },
        { id = 1927, name = "Bucket of milk" },
      },
      text = "Use some chocolate dust on a bucket of milk.",
    },
    useHangoverCure = {
      id = "useHangoverCure",
      highlights = {
        { coords = { 2982, 3194, 0 }, kind = "npc", name = "HUNGOVER_SKIPPY" },
        { id = 1504, kind = "item" },
      },
      requires = {
        { id = 1504, name = "Hangover cure" },
      },
      text = "Use the hangover cure on Skippy.",
    },
    useSnapeGrassOnMilk = {
      id = "useSnapeGrassOnMilk",
      requires = {
        { id = 231, name = "Snape grass" },
        { id = 1977, name = "Chocolatey milk" },
      },
      text = "Use some snape grass on the chocolatey milk.",
    },
    useTeaOnSkippy = {
      id = "useTeaOnSkippy",
      highlights = {
        { coords = { 2982, 3194, 0 }, kind = "npc", name = "DAMP_SKIPPY" },
      },
      requires = {
        { id = 4239, name = "Nettle tea" },
      },
      text = "Talk to Skippy.",
    },
  },
  steps = {
    { id = "soberSkippy", trackerValue = 0 },
    { id = "useTeaOnSkippy", trackerValue = 1 },
    {
      rules = {
        {
          id = "useHangoverCure",
          when = {
            { has = 1504 },
          },
        },
        {
          id = "useSnapeGrassOnMilk",
          when = {
            { has = 1977 },
          },
        },
        { id = "useChocolateDustOnMilk", when = {} },
      },
      trackerValue = 2,
    },
  },
  spec = "1.0",
}
