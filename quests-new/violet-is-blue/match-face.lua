local LocStep = require("src/steps/loc")

local CHATHEAD = { interfaceId = 1184, staticId = 8 }

---Violet's face is an animation rather than a word anywhere, so the mood is read off the range the
---animation falls in. The ranges are hers, taken off the chathead while she used each one.
local FACE_RANGES = {
  { "sad", 9757, 9768 },
  { "angry", 9781, 9792 },
  { "angry", 35413, 35413 },
  { "laughing", 9840, 9842 },
  { "laughing", 35414, 35415 },
  { "happy", 9843, 9854 },
}

---The chathead is a model component, so it carries the animation the head is playing. GetComponent
---only promises a Component, hence the cast and the type check behind it.
---@return integer? # the chathead's animation, nil when there is no chathead on screen
local function chatheadAnim()
  local c = ui.Interfaces:GetComponent(CHATHEAD.interfaceId, CHATHEAD.staticId) --[[@as ui.Model?]]
  if c == nil then return nil end
  return type(c.animID) == "number" and c.animID or -1
end

---@param anim integer
---@return string?
local function faceFor(anim)
  for _, r in ipairs(FACE_RANGES) do
    if anim >= r[2] and anim <= r[3] then return r[1] end
  end
  return nil
end

---The snow head Violet wants a face on. She pulls the face she is after while she asks, and the
---chathead goes as soon as the dialogue closes, so the last mood read is kept.
---@class MatchFace: LocStep
---@field private _face string?
local MatchFace = setmetatable({}, { __index = LocStep })
MatchFace.__index = MatchFace

function MatchFace:getActiveStep()
  local anim = chatheadAnim()
  if anim ~= nil then self._face = faceFor(anim) or self._face end
  self:setDialogSteps(self._face ~= nil and { self._face } or {})
  return self
end

function MatchFace:getActiveText()
  if self._face == nil then return LocStep.getActiveText(self) end
  return "Take icy snow and give the head a " .. self._face .. " face. Five heads come out of one go."
end

return MatchFace
