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

---@param tris integer[]
---@param a integer
---@param b integer
---@param c integer
local function appendDoubleSidedTri(tris, a, b, c)
  local n = #tris
  tris[n + 1], tris[n + 2], tris[n + 3] = a, b, c
  tris[n + 4], tris[n + 5], tris[n + 6] = c, b, a
end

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
  for i = 0, segments - 1 do
    local nxt = (i + 1) % segments
    local bi, ti, bn, tn = i * 2, i * 2 + 1, nxt * 2, nxt * 2 + 1
    appendDoubleSidedTri(tris, bi, ti, tn) -- wall, upper half
    appendDoubleSidedTri(tris, bi, tn, bn) -- wall, lower half
    appendDoubleSidedTri(tris, centre, ti, tn) -- lid wedge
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

-- over corners TL, TR, BL, BR
local TILE_LINES, TILE_TRIS = tileBorderLines(1, 1, 2), tileFillTris(1, 1, 2)
-- ground heights are rounded to this, 512 a tile
local HEIGHT_STEP = 4

---A point in fine units, the client's or our own
---@alias FinePoint CoordFine|{level: integer, x: number, y: number, z: number}

---Ground at a corner, from the tile's height
---@param source FinePoint
---@param lx number
---@param lz number
---@return integer
local function cornerHeight(source, lx, lz)
  local ground = World.GetGroundHeight(source.level, source.x + lx, source.z + lz, HeightOffsetType.GROUND_DECOR) or source.y
  return math.floor((ground - source.y) / HEIGHT_STEP + 0.5) * HEIGHT_STEP
end

---The same for two tiles that take the same shape
---@param source FinePoint the SW/BL corner
---@param width integer in fine units
---@param length integer
---@return string
function Shapes.tileSignature(source, width, length)
  local w, l = width - 1, length - 1
  return formatStr(
    "{}:{}:{}:{}:{}:{}",
    width,
    length,
    cornerHeight(source, 0, 0),
    cornerHeight(source, w, 0),
    cornerHeight(source, 0, l),
    cornerHeight(source, w, l)
  )
end

local corners = {}

---@param source FinePoint the SW/BL corner
---@param width integer in fine units
---@param length integer
---@return Vector3[] # refilled by the next call
local function tileInstancePositions(source, width, length)
  local w, l = width - 1, length - 1
  corners[1] = Vector3.new(0, cornerHeight(source, 0, 0), 0)
  corners[2] = Vector3.new(w, cornerHeight(source, w, 0), 0)
  corners[3] = Vector3.new(0, cornerHeight(source, 0, l), l)
  corners[4] = Vector3.new(w, cornerHeight(source, w, l), l)
  return corners
end

---This builds a shape to be used in a ShapeInstance. In case the tiles provided are static, prefer to use
---the ShapeEntity version as it is more performand and easier to work with
---@see Shapes.buildTileEntityBorder
---@param source FinePoint coordinate of the SW/BL corner
---@param width integer?
---@param length integer?
---@return ShapeData
function Shapes.buildTileInstanceBorder(source, width, length)
  width, length = width or Shapes.TILE_SIZE, length or Shapes.TILE_SIZE
  local s = ShapeData.new()
  s.positions = tileInstancePositions(source, width, length)
  s.lines = TILE_LINES
  return s
end

---@param source FinePoint coordinate of the SW/BL corner
---@param width integer?
---@param length integer?
---@return ShapeData
function Shapes.buildTileInstanceShape(source, width, length)
  width, length = width or Shapes.TILE_SIZE, length or Shapes.TILE_SIZE
  local s = ShapeData.new()
  s.positions = tileInstancePositions(source, width, length)
  s.tris = TILE_TRIS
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

