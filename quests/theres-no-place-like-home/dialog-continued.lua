local DialogRequirement = require("src/requirements/dialog")

---Met once the player has continued past a dialog line, rather than as soon as it shows. The game
---only moves on once Alfred's last line is continued past and no var marks it: walking away with
---the line still up leaves the conversation to be had again.
---@class DialogContinued: DialogRequirement
---@field private _continued boolean
---@field private _ref string
---@field private _subscribed boolean
local DialogContinued = setmetatable({}, { __index = DialogRequirement })
DialogContinued.__index = DialogContinued

---@param text string
---@param substring string
---@return DialogContinued
function DialogContinued:new(text, substring)
  local r = DialogRequirement.new(self, substring, true, false)
  r.text = text
  r._continued = false
  r._subscribed = false
  r._ref = "dialogcontinued-" .. tostring(r)
  return r
end

---@private
function DialogContinued:_onContinue()
  if DialogRequirement._check(self) then self._continued = true end
end

function DialogContinued:register()
  if self._subscribed then return end
  self._subscribed = true
  Event.MiniMenuEntrySelected.Subscribe(self._ref, function(e)
    if e.entry and e.entry.verbText == "Continue" then self:_onContinue() end
  end)
  Event.KeyDown.Subscribe(self._ref, function(e)
    if e.gameKey == GameKey.SPACE then self:_onContinue() end
  end)
end

function DialogContinued:unregister()
  if not self._subscribed then return end
  self._subscribed = false
  Event.MiniMenuEntrySelected.Unsubscribe(self._ref)
  Event.KeyDown.Unsubscribe(self._ref)
end

function DialogContinued:reset()
  DialogRequirement.reset(self)
  self._continued = false
end

function DialogContinued:_check() return self._continued end

return DialogContinued
