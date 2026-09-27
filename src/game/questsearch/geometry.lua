local Geometry = {}

Geometry.POSITION_PROPERTIES = {
  "x", "y", "xParentPc", "yParentPc", "xSelfPc", "ySelfPc",
}

Geometry.SIZE_PROPERTIES = {
  "width", "height", "widthParentPc", "heightParentPc",
}

---@param position ui.Pos
---@return ui.Pos
function Geometry.CopyPosition(position)
  return ui.Pos.new(position)
end

---@param size ui.Size
---@return ui.Size
function Geometry.CopySize(size)
  return ui.Size.new(size)
end

---@param position ui.Pos
---@param yOffset number
---@return ui.Pos
function Geometry.OffsetPosition(position, yOffset)
  local result = Geometry.CopyPosition(position)
  result.y = result.y + yOffset
  return result
end

---@param size ui.Size
---@param heightOffset number
---@return ui.Size
function Geometry.OffsetHeight(size, heightOffset)
  local result = Geometry.CopySize(size)
  result.height = result.height + heightOffset
  return result
end

---@param current table
---@param baseline table
---@param applied table?
---@param properties string[]
---@return nil
function Geometry.RefreshBaseline(current, baseline, applied, properties)
  if applied == nil then
    return
  end
  for _, property in ipairs(properties) do
    if current[property] ~= applied[property] then
      baseline[property] = current[property]
    end
  end
end

---@param left table?
---@param right table?
---@param properties string[]
---@return boolean
function Geometry.SameProperties(left, right, properties)
  if left == nil or right == nil then
    return false
  end
  for _, property in ipairs(properties) do
    if left[property] ~= right[property] then
      return false
    end
  end
  return true
end

return Geometry
