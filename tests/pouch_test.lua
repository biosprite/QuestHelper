local test = require("tests/harness")

-- the manager hands requirements the backpack on boot
---@param t TestContext
---@param wanted integer
local function ectoTokens(t, wanted)
  t:boot()
  t:login()
  local ItemRequirement = t.env.require("src/requirements/item")
  return ItemRequirement:new("Ecto-tokens", t.env.id.Obj.ECTOTOKEN, wanted)
end

test("the currency pouch only counts when asked to", function(t)
  local req = ectoTokens(t, 20)
  t:setVar("CURRENCY_ECTO_TOKEN", 15)
  t.game.inventory:give("INV", t.env.id.Obj.ECTOTOKEN, 5)

  t:expect(req:totalCount() == 5, "the pouch counted without includeCurrencyPouch")
  req:includeCurrencyPouch()
  t:expect(req:totalCount() == 20, "the pouch's 15 were not added to the 5 carried")
end)

test("an empty currency pouch adds nothing", function(t)
  local req = ectoTokens(t, 20):includeCurrencyPouch()
  t.game.inventory:give("INV", t.env.id.Obj.ECTOTOKEN, 5)
  t:expect(req:totalCount() == 5, "an empty pouch changed the count")
end)

test("the currency pouch leaves coins to the money pouch", function(t)
  ectoTokens(t, 20)
  local ItemRequirement = t.env.require("src/requirements/item")
  t:setVar("CURRENCY_ECTO_TOKEN", 15)
  local coins = ItemRequirement:new("Coins", t.env.id.Obj.COINS, 100):includeCurrencyPouch()
  -- nil means the pouch went unread
  t:expect(coins:totalCount() == 0, ("coins read %s, the pouch holds none"):format(tostring(coins:totalCount())))
end)

test:run()
