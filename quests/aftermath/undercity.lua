local ConditionalStep = require("src/steps/conditional")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local DistanceRequirement = require("src/requirements/distance")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local Nearby = require("src/game/nearby")
local NpcRequirement = require("src/requirements/npc")
local Progress = require("src/core/progress")
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local barrierSightRange = 30
--frames a barrier must stay gone
local goneFrames = 15
local streetBarriers = 11

local npc = {
  darkWizard = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_DARK_MAGE_EASY_M_1 },
  darkWizardElder = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_DARK_MAGE_MED_M_1 },
  mender = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_COVEN_HEALER_EASY_F_1 },
  lifeweaver = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_COVEN_HEALER_MED_F_1 },
  apprentice = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_COVEN_MAGIC_EASY_F_1 },
  chaosWitch = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_COVEN_MAGIC_MED_F_1 },
  magus = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_COVEN_MAGIC_HARD_F_1 },
  cultistWoman = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_CULTIST_MELEE_EASY_F_1 },
  cultistMan = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_CULTIST_MELEE_EASY_M_1 },
  monkOfChaos = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_CULTIST_MELEE_MED_M_1 },
  monkOfChaosWoman = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_CULTIST_MELEE_MED_F_1 },
  warPriestess = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_CULTIST_MELEE_HARD_F_1 },
  warPriest = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_CULTIST_MELEE_HARD_M_1 },
  ritualKeeper = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_CULTIST_SUMMONER_MELEE_EASY_1 },
  hunter = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_CULTIST_SUMMONER_RANGED_EASY_1 },
  houndMaster = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_CULTIST_SUMMONER_RANGED_MED_1 },
  savage = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_GREATER_DEMON_MELEE_EASY },
  pyromancer = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_GREATER_DEMON_MAGIC_EASY },
  sage = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_GREATER_DEMON_MAGIC_MED },
  hellhound = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_HELLHOUND_EASY_1 },
  pyrefiend = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_PYREFIEND_EASY_1 },
  waterfiend = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_WATERFIEND_EASY_1 },
  mefis = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_MINIBOSS_JAILER },
  eterna = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_MINIBOSS_CATHEDRAL_WITCH },
  chaosDemonSavage = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_GREATER_DEMON_CATHEDRAL_MELEE },
  denizen = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_MINIBOSS_INFERNUS_DEMON },
  channellers = { id = id.NPC.DUNGEON_EGWD_ZAMORAK_COVEN_MAGIC_HARD_BOSS_ADD },
  zamorak = { id = id.NPC.EGWD_ZAMORAK_BOSS },
  infernusChanneler = { id = id.NPC.EGWD_ZAMORAK_BOSS_PHASE_TRANSITION_ADD, loc = wp(1536, 1634, 0) },
}

local loc = {
  westLever = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_LEVER_RIGHT, loc = wp(1622, 1668, 0) },
  eastLever = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_LEVER_LEFT, loc = wp(1697, 1678, 0) },
  entranceChest = {
    id = { id.Loc.EGWD_ZAMORAK_DUNGEON_CHEST, id.Loc.EGWD_ZAMORAK_DUNGEON_CHEST_NORMAL, id.Loc.EGWD_ZAMORAK_DUNGEON_CHEST_UPGRADED },
    loc = wp(1671, 1573, 0),
  },
  prisonStairs = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_STAIRS_PRISON_FLOOR_0_UP, loc = wp(1698, 1649, 0) },
  firstFloorStairsDown = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_STAIRS_PRISON_FLOOR_1_DOWN, loc = wp(1701, 1649, 1) },
  firstFloorStairsUp = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_STAIRS_PRISON_FLOOR_1_UP, loc = wp(1701, 1661, 1) },
  secondFloorStairs = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_STAIRS_PRISON_FLOOR_2_DOWN, loc = wp(1698, 1660, 2) },
  upperScaffolding = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_PRISON_SCAFFOLDING_UPPER, loc = wp(1672, 1630, 1) },
  lowerScaffolding = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_PRISON_SCAFFOLDING_LOWER, loc = wp(1669, 1628, 1) },
  cathedralPortal = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_DOOR_1TO2, loc = wp(1658, 1706, 0) },
  arenaPortal = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_DOOR_2TO3, loc = wp(1573, 1571, 0) },
  unchargedPad = { id = { id.Loc.ZAMORAK_BOSS_RUNE_ZONE_INACTIVE, id.Loc.ZAMORAK_BOSS_RUNE_ZONE_INACTIVE_V2 } },
  mefisBarrier = { loc = wp(1691, 1633, 1) },
  jailBarrier = { loc = wp(1679, 1653, 1) },
  cellsBarrier = { loc = wp(1708, 1633, 1) },
  secondFloorBarrier = { loc = wp(1691, 1657, 2) },
  stairsBarrier = { loc = wp(1705, 1656, 1) },
  churchBarrierSouth = { loc = wp(1662, 1678, 0) },
  churchBarrierNorth = { loc = wp(1662, 1682, 0) },
  mefisCorner = { loc = wp(1678, 1656, 1) },
  mefisCell = { loc = wp(1687, 1630, 1) },
  mefisUpstairs = { loc = wp(1678, 1656, 2) },
  mefisDownstairs = { loc = wp(1673, 1658, 0) },
}

local barriers = {
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_1X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_3X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_5X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_7X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_9X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_11X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_CANDLES_3X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_CANDLES_5X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_CANDLES_7X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_CANDLES_9X1,
  id.Loc.EGWD_ZAMORAK_DUNGEON_BARRIER_CANDLES_11X1,
}

