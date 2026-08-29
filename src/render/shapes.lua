---@class Shapes
local Shapes = {
  TILE_SIZE = 512,
}

local function boxShapeName(w, h, d) return formatStr("box:{}:{}:{}", w, h, d) end
local function centredBoxShapeName(w, h, d) return formatStr("cbox:{}:{}:{}", w, h, d) end
local function beamShapeName(w, h, seg) return formatStr("beam:{}:{}:{}", w, h, seg) end

---8-corner box, local coords, origin at bottom-centre-ish (BL of base at 0,0,0).
---@param width number
---@param height number
---@param depth number
---@param register boolean? Defaults to true
---@return ShapeData|string
function Shapes.buildBox(width, height, depth, register)
  register = register ~= false

  local name = boxShapeName(width, height, depth)

  if ShapeData.IsRegistered(name) then return name end

  local s = ShapeData.new()
  s.positions = {
    Vector3.new(0, 0, 0), -- BL
    Vector3.new(width, 0, 0), -- BR
    Vector3.new(width, 0, depth), -- FR
    Vector3.new(0, 0, depth), -- FL
    Vector3.new(0, height, 0), -- BL
    Vector3.new(width, height, 0), -- BR
    Vector3.new(width, height, depth), -- FR
    Vector3.new(0, height, depth), -- FL
  }
  --stylua: ignore
  s.tris = {
    0, 2, 1, 0, 3, 2, -- bottom
    4, 5, 6, 4, 6, 7, -- top
    3, 2, 6, 3, 6, 7, -- front
    0, 5, 1, 0, 4, 5, -- back
    0, 3, 7, 0, 7, 4, -- left
    1, 2, 6, 1, 6, 5, -- right
  }

  local registered = false
  if register then registered = ShapeData.Register(name, s) end
  return registered and name or s
end

---@param width number
---@param height number
---@param depth number
---@param register boolean? Defaults to true
---@return ShapeData|string
function Shapes.buildCentredBox(width, height, depth, register)
  register = register ~= false

  local name = centredBoxShapeName(width, height, depth)
  if ShapeData.IsRegistered(name) then return name end

  local halfWidth, halfDepth = width / 2, depth / 2
  local s = ShapeData.new()
  s.positions = {
    Vector3.new(-halfWidth, 0, -halfDepth),
    Vector3.new(halfWidth, 0, -halfDepth),
    Vector3.new(halfWidth, 0, halfDepth),
    Vector3.new(-halfWidth, 0, halfDepth),
    Vector3.new(-halfWidth, height, -halfDepth),
    Vector3.new(halfWidth, height, -halfDepth),
    Vector3.new(halfWidth, height, halfDepth),
    Vector3.new(-halfWidth, height, halfDepth),
  }
  --stylua: ignore
  s.tris = {
    0, 2, 1, 0, 3, 2, -- bottom
    4, 5, 6, 4, 6, 7, -- top
    3, 2, 6, 3, 6, 7, -- front
    0, 5, 1, 0, 4, 5, -- back
    0, 3, 7, 0, 7, 4, -- left
    1, 2, 6, 1, 6, 5, -- right
  }

  local registered = false
  if register then registered = ShapeData.Register(name, s) end
  return registered and name or s
end

---A capped cylinder standing on its anchor, for marking something too small or too flat to see from
---across a room. Centred in x and z like buildCentredBox, so it is placed by where it stands.

