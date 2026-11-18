local CheckRequirement = require("quests/mournings-end-part-ii/check-requirement")
local Data = require("quests/mournings-end-part-ii/data")
local DialogRequirement = require("src/requirements/dialog")
local Distance = require("src/game/distance")
local ItemRequirement = require("src/requirements/item")
local Progress = require("src/core/progress")
local PuzzleLogic = require("quests/mournings-end-part-ii/puzzle-logic")
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

local InventoryTracker = {}
local EVENT_ID = "MEP2_InventoryTracker"
local PILLAR_STORAGE_KEY = "pillar-contents"
local DROP_CHECK_DELAY_TICKS = 50 -- Check for a ground item one second after it is removed from inventory.
local THORGEL_APPROACH_TICKS = 50 * 10 -- Abandon Talk-to if dialogue never starts.
local THORGEL_CLOSE_GRACE_TICKS = 50 * 2 -- Allow brief gaps between dialogue pages.
local THORGEL_HANDIN_RADIUS = 2

local contents = {}
local pillars = {}
local activeQuest = nil
local questName = nil
local previousPillarCounts = nil
local pillarPending = nil
local thorgelPending = nil
local thorgelCandidates = {}
local ticks = 0

-- Used to track items that have been put into pillars and items that have been given to Thorgel.
-- SOME items for Thorgel have vars but not all.
-- SOME items in pillars can be tracked based on light beam vars but not all .
-- Hence, separate way of tracking "inventories" had to be created (pillar inventory + Thorgel inventory).

------ SHARED FUNCTIONS -----------------------------------------------------------------------------------------------

-- getCounts provides a table of all items int he given inventory and the quantity of each.
local function getCounts(inventory, items)
  if not inventory then return nil end

  local counts = {}
  for _, item in pairs(items) do
    if item.id then
      local ok, quantity = pcall(function() return inventory:GetTotal(item.id) end)
      if ok and quantity ~= nil then counts[item.key or item.name] = quantity end
    end
  end
  return counts
end

-- playerCoords gets player coordinates in world.
local function playerCoords()
  local entity = Player.IsAvailable() and Player.GetEntity() or nil
  local coords = entity and entity.coordGrid
  if coords and RegionMap.isRegion() then return RegionMap.toSource(coords) or coords end
  return coords
end

------ PILLAR TRACKING ------------------------------------------------------------------------------------------------

-- savePillars saves the current pillar inventory
local function savePillars()
  if not questName then return end

  local snapshot = {}
  for key, itemName in pairs(contents) do
    snapshot[key] = itemName
  end
  Progress.save(questName, PILLAR_STORAGE_KEY, snapshot)
end

-- nearTrackedPillar checks if player is close to the given pillar; ensures pillar inventory is accurate with what item is where.
local function nearTrackedPillar(key)
  if not activeQuest then return false end

  for number, configs in ipairs(PuzzleLogic.puzzleSteps) do
    local puzzle = activeQuest["puzzle" .. number]
    if puzzle then
      for index in ipairs(configs) do
        local step = puzzle["step" .. index]
        if step and PuzzleLogic.pillarKey(step.pillar) == key and step.nearPillar then return step.nearPillar:_check() end
      end
    end
  end
  return false
end

-- findNearbyPillar tells you which pillar a given item has just been taken from; ensures pillar inventory is accurate.
local function findNearbyPillar(itemName)
  local match = nil
  for key, storedItem in pairs(contents) do
    if storedItem == itemName and nearTrackedPillar(key) then
      if match then return nil end
      match = key
    end
  end
  return match
end

-- Clears pillar inventory when reset is called (e.g. when collector is pulled)
function InventoryTracker.reset()
  for key in pairs(contents) do
    contents[key] = nil
  end
  pillarPending = nil
  previousPillarCounts = getCounts(Inventory.Find(config.Inv.INV), PuzzleLogic.puzzleItems)
  savePillars()
end

-- onObjectMenu logs the interaction with the given object and detects what action (verb) has been performed
local function onObjectMenu(object, verb)
  if not object.locData then
    if verb ~= "continue" and verb ~= "select" and verb ~= "" then pillarPending = nil end
    return
  end

  local entity = Player.IsAvailable() and Player.GetEntity() or nil
  local key = PuzzleLogic.pillarKey(object.locData, entity and entity.coordGrid and entity.coordGrid.level)

  -- Pulled crystal collector (reset)
  if
    verb == "pull"
    and tostring(object.subjectText or ""):lower():find("crystal collector", 1, true)
    and key == PuzzleLogic.pillarKey(Data.loc_Lever)
  then
    InventoryTracker.reset()
    return
  end

  pillarPending = nil
  if not key or not pillars[key] then return end

  -- Action can be "place" or "remove". "remove" won't be a verb ever, it's alwyas Take but included just in case...
  local action = verb == "use" and "place" or (verb == "take" or verb == "remove") and "remove" or nil

  if not action then return end

  local before = getCounts(Inventory.Find(config.Inv.INV), PuzzleLogic.puzzleItems)
  if before then pillarPending = { pillar = key, action = action, before = before } end
