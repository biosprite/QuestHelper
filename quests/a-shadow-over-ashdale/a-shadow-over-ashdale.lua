-- Tracked via ASH1_MAIN (varbit in ASH1_MAIN1, mask 0x7F), values 0 -> 100 in 5s.
local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local Zone = Coords.Zone

local C = CoordGrid.new

---@class AShadowOverAshdale : QuestHelper
local AShadowOverAshdale = QuestHelper:new("A Shadow over Ashdale", "ASH1")

---@return nil
function AShadowOverAshdale:setupRequirements()
  self.combatGear = Requirement:new("Combat gear")
    :setGearPreference("combat")
    :setTooltip("A Ranged or Magic weapon lets you fight Agoroth from a distance.")
  self.food = Requirement:new("Food"):setGearPreference("food")
  self.itemReqs = { self.combatGear }
end

function AShadowOverAshdale:setupZones()
  self.islandFirst = Zone:new(C(2, 55, 104, 47, 55), C(2, 57, 106, 10, 0))
  self.islandSecond = Zone:new(C(2, 54, 105, 38, 2), C(2, 55, 107, 48, 1))
  self.sewer = Zone:new(C(0, 64, 104, 47, 61), C(0, 66, 106, 6, 7))
  self.house = Zone:new(C(2, 55, 105, 21, 19), C(2, 55, 105, 28, 26))
  self.dungeon = Zone:new(C(0, 59, 104, 56, 56), C(0, 62, 107, 0, 40))
end

