local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local IfaceWalk = require("src/render/ifacewalk")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local MAZE_ENTRANCE = wp(2505, 3191, 0)
local RAILING = wp(2515, 3161, 0)
local BOLREN = wp(2541, 3170, 0)
local MONTAI = wp(2523, 3208, 0)
local BALLISTA = wp(2507, 3209, 0)
local WALL = wp(2509, 3253, 0)
local LADDER = wp(2503, 3252, 0)
local CHEST = wp(2506, 3259, 1)
local WARLORD = wp(2456, 3301, 0)
local ELKOY = { id.NPC.ELKOY, id.NPC.ELKOY_2OPS, id.NPC.ELKOY_VILLAGE }
local BALLISTAS = { id.Loc.GNOME_AREA_IMP_GIANT_CROSSBOW, id.Loc.CATABOW }
local CHESTS = { id.Loc.CHESTCLOSED_KHAZARD, id.Loc.CHESTOPEN_KHAZARD }

local HANDS = "Less than my hands"
local HEAD = "More than my head"
local FEET = "Less than our feet"
local LEGS = "My legs and your legs"
local FINGERS = "Less than my fingers"
local ANSWER_COLOUR = "990000"

local function xIs(n) return "x = " .. n end

local RIDDLES = { { HANDS, xIs(1) }, { HEAD, xIs(2) }, { FEET, xIs(3) }, { LEGS, xIs(4) } }

local function writeAnswers(ifaces, answers)
  for _, iface in ipairs(ifaces) do
    IfaceWalk.walk(iface, function(comp)
      local text = comp.content
      if type(text) ~= "string" then return end
      for _, pair in ipairs(answers) do
        local phrase, answer = pair[1], pair[2]
        if text:lower():find(phrase:lower(), 1, true) and not text:find(ANSWER_COLOUR, 1, true) then
          pcall(function() comp.content = text .. " <col=" .. ANSWER_COLOUR .. ">" .. answer .. "</col>" end)
        end
      end
    end)
  end
end

local function showAnswers(step, ifaces, answers)
  local updateDetection = step.updateDetection
  function step:showAnswers() writeAnswers(ifaces, answers) end
  ---@return nil
  function step:updateDetection()
    updateDetection(self)
    self:showAnswers()
  end
  return step
end

local function xCoordinate(helper)
  local riddles = { helper.xIsOne, helper.xIsTwo, helper.xIsThree, helper.xIsFour }
  for x, told in ipairs(riddles) do
    if told:check() then return x end
  end
  return (helper.ballista.value or 0) + 1
end

local function aimTheBallista(helper, step)
  local updateDetection, activeText = step.updateDetection, step.getActiveText
  function step:aim()
    local x = xCoordinate(helper)
    self.dialogSteps = { string.format("%04d", x) }
    writeAnswers({ id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE }, { { "x-coordinate", xIs(x) } })
  end
  ---@return nil
  function step:updateDetection()
    updateDetection(self)
    self:aim()
  end
  function step:getActiveText() return activeText(self) .. " " .. xIs(xCoordinate(helper)) .. "." end
  return step
end

---@class TreeGnomeVillage: QuestHelper
local TreeGnomeVillage = QuestHelper:new("Tree Gnome Village", "TREE_GNOME_VILLAGE")

function TreeGnomeVillage:setupZones()
  self.maze = Zone:new(wp(2496, 3136, 0), wp(2558, 3199, 0))
  self.village = Zone:new(wp(2514, 3161, 0), wp(2546, 3176, 0))
  self.stronghold = Zone:new(wp(2500, 3251, 0), wp(2507, 3259, 0))
  self.strongholdUpstairs = Zone:new(wp(2500, 3251, 1), wp(2507, 3259, 1))
end

