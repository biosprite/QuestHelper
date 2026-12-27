local test = require("tests/harness")

local PET_CAT, BONES, STRENGTH_POTION, IRON_HELM_1 = 1561, 526, 113, 45910

test("an item param reads its cache value as the game type", function(t)
  local config = t.env.config
  local follower, potion = config.Param.FOLLOWER_NPC, config.Param.POTION_STRUCT

  local cat = config.Obj.FromID(PET_CAT)
  t:expect(cat:HasParam(follower), "the pet cat has a follower npc")
  local npc = cat:GetParamValue(follower)
  t:expect(npc.id == 768 and npc.typeName == "NPC", "the follower comes back as npc config 768")
  t:expect(config.Obj.FromID(STRENGTH_POTION):GetParamValue(potion).id == 346, "a potion struct comes back as struct 346")
end)

test("an item without the param reads the param's default", function(t)
  local config = t.env.config
  local bones = config.Obj.FromID(BONES)
  t:expect(not bones:HasParam(config.Param.FOLLOWER_NPC), "bones have no follower")
  t:expect(bones:GetParamValue(config.Param.FOLLOWER_NPC) == nil, "an npc param with no npc reads nil")
  t:expect(bones:GetParamValue(config.Param.SLAYER_FACEMASK) == 0, "an int param reads its default")
end)

test("an item param with no item reads the unknown item", function(t)
  local config = t.env.config
  local upgrade = config.Param.SMITHING_NEXT_UPGRADE
  local helm = config.Obj.FromID(IRON_HELM_1)
  t:expect(not helm:HasParam(upgrade), "iron stops at + 1")
  local unknown = helm:GetParamValue(upgrade)
  t:expect(unknown.id == -1 and unknown:GetParamValue(upgrade).id == -1, "item -1, whose own upgrade is item -1")
end)

test("a param with no item values in the fake says so", function(t)
  local config = t.env.config
  local ok, err = pcall(config.Obj.FromID(BONES).GetParamValue, config.Obj.FromID(BONES), config.Param.STABATTACK)
  t:expect(not ok and tostring(err):find("STABATTACK", 1, true), "reading an uncovered param names it")
end)
