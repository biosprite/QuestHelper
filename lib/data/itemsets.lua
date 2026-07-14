-- Shared, named item sets and groups. Referenced by name (a string) from
-- quest itemsRequired/recommended, inside oneOf/allOf or as a top-level entry:
--
--   itemsRequired = { "blackKnightsFortressDisguise", { id = 995, name = "Coins" } }
--   { oneOf = { "fullBlack", "fullDagonHai" }, name = "..." }
--
-- A "set" is all pieces (allOf); a "group" is any-one-of several sets (oneOf) and
-- may reference other names. The engine (questspec.itemReqOf) resolves a string to
-- its definition and recurses, so a reference behaves exactly like the inlined JSON.
-- ItemSets.expand(def) rebuilds the fully-inlined JSON for tooling/export.

local Sets = {}

-- sets (allOf: every piece required) ---------------------------------------
Sets.bronzeIronDisguise = {
  allOf = {
    { id = 1139, name = "Bronze med helm" },
    { id = 1101, name = "Iron chainbody" },
  },
  name = "Bronze med helm and iron chainbody",
}

Sets.fullBlack = {
  allOf = {
    { id = 1165, name = "Black full helm" },
    { id = 1125, name = "Black platebody" },
    { id = 1077, name = "Black platelegs" },
  },
  name = "Full black set (all variants, incl. trimmed/gold/heraldic)",
}

Sets.fullEliteBlack = {
  allOf = {
    { id = 14494, name = "Elite black full helm" },
    { id = 14492, name = "Elite black platebody" },
    { id = 14490, name = "Elite black platelegs" },
  },
  name = "Full elite black set",
}

Sets.fullDagonHai = {
  allOf = {
    { id = 14499, name = "Dagon'hai hat" },
    { id = 14497, name = "Dagon'hai robe top" },
    { id = 14501, name = "Dagon'hai robe bottom" },
  },
  name = "Dagon'hai robes",
}

Sets.blackKnightCaptain = {
  allOf = {
    { id = 28912, name = "Black Knight captain's helm" },
    { id = 28913, name = "Black Knight captain's cuirass" },
    { id = 28914, name = "Black Knight captain's gown" },
  },
  name = "Black Knight captain's outfit",
}

-- skilling / teleport outfits (allOf: the full outfit is needed to work) ----
Sets.masterArchaeologyOutfit = {
  allOf = {
    { id = 49941, name = "Master archaeologist's hat" },
    { id = 49942, name = "Master archaeologist's jacket" },
    { id = 49943, name = "Master archaeologist's trousers" },
    { id = 49944, name = "Master archaeologist's gloves" },
    { id = 49945, name = "Master archaeologist's boots" },
  },
  name = "Master archaeologist's outfit",
}

Sets.natureSentinelOutfit = {
  allOf = {
    { id = 39745, name = "Nature's sentinel helm" },
    { id = 39746, name = "Nature's sentinel chest" },
    { id = 39747, name = "Nature's sentinel trunks" },
    { id = 39748, name = "Nature's sentinel branch" },
    { id = 39749, name = "Nature's sentinel boots" },
  },
  name = "Nature's sentinel outfit",
}

Sets.darkmeyerOutfit = {
  allOf = {
    { id = 21571, name = "Darkmeyer hood" },
    { id = 21572, name = "Darkmeyer torso" },
    { id = 21573, name = "Darkmeyer trousers" },
    { id = 21574, name = "Darkmeyer boots" },
  },
  name = "Darkmeyer outfit",
}

Sets.mournerOutfit = {
  allOf = {
    { id = 6065, name = "Mourner top" },
    { id = 6066, name = "Mourner trousers" },
    { id = 6068, name = "Mourner gloves" },
    { id = 6069, name = "Mourner boots" },
    { id = 6070, name = "Mourner cloak" },
  },
  name = "Mourner outfit",
}

Sets.builderOutfit = {
  allOf = {
    { id = 10863, name = "Builder's shirt" },
    { id = 10864, name = "Builder's trousers" },
    { id = 10865, name = "Builder's boots" },
  },
  name = "Builder's outfit",
}

Sets.cultistOutfit = {
  allOf = {
    { id = 53233, name = "Cultist robe top" },
    { id = 53234, name = "Cultist robe bottom" },
    { id = 53235, name = "Cultist robe hood" },
  },
  name = "Cultist outfit",
}

-- groups (oneOf: any one of the referenced sets) ---------------------------
Sets.blackKnightsFortressDisguise = {
  oneOf = {
    "bronzeIronDisguise",
    "fullBlack",
    "fullEliteBlack",
    "fullDagonHai",
    "blackKnightCaptain",
  },
  name = "Any set of equipment that allows access to the Black Knights' Fortress",
}

-- expand(def): return the fully-inlined JSON for a def or a "name" ref,
-- recursively replacing string references inside oneOf/allOf. Use for tooling /
-- JSON export so a reference "returns the json in place".
local function expand(def)
  if type(def) == "string" then return expand(Sets[def] or { name = def }) end
  if type(def) ~= "table" then return def end
  local expanded = {}
  for key, value in pairs(def) do
    if (key == "oneOf" or key == "allOf") and type(value) == "table" then
      local members = {}
      for index = 1, #value do
        members[index] = expand(value[index])
      end
      expanded[key] = members
    else
      expanded[key] = value
    end
  end
  return expanded
end

-- flat name -> def lookup via __index; helpers (expand) live on the outer table
return setmetatable({ expand = expand }, { __index = Sets })
