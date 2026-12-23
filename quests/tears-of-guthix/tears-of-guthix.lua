local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class TearsOfGuthix: QuestHelper
local TearsOfGuthix = QuestHelper:new("Tears Of Guthix", "TEARS_OF_GUTHIX")

---@return nil
function TearsOfGuthix:setupZones()
  self.junaRoom0 = Zone:new(wp(3205, 9484, 0), wp(3263, 9537, 0))
  self.junaRoom1 = Zone:new(wp(3205, 9484, 1), wp(3263, 9537, 1))
  self.junaRoom2 = Zone:new(wp(3205, 9484, 2), wp(3263, 9537, 2))
  self.swamp = Zone:new(wp(3133, 9534, 0), wp(3263, 9600, 0))
  self.rocks = Zone:new(wp(3209, 9486, 2), wp(3238, 9508, 2))
end

---@return nil
function TearsOfGuthix:setupRequirements()
  self.sapphireLantern = ItemRequirement:new("Sapphire lantern", id.Obj.TOG_SAPPHIRE_LANTERN_LIT, 1)
  self.chisel = ItemRequirement:new("Chisel", id.Obj.CHISEL, 1):includeToolBelt("TOOLBELT_CHISEL")
  self.anyPickaxe = ItemRequirement:new("Any pickaxe", {
    id.Obj.BRONZE_PICKAXE,
    id.Obj.IRON_PICKAXE,
    id.Obj.STEEL_PICKAXE,
    id.Obj.MITHRIL_PICKAXE,
    id.Obj.ADAMANT_PICKAXE,
    id.Obj.RUNE_PICKAXE,
    id.Obj.DRAGON_PICKAXE,
  })
    :includeWorn()
    :includeToolBelt("TOOLBELT_PICKAXE")
  self.tinderbox = ItemRequirement:new("Tinderbox", id.Obj.TINDERBOX, 1):includeToolBelt("TOOLBELT_TINDERBOX")
  self.ropePlaced = VarRequirement:new("SWAMP_CAVES_ROPED_ENTRANCE", 1, "==")
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE, 1):setConditionToHide(self.ropePlaced)
  self.togBowl = ItemRequirement:new("Stone bowl", id.Obj.TOG_BOWL, 1)
  self.magicStone = ItemRequirement:new("Magic stone", id.Obj.TOG_STONE, 1)
  self.inCavern = ZoneRequirement:new({ self.junaRoom0, self.junaRoom1, self.junaRoom2 })
  self.onRockLedge = ZoneRequirement:new(self.rocks)
  self.itemReqs = { self.rope, self.sapphireLantern, self.tinderbox, self.chisel, self.anyPickaxe }
  self.itemRecs = {}
end