function AShadowOverAshdale:setupSteps()
  local gudrik = id.NPC.ASH1_GUDRIK

  local gudrikCoord = C(0, 47, 50, 21, 29)

  self.stepStart = NpcStep:new(self, "Talk to Gudrik, east of Gerrant's Fishy Business in Port Sarim.", gudrik, gudrikCoord)
    :addDialogStep("Ask about A Shadow over Ashdale.")

  self.stepTravel = NpcStep:new(self, "Bring combat equipment and food, then ask Gudrik to take you to Ashdale.", gudrik, gudrikCoord)
    :addRequirements(self.combatGear)
    :addRecommended(self.food)
    :addDialogStep("Can you take me to the island of Ashdale?")
    :addDialogStep("Ashdale by night")

  self.stepReturn = NpcStep:new(self, "Talk to Gudrik in Port Sarim to return to Ashdale.", gudrik, gudrikCoord)
    :addDialogStep("Can you take me to the island of Ashdale?")
    :addDialogStep("Ashdale by night")

  self.stepToDrain = LocStep:new(
    self,
    "Head north through the village. After Lucy's scene, enter the storm drain behind her house.",
    id.Loc.ASH1_DARKASH_SEWER_ENTRANCE,
    C(2, 55, 105, 56, 56)
  )

  self.stepSewer = LocStep:new(
    self,
    "Go through the sewer, killing or running past the crassians, and climb the ladder at the end.",
    id.Loc.ASH1_SEWER_NEXT,
    C(0, 64, 105, 48, 48)
  ):addDialogStep("Yes.")

  self.stepToHouse = LocStep:new(
    self,
    "Run west then south through Ashdale, through the gate and into the house.",
    { id.Loc.ASH1_DARKASH_FENCE_CLOSED, id.Loc.ASH1_2014_PLAYER_HOUSE_DOOR_CLOSED },
    C(2, 55, 105, 24, 24)
  )

  self.stepBust = LocStep:new(self, "Inspect the bust by the fireplace.", id.Loc.ASH1_DARKASH_LEVER_OFF)

  self.stepStairs = LocStep:new(self, "Climb down the staircase.", id.Loc.ASH1_DARKASH_CAVES_ENTRANCE, C(2, 55, 105, 16, 16))
    :addDialogStep("Yes.")

  self.condRoute = ConditionalStep:new(self, self.stepReturn, "Make your way through Ashdale.")
    :addStep(ZoneRequirement:new(self.house), self.stepStairs)
    :addStep(ZoneRequirement:new(self.islandSecond), self.stepToHouse)
    :addStep(ZoneRequirement:new(self.sewer), self.stepSewer)
    :addStep(ZoneRequirement:new(self.islandFirst), self.stepToDrain)

  self.condToDrain =
    ConditionalStep:new(self, self.condRoute, "Head north through the village; after Lucy's scene, enter the storm drain behind her house.")
      :addStep(ZoneRequirement:new(self.islandFirst), self.stepToDrain)
  self.condSewer =
    ConditionalStep
      :new(self, self.condRoute, "Go through the sewer, killing or running past the crassians, and climb the ladder at the end.")
      :addStep(ZoneRequirement:new(self.sewer), self.stepSewer)
  self.condToHouse =
    ConditionalStep
      :new(self, self.condRoute, "Run west then south through the gate, enter the house and inspect the bust by the fireplace.")
      :addStep(ZoneRequirement:new(self.house), self.stepBust)
  self.condStairs = ConditionalStep:new(self, self.condRoute, "Climb down the staircase revealed in the house.")
    :addStep(ZoneRequirement:new(self.house), self.stepStairs)

  do
    local function waterAt(coord) return LocRequirement:new(nil, id.Loc.ASH1_WATERPUZZLE_TANK_FULL):addCoords(coord):addRange(30) end

    self.condValves = ConditionalStep:new(
      self,
      DetailedStep:new(self, "Turn the valve on the filled barrel, following the water around the room."),
      "Work the valves to move the water along."
    )
      :addStep(
        ItemRequirement:new("Pitch", id.Obj.ASH1_PIPE),
        LocStep:new(
          self,
          "Repair the leaking pipe with the pitch.",
          { id.Loc.ASH1_WATERPUZZLE_PIPE_DAMAGED, id.Loc.ASH1_WATERPUZZLE_PIPE_LEAKING },
          C(0, 60, 105, 50, 34)
        ):addIcon(id.Obj.ASH1_PIPE)
      )
      :addStep(
        ItemRequirement:new("Valve wheel", 31252),
        LocStep:new(
          self,
          "Use the valve wheel on the socket of the dry central barrel.",
          id.Loc.ASH1_WATERPUZZLE_VALVE3_SOCKET,
          C(0, 60, 105, 45, 35)
        ):addIcon(31252)
      )
      :addStep(
        ItemRequirement:new("Valve wheels", { id.Obj.ASH1_WHEEL_OUTER, id.Obj.ASH1_WHEEL_INNER }, 2),
        DetailedStep:new(self, "Combine the valve inner wheel with the valve outer wheel.")
          :addRequirements(ItemRequirement:new("Valve inner wheel", id.Obj.ASH1_WHEEL_INNER):setHighlightInInventory())
          :addRequirements(ItemRequirement:new("Valve outer wheel", id.Obj.ASH1_WHEEL_OUTER):setHighlightInInventory())
      )
      :addStep(
        ItemRequirement:new("Valve outer wheel", id.Obj.ASH1_WHEEL_OUTER),
        ObjStep:new(self, "Pick up the valve inner wheel.", id.Obj.ASH1_WHEEL_INNER, C(0, 60, 105, 52, 32))
          :addRequirements(ItemRequirement:new("Valve inner wheel", id.Obj.ASH1_WHEEL_INNER))
      )
      :addStep(
        ItemRequirement:new("Valve inner wheel", id.Obj.ASH1_WHEEL_INNER),
        ObjStep:new(self, "Pick up the valve outer wheel.", id.Obj.ASH1_WHEEL_OUTER, C(0, 60, 105, 52, 41))
          :addRequirements(ItemRequirement:new("Valve outer wheel", id.Obj.ASH1_WHEEL_OUTER))
      )
      :addStep(
        VarRequirement:new("ASH1_PIPE_REPAIRED", 0, "==", "VarPlayer"),
        ObjStep:new(self, "Pick up the tin of pitch.", id.Obj.ASH1_PIPE, C(0, 60, 105, 52, 31))
          :addRequirements(ItemRequirement:new("Pitch", id.Obj.ASH1_PIPE))
      )
      :addStep(
        VarRequirement:new("ASH1_VALVE3_REPAIRED", 0, "==", "VarPlayer"),
        ObjStep:new(self, "Pick up the valve outer wheel.", id.Obj.ASH1_WHEEL_OUTER, C(0, 60, 105, 52, 41))
          :addRequirements(ItemRequirement:new("Valve outer wheel", id.Obj.ASH1_WHEEL_OUTER))
      )
      :addStep(
        waterAt(C(0, 60, 105, 47, 38)),
        LocStep:new(self, "Turn the first valve.", id.Loc.ASH1_WATERPUZZLE_VALVE1, C(0, 60, 105, 47, 39))
      )
      :addStep(
        waterAt(C(0, 60, 105, 43, 38)),
        LocStep:new(self, "Turn the second valve.", id.Loc.ASH1_WATERPUZZLE_VALVE2, C(0, 60, 105, 42, 38))
      )
      :addStep(
        waterAt(C(0, 60, 105, 45, 36)),
        LocStep:new(self, "Turn the third valve.", id.Loc.ASH1_WATERPUZZLE_VALVE3, C(0, 60, 105, 45, 35))
      )
      :addStep(
        waterAt(C(0, 60, 105, 43, 34)),
        LocStep:new(self, "Turn the fourth valve.", id.Loc.ASH1_WATERPUZZLE_VALVE4, C(0, 60, 105, 42, 34))
      )
      :addStep(
        waterAt(C(0, 60, 105, 47, 34)),
        LocStep:new(self, "Turn the fifth valve.", id.Loc.ASH1_WATERPUZZLE_VALVE5, C(0, 60, 105, 47, 33))
      )

    local puzzleHint = "Solve the water puzzle to open the door."

    self.stepPuzzle = PuzzleWrapperStep:new(
      self,
      ConditionalStep
        :new(
          self,
          self.condRoute,
          "Pick up the valve wheels and pitch, repair the pipe and socket, then turn the valves to move the water along and open the door."
        )
        :addStep(ZoneRequirement:new(self.dungeon), self.condValves),
      ConditionalStep:new(self, self.condRoute, puzzleHint):addStep(ZoneRequirement:new(self.dungeon), DetailedStep:new(self, puzzleHint))
    )
  end

  self.stepThroughDoor = DetailedStep:new(self, "Go through the opened door.", C(0, 60, 105, 55, 36))
  self.condDoor = ConditionalStep:new(self, self.condRoute, "Go through the opened door.")
    :addStep(ZoneRequirement:new(self.dungeon), self.stepThroughDoor)

  self.stepScouts = NpcStep:new(self, "Kill the 3 crassian scouts to open the door.", id.NPC.ASH1_SCOUT)
  self.condScouts = ConditionalStep:new(self, self.condRoute, "Kill the 3 crassian scouts to open the door onward.")
    :addStep(ZoneRequirement:new(self.dungeon), self.stepScouts)

  local leverText = "Wait for the crassian warrior to look away, then pull the lever to trap it. Being spotted just resets the attempt."
  self.stepLever1 = LocStep:new(self, leverText, id.Loc.ASH1_CAVE4_LEVER_OFF)
  self.stepLever2 = LocStep:new(self, leverText .. " Wait on the marked safe tile.", id.Loc.ASH1_CAVE4_LEVER_OFF, C(0, 61, 105, 48, 35))
    :addSafeTiles(C(0, 61, 105, 48, 26))
  self.stepLever3 = LocStep:new(self, leverText .. " Wait on the marked safe tile.", id.Loc.ASH1_CAVE4_LEVER_OFF, C(0, 61, 105, 54, 55))
    :addSafeTiles(C(0, 61, 105, 54, 45), C(0, 61, 105, 54, 55))
  self.stepLever4 = LocStep:new(self, leverText .. " Wait on the marked safe tile.", id.Loc.ASH1_CAVE4_LEVER_OFF, C(0, 61, 106, 30, 24))
    :addSafeTiles(C(0, 61, 106, 30, 24), C(0, 61, 106, 23, 33))
  self.condLever1 = ConditionalStep:new(
    self,
    self.condRoute,
    "Trap the first crassian warrior: wait for it to look away, then pull the lever. Being spotted resets the attempt."
  ):addStep(ZoneRequirement:new(self.dungeon), self.stepLever1)
  self.condLever2 =
    ConditionalStep
      :new(self, self.condRoute, "Trap the second crassian warrior: wait on the safe tile until it looks away, then pull the lever.")
      :addStep(ZoneRequirement:new(self.dungeon), self.stepLever2)
  self.condLever3 =
    ConditionalStep
      :new(self, self.condRoute, "Trap the third crassian warrior: wait on the safe tile until it looks away, then pull the lever.")
      :addStep(ZoneRequirement:new(self.dungeon), self.stepLever3)
  self.condLever4 =
    ConditionalStep
      :new(self, self.condRoute, "Trap the fourth crassian warrior: wait on the safe tile until it looks away, then pull the lever.")
      :addStep(ZoneRequirement:new(self.dungeon), self.stepLever4)

  self.stepBoardShip = DetailedStep:new(
    self,
    "Run west past the scouts - you don't need to fight them - and board the ship at the west end of the cavern, ready for a fight.",
    C(0, 60, 106, 33, 33),
    self.combatGear
  )
  self.condShip = ConditionalStep:new(
    self,
    self.condRoute,
    "Run west past the scouts - you don't need to fight them - and board the ship at the west end of the cavern, ready for a fight."
  ):addStep(ZoneRequirement:new(self.dungeon), self.stepBoardShip)

  self.stepBoss = NpcStep
    :new(
      self,
      "Kill the four tentacles, then Agoroth himself. Keep moving to avoid the water jets, and use Ranged or Magic from a distance if you can.",
      {
        id.NPC.ASH1_BOSS_TENTACLE_LEFT_A,
        id.NPC.ASH1_BOSS_TENTACLE_LEFT_B,
        id.NPC.ASH1_BOSS_TENTACLE_RIGHT_A,
        id.NPC.ASH1_BOSS_TENTACLE_RIGHT_B,
        id.NPC.ASH1_BOSS_FINAL,
      }
    )
    :addRequirements(self.combatGear)
    :addRecommended(self.food)

  self.condBoss = ConditionalStep
    :new(self, self.condRoute, "Kill the four tentacles, then Agoroth himself. Keep moving to avoid the water jets.")
    :addStep(ZoneRequirement:new(self.dungeon), self.stepBoss)

  self.stepReward = NpcStep:new(
    self,
    "Continue the dialogue after the fight, then talk to Lucy and choose Yes to sail home.",
    id.NPC.ASH1_LUCY,
    C(2, 39, 42, 6, 17)
  ):addDialogStep("Yes.")

  self.stepRewardGudrik = NpcStep:new(self, "Talk to Gudrik in Port Sarim for your reward.", gudrik, gudrikCoord)
    :addDialogStep("Ask about A Shadow over Ashdale.")
    :addDialogStep("Is there a reward?")

  self.condReward = ConditionalStep
    :new(self, self.stepRewardGudrik, "Sail home with Lucy, then talk to Gudrik in Port Sarim for your reward.")
    :addStep(NpcRequirement:new("Lucy is nearby", { id.NPC.ASH1_LUCY }), self.stepReward)
