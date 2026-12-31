local test = require("tests/harness")

---@param t TestContext
---@param prefix string
---@return integer
local function countSubs(t, prefix)
  local n = 0
  for _, sub in ipairs(t.game.subscribers()) do
    if sub == prefix then n = n + 1 end
  end
  return n
end

test("bank filter subscribes to Draw only while active and caps full scans", function(t)
  t:boot()
  t:login()
  t:expect(countSubs(t, "Draw:questhelper:bank-filter") == 0, "inactive bank filter should not subscribe to Event.Draw")
  t:expect(countSubs(t, "Logic:questhelper:bank-filter") == 1, "bank filter should subscribe to Event.Logic")

  local BankFilter = t.env.require("src/game/bankfilter")
  local helper = {
    name = "Test Quest",
    isComplete = function() return false end,
    getSections = function() return {} end,
    getRequiredItems = function() return {} end,
    getRecommendedItems = function() return {} end,
  }
  local bf = BankFilter.new(function() return helper end)

  local iface = {}
  local comp = { visibleGlobal = true, width = 400, height = 300 }
  local origGetInterface = t.env.ui.Interfaces.GetInterface
  local origGetComponent = t.env.ui.Interfaces.GetComponent
  t.env.ui.Interfaces.GetInterface = function(_, id)
    return id == t.env.id.Interface.BANK and iface or origGetInterface(t.env.ui.Interfaces, id)
  end
  t.env.ui.Interfaces.GetComponent = function(_, id)
    if id == t.env.id.Component.BANK__ALL or id == t.env.id.Component.BANK__BANK_INV then return comp end
    return origGetComponent(t.env.ui.Interfaces, id)
  end

  local fullChecks, fastChecks, modelUpdates, applies = 0, 0, 0, 0
  bf.interface, bf.bank, bf.slots, bf.helper, bf._observedHelper = iface, comp, comp, helper, helper
  bf.model, bf.view = { groups = {}, title = "Test Quest", signature = "s", choices = {}, wanted = {} }, "0:0:0:0"
  bf.filter = {
    active = true,
    HasChanged = function(_, full)
      if full then
        fullChecks = fullChecks + 1
      else
        fastChecks = fastChecks + 1
      end
      return false
    end,
    Restore = function() end,
  }
  bf._updateModel = function(self)
    modelUpdates = modelUpdates + 1
    self._modelDirty = false
  end
  bf._apply = function(self)
    applies = applies + 1
    self.pending = nil
  end
  bf._updateAvailability = function() return true end

  -- Bank open with filter off: 100 logic ticks (~2s) should not poll model or run _step
  for i = 1, 100 do
    if i % 5 == 0 then bf:_tick() end
    if bf.enabled then bf:_step() end
  end
  t:expect(modelUpdates == 0, ("disabled bank filter polled model %d times"):format(modelUpdates))
  t:expect(fullChecks == 0 and fastChecks == 0, "disabled bank filter ran HasChanged")

  -- Filter enabled during settleTicks = 3 across 15 draw frames (3 _tick windows): only 3 full scans, not 15
  local vp, vc = t.env.var.VarPlayer, t.env.var.VarClient
  bf.enabled, bf.settleTicks, bf.slotTicks, bf.checkSlots = true, 3, 0, false
  bf:_setDrawSubscribed(true)
  t:expect(countSubs(t, "Draw:questhelper:bank-filter") == 1, "active bank filter should subscribe to Event.Draw")
  bf.view = table.concat({
    vp.BANK_CURRENT_TAB and tostring(vp.BANK_CURRENT_TAB.value) or "unknown",
    vp.BANK_FILTER and tostring(vp.BANK_FILTER.value) or "unknown",
    vc.BANK_SEARCHMODE_CLIENT and tostring(vc.BANK_SEARCHMODE_CLIENT.value) or "unknown",
    vc.BANK_LASTSEARCHSTRING and tostring(vc.BANK_LASTSEARCHSTRING.value) or "unknown",
  }, ":")
  for i = 1, 15 do
    if i % 5 == 0 then bf:_tick() end
    bf:_step()
  end
  t:expect(fullChecks == 3, ("expected 3 full checks during settleTicks=3, got %d"):format(fullChecks))
  t:expect(fastChecks == 12, ("expected 12 fast checks during 15 frames, got %d"):format(fastChecks))
  t:expect(modelUpdates == 0, ("idle enabled filter polled model %d times"):format(modelUpdates))

  -- Bank inventory update marks model dirty and refreshes once (even on a _tick boundary)
  bf:_onInventory({ inv = t.env.config.Inv.BANK })
  bf:_tick()
  bf:_step()
  t:expect(modelUpdates == 1, ("expected 1 model update on inventory event, got %d"):format(modelUpdates))
  t:expect(applies == 1, ("expected 1 apply on inventory event, got %d"):format(applies))

  -- Restoring unsubscribes Event.Draw cleanly
  bf:Restore()
  t:expect(countSubs(t, "Draw:questhelper:bank-filter") == 0, "Restore should unsubscribe Event.Draw")

  t.env.ui.Interfaces.GetInterface = origGetInterface
  t.env.ui.Interfaces.GetComponent = origGetComponent
  t:shutdown()
  t:expectNothingSubscribed()
end)

