local test = require("tests/harness")

test("bars count in the metal bank, also once it's closed", function(t)
  t:boot()
  t:login()
  local bar = t.env.id.Obj.ADAMANTITE_BAR
  local ItemRequirement = t.env.require("src/requirements/item")
  local everywhere = ItemRequirement:new("Adamant bar", bar, 48):alsoCheckBank():alsoCheckMetalBank()
  local carried = ItemRequirement:new("Adamant bar", bar, 48)

  t.game.inventory:open("METAL_BANK", 100)
  t.game.inventory:give("METAL_BANK", bar, 40)
  t.game.inventory:give("INV", bar, 8)
  t:tick(1)
  t:expect(everywhere:totalCount() == 48, ("counted %s of 48"):format(tostring(everywhere:totalCount())))
  t:expect(carried:totalCount() == 8, "the metal bank counted without being asked for")

  t.game.inventory:close("METAL_BANK")
  t:tick(1)
  t:expect(everywhere:totalCount() == 48, "forgotten once closed")
end)

test:run()
