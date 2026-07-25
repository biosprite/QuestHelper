-- Requirement: the Icthlarin door-puzzle interface (147) is open. Gates the solver step.
-- Returned as a callable table for the quest spec's `ref` condition.
local IFACE = 147
local ICS_1 = 9633795 -- first tile component; present only while the grid is built

local function build()
  return {
    check = function()
      local iface, comp
      local ok = pcall(function()
        iface = ui.Interfaces:GetInterface(IFACE)
        if iface ~= nil then comp = ui.Interfaces:GetComponent(ICS_1) end
      end)
      return ok and iface ~= nil and comp ~= nil
    end,
    indeterminate = function() return false end,
    getDisplayText = function() return "(door puzzle open)" end,
  }
end

return setmetatable({ build = build }, { __call = function() return build() end })
