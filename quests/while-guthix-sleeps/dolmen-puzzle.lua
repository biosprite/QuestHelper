local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")
local Step = require("src/steps/step")

local DolmenPuzzle = {}
local wp = Coords.worldPoint

-- Store the item name, game ID and an inventory requirement together. The same
-- ingredient can then be used in several recipes without repeating its data.
local function ingredient(name, objId) return { name = name, id = objId, req = ItemRequirement:new(name, objId):includeWorn(false) } end

local eggs = ingredient("Red spiders' eggs", id.Obj.RED_SPIDERS_EGGS)
local harralander = ingredient("Clean harralander", id.Obj.HARRALANDER)
local avantoe = ingredient("Clean avantoe", id.Obj.AVANTOE)
local snapeGrass = ingredient("Snape grass", id.Obj.SNAPE_GRASS)

-- Each recipe stores the scenery ID and ingredients in their game-variable order.
local function recipe(name, loc, ...) return { name = name, loc = loc, ingredients = { ... } } end

local balance = recipe(
  "Balance",
  id.Loc.LUC2_HERB_STATUE_BALANCE,
  eggs,
  ingredient("Garlic", id.Obj.GARLIC),
  ingredient("Silver dust", id.Obj.SILVER_DUST),
  harralander
)

-- Bitmap bit 0 is the first recipe; bit 11 is the last. Balance is always statue 1.
local recipes = {
  recipe(
    "Agility",
    id.Loc.LUC2_HERB_STATUE_AGILITY,
    ingredient("Clean toadflax", id.Obj.TOADFLAX),
    ingredient("Toad's legs", id.Obj.TOADS_LEGS)
  ),
  recipe("Energy", id.Loc.LUC2_HERB_STATUE_ENERGY, avantoe, ingredient("Mort myre fungus", id.Obj.MORTMYREMUSHROOM)),
  recipe("Restoration", id.Loc.LUC2_HERB_STATUE_RESTORE, ingredient("Clean snapdragon", id.Obj.SNAPDRAGON), eggs),
  recipe(
    "Attack",
    id.Loc.LUC2_HERB_STATUE_ATTACK,
    ingredient("Clean guam", id.Obj.GUAM_LEAF),
    ingredient("Eye of newt", id.Obj.EYE_OF_NEWT)
  ),
  recipe(
    "Strength",
    id.Loc.LUC2_HERB_STATUE_STRENGTH,
    ingredient("Clean kwuarm", id.Obj.KWUARM),
    ingredient("Limpwurt root", id.Obj.LIMPWURT_ROOT)
  ),
  recipe(
    "Defence",
    id.Loc.LUC2_HERB_STATUE_DEFENCE,
    ingredient("Clean cadantine", id.Obj.CADANTINE),
    ingredient("White berries", id.Obj.WHITE_BERRIES)
  ),
  recipe("Combat", id.Loc.LUC2_HERB_STATUE_COMBAT, harralander, ingredient("Goat horn dust", id.Obj.GROUND_DESERT_GOAT_HORN)),
  recipe(
    "Ranging",
    id.Loc.LUC2_HERB_STATUE_RANGED,
    ingredient("Clean dwarf weed", id.Obj.DWARF_WEED),
    ingredient("Wine of Zamorak", id.Obj.WINE_OF_ZAMORAK)
  ),
  recipe("Prayer", id.Loc.LUC2_HERB_STATUE_PRAYER, ingredient("Clean ranarr", id.Obj.RANARR_WEED), snapeGrass),
  recipe("Hunting", id.Loc.LUC2_HERB_STATUE_HUNTING, avantoe, ingredient("Kebbit teeth dust", id.Obj.HUNTINGBEAST_SABRETEETH_DUST)),
  recipe("Fishing", id.Loc.LUC2_HERB_STATUE_FISHING, avantoe, snapeGrass),
  recipe(
    "Magic",
    id.Loc.LUC2_HERB_STATUE_MAGIC,
    ingredient("Clean lantadyme", id.Obj.LANTADYME),
    ingredient("Potato cactus", id.Obj.CACTUS_POTATO)
  ),
}

local positions = {
  wp(2505, 5798),
  wp(2501, 5763),
  wp(2504, 5719),
  wp(2555, 5718),
  wp(2565, 5812),
  wp(2605, 5813),
  wp(2617, 5794),
  wp(2615, 5765),
}

