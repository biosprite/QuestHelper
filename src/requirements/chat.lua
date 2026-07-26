-- Chat / dialog text requirement
local Requirement = require("src/requirements/requirement")

---@class ChatMessageRequirement: Requirement
---@field substring string
---@field substrings string[]
---@field chatTypes string[]
---@field seen boolean
---@field private _ref string
local ChatMessageRequirement = setmetatable({}, Requirement)
ChatMessageRequirement.__index = ChatMessageRequirement

---@generic T
---@param self T
---@param substring string | string[]
---@param chatTypes any[]
---@param text string
---@return T
function ChatMessageRequirement:new(substring, chatTypes, text)
  local subs = (type(substring) == "table") and substring or { substring }

  ---@type ChatMessageRequirement
  local c = Requirement.new(self, text or substring)

  c.substrings = {}
  for i, s in ipairs(subs) do
    c.substrings[i] = tostring(s or "")
  end

  c.substring = c.substrings[1] or ""
  c.chatTypes = chatTypes
  c.seen = false

  c:register("chatmstreq-" .. substring)

  return c
end

function ChatMessageRequirement:matchesType(chatType)
  if self.chatTypes == nil then return true end
  for _, t in ipairs(self.chatTypes) do
    if t == chatType then return true end
  end
  return false
end

function ChatMessageRequirement:onChatMessage(event)
  log(event.chatMessage)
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
  log("REGISTERED ", refName)
  self._ref = refName
  Event.ChatMessage.Subscribe(refName, function(e) self:onChatMessage(e) end)
end

function ChatMessageRequirement:unregister(refName) Event.ChatMessage.Unsubscribe(refName or self._ref) end

function ChatMessageRequirement:reset() self.seen = false end

function ChatMessageRequirement:check() return self.seen end

function ChatMessageRequirement:dialog(substring, text) return ChatMessageRequirement:new(substring, nil, text) end

return ChatMessageRequirement
