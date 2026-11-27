local LocStep = require("src/steps/loc")

local DICE = 6
local FACES = {
  [id.Loc.QUEST_LUNAR_DICE_1UP] = 1,
  [id.Loc.QUEST_LUNAR_DICE_2UP] = 2,
  [id.Loc.QUEST_LUNAR_DICE_3UP] = 3,
  [id.Loc.QUEST_LUNAR_DICE_4UP] = 4,
  [id.Loc.QUEST_LUNAR_DICE_5UP] = 5,
  [id.Loc.QUEST_LUNAR_DICE_6UP] = 6,
}
local OPPOSITE = 7 -- opposite faces of a die add up to this

---Highlights the fewest dice to roll so the faces up add up to the number Ethereal Fluke called.
---Rolling a die turns it upside down.
---@class LunarDiceStep: LocStep
local DiceStep = setmetatable({}, LocStep)
DiceStep.__index = DiceStep

---@generic T
---@param self T
---@param helper Helper
---@param ... Requirement
---@return T
function DiceStep:new(helper, ...)
  local locs = { id.Loc.QUEST_LUNAR_DICE_SHAKE }
  for loc in pairs(FACES) do
    locs[#locs + 1] = loc
  end
  return LocStep.new(self, helper, "Roll the highlighted dice.", locs, nil, ...)
end

---The fewest dice to roll for the faces up to add up to the target.
---@param faces integer[] the face up of each die
---@param target integer
---@return integer[]? rolls the dice to roll, by their index in `faces`; nil when it can't be made
function DiceStep.solve(faces, target)
  local best
  for mask = 0, (1 << #faces) - 1 do
    local sum, rolls = 0, {}
    for i, face in ipairs(faces) do
      if mask & (1 << (i - 1)) ~= 0 then
        sum = sum + OPPOSITE - face
        rolls[#rolls + 1] = i
      else
        sum = sum + face
      end
    end
    if sum == target and (not best or #rolls < #best) then best = rolls end
  end
  return best
end

---@return LocEntity[]
---@protected
function DiceStep:resolve()
  local dice, faces = {}, {}
  for _, loc in ipairs(LocStep.resolve(self)) do
    local face = FACES[loc.configID]
    -- a die still rolling shows no face yet
    if not face then return {} end
    dice[#dice + 1] = loc
    faces[#faces + 1] = face
  end
  if #dice ~= DICE then return {} end

  local highlighted = {}
  for _, i in ipairs(DiceStep.solve(faces, var.VarPlayer.LUNAR_DICE_CURNUM.value) or {}) do
    highlighted[#highlighted + 1] = dice[i]
  end
  return highlighted
end

---@return string
function DiceStep:getActiveText()
  return formatStr("Dicing: roll the highlighted dice so the faces up add up to {}.", var.VarPlayer.LUNAR_DICE_CURNUM.value)
end

return DiceStep
