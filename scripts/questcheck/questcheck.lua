-- Checks the plugin's lua against the game's names.

local here = (arg[0] or ""):match("^(.*)[/\\][^/\\]+$") or "."
local VOCAB = here .. "/vocab/"
local ROSTER = "src/data/questroster.lua"

local OPS = { ["=="] = true, ["~="] = true, [">="] = true, ["<="] = true, [">"] = true, ["<"] = true }
local DOMAINS = { VarPlayer = { "VarPlayer", "VarBit" }, VarClient = { "VarClient" } }
local METHODS = { "setupSteps", "loadSteps" }

---Required name lists
local REQUIRED = { "Enum", "Font", "Interface", "Inv", "Loc", "NPC", "Obj", "Quest", "StyleSheet", "VarBit", "VarClient", "VarPlayer" }

---Set by QuestHelper
local BASE = {
  steps = true,
  topStep = true,
  name = true,
  helper = true,
  questConfig = true,
  questConfigName = true,
  masterQuestVar = true,
  eventRequirements = true,
}

local findings = {}

---Lines carrying a questcheck: ignore comment, by path
local ignores = {}

---Lines a pull request touched, by path
local touched = nil

---@param severity "error"|"warn"
---@param always boolean? # about the file, not a line
local function report(severity, path, line, message, hint, always)
  local skip = ignores[path]
  if skip and skip[line] then return end

  -- an untouched line is said, not failed
  if severity == "error" and touched and not always then
    local lines = touched[path]
    if not (lines and lines[line]) then severity = "existing" end
  end

  findings[#findings + 1] = { severity = severity, path = path, line = line, message = message, hint = hint }
end

local function die(message)
  io.stderr:write("questcheck: " .. message .. "\n")
  os.exit(2)
end

--
-- vocab
--

local loaded = {}

---One front coded name list.
local function vocab(table_)
  if loaded[table_] ~= nil then return loaded[table_] end

  local path = VOCAB .. table_ .. ".txt"
  local file = io.open(path, "r")
  if not file then
    loaded[table_] = false
    return false
  end

  local version, named, count = (file:read("l") or ""):match("^questcheck%-vocab (%d+) (%w+) (%d+)$")
  if version ~= "1" or named ~= table_ then die(path .. " has no questcheck-vocab 1 header; regenerate it") end

  local set, sorted, prev = {}, {}, ""
  for line in file:lines() do
    local shared = (line:byte(1) or 0) - 48
    if shared < 0 or shared > #prev then die(path .. ":" .. #sorted + 2 .. " is not front coded; regenerate it") end
    local name = prev:sub(1, shared) .. line:sub(2)
    set[name] = true
    sorted[#sorted + 1] = name
    prev = name
  end
  file:close()

  if #sorted ~= tonumber(count) then die(path .. " holds " .. #sorted .. " names, the header says " .. count) end

  loaded[table_] = { set = set, sorted = sorted }
  return loaded[table_]
end

local function tokens(name)
  local out = {}
  for part in name:gmatch("[^_]+") do
    out[part] = true
  end
  return out
end

local function distance(a, b)
  local prev, row = {}, {}
  for j = 0, #b do
    prev[j] = j
  end
  for i = 1, #a do
    row[0] = i
    for j = 1, #b do
      local cost = a:byte(i) == b:byte(j) and 0 or 1
      row[j] = math.min(prev[j] + 1, row[j - 1] + 1, prev[j - 1] + cost)
    end
    prev, row = row, prev
  end
  return prev[#b]
end

---Candidates sharing an opening run.
local function pool(list, name)
  local found = {}
  for width = 8, 3, -1 do
    local prefix = name:sub(1, width)
    found = {}
    for _, candidate in ipairs(list) do
      if candidate:sub(1, width) == prefix then found[#found + 1] = candidate end
      if #found > 4000 then return found end
    end
    if #found >= 25 then return found end
  end
  return found
end

---Closest real name, parts before edit distance.
local function nearest(table_, name)
  local v = vocab(table_)
  if not v then return nil end

  local want, best, bestShared, bestDistance = tokens(name), nil, -1, math.maxinteger
  for _, candidate in ipairs(pool(v.sorted, name)) do
    local shared = 0
    for part in pairs(tokens(candidate)) do
      if want[part] then shared = shared + 1 end
    end
    local d = distance(name, candidate)
    if shared > bestShared or (shared == bestShared and d < bestDistance) then
      best, bestShared, bestDistance = candidate, shared, d
    end
  end

  if best and bestDistance > math.max(6, #name // 2) then return nil end
  return best
end

--
-- reading source
--

---Strip comments, keep string contents.
---@param level integer?
local function code(line, level)
  local out, i, quote = {}, 1, nil

  if level then
    local close = line:find("]" .. string.rep("=", level) .. "]", 1, true)
    if not close then return "", level end
    i = close + level + 2
  end

  while i <= #line do
    local c = line:sub(i, i)
    if quote then
      if c == "\\" then
        i = i + 1
      elseif c == quote then
        quote = nil
      end
      out[#out + 1] = c
    elseif c == '"' or c == "'" then
      quote = c
      out[#out + 1] = c
    elseif c == "-" and line:sub(i + 1, i + 1) == "-" then
      -- keep what follows an @as cast
      local eq = line:match("^%[(=*)%[", i + 2)
      if not eq then return table.concat(out), nil end
      local close = line:find("]" .. eq .. "]", i + #eq + 4, true)
      if not close then return table.concat(out), #eq end
      i = close + #eq + 1
    else
      out[#out + 1] = c
    end
    i = i + 1
  end
  return table.concat(out), nil
end

local cache = {}

local function read(path)
  if cache[path] ~= nil then return cache[path] or nil end

  local file = io.open(path, "r")
  if not file then
    cache[path] = false
    return nil
  end
  local lines, level, skip = {}, nil, {}
  for line in file:lines() do
    -- read before the comment goes
    if line:match("%-%-%s*questcheck:%s*ignore") then skip[#lines + 1] = true end
    local stripped
    stripped, level = code(line, level)
    lines[#lines + 1] = stripped
  end
  file:close()
  ignores[path] = skip
  cache[path] = lines
  return lines
end

--
-- checks
--

local skipped = {}

local function checkIds(path, lines)
  for n, line in ipairs(lines) do
    for table_, name in line:gmatch("%f[%w]id%.([%a][%w_]*)%.([%a_][%w_]*)") do
      local v = vocab(table_)
      if not v then
        skipped[table_] = (skipped[table_] or 0) + 1
      elseif not v.set[name] then
        report("error", path, n, "id." .. table_ .. "." .. name .. " does not exist", nearest(table_, name))
      end
    end
  end
end

---Names built at runtime, id.Loc["PREFIX_" .. v]
local function checkIdPrefixes(path, lines)
  for n, line in ipairs(lines) do
    for table_, prefix in line:gmatch('%f[%w]id%.([%a][%w_]*)%[%s*"([^"]*)"%s*%.%.') do
      local v = vocab(table_)
      if v and #prefix >= 4 then
        -- find the first name not below the prefix
        local lo, hi = 1, #v.sorted
        while lo < hi do
          local mid = (lo + hi) // 2
          if v.sorted[mid] < prefix then
            lo = mid + 1
          else
            hi = mid
          end
        end
        local at = v.sorted[lo]
        if not (at and at:sub(1, #prefix) == prefix) then
          report("error", path, n, "no id." .. table_ .. ' name starts with "' .. prefix .. '"')
        end
      end
    end
  end
end

local enumNames = nil

---Check members of the client enums
local function checkEnums(path, lines)
  local v = vocab("Enum")
  if not v then return end

  if not enumNames then
    enumNames = {}
    for _, full in ipairs(v.sorted) do
      local owner = full:match("^(.*)%.[^.]+$")
      if not owner then die(VOCAB .. 'Enum.txt holds "' .. full .. '", which names no enum; regenerate it') end
      enumNames[owner] = true
    end
  end

  for n, line in ipairs(lines) do
    for prefix, member, after in line:gmatch("([%a_][%w_%.]*)%.([%u][%w_]*)%s*(.?)") do
      if enumNames[prefix] and after ~= "(" and not v.set[prefix .. "." .. member] then
        report("error", path, n, prefix .. "." .. member .. " is not a member of " .. prefix)
      end
    end
  end
end

---VarRequirement:new(configName, wanted, op, type, text, latch)
local function checkVars(path, lines)
  for n, line in ipairs(lines) do
    for call in line:gmatch("Var[%w]*Requirement[:%.]%w+(%b())") do
      local name, rest = call:match('^%(%s*"([%w_]+)"%s*(.*)$')
      if name and not rest:match("^%.%.") then
        local domain = rest:match('^,[^,]*,%s*"[^"]*"%s*,%s*"(%w+)"') or "VarPlayer"
        local tables = DOMAINS[domain]
        if not tables then
          report("error", path, n, 'var domain "' .. domain .. '" is not VarPlayer or VarClient')
        else
          local known, checked = false, false
          for _, table_ in ipairs(tables) do
            local v = vocab(table_)
            if v then
              checked = true
              known = known or v.set[name] or false
            end
          end
          if checked and not known then report("error", path, n, domain .. ' "' .. name .. '" does not exist', nearest(tables[1], name)) end
        end

        local op = rest:match('^,[^,]*,%s*"([^"]*)"')
        if op and not OPS[op] then report("error", path, n, 'operator "' .. op .. '" is not one of == ~= >= <= > <') end
      end
    end
  end
end

local function checkCoords(path, lines)
  for n, line in ipairs(lines) do
    for sx, sz, splane in line:gmatch("%f[%w]wp%(%s*(%-?%d+)%s*,%s*(%-?%d+)%s*,%s*(%-?%d+)%s*%)") do
      local x, z, plane = tonumber(sx), tonumber(sz), tonumber(splane)
      if x < 1 or x > 16383 or z < 1 or z > 16383 then
        report("error", path, n, "wp(" .. x .. ", " .. z .. ") is off the map")
      elseif plane < 0 or plane > 3 then
        report("error", path, n, "wp plane " .. plane .. " is not 0 to 3")
      end
    end

    local grid = "CoordGrid%.new%(%s*(%-?%d+)%s*,%s*(%-?%d+)%s*,%s*(%-?%d+)%s*,%s*(%-?%d+)%s*,%s*(%-?%d+)%s*%)"
    for a, b, c, d, e in line:gmatch(grid) do
      local level, msx, msz, lx, lz = tonumber(a), tonumber(b), tonumber(c), tonumber(d), tonumber(e)
      if level < 0 or level > 3 then
        report("error", path, n, "CoordGrid level " .. level .. " is not 0 to 3")
      elseif msx < 0 or msx > 255 or msz < 0 or msz > 255 then
        report("error", path, n, "CoordGrid mapsquare " .. msx .. "," .. msz .. " is not 0 to 255")
      elseif lx < 0 or lx > 63 or lz < 0 or lz > 63 then
        report("error", path, n, "CoordGrid tile " .. lx .. "," .. lz .. " is not 0 to 63")
      end
    end

    local first, second = line:match("Zone:new%(%s*CoordGrid%.new%(%s*(%-?%d+).-CoordGrid%.new%(%s*(%-?%d+)")
    if first and first ~= second then
      report("error", path, n, "Zone corners are on different planes (" .. first .. " and " .. second .. ")")
    end
  end
end

---Calls that span lines
local SPANS = { "wp%(", "CoordGrid%.new%(", "Zone:new%(", "require%(", "QuestHelper:new%(", "Var[%w]*Requirement[:%.]%w+%(" }

local function checkSpans(path, lines)
  for n, line in ipairs(lines) do
    if line:find("%[=*%[") then report("warn", path, n, "long bracket string, so this line is not checked") end

    for _, opener in ipairs(SPANS) do
      local from = 1
      while true do
        local start, at = line:find(opener, from)
        if not start then break end

        local depth = 0
        for i = at, #line do
          local c = line:sub(i, i)
          if c == "(" then
            depth = depth + 1
          elseif c == ")" then
            depth = depth - 1
          end
          if depth == 0 then break end
        end

        if depth > 0 then
          report("warn", path, n, line:sub(start, at) .. ") spans lines, so it is unchecked")
          break
        end
        from = at + 1
      end
    end
  end
end

---Fields read off self that nothing here writes.
local function checkFields(path, lines)
  local written = {}
  for _, line in ipairs(lines) do
    local assigned = (line .. " "):match("^(.-[^=~<>])=[^=]")
    for name in (assigned or ""):gmatch("self%.([%a_][%w_]*)") do
      written[name] = true
    end
    for name in line:gmatch("function%s+[%w_]+[:%.]([%w_]+)") do
      written[name] = true
    end
  end

  local said = {}
  for n, line in ipairs(lines) do
    for name in line:gmatch("self%.([%a_][%w_]*)") do
      if
        not written[name]
        and not said[name]
        and not BASE[name]
        and name:sub(1, 1) ~= "_"
        and not line:match("self%." .. name .. "%s*[:%.]")
      then
        said[name] = true
        report("warn", path, n, "self." .. name .. " is read but never set in this file")
      end
    end
  end
end

local function checkSections(path, lines)
  local seen, startedAt, depth = nil, 0, 0
  for n, line in ipairs(lines) do
    local scan = line
    if not seen then
      local at = line:find("Section:new%(")
      scan = at and line:sub(at) or nil
      if scan then
        seen, startedAt, depth = {}, n, 0
      end
    end

    if scan then
      for name, after in scan:gmatch("self%.([%a_][%w_]*)%s*(.?)") do
        if after ~= ":" and after ~= "." and after ~= "(" and after ~= "[" then
          if seen[name] then
            report("warn", path, n, "self." .. name .. " is listed twice in the section starting on line " .. startedAt)
          end
          seen[name] = true
        end
      end
      -- close on the paren
      depth = depth + select(2, scan:gsub("%(", "")) - select(2, scan:gsub("%)", ""))
      if depth <= 0 then seen = nil end
    end
  end
end

local function checkClass(path, lines, entry)
  local joined = table.concat(lines, "\n")

  local name, configName = joined:match('QuestHelper:new%(%s*"([^"]*)"%s*,%s*"([%w_]*)"')
  if not name then
    report("error", path, 1, "no QuestHelper:new(name, configName) in this file", nil, true)
  else
    local quests = vocab("Quest")
    if quests and configName ~= "" and not quests.set[configName] then
      report("error", path, 1, 'quest config "' .. configName .. '" does not exist', nearest("Quest", configName), true)
    end
    if entry then
      if entry.name ~= name then
        report("warn", path, 1, 'the roster calls this quest "' .. entry.name .. '", the class calls it "' .. name .. '"')
      end
      if entry.configName ~= configName then
        report("error", path, 1, 'the roster config is "' .. entry.configName .. '", the class uses "' .. configName .. '"', nil, true)
      end
    end
  end

  for _, method in ipairs(METHODS) do
    if not joined:match("function%s+[%w_]+:" .. method .. "%s*%(") then
      report("error", path, 1, "no " .. method .. " method", nil, true)
    end
  end

  for key in joined:gmatch('steps%[%s*("[^"]*")%s*%]%s*=') do
    report("error", path, 1, "step key " .. key .. " is text; keys are master var values", nil, true)
  end

  -- a require hands back the class
  local class = joined:match("local%s+([%w_]+)%s*=%s*QuestHelper:new")
  if class then
    local last = 0
    for n = #lines, 1, -1 do
      if lines[n]:match("%S") then
        last = n
        break
      end
    end
    if not (last > 0 and lines[last]:match("^%s*return%s+" .. class .. "%s*;?%s*$")) then
      report("error", path, last > 0 and last or 1, "the file does not end with return " .. class, nil, true)
    end
  end
end

--
-- the roster
--

local function roster()
  local lines = read(ROSTER)
  if not lines then die(ROSTER .. " is missing, so no quest can be checked against it") end

  local entries, byPath, current = {}, {}, nil
  for n, line in ipairs(lines) do
    if line:match("^%s*{%s*$") then current = { line = n } end
    if current then
      current.name = current.name or line:match('name%s*=%s*"([^"]*)"')
      current.path = current.path or line:match('path%s*=%s*"([^"]*)"')
      current.configName = current.configName or line:match('configName%s*=%s*"([%w_]*)"')
      if line:match("^%s*}") then
        if current.path then
          entries[#entries + 1] = current
          byPath[current.path] = current
        end
        current = nil
      end
    end
  end
  return entries, byPath
end

---Entries pointing nowhere, or listed twice
local function checkRosterIntegrity(entries)
  local names, configs = {}, {}
  for _, entry in ipairs(entries) do
    if not entry.name then
      report("error", ROSTER, entry.line, "roster entry has no name", nil, true)
    elseif names[entry.name] then
      report("error", ROSTER, entry.line, '"' .. entry.name .. '" is in the roster twice', nil, true)
    else
      names[entry.name] = true
    end

    if entry.configName then
      if configs[entry.configName] then
        report("error", ROSTER, entry.line, 'config "' .. entry.configName .. '" is in the roster twice', nil, true)
      end
      configs[entry.configName] = true
    end

    local file = io.open(entry.path .. ".lua", "r")
    if file then
      file:close()
    else
      report("error", ROSTER, entry.line, entry.path .. ".lua is in the roster but not in the tree", nil, true)
    end
  end
end

---Order, and the config names the game has
local function checkRosterNames(entries)
  local previous = nil
  for _, entry in ipairs(entries) do
    if entry.name then
      if previous and entry.name:lower() < previous:lower() then
        report("warn", ROSTER, entry.line, '"' .. entry.name .. '" is out of alphabetical order')
      end
      previous = entry.name
    end

    if entry.configName then
      local quests = vocab("Quest")
      if quests and not quests.set[entry.configName] then
        report("error", ROSTER, entry.line, 'quest config "' .. entry.configName .. '" does not exist', nearest("Quest", entry.configName))
      end
    end
  end
end

--
-- running
--

local function checkFile(path, byPath)
  local lines = read(path)
  if not lines then
    report("error", path, 1, "cannot be read", nil, true)
    return
  end

  checkIds(path, lines)
  checkIdPrefixes(path, lines)
  checkEnums(path, lines)
  checkVars(path, lines)
  checkCoords(path, lines)
  checkSpans(path, lines)

  local entry = byPath[(path:gsub("%.lua$", ""))]
  if entry then
    checkClass(path, lines, entry)
    checkFields(path, lines)
    checkSections(path, lines)
  end
end

---Classes the roster does not list
local function checkUnrostered(every, byPath)
  for _, path in ipairs(every) do
    if path:match("^quests/") and not byPath[(path:gsub("%.lua$", ""))] then
      local lines = read(path)
      if lines and table.concat(lines, "\n"):match("QuestHelper:new%s*%(") then
        report("error", path, 1, "this quest class is not in " .. ROSTER, nil, true)
      end
    end
  end
end

---Every lua file the plugin ships
local function everyLuaFile()
  local paths, seen = {}, {}
  local windows = package.config:sub(1, 1) == "\\"

  -- strip the root by length
  local root = ""
  if windows then
    local where = io.popen("cd")
    if where then
      root = (where:read("l") or ""):gsub("\\", "/")
      where:close()
    end
  end

  local finds = windows and { 'dir /b /s "quests\\*.lua"', 'dir /b /s "src\\*.lua"' } or { 'find quests src -name "*.lua"' }

  for _, command in ipairs(finds) do
    local pipe = io.popen(command)
    if pipe then
      for line in pipe:lines() do
        local rel = line:gsub("\\", "/")
        if root ~= "" and rel:sub(1, #root + 1) == root .. "/" then rel = rel:sub(#root + 2) end
        if not seen[rel] then
          seen[rel] = true
          paths[#paths + 1] = rel
        end
      end
      local ok, _, code = pipe:close()
      if not ok and code ~= 1 then die(command .. " failed, so the tree was only partly listed") end
    end
  end

  local main = io.open("main.lua", "r")
  if main then
    main:close()
    paths[#paths + 1] = "main.lua"
  end

  table.sort(paths)
  return paths
end

---Every require in the tree resolves
local function checkTreeRequires(paths)
  for _, path in ipairs(paths) do
    local lines = read(path)
    for n, line in ipairs(lines or {}) do
      for module in line:gmatch('require%(%s*"([^"]+)"%s*%)') do
        local file = io.open(module .. ".lua", "r") or io.open(module .. "/init.lua", "r")
        if file then
          file:close()
        else
          report("error", path, n, 'require("' .. module .. '") is not in the tree', nil, true)
        end
      end
    end
  end
end

---path:line pairs the pull request touched
local function readTouched(name)
  local file = io.open(name, "r")
  if not file then die("cannot read " .. name) end
  local map = {}
  for line in file:lines() do
    local path, n = line:match("^(.*):(%d+)%s*$")
    if path then
      path = path:gsub("\\", "/")
      map[path] = map[path] or {}
      map[path][tonumber(n)] = true
    end
  end
  file:close()
  return map
end

local function main()
  local paths, all, others = {}, false, 0
  for _, a in ipairs(arg) do
    local name = a:match("^%-%-touched=(.+)$")
    if a == "--all" then
      all = true
    elseif name then
      touched = readTouched(name)
    elseif a:sub(1, 2) ~= "--" then
      a = a:gsub("\\", "/")
      if a:match("%.lua$") then
        paths[#paths + 1] = a
      else
        others = others + 1
      end
    end
  end

  for _, name in ipairs(REQUIRED) do
    if not vocab(name) then die("vocab/" .. name .. ".txt is missing; regenerate the name lists") end
  end

  local entries, byPath = roster()
  local every = everyLuaFile()
  if #every == 0 then die("no lua files found; run questcheck from the repo root") end
  if all then paths = every end

  checkRosterIntegrity(entries)
  checkTreeRequires(every)
  checkUnrostered(every, byPath)

  local checked = 0
  for _, path in ipairs(paths) do
    if path == ROSTER then checkRosterNames(entries) end
    checkFile(path, byPath)
    checked = checked + 1
  end

  table.sort(findings, function(a, b)
    if a.path ~= b.path then return a.path < b.path end
    return a.line < b.line
  end)

  local errors, existing, warnings = 0, 0, 0
  for _, f in ipairs(findings) do
    if f.severity == "error" then
      errors = errors + 1
    elseif f.severity == "existing" then
      existing = existing + 1
    else
      warnings = warnings + 1
    end
    print(string.format("%s:%d: %s: %s", f.path, f.line, f.severity, f.message))
    if f.hint then print("    did you mean " .. f.hint .. "?") end
  end

  print(string.format("\nquestcheck: %d file(s), %d error(s), %d warning(s)", checked, errors, warnings))
  if existing > 0 then print(existing .. " more were already there, on lines this change did not touch") end
  if others > 0 then print(others .. " path(s) were not lua, so they were skipped") end

  local source = io.open(VOCAB .. "SOURCE.txt", "r")
  if source then
    local said = source:read("l") or "?"
    source:close()
    print("names from the " .. said)

    local year, month, day = said:match("(%d%d%d%d)-(%d%d)-(%d%d)")
    if year then
      local at = os.time({ year = tonumber(year), month = tonumber(month), day = tonumber(day) })
      local days = math.floor(os.difftime(os.time(), at) / 86400)
      if days > 90 then print(days .. " days ago, so a new id may read as a typo until they are regenerated") end
    end
  end

  local tables = {}
  for table_ in pairs(skipped) do
    tables[#tables + 1] = table_ .. " " .. skipped[table_]
  end
  if #tables > 0 then
    table.sort(tables)
    print("no name list, so unchecked: id." .. table.concat(tables, ", id."))
  end

  os.exit(errors > 0 and 1 or 0)
end

main()