local everyEnemy = {
  npc.darkWizard.id,
  npc.darkWizardElder.id,
  npc.mender.id,
  npc.lifeweaver.id,
  npc.apprentice.id,
  npc.chaosWitch.id,
  npc.magus.id,
  npc.cultistWoman.id,
  npc.cultistMan.id,
  npc.monkOfChaos.id,
  npc.monkOfChaosWoman.id,
  npc.warPriestess.id,
  npc.warPriest.id,
  npc.ritualKeeper.id,
  npc.hunter.id,
  npc.houndMaster.id,
  npc.savage.id,
  npc.pyromancer.id,
  npc.sage.id,
  npc.hellhound.id,
  npc.pyrefiend.id,
  npc.waterfiend.id,
}

local tombRunes = {
  id.Loc.ZAMORAK_BOSS_RUNE_B,
  id.Loc.ZAMORAK_BOSS_RUNE_E,
  id.Loc.ZAMORAK_BOSS_RUNE_H,
  id.Loc.ZAMORAK_BOSS_RUNE_A,
  id.Loc.ZAMORAK_BOSS_RUNE_V,
  id.Loc.ZAMORAK_BOSS_RUNE_E,
}

local runePads = 6

local route = {
  cadianToBarrier1 = {
    wp(1670, 1570, 0),
    wp(1668, 1574, 0),
    wp(1664, 1597, 0),
  },
  barrier1To2 = {
    wp(1664, 1597, 0),
    wp(1661, 1608, 0),
    wp(1657, 1610, 0),
    wp(1653, 1611, 0),
  },
  barrier2To3 = {
    wp(1653, 1611, 0),
    wp(1642, 1611, 0),
    wp(1640, 1608, 0),
    wp(1639, 1606, 0),
  },
  barrier3To4 = {
    wp(1639, 1606, 0),
    wp(1642, 1601, 0),
    wp(1646, 1597, 0),
    wp(1646, 1595, 0),
    wp(1633, 1594, 0),
    wp(1630, 1596, 0),
    wp(1629, 1596, 0),
  },
  barrier4To5 = {
    wp(1629, 1596, 0),
    wp(1622, 1596, 0),
    wp(1617, 1593, 0),
    wp(1611, 1593, 0),
    wp(1612, 1600, 0),
  },
  barrier5To6 = {
    wp(1612, 1600, 0),
    wp(1620, 1603, 0),
    wp(1620, 1606, 0),
    wp(1616, 1607, 0),
  },
  barrier6To7 = {
    wp(1616, 1607, 0),
    wp(1614, 1607, 0),
    wp(1612, 1610, 0),
    wp(1610, 1616, 0),
  },
  barrier7To8 = {
    wp(1610, 1616, 0),
    wp(1610, 1619, 0),
    wp(1612, 1620, 0),
    wp(1622, 1622, 0),
  },
  barrier8To9 = {
    wp(1622, 1622, 0),
    wp(1652, 1622, 0),
  },
  barrier9To10 = {
    wp(1652, 1622, 0),
    wp(1711, 1621, 0),
    wp(1714, 1625, 0),
    wp(1715, 1627, 0),
  },
  barrier10To11 = {
    wp(1715, 1627, 0),
    wp(1712, 1657, 0),
    wp(1710, 1658, 0),
    wp(1694, 1659, 0),
    wp(1682, 1659, 0),
    wp(1682, 1655, 0),
    wp(1695, 1652, 0),
    wp(1697, 1650, 0),
  },
  chestToPrisonStairs = {
    wp(1673, 1639, 0),
    wp(1678, 1640, 0),
    wp(1680, 1640, 0),
    wp(1680, 1639, 0),
    wp(1685, 1639, 0),
    wp(1696, 1650, 0),
  },
  stairsTopToBarrier12 = {
    wp(1704, 1649, 1),
    wp(1704, 1653, 1),
    wp(1679, 1654, 1),
  },
  barrier12ToMefisCorner = {
    wp(1679, 1654, 1),
    wp(1677, 1656, 1),
  },
  secondFloorStairsToBarrier15 = {
    wp(1704, 1661, 1),
    wp(1706, 1650, 1),
    wp(1708, 1647, 1),
    wp(1709, 1633, 1),
  },
  barrier15ToMefisSpot2 = {
    wp(1709, 1633, 1),
    wp(1708, 1631, 1),
    wp(1700, 1631, 1),
    wp(1697, 1629, 1),
    wp(1693, 1630, 1),
    wp(1691, 1629, 1),
    wp(1688, 1630, 1),
  },
  mefisSpot2ToStairsDown = {
    wp(1688, 1630, 1),
    wp(1692, 1629, 1),
    wp(1693, 1630, 1),
    wp(1699, 1629, 1),
    wp(1704, 1631, 1),
    wp(1708, 1631, 1),
    wp(1708, 1648, 1),
    wp(1704, 1649, 1),
  },
  stairsBottomToMefisSpot3 = {
    wp(1697, 1650, 0),
    wp(1687, 1652, 0),
    wp(1674, 1657, 0),
    wp(1673, 1658, 0),
  },
  mefisCornerToStairsBarrier = {
    wp(1677, 1656, 1),
    wp(1680, 1655, 1),
    wp(1689, 1654, 1),
    wp(1705, 1654, 1),
    wp(1707, 1655, 1),
    wp(1707, 1656, 1),
  },
  stairsBarrierToSecondFloorStairs = {
    wp(1707, 1656, 1),
    wp(1704, 1660, 1),
    wp(1704, 1661, 1),
  },
  secondFloorStairsToBarrier14 = {
    wp(1697, 1659, 2),
    wp(1691, 1659, 2),
  },
  barrier14ToMefisUpstairs = {
    wp(1691, 1659, 2),
    wp(1687, 1660, 2),
    wp(1679, 1658, 2),
    wp(1678, 1656, 2),
  },
  mefisUpstairsToSecondFloorStairs = {
    wp(1678, 1656, 2),
    wp(1679, 1658, 2),
    wp(1687, 1660, 2),
    wp(1691, 1659, 2),
    wp(1697, 1659, 2),
  },
  stairsTopToBarrier13 = {
    wp(1704, 1649, 1),
    wp(1704, 1635, 1),
    wp(1691, 1634, 1),
  },
  barrier13ToScaffolding = {
    wp(1691, 1634, 1),
    wp(1678, 1633, 1),
    wp(1675, 1631, 1),
    wp(1672, 1631, 1),
  },
  scaffoldingToBarrier16 = {
    wp(1668, 1629, 0),
    wp(1666, 1630, 0),
    wp(1663, 1656, 0),
  },
  barrier16To18 = {
    wp(1663, 1656, 0),
    wp(1669, 1669, 0),
    wp(1685, 1676, 0),
  },
  barrier16To17 = {
    wp(1663, 1656, 0),
    wp(1653, 1676, 0),
    wp(1639, 1680, 0),
    wp(1631, 1681, 0),
  },
  barrier17ToWestLever = {
    wp(1631, 1681, 0),
    wp(1626, 1677, 0),
    wp(1625, 1669, 0),
    wp(1623, 1669, 0),
    wp(1623, 1668, 0),
  },
  westLeverToBarrier18 = {
    wp(1623, 1668, 0),
    wp(1623, 1669, 0),
    wp(1625, 1669, 0),
    wp(1626, 1677, 0),
    wp(1631, 1680, 0),
    wp(1650, 1679, 0),
    wp(1657, 1672, 0),
    wp(1679, 1672, 0),
    wp(1685, 1676, 0),
  },
  barrier18ToEastLever = {
    wp(1685, 1676, 0),
    wp(1696, 1678, 0),
  },
  eastLeverToPortal = {
    wp(1696, 1678, 0),
    wp(1672, 1672, 0),
    wp(1666, 1672, 0),
    wp(1664, 1686, 0),
    wp(1664, 1706, 0),
  },
  landingToBarrier19 = {
    wp(1516, 1572, 0),
    wp(1547, 1574, 0),
  },
  barrier19To20 = {
    wp(1547, 1574, 0),
    wp(1563, 1573, 0),
  },
  barrier20ToPortal = {
    wp(1563, 1573, 0),
    wp(1573, 1571, 0),
  },
}

