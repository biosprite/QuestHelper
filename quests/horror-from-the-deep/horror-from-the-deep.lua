-- To reset:
-- !setvar HORRORQUEST 0
-- !setvar HORRORDOOR 0
-- !setvar HORRORBRIDGELEFT 0
-- !setvar HORRORBRIDGERIGHT 0
-- !setvar HORRORAGILITYKEY 0
-- !setvar HORRORLIGHTHOUSEENTRANCE 0
-- !setvar HORRORFIRE 0
-- !setvar HORRORWATER 0
-- !setvar HORROREARTH 0
-- !setvar HORRORAIR 0
-- !setvar HORRORSWORD 0
-- !setvar HORRORARROW 0
-- !setvar HORRORTAR 0
-- !setvar HORRORGLASS 0
-- !setvar HORRORLIGHT 0

local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

-- NPCs
local LARRISSA = wp(2507, 3634, 0)
local GUNNJORN = wp(2547, 3553, 0)
local JOSSIK = wp(2518, 4634, 0)
local DAGANNOTH = wp(2518, 4640, 0)

-- Locations
local OUTPOST_GATE = wp(2545, 3569, 0)
local AGILITY_PIPE = wp(2552, 3559, 0)
local PLANKS = wp(2552, 3576, 0)
local BRIDGE_WEST = wp(2596, 3608, 0)
local BRIDGE_EAST = wp(2597, 3608, 0)
local LIGHTHOUSE_DOOR = wp(2509, 3635, 0)
local STAIRS_GROUND = wp(2441, 4600, 0)
local STAIRS_FIRST = wp(2441, 4600, 1)
local STAIRS_SECOND = wp(2442, 4601, 2)
local MECHANISM = wp(2443, 4599, 2)
local BASEMENT_LADDER = wp(2444, 4604, 0)
local STRANGE_WALL = wp(2515, 4627, 1)
local EASTERN_WALL = wp(2516, 4627, 1)
local CAVE_LADDER = wp(2515, 4630, 1)

local DAGANNOTH_ID = id.NPC.HORROR_DAGANNOTH_JR4
-- The basalt rocks between the lighthouse causeway and the mainland, from north to south. Each
-- rock is its own loc and the player lands on its tile. `gap` is the tile, or the two corners of
-- the area, walked between the previous rock and this one.
local BASALT_ROCKS = {
  { id = id.Loc.HORROR_JUMPING_SPOT10, coord = wp(2514, 3619, 0) },
  { id = id.Loc.HORROR_JUMPING_SPOT9, coord = wp(2514, 3617, 0), gap = { wp(2514, 3618, 0) } },
  { id = id.Loc.HORROR_JUMPING_SPOT8, coord = wp(2514, 3615, 0), gap = { wp(2514, 3616, 0) } },
  { id = id.Loc.HORROR_JUMPING_SPOT7, coord = wp(2514, 3613, 0), gap = { wp(2514, 3614, 0) } },
  { id = id.Loc.HORROR_JUMPING_SPOT6, coord = wp(2516, 3611, 0), gap = { wp(2514, 3611, 0), wp(2515, 3612, 0) } },
  { id = id.Loc.HORROR_JUMPING_SPOT5, coord = wp(2518, 3611, 0), gap = { wp(2517, 3611, 0) } },
  { id = id.Loc.HORROR_JUMPING_SPOT4, coord = wp(2522, 3602, 0), gap = { wp(2518, 3603, 0), wp(2522, 3610, 0) } },
  { id = id.Loc.HORROR_JUMPING_SPOT3, coord = wp(2522, 3600, 0), gap = { wp(2522, 3601, 0) } },
  { id = id.Loc.HORROR_JUMPING_SPOT2, coord = wp(2522, 3597, 0), gap = { wp(2522, 3598, 0), wp(2522, 3599, 0) } },
  { id = id.Loc.HORROR_JUMPING_SPOT1, coord = wp(2522, 3595, 0), gap = { wp(2522, 3596, 0) } },
}
local OUTPOST_GATE_IDS = { id.Loc.BARBARIANGATEL, id.Loc.BARBARIANGATER }
-- The Dagannoth mother changes form, and with it her weakness
local MOTHER_IDS = {
  id.NPC.HORROR_DAGGANOTH_AIRA,
  id.NPC.HORROR_DAGGANOTH_AIRB,
  id.NPC.HORROR_DAGGANOTH_AIRC,
  id.NPC.HORROR_DAGGANOTH_AIR,
  id.NPC.HORROR_DAGGANOTH_WATER,
  id.NPC.HORROR_DAGGANOTH_EARTH,
  id.NPC.HORROR_DAGGANOTH_FIRE,
  id.NPC.HORROR_DAGGANOTH_MELEE,
  id.NPC.HORROR_DAGGANOTH_RANGED,
}

