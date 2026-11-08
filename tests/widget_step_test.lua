local test = require("tests/harness")

local IFACE = 1092

---@param t TestContext
local function render(t)
  t:boot()
  t:login()
  local step = t.env.require("src/steps/widget"):new({}, "Click this.", (IFACE << 16) | 16, "static")
  t:step("render", function() step:_renderContent() end)
end

test("a closed interface is not reported", function(t)
  render(t)
  t:expectNoLog({ "[WidgetStep]" })
end)

test("a component missing from an open interface is reported", function(t)
  t.ui:open(IFACE, { { staticID = 0 } })
  render(t)
  t:expectLog("[WidgetStep] component id")
end)

test("an empty id list holds no ids", function(t)
  local step = t.env.require("src/steps/widget"):new({}, "Wait.", {}, "static")
  t:expect(#step.staticIds == 0, "an empty list became an entry")
end)

test("a lone dynamic entry is still wrapped", function(t)
  local entry = { interfaceId = 1092, staticId = 16, categoryId = 0, dynamicId = 0 }
  local step = t.env.require("src/steps/widget"):new({}, "Click.", entry, "dynamic")
  t:expect(step.dynamicPairs[1] == entry, "the entry was not wrapped")
end)

test:run()
