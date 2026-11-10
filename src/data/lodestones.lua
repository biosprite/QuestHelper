---@class Lodestone
---@field name string
---@field x integer
---@field z integer
---@field var string the varbit that unlocks it
---@field atLeast integer? the value the var has to reach, 1 when not given
---@field sprite integer its unlocked icon on the lodestone network

---@class Lodestones
---@field list Lodestone[]
local Lodestones = {}

-- tiles from the cache's placements
Lodestones.AlKharid = { name = "Al Kharid", x = 3296, z = 3184, var = "THAS_ACTIVE_AL_KHARID" }
Lodestones.Anachronia = { name = "Anachronia", x = 5430, z = 2338, var = "DINO_BASE_CAMP_BUILDING_TIER_LODESTONE" }
Lodestones.Ardougne = { name = "Ardougne", x = 2633, z = 3348, var = "THAS_ACTIVE_ARDOUGNE" }
Lodestones.Ashdale = { name = "Ashdale", x = 2473, z = 2708, var = "THAS_ACTIVE_ASHDALE" }
Lodestones.BanditCamp = { name = "Bandit Camp", x = 3213, z = 2954, var = "DESERTTREASURE", atLeast = 15 }
Lodestones.Burthorpe = { name = "Burthorpe", x = 2898, z = 3544, var = "THAS_ACTIVE_BURTHORPE" }
Lodestones.Canifis = { name = "Canifis", x = 3516, z = 3515, var = "THAS_ACTIVE_CANIFIS" }
Lodestones.Catherby = { name = "Catherby", x = 2810, z = 3449, var = "THAS_ACTIVE_CATHERBY" }
Lodestones.CityOfUm = { name = "City of Um", x = 1082, z = 1767, var = "THAS_ACTIVE_CITYOFUM" }
Lodestones.DraynorVillage = { name = "Draynor Village", x = 3104, z = 3298, var = "THAS_ACTIVE_DRAYNOR" }
Lodestones.EaglesPeak = { name = "Eagles' Peak", x = 2365, z = 3479, var = "THAS_ACTIVE_EAGLES" }
Lodestones.Edgeville = { name = "Edgeville", x = 3066, z = 3505, var = "THAS_ACTIVE_EDGEVILLE" }
Lodestones.Falador = { name = "Falador", x = 2966, z = 3403, var = "THAS_ACTIVE_FALADOR" }
Lodestones.FortForinthry = { name = "Fort Forinthry", x = 3297, z = 3525, var = "PLAYER_FORT_LODESTONE" }
Lodestones.FremennikProvince = { name = "Fremennik Province", x = 2711, z = 3677, var = "THAS_ACTIVE_FREMENNIK" }
Lodestones.Karamja = { name = "Karamja", x = 2760, z = 3147, var = "THAS_ACTIVE_KARAMJA" }
Lodestones.Lumbridge = { name = "Lumbridge", x = 3232, z = 3221, var = "THAS_ACTIVE_LUMBRIDGE" }
Lodestones.LunarIsle = { name = "Lunar Isle", x = 2087, z = 3911, var = "LUNAR_QUEST_MAIN", atLeast = 190 }
Lodestones.Menaphos = { name = "Menaphos", x = 3215, z = 2716, var = "THAS_ACTIVE_MENAPHOS" }
Lodestones.Ooglog = { name = "Oo'glog", x = 2531, z = 2871, var = "THAS_ACTIVE_OOGLOG" }
Lodestones.PortSarim = { name = "Port Sarim", x = 3010, z = 3215, var = "THAS_ACTIVE_PORT_SARIM" }
Lodestones.Prifddinas = { name = "Prifddinas", x = 2207, z = 3360, var = "THAS_ACTIVE_PRIFDDINAS" }
Lodestones.SeersVillage = { name = "Seers' Village", x = 2688, z = 3482, var = "THAS_ACTIVE_SEERS" }
Lodestones.Taverley = { name = "Taverley", x = 2877, z = 3442, var = "THAS_ACTIVE_TAVERLEY" }
Lodestones.Tirannwn = { name = "Tirannwn", x = 2253, z = 3149, var = "THAS_ACTIVE_TIRRANWN" }
Lodestones.Varrock = { name = "Varrock", x = 3213, z = 3376, var = "THAS_ACTIVE_VARROCK" }
Lodestones.Wendlewick = { name = "Wendlewick", x = 3460, z = 1519, var = "THAS_ACTIVE_WENDLEWICK" }
Lodestones.Wilderness = { name = "Wilderness", x = 3142, z = 3635, var = "THAS_ACTIVE_WILDERNESS" }
Lodestones.Yanille = { name = "Yanille", x = 2528, z = 3094, var = "THAS_ACTIVE_YANILLE" }

-- icons the lodestone map shows once unlocked
Lodestones.Lumbridge.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_0
Lodestones.Varrock.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_1
Lodestones.Falador.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_2
Lodestones.Ardougne.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_3
Lodestones.Taverley.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_4
Lodestones.Burthorpe.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_5
Lodestones.Catherby.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_6
Lodestones.SeersVillage.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_7
Lodestones.PortSarim.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_8
Lodestones.DraynorVillage.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_9
Lodestones.Yanille.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_10
Lodestones.Edgeville.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_11
Lodestones.AlKharid.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_12
Lodestones.BanditCamp.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_13
Lodestones.LunarIsle.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_14
Lodestones.Canifis.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_15
Lodestones.EaglesPeak.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_16
Lodestones.Ooglog.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_17
Lodestones.FremennikProvince.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_18
Lodestones.Karamja.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_19
Lodestones.Tirannwn.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_20
Lodestones.Wilderness.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_21
Lodestones.Ashdale.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_22
Lodestones.Prifddinas.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_23
Lodestones.Menaphos.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_26
Lodestones.Anachronia.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_27
Lodestones.FortForinthry.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_28
Lodestones.CityOfUm.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_29
Lodestones.Wendlewick.sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_SMALL_30

local list = {} ---@type Lodestone[]
for _, l in pairs(Lodestones) do
  list[#list + 1] = l
end
-- fixed order for ties
table.sort(list, function(a, b) return a.name < b.name end)
Lodestones.list = list

---@param l Lodestone
---@return boolean
function Lodestones.unlocked(l)
  local v = var.VarPlayer[l.var]
  return v ~= nil and v.value >= (l.atLeast or 1)
end

---@param coord { x: integer, z: integer }
---@param onlyUnlocked boolean?
---@return Lodestone?
---@return number? distance
function Lodestones.nearestTo(coord, onlyUnlocked)
  local x, z = coord.x, coord.z

  -- instanced copies have no lodestone of their own
  if z >= 6400 then return nil end
  local best, bestD
  for _, l in ipairs(Lodestones.list) do
    if not onlyUnlocked or Lodestones.unlocked(l) then
      local d = math.max(math.abs(x - l.x), math.abs(z - l.z))
      if bestD == nil or d < bestD then
        best, bestD = l, d
      end
    end
  end
  return best, bestD
end

return Lodestones
