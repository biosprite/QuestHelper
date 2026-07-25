local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")

---@class BuyersAndCellars: QuestHelper
local BuyersAndCellars = QuestHelper:new("Buyers and Cellars", "BUYERS_AND_CELLARS")

function BuyersAndCellars:setupRequirements()
  local logs = ItemRequirement:new("Logs (can be obtained during quest)", id.Obj.LOGS)
  self.itemReqs = { logs }

  local thieving = SkillRequirement:new(SkillType.THIEVING, 5)
  self.skillReqs = { thieving }
end

function BuyersAndCellars:loadSteps()
  local steps = {}

  local darren = {
    id.NPC.THIGUI_GUILDMASTER,
    -- id.NPC.THIGUI_GM1,
    -- id.NPC.THIGUI_GM2,
    -- id.NPC.THIGUI_GM3,
    -- id.NPC.THIGUI_GM4,
  }

  do
    local default = DetailedStep:new(self, "Go to the Thieves' Guild north of the house with a furnace in Lumbridge")
    default:addTileMarker(CoordGrid.new(0, 50, 51, 23, 4))

    local cond = ConditionalStep:new(self, default, "Go to the Thieves' Guild and talk to Darren Lightfinger")

    local speakDarren = NpcStep:new(self, "Talk to Guildmaster Darren Lightfinger", darren)
    speakDarren:addDialogStep("What are you doing down here"):addDialogStep("And what is it you need done")
    cond:addStep(NPCRequirement:new("Darren Lightfinger", darren), speakDarren)

    steps[0] = cond
  end

  do
    local default = DetailedStep:new(self, "Started Buyers and Cellars and took Darren's first pickpocketing test")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("thigui_humble", 0, "<="), DetailedStep:new(self, "Main Buyers and Cellars path not started"))
    cond:addStep(VarRequirement:player("thigui_humble", 1, "<="), DetailedStep:new(self, "Accepted Darren's first assignment"))
    cond:addStep(VarRequirement:player("thigui_humble", 3, "<="), DetailedStep:new(self, "Heard Darren's first thieving test and advice"))
    cond:addStep(
      VarRequirement:player("thigui_humble", 5, "<="),
      DetailedStep:new(self, "Completed the opening test and need level 5 Thieving or a return visit")
    )
    cond:addStep(VarRequirement:player("thigui_humble", 7, "<="), DetailedStep:new(self, "Unlocked Darren's full plan for the chalice job"))
    cond:addStep(
      VarRequirement:player("thigui_humble", 10, "<="),
      DetailedStep:new(self, "Learned Robin knows who owns the stolen chalice")
    )
    cond:addStep(
      VarRequirement:player("thigui_humble", 15, "<="),
      DetailedStep:new(self, "Learned Father Urhney took the chalice into Lumbridge Swamp")
    )
    cond:addStep(
      VarRequirement:player("thigui_humble", 20, "<="),
      DetailedStep:new(self, "Worked out Father Urhney must be distracted before the key can be stolen")
    )
    cond:addStep(
      VarRequirement:player("thigui_humble", 22, "<="),
      DetailedStep:new(self, "Learned the fire distraction trick for Father Urhney's house")
    )
    cond:addStep(
      VarRequirement:player("thigui_humble", 25, "<="),
      DetailedStep:new(self, "Stole Urhney's key and can now take the golden chalice")
    )
    cond:addStep(
      VarRequirement:player("thigui_humble", 30, "<="),
      DetailedStep:new(self, "Delivered the golden chalice to Darren and closed the first job")
    )
    steps[5] = cond
  end
  steps[10] = DetailedStep:new(self, "Returned the golden chalice to Darren and finished Buyers and Cellars")
  do
    local default = DetailedStep:new(self, "Started From Tiny Acorns and took Darren's Urist job")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("thigui_acorns", 0, "<="), DetailedStep:new(self, "From Tiny Acorns not started"))
    cond:addStep(
      VarRequirement:player("thigui_acorns", 3, "<="),
      DetailedStep:new(self, "Received the Urist job and need to steal the toy baby dragon in Varrock market")
    )
    cond:addStep(
      VarRequirement:player("thigui_acorns", 6, "<="),
      DetailedStep:new(self, "Identified Urist's prized talisman as the distraction target")
    )
    cond:addStep(
      VarRequirement:player("thigui_acorns", 9, "<="),
      DetailedStep:new(self, "Stole Urist's talisman and can use it to distract him")
    )
    cond:addStep(
      VarRequirement:player("thigui_acorns", 10, "<="),
      DetailedStep:new(self, "Stole the toy baby dragon and can now demand the commissioned item")
    )
    cond:addStep(
      VarRequirement:player("thigui_acorns", 12, "<="),
      DetailedStep:new(self, "Collected Urist's banker's note refund and should return it with the toy dragon")
    )
    cond:addStep(
      VarRequirement:player("thigui_acorns", 15, "<="),
      DetailedStep:new(self, "Returned the refund and toy dragon to Darren and completed the second job")
    )
    steps[15] = cond
  end
  steps[20] = DetailedStep:new(self, "Returned the toy dragon and banker's note to Darren and finished From Tiny Acorns")
  do
    local default = DetailedStep:new(self, "Started Lost Her Marbles and began collecting flame fragments")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("thigui_farmershard", 5, "<="), DetailedStep:new(self, "Still missing some farmer flame fragments"))
    cond:addStep(VarRequirement:player("thigui_farmershard", 6, "<="), DetailedStep:new(self, "Collected all farmer flame fragments"))
    steps[25] = cond
  end
  steps[30] = DetailedStep:new(self, "Turned in the flame fragments and finished Lost Her Marbles")
  do
    local default = DetailedStep:new(self, "Started A Guild of Our Own and agreed to infiltrate the Guild Registry")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("thigui_ourown", 0, "<="), DetailedStep:new(self, "A Guild of Our Own not started"))
    cond:addStep(
      VarRequirement:player("thigui_ourown", 2, "<="),
      DetailedStep:new(self, "Darren is ready to brief you on infiltrating the Guild Registry in East Ardougne")
    )
    cond:addStep(
      VarRequirement:player("thigui_ourown", 5, "<="),
      DetailedStep:new(self, "Accepted the Guild Registry heist and need Darren's requirements")
    )
    cond:addStep(
      VarRequirement:player("thigui_ourown", 7, "<="),
      DetailedStep:new(self, "Learned you need a cosh, a lockpick, and Robin's help with a potion recipe")
    )
    cond:addStep(
      VarRequirement:player("thigui_ourown", 10, "<="),
      DetailedStep:new(self, "Got Robin's vial of stench recipe and need an activated potion for the heist")
    )
    cond:addStep(
      VarRequirement:player("thigui_ourown", 15, "<="),
      DetailedStep:new(self, "Used the setup to enter the Registry and can now rob the registrar for the clock key")
    )
    cond:addStep(
      VarRequirement:player("thigui_ourown", 20, "<="),
      DetailedStep:new(self, "Stole the cuckoo clock winding key from the registrar")
    )
    cond:addStep(
      VarRequirement:player("thigui_ourown", 22, "<="),
      DetailedStep:new(self, "Received the vault key from the guard and can now rob the vault")
    )
    cond:addStep(
      VarRequirement:player("thigui_ourown", 25, "<="),
      DetailedStep:new(self, "Stole the Guild Registry money and can now pay the fee with it")
    )
    cond:addStep(
      VarRequirement:player("thigui_ourown", 30, "<="),
      DetailedStep:new(self, "Paid the Registry with its own money and completed the Thieves' Guild caper line")
    )
    steps[35] = cond
  end
  steps[40] = DetailedStep:new(self, "Paid the Guild Registry with its own money and finished A Guild of Our Own")
  return steps
end

function BuyersAndCellars:getRequiredItems() return self.itemReqs end
function BuyersAndCellars:getSkillRequirements() return self.skillReqs end
function BuyersAndCellars:getRewards()
  return {
    Reward.experience("Thieving", 500),
    Reward.unlock("Access to the Thieves' guild and collect Hanky points"),
  }
end

return BuyersAndCellars
