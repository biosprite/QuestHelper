-- clears prettyui callbacks at shutdown for clean reloads

---@class WidgetTracker
local WidgetTracker = {}

-- live widgets, weakly held
local made = setmetatable({}, { __mode = "k" })
-- tooltip contexts we registered, weakly held
local contexts = setmetatable({}, { __mode = "k" })

-- not nil: prettyui calls some unchecked
local function none() end
local function origin() return 0, 0 end

---Tracks widgets made through `.new` and tooltip contexts.
---@param lib table
---@return table
function WidgetTracker.wrap(lib)
  local classes = {}
  return setmetatable({}, {
    __index = function(_, name)
      local class = lib[name]
      if name == "Tooltip" and type(class) == "table" and type(class.registerContext) == "function" then
        classes[name] = classes[name]
          or setmetatable({
            registerContext = function(...)
              local context = class.registerContext(...)
              if type(context) == "table" then contexts[context] = true end
              return context
            end,
          }, { __index = class })
        return classes[name]
      end
      if type(class) ~= "table" or type(class.new) ~= "function" then return class end
      classes[name] = classes[name]
        or setmetatable({
          new = function(...)
            local widget = class.new(...)
            if type(widget) == "table" then made[widget] = true end
            return widget
          end,
        }, { __index = class })
      return classes[name]
    end,
  })
end

---Stubs out widget callbacks and context positions.
---@return nil
function WidgetTracker.release()
  for widget in pairs(made) do
    for key, value in pairs(widget) do
      if type(value) == "function" then widget[key] = none end
    end
  end
  for context in pairs(contexts) do
    context.position = origin
  end
end

return WidgetTracker