local NAILS_PER_SIDE = 30 -- each side of the bridge takes a plank and 30 nails
local BRIDGE_SIDES = 2

-- What the strange wall takes, one of each, in the order of the quick guide
local WALL_OFFERINGS = {
  { item = "Fire rune", text = "a fire rune", ids = id.Obj.FIRERUNE, var = "HORRORFIRE" },
  { item = "Air rune", text = "an air rune", ids = id.Obj.AIRRUNE, var = "HORRORAIR" },
  { item = "Water rune", text = "a water rune", ids = id.Obj.WATERRUNE, var = "HORRORWATER" },
  { item = "Earth rune", text = "an earth rune", ids = id.Obj.EARTHRUNE, var = "HORROREARTH" },
  { item = "Sword you don't mind losing", text = "a sword", category = id.Category.WEAPON_SHORTSWORD, var = "HORRORSWORD" },
  { item = "Arrow", text = "an arrow", category = id.Category.AMMO_ARROW, var = "HORRORARROW" },
}

---@class HorrorFromTheDeep: QuestHelper
local HorrorFromTheDeep = QuestHelper:new("Horror from the Deep", "HORROR_FROM_THE_DEEP")

function HorrorFromTheDeep:setupZones()
  self.mainland = Zone:new(wp(2496, 3520, 0), wp(2600, 3596, 0))
  self.outpostYard = Zone:new(wp(2546, 3560, 0), wp(2555, 3573, 0))
  self.agilityCourse = { Zone:new(wp(2529, 3542, 0), wp(2545, 3556, 0)), Zone:new(wp(2546, 3542, 0), wp(2555, 3559, 0)) }
  self.lighthouseGround = Zone:new(wp(2440, 4596, 0), wp(2449, 4605, 0))
  self.lighthouseFirst = Zone:new(wp(2440, 4596, 1), wp(2449, 4605, 1))
  self.lighthouseSecond = { Zone:new(wp(2440, 4596, 2), wp(2449, 4605, 2)), Zone:new(wp(2504, 3636, 2), wp(2513, 3645, 2)) }
  self.basement = Zone:new(wp(2506, 4610, 1), wp(2522, 4626, 1))
  self.behindWall = { Zone:new(wp(2513, 4627, 1), wp(2516, 4627, 1)), Zone:new(wp(2506, 4628, 1), wp(2522, 4635, 1)) }
  self.cave = Zone:new(wp(2506, 4627, 0), wp(2539, 4670, 0))
end