function TreeGnomeVillage:setupRequirements()
  self.logs = ItemRequirement:new("Logs", id.Obj.LOGS, 6):setHighlightInInventory(true)
  self.orb = ItemRequirement:new("Orb of protection", id.Obj.ORB_OF_PROTECTION):setHighlightInInventory(true)
  self.orbs = ItemRequirement:new("Orbs of protection", id.Obj.ORBS_OF_PROTECTION):setHighlightInInventory(true)

  self.itemReqs = { self.logs }

  self.inTheMaze = ZoneRequirement:new(self.maze, false, "In the maze")
  self.inTheVillage = ZoneRequirement:new(self.village, false, "In the village")
  self.inTheStronghold = ZoneRequirement:new(self.stronghold, false, "In the stronghold")
  self.upstairs = ZoneRequirement:new(self.strongholdUpstairs, false, "Upstairs in the stronghold")
  self.heightTold = DialogRequirement:new({ "I managed to get one" }, true, true)
  self.yTold = DialogRequirement:new({ "I have the position of the stronghold" }, true, true)
  self.xIsOne = DialogRequirement:new({ HANDS }, true, true)
  self.xIsTwo = DialogRequirement:new({ HEAD }, true, true)
  self.xIsThree = DialogRequirement:new({ FEET }, true, true)
  self.xIsFour = DialogRequirement:new({ LEGS }, true, true)
  self.xIsVague = DialogRequirement:new({ FINGERS }, true, true)
  self.xTold = Logic.OR(self.xIsOne, self.xIsTwo, self.xIsThree, self.xIsFour, self.xIsVague)
  self.warlordProvoked = DialogRequirement:new({ "you really think you stand a chance" }, true, true)

  self.heightBit = VarRequirement:new("GNOMETRACKER_H", 1)
  self.yBit = VarRequirement:new("GNOMETRACKER_Y", 1)
  self.xBit = VarRequirement:new("GNOMETRACKER_X", 1)
  self.ballista = VarRequirement:new("BALLISTA", 0)
  self.heightKnown = Logic.OR(self.heightBit, self.heightTold)
  self.yKnown = Logic.OR(self.yBit, self.yTold)
  self.xKnown = Logic.OR(self.xBit, self.xTold)
end

local function throughTheMaze(self, inTheVillage)
  local s = ConditionalStep:new(self, self.walkToTheMaze)
  s:addStep(self.inTheVillage, inTheVillage)
  s:addStep(self.inTheMaze, self.squeezeIntoTheVillage)
  return s
end