local obstacles = {
  {
    name = "barrier1",
    tile = wp(1660, 1597, 0),
    areas = { Zone:new(wp(1656, 1566, 0), wp(1675, 1596, 0)) },
    enemies = npc.darkWizard.id,
    text = "Kill the dark wizards to lower the magic barrier.<br><br>You can turn on auto-loot at a treasure chest near the start.",
    leg = route.cadianToBarrier1,
  },
  {
    name = "barrier2",
    tile = wp(1653, 1610, 0),
    areas = { Zone:new(wp(1658, 1597, 0), wp(1670, 1619, 0)), Zone:new(wp(1653, 1610, 0), wp(1657, 1612, 0)) },
    text = "Kill enemies until the magic barrier lowers.",
    leg = route.barrier1To2,
  },
  {
    name = "barrier3",
    tile = wp(1637, 1606, 0),
    areas = { Zone:new(wp(1636, 1607, 0), wp(1652, 1615, 0)) },
    text = "Kill enemies until the magic barrier lowers.",
    leg = route.barrier2To3,
  },
  {
    name = "barrier4",
    tile = wp(1629, 1596, 0),
    areas = { Zone:new(wp(1629, 1592, 0), wp(1652, 1606, 0)) },
    text = "Kill enemies until the magic barrier lowers.",
    leg = route.barrier3To4,
  },
  {
    name = "barrier5",
    tile = wp(1610, 1600, 0),
    areas = { Zone:new(wp(1608, 1590, 0), wp(1628, 1599, 0)) },
    text = "Kill every enemy in the area to lower the magic barrier.",
    leg = route.barrier4To5,
  },
  {
    name = "barrier6",
    tile = wp(1616, 1607, 0),
    areas = {
      Zone:new(wp(1608, 1600, 0), wp(1622, 1604, 0)),
      Zone:new(wp(1616, 1604, 0), wp(1622, 1610, 0)),
      Zone:new(wp(1622, 1600, 0), wp(1628, 1616, 0)),
    },
    text = "Kill every enemy in the area to lower the magic barrier.",
    leg = route.barrier5To6,
  },
  {
    name = "barrier7",
    tile = wp(1608, 1616, 0),
    areas = { Zone:new(wp(1606, 1605, 0), wp(1615, 1615, 0)), Zone:new(wp(1616, 1611, 0), wp(1621, 1615, 0)) },
    text = "Kill every enemy in the area to lower the magic barrier.",
    leg = route.barrier6To7,
  },
  {
    name = "barrier8",
    tile = wp(1622, 1618, 0),
    areas = { Zone:new(wp(1601, 1617, 0), wp(1622, 1627, 0)) },
    text = "Kill every enemy in the area to lower the magic barrier.",
    leg = route.barrier7To8,
  },
  {
    name = "barrier9",
    tile = wp(1652, 1618, 0),
    areas = { Zone:new(wp(1623, 1617, 0), wp(1652, 1626, 0)) },
    text = "Kill enemies until the magic barrier lowers.",
    leg = route.barrier8To9,
  },
  {
    name = "barrier10",
    tile = wp(1713, 1627, 0),
    areas = { Zone:new(wp(1653, 1620, 0), wp(1719, 1627, 0)), Zone:new(wp(1671, 1617, 0), wp(1719, 1619, 0)) },
    text = "Kill enemies until the magic barrier lowers.",
    leg = route.barrier9To10,
  },
  {
    name = "barrier11",
    tile = wp(1697, 1649, 0),
    areas = { Zone:new(wp(1671, 1628, 0), wp(1719, 1662, 0)) },
    text = "Kill enemies in the prison until the magic barrier by the stairs lowers.",
    leg = route.barrier10To11,
  },
  { name = "mefis", tile = loc.mefisBarrier.loc },
  {
    name = "hunter",
    startsTrail = true,
    tile = wp(1658, 1656, 0),
    areas = { Zone:new(wp(1658, 1629, 0), wp(1670, 1656, 0)) },
    text = "Kill enemies until the magic barrier lowers.",
    leg = route.scaffoldingToBarrier16,
  },
  {
    name = "westChurch",
    tile = wp(1631, 1680, 0),
    areas = { Zone:new(wp(1631, 1672, 0), wp(1658, 1693, 0)) },
    text = "Kill enemies until the magic barrier west of the church lowers.",
    sideLegs = { route.barrier16To17 },
  },
  {
    name = "westLever",
    tile = loc.churchBarrierSouth.loc,
    alsoTile = loc.churchBarrierNorth.loc,
    oneDownIsEnough = true,
    sightRange = 45,
    sideLegs = { route.barrier16To17, route.barrier17ToWestLever },
  },
  {
    name = "eastChurch",
    tile = wp(1685, 1674, 0),
    areas = { Zone:new(wp(1673, 1668, 0), wp(1685, 1693, 0)) },
    text = "Kill every enemy east of the church to lower the magic barrier.",
    leg = route.barrier16To18,
    sideLegs = { route.westLeverToBarrier18 },
  },
  {
    name = "eastLever",
    tile = loc.churchBarrierSouth.loc,
    alsoTile = loc.churchBarrierNorth.loc,
    sideLegs = { route.barrier18ToEastLever },
  },
  {
    name = "denizen",
    startsTrail = true,
    tile = wp(1547, 1571, 0),
    areas = {
      Zone:new(wp(1503, 1549, 0), wp(1546, 1594, 0)),
      Zone:new(wp(1547, 1556, 0), wp(1554, 1567, 0)),
      Zone:new(wp(1547, 1578, 0), wp(1549, 1581, 0)),
    },
    enemies = { npc.denizen.id, npc.magus.id },
    text = "Kill the Denizen of Infernus and the chaos witch magi to lower the magic barrier.",
    leg = route.landingToBarrier19,
  },
  {
    name = "sage",
    tile = wp(1563, 1570, 0),
    areas = { Zone:new(wp(1548, 1570, 0), wp(1562, 1576, 0)), Zone:new(wp(1559, 1577, 0), wp(1564, 1587, 0)) },
    text = "Kill every enemy in the area to lower the magic barrier.",
    leg = route.barrier19To20,
  },
}

