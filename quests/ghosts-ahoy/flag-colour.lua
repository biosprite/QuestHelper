local DialogRequirement = require("src/requirements/dialog")
local Progress = require("src/core/progress")
local Requirement = require("src/requirements/requirement")

---@param s string
---@return string
local function plain(s)
  s = s:gsub("<[^>]*>", " ")
  s = s:gsub("%s+", " ")
  return s:lower()
end

---@class FlagColourRequirement: DialogRequirement
---@field pattern string
---@field key string
---@field quest string?
---@field colour string?
local FlagColourRequirement = setmetatable({}, DialogRequirement)
FlagColourRequirement.__index = FlagColourRequirement

---@generic T
---@param self T
---@param text string
---@param prefix string
---@param key string
---@param quest string?
---@return T
function FlagColourRequirement:new(text, prefix, key, quest)
  local r = DialogRequirement.message(self, prefix, true, false)
  r.text = text
  r.pattern = prefix .. " (%a+)"
  r.key = "flag:" .. key
  r.quest = quest
  return r
end

---@private
---@return string?
function FlagColourRequirement:readColour()
  for _, c in ipairs(self:getComponents()) do
    if not c.hidden and c.visible then
      ---@diagnostic disable-next-line: undefined-field
      local text = c.content or c.label --[[@as string?]]
      local colour = text and plain(text):match(self.pattern)
      if colour then return colour end
    end
  end
end

---@protected
function FlagColourRequirement:_check()
  local colour = self:readColour()
  if colour and colour ~= self.colour then Progress.save(self.quest, self.key, colour) end
  self.colour = colour or self.colour or Progress.get(self.quest, self.key)
  return self.colour ~= nil
end

---@class FlagColourMatch: Requirement
---@field source FlagColourRequirement
---@field wanted string|FlagColourRequirement
local FlagColourMatch = setmetatable({}, Requirement)
FlagColourMatch.__index = FlagColourMatch

---@param wanted string|FlagColourRequirement
---@return FlagColourMatch
function FlagColourRequirement:is(wanted)
  local r = Requirement.new(FlagColourMatch, self.text)
  r.source, r.wanted = self, wanted
  return r
end

---@protected
function FlagColourMatch:_check()
  local wanted = self.wanted
  if type(wanted) == "string" then return self.source:check() and self.source.colour == wanted end
  return wanted:check() and self.source:check() and self.source.colour == wanted.colour
end

---@return boolean
function FlagColourMatch:isDirty()
  local wanted = self.wanted
  local sourceDirty = self.source:isDirty()
  local wantedDirty = type(wanted) ~= "string" and wanted:isDirty()
  return Requirement.isDirty(self) or sourceDirty or wantedDirty
end

return FlagColourRequirement
