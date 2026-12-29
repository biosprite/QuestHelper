local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Requirement = require("src/requirements/requirement")
local Step = require("src/steps/step")

local WeightPuzzle = {}
local wp = Coords.worldPoint
local weights = { 5, 2, 1 }
local items = {
  [5] = ItemRequirement:new("5kg weight", 14468),
  [2] = ItemRequirement:new("2kg weight", 14467),
  [1] = ItemRequirement:new("1kg weight", 14466),
}

-- Get player's total weight (including worn gear and carried weights), the target, and the weight already on  statue
local function readWeights()
  if not Player.IsAvailable() then return nil end
  local target = var.VarPlayer.LUCIEN2_WEIGHT_VAR
  local statue = var.VarPlayer.LUCIEN2_WEIGHT_STATUE_VAR
  local weight = math.tointeger(Player.GetWeight())
  if not target or not statue or not weight then return nil end
  local targetKg, statueKg = math.tointeger(target.value), math.tointeger(statue.value)
  if not targetKg or not statueKg then return nil end
  return weight, targetKg, statueKg
end

-- Weight balanced when player weight = target + statue weight
--+ve gap means the player is too heavy -ve gap means too light.
local function difference()
  local weight, target, statue = readWeights()
  if weight ~= nil then return weight - target - statue end
end

-- Count weights in inventory and add up
local function inventoryWeights()
  local counts, total = {}, 0
  for _, kg in ipairs(weights) do
    local count = items[kg]:inventoryCount()
    if count == nil then return nil end
    counts[kg], total = count, total + kg * count
  end
  return counts, total
end

-- Minimum number of needed weights possible prioritising 5 then 2 then 1 // divides and rounds down; % is the remainder.
local function weightCount(kg) return kg // 5 + (kg % 5) // 2 + (kg % 5) % 2 end

-- Choose the biggest available weights that does not exceed target
local function largestWeight(kg) return kg >= 5 and 5 or kg >= 2 and 2 or kg end

-- List every possible total that can be deposited using the weights already in inventory.
-- This is so if players have wrong weight, but have weights in inv it doesnt make them go and get more
local function depositOptions(counts)
  local options = { [0] = { count = 0 } }
  local maximum = 0
  for _, kg in ipairs(weights) do
    for _ = 1, counts[kg] do
      -- Work backwards as otherwise weight can be counted twice in the same combination
      for sum = maximum, 0, -1 do
        local previous = options[sum]
        if previous then
          local nextSum = sum + kg
          local current = options[nextSum]
          if not current or previous.count + 1 < current.count then
            options[nextSum] = { count = previous.count + 1, first = previous.first or kg }
          end
        end
      end
      maximum = maximum + kg
    end
  end
  return options
end

