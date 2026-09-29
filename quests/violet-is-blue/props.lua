---The twelve things Violet asks for during the prop hunt, and where each hides. Her var is a
---1-based index into this order, so the three lists line up and the order is the menu's.
local props = {}

local BED = { name = "under the bed", locs = { id.Loc.VIB2_BED_MULTI, id.Loc.XMAS18_QUEST_BED } }
local WARDROBE = { name = "in the wardrobe", locs = { id.Loc.VIB2_WARDROBE_MULTI, id.Loc.XMAS18_QUEST_WARDROBE } }
local TOYBOX = { name = "in the toybox", locs = { id.Loc.VIB2_TOYBOX_MULTI, id.Loc.XMAS18_QUEST_TOYBOX } }

---Every hiding place's locs in one list, for the step that lights all three.
props.LOCS = {}
for _, where in ipairs({ BED, WARDROBE, TOYBOX }) do
  for _, loc in ipairs(where.locs) do
    props.LOCS[#props.LOCS + 1] = loc
  end
end

props.ITEMS = {
  id.Obj.XMAS18_QUEST_PROP_HUNT_SOCKS,
  id.Obj.XMAS18_QUEST_PROP_HUNT_GIZMO,
  id.Obj.XMAS18_QUEST_PROP_HUNT_JAR,
  id.Obj.XMAS18_QUEST_PROP_HUNT_YOYO,
  id.Obj.XMAS18_QUEST_PROP_HUNT_LION,
  id.Obj.XMAS18_QUEST_PROP_HUNT_WITCHBOOK,
  id.Obj.XMAS18_QUEST_PROP_HUNT_MITTENS,
  id.Obj.XMAS18_QUEST_PROP_HUNT_UNICORN,
  id.Obj.XMAS18_QUEST_PROP_HUNT_CARVING,
  id.Obj.XMAS18_QUEST_PROP_HUNT_IRONFIGURE,
  id.Obj.XMAS18_QUEST_PROP_HUNT_SCARF,
  id.Obj.XMAS18_QUEST_PROP_HUNT_CLIMBINGBOOTS,
}

props.OPTIONS = {
  "Socks",
  "Weapon gizmo",
  "Empty jar",
  "Yo-yo",
  "Toy Lion",
  "'How to be a Witch' book",
  "Mittens",
  "Fluffy unicorn",
  "Wooden carving",
  "Iron figure",
  "Scarf",
  "Climbing boots",
}

props.SOURCE = {
  BED,
  BED,
  BED,
  BED,
  WARDROBE,
  WARDROBE,
  WARDROBE,
  WARDROBE,
  TOYBOX,
  TOYBOX,
  TOYBOX,
  TOYBOX,
}

return props
