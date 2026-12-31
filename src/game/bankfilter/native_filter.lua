local Geometry = require("src/game/questsearch/geometry")
local Scroll = require("src/game/bankfilter/scroll")
local Settings = require("src/core/settings")
local TextLayout = require("src/ui/text_layout")

---@class NativeFilter
---@field container ui.ComponentCollection
---@field scroll ui.ComponentCollection
---@field decorations ui.Component[]
---@field onEditGear (fun(descriptor: table))?
local NativeFilter = {}
NativeFilter.__index = NativeFilter
local CELL_WIDTH, CELL_HEIGHT, ICON_INSET = 48, 58, 4

---Compact floored count for narrow item badges; exact totals stay in the tooltip.
---@param count number
---@return string
local function formatBadgeCount(count)
  if count >= 1000000000 then
    local tenths = math.floor(count / 100000000)
    return tenths % 10 == 0 and (tenths // 10) .. "b" or (tenths / 10) .. "b"
  end
  if count >= 10000000 then return math.floor(count / 1000000) .. "m" end
  if count >= 1000000 then
    local tenths = math.floor(count / 100000)
    return tenths % 10 == 0 and (tenths // 10) .. "m" or (tenths / 10) .. "m"
  end
  if count >= 10000 then return math.floor(count / 1000) .. "k" end
  if count >= 1000 then
    local tenths = math.floor(count / 100)
    return tenths % 10 == 0 and (tenths // 10) .. "k" or (tenths / 10) .. "k"
  end
  return tostring(math.floor(count))
end

---@param groups table[]?
---@param title string?
---@param width number
---@return string?
local function layoutSignature(groups, title, width)
  if not groups then return nil end
  local parts = { title or "", tostring(width) }
  for _, section in ipairs(groups) do
    parts[#parts + 1] = section.title
    for _, row in ipairs(section.rows) do
      parts[#parts + 1] = (row.key or "") .. ":" .. (row.title or "")
      for _, item in ipairs(row.items) do
        parts[#parts + 1] = item.key .. ":" .. tostring(item.trackable)
      end
    end
  end
  return table.concat(parts, "\n")
end

---@param component ui.Component
---@return string
local function key(component) return component.categoryID .. ":" .. component.dynamicID end

---@param container ui.ComponentCollection
---@return table<string, ui.Component>
local function children(container)
  local result = {}
  container:IterateDynamicComponents(function(component)
    result[key(component)] = component
    return false
  end)
  return result
end

---@param values number[]
---@param minimum number
---@return number
local function spacing(values, minimum)
  table.sort(values)
  local result
  for index = 2, #values do
    local delta = values[index] - values[index - 1]
    if delta >= minimum and (result == nil or delta < result) then result = delta end
  end
  return result or minimum
end

---@param container ui.ComponentCollection
---@param scroll ui.ComponentCollection
---@param decorations ui.Component[]
---@return NativeFilter
function NativeFilter.new(container, scroll, decorations)
  return setmetatable({ container = container, scroll = scroll, decorations = decorations, records = {} }, NativeFilter)
end

---@param wanted table<integer, boolean>
---@param owned table<integer, number>
---@param groups table[]?
---@param title string?
---@return boolean
---@return string
function NativeFilter:Apply(wanted, owned, groups, title)
  local refreshing = self.active == true
  local entries, found, stockByID, xs, ys = {}, {}, {}, {}, {}
  local width, height, firstX, firstY = 0, 0, nil, nil
  local current = children(self.container)
  for childKey, component in pairs(current) do
    local previous = self.records[childKey]
    if previous and previous.component ~= component then previous = nil end
    local hidden = component.hidden
    if previous and hidden == previous.appliedHidden then component.hidden = previous.hidden end
    local visible, nativeHidden = component.visible, component.hidden
    component.hidden = hidden
    if component.type == ui.ComponentType.SPRITE and component.associatedObjectID >= 0 and visible then
      local unchanged = previous and Geometry.SameProperties(component.position, previous.appliedPosition, Geometry.POSITION_PROPERTIES)
      local x, y = unchanged and previous.x or component.x, unchanged and previous.y or component.y
      if component.width <= 0 or component.height <= 0 or x < 0 or y < 0 then
        return false, "Bank slots are not ready. Try again after the bank finishes loading."
      end
      local quantityMode = component.associatedObjectQuantityMode
      if previous and previous.appliedQuantityMode ~= nil and quantityMode == previous.appliedQuantityMode then
        quantityMode = previous.quantityMode
      end
      entries[#entries + 1] = {
        key = childKey,
        component = component,
        objectID = component.associatedObjectID,
        categoryID = component.categoryID,
        dynamicID = component.dynamicID,
        quantity = component.associatedObjectQuantity,
        quantityMode = quantityMode,
        position = Geometry.CopyPosition(unchanged and previous.position or component.position),
        hidden = nativeHidden,
        x = x,
        y = y,
      }
      found[component.associatedObjectID] = true
      stockByID[component.associatedObjectID] = math.max(stockByID[component.associatedObjectID] or 0, component.associatedObjectQuantity)
      xs[#xs + 1], ys[#ys + 1] = x, y
      width, height = math.max(width, component.width), math.max(height, component.height)
      firstX, firstY = math.min(firstX or x, x), math.min(firstY or y, y)
    end
  end
  if #entries == 0 and not groups then return false, "No bank item slots found. Open All items and clear bank search." end
  for objectID in pairs(wanted) do
    stockByID[objectID] = math.max(stockByID[objectID] or 0, owned[objectID] or 0)
    if not groups and (owned[objectID] or 0) > 0 and not found[objectID] then
      return false, "Quest items are hidden by the bank. Open All items and clear bank search."
    end
  end
  table.sort(entries, function(a, b) return a.y == b.y and a.x < b.x or a.y < b.y end)
  -- Index stocked bank slots by objectID in visual order so item matching avoids scanning every slot per item.
  local entriesByObjectID = {}
  for order, record in ipairs(entries) do
    record.order = order
    if record.quantity > 0 then
      local list = entriesByObjectID[record.objectID]
      if not list then
        list = {}
        entriesByObjectID[record.objectID] = list
      end
      list[#list + 1] = record
    end
  end
  firstX, firstY = firstX or 0, firstY or 0
  width, height = math.max(width, 36), math.max(height, 32)
  local dx, dy = spacing(xs, width), spacing(ys, height)
  if groups then
    dx, dy = math.max(dx, 40), math.max(dy, 40)
  end
  local columns = math.max(1, math.floor((self.container.width - firstX - math.max(width, groups and 40 or 0)) / dx) + 1)
  local scrollX, scrollY = self.scroll.scrollX, self.scroll.scrollY
  if not refreshing or self.scroll.scrollWidth ~= self.originalScroll.width or self.scroll.scrollHeight ~= self.appliedScrollHeight then
    self.originalScroll = {
      width = self.scroll.scrollWidth,
      height = self.scroll.scrollHeight,
      x = scrollX,
      y = scrollY,
    }
  end
  if groups and self.container ~= self.scroll then
    if not self.originalSize or not Geometry.SameProperties(self.container.size, self.appliedSize, Geometry.SIZE_PROPERTIES) then
      self.originalSize = Geometry.CopySize(self.container.size)
      self.originalContainerHeight = self.container.height
    end
    if
      not self.originalPosition
      or not Geometry.SameProperties(self.container.position, self.appliedContainerPosition, Geometry.POSITION_PROPERTIES)
    then
      self.originalPosition = Geometry.CopyPosition(self.container.position)
      self.originalX, self.originalY = self.container.x, self.container.y
    end
  end
  if groups and not self.scrollbar then self.scrollbar = Scroll.new(self.scroll) end
  if self.scrollbar then self.scrollbar:Bind(self.container) end
  local signature = layoutSignature(groups, title, self.container.width)
  if not signature or self.layoutSignature ~= signature then self:_clearView() end
  self.layoutSignature, self.textIndex = signature, 0
  for childKey, record in pairs(self.records) do
    if current[childKey] == record.component then self:_restoreSlot(record) end
  end
  self.records, self.recordCategories, self.recordCount = {}, {}, #entries
  self.containerWidth, self.containerHeight = self.container.width, self.container.height
  self.active, self.count = true, 0
  for _, record in ipairs(entries) do
    self.records[record.key] = record
    local component = record.component
    local category = self.recordCategories[component.categoryID] or {}
    self.recordCategories[component.categoryID] = category
    category[component.dynamicID] = record
    record.appliedHidden = groups ~= nil or not wanted[record.objectID]
    component.hidden = record.appliedHidden
    if not record.appliedHidden and not groups then
      component:SetPos(firstX + (self.count % columns) * dx, firstY + math.floor(self.count / columns) * dy)
      record.moved = true
      record.appliedPosition = Geometry.CopyPosition(component.position)
      self.count = self.count + 1
    else
      record.appliedPosition = record.position
    end
  end
  local contentHeight = firstY + math.ceil(self.count / columns) * dy
  self.missingCount, self.cells, self.unavailableCount = 0, {}, 0
  if groups then
    local x, y, textWidth = 4, 4, math.max(40, self.container.width - 12)
    columns = math.max(1, math.floor(textWidth / CELL_WIDTH))
    y = y + self:_text(title, x, y, textWidth, true) + 6
    local placed = {}
    self.slotChoices = self.slotChoices or {}
    for _, section in ipairs(groups) do
      if #section.rows > 0 then
        y = y + self:_heading(section.title, x, y, textWidth) + 3
        for rowIndex, row in ipairs(section.rows) do
          local count = 0
          if row.title and (#row.items > 0 or row.edit) then
            if row.edit then
              y = y + self:_editableHeading(row, x, y, textWidth) + 3
            else
              y = y + self:_text(row.title, x, y, textWidth, false) + 2
            end
          end
          for itemIndex, item in ipairs(row.items) do
            local chosen, representative, stock, stockedID = nil, nil, 0, nil
            for objectID in pairs(item.wanted) do
              local quantity = stockByID[objectID] or 0
              stock = stock + quantity
              if quantity > 0 and (not stockedID or objectID == self.slotChoices[item.key]) then stockedID = objectID end
            end
            local preferredID = self.slotChoices[item.key]
            if preferredID and item.wanted[preferredID] then
              local list = entriesByObjectID[preferredID]
              if list then
                representative = list[#list]
                for i = #list, 1, -1 do
                  if not placed[list[i].key] then
                    chosen = list[i]
                    break
                  end
                end
              end
            end
            if not representative or not chosen then
              local repOrder, chosenOrder = math.huge, math.huge
              for objectID in pairs(item.wanted) do
                local list = entriesByObjectID[objectID]
                if list then
                  if not representative and list[1].order < repOrder then repOrder = list[1].order end
                  if not chosen then
                    for _, record in ipairs(list) do
                      if not placed[record.key] then
                        if record.order < chosenOrder then chosenOrder = record.order end
                        break
                      end
                    end
                  end
                end
              end
              if not representative and repOrder < math.huge then representative = entries[repOrder] end
              if not chosen and chosenOrder < math.huge then chosen = entries[chosenOrder] end
            end
            local cellX, cellY = x + (count % columns) * CELL_WIDTH, y + math.floor(count / columns) * CELL_HEIGHT
            if chosen then
              chosen.component.hidden, chosen.appliedHidden = false, false
              chosen.appliedQuantityMode = ui.ObjectQuantityDisplayMode.NEVER
              chosen.component.associatedObjectQuantityMode = chosen.appliedQuantityMode
              chosen.component:SetPos(cellX + ICON_INSET + (40 - chosen.component.width) / 2, cellY + (40 - chosen.component.height) / 2)
              chosen.moved = true
              chosen.appliedPosition = Geometry.CopyPosition(chosen.component.position)
              placed[chosen.key], self.slotChoices[item.key] = true, chosen.objectID
              self.count = self.count + 1
            elseif stock == 0 and item.trackable and not item.met then
              self.missingCount = self.missingCount + 1
            end
            local unavailable = stock > 0 and representative == nil
            if unavailable then self.unavailableCount = self.unavailableCount + 1 end
            local objectID = chosen and chosen.objectID or (representative and representative.objectID or stockedID or item.objectID)
            local cell = {
              key = item.key,
              name = item.name,
              x = cellX,
              y = cellY,
              carried = item.carried,
              stock = stock,
              quantity = item.quantity,
              met = item.met,
              recommended = item.recommended,
              objectID = objectID,
              native = chosen ~= nil,
              trackable = item.trackable,
              unavailable = unavailable,
              bankReady = item.bankReady == true,
              toolbelt = item.toolbelt == true,
              edit = item.edit,
            }
            self.cells[#self.cells + 1] = cell
            local view = self:_cell(item, cellX, cellY, chosen, stock, objectID, unavailable)
            local record = chosen or representative
            if record then
              view.key, view.cell = section.title .. ":" .. rowIndex .. ":" .. itemIndex .. ":" .. item.key, cell
              record.views = record.views or {}
              record.views[#record.views + 1] = view
              if chosen then record.activeView = view end
            end
            count = count + 1
          end
          y = y + math.ceil(count / columns) * CELL_HEIGHT
          if row.edit then y = y + 4 end
        end
        y = y + 6
      end
    end
    contentHeight = y + 4
    self:_bindCopies()
    if self.container ~= self.scroll then
      -- Avoid replacing native relative sizing (e.g. heightParentPc=1) unless the container actually needs to move or grow.
      local targetHeight = math.max(self.originalContainerHeight, contentHeight)
      if self.container.x ~= self.originalX or self.container.y ~= self.originalY then
        self.container:SetPos(self.originalX, self.originalY)
      end
      if self.container.height ~= targetHeight then self.container:SetHeight(targetHeight) end
      self.appliedSize = Geometry.CopySize(self.container.size)
      self.appliedContainerPosition = Geometry.CopyPosition(self.container.position)
      self.containerHeight = self.container.height
    end
  end
  self.visibleRecords = {}
  for _, record in ipairs(entries) do
    if not record.appliedHidden then
      -- Only visible slots can receive scroll-wheel events; avoid binding hundreds of hidden slots.
      if self.scrollbar then
        self.scrollbar:Bind(record.component)
        record.scrollBound = true
      end
      -- The client can report dynamicID as categoryID; verify the lookup against enumeration.
      if self.container:GetChild(0, record.dynamicID) == record.component then
        record.lookupCategory = 0
      elseif self.container:GetChild(record.categoryID, record.dynamicID) == record.component then
        record.lookupCategory = record.categoryID
      end
      self.visibleRecords[#self.visibleRecords + 1] = record
    end
  end
  -- Key by interfaceID:staticID (not userdata identity) so fresh GetComponent() wrappers preserve original hidden state across refreshes.
  local oldDecorations = {}
  for _, record in ipairs(self.decorationStates or {}) do
    oldDecorations[record.interfaceID .. ":" .. record.staticID] = record
  end
  self.decorationStates = {}
  for _, component in ipairs(self.decorations) do
    local decKey = component.interfaceID .. ":" .. component.staticID
    local existing = oldDecorations[decKey]
    if existing then
      existing.component = component
      self.decorationStates[#self.decorationStates + 1] = existing
    else
      self.decorationStates[#self.decorationStates + 1] = {
        component = component,
        hidden = component.hidden,
        interfaceID = component.interfaceID,
        staticID = component.staticID,
      }
    end
    component.hidden = true
  end
  self.appliedScrollHeight = math.max(self.scroll.height, contentHeight)
  self.scroll:SetScrollSize(self.originalScroll.width, self.appliedScrollHeight)
  self.scroll:SetScrollPos(
    refreshing and scrollX or 0,
    refreshing and math.min(scrollY, math.max(0, self.appliedScrollHeight - self.scroll.height)) or 0
  )
  if self.scrollbar then self.scrollbar:Update() end
  if self.unavailableCount > 0 then
    return true, "Some banked items are hidden by this tab or search. Open All items and clear search to withdraw them."
  end
  return true, groups and "" or formatStr("Showing {} bank item {}.", self.count, self.count == 1 and "slot" or "slots")
end

---@param view table
---@return nil
function NativeFilter:_placeholder(view)
  local slot = prettyui.ItemSlot.new(self.container, config.Obj.FromID(view.objectID), {
    x = view.x + ICON_INSET,
    y = view.y,
    clickthrough = false,
    quantityMode = ui.ObjectQuantityDisplayMode.NEVER,
    quantity = view.quantity,
    tooltip = { text = view.tooltip, maxWidth = 280 },
    _onScrollWheel = self.scrollbar and self.scrollbar.onWheel,
  })
  if slot.item then slot.item.alpha = view.alpha end
  view.placeholder = slot
  self.placeholders[#self.placeholders + 1] = slot
end

---@param record table
---@param view table
---@return nil
function NativeFilter:_placeCopy(record, view)
  local previous = record.activeView
  if previous and previous.placeholder then previous.placeholder.root.hidden = false end
  if previous then previous.cell.native = false end
  view.placeholder.root.hidden = true
  if view.placeholder.tooltip then view.placeholder.tooltip:Hide() end
  local component = record.component
  component:SetPos(view.x + ICON_INSET + (40 - component.width) / 2, view.y + (40 - component.height) / 2)
  component:MoveToFront()
  record.moved = true
  record.appliedPosition = Geometry.CopyPosition(component.position)
  record.activeView, view.cell.native = view, true
  self.selectedCopies[record.objectID] = view.key
end

---@param record table
---@param view table
---@return nil
function NativeFilter:_activateCopy(record, view)
  if
    not self.active
    or self.records[record.key] ~= record
    or record.activeView == view
    or MiniMenu.IsOpen()
    or record.component.isClicked
  then
    return
  end
  -- Use O(1) GetChild when lookupCategory was verified during Apply; fall back to enumeration otherwise.
  local component
  if record.lookupCategory ~= nil then
    component = self.container:GetChild(record.lookupCategory, record.dynamicID)
  else
    self.container:IterateDynamicComponents(function(child)
      if child == record.component then
        component = child
        return true
      end
      return false
    end)
  end
  if
    component ~= record.component
    or component.associatedObjectID ~= record.objectID
    or component.associatedObjectQuantity <= 0
    or not component.visibleGlobal
  then
    return
  end
  self:_placeCopy(record, view)
end

---@return nil
function NativeFilter:_bindCopies()
  self.selectedCopies = self.selectedCopies or {}
  for _, record in pairs(self.records) do
    if record.views and #record.views > 1 then
      local selected = record.activeView
      for _, view in ipairs(record.views) do
        if not view.placeholder then self:_placeholder(view) end
        local slot, component = view.placeholder, record.component
        slot:SetQuantity(record.quantity)
        slot.item:SetSize(component.width, component.height)
        slot.item:SetPos((40 - component.width) / 2, (40 - component.height) / 2)
        slot.item.outlineWidth, slot.item.shadowRGBA = component.outlineWidth, component.shadowRGBA
        view.placeholder.root.hidden = view == record.activeView
        view.placeholder.root:Subscribe(ui.Hook.ONMOUSEOVER, "questhelper-bank-copy", function() self:_activateCopy(record, view) end)
        view.placeholder.root:Subscribe(ui.Hook.ONMOUSEREPEAT, "questhelper-bank-copy", function() self:_activateCopy(record, view) end)
        if view.key == self.selectedCopies[record.objectID] then selected = view end
      end
      self:_placeCopy(record, selected)
    end
  end
end

---@return nil
function NativeFilter:_clearView()
  for _, button in ipairs(self.editButtons or {}) do
    button:Destroy()
  end
  for _, tooltip in ipairs(self.tooltips or {}) do
    tooltip:Destroy()
  end
  for _, slot in ipairs(self.placeholders or {}) do
    slot:Destroy()
  end
  for _, label in ipairs(self.labels or {}) do
    label:Destroy()
  end
  self.placeholders, self.labels, self.tooltips, self.editButtons = {}, {}, {}, {}
  self.cellViews, self.textViews, self.layoutSignature = {}, {}, nil
end

---@param record table
---@return nil
function NativeFilter:_restoreSlot(record)
  local component = record.component
  if record.scrollBound and self.scrollbar then
    self.scrollbar:Unbind(component)
    record.scrollBound = false
  end
  if component.hidden == record.appliedHidden then component.hidden = record.hidden end
  if record.appliedQuantityMode ~= nil and component.associatedObjectQuantityMode == record.appliedQuantityMode then
    component.associatedObjectQuantityMode = record.quantityMode
  end
  -- Skip position writes and UpdateLayout() for hidden bank slots that were never moved.
  if record.moved and Geometry.SameProperties(component.position, record.appliedPosition, Geometry.POSITION_PROPERTIES) then
    component.position = Geometry.CopyPosition(record.position)
    component:UpdateLayout()
  end
end

---@param item table
---@param x number
---@param y number
---@param native table?
---@param stock number
---@param objectID integer
---@param unavailable boolean?
---@return table
function NativeFilter:_cell(item, x, y, native, stock, objectID, unavailable)
  local quantity = item.quantity > 0 and tostring(item.quantity) or "?"
  local count = tostring(item.carried)
  local tooltip = item.name
  if item.trackable then
    tooltip = tooltip
      .. "<br>"
      .. (item.equippedOnly and "Equipped: " or "On you: ")
      .. count
      .. " / "
      .. quantity
      .. "<br>In bank: "
      .. stock
  end
  if item.toolbelt then tooltip = tooltip .. "<br>Available on your toolbelt" end
  if item.bankReady then tooltip = tooltip .. "<br>Ready to withdraw" end
  if item.edit then tooltip = tooltip .. "<br>Click to choose your " .. item.edit.title:lower() end
  if item.recommended then tooltip = tooltip .. "<br>Recommended" end
  if unavailable then tooltip = tooltip .. "<br>Open All items and clear bank search to withdraw." end
  if item.detail then tooltip = tooltip .. "<br>" .. item.detail end
  local index = #self.cells
  local view = self.cellViews[index]
  local created = view == nil
  if created then
    view = { x = x, y = y }
    self.cellViews[index] = view
  end
  local oldID, oldQuantity, oldTooltip = view.objectID, view.quantity, view.tooltip
  view.objectID, view.tooltip = objectID, tooltip
  view.quantity = math.max(1, stock > 0 and stock or item.quantity)
  view.alpha = (stock > 0 or item.met or not item.trackable) and 1 or 0.65
  if not view.placeholder then
    self:_placeholder(view)
  else
    local slot = view.placeholder
    if oldID ~= objectID then
      slot:SetObject(config.Obj.FromID(objectID), view.quantity)
    elseif oldQuantity ~= view.quantity then
      slot:SetQuantity(view.quantity)
    end
    if oldTooltip ~= tooltip or oldID ~= objectID then
      slot.tooltipValue.text = tooltip
      if slot.tooltip then slot.tooltip:SetText(tooltip) end
    end
    if slot.item then slot.item.alpha = view.alpha end
  end
  view.placeholder.root.hidden = native ~= nil
  if created and item.edit then
    view.placeholder.root:Subscribe(ui.Hook.ONCLICK, "questhelper-bank-setup", function()
      if self.onEditGear then self.onEditGear(item.edit) end
    end)
  end
  local colour = item.met and "bankMetColour" or item.bankReady and "bankReadyColour" or "bankUnmetColour"
  local outline = view.outline
  if not outline then
    outline = ui.Rectangle.new(self.container)
    outline:SetPos(x + ICON_INSET, y)
    outline:SetSize(40, 40)
    outline.fill, outline.outlineThickness, outline.clickthrough = false, 1, true
    view.outline = outline
    self.labels[#self.labels + 1] = outline
  end
  outline.colour = not item.trackable and Vector4.new(0.7, 0.58, 0.36, 1) or Settings.vector(colour)
  if not item.trackable then return view end
  local badge = view.badge
  if not badge then
    badge = ui.Text.new(self.container)
    badge:SetPos(x, y + 39)
    badge:SetSize(CELL_WIDTH, 18)
    badge:AlignTo(ui.AlignMode.CENTRE)
    badge.maxLines = 1
    if self.scrollbar then self.scrollbar:Bind(badge) end
    self.labels[#self.labels + 1] = badge
    view.badge = badge
    view.badgeTooltip = prettyui.Tooltip.attach(badge, self.container, { text = tooltip, maxWidth = 280 })
    self.tooltips[#self.tooltips + 1] = view.badgeTooltip
  elseif oldTooltip ~= tooltip then
    view.badgeTooltip:SetText(tooltip)
  end
  local badgeText = formatBadgeCount(stock) .. "/" .. (item.quantity > 0 and formatBadgeCount(item.quantity) or "?")
  badge.font, badge.content, badge.rgba = id.Font.MUSEO_SANS_11PT_REGULAR, badgeText, Settings.get(colour)
  return view
end

---@param title string
---@param x number
---@param y number
---@param width number
---@return number
function NativeFilter:_heading(title, x, y, width)
  local height, created = self:_text(title, x, y, width, true)
  if not created then return height end
  local start = utils.CalcTextWidth(id.Font.MUSEO_SANS_15PT_REGULAR, title) + 10
  if start < width - 12 then
    local line = ui.Rectangle.new(self.container)
    line:SetPos(x + start, y + 11)
    line:SetSize(width - start, 1)
    line.fill, line.clickthrough = true, true
    line.colour = Vector4.new(0.75, 0.65, 0.45, 0.25)
    self.labels[#self.labels + 1] = line
  end
  return height
end

---@param row table
---@param x number
---@param y number
---@param width number
---@return number
function NativeFilter:_editableHeading(row, x, y, width)
  local height, created = self:_text(row.title, x, y, width - 26, false)
  if not created then return math.max(height, 20) end
  local offset = math.min(width - 20, utils.CalcTextWidth(id.Font.MUSEO_SANS_15PT_REGULAR, row.title) + 8)
  local button = prettyui.SpriteButton.new(self.container, "SETTINGS", function()
    if self.onEditGear then self.onEditGear(row.edit) end
  end, {
    x = x + offset,
    y = y,
    size = 20,
    tooltip = "Edit " .. row.edit.title:lower(),
    _onScrollWheel = self.scrollbar and self.scrollbar.onWheel,
  })
  self.editButtons[#self.editButtons + 1] = button
  return math.max(height, 20)
end

---@param content string
---@param x number
---@param y number
---@param width number
---@param heading boolean
---@return number
---@return boolean
function NativeFilter:_text(content, x, y, width, heading)
  self.textIndex = self.textIndex + 1
  local cached = self.textViews[self.textIndex]
  if cached then return cached, false end
  local font = id.Font.MUSEO_SANS_15PT_REGULAR
  local height = TextLayout.measureWrapped(font, content, width) * 20
  local label = ui.Text.new(self.container)
  label:SetPos(x, y)
  label:SetSize(width, height)
  label.font, label.content, label.maxLines = font, content, 0
  label.rgba, label.clickthrough = heading and 0xF4E4B8FF or 0xB8C5CBFF, true
  self.labels[#self.labels + 1] = label
  self.textViews[self.textIndex] = height
  return height, true
end

---@param record table
---@param component ui.Component?
---@return boolean
local function slotChanged(record, component)
  return component ~= record.component
    or component.associatedObjectID ~= record.objectID
    or component.associatedObjectQuantity ~= record.quantity
    or (record.appliedQuantityMode ~= nil and component.associatedObjectQuantityMode ~= record.appliedQuantityMode)
    or component.hidden ~= record.appliedHidden
    or not Geometry.SameProperties(component.position, record.appliedPosition, Geometry.POSITION_PROPERTIES)
    or (not record.appliedHidden and not component.visible)
end

---@param full boolean?
---@return boolean
function NativeFilter:HasChanged(full)
  if not self.active then return false end
  if self.scrollbar then self.scrollbar:Sync() end
  if
    self.container.width ~= self.containerWidth
    or self.container.height ~= self.containerHeight
    or (self.appliedContainerPosition and not Geometry.SameProperties(
      self.container.position,
      self.appliedContainerPosition,
      Geometry.POSITION_PROPERTIES
    ))
    or (self.scrollbar and not self.scrollbar.native.hidden)
    or self.scroll.scrollHeight ~= self.appliedScrollHeight
    or self.scroll.scrollWidth ~= self.originalScroll.width
  then
    return true
  end
  if full == false then
    for _, record in ipairs(self.visibleRecords) do
      if record.lookupCategory == nil then
        full = true
        break
      end
      if slotChanged(record, self.container:GetChild(record.lookupCategory, record.dynamicID)) then return true end
    end
    if not full then return false end
  end
  local seen, changed = 0, false
  self.container:IterateDynamicComponents(function(component)
    if component.type ~= ui.ComponentType.SPRITE then return false end
    local category = self.recordCategories[component.categoryID]
    local record = category and category[component.dynamicID]
    if record then
      seen = seen + 1
      changed = slotChanged(record, component)
    else
      changed = component.associatedObjectID >= 0 and component.visible
    end
    return changed
  end)
  return changed or seen ~= self.recordCount
end

---@return nil
function NativeFilter:Restore()
  if not self.active then return end
  self:_clearView()
  local current = children(self.container)
  for childKey, record in pairs(self.records) do
    local component = current[childKey]
    if component == record.component then self:_restoreSlot(record) end
  end
  -- Restore scroll bounds first, and guard height after UpdateLayout() so heightParentPc=1 cannot clip below viewport height.
  if
    self.originalScroll
    and self.scroll.scrollHeight == self.appliedScrollHeight
    and self.scroll.scrollWidth == self.originalScroll.width
  then
    self.scroll:SetScrollSize(self.originalScroll.width, self.originalScroll.height)
    self.scroll:SetScrollPos(self.originalScroll.x, self.originalScroll.y)
  end
  if
    self.originalSize
    and not Geometry.SameProperties(self.container.size, self.originalSize, Geometry.SIZE_PROPERTIES)
    and Geometry.SameProperties(self.container.size, self.appliedSize, Geometry.SIZE_PROPERTIES)
  then
    self.container.size = Geometry.CopySize(self.originalSize)
    self.container:UpdateLayout()
    if self.originalContainerHeight and self.container.height ~= self.originalContainerHeight then
      self.container:SetHeight(self.originalContainerHeight)
    end
  end
  if
    self.originalPosition
    and not Geometry.SameProperties(self.container.position, self.originalPosition, Geometry.POSITION_PROPERTIES)
    and Geometry.SameProperties(self.container.position, self.appliedContainerPosition, Geometry.POSITION_PROPERTIES)
  then
    self.container.position = Geometry.CopyPosition(self.originalPosition)
    self.container:UpdateLayout()
  end
  if self.scrollbar then
    self.scrollbar:Unbind(self.container)
    self.scrollbar:Destroy()
    self.scrollbar = nil
  end
  for _, record in ipairs(self.decorationStates or {}) do
    local component = ui.Interfaces:GetComponent(record.interfaceID, record.staticID)
    if component == record.component and component.hidden then component.hidden = record.hidden end
  end
  self.active, self.records, self.visibleRecords = false, {}, {}
end

return NativeFilter