test("bank requirements index bank categories and reuse wanted in availability checks", function(t)
  t:boot()
  local Requirements = t.env.require("src/game/bankfilter/requirements")
  local ItemReq = t.env.require("src/requirements/item")
  local Logic = t.env.require("src/requirements/logic")

  local LOGS = t.env.id.Obj.LOGS
  local OAK_LOGS = t.env.id.Obj.OAK_LOGS
  local COINS = t.env.id.Obj.COINS
  local logCat = t.env.config.Obj[LOGS].category

  local catReq = ItemReq:category("Any logs", logCat, 3):setDisplayItemId(LOGS)
  local orReq = Logic.OR(ItemReq:new("Coins", COINS, 10), ItemReq:new("Oak logs", OAK_LOGS, 2))
  local helper = {
    name = "Category Test",
    getSections = function() return { { header = "Step 1", requirements = { catReq, orReq }, recommended = {} } } end,
    getRequiredItems = function() return {} end,
    getRecommendedItems = function() return {} end,
  }

  local bankSlots = {
    { obj = { id = LOGS, category = logCat }, count = 2 },
    { obj = { id = OAK_LOGS, category = logCat }, count = 2 },
    { obj = { id = COINS, category = 999999 }, count = 5 },
  }
  local model = Requirements.Build(helper, bankSlots, 0, { inventory = {}, equipment = {} })
  local row = model.groups[1].rows[1]
  t:expect(#row.items == 2, "expected 2 requirement items")
  t:expect(row.items[1].wanted[LOGS] and row.items[1].wanted[OAK_LOGS], "category req missed banked category items")
  t:expect(not row.items[1].wanted[COINS], "category req included unrelated item")
  t:expect(row.items[1].bankReady == true, "category req should be bankReady (2 + 2 >= 3)")
  t:expect(row.items[2].bankReady == true, "OR req should be bankReady via oak logs branch")
end)

test("native filter _activateCopy uses GetChild when lookupCategory is verified", function(t)
  t:boot()
  rawset(t.env, "MiniMenu", { IsOpen = function() return false end })
  local NativeFilter = t.env.require("src/game/bankfilter/native_filter")

  local comp = {
    isClicked = false,
    associatedObjectID = 42,
    associatedObjectQuantity = 5,
    visibleGlobal = true,
  }
  local iterCalls, getChildCalls = 0, 0
  local container = {
    GetChild = function(_, cat, dyn)
      getChildCalls = getChildCalls + 1
      if cat == 0 and dyn == 7 then return comp end
      return nil
    end,
    IterateDynamicComponents = function(_, cb)
      iterCalls = iterCalls + 1
      cb(comp)
    end,
  }

  local nf = NativeFilter.new(container, container, {})
  local record = { key = "0:7", component = comp, objectID = 42, dynamicID = 7, lookupCategory = 0 }
  nf.active, nf.records = true, { ["0:7"] = record }
  local placed
  nf._placeCopy = function(_, _, view) placed = view end

  local viewA = { key = "a" }
  nf:_activateCopy(record, viewA)
  t:expect(placed == viewA, "copy was not activated via GetChild")
  t:expect(getChildCalls == 1 and iterCalls == 0, ("expected 1 GetChild and 0 Iterate calls, got %d / %d"):format(getChildCalls, iterCalls))

  -- Fallback to IterateDynamicComponents when lookupCategory is unknown
  record.lookupCategory = nil
  local viewB = { key = "b" }
  nf:_activateCopy(record, viewB)
  t:expect(placed == viewB, "copy fallback failed")
  t:expect(iterCalls == 1, ("expected 1 fallback Iterate call, got %d"):format(iterCalls))
end)
