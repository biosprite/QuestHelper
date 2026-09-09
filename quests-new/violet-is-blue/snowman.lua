---The three snowmen, built in four stages each. The var is the stage to trust but only exists once
---one is started; for an untouched snowman the loc on the ground answers.
local snowman = {}

---Loc, and what it is still missing.
snowman.STAGES = {
  { id.Loc.XMAS18_QUEST_SNOWMAN_BASE, "Build the body out of your snowballs." },
  { id.Loc.XMAS18_QUEST_SNOWMAN, "Add the branches for its arms." },
  { id.Loc.XMAS18_QUEST_SNOWMAN_ARMS, "Add the face with the coal and a carrot." },
  { id.Loc.XMAS18_QUEST_SNOWMAN_ARMS_FACE, "Add the top hat." },
}

snowman.STATE_VARS = {
  "XMAS18_QUEST_SNOWMAN_1_STATE",
  "XMAS18_QUEST_SNOWMAN_2_STATE",
  "XMAS18_QUEST_SNOWMAN_3_STATE",
}

---Keyed by the state var's value
snowman.STAGE_TEXT = {
  [0] = "Build the body out of your snowballs.",
  [1] = "Add the branches for its arms.",
  [2] = "Add the face with the coal and a carrot.",
  [3] = "Add the top hat.",
}

return snowman