end

function AShadowOverAshdale:loadSteps()
  local steps = {}
  steps[0] = self.stepStart
  steps[5] = self.stepTravel
  steps[10] = self.condToDrain
  steps[15] = self.condSewer
  steps[20] = self.condToHouse
  steps[25] = self.condStairs
  steps[30] = self.stepPuzzle
  steps[35] = self.stepPuzzle
  steps[40] = self.condDoor
  steps[45] = self.condScouts
  steps[50] = self.condLever1
  steps[55] = self.condLever1
  steps[60] = self.condLever2
  steps[65] = self.condLever3
  steps[70] = self.condLever4
  steps[75] = self.condShip
  steps[80] = self.condShip
  steps[85] = self.condBoss
  steps[90] = self.stepReward
  steps[95] = self.condReward

  return steps
end

function AShadowOverAshdale:getCombatRequirements()
  return {
    Combat:new("Crassian scouts", id.NPC.ASH1_SCOUT),
    Combat:new("Tentacles", {
      id.NPC.ASH1_BOSS_TENTACLE_LEFT_A,
      id.NPC.ASH1_BOSS_TENTACLE_LEFT_B,
      id.NPC.ASH1_BOSS_TENTACLE_RIGHT_A,
      id.NPC.ASH1_BOSS_TENTACLE_RIGHT_B,
    }),
    Combat:new("Agoroth", id.NPC.ASH1_BOSS_FINAL),
  }