--Draws every leg from the last place the player can arrive at (the start, the scaffolding, the wasteland) to the named obstacle; side legs are the way in while it's next
local function drawTrail(step, name)
  local last = 1
  while obstacles[last].name ~= name do
    last = last + 1
  end
  local first = last
  while first > 1 and not obstacles[first].startsTrail do
    first = first - 1
  end
  for trail = first, last - 1 do
    if obstacles[trail].leg then step:addRoute(obstacles[trail].leg, true) end
  end
  for _, leg in ipairs(obstacles[last].sideLegs or { obstacles[last].leg }) do
    step:addRoute(leg, true)
  end
  return step
end

--Lights only the enemies standing within the zone - only way I could reasonably only highlight enemies before barriers, especially since there are randomized spawns in some spots
---@class UndercityAreaNpcStep: NpcStep
---@field areas Zone[]
local AreaNpcStep = setmetatable({}, { __index = NpcStep })
AreaNpcStep.__index = AreaNpcStep

function AreaNpcStep:_onCoords(coord)
  local source = RegionMap.isRegion() and RegionMap.toSource(coord) or coord
  for _, area in ipairs(self.areas) do
    if area:contains(source) then return true end
  end
  return false
end

--Switches between 'go charge a pad' and 'go kill Zammy'
---@class UndercityZamorakCapped: Requirement
---@field broken VarRequirement
---@field pads VarRequirement[]
---@field vars Requirement
local ZamorakCapped = setmetatable({}, { __index = Requirement })
ZamorakCapped.__index = ZamorakCapped

---@return UndercityZamorakCapped
function ZamorakCapped:new()
  local r = Requirement.new(self, "Zamorak capped")
  r.broken = VarRequirement:new("ACTIVITY_PROGRESS_BAR_EXTENSION_INFO_BOX_1_VALUE", 0, ">=")
  r.pads = {}
  for pad = 1, runePads do
    r.pads[pad] = VarRequirement:new("EGWD_ZAMORAK_BOSS_RUNE_" .. pad .. "_STATE_PL", 1)
  end
  r.vars = Logic.AND(r.broken, table.unpack(r.pads))
  return r
end

function ZamorakCapped:_check()
  local charged = 0
  for _, pad in ipairs(self.pads) do
    charged = charged + (tonumber(pad.value) or 0)
  end
  return charged < #self.pads and charged <= (tonumber(self.broken.value) or 0)
end

function ZamorakCapped:register()
  Requirement.register(self)
  self.vars:register()
end

function ZamorakCapped:unregister()
  Requirement.unregister(self)
  self.vars:unregister()
end

--This tries to keep track of when the player needs to pop to Infernus for a little chat with a channeler
---@class UndercityChannelerOwed: UndercityZamorakCapped
---@field quest table
---@field seen boolean?
local ChannelerOwed = setmetatable({}, { __index = ZamorakCapped })
ChannelerOwed.__index = ChannelerOwed

function ChannelerOwed:new(quest)
  local r = ZamorakCapped.new(self) --[[@as UndercityChannelerOwed]]
  r.quest = quest
  return r
end