function TreeGnomeVillage:setupSteps()
  self.walkToTheMaze = DetailedStep:new(
    self,
    "Walk to the north-west entrance of the Tree Gnome Village maze, north-west of the Yanille lodestone and round the outside of the hedges.",
    MAZE_ENTRANCE
  )
  self.squeezeIntoTheVillage = LocStep:new(
    self,
    "Follow the line through the maze and squeeze through the loose railing into the village.",
    id.Loc.TREEGNOMELOOSERAILING,
    RAILING
  ):addRoute(
    MAZE_ENTRANCE,
    wp(2512, 3191, 0),
    wp(2512, 3188, 0),
    wp(2532, 3188, 0),
    wp(2532, 3183, 0),
    wp(2529, 3183, 0),
    wp(2529, 3181, 0),
    wp(2523, 3181, 0),
    wp(2523, 3184, 0),
    wp(2520, 3184, 0),
    wp(2520, 3179, 0),
    wp(2514, 3179, 0),
    wp(2514, 3177, 0),
    wp(2527, 3177, 0),
    wp(2527, 3179, 0),
    wp(2529, 3179, 0),
    wp(2529, 3177, 0),
    wp(2531, 3177, 0),
    wp(2531, 3179, 0),
    wp(2533, 3179, 0),
    wp(2533, 3177, 0),
    wp(2544, 3177, 0),
    wp(2544, 3175, 0),
    wp(2549, 3175, 0),
    wp(2549, 3165, 0),
    wp(2545, 3165, 0),
    wp(2545, 3159, 0),
    wp(2550, 3159, 0),
    wp(2550, 3156, 0),
    wp(2548, 3156, 0),
    wp(2548, 3145, 0),
    wp(2539, 3145, 0),
    wp(2539, 3150, 0),
    wp(2542, 3150, 0),
    wp(2542, 3148, 0),
    wp(2544, 3148, 0),
    wp(2544, 3150, 0),
    wp(2545, 3150, 0),
    wp(2545, 3152, 0),
    wp(2544, 3152, 0),
    wp(2544, 3155, 0),
    wp(2519, 3155, 0),
    wp(2519, 3158, 0),
    wp(2515, 3158, 0),
    wp(2515, 3160, 0)
  )
  self.talkToBolren = NpcStep:new(self, "Talk to King Bolren by the spirit tree in the village.", id.NPC.KING_BOLREN, BOLREN)
    :addDialogStep("Can I help at all?")
    :addDialogStep("Accept Quest")
  self.startTheQuest = throughTheMaze(self, self.talkToBolren)

  self.talkToMontai = NpcStep:new(
    self,
    "Talk to Commander Montai in the trenches north of the maze, by the tortoises. Bring six logs.",
    id.NPC.COMMANDER_MONTAI,
    MONTAI,
    self.logs
  ):addDialogStep("Ok, I'll gather some wood.")
  self.giveMontaiTheLogs = NpcStep:new(self, "Give Commander Montai six logs.", id.NPC.COMMANDER_MONTAI, MONTAI, self.logs)
  self.talkToMontaiAgain = NpcStep:new(self, "Talk to Commander Montai again.", id.NPC.COMMANDER_MONTAI, MONTAI)
    :addDialogStep("I'll try my best.")

  self.talkToTheFirstTracker = NpcStep:new(
    self,
    "Talk to the first tracker gnome behind the biggest building in the north-west of the battlefield, for the height.",
    id.NPC.TRACKER1,
    wp(2501, 3261, 0)
  )
  self.talkToTheSecondTracker = NpcStep:new(
    self,
    "Talk to the second tracker gnome in the jail in the north-east of the battlefield, for the y-coordinate.",
    id.NPC.TRACKER2,
    wp(2524, 3257, 0)
  )
  self.talkToTheThirdTracker = showAnswers(
    NpcStep:new(
      self,
      "Talk to the third tracker gnome in the trees south of the first, for the x-coordinate. He is mad; his riddle is worked out for you.",
      id.NPC.TRACKER3,
      wp(2497, 3234, 0)
    ),
    { id.Interface.CHAT_V2_LEFT, id.Interface.CHAT_V3, id.Interface.CHAT_V3_OVERLAY },
    RIDDLES
  )
  self.fireTheBallista = aimTheBallista(
    self,
    LocStep:new(self, "Fire the ballista at the stronghold and enter the mad tracker's x-coordinate.", BALLISTAS, BALLISTA)
  )
  self.findTheCoordinates = ConditionalStep:new(self, self.fireTheBallista)
  self.findTheCoordinates:addStep(Logic.NOT(self.heightKnown), self.talkToTheFirstTracker)
  self.findTheCoordinates:addStep(Logic.NOT(self.yKnown), self.talkToTheSecondTracker)
  self.findTheCoordinates:addStep(Logic.NOT(self.xKnown), self.talkToTheThirdTracker)

  self.climbTheWall = LocStep:new(
    self,
    "Climb over the crumbled wall on the east side of the stronghold, the biggest building in the north-west. A Khazard commander attacks: fight or ignore him.",
    id.Loc.KHAZZACKLOWWALL,
    WALL
  )
  self.climbTheLadder = LocStep:new(self, "Climb the ladder.", id.Loc.LUC2_BF_LADDER_UP, LADDER)
  self.searchTheChest = LocStep:new(self, "Open and search the chest for the orb of protection.", CHESTS, CHEST)
  self.retrieveTheOrb = ConditionalStep:new(self, self.climbTheWall)
  self.retrieveTheOrb:addStep(self.upstairs, self.searchTheChest)
  self.retrieveTheOrb:addStep(self.inTheStronghold, self.climbTheLadder)

  self.askElkoyIn = NpcStep:new(self, "Talk to Elkoy outside the maze and let him guide you to the village.", ELKOY, MAZE_ENTRANCE)
    :addDialogStep("Yes please.")
  self.giveBolrenTheOrb = NpcStep:new(self, "Give King Bolren the orb of protection.", id.NPC.KING_BOLREN, BOLREN, self.orb)
    :addDialogStep("I will find the warlord and bring back the orbs.")
  self.returnTheOrb = ConditionalStep:new(self, self.askElkoyIn)
  self.returnTheOrb:addStep(self.inTheVillage, self.giveBolrenTheOrb)

  self.talkToTheWarlord = NpcStep:new(
    self,
    "Go north-west past the stronghold to the Khazard warlord, near the West Ardougne wall, and talk to him. Let him start the fight: attacking him first bugs the quest and the orbs are never given.",
    id.NPC.KHAZARD_WARLORD,
    WARLORD
  )
  self.killTheWarlord = NpcStep:new(
    self,
    "Kill the Khazard warlord. He is weak to air spells. The orbs of protection go straight into your backpack. If the fight was broken off, talk to him again rather than attacking.",
    id.NPC.KHAZARD_WARLORD,
    WARLORD
  )
  self.giveBolrenTheOrbs = NpcStep:new(self, "Give King Bolren the orbs of protection.", id.NPC.KING_BOLREN, BOLREN, self.orbs)
  self.returnTheOrbs = ConditionalStep:new(self, self.askElkoyIn)
  self.returnTheOrbs:addStep(self.inTheVillage, self.giveBolrenTheOrbs)

  self.fightTheWarlord = ConditionalStep:new(self, self.talkToTheWarlord)
  self.fightTheWarlord:addStep(self.orbs, self.returnTheOrbs)
  self.fightTheWarlord:addStep(self.warlordProvoked, self.killTheWarlord)

  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function TreeGnomeVillage:loadSteps()
  local steps = {}
  steps[0] = self.startTheQuest
  steps[1] = self.talkToMontai
  steps[2] = self.giveMontaiTheLogs
  steps[3] = self.talkToMontaiAgain
  steps[4] = self.findTheCoordinates
  steps[5] = self.retrieveTheOrb
  steps[6] = self.returnTheOrb
  steps[7] = self.fightTheWarlord
  steps[8] = self.returnTheOrbs
  steps[9] = self.questComplete

  return steps
