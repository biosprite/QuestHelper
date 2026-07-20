---Small UI helpers shared by the panels.
---@class Util
local Util = {}

Util.LINE_H = 16
Util.FALLBACK_W = 200

function Util.wrap(text, maxChars)
  text = text or ""
  maxChars = (maxChars and maxChars > 4) and maxChars or 30
  if #text <= maxChars then return { text } end
  local out, line = {}, ""
  for word in text:gmatch("%S+") do
    if line == "" then
      line = word
    elseif #line + 1 + #word <= maxChars then
      line = line .. " " .. word
    else
      out[#out + 1] = line
      line = word
    end
  end
  if line ~= "" then out[#out + 1] = line end
  if #out == 0 then out[1] = "" end
  return out
end

function Util.maxChars(width)
  local w = (width and width > 20) and width or Util.FALLBACK_W
  return math.max(16, math.floor(w / 7))
end

local skillIcons = {
  [0] = { -- attack
    standardSprite = id.Sprite.STATICONS_0,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_0,
  },
  [1] = { --def
    standardSprite = id.Sprite.STATICONS_2,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_2,
  },
  [2] = { --strength
    standardSprite = id.Sprite.STATICONS_1,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_1,
  },
  [3] = { -- HP
    standardSprite = id.Sprite.STATICONS_6,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_6,
  },
  [4] = { -- ranged
    standardSprite = id.Sprite.STATICONS_3,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_3,
  },
  [5] = { -- prayer
    standardSprite = id.Sprite.STATICONS_4,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_4,
  },
  [6] = { -- magic
    standardSprite = id.Sprite.STATICONS_5,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_5,
  },
  [7] = { --cooking
    standardSprite = id.Sprite.STATICONS_15,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_15,
  },
  [8] = { -- wc
    standardSprite = id.Sprite.STATICONS_17,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_17,
  },
  [9] = { -- flecthing
    standardSprite = id.Sprite.STATICONS_11,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_11,
  },
  [10] = { --fishing
    standardSprite = id.Sprite.STATICONS_14,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_14,
  },
  [11] = { -- FM
    standardSprite = id.Sprite.STATICONS_16,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_16,
  },
  [12] = { -- Craft
    standardSprite = id.Sprite.STATICONS_10,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_10,
  },
  [13] = { -- smith
    standardSprite = id.Sprite.STATICONS_13,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_13,
  },
  [14] = { -- mining
    standardSprite = id.Sprite.STATICONS_12,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_12,
  },
  [15] = { -- herb
    standardSprite = id.Sprite.STATICONS_8,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_8,
  },
  [16] = { -- agil
    standardSprite = id.Sprite.STATICONS_7,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_7,
  },
  [17] = { -- thieving
    standardSprite = id.Sprite.STATICONS_9,
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_9,
  },
  [18] = { -- slay
    standardSprite = id.Sprite.STATICONS2_1,
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_1,
  },
  [19] = { -- farming
    standardSprite = id.Sprite.STATICONS2_3,
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_2,
  },
  [20] = { -- RC
    standardSprite = id.Sprite.STATICONS2_0,
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_0,
  },
  [21] = { -- Hunt
    standardSprite = id.Sprite.STATICONS2_5,
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_5,
  },
  [22] = { -- Construction
    standardSprite = id.Sprite.STATICONS2_6,
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_6,
  },
  [23] = { -- Summ
    standardSprite = id.Sprite.STATICONS2_7,
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_7,
  },
  [24] = { -- DG
    standardSprite = id.Sprite.STATICONS2_13,
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_13,
  },
  [25] = { -- Divi
    standardSprite = id.Sprite.STATICONS2_14,
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_14,
  },
  [26] = { -- inv
    standardSprite = id.Sprite.SKILL_ICON_INVENTION_25PX_0,
    largeSprite = id.Sprite.SKILL_ICON_INVENTION_52PX_0,
  },
  [27] = { --arch
    standardSprite = id.Sprite.SKILL_ICON_ARCHAEOLOGY_25PX_0,
    largeSprite = id.Sprite.SKILL_ICON_ARCHAEOLOGY_52PX_0,
  },
  [28] = { -- necro
    standardSprite = id.Sprite.SKILL_ICON_NECROMANCY_25PX_0,
    largeSprite = id.Sprite.SKILL_ICON_NECROMANCY_52PX_0,
  },
}

---@param id integer?
function Util.skillToSpriteId(id)
  if not id then return nil end
  return skillIcons[id] and skillIcons[id].largeSprite
end

return Util