function ChannelerOwed:_check()
  local broken = tonumber(self.broken.value) or 0
  local inInfernus, alive = self.quest.inInfernus:check(), self.quest.infernusChannelerAlive:check()
  if broken == 0 or (self.seen and inInfernus and not alive) then
    Progress.save(self.quest.questConfigName, "undercity-channelers", broken)
    self.seen = false
  end
  if inInfernus and alive then self.seen = true end
  return broken > (Progress.get(self.quest.questConfigName, "undercity-channelers") or 0)
end

--An obstacle can only be looked at from close by, so the furthest one seen cleared is saved
---@class UndercityObstacleCleared: Requirement
---@field order integer
---@field quest string
---@field obstacle table
---@field inSight DistanceRequirement
---@field goneAt integer? the frame it was first seen gone
local ObstacleCleared = setmetatable({}, { __index = Requirement })
ObstacleCleared.__index = ObstacleCleared

---@param order integer
---@param quest string
---@return UndercityObstacleCleared
function ObstacleCleared:new(order, quest)
  local r = Requirement.new(self, "Obstacle cleared")
  r.order, r.quest, r.obstacle = order, quest, obstacles[order]
  r.inSight = DistanceRequirement:new("Obstacle in sight", r.obstacle.tile, r.obstacle.sightRange or barrierSightRange)
  return r
end

local function standsOn(tile)
  for _, barrier in ipairs(Nearby.locs(barriers)) do
    if Nearby.isAt(barrier, tile) then return true end
  end
  return false
end

function ObstacleCleared:_check()
  local furthest = Progress.get(self.quest, "undercity-cleared") or 0
  local player = self.inSight:playerCoord()
  local obstacle = self.obstacle
  local goneAt, now = self.goneAt, Requirement.tick()
  self.goneAt = nil
  --false while the instance is still loading
  local loaded = Coords.resolve(obstacle.tile) ~= nil
  if loaded and player ~= nil and player.level == obstacle.tile.level and self.inSight:check() then
    local standing = standsOn(obstacle.tile)
    if obstacle.alsoTile ~= nil and obstacle.oneDownIsEnough then
      standing = standing and standsOn(obstacle.alsoTile)
    elseif obstacle.alsoTile ~= nil then
      standing = standing or standsOn(obstacle.alsoTile)
    end
    if not standing then self.goneAt = goneAt or now end
    if standing and self.order == 1 then
      furthest = 0
    elseif not standing and now - self.goneAt >= goneFrames and furthest >= self.order - 1 then
      furthest = math.max(furthest, self.order)
    end
    Progress.save(self.quest, "undercity-cleared", furthest)
  end
  return furthest >= self.order
end

function ObstacleCleared:isDirty()
  self.inSight:isDirty()
  return Requirement.isDirty(self)
end

local Undercity = {}