-- The druid counter is a count of released druids, not a statue number.
-- The first release supplies statue 2, the seventh supplies statue 8, and
-- the eighth supplies Balance. This array translates that order into statue numbers.
local order = { 2, 3, 4, 5, 6, 7, 8, 1 }
local temple = Coords.Zone:new(wp(2496, 5701), wp(2621, 5819))
local tablePosition = wp(2539, 5780)
local tableIds, dolmens = {}, {}
for n = 0, 8 do
  tableIds[#tableIds + 1] = id.Loc[("LUC2_GT_HENGE_TABLE_%02d"):format(n)]
end
for n = 1, 8 do
  dolmens[n] = ingredient("Dolmen", id.Obj["LUC2_HENGE_PIECE_" .. n])
end

-- The two unreleased druid spirit configs.
local druidIds = { id.NPC.LUC2_GT_DRUID_SPIRIT_INVIS_1, id.NPC.LUC2_GT_DRUID_SPIRIT_INVIS_2 }
local statueRange = 20 -- Chebyshev distance: 20 tiles in any direction.
local druidRange = 20 -- Search around the player, not the target statue.
local dolmenSlots = FreeInventorySlotRequirement:new(5) -- Bank a batch below five empty slots.
local dropWaitSeconds = 2 -- Allow time for the spirit’s ground items to appear.
local rewardWaitSeconds = 6 -- The automatic dolmen normally arrives after about 4 seconds.
local fallbackTicks = 300 -- Approximate timeout if the client has no wall clock.
local chargedPouch = ItemRequirement:new("Druid pouch charges", id.Obj.DRUID_POUCH):includeWorn(false)
local pouch =
  ItemRequirement:new("Druid pouch", { id.Obj.DRUID_POUCH_EMPTY, id.Obj.DRUID_POUCH }):includeWorn(false):setHighlightInInventory()
local ouroboros =
  ItemRequirement:new("Ouroboros pouch", id.Obj.TT2_DRUID_POUCH):includeWorn(false):includeToolBelt("TOOLBELT_OUROBOROS_POUCH")
local sickle = ItemRequirement:new("Silver sickle (b)", id.Obj.SILVER_SICKLE_BLESSED):includeWorn(false):setHighlightInInventory()
local flowers = ItemRequirement:new("Vine flowers", id.Obj.LUC2_VINE_FLOWER, 3):includeWorn(false):setHighlightInInventory()
local emptyVine, fullVine = id.Loc.LUC2_GT_VINE_EMPTY, id.Loc.LUC2_GT_VINE_FULL
local vineRange = 35
local freeSlot = FreeInventorySlotRequirement:new(1)
local releaseSlots = { freeSlot }
for n = 2, 4 do
  releaseSlots[n] = FreeInventorySlotRequirement:new(n)
end

-- Read a game variable as a number. Some one-bit variables are returned as
-- true/false instead of 1/0, so convert them. Return nil if the game has no value yet.
local function readVar(name)
  local v = var.VarPlayer[name]
  if not v then return nil end
  local value = v.value
  if type(value) == "boolean" then return value and 1 or 0 end
  return math.tointeger(value)
end

-- Check the individual dolmen placement variable for statue n. A value of 1
-- means this statue is finished and no longer needs any attention.
local function placed(n) return readVar("LUC2_HENGE_PIECE_" .. n .. "_PLACED") end

-- Wrap a Lua yes/no function in a QuestHelper requirement. This lets a
-- conditional branch select a step using live puzzle data rather than a fixed var.
local function requirement(predicate)
  local req = Requirement:new("")
  function req:_check() return predicate() end
  -- The check already returns false when its required game data is unavailable.
  function req:indeterminate() return false end
  return req
end

-- Expose a quest requirement that passes only when all eight pieces are placed.
function DolmenPuzzle.completed()
  return requirement(function()
    for n = 1, 8 do
      if placed(n) ~= 1 then return false end
    end
    return true
  end)
end

-- Turn the bitmap into the actual eight statue recipes. Start with Balance,
-- then append every selected recipe in bit order. Reject incomplete/invalid data.
local function selectedRecipes(bitmap)
  if not bitmap or bitmap < 0 or bitmap > 0xfff then return nil end
  local result = { balance }
  -- 1 << bit calculates 2 raised to that bit position: bit 0 = 1, bit 1 = 2,
  -- bit 2 = 4, and so on. The & operator leaves that value only if the bit is set.
  -- Example: 1398 contains bit 1, so Energy becomes the first selected recipe
  -- (statue 2). Lua lists start at 1, so use bit + 1 to look up each recipe.
  for bit = 0, 11 do
    if bitmap & (1 << bit) ~= 0 then result[#result + 1] = recipes[bit + 1] end
  end
  -- There must be exactly eight recipes: Balance plus seven selected bits.
  return #result == 8 and result or nil
end

-- Convert a live in-game tile to the original map tile. In an instance the
-- loaded coordinates may be different from the fixed statue coordinates above.
local function sourceCoord(coord)
  if not coord then return nil end
  if RegionMap.isRegion() then return RegionMap.toSource(coord) end
  return coord
end

-- Distance in tiles, including diagonal movement. A move one tile north-east
-- changes both X and Z by one, so the larger difference is the number of steps.
local function distance(a, b)
  if not a or not b or a.level ~= b.level then return math.huge end
  return math.max(math.abs(a.x - b.x), math.abs(a.z - b.z))
end

-- Check whether the player is within 20 tiles of the statue on the same floor.
-- The route is hidden inside this square, regardless of the potion recipe.
local function nearStatue(n)
  if not Player.IsAvailable() then return false end
  local player = sourceCoord(Player.GetEntity().coordGrid)
  local target = positions[n]
  return distance(player, target) <= statueRange
end

-- Authored routes around scenery, indexed by statue position (not recipe).
local statueRoutes = {
  { wp(2531, 5781), wp(2513, 5781), wp(2510, 5785) },
  { wp(2532, 5775), wp(2507, 5768) },
  { wp(2535, 5773), wp(2524, 5763), wp(2522, 5756), wp(2514, 5754), wp(2512, 5738) },
  { wp(2535, 5773), wp(2524, 5763), wp(2522, 5756), wp(2527, 5742), wp(2520, 5724), wp(2524, 5718), wp(2534, 5717) },
  { wp(2545, 5784), wp(2549, 5794), wp(2565, 5802), wp(2572, 5795), wp(2580, 5796), wp(2581, 5803) },
  { wp(2546, 5781), wp(2561, 5786), wp(2570, 5783), wp(2591, 5789), wp(2591, 5802) },
  { wp(2549, 5775), wp(2576, 5772), wp(2579, 5774), wp(2595, 5776), wp(2604, 5781) },
  { wp(2549, 5775), wp(2576, 5772), wp(2579, 5764), wp(2585, 5761), wp(2593, 5764), wp(2600, 5764), wp(2610, 5774) },
}

-- Add a fixed route to a statue-use step without replacing its normal highlights.
-- QuestHelper calls _renderExtras repeatedly while the step is active.
local function withStatueRoute(step, n)
  local renderExtras = step._renderExtras
  -- First call the original renderer so the statue and inventory highlights still
  -- work. Resolve each waypoint into the current instance. A false entry breaks
  -- the route where a waypoint has not loaded, instead of drawing across the gap.
  function step:_renderExtras(overlay)
    renderExtras(self, overlay)
    if not Player.IsAvailable() or nearStatue(n) then return end
    local route = {}
    for _, point in ipairs(statueRoutes[n]) do
      route[#route + 1] = Coords.resolve(point) or false
    end
    overlay:drawRoute(route)
  end
  return step
end

-- Look for an unreleased druid within 20 tiles of the player. The search is
-- centred on the player, not the next statue, so no unnecessary trip is needed.
local function nearbyDruid()
  if not Player.IsAvailable() then return false end
  local player = Player.GetEntity().coordGrid
  for _, npcId in ipairs(druidIds) do
    for _, npc in ipairs(NPCList.ByConfigID(npcId) or {}) do
      local coord = npc.coordGrid
      if temple:contains(sourceCoord(coord)) and distance(player, coord) <= druidRange then return true end
    end
  end
  return false
end

-- Check whether this item is visible on the floor of the temple. Ground items
-- outside the temple do not count as puzzle drops.
local function groundAvailable(objId)
  for _, obj in ipairs(ObjStackList.ByConfigID(objId) or {}) do
    if obj.isValid and temple:contains(sourceCoord(obj.coordGrid)) then return true end
  end
  return false
end

-- Read the current game state: selected recipes, released druids, placed dolmens,
-- unused ingredients, held items and visible drops. This is the information the
-- solver needs to choose the next step, and is rebuilt from live values each update.
local function readState()
  if not Player.IsAvailable() then return nil end
  local selected = selectedRecipes(readVar("LUC2_POTION_SELECT"))
  local dropped = readVar("LUC2_SPIRIT_DRUID_DROPPED")
  if not selected or not dropped or dropped < 0 or dropped > 8 then return nil end
  local state = { statues = {}, counts = {}, needed = {}, ground = {}, dropped = dropped }
  -- Get an inventory count once per item ID, then reuse it during this calculation.
  -- For example, Energy and Fishing can both need avantoe, but we must not count
  -- the same inventory twice.
  local function count(item)
    if state.counts[item.id] == nil then state.counts[item.id] = item.req:inventoryCount() end
    return state.counts[item.id]
  end
  for _, n in ipairs(order) do
    local done = placed(n)
    if done ~= 0 and done ~= 1 then return nil end
    local statue = { recipe = selected[n], placed = done == 1, missing = {}, pending = 0 }
    state.statues[n] = statue
    if not statue.placed then
      local held = count(dolmens[n])
      if held == nil then return nil end
      statue.hasDolmen = held > 0
      -- If the dolmen is already held, no more ingredients are required for this
      -- statue. Otherwise check each ingredient var: 0 = still needed, 1 = used.
      if not statue.hasDolmen then
        for j, item in ipairs(statue.recipe.ingredients) do
          local value = readVar(("LUC2_POTION_%d_INGREDIENT_%d"):format(n, j))
          if value ~= 0 and value ~= 1 then return nil end
          if value == 0 then
            if count(item) == nil then return nil end
            statue.missing[j] = item
            statue.pending = statue.pending + 1
            local need = state.needed[item.id] or { item = item, quantity = 0, statue = n }
            need.quantity = need.quantity + 1
            state.needed[item.id] = need
          end
        end
      end
    end
  end
  for objId, need in pairs(state.needed) do
    -- Add up demand across all unfinished statues, then subtract what is held.
    -- Example: 3 avantoe needed minus 1 held = 2 missing. max(0, ...) prevents
    -- spare ingredients from producing a negative shortage.
    need.shortage = math.max(0, need.quantity - state.counts[objId])
    if need.shortage > 0 then state.ground[objId] = groundAvailable(objId) end
  end
  return state
end

-- Give each possible action a unique internal name. For example, use:2:123
-- means use item ID 123 on statue 2. These keys select steps; players never see them.
local function action(kind, n, objId) return kind .. (n and ":" .. n or "") .. (objId and ":" .. objId or "") end

-- Build the native item requirements for the missing-ingredients dropdown.
-- Only include items that are short, sorted by name. If three are needed and
-- one is held, the requirement must ask for three (displaying 1/3), not two:
-- QuestHelper already accounts for the one in the inventory. Also return a
-- signature of item IDs and quantities so the panel knows when to update.
local function missingRequirements(state)
  local needs = {}
  for _, need in pairs(state.needed) do
    if need.shortage > 0 then needs[#needs + 1] = need end
  end
  table.sort(needs, function(a, b) return a.item.name < b.item.name end)
  local parts, signature = {}, {}
  for _, need in ipairs(needs) do
    parts[#parts + 1] = ItemRequirement:new(need.item.name, need.item.id, need.quantity):includeWorn(false)
    signature[#signature + 1] = need.item.id .. ":" .. need.quantity
  end
  return parts, table.concat(signature, ",")
end

-- Check whether all remaining druids can be released without refilling. A
-- normal pouch needs one charge for each remaining druid. An Ouroboros pouch
-- in the inventory or on the tool belt is unlimited.
local function canRelease(remaining)
  local normal = chargedPouch:inventoryCount()
  -- Read the belt var directly: its native requirement might not be registered
  -- yet when the release step is inactive.
  return (normal or 0) >= remaining or (ouroboros:inventoryCount() or 0) > 0 or readVar("TOOLBELT_OUROBOROS_POUCH") == 1
end

-- Return the distance to the closest visible vine of the requested type.
-- An empty vine is used for Bloom; a full vine can be picked. Return nil
-- if no matching vine is loaded within the search range.
local function nearestVine(locId)
  local player = sourceCoord(Player.GetEntity().coordGrid)
  if not player then return nil end
  local nearest
  for _, loc in ipairs(LocList.ByConfigID(locId) or {}) do
    local coord = sourceCoord(loc.coordGrid)
    if loc.isValid and not loc.isHidden and temple:contains(coord) then
      local tiles = distance(player, coord)
      if tiles <= vineRange and (not nearest or tiles < nearest) then nearest = tiles end
    end
  end
  return nearest
end

-- Choose the next pouch-recharging instruction. Three vine flowers give three
-- charges. Use flowers already held, then pick full vines, and only Bloom when
-- another flower is needed. No Prayer is spent if a full vine is available.
local function rechargeAction(hasSpace)
  if (pouch:inventoryCount() or 0) == 0 then return "obtainPouch" end
  if (flowers:inventoryCount() or 0) >= 3 then return "fillPouch" end
  if not hasSpace then return action("space", 1) end
  if nearestVine(fullVine) then return "pickFlower" end
  if (sickle:inventoryCount() or 0) == 0 then return "obtainSickle" end
  local distance = nearestVine(emptyVine)
  if not distance then return "findVine" end
  if distance > 1 then return "approachVine" end
  local prayer = readVar("PRAYER_POINTS")
  if not prayer then return "unknown" end
  if prayer <= 0 then return "restorePrayer" end
  return "bloomVine"
end

-- Read the clock for both animations. Requirement.tick() counts UI updates,
-- not game seconds. A real deadline is more reliable than a fixed tick count.
local function rewardClock()
  local ok, seconds = pcall(function() return os.time() end)
  if ok and type(seconds) == "number" then return seconds end
  return nil
end

-- Make a deadline when the last ingredient is used. The fallback is measured
-- in requirement updates, so it is approximate and only needed without os.time.
local function deadline(tick, now, seconds) return { seconds = now and now + seconds, tick = tick + fallbackTicks } end

-- Return true while the statue is still allowed time to award its dolmen.
-- Receiving the actual inventory item ends the wait immediately, even early.
local function beforeDeadline(deadline, tick, now)
  if not deadline then return false end
  if deadline.seconds and now then return now < deadline.seconds end
  return tick < deadline.tick
end

-- Pick up drops, then keep releasing nearby druids while the next drop fits.
-- Use the nearest complete recipe when collection has to pause.
local function choose(state, history, tick)
  -- If two druids have been released, the next one is batch 3. Add one to
  -- the counter to look up its statue in order. After eight, the lookup is nil.
  local nextDrop = order[state.dropped + 1]
  local now = rewardClock()
  local shortage = false
  for _, need in pairs(state.needed) do
    if need.shortage > 0 then
      shortage = true
      break
    end
  end
  local slotsKnown = not freeSlot:indeterminate()
  local hasSpace = slotsKnown and freeSlot:_check()
  local needsSpace, waitingDolmen, needsPouch, carriedDolmen
  local allPlaced = true

  -- When the counter increases, the game may take a few ticks to display the
  -- ground items. Record a deadline so the solver does not move on too soon.
  if history.dropped ~= nil then
    if state.dropped > history.dropped then
      history.dropUntil = deadline(tick, now, dropWaitSeconds)
    elseif state.dropped < history.dropped then
      -- Quest reset: discard timers from the previous attempt.
      history.dropUntil, history.pending, history.rewardUntil = nil, {}, {}
      history.placingBatch = false
    end
  end
  history.dropped = state.dropped
  for _, n in ipairs(order) do
    local s = state.statues[n]
    if not s.placed then
      allPlaced = false
      if s.hasDolmen then carriedDolmen = carriedDolmen or n end
    end
    -- s.pending is the number of ingredients that have NOT been used yet.
    -- A change from a positive number to zero means the last ingredient was
    -- accepted. The reward is automatic but arrives a few seconds later.
    -- If we reload mid-animation, pending is initially unknown (nil); allow
    -- the same grace period in that case. Never restart it on every update.
    if s.placed or s.hasDolmen or s.pending > 0 then
      history.rewardUntil[n] = nil
    elseif history.pending[n] == nil or history.pending[n] > 0 then
      history.rewardUntil[n] = deadline(tick, now, rewardWaitSeconds)
    end
    history.pending[n] = s.pending
  end
  if allPlaced then return "complete" end

  -- The last ingredient frees a backpack slot. Stay at the statue until the
  -- automatic reward arrives, even if the inventory has not updated yet.
  -- Never interrupt this animation with a trip to the stone table.
  for _, n in ipairs(order) do
    local s = state.statues[n]
    if not s.placed and not s.hasDolmen and s.pending == 0 and beforeDeadline(history.rewardUntil[n], tick, now) then
      return "waitDolmen"
    end
  end

  if not carriedDolmen then history.placingBatch = false end

  -- Find all visible drops for a given statue. Return a pickup step for the
  -- whole group, rather than alternating between pickup and statue use. If the
  -- inventory is full, remember that space is needed and allow other actions.
  local function collectFor(n, s)
    local mask, count = 0, 0
    for j = 1, #s.recipe.ingredients do
      local item = s.missing[j]
      -- Use a small bitmap to represent which ingredients are on the ground.
      -- For two ingredients: 1 = first, 2 = second, 3 = both. The | operator
      -- adds the corresponding bit to the mask without changing other bits.
      if item and state.ground[item.id] then
        -- Only highlight a batch that fits. With one free slot, pick one item
        -- and use an ingredient (or place a dolmen) before collecting the rest.
        if slotsKnown and releaseSlots[count + 1]:_check() then
          mask, count = mask | (1 << (j - 1)), count + 1
        else
          needsSpace = math.max(needsSpace or 0, 1)
        end
      end
    end
    if mask ~= 0 then return action("collect", mask), s.recipe end
  end

  -- Check the most recently released druid first, then older unfinished statues.
  -- This keeps each fresh drop together even when multiple recipes share an item.
  local function usefulDrop()
    local latest = order[state.dropped]
    if latest and not state.statues[latest].placed then
      local pickup, recipe = collectFor(latest, state.statues[latest])
      if pickup then return pickup, recipe end
    end
    for _, n in ipairs(order) do
      local s = state.statues[n]
      if not s.placed then
        local pickup, recipe = collectFor(n, s)
        if pickup then return pickup, recipe end
      end
    end
  end

  -- Collect any useful drops before releasing another spirit or using an ingredient.
  local pickup, recipe = usefulDrop()
  if pickup then return pickup, recipe end

  -- Wait a few ticks if the last druid just released its items and they are not
  -- yet visible. This avoids treating a slow-loading drop as a lost ingredient.
  if hasSpace and beforeDeadline(history.dropUntil, tick, now) then
    local latest = state.statues[order[state.dropped]]
    if latest then
      for _, item in pairs(latest.missing) do
        if state.counts[item.id] == 0 then return "waitDrop" end
      end
    end
  end

  -- Prefer another drop only when a spirit is nearby.
  local releaseAction
  if nextDrop and shortage then
    local slots = nextDrop == 1 and 4 or 2
    if not canRelease(8 - state.dropped) then
      needsPouch = true
    elseif slotsKnown and releaseSlots[slots]:_check() then
      releaseAction = action("release", nextDrop)
      if nearbyDruid() then return releaseAction end
    else
      needsSpace = math.max(needsSpace or 0, slots)
    end
  end

  -- Prefer a complete recipe. A partial recipe can still free a slot.
  local player = sourceCoord(Player.GetEntity().coordGrid)
  local bestAction, bestRecipe, bestDistance, bestComplete
  for _, n in ipairs(order) do
    local s = state.statues[n]
    if not s.placed and not s.hasDolmen then
      if s.pending == 0 then
        if not hasSpace then needsSpace = math.max(needsSpace or 0, 1) end
        waitingDolmen = waitingDolmen or n
      else
        local firstHeld, allHeld = nil, true
        for j = 1, #s.recipe.ingredients do
          local item = s.missing[j]
          if item then
            if state.counts[item.id] > 0 then
              firstHeld = firstHeld or item
            else
              allHeld = false
            end
          end
        end
        if firstHeld then
          local tiles = distance(player, positions[n])
          if not bestAction or (allHeld and not bestComplete) or (allHeld == bestComplete and tiles < bestDistance) then
            bestAction, bestRecipe = action("use", n, firstHeld.id), s.recipe
            bestDistance, bestComplete = tiles, allHeld
          end
        end
      end
    end
  end

  if bestAction then return bestAction, bestRecipe end

  -- Only visit the table if ingredients cannot free space or collection is finished.
  if carriedDolmen and (history.placingBatch or (slotsKnown and not dolmenSlots:_check())) then
    history.placingBatch = true
    return action("place", carriedDolmen)
  end
  if releaseAction then return releaseAction end
  if needsSpace then return action("space", needsSpace) end
  if needsPouch then return rechargeAction(hasSpace) end
  -- No further druid or ingredient work is available. Finish placing any pieces.
  if carriedDolmen then
    history.placingBatch = true
    return action("place", carriedDolmen)
  end
  -- No useful action remains. If ingredients are genuinely short, show the list.
  -- A missing automatic dolmen is a separate problem, not an ingredient pickup.
  if shortage then
    local prefix = "Obtain the remaining ingredients and return to the statues."
    if waitingDolmen then
      prefix = prefix .. " A dolmen was not received from the " .. state.statues[waitingDolmen].recipe.name .. " statue."
    end
    return "missing", nil, prefix
  end
  if waitingDolmen then return "recoverDolmen", state.statues[waitingDolmen].recipe end
  return "unknown"
end

-- Both the temple's top-level branch and the puzzle solver must use the same
-- information. Store one controller per quest helper, rather than creating
-- separate timers and ingredient lists for each step. Weak keys let Lua remove
-- old controllers when their quest helper is no longer used.
local controllers = setmetatable({}, { __mode = "k" })

-- Create or return the shared puzzle controller for this quest helper.
local function controllerFor(helper)
  if controllers[helper] then return controllers[helper] end
  local history = { pending = {}, rewardUntil = {} }
  local cachedTick, selectedAction, selectedRecipe, selectedText, exhausted
  local ingredientsNeeded = Logic.AND("Ingredients needed")
  local ingredientSignature, displayedSignature = "", ""

  -- Work out the next action once per QuestHelper update.
  -- The outer conditional and inner solver reuse that answer until the next update.
  local function update()
    local tick = Requirement.tick()
    if tick ~= cachedTick then
      cachedTick = tick
      local state = readState()
      selectedAction, selectedRecipe, selectedText, exhausted = "unknown", nil, nil, false
      if state then
        exhausted = state.dropped == 8
        local player = sourceCoord(Player.GetEntity().coordGrid)
        if temple:contains(player) then
          -- Inside the temple, let the normal solver finish any useful work
          -- first, including collecting the last druid's drops and placing dolmens.
          selectedAction, selectedRecipe, selectedText = choose(state, history, tick)
        elseif player and exhausted then
          -- Outside the temple, keep the shopping list visible while the player
          -- gets replacements. Once the inventory contains everything outstanding,
          -- the outer branch stops matching and normal return navigation resumes.
          for _, need in pairs(state.needed) do
            if need.shortage > 0 then
              selectedAction = "missing"
              selectedText = "Obtain the remaining ingredients and return to the statues."
              break
            end
          end
        end
        if selectedAction == "missing" then
          local parts, signature = missingRequirements(state)
          -- Only replace the child requirements when the item IDs or quantities
          -- change. The parent group stays the same, preserving its dropdown state.
          if signature ~= ingredientSignature then
            ingredientsNeeded.parts = parts
            ingredientSignature = signature
          end
        end
      end
    end
    return selectedAction, selectedRecipe, selectedText, exhausted
  end

  -- Tell the panel to redraw when an ingredient is removed or its quantity changes,
  -- even when the complete group is still red. Normal item checks handle counts.
  local nativeDirty = ingredientsNeeded.isDirty
  local dirtyTick, dirtyResult
  function ingredientsNeeded:isDirty()
    update()
    local tick = Requirement.tick()
    if dirtyTick ~= tick then
      local changed = ingredientSignature ~= displayedSignature
      displayedSignature = ingredientSignature
      dirtyTick, dirtyResult = tick, nativeDirty(self) or changed
    end
    return dirtyResult
  end

  local controller = { update = update, ingredientsNeeded = ingredientsNeeded }
  controllers[helper] = controller
  return controller
end

-- Match the top-level temple branch only after all eight druids have dropped
-- their ingredients and the solver has reached the replacement-ingredient step.
function DolmenPuzzle.needsIngredients(helper)
  local controller = controllerFor(helper)
  return requirement(function()
    local current, _, _, exhausted = controller.update()
    return exhausted and current == "missing"
  end)
end

-- Create the step that displays the live, collapsible shopping list. It works
-- both inside the puzzle and outside the temple while obtaining replacements.
function DolmenPuzzle.missingIngredientsStep(helper)
  local controller = controllerFor(helper)
  local missing = Step:new(helper, "Obtain the remaining ingredients."):addRequirements(controller.ingredientsNeeded)

  -- Use the latest instruction, including the warning if a dolmen is missing.
  function missing:getActiveText()
    local _, _, text = controller.update()
    return text or self.text[1]
  end
  return missing
end

-- Build all possible native QuestHelper steps once. Each branch asks the shared
-- controller which action is needed right now. Quest variables and inventory,
-- rather than the order of previously displayed steps, determine progress.
function DolmenPuzzle.solveStep(helper)
  local update = controllerFor(helper).update
  local solver =
    ConditionalStep:new(helper, Step:new(helper, "Wait for the statue puzzle data to become available."), "Complete the stone table.")
  -- Add a native conditional branch. It matches only when the chosen action key
  -- (and recipe, when specified) is the one returned by the shared controller.
  local function add(key, step, recipe)
    solver:addStep(
      requirement(function()
        local current, currentRecipe = update()
        return current == key and (not recipe or currentRecipe == recipe)
      end),
      step
    )
  end

  add("complete", Step:new(helper, "All eight dolmens have been placed."))
  add("waitDrop", Step:new(helper, "Wait for the druid's ingredients to appear."))
  add("waitDolmen", Step:new(helper, "Wait for the statue to give you the dolmen."))

  -- Recharge steps use native inventory requirements and scenery highlights.
  add("obtainPouch", Step:new(helper, "Obtain a druid pouch to recharge."):addRequirements(pouch):addIcon(id.Obj.DRUID_POUCH_EMPTY))
  add(
    "obtainSickle",
    Step:new(helper, "Obtain a silver sickle (b) and keep it in your inventory.")
      :addRequirements(sickle)
      :addIcon(id.Obj.SILVER_SICKLE_BLESSED)
  )
  add("findVine", Step:new(helper, "Find a vine in the temple to collect vine flowers."):addRequirements(sickle))
  add(
    "approachVine",
    LocStep:new(helper, "Stand next to or on top of the empty vine.", emptyVine):allowMultipleHighlights(false):setMaxDistance(vineRange)
  )
  add("restorePrayer", Step:new(helper, "Restore some Prayer points before blooming the vine."))
  add(
    "bloomVine",
    LocStep:new(helper, "Right-click the silver sickle (b) in your inventory and select Bloom.", emptyVine)
      :allowMultipleHighlights(false)
      :setMaxDistance(1)
      :addRequirements(sickle)
      :addIcon(id.Obj.SILVER_SICKLE_BLESSED)
  )
  add(
    "pickFlower",
    LocStep:new(helper, "Pick the vine flower. Collect at least 3 to fill your druid pouch.", fullVine)
      :allowMultipleHighlights(false)
      :setMaxDistance(vineRange)
      :addRequirements({ flowers, freeSlot })
  )
  add(
    "fillPouch",
    Step:new(helper, "Click your druid pouch to add 3 charges using the vine flowers.")
      :addRequirements({ pouch, flowers })
      :addIcon(id.Obj.DRUID_POUCH)
  )
  -- Reserve enough space for the entire next druid drop, not just one item.
  for _, slots in ipairs({ 1, 2, 3, 4 }) do
    add(
      action("space", slots),
      Step:new(helper, "Make sure you have " .. slots .. (slots == 1 and " free inventory slot." or " free inventory slots."))
        :addRequirements(slots == 1 and freeSlot or releaseSlots[slots])
    )
  end
  -- Keep this as a fallback inside the puzzle wrapper as well as the outer branch.
  add("missing", DolmenPuzzle.missingIngredientsStep(helper))

  for index, n in ipairs(order) do
    local coord, dolmen = positions[n], dolmens[n]
    local slots = n == 1 and 4 or 2
    -- Before batch 1, eight charges are needed. Before batch 8, only one is
    -- needed. Subtract the number of previous batches (index - 1) from eight.
    local remaining = 9 - index
    local charges = chargedPouch:copy():setQuantity(remaining):setHighlightInInventory():setRightClick()
    add(
      action("place", n),
      LocStep:new(helper, "Use the dolmen on the stone table.", tableIds, tablePosition)
        :setMaxRange(2)
        :addRequirements(dolmen.req:copy():setHighlightInInventory())
        :addIcon(dolmen.id)
    )

    -- One release step per batch: requirements depend on the counter, not the recipe.
    add(
      action("release", n),
      NpcStep:exact(
        helper,
        "Right-click your druid pouch and use it on a nearby druid spirit. You need " .. slots .. " free inventory slots.",
        druidIds
      )
        :setMaxRoamRange(druidRange)
        :setAllowMultipleHighlights(false)
        :addRequirements({ releaseSlots[slots], charges })
    )

    -- A statue position can contain one of six possible recipes because the game
    -- picks seven out of twelve in order. Build steps for all valid candidates
    -- once; the bitmap selects the correct recipe at runtime.
    local candidates = {}
    if n == 1 then
      candidates[1] = balance
    else
      -- Statue 2 is the first selected recipe. Its earliest possible entry is 1
      -- and its latest is 6 (five unselected recipes can come before it). Statue
      -- 3 can use entries 2 through 7, and so on. In general: n-1 to n+4.
      for i = n - 1, n + 4 do
        candidates[#candidates + 1] = recipes[i]
      end
    end
    for _, recipe in ipairs(candidates) do
      local statueName = "the " .. recipe.name .. " statue"
      for _, item in ipairs(recipe.ingredients) do
        local text = "Use " .. item.name:lower() .. " on " .. statueName .. "."
        if item.id == id.Obj.TOADS_LEGS then text = text .. "<br><Br>Be careful NOT TO EAT the toads legs." end
        local step = LocStep:new(helper, text, recipe.loc, coord)
          :setMaxRange(2)
          :addRequirements(item.req:copy():setHighlightInInventory())
          :addIcon(item.id)
        add(action("use", n, item.id), withStatueRoute(step, n), recipe)
      end
    end
  end

  -- Pickup steps depend on the recipe, not the statue's position. A recipe can appear at several positions, but it only needs one set of pickup steps.
  -- A two-ingredient recipe has three possible non-empty pickup groups: first, second, or both. Balance has 15 because it has four ingredients.
  local allRecipes = { balance, table.unpack(recipes) }
  for _, recipe in ipairs(allRecipes) do
    add(
      "recoverDolmen",
      Step:new(
        helper,
        "The " .. recipe.name .. " statue is finished, but its dolmen was not received. Check your inventory and quest progress."
      ),
      recipe
    )
    for mask = 1, (1 << #recipe.ingredients) - 1 do
      local ids, names = {}, {}
      for j, item in ipairs(recipe.ingredients) do
        -- Bit j-1 corresponds to ingredient j (Lua starts counting at 1).
        if mask & (1 << (j - 1)) ~= 0 then
          ids[#ids + 1], names[#names + 1] = item.id, item.name:lower()
        end
      end
      local text = #names == 1 and names[1] or table.concat(names, ", ", 1, #names - 1) .. " and " .. names[#names]
      add(
        action("collect", mask),
        ObjStep:new(helper, "Pick up " .. text .. ".", ids):setMaxDistance(128):setAllowMultiple(true):addRequirements(releaseSlots[#ids]),
        recipe
      )
    end
  end
  return solver
end

return DolmenPuzzle