-- Returns: next kg to collect, next kg to deposit, and the number of extra inventory slots needed
-- Always prioritise existing weights if they can solve the puzzle
local function plan()
  local gap = difference()
  if gap == nil then return nil end
  if gap == 0 then return 0, nil, 0 end
  if gap < 0 then return largestWeight(-gap), nil, weightCount(-gap) end

  local counts, carried = inventoryWeights()
  if not counts then return nil end
  local options = depositOptions(counts)

  -- Giving statue 1kg removes 1kg from the player AND adds 1kg to the statue closing the gap by 2kg e.g. gap of 10 therefore needs a 5kg.
  local exact = gap % 2 == 0 and options[gap // 2]
  if exact then return 0, exact.first, 0 end

  -- Try every existing deposit total and choose the options needing the fewest new items, then the options with the smallest amount of additional kg, then the option with fewest existing deposits.
  local bestCount, bestKg, bestDeposits = math.huge, math.huge, math.huge
  for sum = 0, carried do
    local option = options[sum]
    if option then
      local kg = math.abs(gap - 2 * sum)
      local count = weightCount(kg)
      if count < bestCount or (count == bestCount and (kg < bestKg or (kg == bestKg and option.count < bestDeposits))) then
        bestCount, bestKg, bestDeposits = count, kg, option.count
      end
    end
  end
  return largestWeight(bestKg), nil, bestCount
end

-- Make aa req for a conditional step. Weight and inventory can change even when branch is inactive, so do not use the var cache.
local function requirement(text, predicate)
  local req = Requirement:new(text)
  function req:_check() return predicate() end
  function req:indeterminate() return false end
  return req
end

-- True if the puzzle is already balanced or inv weights can solve.
function WeightPuzzle.enoughWeights()
  return requirement("Enough weights", function() return plan() == 0 end)
end

-- True only when data confirms another weight is needed in inv.
function WeightPuzzle.needsMoreWeights()
  return requirement("Need more weights", function()
    local kg = plan()
    return kg ~= nil and kg > 0
  end)
end

-- True when the player's weight matches the target
function WeightPuzzle.statueBalanced()
  return requirement("Weight balanced", function() return difference() == 0 end)
end

--[[  don't want to remove this as it helped debugging
function WeightPuzzle.debug()
  local weight, target, statue = readWeights()
  local counts, carried = inventoryWeights()
  local take, deposit, slots = plan()
  log(
    ("[WeightPuzzle] player=%s, target=%s, statue=%s, gap=%s, held kg=%s, ordinary=%s"):format(
      tostring(weight),
      tostring(target),
      tostring(statue),
      tostring(difference()),
      tostring(carried),
      tostring(weight and carried and weight - carried)
    )
  )
  log(
    ("[WeightPuzzle] held 5kg=%s, 2kg=%s, 1kg=%s, collect=%s, deposit=%s, slots=%s"):format(
      tostring(counts and counts[5]),
      tostring(counts and counts[2]),
      tostring(counts and counts[1]),
      tostring(take),
      tostring(deposit),
      tostring(slots)
    )
  )
end
--]]
-- One additional weight needs one free backpack slot. Number shown decreases after each weight is collected.
function WeightPuzzle.freeSlots()
  local req = FreeSlotsRequirement:new({})
  function req:slotsNeeded()
    local _, _, count = plan()
    return count or 0
  end
  function req:getDisplayText()
    local count = self:slotsNeeded()
    return count .. (count == 1 and " free inventory slot" or " free inventory slots")
  end
  return req
end

function WeightPuzzle.takeWeightsStep(helper)
  local freeSlots = WeightPuzzle.freeSlots()
  local step = ConditionalStep
    :new(helper, Step:new(helper, "Wait for the weight data to become available."), "Collect the required weights.")
    :addStep(WeightPuzzle.enoughWeights(), Step:new(helper, "You have enough weights."))
  for _, kg in ipairs(weights) do
    step:addStep(
      requirement("Need a " .. kg .. "kg weight", function() return plan() == kg end),
      LocStep:new(helper, "Take a " .. kg .. "kg weight from the pile.", id.Loc.LUC2_MOV_WEIGHTS, wp(2079, 4380, 0))
        :addDialogStep(kg .. "kg")
        :addRequirements(freeSlots)
    )
  end
  return step
end

function WeightPuzzle.addWeightsToStatueStep(helper)
  local statueIds = {
    id.Loc.LUC2_MOV_STATUE_ATLAS1,
    id.Loc.LUC2_MOV_STATUE_ATLAS2,
    id.Loc.LUC2_MOV_STATUE_ATLAS3,
    id.Loc.LUC2_MOV_STATUE_ATLAS4,
    id.Loc.LUC2_MOV_STATUE_ATLAS5,
    id.Loc.LUC2_MOV_STATUE_ATLAS6,
  }
  local coord = wp(2070, 4380, 1)
  local step = ConditionalStep:new(
    helper,
    Step:new(helper, "Wait for the weight data to become available."),
    "Add the required weights to the statue."
  )
  for _, kg in ipairs(weights) do
    step:addStep(
      requirement("Use a " .. kg .. "kg weight", function()
        local _, deposit = plan()
        return deposit == kg
      end),
      LocStep:new(helper, "Use a " .. kg .. "kg weight on the statue.", statueIds, coord)
        :addRequirements(items[kg]:copy():setHighlightInInventory())
        :addIcon(items[kg].ids[1])
    )
  end
  return step
end

return WeightPuzzle