function Undercity.setup(self)
  self.undercity = Zone:new(wp(1600, 1536, 0), wp(1724, 1790, 0))
  self.streets = Zone:new(wp(1600, 1536, 0), wp(1724, 1627, 0))
  self.wasteland = Zone:new(wp(1503, 1549, 0), wp(1582, 1594, 0))
  self.arena = Zone:new(wp(1472, 1664, 0), wp(1599, 1791, 0))
  self.infernus = Zone:new(wp(1503, 1615, 0), wp(1584, 1659, 0))
  self.prisonGround = Zone:new(wp(1671, 1628, 0), wp(1719, 1662, 0))
  self.prisonFirst = Zone:new(wp(1671, 1628, 1), wp(1719, 1662, 1))
  self.prisonSecond = Zone:new(wp(1671, 1628, 2), wp(1719, 1662, 2))
  self.scaffolding = Zone:new(wp(1670, 1628, 1), wp(1673, 1629, 1))
  self.jail = Zone:new(wp(1671, 1652, 1), wp(1678, 1661, 1))
  self.jailCorridor = Zone:new(wp(1679, 1652, 1), wp(1703, 1656, 1))
  self.northCells = Zone:new(wp(1680, 1628, 1), wp(1709, 1632, 1))
  self.cellsCorridor = Zone:new(wp(1708, 1634, 1), wp(1709, 1647, 1))
  self.stairsRoom = Zone:new(wp(1697, 1645, 1), wp(1709, 1655, 1))
  self.secondFloorCells = Zone:new(wp(1691, 1654, 2), wp(1703, 1661, 2))
  self.cathedral = Zone:new(wp(1641, 1694, 0), wp(1687, 1727, 0))
  self.cathedralFloor = Zone:new(wp(1641, 1694, 0), wp(1687, 1712, 0))

  self.inUndercity = ZoneRequirement:new({ self.undercity, self.prisonFirst, self.prisonSecond })
  self.inWasteland = ZoneRequirement:new(self.wasteland)
  self.inArena = ZoneRequirement:new({ self.arena, self.infernus })
  self.inInfernus = ZoneRequirement:new(self.infernus)
  self.onPrisonGround = ZoneRequirement:new(self.prisonGround)
  self.onPrisonFirst = ZoneRequirement:new(self.prisonFirst)
  self.onPrisonSecond = ZoneRequirement:new(self.prisonSecond)
  self.onScaffolding = ZoneRequirement:new(self.scaffolding)
  self.inStreets = ZoneRequirement:new(self.streets)
  self.beforeScaffolding = ZoneRequirement:new({ self.streets, self.prisonGround, self.prisonFirst, self.prisonSecond, self.scaffolding })
  self.jailBarrierStanding = LocRequirement:new("Jail barrier", barriers):addCoords({ loc.jailBarrier.loc })
  self.cellsBarrierStanding = LocRequirement:new("Cells barrier", barriers):addCoords({ loc.cellsBarrier.loc })
  self.secondFloorBarrierStanding = LocRequirement:new("Second floor barrier", barriers):addCoords({ loc.secondFloorBarrier.loc })
  self.stairsBarrierStanding = LocRequirement:new("Stairs barrier", barriers):addCoords({ loc.stairsBarrier.loc })
  self.mefisInJail = NpcRequirement:new("Mefis in his corner", npc.mefis.id, self.jail)
  self.mefisInCells = NpcRequirement:new("Mefis in the north cells", npc.mefis.id, self.northCells)
  self.mefisUpstairs = NpcRequirement:new("Mefis on the second floor", npc.mefis.id, self.prisonSecond)
  self.mefisDownstairs = NpcRequirement:new("Mefis on the ground floor", npc.mefis.id, self.prisonGround)
  self.eternaFighting = NpcRequirement:new("Eterna", npc.eterna.id, self.cathedralFloor)
  self.demonsOut = NpcRequirement:new("Chaos Demon Savages", npc.chaosDemonSavage.id, self.cathedral)
  self.channellersAlive = NpcRequirement:new("Chaos witch channellers", npc.channellers.id, self.arena)
  self.infernusChannelerAlive = NpcRequirement:new("Chaos witch channeler", npc.infernusChanneler.id, self.infernus)

  local cleared = {}
  local clear = {}
  for order, obstacle in ipairs(obstacles) do
    cleared[obstacle.name] = ObstacleCleared:new(order, self.questConfigName)
    if obstacle.text then
      clear[obstacle.name] = drawTrail(AreaNpcStep:new(self, obstacle.text, obstacle.enemies or everyEnemy), obstacle.name)
      clear[obstacle.name].areas = obstacle.areas
    end
  end

  self.teleportToPrison = LocStep:new(
    self,
    "Right-click Teleport on the entrance treasure chest and pick Avernic Prison.",
    loc.entranceChest.id,
    loc.entranceChest.loc
  )
    :addCoords(loc.entranceChest.loc)
    :setRightClick()
    :addDialogStep("Avernic Prison")
  self.teleportToChurch = LocStep:new(
    self,
    "Right-click Teleport on the entrance treasure chest and pick Church of Chaos.",
    loc.entranceChest.id,
    loc.entranceChest.loc
  )
    :addCoords(loc.entranceChest.loc)
    :setRightClick()
    :addDialogStep("Church of Chaos.")
  self.teleportToZamorak =
    LocStep:new(self, "Right-click Teleport on the entrance treasure chest and pick Zamorak.", loc.entranceChest.id, loc.entranceChest.loc)
      :addCoords(loc.entranceChest.loc)
      :setRightClick()
      :addDialogStep("Zamorak.")
  self.climbPrisonStairs = LocStep:new(
    self,
    "Climb the stairs in the prison.<br><br>This is a checkpoint. You can bank and get right back to here.",
    loc.prisonStairs.id,
    loc.prisonStairs.loc
  )
    :addCoords(loc.prisonStairs.loc)
    :addRoute(route.chestToPrisonStairs, true)
  self.clearJailCorridor =
    AreaNpcStep:new(self, "Kill every enemy in the corridor to lower the magic barrier in front of Mefis, the Jailer.", everyEnemy)
      :addRoute(route.stairsTopToBarrier12, true)
  self.clearJailCorridor.areas = { self.jailCorridor }
  self.killMefisInJail = NpcStep:new(self, "Kill Mefis, the Jailer. He teleports away when hurt.", npc.mefis.id, loc.mefisCorner.loc)
    :addRoute(route.stairsTopToBarrier12, true)
    :addRoute(route.barrier12ToMefisCorner, true)
  self.clearStairsRoom = AreaNpcStep:new(self, "Kill enemies until the magic barrier at the stairs up lowers.", everyEnemy)
    :addRoute(route.mefisCornerToStairsBarrier, true)
  self.clearStairsRoom.areas = { self.stairsRoom }
  self.climbToSecondFloor = LocStep:new(self, "Climb to the prison's second floor.", loc.firstFloorStairsUp.id, loc.firstFloorStairsUp.loc)
    :addCoords(loc.firstFloorStairsUp.loc)
    :addRoute(route.mefisCornerToStairsBarrier, true)
    :addRoute(route.stairsBarrierToSecondFloorStairs, true)
  self.clearSecondFloor = AreaNpcStep:new(self, "Kill every enemy on the second floor to lower the magic barrier.", everyEnemy)
    :addRoute(route.secondFloorStairsToBarrier14, true)
  self.clearSecondFloor.areas = { self.secondFloorCells }
  self.killMefisUpstairs = NpcStep:new(self, "Kill Mefis, the Jailer. He teleports away when hurt.", npc.mefis.id, loc.mefisUpstairs.loc)
    :addRoute(route.barrier14ToMefisUpstairs, true)
  self.leaveSecondFloor = LocStep:new(self, "Go back down to the first floor.", loc.secondFloorStairs.id, loc.secondFloorStairs.loc)
    :addCoords(loc.secondFloorStairs.loc)
    :addRoute(route.mefisUpstairsToSecondFloorStairs, true)
  self.clearCellsCorridor = AreaNpcStep
    :new(self, "Kill every enemy behind the magic barrier in the north-east of the first floor.", everyEnemy)
    :addRoute(route.secondFloorStairsToBarrier15, true)
  self.clearCellsCorridor.areas = { self.cellsCorridor }
  self.killMefisInCells =
    NpcStep:new(self, "Kill Mefis, the Jailer in the north cells. He teleports away when hurt.", npc.mefis.id, loc.mefisCell.loc)
      :addRoute(route.secondFloorStairsToBarrier15, true)
      :addRoute(route.barrier15ToMefisSpot2, true)
  self.descendToMefis = LocStep:new(self, "Go down to the ground floor.", loc.firstFloorStairsDown.id, loc.firstFloorStairsDown.loc)
    :addCoords(loc.firstFloorStairsDown.loc)
    :addRoute(route.mefisSpot2ToStairsDown, true)
  self.killMefisDownstairs =
    NpcStep:new(self, "Kill Mefis, the Jailer in the west of the prison's ground floor.", npc.mefis.id, loc.mefisDownstairs.loc)
      :addRoute(route.stairsBottomToMefisSpot3, true)
  self.climbOntoScaffolding =
    LocStep
      :new(self, "Cross the scaffolding in the south-west corner of the first floor.", loc.upperScaffolding.id, loc.upperScaffolding.loc)
      :addCoords(loc.upperScaffolding.loc)
      :addRoute(route.stairsTopToBarrier13, true)
      :addRoute(route.barrier13ToScaffolding, true)
  self.descendScaffolding = LocStep:new(self, "Climb down the scaffolding.", loc.lowerScaffolding.id, loc.lowerScaffolding.loc)
    :addCoords(loc.lowerScaffolding.loc)
  self.pullWestLever = drawTrail(
    LocStep:new(self, "Pull the lever behind the west magic barrier.", loc.westLever.id, loc.westLever.loc):addCoords(loc.westLever.loc),
    "westLever"
  )
  self.pullEastLever = drawTrail(
    LocStep:new(self, "Pull the lever behind the east magic barrier.", loc.eastLever.id, loc.eastLever.loc):addCoords(loc.eastLever.loc),
    "eastLever"
  )
  self.enterCathedralPortal = LocStep
    :new(
      self,
      "Enter the portal in the cathedral. If the miniboss hasn't been killed yet, this starts the fight.<br><br>This is a checkpoint. You can bank and get right back to here.",
      loc.cathedralPortal.id,
      loc.cathedralPortal.loc
    )
    :addCoords(loc.cathedralPortal.loc)
    :addRoute(route.eastLeverToPortal, true)
  self.killEterna = NpcStep:new(self, "Kill Eterna, Ritual Leader.", npc.eterna.id)
  self.killDemons = NpcStep:new(self, "Kill the Chaos Demon Savages to bring Eterna back.", npc.chaosDemonSavage.id)
  self.enterArenaPortal = LocStep:new(self, "Enter the portal to Zamorak's arena.", loc.arenaPortal.id, loc.arenaPortal.loc)
    :addCoords(loc.arenaPortal.loc)
    :addRoute(route.barrier20ToPortal, true)
  self.killChannellers = NpcStep:new(
    self,
    "Kill the six chaos witch channellers around the arena. Killing the last one starts the boss encounter.<br><br>This is a checkpoint. You can bank and get right back to here.",
    npc.channellers.id
  )
  self.finishZamorak = NpcStep:new(self, "Kill Zamorak, Lord of Chaos.", npc.zamorak.id)
  self.killInfernusChanneler = NpcStep:new(self, "Kill the chaos witch channeler.", npc.infernusChanneler.id, npc.infernusChanneler.loc)
  self.leaveInfernus = WidgetStep:new(
    self,
    "Use the extra action button to return to the arena.",
    { id.Component.TOPLEVEL_V2_EXTRA_ACTION_BUTTON__CLICK_LAYER }
  )

  self.clearStreets =
    ConditionalStep:new(self, clear.barrier11, "Clear the magic barriers through the streets and the prison's ground floor.")
  for order = 1, streetBarriers - 1 do
    local name = obstacles[order].name
    self.clearStreets:addStep(Logic.NOT(cleared[name]), clear[name])
  end
  self.huntMefis = ConditionalStep:new(self, self.climbPrisonStairs, "Kill Mefis, the Jailer in the prison.")
    :addStep(Logic.AND(self.onPrisonGround, self.mefisDownstairs), self.killMefisDownstairs)
    :addStep(Logic.AND(self.onPrisonFirst, self.mefisDownstairs), self.descendToMefis)
    :addStep(Logic.AND(self.onPrisonSecond, self.secondFloorBarrierStanding), self.clearSecondFloor)
    :addStep(Logic.AND(self.onPrisonSecond, self.mefisUpstairs), self.killMefisUpstairs)
    :addStep(self.onPrisonSecond, self.leaveSecondFloor)
    :addStep(
      Logic.AND(self.onPrisonFirst, Logic.NOT(self.mefisInJail), Logic.NOT(self.jailBarrierStanding), self.stairsBarrierStanding),
      self.clearStairsRoom
    )
    :addStep(Logic.AND(self.onPrisonFirst, self.mefisUpstairs), self.climbToSecondFloor)
    :addStep(Logic.AND(self.onPrisonFirst, self.mefisInJail, self.jailBarrierStanding), self.clearJailCorridor)
    :addStep(Logic.AND(self.onPrisonFirst, self.mefisInJail), self.killMefisInJail)
    :addStep(Logic.AND(self.onPrisonFirst, self.mefisInCells, self.cellsBarrierStanding), self.clearCellsCorridor)
    :addStep(Logic.AND(self.onPrisonFirst, self.mefisInCells), self.killMefisInCells)
    :addStep(Logic.AND(self.onPrisonFirst, self.jailBarrierStanding), self.clearJailCorridor)
    :addStep(Logic.AND(self.onPrisonFirst, self.secondFloorBarrierStanding), self.climbToSecondFloor)
    :addStep(Logic.AND(self.onPrisonFirst, self.cellsBarrierStanding), self.clearCellsCorridor)
    :addStep(self.onPrisonFirst, self.descendToMefis)
    :addStep(self.inStreets, self.teleportToPrison)
  self.crossScaffolding = ConditionalStep:new(self, clear.hunter, "Cross the prison's scaffolding and clear the way to the church.")
    :addStep(self.onScaffolding, self.descendScaffolding)
    :addStep(self.onPrisonFirst, self.climbOntoScaffolding)
    :addStep(self.onPrisonSecond, self.leaveSecondFloor)
    :addStep(self.onPrisonGround, self.climbPrisonStairs)
    :addStep(Logic.AND(self.inStreets, cleared.sage), self.teleportToZamorak)
    :addStep(Logic.AND(self.inStreets, cleared.eastLever), self.teleportToChurch)
    :addStep(self.inStreets, self.teleportToPrison)
  self.clearChurch = ConditionalStep:new(self, self.enterCathedralPortal, "Lower the ward barriers and kill Eterna in the Church of Chaos.")
    :addStep(Logic.NOT(cleared.westChurch), clear.westChurch)
    :addStep(Logic.NOT(cleared.westLever), self.pullWestLever)
    :addStep(Logic.NOT(cleared.eastChurch), clear.eastChurch)
    :addStep(Logic.NOT(cleared.eastLever), self.pullEastLever)
    :addStep(self.demonsOut, self.killDemons)
    :addStep(self.eternaFighting, self.killEterna)
  self.clearWasteland = ConditionalStep:new(self, self.enterArenaPortal, "Fight through the Infernal Wasteland to Zamorak's arena.")
    :addStep(Logic.NOT(cleared.denizen), clear.denizen)
    :addStep(Logic.NOT(cleared.sage), clear.sage)
  self.defeatZamorak = ConditionalStep:new(self, self.finishZamorak, "Defeat Zamorak, Lord of Chaos.")
  self.escapeTomb = {}
  for rune, runeId in ipairs(tombRunes) do
    self.escapeTomb[rune] = LocStep:new(self, "Walk into the rune that matches the one above your head.", runeId):setMaxDistance(80)
    local assigned = VarRequirement:new("EGWD_ZAMORAK_BOSS_INFERNUS_ASSIGNED_RUNE_ID", rune)
    self.defeatZamorak:addStep(Logic.AND(self.inInfernus, assigned), self.escapeTomb[rune])
  end
  self.defeatZamorak
    :addStep(Logic.AND(self.inInfernus, self.infernusChannelerAlive), self.killInfernusChanneler)
    :addStep(self.inInfernus, self.leaveInfernus)
    :addStep(self.channellersAlive, self.killChannellers)
  self.chargePad = LocStep:new(self, "Stand on a rune pad you haven't charged yet, at the edge of the arena.", loc.unchargedPad.id)
    :setMaxDistance(60)
  self.enterInfernus =
    WidgetStep:new(self, "Use the extra action button to enter Infernus.", { id.Component.TOPLEVEL_V2_EXTRA_ACTION_BUTTON__CLICK_LAYER })
  local capped = ZamorakCapped:new()
  self.defeatZamorak:addStep(Logic.AND(capped, ChannelerOwed:new(self)), self.enterInfernus)
  self.defeatZamorak:addStep(capped, self.chargePad)

  return {
    inUndercity = self.inUndercity,
    inWasteland = self.inWasteland,
    inArena = self.inArena,
    streetsCleared = Logic.AND(cleared.barrier1, cleared.barrier11),
    mefisKilled = cleared.mefis,
    churchReached = cleared.hunter,
    beforeScaffolding = self.beforeScaffolding,
    clearStreets = self.clearStreets,
    huntMefis = self.huntMefis,
    crossScaffolding = self.crossScaffolding,
    clearChurch = self.clearChurch,
    clearWasteland = self.clearWasteland,
    defeatZamorak = self.defeatZamorak,
  }
