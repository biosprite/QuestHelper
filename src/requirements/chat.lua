-- Chat requirement. Latched, as a line is only said once
local Requirement = require("src/requirements/requirement")

---@class ChatMessageRequirement: Requirement
---@field substring string
---@field substrings string[]
---@field clearing string[]? lines that make it unmet again
---@field chatTypes string[]?
---@field seen boolean
---@field private _ref string
local ChatMessageRequirement = setmetatable({}, Requirement)
ChatMessageRequirement.__index = ChatMessageRequirement

---@generic T
---@param self T
---@param substring string | string[]
---@param chatTypes any[]?
---@param text string?
---@return T
function ChatMessageRequirement:new(substring, chatTypes, text)
  local subs = (type(substring) == "table") and substring or { substring }

  ---@type ChatMessageRequirement
  local c = Requirement.new(self, text or "Chat requirement")

  c.substrings = {}
  for i, s in ipairs(subs) do
    c.substrings[i] = tostring(s or "")
  end

  c.substring = c.substrings[1] or ""
  c.chatTypes = chatTypes
  c.seen = false
  c._ref = "chatmstreq-" .. tostring(c)

  c:register()

  return c
end

function ChatMessageRequirement:matchesType(chatType)
  if self.chatTypes == nil then return true end
  for _, t in ipairs(self.chatTypes) do
    if t == chatType then return true end
  end
  return false
end

---Lines that make it unmet again
---@generic T
---@param self T
---@param ... string
---@return T
function ChatMessageRequirement:clearedBy(...)
  self.clearing = { ... }
  return self
end

function ChatMessageRequirement:onChatMessage(event)
  local waitingFor = self.substrings
  if self.seen then waitingFor = self.clearing end
  if waitingFor == nil or not self:matchesType(event.chatType) then return end
  local msg = (event.chatMessage or ""):lower()
  for _, sub in ipairs(waitingFor) do
    if sub ~= "" and string.find(msg, sub:lower(), 1, true) then
      self.seen = not self.seen
      return
    end
  end
end

function ChatMessageRequirement:register()
  if self._subscribed then return end
  self._subscribed = true
  Event.ChatMessage.Subscribe(self._ref, function(e) self:onChatMessage(e) end)
end

function ChatMessageRequirement:unregister()
  if not self._subscribed then return end
  self._subscribed = false
  Event.ChatMessage.Unsubscribe(self._ref)
end

function ChatMessageRequirement:reset() self.seen = false end

function ChatMessageRequirement:_check() return self.seen end

function ChatMessageRequirement:dialog(substring, text) return ChatMessageRequirement:new(substring, nil, text) end

return ChatMessageRequirement
