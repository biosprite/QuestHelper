local NpcStep = require("src/steps/npc")

local SpotlightPuzzle = {}

---@param helper Helper
---@return NpcStep
function SpotlightPuzzle.new(helper)
  return NpcStep:exact(helper, "Stand in the spotlight until the bar is filled.", id.NPC.QUEST_ENDGAME_PUZZLE_LIGHTSPOT):snapToGrid()
end

return SpotlightPuzzle
