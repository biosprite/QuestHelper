-- Chat / dialog text requirement (event-driven, latching).
local Class = require("src/class")
local Requirement = require("src/requirements/requirement")

---@class (exact) ChatMessageRequirement: Requirement
---@field substring string
---@field substrings string[]
---@field chatTypes string[]
---@field seen boolean
---@field Dialog fun(...): ChatMessageRequirement
---@field private _ref string
---@field private _allowMesbox boolean?
local ChatMessageRequirement = setmetatable({}, Requirement)

---@generic T
---@param self T
---@param substring string | string[]
---@param chatTypes any[]
---@param text string
function ChatMessageRequirement:new(substring, chatTypes, text)
  local subs = (type(substring) == "table") and substring or { substring }

  local c = Requirement.new(self, text or substring)

  c.substrings = {}
  for i, s in ipairs(subs) do
    c.substrings[i] = tostring(s or "")
  end

  c.substring = c.substrings[1] or ""
  c.chatTypes = chatTypes
  c.seen = false
end

function ChatMessageRequirement:matchesType(chatType)
  if self.chatTypes == nil then return true end
  for _, t in ipairs(self.chatTypes) do
    if t == chatType then return true end
  end
  return false
end

function ChatMessageRequirement:onChatMessage(event)
  if self.seen then return end
  if not self:matchesType(event.chatType) then return end
  local msg = (event.chatMessage or ""):lower()
  for _, sub in ipairs(self.substrings) do
    if sub ~= "" and string.find(msg, sub:lower(), 1, true) then
      self.seen = true
      return
    end
  end
end

function ChatMessageRequirement:register(refName)
  self._ref = refName
  Event.ChatMessage.Subscribe(refName, function(e) self:onChatMessage(e) end)
end

function ChatMessageRequirement:unregister(refName) Event.ChatMessage.Unsubscribe(refName or self._ref) end

function ChatMessageRequirement:reset() self.seen = false end

function ChatMessageRequirement:setAllowMesbox(v)
  self._allowMesbox = (v ~= false)
  return self
end

function ChatMessageRequirement:check() return self.seen end

local function DialogRequirement(...)
  local texts = { ... }
  if #texts == 1 and type(texts[1]) == "table" then texts = texts[1] end
  return ChatMessageRequirement:new(texts, { 116, 0 }, texts[1])
end

ChatMessageRequirement.Dialog = DialogRequirement
return ChatMessageRequirement
