local IfaceWalk = require("src/render/ifacewalk")
local NpcStep = require("src/steps/npc")

---@type table<string, { [1]: string, [2]: string }> the mark written beside an answer, and its colour
local ORDER_MARKS = { Blue = { "B", "3399ff" }, Green = { "G", "33cc33" }, Red = { "R", "ff3333" }, Grey = { "GR", "bbbbbb" } }

---@type { [1]: string, [2]: string }[] the start of each answer and the order it counts for
local ORDER_ANSWERS = {
  { "Cheat only enough", "Green" },
  { "Cheat as much as I can", "Red" },
  { "Don't cheat, as I wouldn't learn", "Grey" },
  { "Don't cheat, as it would be wrong", "Blue" },
  { "Destroy the diary without reading", "Blue" },
  { "Copy out the most important", "Green" },
  { "Pretend to destroy the diary", "Red" },
  { "Put the diary in the library", "Grey" },
  { "Challenge the wizard to a magical duel", "Blue" },
  { "Try to reason with the villagers", "Grey" },
  { "Appeal to the wizard's better nature", "Green" },
  { "Play practical jokes", "Red" },
  { "Constantly challenge him", "Red" },
  { "Show patience and compassion", "Blue" },
  { "Concentrate on his weaknesses", "Green" },
  { "Give him the resources", "Grey" },
  { "Study the ritual and make up my own mind", "Grey" },
  { "Stop the ritual", "Blue" },
  { "Make sure the demonic influence", "Green" },
  { "Go ahead with the ritual", "Red" },
  { "Compassion.", "Blue" },
  { "Balance.", "Green" },
  { "Power.", "Red" },
  { "Knowledge.", "Grey" },
}

---The rune guardian's questions. Each answer picks an order, and the answer text does not say which,
---so the mark is written into the option box as the box is drawn.
---@class RMOrderStep: NpcStep
local RMOrderStep = setmetatable({}, NpcStep)
RMOrderStep.__index = RMOrderStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param ids integer | integer[]
---@param at CoordGrid
---@return T
function RMOrderStep:new(helper, text, ids, at) return NpcStep.new(self, helper, text, ids, at) end

---Mark every answer on screen with the order it counts for. Options already carrying a colour tag
---are left alone: detection runs repeatedly and would otherwise mark its own marks.
function RMOrderStep:nameTheOrders()
  for _, iface in ipairs({ id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE }) do
    IfaceWalk.walk(iface, function(comp)
      local text = comp.content
      if type(text) ~= "string" or text:find("<col=", 1, true) then return end
      for _, answer in ipairs(ORDER_ANSWERS) do
        if text:find(answer[1], 1, true) then
          local mark = ORDER_MARKS[answer[2]]
          pcall(function() comp.content = text .. " <col=" .. mark[2] .. ">(" .. mark[1] .. ")</col>" end)
          return
        end
      end
    end)
  end
end

---@return nil
function RMOrderStep:updateDetection()
  NpcStep.updateDetection(self)
  self:nameTheOrders()
end

return RMOrderStep