end

function TreeGnomeVillage:getRequiredItems() return self.itemReqs end
function TreeGnomeVillage:getRecommendedItems() return {} end
function TreeGnomeVillage:getSkillRequirements() return {} end
function TreeGnomeVillage:getCombatRequirements() return {} end
function TreeGnomeVillage:getGeneralRequirements() return {} end

function TreeGnomeVillage:getSections()
  return {
    Section:new("Starting off", { self.walkToTheMaze, self.squeezeIntoTheVillage, self.talkToBolren }),
    Section:new("The battlefield", {
      self.talkToMontai,
      self.giveMontaiTheLogs,
      self.talkToMontaiAgain,
      self.talkToTheFirstTracker,
      self.talkToTheSecondTracker,
      self.talkToTheThirdTracker,
      self.fireTheBallista,
    }, { self.logs }),
    Section:new("The first orb", { self.climbTheWall, self.climbTheLadder, self.searchTheChest, self.askElkoyIn, self.giveBolrenTheOrb }),
    Section:new("The warlord", { self.talkToTheWarlord, self.killTheWarlord, self.giveBolrenTheOrbs, self.questComplete }),
  }
end

function TreeGnomeVillage:getRewards()
  return {
    Rewards:questPoints(2),
    Rewards:experience(SkillType.ATTACK, 11450),
    Rewards:item("Gnome amulet", 1, id.Obj.GNOME_AMULET),
    Rewards:new("Travel by spirit tree"),
  }
end

return TreeGnomeVillage
