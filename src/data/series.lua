--- Quests the game splits into parts. The list shows each one as a single row that opens to its parts.
--- Config names, parts in the order the game numbers them.

---@class SeriesEntry
---@field configName string the series' own quest config
---@field journal string the interface the journal opens for it, one card a part
---@field parts string[]

---@type SeriesEntry[]
return {
  {
    configName = "QUEST_OUT0", -- Once Upon a Time in Gielinor
    journal = "QUEST_OUT0_SUBQUEST_JOURNAL",
    parts = { "OUT1", "OUT2", "OUT3", "OUT4" },
  },
  {
    configName = "RECIPE_FOR_DISASTER",
    journal = "HUNDRED_SUBQUEST_JOURNAL",
    parts = {
      "RECIPE_FOR_DISASTER_INTRO",
      "RECIPE_FOR_DISASTER_GOBLIN",
      "RECIPE_FOR_DISASTER_DWARF",
      "RECIPE_FOR_DISASTER_DAVE",
      "RECIPE_FOR_DISASTER_GUIDE",
      "RECIPE_FOR_DISASTER_PIRATE",
      "RECIPE_FOR_DISASTER_OGRE",
      "RECIPE_FOR_DISASTER_VARZE",
      "RECIPE_FOR_DISASTER_MONKEY",
      "RECIPE_FOR_DISASTER_BOSS",
    },
  },
  {
    configName = "Q200", -- Dimension of Disaster
    journal = "Q200_SUBQUEST_JOURNAL",
    parts = { "Q200_INTRO", "Q200_SOA", "Q200_DS", "Q200_DOV", "Q200_COA" },
  },
  {
    configName = "NECROMANCY_CITY_BAND", -- That Old Black Magic
    journal = "QUEST_NECROMANCY_CITY_BAND_SUBQUEST_JOURNAL",
    parts = {
      "NECROMANCY_CITY_BAND_GUITAR",
      "NECROMANCY_CITY_BAND_TRUMPET",
      "NECROMANCY_CITY_BAND_PIANO",
      "NECROMANCY_CITY_BAND_DRUMS",
    },
  },
}