---Wall and lid are both triangles, so they are one shape rather than two draws. Each wall quad is
---wound both ways, since a cylinder facing the wrong way is invisible rather than obviously wrong.
---@param width number across, in fine units
---@param height number
---@param segments integer? sides of the cylinder, defaults to 24
---@param register boolean? Defaults to true
---@return ShapeData|string
function Shapes.buildBeam(width, height, segments, register)
  segments = segments or 24
  register = register ~= false

  local name = beamShapeName(width, height, segments)
  if ShapeData.IsRegistered(name) then return name end

  local radius = width / 2
  local s = ShapeData.new()

  -- Two rings of vertices, then the lid's middle. Segment i owns bottom 2i and top 2i+1, which is
  -- what the index math below reads off. Indices are 0-based while the table is 1-based, so
  -- centre is taken BEFORE the append: it is the index of the vertex about to be added.
  local positions = {}
  for i = 0, segments - 1 do
    local angle = (i / segments) * math.pi * 2
    local x, z = math.cos(angle) * radius, math.sin(angle) * radius
    positions[#positions + 1] = Vector3.new(x, 0, z) -- bottom ring
    positions[#positions + 1] = Vector3.new(x, height, z) -- top ring
  end
  local centre = #positions
  positions[#positions + 1] = Vector3.new(0, height, 0) -- lid centre
  s.positions = positions

  -- Each call is the same three corners wound both ways, so six indices and two faces, not one.
  local tris = {}
  local function tri(a, b, c)
    tris[#tris + 1] = a
    tris[#tris + 1] = b
    tris[#tris + 1] = c
    tris[#tris + 1] = c
    tris[#tris + 1] = b
    tris[#tris + 1] = a
  end
  -- One slice per side: the four corners of its wall quad, split into two triangles because nothing
  -- draws quads, plus the lid wedge above it. The modulo is what joins the last side back to the
  -- first; without it the cylinder has a slit down one edge.
  for i = 0, segments - 1 do
    local nxt = (i + 1) % segments
    local bi, ti, bn, tn = i * 2, i * 2 + 1, nxt * 2, nxt * 2 + 1
    tri(bi, ti, tn) -- wall, upper half
    tri(bi, tn, bn) -- wall, lower half
    tri(centre, ti, tn) -- lid wedge
  end
  s.tris = tris

  local registered = false
  if register then registered = ShapeData.Register(name, s) end
  return registered and name or s
end

---@param tilesW integer
---@param tilesL integer
---@return Vector3[] # flat array of positions
---@return integer stride
local function tileGridPositions(tilesW, tilesL)
  local margin = 2
  local stride = tilesW + 1 -- we need 2 cols per tile, but each non-edge col is shared with neighbour
  local positions = {}

  for row = 0, tilesL do
    local z = -((Shapes.TILE_SIZE / 2) - margin) + row * Shapes.TILE_SIZE
    for col = 0, tilesW do
      local x = -((Shapes.TILE_SIZE / 2) - margin) + col * Shapes.TILE_SIZE
      positions[row * stride + col + 1] = Vector3.new(x, 0, z)
    end
  end

  return positions, stride
end

local function tileFillShapeName(tilesW, tilesL) return formatStr("tiles_fill:{}:{}", tilesW, tilesL) end
local function tileBorderShapeName(tilesW, tilesL) return formatStr("tiles_border:{}:{}", tilesW, tilesL) end

---Build the shared border line topology for a tile grid.
---@param tilesW integer
---@param tilesL integer
---@param stride integer vertices per row
---@return integer[]
local function tileBorderLines(tilesW, tilesL, stride)
  local lines = {}
  for row = 0, tilesL - 1 do
    for col = 0, tilesW - 1 do
      local tl = row * stride + col
      local tr = tl + 1
      local bl = tl + stride
      local br = bl + 1
      lines[#lines + 1] = tl
      lines[#lines + 1] = bl
      lines[#lines + 1] = bl
      lines[#lines + 1] = br
      lines[#lines + 1] = br
      lines[#lines + 1] = tr
      lines[#lines + 1] = tr
      lines[#lines + 1] = tl
    end
  end
  return lines
end

---Build the shared fill triangle topology for a tile grid.
---@param tilesW integer
---@param tilesL integer
---@param stride integer vertices per row
---@return integer[]
local function tileFillTris(tilesW, tilesL, stride)
  local tris = {}
  for row = 0, tilesL - 1 do
    for col = 0, tilesW - 1 do
      local tl = row * stride + col
      local tr = tl + 1
      local bl = tl + stride
      local br = bl + 1
      tris[#tris + 1] = tl
      tris[#tris + 1] = bl
      tris[#tris + 1] = tr
      tris[#tris + 1] = tr
      tris[#tris + 1] = bl
      tris[#tris + 1] = br
    end
  end
  return tris
end

---@param source CoordFine fine coordinate of the SW/BL corner
---@param width integer in fine units
---@param length integer in fine units
---@return number[] positions
local function tileInstancePositions(source, width, length)
  local originHeight = World.GetGroundHeight(source.level, source.x, source.z, HeightOffsetType.GROUND_DECOR) or 0
  local corners = {
    { 0, 0 }, -- TL
    { width, 0 }, -- TR
    { 0, length }, -- BL
    { width, length }, --BR
  }

  local positions = {}
  for _, c in ipairs(corners) do
    local lx, lz = c[1], c[2]
    local wx, wz = source.x + lx, source.z + lz
    local groundHeight = World.GetGroundHeight(source.level, wx, wz, HeightOffsetType.GROUND_DECOR) or source.y

    positions[#positions + 1] = Vector3.new(lx, groundHeight - originHeight, lz)
  end
  return positions
end

---This builds a shape to be used in a ShapeInstance. In case the tiles provided are static, prefer to use
---the ShapeEntity version as it is more performand and easier to work with
---@see Shapes.buildTileEntityBorder
---@param source CoordFine coordinate of the SW/BL corner
---@param width integer?
---@param length integer?
---@return ShapeData
function Shapes.buildTileInstanceBorder(source, width, length)
  width, length = width or Shapes.TILE_SIZE, length or Shapes.TILE_SIZE
  local s = ShapeData.new()
  s.positions = tileInstancePositions(source, width, length)
  s.lines = tileBorderLines(1, 1, 2)
  return s
end

---@param source CoordFine coordinate of the SW/BL corner
---@param width integer?
---@param length integer?
---@return ShapeData
function Shapes.buildTileInstanceShape(source, width, length)
  width, length = width or Shapes.TILE_SIZE, length or Shapes.TILE_SIZE
  local s = ShapeData.new()
  s.positions = tileInstancePositions(source, width, length)
  s.tris = tileFillTris(1, 1, 2)
  return s
end

---This builds a shape to be used in a ShapeEntity. It won't work well with a ShapeInstance, as none of the heights
---are set. ShapeEntities take care of this for you.
---@see Shapes.buildTileInstanceBorder for the ShapeInstance version
---@param tilesW integer?
---@param tilesL integer?
---@param register boolean? Defaults to true
---@return ShapeData|string # A string in case of a registered name, ShapeData in case not registered
function Shapes.buildTileEntityBorder(tilesW, tilesL, register)
  tilesW, tilesL = tilesW or 1, tilesL or 1
  register = register ~= false
  local name = "entity:" .. tileBorderShapeName(tilesW, tilesL)
  if ShapeData.IsRegistered(name) then return name end

  local s = ShapeData.new()
  local positions, stride = tileGridPositions(tilesW, tilesL)
  s.positions = positions
  s.lines = tileBorderLines(tilesW, tilesL, stride)

  local registered = false
  if register then registered = ShapeData.Register(name, s) end
  return registered and name or s
end

---TODO: check if there is performance hit by registereing everything and never clearing?
---@param tilesW integer? The width in terms of amount of tiles
---@param tilesL integer? The length in terms of amount of tiles
---@param register boolean? Defaults to true
---@return ShapeData|string # A string in case of a registered name, ShapeData in case not registered
function Shapes.buildTileEntityShape(tilesW, tilesL, register)
  tilesW, tilesL = tilesW or 1, tilesL or 1
  register = register ~= false
  local name = tileFillShapeName(tilesW, tilesL)
  if ShapeData.IsRegistered(name) then return name end

  local s = ShapeData.new()
  local positions, stride = tileGridPositions(tilesW, tilesL)
  s.positions = positions
  s.tris = tileFillTris(tilesW, tilesL, stride)

  local registered = false
  if register then registered = ShapeData.Register(name, s) end
  return registered and name or s
end

return Shapes