end

function AShadowOverAshdale:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function AShadowOverAshdale:getRecommendedItems() return { self.food } end

function AShadowOverAshdale:getSections()
  return {
    Section:new("Setting sail", { self.stepStart, self.stepTravel }, { self.combatGear }, { self.food }),
    Section:new("Ashdale by night", {
      self.condToDrain,
      self.condSewer,
      self.condToHouse,
      self.condStairs,
    }),
    Section:new("The smugglers' cavern", {
      self.stepPuzzle,
      self.condDoor,
      self.condScouts,
    }),
    Section:new("The crassian tunnels", {
      self.condLever1,
      self.condLever2,
      self.condLever3,
      self.condLever4,
    }),
    Section:new("Agoroth", {
      self.condShip,
      self.condBoss,
      self.stepReward,
      self.stepRewardGudrik,
    }, { self.combatGear }, { self.food }),
  }
end

function AShadowOverAshdale:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("300 Attack XP lamp", 1, id.Obj.ASH1_REWARD_ATTACK_LAMP),
    Reward:item("300 Strength XP lamp", 1, id.Obj.ASH1_REWARD_STRENGTH_LAMP),
    Reward:item("300 Defence XP lamp", 1, id.Obj.ASH1_REWARD_DEFENCE_LAMP),
    Reward:item("300 Constitution XP lamp", 1, id.Obj.ASH1_REWARD_CONSTITUTION_LAMP),
    Reward:item("Black pearl", 3, id.Obj.ASH1_REWARD_CONSUMABLE),
    Reward:new("Access to the weekly Agoroth battle"),
  }
end

return AShadowOverAshdale