function HorrorFromTheDeep:setupRequirements()
  self.nails = ItemRequirement:new("Steel nails", id.Obj.NAILS, NAILS_PER_SIDE * BRIDGE_SIDES)
  self.nailsForSide = ItemRequirement:new("Steel nails", id.Obj.NAILS, NAILS_PER_SIDE)
  self.planks = ItemRequirement:new("Plank", id.Obj.WOODPLANK, BRIDGE_SIDES):setObtainableDuringQuest():setHighlightInInventory(true)
  self.plank = ItemRequirement:new("Plank", id.Obj.WOODPLANK):setObtainableDuringQuest():setHighlightInInventory(true)
  self.moltenGlass = ItemRequirement:new("Molten glass", id.Obj.MOLTEN_GLASS):setHighlightInInventory(true)
  self.swampTar = ItemRequirement:new("Swamp tar", id.Obj.SWAMP_TAR):setHighlightInInventory(true)
  self.offerings = {}
  for i, offering in ipairs(WALL_OFFERINGS) do
    local item = offering.category and ItemRequirement:category(offering.item, offering.category)
      or ItemRequirement:new(offering.item, offering.ids)
    self.offerings[i] = item:setHighlightInInventory(true)
  end
  self.itemReqs = {
    self.nails,
    self.nailsForSide,
    self.planks,
    self.plank,
    self.moltenGlass,
    self.swampTar,
    table.unpack(self.offerings),
  }

  self.combatGear =
    Requirement:new("Melee, ranged and magic gear, with runes for all four elemental spells. Necromancy doesn't hurt the Dagannoth mother.")
  self.food = Requirement:new("Food")
  self.prayer = Requirement:new("43 Prayer for Protect from Ranged")
  self.teleports = Requirement:new("Games necklace or Lighthouse teleport")
  self.itemRecs = { self.combatGear, self.food, self.prayer, self.teleports }

  self.skillReqs = { SkillRequirement:new(SkillType.AGILITY, 35, true) }

  self.key = ItemRequirement:new("Lighthouse key", id.Obj.HORROR_KEY)

  self.onMainland = ZoneRequirement:new(self.mainland)
  self.inOutpostYard = ZoneRequirement:new(self.outpostYard)
  self.inAgilityCourse = ZoneRequirement:new(self.agilityCourse)
  self.onRock, self.beforeRock = {}, {}
  local onAnyRock = {}
  for i, rock in ipairs(BASALT_ROCKS) do
    self.onRock[i] = ZoneRequirement:new(Zone:new(rock.coord, rock.coord))
    if i > 1 then onAnyRock[#onAnyRock + 1] = self.onRock[i] end
    if rock.gap then
      self.beforeRock[i] = ZoneRequirement:new(Zone:new(rock.gap[1], rock.gap[2]))
      onAnyRock[#onAnyRock + 1] = self.beforeRock[i]
    end
  end
  self.onRocks = Logic.OR(table.unpack(onAnyRock))
  self.inLighthouseGround = ZoneRequirement:new(self.lighthouseGround)
  self.inLighthouseFirst = ZoneRequirement:new(self.lighthouseFirst)
  self.inLighthouseSecond = ZoneRequirement:new(self.lighthouseSecond)
  self.inBasement = ZoneRequirement:new(self.basement)
  self.inCave = ZoneRequirement:new(self.cave)
  self.inBehindWall = ZoneRequirement:new(self.behindWall)

  self.westFixed = VarRequirement:new("HORRORBRIDGELEFT", 1)
  self.eastFixed = VarRequirement:new("HORRORBRIDGERIGHT", 1)
  self.bridgeFixed = Logic.AND(self.westFixed, self.eastFixed)
  self.nails:hideConditioned(self.westFixed)
  self.planks:hideConditioned(self.westFixed)
  self.nailsForSide:hideConditioned(Logic.NOT(self.westFixed), self.eastFixed)
  self.plank:hideConditioned(Logic.NOT(self.westFixed), self.eastFixed)
  self.needsPlanks = Logic.OR(
    Logic.AND(Logic.NOT(self.westFixed), Logic.NOT(self.planks)),
    Logic.AND(self.westFixed, Logic.NOT(self.eastFixed), Logic.NOT(self.plank))
  )
  self.gotKey = VarRequirement:new("HORRORAGILITYKEY", 1)
  -- Gunnjorn hands out a new key when the old one is lost
  self.hasKey = Logic.AND(self.gotKey, self.key)
  self.usedTar = VarRequirement:new("HORRORTAR", 1)
  self.usedGlass = VarRequirement:new("HORRORGLASS", 1)
  self.swampTar:hideConditioned(self.usedTar)
  self.moltenGlass:hideConditioned(self.usedGlass)
  self.offered = {}
  for i, offering in ipairs(WALL_OFFERINGS) do
    self.offered[i] = VarRequirement:new(offering.var, 1)
  end
  self.wallOpen = VarRequirement:new("HORRORDOOR", 1)
  self.dagannothNearby = NPCRequirement:exact("Dagannoth", DAGANNOTH_ID)
  self.motherNearby = NPCRequirement:exact("Dagannoth mother", MOTHER_IDS)
end

---@return Requirement[]
function HorrorFromTheDeep:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function HorrorFromTheDeep:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function HorrorFromTheDeep:getSkillRequirements() return self.skillReqs end

---@return CombatEncounter[]
function HorrorFromTheDeep:getCombatRequirements()
  return { Combat:new("Dagannoth", DAGANNOTH_ID, 100), Combat:new("Dagannoth mother", MOTHER_IDS, 84) }
end

---Leads across the basalt rocks one rock at a time, highlighting only the next one.
---@param text string
---@param owner Step The step shown in the sidebar for the way there
---@param southward boolean To the mainland, or back to the causeway
---@return ConditionalStep
function HorrorFromTheDeep:rockRoute(text, owner, southward)
  local jumps = {}
  for i, rock in ipairs(BASALT_ROCKS) do
    jumps[i] = LocStep:new(self, text, rock.id, rock.coord)
  end
  owner:addSubSteps(table.unpack(jumps))

  local route = ConditionalStep:new(self, southward and jumps[1] or jumps[#jumps])
  for i = 1, #BASALT_ROCKS do
    local next = southward and jumps[i + 1] or jumps[i - 1]
    if next then route:addStep(self.onRock[i], next) end
    if self.beforeRock[i] then route:addStep(self.beforeRock[i], southward and jumps[i] or jumps[i - 1]) end
  end
  return route
end

---@param step Step
---@param owner Step The step shown in the sidebar for the way there
---@return ConditionalStep
function HorrorFromTheDeep:viaBasement(step, owner)
  local enter = LocStep:new(self, "Enter the lighthouse.", id.Loc.HORROR_LIGHTHOUSE_DOORWAY, LIGHTHOUSE_DOOR)
  local downSecond = LocStep:new(self, "Go down the stairs of the lighthouse.", id.Loc.HORROR_LIGHTHOUSE_SPIRALSTAIRS_TOP, STAIRS_SECOND)
  local downFirst = LocStep:new(self, "Go down the stairs of the lighthouse.", id.Loc.HORROR_LIGHTHOUSE_SPIRALSTAIRS_MIDDLE, STAIRS_FIRST)
    :addDialogStep("Climb down")
  local ladder = LocStep:new(self, "Climb down the iron ladder to the lighthouse basement.", id.Loc.HORROR_LADDER_TOP, BASEMENT_LADDER)
  owner:addSubSteps(enter, downSecond, downFirst, ladder)

  return ConditionalStep:new(self, enter)
    :addStep(Logic.OR(self.inBasement, self.inBehindWall, self.inCave), step)
    :addStep(self.inLighthouseGround, ladder)
    :addStep(self.inLighthouseFirst, downFirst)
    :addStep(self.inLighthouseSecond, downSecond)
end

function HorrorFromTheDeep:setupSteps()
  -- Getting started
  self.talkToLarrissa =
    NpcStep
      :new(self, "Talk to Larrissa outside the lighthouse north of the Barbarian Outpost.", id.NPC.HORROR_GIRLFRIEND_PREQUEST, LARRISSA)
      :addDialogStep("With what?", "But how can I help?", "Accept Quest")

  -- Preparations
  local toMainlandText =
    "Jump across the basalt rocks south of Larrissa to the mainland. You can also teleport to the Barbarian Outpost with a games necklace."
  self.crossToMainland = Step:new(self, toMainlandText)
  self.jumpToMainland = self:rockRoute(toMainlandText, self.crossToMainland, true)
  self.enterOutpost = LocStep:new(self, "Go through the gate on the west side of the Barbarian Outpost.", OUTPOST_GATE_IDS, OUTPOST_GATE)
  self.enterCourse =
    LocStep:new(self, "Squeeze through the obstacle pipe into the agility course.", id.Loc.AGILITY_OBSTICAL_PIPE_BARBARIAN, AGILITY_PIPE)
  self.talkToGunnjorn =
    NpcStep:new(self, "Talk to Gunnjorn in the Barbarian Outpost agility course for the lighthouse key.", id.NPC.GUNNJORN, GUNNJORN)
      :addDialogStep("Talk about Horror from the Deep.")
  self.leaveCourse = LocStep:new(self, "Squeeze back through the obstacle pipe.", id.Loc.AGILITY_OBSTICAL_PIPE_BARBARIAN, AGILITY_PIPE)
  self.leaveOutpost = LocStep:new(self, "Go back out through the outpost gate.", OUTPOST_GATE_IDS, OUTPOST_GATE)
  self.getPlanks = ObjStep:new(self, "Pick up planks north of the Barbarian Outpost agility course.", id.Obj.WOODPLANK, PLANKS)
  local toCausewayText =
    "Jump back across the basalt rocks north of the outpost to the lighthouse causeway. You can also use a Lighthouse teleport."
  self.crossToCauseway = Step:new(self, toCausewayText)
  self.crossToCauseway:addSubSteps(self.getPlanks)
  self.jumpToCauseway = self:rockRoute(toCausewayText, self.crossToCauseway, false)
  self.fixWest = LocStep:parent(
    self,
    "Fix the broken bridge east of the lighthouse, past the crystal tree, with a plank and 30 steel nails.",
    id.Loc.HORROR_BROKEN_BRIDGE_LEFT,
    BRIDGE_WEST,
    self.planks,
    self.nails
  ):addIcon(id.Obj.WOODPLANK)
  self.fixEast = LocStep:parent(
    self,
    "Cross the bridge and fix the other side as well.",
    id.Loc.HORROR_BROKEN_BRIDGE_RIGHT,
    BRIDGE_EAST,
    self.plank,
    self.nailsForSide
  ):addIcon(id.Obj.WOODPLANK)
  self.unlockDoor =
    LocStep:new(self, "Unlock the lighthouse door with the key.", id.Loc.HORROR_LIGHTHOUSE_DOORWAY, LIGHTHOUSE_DOOR, self.key)

  local enterLighthouse = LocStep:new(self, "Enter the lighthouse.", id.Loc.HORROR_LIGHTHOUSE_DOORWAY, LIGHTHOUSE_DOOR)
  local upGround = LocStep:new(self, "Go up the stairs of the lighthouse.", id.Loc.HORROR_LIGHTHOUSE_SPIRALSTAIRS_BASE, STAIRS_GROUND)
  local upFirst = LocStep:new(self, "Go up the stairs of the lighthouse.", id.Loc.HORROR_LIGHTHOUSE_SPIRALSTAIRS_MIDDLE, STAIRS_FIRST)
    :addDialogStep("Climb up")
  self.useTar =
    LocStep:parent(self, "Repair the lighting mechanism with the swamp tar.", id.Loc.HORROR_LIGHTHOUSE_COG_BROKEN, MECHANISM, self.swampTar)
      :addIcon(id.Obj.SWAMP_TAR)
  self.useGlass = LocStep:parent(
    self,
    "Repair the lighting mechanism with the molten glass.",
    id.Loc.HORROR_LIGHTHOUSE_COG_BROKEN,
    MECHANISM,
    self.moltenGlass
  ):addIcon(id.Obj.MOLTEN_GLASS)
  self.lightMechanism = LocStep:parent(
    self,
    "Repair the lighting mechanism once more to light it with your tinderbox.",
    id.Loc.HORROR_LIGHTHOUSE_COG_BROKEN,
    MECHANISM
  )
  self.repairMechanism = Step:new(
    self,
    "Repair the lighting mechanism at the top of the lighthouse with the swamp tar and the molten glass, then light it.",
    self.swampTar,
    self.moltenGlass
  )
  self.repairMechanism:addSubSteps(self.useTar, self.useGlass, self.lightMechanism, enterLighthouse, upGround, upFirst)

  -- The battle
  self.offerSteps = {}
  for i, offering in ipairs(WALL_OFFERINGS) do
    local step =
      LocStep
        :new(self, formatStr("Use {} on the strange wall.", offering.text), id.Loc.HORROR_MID_RIGHT_DOOR, STRANGE_WALL, self.offerings[i])
        :addDialogStep("Yes")
    if offering.ids then step:addIcon(offering.ids) end
    self.offerSteps[i] = step
  end
  self.offerToWall = Step:new(
    self,
    "Use a fire, air, water and earth rune, a sword and an arrow on the strange wall in the lighthouse basement. Runes from a staff don't count."
  )
  self.offerToWall:addSubSteps(table.unpack(self.offerSteps))
  self.goThroughWall = LocStep:new(self, "Open the eastern strange wall, ready to fight.", id.Loc.HORROR_FAR_RIGHT_DOOR, EASTERN_WALL)
  self.climbToCave = LocStep:new(self, "Climb down the ladder behind the wall.", id.Loc.HORROR_LADDER_TOP2, CAVE_LADDER)
  self.talkToJossik = NpcStep:new(self, "Talk to Jossik.", id.NPC.HORROR_LIGHTHOUSEKEEEPER_INJURED, JOSSIK)
  self.killDagannoth = NpcStep:new(self, "Kill the dagannoth.", DAGANNOTH_ID, DAGANNOTH)
  self.talkToJossikAgain = NpcStep:new(self, "Talk to Jossik again.", id.NPC.HORROR_LIGHTHOUSEKEEEPER_INJURED, JOSSIK)
  self.killMother = NpcStep:new(
    self,
    "Kill the Dagannoth mother. She is only hurt by air spells while white, water spells while blue, earth spells while brown, fire spells while red, melee while orange and ranged while green.",
    MOTHER_IDS,
    DAGANNOTH
  )

  local toGunnjorn = ConditionalStep:new(self, self.jumpToMainland)
    :addStep(self.inAgilityCourse, self.talkToGunnjorn)
    :addStep(self.inOutpostYard, self.enterCourse)
    :addStep(self.onMainland, self.enterOutpost)

  local toBridge = ConditionalStep:new(self, self.fixWest)
    :addStep(self.inAgilityCourse, self.leaveCourse)
    :addStep(self.inOutpostYard, self.leaveOutpost)
    :addStep(Logic.AND(self.needsPlanks, self.onMainland), self.getPlanks)
    :addStep(self.needsPlanks, self.jumpToMainland)
    :addStep(Logic.OR(self.onMainland, self.onRocks), self.jumpToCauseway)
    :addStep(self.bridgeFixed, self.unlockDoor)
    :addStep(self.westFixed, self.fixEast)

  self.preparations = ConditionalStep:new(self, toGunnjorn):addStep(self.hasKey, toBridge)

  self.mechanismStage = ConditionalStep:new(self, enterLighthouse)
    :addStep(
      self.inLighthouseSecond,
      ConditionalStep:new(self, self.lightMechanism)
        :addStep(Logic.NOT(self.usedTar), self.useTar)
        :addStep(Logic.NOT(self.usedGlass), self.useGlass)
    )
    :addStep(self.inLighthouseFirst, upFirst)
    :addStep(self.inLighthouseGround, upGround)

  local wall = ConditionalStep:new(self, self.goThroughWall)
    :addStep(self.dagannothNearby, self.killDagannoth)
    :addStep(self.inCave, self.talkToJossik)
    :addStep(self.inBehindWall, self.climbToCave)
    :addStep(self.wallOpen, self.goThroughWall)
  for i, offered in ipairs(self.offered) do
    wall:addStep(Logic.NOT(offered), self.offerSteps[i])
  end
  self.wallStage = self:viaBasement(wall, self.offerToWall)

  self.motherStage = self:viaBasement(
    ConditionalStep:new(self, self.goThroughWall)
      :addStep(self.motherNearby, self.killMother)
      :addStep(self.inCave, self.talkToJossikAgain)
      :addStep(self.inBehindWall, self.climbToCave),
    self.goThroughWall
  )
end

---@return table<integer, Step>
function HorrorFromTheDeep:loadSteps()
  return {
    [0] = self.talkToLarrissa,
    [1] = self.preparations,
    [2] = self.mechanismStage,
    [3] = self.mechanismStage,
    [4] = self.wallStage,
    [5] = self.motherStage,
  }
end

---@return Section[]
function HorrorFromTheDeep:getSections()
  return {
    Section:new("Getting started", { self.talkToLarrissa }),
    Section:new("Preparations", {
      self.crossToMainland,
      self.enterOutpost,
      self.enterCourse,
      self.talkToGunnjorn,
      self.leaveCourse,
      self.leaveOutpost,
      self.crossToCauseway,
      self.fixWest,
      self.fixEast,
      self.unlockDoor,
      self.repairMechanism,
    }, { self.planks, self.plank, self.nails, self.nailsForSide, self.moltenGlass, self.swampTar }),
    Section:new("The battle", {
      self.offerToWall,
      self.goThroughWall,
      self.climbToCave,
      self.talkToJossik,
      self.killDagannoth,
      self.talkToJossikAgain,
      self.killMother,
    }, self.offerings, { self.combatGear, self.food, self.prayer }),
  }
end

---@return Reward[]
function HorrorFromTheDeep:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.MAGIC, 4662),
    Reward:experience(SkillType.STRENGTH, 4662),
    Reward:experience(SkillType.RANGED, 4662),
    Reward:new("A damaged god book of your choice, from Jossik on the first floor of the lighthouse"),
    Reward:new("The Dagannoth mother in the Dominion Tower"),
    Reward:new("Access to the Lighthouse Store and the dagannoth caves below the lighthouse"),
    Reward:new("Dagannoth as a Slayer assignment, with the Mask of the Dagannoth"),
  }
end

return HorrorFromTheDeep
