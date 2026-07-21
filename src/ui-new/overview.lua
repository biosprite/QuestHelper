local Layout = require("src/ui-new/layout")
local Util = require("src/ui-new/util")

local LINE_H = Layout.txtHeight + 2
local BLANK_MARGIN_Y = 6
local HEADER_MARGIN_Y = 2
local PAD_X = 8
local HEADER_H = Layout.headerTxtHeight + PAD_X + HEADER_MARGIN_Y
local SECTION_ACCENT_W = 3
local SECTION_H = LINE_H + 3
local SKILL_MARGIN = 4
local SPRITE_SIZE = 20
local STEP_GAP = 8
local SWATCH = 6 -- the 'dot' for reqs
local X_SWATCH = 2
local X_HEADER = 0
local X_BULLET = X_SWATCH + SWATCH + 6
local X_SECTX = 12
local X_STEP = 8 -- the (possible) curr step marker
local X_STEPTX = X_STEP + 10 -- the step text
local X_SUB = 12 -- e.g. 'Items Required' under section

---@enum Col
local Col = {
  title = Vector4.new(1.0, 0.85, 0.30, 1.0),
  header = Vector4.new(1.0, 0.62, 0.22, 1.0),
  subhead = Vector4.new(0.60, 0.64, 0.72, 1.0),
  divider = Vector4.new(0.36, 0.40, 0.48, 0.4),
  met = Vector4.new(0.42, 0.85, 0.42, 1.0),
  unmet = Vector4.new(0.95, 0.42, 0.42, 1.0),
  unknown = Vector4.new(0.72, 0.74, 0.78, 1.0),
  reward = Vector4.new(0.86, 0.80, 0.52, 1.0),
  step = Vector4.new(0.86, 0.88, 0.92, 1.0),
  stepDone = Vector4.new(0.50, 0.52, 0.50, 1.0),
  stepCur = Vector4.new(1.0, 0.90, 0.50, 1.0),
  stepCurBg = Vector4.new(0.37, 0.31, 0.15, 0.55),
  skillBg = Vector4.new(1, 1, 1, 0.2),
  curMarker = Vector4.new(1.0, 0.82, 0.34, 1.0),
  track = Vector4.new(0.16, 0.18, 0.24, 0.55),
  thumb = Vector4.new(0.62, 0.52, 0.3, 0.95),

  secBg = Vector4.new(0.14, 0.17, 0.26, 0.92),
  secAc = Vector4.new(0.80, 0.64, 0.30, 0.90),
  secTx = Vector4.new(0.98, 0.72, 0.35, 1.0),
  curBg = Vector4.new(0.30, 0.25, 0.10, 0.95),
  curAc = Vector4.new(1.0, 0.82, 0.34, 1.00),
  curTx = Vector4.new(1.0, 0.86, 0.42, 1.0),
  dnBg = Vector4.new(0.13, 0.14, 0.17, 0.85),
  dnAc = Vector4.new(0.45, 0.41, 0.32, 0.80),
  dnTx = Vector4.new(0.56, 0.51, 0.44, 1.0),
}

local function metColour(met)
  if met == true then return Col.met end
  if met == false then return Col.unmet end
  return Col.unknown
end

---@enum Kind
local Kind = {
  TITLE = "title",
  STEP = "step",
  HEADER = "header",
  REQUIREMENT = "item",
  SKILL = "skill",
  BLANK = "blank",
  COMBAT = "combat",

  SECTION = "section",
  SECTION_CUR = "section_cur",
  SECTION_DONE = "section_done",
  SUBHEAD = "subhead",
  REWARD = "reward",
  DONE = "done",
  CURRENT = "current",
  TODO = "todo",
}

---@class OverviewLine
---@field kind Kind
---@field text string
---@field met boolean? # true/false if a requirement's met-state is known, nil if unknown/not applicable
---@field icon integer?
---@field onSelect fun(data: any)?

---@param req Requirement
local function metState(req)
  if not req.indeterminate or req:indeterminate() then return nil end
  return req:check()
end

---TODO: Not everything is a req
---@param req Requirement
---@return boolean
local function isVisible(req)
  if not req.shouldDisplay then return true end
  return req:shouldDisplay()
end