---@return nil
function TearsOfGuthix:setupSteps()
  self.talkToJuna = LocStep:parent(self, "Talk to Juna.", id.Loc.TOG_JUNA, wp(3253, 9516, 2))
    :addCoords(wp(3253, 9516, 2))
    :addDialogStep("I'd like to talk about something else.", "Okay...")
  self.enterJunaRoom = LocStep:new(
    self,
    "Enter the tunnel in the southeast corner of the swamp caves. Avoid the marked tiles in front of holes in the wall.",
    id.Loc.TOG2012_IMP_CAVE_WALL_DOWN_ENTRANCE,
    wp(3225, 9541, 0)
  )
    :addCoords(wp(3225, 9541, 0))
    :addTiles({
      wp(3161, 9546, 0),
      wp(3162, 9573, 0),
      wp(3164, 9555, 0),
      wp(3198, 9553, 0),
      wp(3198, 9571, 0),
      wp(3215, 9559, 0),
    }, { colour = 0xFF3030, fill = 0x501010, cross = true, blocksRoute = true })
  self.enterSwamp = LocStep:parent(
    self,
    "Climb down the dark hole under the tree in Lumbridge Swamp.",
    id.Loc.TMF_GOBLIN_CAVE_ENTRANCE_MULTI,
    wp(3163, 3166, 0),
    self.sapphireLantern,
    self.chisel,
    self.anyPickaxe,
    self.tinderbox
  ):addCoords(wp(3163, 3166, 0))
  self.addRope = LocStep:parent(
    self,
    "Use a rope on the dark hole under the tree in Lumbridge Swamp, then climb down.",
    id.Loc.TMF_GOBLIN_CAVE_ENTRANCE_MULTI,
    wp(3163, 3166, 0),
    self.rope:copy():setHighlightInInventory(true),
    self.sapphireLantern,
    self.chisel,
    self.anyPickaxe,
    self.tinderbox
  )
    :addCoords(wp(3163, 3166, 0))
    :addIcon(id.Obj.ROPE)
    :setVisibleWhen(Logic.NOT(self.ropePlaced))
  self.getToJunaRoom = ConditionalStep:new(self, self.addRope)
    :addStep(ZoneRequirement:new(self.swamp), self.enterJunaRoom)
    :addStep(self.ropePlaced, self.enterSwamp)
  self.jumpDown =
    LocStep
      :new(self, "Jump down the cliff east of the rocks, then return to Juna.", id.Loc.GOBLIN_MINE2012_IMP_CHASM_JUMP_OP, wp(3237, 9498, 2))
      :addCoords(wp(3237, 9498, 2))
      :setVisibleWhen(self.onRockLedge)
  self.goTalkToJuna =
    ConditionalStep:new(self, self.getToJunaRoom):addStep(self.onRockLedge, self.jumpDown):addStep(self.inCavern, self.talkToJuna)
  self.talkToJunaToFinish =
    LocStep
      :parent(self, "Talk to Juna to give her the stone bowl and complete the quest.", id.Loc.TOG_JUNA, wp(3253, 9516, 2), self.togBowl)
      :addCoords(wp(3253, 9516, 2))
      :addDialogStep("I'd like to talk about something else.")
  self.craftBowl = DetailedStep:new(
    self,
    "Left-click the magic stone in your backpack to craft the stone bowl.",
    nil,
    self.chisel,
    self.magicStone:copy():setHighlightInInventory(true)
  )
  self.mineRock =
    LocStep:new(self, "Mine the marked rocks to get a magic stone.", id.Loc.TOG_BLUE_STONE_ROCKS3, wp(3227, 9500, 2), self.anyPickaxe)
      :allowMultipleHighlights(true)
      :addCoords({ wp(3227, 9499, 2), wp(3227, 9500, 2) })
  self.travelWithLightCreature = NpcStep:new(
    self,
    "Go back to the north of the cavern, then choose 'Travel across cavern' on a light creature while carrying your lit sapphire lantern.",
    id.NPC.TOG_LIGHT_CREATURE,
    wp(3231, 9526, 2),
    self.sapphireLantern
  )
  self.goGetRock = ConditionalStep:new(self, self.getToJunaRoom)
    :addStep(Logic.AND(self.togBowl, self.onRockLedge), self.jumpDown)
    :addStep(Logic.AND(self.togBowl, self.inCavern), self.talkToJunaToFinish)
    :addStep(self.magicStone, self.craftBowl)
    :addStep(self.onRockLedge, self.mineRock)
    :addStep(self.inCavern, self.travelWithLightCreature)
end

---@return table<integer, Step>
function TearsOfGuthix:loadSteps()
  return {
    [0] = self.goTalkToJuna,
    [1] = self.goGetRock,
  }
end

---@return Requirement[]
function TearsOfGuthix:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function TearsOfGuthix:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function TearsOfGuthix:getSkillRequirements()
  return {
    SkillRequirement:new(SkillType.FIREMAKING, 49, true),
    SkillRequirement:new(SkillType.CRAFTING, 20, false),
    SkillRequirement:new(SkillType.MINING, 20, false),
  }
end

---@return Requirement[]
function TearsOfGuthix:getGeneralRequirements() return { Requirement:new("43 Quest Points") } end

---@return Section[]
function TearsOfGuthix:getSections()
  return {
    Section:new("Making a bowl", {
      self.addRope,
      self.enterSwamp,
      self.enterJunaRoom,
      self.talkToJuna,
      self.travelWithLightCreature,
      self.mineRock,
      self.craftBowl,
      self.jumpDown,
      self.talkToJunaToFinish,
    }, { self.rope, self.sapphireLantern, self.tinderbox, self.chisel, self.anyPickaxe }, {}),
  }
end

---@return Reward[]
function TearsOfGuthix:getRewards()
  return { Reward:questPoints(1), Reward:experience(SkillType.CRAFTING, 1000), Reward:new("Access to Tears of Guthix") }
end

return TearsOfGuthix