end

-- updatePillar will take the pending data and then update pillar inventory only when an item  is actually transferred.
local function updatePillars(after)
  local before = previousPillarCounts
  previousPillarCounts = after
  if not after then return end

  if pillarPending then
    local pending = pillarPending
    local changedItem = nil
    local changedDelta = nil
    local changedCount = 0

    -- Get any items that have changed quantity between old and new inventory
    for name, count in pairs(after) do
      if pending.before[name] ~= nil and count ~= pending.before[name] then
        changedItem = name
        changedDelta = count - pending.before[name]
        changedCount = changedCount + 1
      end
    end

    if changedCount > 0 then
      pillarPending = nil

      -- Check pillar action was successful, exactly 1 item changed, check whether changed amount matches action type (-1 remove +1 add) + some extra safe logic to ensure pillar inventory remains accurate in case of a spurious error
      -- No distance check: the click named the pillar, and the client can still show you mid-run when the item lands
      if
        changedCount == 1
        and ((pending.action == "place" and changedDelta == -1) or (pending.action == "remove" and changedDelta == 1))
        and (pending.action == "place" or not contents[pending.pillar] or contents[pending.pillar] == changedItem)
      then
        if pending.action == "place" then
          contents[pending.pillar] = changedItem
        else
          contents[pending.pillar] = nil
        end
        savePillars()
        return
      end
    end
  end

  -- Take dialogue sometimes produces an inventory change without a pillar menu location, so find the nearest pillar and attahc the chnage to that.
  if not before then return end
  for name, count in pairs(after) do
    if before[name] and count > before[name] then
      local key = findNearbyPillar(name)
      if key then
        contents[key] = nil
        savePillars()
        return
      end
    end
  end
end

------ THORGEL TRACKING -----------------------------------------------------------------------------------------------

local thorgelDialogue = DialogRequirement:active(true, false)

-- distanceToThorgel measure show far player is from Thorgel
local function distanceToThorgel()
  local player = playerCoords()
  if not player or player.level ~= Data.npc_Thorgel.loc.level then return math.huge end
  return Distance.chebyshev(player, Data.npc_Thorgel.loc)
end

-- isThorgel confirms the given NPC is Thorgel
local function isThorgel(entry)
  if entry.npcData then
    if (entry.npcData.configID or entry.npcData.id) == Data.npc_Thorgel.id then return true end
    local name = tostring(entry.npcData.configName or entry.npcData.name or ""):lower()
    if name:find("thorgel", 1, true) or name:find("mourning_deathaltar_dwarf", 1, true) then return true end
  end
  return tostring(entry.subjectText or ""):lower():find("thorgel", 1, true) ~= nil
end

-- itemOnGroundNearby checks that an object hasn't been dropped, meaning it won't be classed as taken by Thorgel in this Thorgel inventory tracker
local function itemOnGroundNearby(itemId, origin)
  if not origin then return true end

  for _, stack in ipairs(ObjStackList.ByConfigID(itemId) or {}) do
    local point = stack.isValid and stack.coordGrid
    if point and point.level == origin.level and Distance.chebyshev(point, origin) <= 20 then return true end
  end
  return false
end

-- InventoryTracker isDelivered confirms if an item is in Thorgel's inventory
function InventoryTracker.isDelivered(key) return questName ~= nil and Progress.get(questName, "thorgel-" .. key) == true end

