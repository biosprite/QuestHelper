local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Ozan3: QuestHelper
local Ozan3 = QuestHelper:new("The Jack of Spades", "ozan3")

function Ozan3:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Ozan3:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Emir Ali in Al Kharid palace")
  steps[5] = DetailedStep:new(self, "Talk to Emir Ali in Al Kharid Palace to see what this development with Menaphos is")
  steps[10] = DetailedStep:new(self, "Talk to Emir Ali in Al Kharid palace to see what my role in this is")
  steps[15] = DetailedStep:new(self, "Continue talking with Emir Ali in Al Kharid Palace about preparations")
  steps[20] = DetailedStep:new(self, "Headed to the roof of Al Kharid Palace and spoke to Osman")
  steps[25] = DetailedStep:new(self, "Ask Osman any questions I have about Menaphos")
  steps[30] = DetailedStep:new(self, "Talk to Grand Vizier Hassan on the roof of Al Kharid Palace, and tell him I am ready")
  steps[35] = DetailedStep:new(self, "The Pharaoh of Menaphos should have received our response by now, so Hassan and I should set off , from the roof of Al Kharid Palace . Hassan and I need to make our way to Menaphos on our magic carpets . Hassan has suggested we can do some sightseeing on our way, but if I wish to just get there quickly, I should talk to Hassan and he'll lead the way. We can land just outside of Menaphos's north gate .")
  steps[40] = DetailedStep:new(self, "I guess I should either talk to Hassan or knock and see who's home")
  steps[45] = DetailedStep:new(self, "Talk to Ambassador Jabari who is standing just inside Menaphos's north gate")
  steps[50] = DetailedStep:new(self, "Follow Jabari and Hassan to where our living quarters will be during our stay in Menaphos")
  steps[55] = DetailedStep:new(self, "She is who Hassan will predominantly be dealing with for this new trade deal")
  steps[60] = DetailedStep:new(self, "Talk to the guards to see if they saw where the Jack of Spades ran off to")
  steps[65] = DetailedStep:new(self, "Admiral Wadud suggested I locate Commander Akhomet of the Menaphite guard, to see if she has information on where this Jack of Spades might be. Akhomet is located at the entrance to Menaphos's Grand Pyramid .")
  steps[70] = DetailedStep:new(self, "Commander Akhomet suggested the Jack of Spades hides out in Menaphos's Worker district")
  steps[75] = DetailedStep:new(self, "Batal suggested I search the tombs beneath the city")
  steps[80] = DetailedStep:new(self, "The Jack of Spades revealed himself to be Ozan in disguise! I should ask him what he's playing at")
  steps[85] = DetailedStep:new(self, "Spoke to Ozan about why he so brazenly stole from Grand Vizier Ehsan, Admiral Wadud, Commander Akhomet and Batal")
  steps[90] = DetailedStep:new(self, "Return each of them to their owners in the four main districts of Menaphos")
  steps[95] = DetailedStep:new(self, "Now that I have returned all of the stolen items, I should return to my living")
  steps[100] = DetailedStep:new(self, "Completed quest")
  return steps
end

function Ozan3:getRequiredItems() return self.itemReqs end

return Ozan3