---@param reqs (Requirement|Requirement[])[]
---@param dim boolean? # if true, never resolve met-state (compact "recommended" rows)
---@return ReqRow[]
local function reqRows(reqs, dim)
  local rows = {}

  ---@param req Requirement
  local function consider(req)
    if not isVisible(req) then return end

    local met = dim and nil or metState(req)

    local skillIcon = Util.skillToSpriteId(req.skillType)
    rows[#rows + 1] = { text = req:getDisplayText(), met = met, icon = skillIcon }
  end

  for _, r in ipairs(reqs or {}) do
    consider(r --[[@as Requirement]])
  end
  return rows
end

---@class OverviewUI
---@field root ui.GroupBox
---@field title ui.Layer
---@field content ui.Layer
---@field helper Helper
---@field scrollbar ui.Rectangle?
---@field selectHelper fun(name: string)
---
---@field private _contentOffset integer?
---@field private _lines OverviewLine[]
---@field private _showMeta boolean
local OverviewUI = {}

---@param root ui.GroupBox
---@param helper Helper
---@param unloadHelper fun()
---@param selectHelper fun(name: string)
function OverviewUI:init(root, helper, unloadHelper, selectHelper)
  self.root = root
  self.helper = helper
  self.unloadHelper = unloadHelper
  self.selectHelper = selectHelper

  self._showMeta = self.helper:isComplete() or not self.helper:isStarted()
  self._lines = {}
  self._contentOffset = 0

  local title = ui.Layer.new(root)
  title:SetSize(0, HEADER_H, 1)
  self.title = title
  self:buildTitle()

  local content = ui.Layer.new(root)
  content:SetSize(-PAD_X * 2, 0, 1, 1)
  content:SetPos(PAD_X, HEADER_H)
  content.clickthrough = true
  self.content = content

  self.content:Subscribe(ui.Hook.ONSCROLLWHEEL, function(_, delta) self:wheel(delta) end)

  self:refresh()
end

function OverviewUI:buildTitle()
  local bg = ui.Rectangle.new(self.title)
  bg:SetSize(0, 0, 1, 1)
  bg.fill = true
  bg.rgba = 0x0B1A21FF

  local back = ui.Sprite.new(self.title)
  back:SetSize(SPRITE_SIZE, SPRITE_SIZE)
  back:SetPos(0, -SPRITE_SIZE / 2, 0, 0.5)
  back.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_4
  back.clickthrough = false
  back:Subscribe(ui.Hook.ONCLICK, function() self.unloadHelper() end)
  back:Subscribe(ui.Hook.ONMOUSEOVER, function() back.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_3 end)
  back:Subscribe(ui.Hook.ONMOUSELEAVE, function() back.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_4 end)

  local meta = ui.Sprite.new(self.title)
  meta:SetSize(SPRITE_SIZE, SPRITE_SIZE)
  meta:SetPos(-SPRITE_SIZE, -SPRITE_SIZE / 2, 1, 0.5)
  meta.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_4
  meta.rotationRadians = self._showMeta and 3 * math.pi / 2 or math.pi / 2
  meta.clickthrough = false
  meta:Subscribe(ui.Hook.ONCLICK, function()
    self._showMeta = not self._showMeta
    meta.rotationRadians = self._showMeta and 3 * math.pi / 2 or math.pi / 2
    self:refresh()
  end)
  meta:Subscribe(ui.Hook.ONMOUSEOVER, function() meta.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_3 end)
  meta:Subscribe(ui.Hook.ONMOUSELEAVE, function() meta.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_4 end)

  local title = ui.Text.new(self.title)
  title:SetConfig(Layout.headerTxtCfg)
  title:SetSize(0, Layout.headerTxtHeight, 1)
  title:SetPos(0, -Layout.headerTxtHeight / 2, 0, 0.5)
  title.alignHorizontal = ui.AlignMode.CENTRE
  title.content = self.helper.name:upper():gsub("%s*%(MINIQUEST%)%s*", "")

  local line = ui.Line.new(self.title)
  line:SetSize(0, 0, 1)
  line:SetPos(0, -1, 0, 1)
  line.width = 1
  line.colour = Layout.goldAccent
end

--TODO: probably we can improve performance dramatically by not refreshing everything, just editing what's changed
--unsure on complexity with our current lines approach
function OverviewUI:refresh()
  --not initted
  if not self.content then return end

  self.content:DeleteAll()
  if self.track then self.track:Destroy() end
  if self.thumb then self.thumb:Destroy() end

  local track = ui.Rectangle.new(self.root)
  track:SetSize(6, -HEADER_H, 0, 1)
  track:SetPos(-6, HEADER_H, 1)
  track.fill = true
  track.colour = Col.track
  self.track = track

  local thumb = ui.Rectangle.new(self.root)
  thumb:SetSize(6, 20)
  thumb:SetPos(-6, HEADER_H, 1)
  thumb.fill = true
  thumb.colour = Col.thumb
  self.thumb = thumb

  if self._showMeta then self:addMeta() end
  if self.helper:isComplete() then
    self:addMetaSection(Kind.TITLE, "Quest Complete!", true, {})
  else
    self:addSections()
  end

  self:buildLines()
  self.title:MoveToFront()

  self:updateThumb()
end

function OverviewUI:addMeta()
  self:addMetaSection(Kind.REQUIREMENT, "General Requirements", false, self.helper:getGeneralRequirements())
  self:addMetaSection(Kind.REQUIREMENT, "Quest Requirements", false, self.helper:getQuestRequirements(), self.selectHelper)
  self:addMetaSection(Kind.SKILL, "Skill Requirements", false, self.helper:getSkillRequirements())
  self:addMetaSection(Kind.REQUIREMENT, "Required Items", false, self.helper:getRequiredItems())
  self:addMetaSection(Kind.REQUIREMENT, "Recommended", false, self.helper:getRecommendedItems())
  self:addMetaSection(Kind.COMBAT, "Enemies to defeat", false, self.helper:getCombatRequirements())
  --TODO: do we want to show rewards? It's quite a lot always. Perhaps toggleable
  self:addMetaSection(Kind.REWARD, "Rewards", false, self.helper:getRewards())
end

---@param kind Kind
---@param header string
---@param ignoreReqs boolean
---@param reqs (Requirement|Requirement[])[]
---@param onSelect fun(r: Requirement)?
function OverviewUI:addMetaSection(kind, header, ignoreReqs, reqs, onSelect)
  local rows = reqRows(reqs)
  if not ignoreReqs and #rows == 0 then return end

  self._lines[#self._lines + 1] = { kind = Kind.BLANK, text = "" }
  self._lines[#self._lines + 1] = { kind = Kind.HEADER, text = header }

  for _, r in ipairs(rows) do
    self._lines[#self._lines + 1] = { kind = kind, text = r.text, met = r.met, icon = r.icon, onSelect = onSelect }
  end
end

---@param step Step?
---@param leaf Step?
---@return boolean
local function stepIsCurrent(step, leaf)
  if not step or not leaf then return false end
  if step == leaf then return true end

  return (step:getActiveStep()) == leaf
end

function OverviewUI:addSections()
  local sections = self.helper:getSections()
  local leaf = self.helper:getCurrentLeaf()
  if #sections == 0 then return end

  -- we don't want to write all section reqs again when there's only one section
  local multi = #sections > 1

  local stepNb, curIdx, curSection = 0, nil, nil
  for si, s in ipairs(sections) do
    for _, st in pairs(s.steps) do
      stepNb = stepNb + 1
      if stepIsCurrent(st, leaf) then
        curIdx = stepNb
        curSection = si
        goto currFound
      end
    end
  end
  ::currFound::

  local stepIdx = 0
  for si, s in ipairs(sections) do
    local kind = Kind.SECTION
    if curSection and si < curSection then
      kind = Kind.SECTION_DONE
    elseif curSection and si == curSection then
      kind = Kind.SECTION_CUR
    end
    stepIdx = self:addSection(kind, s, stepIdx, curIdx, multi)
  end
end

---Cause atm step texts are tables? TBD
---@param step Step
---@return string
local function stepText(step)
  for _, line in ipairs(step:getText()) do
    if line ~= "" then return line end
  end
  return ""
end

---@param kind Kind
---@param section Section
---@param stepIdx integer
---@param curIdx integer?
---@param multi boolean
---@return integer stepIdx
function OverviewUI:addSection(kind, section, stepIdx, curIdx, multi)
  self._lines[#self._lines + 1] = { kind = Kind.BLANK, text = "" }
  self._lines[#self._lines + 1] = { kind = kind, text = section.header }

  -- add section reqs
  if multi then
    local needed = reqRows(section.requirements)
    if #needed > 0 then
      self._lines[#self._lines + 1] = { kind = Kind.SUBHEAD, text = "Items needed:" }
      for _, r in ipairs(needed) do
        self._lines[#self._lines + 1] = { kind = Kind.REQUIREMENT, text = r.text, met = r.met }
      end
    end

    local recommended = reqRows(section.recommended)
    if #recommended > 0 then
      self._lines[#self._lines + 1] = { kind = Kind.SUBHEAD, text = "Recommended:" }
      for _, r in ipairs(recommended) do
        self._lines[#self._lines + 1] = { kind = Kind.REQUIREMENT, text = r.text, met = r.met }
      end
    end
  end

  self._lines[#self._lines + 1] = { kind = Kind.BLANK, text = "" }
  for _, st in ipairs(section.steps) do
    stepIdx = stepIdx + 1
    local txt = stepText(st)
    if txt ~= "" then
      local stepKind = Kind.TODO
      if curIdx and stepIdx < curIdx then
        stepKind = Kind.DONE
      elseif stepIdx == curIdx then
        stepKind = Kind.CURRENT
      end
      self._lines[#self._lines + 1] = { kind = stepKind, text = txt }
    end
  end

  return stepIdx
end

---Simulates word-wrapped text layout to determine line count and the width of the final line
---@param font id
---@param text string
---@param availableW integer
---@return integer lines
---@return number leftover Width of the last line in pixels
local function measureWrappedText(font, text, availableW)
  local lines = 1
  local leftover = utils.CalcTextWidth(font, text)
  local remaining = text

  while leftover > availableW do
    local last_split = nil
    for pos in remaining:gmatch("()%s") do
      if utils.CalcTextWidth(font, remaining:sub(1, pos - 1)) <= availableW then last_split = pos end
    end

    if not last_split then
      -- no whitespace to split on, let it overflow
      break
    end

    remaining = remaining:sub(last_split + 1)
    leftover = utils.CalcTextWidth(font, remaining)
    lines = lines + 1
  end

  return lines, leftover
end

function OverviewUI:buildLines()
  local skillRowX = 0
  local y = PAD_X
  local innerW = self.content.width

  for _, line in ipairs(self._lines) do
    local k, t = line.kind, line.text
    -- put skill rows on one line as much as possible
    -- this checks if the last drawn was skill and this one not anymore
    -- means we got to put the y one layer higher
    if skillRowX ~= 0 and k ~= Kind.SKILL then
      y = y + SPRITE_SIZE + 2
      skillRowX = 0
    end

    if k == Kind.BLANK then
      y = y + BLANK_MARGIN_Y
    elseif k == Kind.TITLE then
      _, y = self:buildLine("text", 0, y, t:upper(), Col.title)
      _, y = self:buildLine("line", 0, y, { w = innerW, h = HEADER_MARGIN_Y }, Col.divider)
    elseif k == Kind.HEADER then
      y = y + HEADER_MARGIN_Y
      _, y = self:buildLine("text", X_HEADER, y, t:upper(), Col.header)
      y = y + HEADER_MARGIN_Y
    elseif k == Kind.SECTION or k == Kind.SECTION_CUR or k == Kind.SECTION_DONE then
      local bg, ac, tx = Col.secBg, Col.secAc, Col.secTx
      if k == Kind.SECTION_CUR then
        bg, ac, tx = Col.curBg, Col.curAc, Col.curTx
      elseif k == Kind.SECTION_DONE then
        bg, ac, tx = Col.dnBg, Col.dnAc, Col.dnTx
      end
      self:buildLine("rect", 0, y, { w = innerW, h = SECTION_H }, bg)
      self:buildLine("rect", 0, y, { w = SECTION_ACCENT_W, h = SECTION_H }, ac)
      self:buildLine("text", X_SECTX, y + 3, t:upper(), tx)
      y = y + SECTION_H
    elseif k == Kind.SUBHEAD then
      _, y = self:buildLine("text", X_SUB, y, t, Col.subhead)
    elseif k == Kind.REQUIREMENT then
      local col = metColour(line.met)
      self:buildLine("rect", X_SWATCH, y + LINE_H / 2 - SWATCH / 2, { w = SWATCH, h = SWATCH }, col)
      _, y = self:buildLine("text", X_BULLET, y, t, col, line.onSelect)
    elseif k == Kind.REWARD then
      self:buildLine("rect", X_SWATCH, y + 7, { w = 4, h = 4 }, Col.reward)
      _, y = self:buildLine("text", X_BULLET, y, t, Col.reward)
    elseif k == Kind.CURRENT then
      local prev = y
      self:buildLine("text", X_STEP, y, ">", Col.curMarker)
      _, y = self:buildLine("text", X_STEPTX, y, t, Col.stepCur)
      self:buildLine("rect", X_STEP, prev, { h = y - prev, w = innerW }, Col.curBg)
      y = prev -- hacky way of getting this right, adding and then revoving again. TODO: improve
      self._lines[#self._lines - 1] = nil
      _, y = self:buildLine("text", X_STEPTX, y, t, Col.stepCur)
      y = y + STEP_GAP
    elseif k == Kind.COMBAT then
      self:buildLine("rect", X_SWATCH, y + LINE_H / 2 - SWATCH / 2, { w = SWATCH, h = SWATCH }, Col.unknown)
      _, y = self:buildLine("text", X_BULLET, y, t, Col.unknown)
    elseif k == Kind.SKILL then
      local w = utils.CalcTextWidth(Layout.txtCfg.font, t)
      w = w + SPRITE_SIZE + 2 + PAD_X

      if skillRowX + w > innerW then
        skillRowX = 0
        y = y + SPRITE_SIZE
      end

      skillRowX = self:buildLine("icon", skillRowX, y, { icon = line.icon }, Vector4.new(0))
      local col = metColour(line.met)
      skillRowX = self:buildLine("text", skillRowX + 2, y, t, col)
      skillRowX = skillRowX + SKILL_MARGIN
    elseif k == Kind.DONE then
      _, y = self:buildLine("text", X_STEPTX, y, t, Col.stepDone)
      y = y + STEP_GAP
    else
      _, y = self:buildLine("text", X_STEPTX, y, t, Col.step)
      y = y + STEP_GAP / 2
      _, y = self:buildLine("line", X_STEPTX, y, { h = 1, w = innerW - X_STEPTX }, Col.divider)
      y = y + STEP_GAP / 2
    end
  end

  self.content:SetHeight(y)
  self.content:SetScrollSize(innerW, y)
  self._lines = {}
end

---@param type "text" | "rect" | "icon" | "line"
---@param x integer
---@param y integer
---@param data any
---@param colour Vector4
---@param onSelect fun(data: any)?
---@return integer x
---@return integer y
function OverviewUI:buildLine(type, x, y, data, colour, onSelect)
  if type == "text" then
    local availableW = self.content.width - x
    local lines, leftover = measureWrappedText(Layout.txtCfg.font, data, availableW)
    local lineH = LINE_H * lines

    local t = ui.Text.new(self.content)
    t:SetConfig(Layout.txtCfg)
    t:SetPos(x, y)
    t.content = data
    t.maxLines = 0
    t.colour = colour
    t.clickthrough = true
    t:SetSize(availableW, lineH)
    if onSelect then
      local bg = ui.Rectangle.new(self.content)
      bg:SetSize((lines > 1 and availableW or leftover) + 2, lineH + 2)
      bg:SetPos(x - 1, y - 1)
      bg.colour = Vector4.new(1, 1, 1, 0.2)
      bg.hidden = true
      bg.fill = true

      t:Subscribe(ui.Hook.ONCLICK, function()
        log("hey")
        onSelect(data)
      end)
      t:Subscribe(ui.Hook.ONMOUSEOVER, function() bg.hidden = false end)
      t:Subscribe(ui.Hook.ONMOUSELEAVE, function() bg.hidden = true end)
      t:MoveToFront()
    end

    return x + leftover, y + lineH
  end

  if type == "rect" then
    local r = ui.Rectangle.new(self.content)
    r:SetSize(data.w, data.h)
    r:SetPos(x, y)
    r.fill = true
    r.colour = colour
    return x + data.w, y + data.h
  end

  if type == "line" then
    local l = ui.Line.new(self.content)
    l:SetSize(data.w, 0)
    l:SetPos(x, y)
    l.width = data.h
    l.colour = colour
    return x + data.w, y + data.h
  end

  if type == "icon" then
    local i = ui.Sprite.new(self.content)
    i:SetSize(SPRITE_SIZE, SPRITE_SIZE)
    i:SetPos(x, y)
    i.spriteID = data.icon

    return x + SPRITE_SIZE, y + SPRITE_SIZE
  end

  log("[overview-ui] invalid line type: " .. type)
  return x, y
end

function OverviewUI:wheel(delta)
  delta = delta * 40
  local newOffset = self._contentOffset + delta
  local maxOff = math.max(0, self.content.height - self.root.height)
  if newOffset > maxOff then
    newOffset = maxOff
  elseif newOffset < 0 then
    newOffset = 0
  end
  self._contentOffset = newOffset
  --TODO: why does the scrollpos not work?
  --self.content:SetScrollPos(0, newOffset)
  self.content:SetY(-newOffset + HEADER_H)

  self:updateThumb()
end

function OverviewUI:updateThumb()
  local vh, ch = self.root.height, self.content.height
  local scrollable = ch > vh + 1 and vh > 0
  self.track.hidden = not scrollable
  self.thumb.hidden = not scrollable
  if not scrollable then return end

  local thumbH = math.floor(vh * self.track.height / ch)
  if thumbH > vh then thumbH = vh end

  local maxOff = ch - vh
  local travel = self.track.height - thumbH
  local ty = HEADER_H + (travel > 0 and math.floor((self._contentOffset / maxOff) * travel) or 0)
  self.thumb:SetHeight(thumbH)
  self.thumb:SetY(ty)
end

return OverviewUI
