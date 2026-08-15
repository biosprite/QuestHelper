---@class TextLayout
local TextLayout = {}

---Measure how much width and lines the text with given font will take
---@param font integer
---@param text string
---@param availableW number
---@return integer lines
---@return number leftover width in pixels of the final line
function TextLayout.measureWrapped(font, text, availableW)
  local lines = 1
  local leftover = utils.CalcTextWidth(font, text)
  local remaining = text

  while leftover > availableW do
    local last_split = nil
    for pos in remaining:gmatch("()%s") do
      if utils.CalcTextWidth(font, remaining:sub(1, pos - 1)) <= availableW then last_split = pos end
    end

    if not last_split then
      -- cannot split; let's assume that we just go to the next line and hope for more width
      lines = lines + 1
      break
    end

    remaining = remaining:sub(last_split + 1)
    leftover = utils.CalcTextWidth(font, remaining)
    lines = lines + 1
  end

  return lines, leftover
end

---Creates a wrapped ui.Text as a child of `parent`, positioned at (x, y).
---@param parent ui.ComponentCollection
---@param cfg ui.TextDataConfig
---@param x integer
---@param y integer
---@param availableW integer
---@param content string
---@param colour Vector4
---@param lineHeight integer
---@param onSelect fun(data: any)? if set, adds a hover-highlight + click target
---@param onSelectData any passed to onSelect when clicked
---@return integer height
---@return number lastLineWidth
function TextLayout.drawWrapped(parent, cfg, x, y, availableW, content, colour, lineHeight, onSelect, onSelectData)
  local lines, leftover = TextLayout.measureWrapped(cfg.font, content, availableW)
  local height = lineHeight * lines

  local t = ui.Text.new(parent)
  t:SetConfig(cfg)
  t:SetPos(x, y)
  t.content = content
  t.maxLines = 0
  t.colour = colour
  t.hidden = false
  t.clickthrough = true
  t:SetSize(availableW, height)

  if onSelect then
    local bg = ui.Rectangle.new(parent)
    bg:SetSize((lines > 1 and availableW or leftover) + 2, height + 2)
    bg:SetPos(x - 1, y - 1)
    bg.colour = Vector4.new(1, 1, 1, 0.2)
    bg.hidden = true
    bg.fill = true

    t:Subscribe(ui.Hook.ONCLICK, function() onSelect(onSelectData) end)
    t:Subscribe(ui.Hook.ONMOUSEOVER, function() bg.hidden = false end)
    t:Subscribe(ui.Hook.ONMOUSELEAVE, function() bg.hidden = true end)
    t:MoveToFront()
  end

  return height, leftover
end

return TextLayout