-- Count remaining items to be delivered (this will never be <3 because we can't track book, key, ticket)
function InventoryTracker.remaining()
  local count = 50
  for _, item in ipairs(Data.dwarfItems) do
    if InventoryTracker.isDelivered(item.key) then count = count - 1 end
  end
  return count
end

-- OnThorgelMenu starts tracking Thorgel's inventory, including when the player must walk to Thorgel first
local function onThorgelMenu(entry, verb)
  if verb:find("talk", 1, true) then
    if not isThorgel(entry) then
      thorgelPending = nil
      thorgelCandidates = {}
      return
    end

    local before = getCounts(Inventory.Find(config.Inv.INV), Data.dwarfItems)
    thorgelPending = before and { before = before, startTick = ticks, seenDialogue = false, lastDialogueTick = nil } or nil
    return
  end

  -- Consider all possible actions that could result in a changed inventory that isn't giving it to Thorgle
  if verb == "drop" or verb == "destroy" or verb == "eat" or verb == "drink" or verb == "trade" or verb == "use" then
    thorgelPending = nil
    thorgelCandidates = {}
  end
end

-- updateThorgelDialogue continuously check whethere a dialogue is open with Thorgel, if it is it means we track the inventory of items being handed to him
local function updateThorgelDialogue()
  if not thorgelPending then return end

  if distanceToThorgel() <= THORGEL_HANDIN_RADIUS and thorgelDialogue:_check() then
    thorgelPending.seenDialogue = true
    thorgelPending.lastDialogueTick = ticks
  elseif thorgelPending.seenDialogue then
    -- Short gaps between dialogue pages should not end the conversation.
    if ticks - thorgelPending.lastDialogueTick > THORGEL_CLOSE_GRACE_TICKS then thorgelPending = nil end
  elseif ticks - thorgelPending.startTick > THORGEL_APPROACH_TICKS then
    thorgelPending = nil
  end
end

-- updateThorgel losses observed during Thorgel's dialogue, then verify them after one second.
local function updateThorgel(after)
  if not thorgelPending or not after then return end

  updateThorgelDialogue()
  if not thorgelPending then return end

  -- Ignore inventory changes while walking towards Thorgel or outside his range.
  if not thorgelPending.seenDialogue or distanceToThorgel() > THORGEL_HANDIN_RADIUS then
    thorgelPending.before = after
    return
  end

  local entity = Player.IsAvailable() and Player.GetEntity() or nil
  for _, item in ipairs(Data.dwarfItems) do
    -- Check, for dwarf items, if item was in inventory before, if it is after, there was at least 1 (probs overkill), if therre is less than before, and not already recorded as delivered
    if
      thorgelPending.before[item.key]
      and after[item.key]
      and thorgelPending.before[item.key] > 0
      and after[item.key] < thorgelPending.before[item.key]
      and not InventoryTracker.isDelivered(item.key)
      and not thorgelCandidates[item.key]
    then
      -- Stores all objects that could have been given to Thorgel
      thorgelCandidates[item.key] = {
        item = item,
        countAfter = after[item.key],
        position = entity and entity.coordGrid and { x = entity.coordGrid.x, z = entity.coordGrid.z, level = entity.coordGrid.level },
        due = ticks + DROP_CHECK_DELAY_TICKS,
      }
    end
  end
  thorgelPending.before = after
end

-- confirmThorgelCandidates takes the potential objects that could have been delivered, ensures they weren't dropped whilst speaking to him
-- NOTE -> IF A PLAYER HAS 2 OF AN ITEM, THEN DROPS AN ITEM, THEN HANDS THE OTHER ONE IN, IT WONT FLAG AS BEING HANDED IN.
-- This doesn't stop progression of quest but it will be maked on QH as not complete.

local function confirmThorgelCandidates()
  if not next(thorgelCandidates) then return end
  local inventory = Inventory.Find(config.Inv.INV)
  if not inventory then return end

  local delivered = false
  for key, candidate in pairs(thorgelCandidates) do
    if ticks >= candidate.due then
      local ok, count = pcall(function() return inventory:GetTotal(candidate.item.id) end)
      -- Check item is still not in inventory, not on ground, not already delivered
      if
        ok
        and count ~= nil
        and count <= candidate.countAfter
        and not itemOnGroundNearby(candidate.item.id, candidate.position)
        and not InventoryTracker.isDelivered(key)
        and questName
      then
        Progress.save(questName, "thorgel-" .. key, true)
        delivered = true
      end
      thorgelCandidates[key] = nil
    end
  end
end

-- Constructs the Thorgel requirement list and various changes such as visiblity etc. Having death talisman overrides list of 50 items
-- After handing in a few items, will change ti display full list. Don't want to show full list if player is just taking death tally
function InventoryTracker.setupDwarfRequirements(quest)
  ---@class MourningsEndPartII
  local quest = quest
  -- Set up a requirement for having death talisman and all features
  local function hasTalisman() return quest.objreq_DeathTalisman:check() end

  quest.req_DeathTalismanOrDwarf = CheckRequirement:new(
    "Death talisman OR 50 items for Thorgel",
    function() return hasTalisman() or InventoryTracker.remaining() == 0 end
  ):setDisplayItemId(Data.obj_DeathTalisman)

  function quest.req_DeathTalismanOrDwarf:getDisplayText()
    if hasTalisman() then return "Death talisman" end
    return "Death talisman OR " .. InventoryTracker.remaining() .. " items for Thorgel"
  end

  function quest.req_DeathTalismanOrDwarf:getName() return self:getDisplayText() end

  function quest.req_DeathTalismanOrDwarf:isDirty()
    local display = self:getDisplayText()
    local textChanged = quest._lastDwarfText ~= display
    quest._lastDwarfText = display
    return Requirement.isDirty(self) or textChanged
  end

  -- Keeps list hidden until at least five items are delivered.
  local hideUntilGivenFive = CheckRequirement:new(
    "Talisman owned or 5 or more items given",
    function() return hasTalisman() or InventoryTracker.remaining() > 45 end
  )

  quest.objreq_DwarfItems = {}
  quest.dwarfHideRequirements = { hideUntilGivenFive }

  for _, item in ipairs(Data.dwarfItems) do
    local key = item.key
    local handedIn = CheckRequirement:new("Delivered " .. item.name, function() return InventoryTracker.isDelivered(key) end)

    quest.objreq_DwarfItems[#quest.objreq_DwarfItems + 1] =
      ItemRequirement:new(item.name, item.id, 1):setHighlightInInventory(true):hideConditioned(hideUntilGivenFive, handedIn)
    quest.dwarfHideRequirements[#quest.dwarfHideRequirements + 1] = handedIn
  end

  -- Can't distingusish  which item has been allocated to the player
  quest.req_DwarfRandomItems = {}
  for _, category in ipairs(Data.dwarfRandomCategories) do
    local itemReq = CheckRequirement:new("One " .. category:lower() .. " from Thorgel's item list (check list)", hasTalisman)
    itemReq:hideConditioned(hideUntilGivenFive)
    quest.req_DwarfRandomItems[#quest.req_DwarfRandomItems + 1] = itemReq
  end

  quest.startQuestReqs[#quest.startQuestReqs + 1] = quest.req_DeathTalismanOrDwarf
end

------ SETUP ----------------------------------------------------------------------------------------

local function onMenu(event)
  if not event or not event.entry then return end
  local verb = tostring(event.entry.verbText or ""):lower()
  onObjectMenu(event.entry, verb)
  onThorgelMenu(event.entry, verb)
end

local function onInventoryUpdated(event)
  if not event or not event.inv or event.inv.id ~= config.Inv.INV.id then return end
  local inventory = Inventory.Find(event.inv)
  if not inventory then return end

  updatePillars(getCounts(inventory, PuzzleLogic.puzzleItems))
  if thorgelPending then updateThorgel(getCounts(inventory, Data.dwarfItems)) end
end

-- Monitor Thorgels dialogue and confirm pending deliveries.
local function onTick()
  ticks = ticks + 1
  if thorgelPending then updateThorgelDialogue() end

  if next(thorgelCandidates) then confirmThorgelCandidates() end
end

-- Load saved pillar contents and activate both trackers
function InventoryTracker.setup(quest)
  ---@class MourningsEndPartII
  local quest = quest
  if activeQuest then InventoryTracker.shutdown() end

  contents = {}
  pillars = {}
  for _, puzzle in ipairs(PuzzleLogic.puzzleSteps) do
    for _, step in ipairs(puzzle) do
      local key = PuzzleLogic.pillarKey(step[2])
      if key then pillars[key] = true end
    end
  end

  activeQuest = quest
  questName = quest.questConfigName
  previousPillarCounts = getCounts(Inventory.Find(config.Inv.INV), PuzzleLogic.puzzleItems)
  pillarPending, thorgelPending, ticks = nil, nil, 0
  thorgelCandidates = {}

  local saved = Progress.get(questName, PILLAR_STORAGE_KEY)
  if type(saved) == "table" then
    for key, itemName in pairs(saved) do
      if pillars[key] then contents[key] = itemName end
    end
  end

  quest.pillarContents = contents
  quest.inventoryTracker = InventoryTracker

  Event.MiniMenuEntrySelected.Subscribe(EVENT_ID .. "Menu", onMenu)
  Event.InventoryUpdated.Subscribe(EVENT_ID .. "Inventory", onInventoryUpdated)
  Event.Logic.Subscribe(EVENT_ID .. "Tick", onTick)
end

function InventoryTracker.shutdown()
  Event.MiniMenuEntrySelected.Unsubscribe(EVENT_ID .. "Menu")
  Event.InventoryUpdated.Unsubscribe(EVENT_ID .. "Inventory")
  Event.Logic.Unsubscribe(EVENT_ID .. "Tick")

  contents, pillars = {}, {}
  activeQuest, questName = nil, nil
  previousPillarCounts, pillarPending, thorgelPending = nil, nil, nil
  thorgelCandidates = {}
  ticks = 0
end

-- For dev
function InventoryTracker.resetThorgel()
  if not questName or not Progress.ready() then return false end

  -- Clear pending deliveries.
  thorgelPending = nil
  thorgelCandidates = {}

  -- Reset all previously delivered items.
  for _, item in ipairs(Data.dwarfItems) do
    if InventoryTracker.isDelivered(item.key) then Progress.save(questName, "thorgel-" .. item.key, false) end
  end

  return true
end

return InventoryTracker