---Flat horizontal ring centred at the origin, wound both ways so it is visible from any angle.
---@param innerR number inner radius in fine units
---@param outerR number outer radius in fine units
---@param segments integer? number of ring segments (default 24)
---@param register boolean? Defaults to true
---@return ShapeData|string
function Shapes.buildCompassRing(innerR, outerR, segments, register)
  segments = segments or 24
  register = register ~= false

  local name = formatStr("compass_ring:{}:{}:{}", innerR, outerR, segments)
  if register and ShapeData.IsRegistered(name) then return name end

  local s = ShapeData.new()
  local positions, tris = {}, {}

  -- Two vertices per spoke (inner = 2*i, outer = 2*i + 1) on the flat y = 0 plane.
  for i = 0, segments - 1 do
    local angle = (i / segments) * math.pi * 2
    local cosA, sinA = math.cos(angle), math.sin(angle)
    positions[#positions + 1] = Vector3.new(cosA * innerR, 0, sinA * innerR)
    positions[#positions + 1] = Vector3.new(cosA * outerR, 0, sinA * outerR)

    local i0, i1 = i * 2, ((i + 1) % segments) * 2
    appendDoubleSidedTri(tris, i0, i0 + 1, i1 + 1)
    appendDoubleSidedTri(tris, i0, i1 + 1, i1)
  end

  s.positions = positions
  s.tris = tris

  return (register and ShapeData.Register(name, s)) and name or s
end

---90-degree left-hand unit vector perpendicular to segment a -> b in the horizontal XZ plane.
---@param a { x: number, z: number }?
---@param b { x: number, z: number }?
---@return number?, number?
local function segmentLeftNormal(a, b)
  if not a or not b then return nil, nil end
  local dx, dz = b.x - a.x, b.z - a.z
  local len = math.sqrt(dx * dx + dz * dz)
  if len <= 1e-4 then return nil, nil end
  return -dz / len, dx / len
end

---Horizontal offset from the centre line to the left edge of a ribbon at vertex i.
---@param strip { x: number, y: number, z: number }[]
---@param i integer
---@param halfWidth number
---@return number offX, number offZ
local function ribbonLeftOffset(strip, i, halfWidth)
  local inX, inZ = segmentLeftNormal(strip[i - 1], strip[i])
  local outX, outZ = segmentLeftNormal(strip[i], strip[i + 1])

  -- Start/end caps (or degenerate neighbours) just use the single adjacent segment normal.
  if not inX or not outX then
    local nx, nz = inX or outX or 0, inZ or outZ or 1
    return nx * halfWidth, nz * halfWidth
  end

  -- Sum of two unit normals has length 2*cos(turn/2); bisect and scale by 1/cos(turn/2), capped at 1.5x.
  local avgX, avgZ = inX + outX, inZ + outZ
  local avgLen = math.sqrt(avgX * avgX + avgZ * avgZ)
  if avgLen <= 1e-4 then return inX * halfWidth, inZ * halfWidth end

  local scale = halfWidth * math.min(1.5, 2 / avgLen) / avgLen
  return avgX * scale, avgZ * scale
end

---@param positions Vector3[]
---@param tris integer[]
---@param chevrons { x: number, y: number, z: number, fwdX: number, fwdY: number?, fwdZ: number }[]
---@param ox number
---@param oy number
---@param oz number
---@param backR number
---@param notchR number
---@param tipR number
---@param halfW number
local function appendChevrons(positions, tris, chevrons, ox, oy, oz, backR, notchR, tipR, halfW)
  for _, c in ipairs(chevrons) do
    local cx, cy, cz = c.x - ox, c.y - oy, c.z - oz
    local fx, fy, fz = c.fwdX, c.fwdY or 0, c.fwdZ
    -- 90-degree perpendicular to (fx, fz) in the horizontal XZ plane.
    local sx, sz = -fz, fx
    local base = #positions
    positions[base + 1] = Vector3.new(cx + fx * tipR, cy + fy * tipR, cz + fz * tipR) -- 0: front tip
    positions[base + 2] = Vector3.new(cx + fx * backR + sx * halfW, cy + fy * backR, cz + fz * backR + sz * halfW) -- 1: left wing
    positions[base + 3] = Vector3.new(cx + fx * notchR, cy + fy * notchR, cz + fz * notchR) -- 2: inner V-notch
    positions[base + 4] = Vector3.new(cx + fx * backR - sx * halfW, cy + fy * backR, cz + fz * backR - sz * halfW) -- 3: right wing
    appendDoubleSidedTri(tris, base, base + 1, base + 2)
    appendDoubleSidedTri(tris, base, base + 2, base + 3)
  end
end

---Ground-hugging 3D ribbon built from one or more world-space 3D polylines, with optional batched
---directional chevrons appended in the same ShapeData (ribbon first, chevrons second), wound both ways.
---@param strips { x: number, y: number, z: number }[][]
---@param origin { x: number, y: number, z: number }
---@param halfWidth number half-width of the ribbon in fine units
---@param chevrons { x: number, y: number, z: number, fwdX: number, fwdY: number?, fwdZ: number }[]?
---@param backR number? offset to chevron wing tips (fine units)
---@param notchR number? offset to chevron inner V-notch (fine units)
---@param tipR number? offset to chevron front tip (fine units)
---@param halfW number? half-width of chevron wings (fine units)
---@return ShapeData
function Shapes.buildRouteRibbon(strips, origin, halfWidth, chevrons, backR, notchR, tipR, halfW)
  local s = ShapeData.new()
  local positions, tris = {}, {}
  local ox, oy, oz = origin.x, origin.y, origin.z

  for _, strip in ipairs(strips) do
    local n = #strip
    if n >= 2 then
      -- Two vertices per sample point (left = v, right = v + 1), relative to origin.
      for i = 1, n do
        local pt = strip[i]
        local offX, offZ = ribbonLeftOffset(strip, i, halfWidth)
        local cx, cy, cz = pt.x - ox, pt.y - oy, pt.z - oz
        local v = #positions
        positions[v + 1] = Vector3.new(cx + offX, cy, cz + offZ) -- left edge
        positions[v + 2] = Vector3.new(cx - offX, cy, cz - offZ) -- right edge
        if i < n then
          appendDoubleSidedTri(tris, v, v + 1, v + 3)
          appendDoubleSidedTri(tris, v, v + 3, v + 2)
        end
      end
    end
  end

  if chevrons and #chevrons > 0 and backR and notchR and tipR and halfW then
    appendChevrons(positions, tris, chevrons, ox, oy, oz, backR, notchR, tipR, halfW)
  end

  s.positions = positions
  s.tris = tris
  return s
end

---Batched 4-vertex directional chevrons (offset from optional origin), wound both ways.
---Optional `fwdY` (rise per horizontal fine unit) pitches a chevron to lie flush on a sloped ribbon.
---@param chevrons { x: number, y: number, z: number, fwdX: number, fwdY: number?, fwdZ: number }[]
---@param origin { x: number, y: number, z: number }?
---@param backR number offset to wing tips (fine units)
---@param notchR number offset to inner V-notch (fine units)
---@param tipR number offset to front tip (fine units)
---@param halfW number half-width of the wings (fine units)
---@return ShapeData
function Shapes.buildChevrons(chevrons, origin, backR, notchR, tipR, halfW)
  local s = ShapeData.new()
  local positions, tris = {}, {}
  appendChevrons(
    positions,
    tris,
    chevrons,
    origin and origin.x or 0,
    origin and origin.y or 0,
    origin and origin.z or 0,
    backR,
    notchR,
    tipR,
    halfW
  )
  s.positions = positions
  s.tris = tris
  return s
end

return Shapes
