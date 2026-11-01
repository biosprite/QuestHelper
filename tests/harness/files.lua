local M = {}

local WINDOWS = package.config:sub(1, 1) == "\\"

---The names in a directory, sorted.
---@return string[]
function M.list(dir)
  local pipe = assert(io.popen(WINDOWS and ('dir /b "%s"'):format(dir) or ("ls -1 " .. dir)))
  local names = {}
  for name in pipe:lines() do
    names[#names + 1] = name
  end
  pipe:close()
  table.sort(names)
  return names
end

function M.exists(path)
  local file = io.open(path, "r")
  if not file then return false end
  file:close()
  return true
end

return M
