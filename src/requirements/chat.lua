-- Chat requirement. Latched, as a line is only said once
local Requirement = require("src/requirements/requirement")

local EVENT_REF = "questhelper:chat-requirement"

---@type table<ChatMessageRequirement, true>
local active = {}
local activeCount = 0

---@param list string[]
---@return string[]
local function lowercaseAll(list)
  local out = {}
  for _, s in ipairs(list) do
    local low = tostring(s or ""):lower()
    if low ~= "" then out[#out + 1] = low end
  end
  return out
end

---@param event ChatMessageEventPayload
local function dispatch(event)
  local msg
  local chatType = event.chatType
  for req in pairs(active) do
    local waitingFor = req._substringsLower
    if req.seen then waitingFor = req._clearingLower end
    if waitingFor ~= nil and #waitingFor > 0 and req:matchesType(chatType) then
      if msg == nil then msg = (event.chatMessage or ""):lower() end
      req:_match(msg, waitingFor)
    end
  end
end

---@class ChatMessageRequirement: Requirement
---@field substring string
---@field substrings string[]
---@field clearing string[]? lines that make it unmet again
---@field chatTypes any[]?
---@field seen boolean
---@field package _substringsLower string[]
---@field package _clearingLower string[]?
---@field private _registrations integer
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
  c._substringsLower = lowercaseAll(c.substrings)
  c.chatTypes = chatTypes
  c.seen = false
  c._registrations = 0

  return c
end

function ChatMessageRequirement:copy()
  local c = Requirement.copy(self)
  c._registrations = 0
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
  self._clearingLower = lowercaseAll(self.clearing)
  return self
end

---@param msg string
---@param waitingFor string[]
---@package
function ChatMessageRequirement:_match(msg, waitingFor)
  for _, sub in ipairs(waitingFor) do
    if string.find(msg, sub, 1, true) then
      self.seen = not self.seen
      return
    end
  end
end

---@param event ChatMessageEventPayload
function ChatMessageRequirement:onChatMessage(event)
  local waitingFor = self._substringsLower
  if self.seen then waitingFor = self._clearingLower end
  if waitingFor == nil or #waitingFor == 0 or not self:matchesType(event.chatType) then return end
  self:_match((event.chatMessage or ""):lower(), waitingFor)
end

function ChatMessageRequirement:register()
  Requirement.register(self)
  self._registrations = self._registrations + 1
  if self._registrations > 1 then return end
  active[self] = true
  activeCount = activeCount + 1
  if activeCount == 1 then Event.ChatMessage.Subscribe(EVENT_REF, dispatch) end
end

function ChatMessageRequirement:unregister()
  Requirement.unregister(self)
  if self._registrations == 0 then return end
  self._registrations = self._registrations - 1
  if self._registrations > 0 then return end
  if active[self] then
    active[self] = nil
    activeCount = activeCount - 1
    if activeCount == 0 then Event.ChatMessage.Unsubscribe(EVENT_REF) end
  end
end

function ChatMessageRequirement:reset()
  Requirement.reset(self)
  self.seen = false
end

function ChatMessageRequirement:_check() return self.seen end

function ChatMessageRequirement:dialog(substring, text) return ChatMessageRequirement:new(substring, nil, text) end

return ChatMessageRequirement
