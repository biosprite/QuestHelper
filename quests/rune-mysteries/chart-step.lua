local LocStep = require("src/steps/loc")
local OrganStep = require("quests/rune-mysteries/organ-step")

---The rows of the chart hanging beside the organ, one note to a row.
local CHART_FIRST, CHART_LAST = 133, 151

---@alias OrganNote { name: string, times: integer, key: integer }
---In the order they have to be played. The sharps are the small black keys.
---@type OrganNote[]
local NOTES = {
  { name = "B", times = 10, key = 51 },
  { name = "A#", times = 7, key = 117 },
  { name = "G#", times = 1, key = 116 },
  { name = "G", times = 1, key = 49 },
}

---The organ played from the chart on the wall: which note is due, and how many are left. The chart
---is the count rather than a tally of ours, so it survives a relog and a key pressed unwatched.
---@class RMChartStep: RMOrganStep
---@field note OrganNote? the note that is due
---@field played integer how many of it the chart already shows
local RMChartStep = setmetatable({}, OrganStep)
RMChartStep.__index = RMChartStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param ... Requirement
---@return T
function RMChartStep:new(helper, text, ...) return OrganStep.new(self, helper, text, nil, ...) end

---How many of each note the chart already shows.
---@return table<string, integer>
function RMChartStep:chart()
  local counts = {}
  for n = CHART_FIRST, CHART_LAST do
    local comp = self.organ:GetComponent(n)
    local note = comp and type(comp.content) == "string" and comp.content:match("^%s*(%S+)%s*$") or nil
    if note then counts[note] = (counts[note] or 0) + 1 end
  end
  return counts
end

---The first note the chart is still short of, and how many of it are already in.
---@return OrganNote?, integer
function RMChartStep:nextNote()
  local counts = self:chart()
  for _, note in ipairs(NOTES) do
    local played = counts[note.name] or 0
    if played < note.times then return note, played end
  end
  return nil, 0
end

function RMChartStep:followTheChart()
  if self:openOrgan() == nil then
    self.note, self.played = nil, 0
  else
    self.note, self.played = self:nextNote()
    self:outlineComponent(self.note and self.note.key)
  end
end

---@return nil
function RMChartStep:updateDetection()
  LocStep.updateDetection(self)
  self:followTheChart()
end

function RMChartStep:getActiveText()
  if self.organ == nil then return LocStep.getActiveText(self) end
  if self.note == nil then return "Take the key from the organ." end
  return "Press " .. self.note.name .. ", " .. self.played .. " of " .. self.note.times .. " played."
end

return RMChartStep
