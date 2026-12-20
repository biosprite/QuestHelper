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
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_0,
  },
  [1] = { --def
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_2,
  },
  [2] = { --strength
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_1,
  },
  [3] = { -- HP
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_6,
  },
  [4] = { -- ranged
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_3,
  },
  [5] = { -- prayer
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_4,
  },
  [6] = { -- magic
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_5,
  },
  [7] = { --cooking
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_15,
  },
  [8] = { -- wc
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_17,
  },
  [9] = { -- flecthing
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_11,
  },
  [10] = { --fishing
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_14,
  },
  [11] = { -- FM
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_16,
  },
  [12] = { -- Craft
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_10,
  },
  [13] = { -- smith
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_13,
  },
  [14] = { -- mining
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_12,
  },
  [15] = { -- herb
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_8,
  },
  [16] = { -- agil
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_7,
  },
  [17] = { -- thieving
    largeSprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_9,
  },
  [18] = { -- slay
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_1,
  },
  [19] = { -- farming
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_2,
  },
  [20] = { -- RC
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_0,
  },
  [21] = { -- Hunt
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_5,
  },
  [22] = { -- Construction
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_6,
  },
  [23] = { -- Summ
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_7,
  },
  [24] = { -- DG
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_13,
  },
  [25] = { -- Divi
    largeSprite = id.Sprite.STATICONS_HIGH_RES2_CLEAN_14,
  },
  [26] = { -- inv
    largeSprite = id.Sprite.SKILL_ICON_INVENTION_52PX_0,
  },
  [27] = { --arch
    largeSprite = id.Sprite.SKILL_ICON_ARCHAEOLOGY_52PX_0,
  },
  [28] = { -- necro
    largeSprite = id.Sprite.SKILL_ICON_NECROMANCY_52PX_0,
  },
}

---@param id integer?
function Util.skillToSpriteId(id)
  if not id then return nil end
  return skillIcons[id] and skillIcons[id].largeSprite
end

---@param view table?
---@param controls { control: table, y: number, height: number }[]
---@param onClip (fun(control: table))?
---@return nil
function Util.updateScrollClip(view, controls, onClip)
  if not view or #controls == 0 then return end
  local top = view.scrollY
  local bottom = top + view.height
  for _, item in ipairs(controls) do
    local root = item.control.root
    if root then
      local clipped = item.y < top or item.y + item.height > bottom
      if clipped and not root.hidden and onClip then onClip(item.control) end
      root.hidden = clipped
    end
  end
end

return Util