end

function Undercity.encounters()
  return {
    Combat:new("Dark wizard", npc.darkWizard.id, 114),
    Combat:new("Dark wizard elder", npc.darkWizardElder.id, 123),
    Combat:new("Hellhound", npc.hellhound.id, 104),
    Combat:new("Pyrefiend", npc.pyrefiend.id, 113),
    Combat:new("Waterfiend", npc.waterfiend.id, 111),
    Combat:new("Zamorakian cultist", { npc.cultistWoman.id, npc.cultistMan.id }, 116),
    Combat:new("Monk of Chaos", { npc.monkOfChaos.id, npc.monkOfChaosWoman.id }, 124),
    Combat:new("War priest of chaos", npc.warPriest.id, 137),
    Combat:new("War priestess of chaos", npc.warPriestess.id, 137),
    Combat:new("Zamorakian ritual keeper", npc.ritualKeeper.id, 107),
    Combat:new("Zamorakian hunter", npc.hunter.id, 114),
    Combat:new("Zamorakian hound master", npc.houndMaster.id, 123),
    Combat:new("Chaos witch mender", npc.mender.id, 109),
    Combat:new("Chaos witch lifeweaver", npc.lifeweaver.id, 115),
    Combat:new("Chaos witch apprentice", npc.apprentice.id, 121),
    Combat:new("Chaos witch", npc.chaosWitch.id, 141),
    Combat:new("Chaos witch magus", npc.magus.id, 157),
    Combat:new("Greater demon pyromancer", npc.pyromancer.id, 132),
    Combat:new("Greater demon savage", npc.savage.id, 133),
    Combat:new("Greater demon sage", npc.sage.id, 146),
    Combat:new("Mefis, the Jailer", npc.mefis.id, 130),
    Combat:new("Eterna, Ritual Leader", npc.eterna.id, 139),
    Combat:new("Chaos Demon Savage", npc.chaosDemonSavage.id, 141),
    Combat:new("Denizen of Infernus", npc.denizen.id, 127),
    Combat:new("Chaos witch channeller", npc.channellers.id, 143),
    Combat:new("Chaos witch channeler", npc.infernusChanneler.id, 147),
    Combat:new("Zamorak, Lord of Chaos", npc.zamorak.id, 10000),
  }
end

return Undercity
