local WidgetTextRequirement = require("src/requirements/widgettext")

local PLAYER_NAME_COMPONENTS = {
  id.Component.CHATDEFAULT__PLAYER_NAME,
  id.Component.CHATDEFAULT2__PLAYER_NAME,
  id.Component.CHATDEFAULT3__PLAYER_NAME,
  id.Component.CHATDEFAULT4__PLAYER_NAME,
  id.Component.CHATDEFAULT5__PLAYER_NAME,
  id.Component.CHATDEFAULT6__PLAYER_NAME,
  id.Component.CHATDEFAULT8__PLAYER_NAME,
  id.Component.CHAT_GROUP_IRONMAN__PLAYER_NAME,
}

---@class NoTitleRequirement: WidgetTextRequirement
---@field title string
local NoTitleRequirement = setmetatable({}, WidgetTextRequirement)
NoTitleRequirement.__index = NoTitleRequirement

---@param title string
---@return NoTitleRequirement
function NoTitleRequirement:new(title)
  local r = WidgetTextRequirement.new(
    self,
    "static",
    PLAYER_NAME_COMPONENTS,
    { title },
    false, -- inspect loaded components even when hidden
    false -- do not latch; recheck after removing the title
  )

  r.title = title
  r.text = "Remove the " .. title .. " title"
  return r
end

function NoTitleRequirement:_check()
  -- WidgetTextRequirement is true when the title is present.
  -- This requirement should pass only when it is absent.
  return not WidgetTextRequirement._check(self)
end

return NoTitleRequirement
