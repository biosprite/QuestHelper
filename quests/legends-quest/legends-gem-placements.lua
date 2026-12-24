local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local wp = Coords.worldPoint

return {
  Sapphire = {
    Name = "Sapphire",
    Article = "a",
    Location = "south-east",
    Point = wp(2781, 9291, 0),
    ObjId = id.Obj.SAPPHIRE,
    Requirement = ItemRequirement:new("Sapphire", id.Obj.SAPPHIRE),
  },
  Emerald = {
    Name = "Emerald",
    Article = "an",
    Location = "west",
    Point = wp(2757, 9297, 0),
    ObjId = id.Obj.EMERALD,
    Requirement = ItemRequirement:new("Emerald", id.Obj.EMERALD),
  },
  Ruby = {
    Name = "Ruby",
    Article = "a",
    Location = "south-west",
    Point = wp(2767, 9289, 0),
    ObjId = id.Obj.RUBY,
    Requirement = ItemRequirement:new("Ruby", id.Obj.RUBY),
  },
  Diamond = {
    Name = "Diamond",
    Article = "a",
    Location = "south",
    Point = wp(2774, 9287, 0),
    ObjId = id.Obj.DIAMOND,
    Requirement = ItemRequirement:new("Diamond", id.Obj.DIAMOND),
  },
  Opal = {
    Name = "Opal",
    Article = "an",
    Location = "far west",
    Point = wp(2764, 9309, 0),
    ObjId = id.Obj.OPAL,
    Requirement = ItemRequirement:new("Opal", id.Obj.OPAL),
  },
  Jade = {
    Name = "Jade",
    Article = "a",
    Location = "north-east",
    Point = wp(2771, 9303, 0),
    ObjId = id.Obj.JADE,
    Requirement = ItemRequirement:new("Jade", id.Obj.JADE),
  },
  RedTopaz = {
    Name = "Red Topaz",
    Article = "a",
    Location = "east",
    Point = wp(2772, 9295, 0),
    ObjId = id.Obj.RED_TOPAZ,
    Requirement = ItemRequirement:new("Red Topaz", id.Obj.RED_TOPAZ),
  },
}
