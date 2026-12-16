-- Opens on one tick of each drawn frame, as a slow frame runs several

---@class FrameGate
---@field private _seen boolean whether any frame was drawn yet
---@field private _drawn boolean whether one was drawn since it last opened
---@field private _waited integer
local FrameGate = {}
FrameGate.__index = FrameGate

-- a minimised client draws nothing
local MAX_WAIT = 50

---@return FrameGate
function FrameGate.new() return setmetatable({ _seen = false, _drawn = false, _waited = 0 }, FrameGate) end

---A frame was drawn
function FrameGate:drawn()
  self._seen, self._drawn = true, true
end

---Once a tick, whether this one may work
---@return boolean
function FrameGate:open()
  if self._seen and not self._drawn and self._waited < MAX_WAIT then
    self._waited = self._waited + 1
    return false
  end
  self._drawn, self._waited = false, 0
  return true
end

return FrameGate
