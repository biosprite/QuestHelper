-- QuestManager: top-level controller wiring quests to client events.
local Class = loadfile("lib/class")
local Overlay = loadfile("lib/render/overlay")
local WidgetHighlight = loadfile("lib/render/widgethighlight")
local InvHighlight = loadfile("lib/render/invhighlight")
local Sidebar = loadfile("lib/ui/sidebar")
local Console = loadfile("lib/dev/console")
local InvFinder = loadfile("lib/dev/invfinder")

local Containers = loadfile("lib/game/containers")
local VarCache = loadfile("lib/game/varcache")
local ItemReq = loadfile("lib/requirements/item")

local SAVE_KEY = "activeQuest"

local QuestManager = Class()

function QuestManager:init()
    self.quests = {}
    self.active = nil
    self.started = false
    self.overlay = Overlay.new()

    self.widget = WidgetHighlight.new()

    self.invhl = InvHighlight.new()

    self._dwellTile, self._dwellHeld, self._dwellSeen, self._dwellCount = nil, 0, {}, 0

    self.surveyor = nil

    local prevProvider = ItemReq.getInventoryProvider()
    ItemReq.setInventoryProvider(function(objId)
        local c = Containers.count(objId)
        if c ~= nil then return c end
        if prevProvider then return prevProvider(objId) end
        return nil
    end)

    pcall(function()
        loadfile("lib/requirements/freeinvslot").setBackpackProvider(function()
            return Containers.backpack:occupiedSlots()
        end)
    end)
    self.sidebar = Sidebar.new()
    self.console = Console.new()

    self.debug = false
end

function QuestManager:register(helper)
    self.quests[#self.quests + 1] = helper
    return helper
end

function QuestManager:loadRoster(roster)
    if type(roster) ~= "table" then return end
    for _, entry in ipairs(roster) do
        self.quests[#self.quests + 1] = entry
    end
end

function QuestManager:instantiate(entry)
    if entry == nil then return nil end
    if entry.module == nil and entry.data == nil and entry.quest == nil then return entry end
    if entry._helper then return entry._helper end
    local ok, q = pcall(function()
        if entry.data then
            return loadfile("lib/core/dataquest").new(loadfile(entry.data))
        end
        if entry.quest then
            return loadfile("lib/core/questspec").new(loadfile(entry.quest))
        end
        return loadfile(entry.module).new()
    end)
    if not ok or q == nil then
        if log then
            log("[quest-helper] failed to load " .. tostring(entry.quest or entry.module or entry.data)
                .. ": " .. tostring(q))
        end
        return nil
    end
    entry._helper = q
    return q
end

function QuestManager:questNames()
    local names = {}
    for i, e in ipairs(self.quests) do names[i] = e.name or ("Quest " .. i) end
    return names
end

function QuestManager:selectQuest(idx)
    local entry = self.quests[idx]
    local q = self:instantiate(entry)
    if q == nil then return end
    self:stopActive()
    self.active = q
    self.started = false
    self:startActive()
    pcall(function() PersistentDB:SetString(SAVE_KEY, q.name) end)
    pcall(function() self.sidebar:update(self.active) end)
end

function QuestManager:selectByName(name)
    for i, e in ipairs(self.quests) do
        if e.name == name then self:selectQuest(i); return true end
    end
    return false
end

function QuestManager:startActive()
    if self.active and not self.started then
        local ok, err = pcall(function() self.active:start() end)
        if ok then
            self.started = true
        elseif log then
            log("[quest-helper] failed to start quest: " .. tostring(err))
        end
    end
end

function QuestManager:stopActive()
    if self.active and self.started then
        pcall(function() self.active:stop() end)
        self.started = false
    end
end

function QuestManager:start()

    pcall(function() VarCache.start() end)
    pcall(function() VarCache.restore() end)

    pcall(function()

        self.sidebar:setQuests(self:questNames(), function(i) self:selectQuest(i) end, self.quests)
    end)

    pcall(function()
        local QuestReq = loadfile("lib/requirements/questreq")
        local byName, byNorm = {}, {}

        local function norm(s) return (tostring(s):gsub("%W", "")):lower() end
        for _, e in ipairs(self.quests) do
            if e.name then byName[e.name] = e; byNorm[norm(e.name)] = e end
        end
        QuestReq.setStateProvider(function(name)
            local e = byName[name] or byNorm[norm(name)]
            if e == nil then return nil end
            return Sidebar.questState(e)
        end)
    end)

    self.sidebar.onStepNav = function(delta)
        local q = self.active
        if q and self.started and q.advance then
            pcall(function() q:advance(delta) end)
            pcall(function() self.sidebar:update(q) end)
        end
    end

    local saved = nil
    pcall(function() saved = PersistentDB:GetString(SAVE_KEY) end)
    if saved then self:selectByName(saved) end

    pcall(function() Containers.restoreAll() end)
    pcall(function() Containers.refreshCarried() end)

    if self.debug then

        pcall(function()
            if self.inspector == nil then self.inspector = loadfile("lib/dev/inspector").new() end
            self.inspector:register()
        end)

        if self.widget.debugTexts and #self.widget.debugTexts > 0
            and self.widget.interfaceId == nil then
            pcall(function()
                self.ifaceFinder = loadfile("lib/dev/ifacefinder").new(self.widget.debugTexts, { widget = self.widget })
            end)
        end
    end

    if self.debug or not Containers.carriedWired() then
        self.invFinder = InvFinder.new({ autowire = not Containers.carriedWired() })
    end

    Event.GameStateChanged.Subscribe("questhelper:gamestate", function(e)

        if e.newState == 30 then
            self:startActive()
        elseif e.oldState == 30 then
            self:stopActive()
        end
    end)

    Event.ServerLogic.Subscribe("questhelper:tick", function()
        if not Player.IsAvailable() then return end
        if self.active and self.started then
            pcall(function() self.active:tick() end)
        end

        if self.invFinder then pcall(function() self.invFinder:tick() end) end
        pcall(function() Containers.refreshCarried() end)
        pcall(function() Containers.refreshBank() end)
        pcall(function() self.sidebar:update(self.active) end)
        if self.debug then pcall(function() self.console:update() end) end
        if self.ifaceFinder then pcall(function() self.ifaceFinder:tick() end) end

        self._varSaveTick = (self._varSaveTick or 0) + 1
        if self._varSaveTick >= 30 then
            self._varSaveTick = 0
            pcall(function() VarCache.save() end)

            if self.debug then
                pcall(function()
                    local line = string.format("size=%d transmits=%d | SHEEP(2163)=%s COOKQUEST(2492)=%s",
                        VarCache.size(), VarCache.transmits,
                        tostring(VarCache.get(2163)), tostring(VarCache.get(2492)))
                    PersistentDB:SetString("varcache_stat", line)
                end)
            end
        end

        local bp = Containers.backpack
        if self.invFinder == nil and bp.interfaceId ~= nil and not bp.everReady then
            self._invMiss = (self._invMiss or 0) + 1
            if self._invMiss > 20 then
                self._invMiss = 0
                bp:setInterfaceId(nil)
                self.invFinder = InvFinder.new()
            end
        elseif self.invFinder and self.invFinder.done and bp.interfaceId == nil then
            self._invMiss = (self._invMiss or 0) + 1
            if self._invMiss > 20 then
                self._invMiss = 0
                self.invFinder = InvFinder.new({ autowire = true })
            end
        end
    end)

    Event.Draw.Subscribe("questhelper:draw", function(e)
        if not Player.IsAvailable() then return end

        self._invFrame = (self._invFrame or 0) + 1
        if self._invFrame >= 6 then
            self._invFrame = 0
            local before = Containers.carriedSignature()
            pcall(function() Containers.refreshCarried() end)
            if Containers.carriedSignature() ~= before then
                pcall(function() self.sidebar:update(self.active) end)
            end
        end

        self.overlay:beginFrame(e and e.timeDeltaSecs or nil)

        pcall(function()
            local pe = Player.GetEntity()
            if pe then
                self.overlay:setOrigin(pe.coordGrid)
                self:noteDwell(pe.coordGrid, e and e.timeDeltaSecs or 0.016)
            end
        end)
        if self.active and self.started then

            pcall(function()
                local leaf = self.active:getCurrentLeaf()
                self.overlay:setIconItem(leaf and leaf.iconItemId)
            end)
            pcall(function() self.active:render(self.overlay) end)
        end

        pcall(function()
            local texts
            if self.active and self.started then
                local leaf = self.active:getCurrentLeaf()
                texts = leaf and leaf.dialogSteps
            end
            if self.widget.debugTexts then texts = self.widget.debugTexts end
            self.widget:highlightMatching(texts, e and e.timeDeltaSecs or nil)
        end)

        pcall(function()
            local wanted
            if self.active and self.started then
                local leaf = self.active:getCurrentLeaf()
                if leaf then wanted = InvHighlight.wantedFor(leaf) end
            end
            self.invhl:highlight(Containers.backpack and Containers.backpack.interfaceId,
                                 wanted, e and e.timeDeltaSecs or nil)
        end)

        pcall(function()
            if self.surveyor == nil then

                local ok, S = pcall(function() return loadfile("lib/render/surveyor") end)
                self.surveyor = (ok and S) and S.new() or false
            end
            local sv = self.surveyor
            if not sv then return end
            local stepText
            if self.active and self.started then
                local leaf = self.active:getCurrentLeaf()
                if leaf and type(leaf.text) == "table" then stepText = leaf.text[1] end
            end
            sv:update(e and e.timeDeltaSecs or 0.016, stepText)
        end)
        self.overlay:endFrame()
    end)
end

function QuestManager:noteDwell(coord, dt)
    if type(coord) ~= "table" then return end
    local x, z, lvl = coord.x, coord.z, (coord.level or 0)
    if type(x) ~= "number" or type(z) ~= "number" then return end
    local key = x .. "," .. z .. "," .. lvl
    if key == self._dwellTile then
        self._dwellHeld = self._dwellHeld + (dt or 0.016)
    else
        self._dwellTile, self._dwellHeld = key, 0
        return
    end
    if self._dwellHeld < 1.2 or self._dwellSeen[key] then return end
    self._dwellSeen[key] = true
    if self._dwellCount >= 40 then return end
    self._dwellCount = self._dwellCount + 1
    if log then
        local stepText = "-"
        if self.active and self.started then
            local leaf = self.active:getCurrentLeaf()
            if leaf and type(leaf.text) == "table" then stepText = tostring(leaf.text[1]) end
        end
        log(string.format("[dwell] tile=%s | step: %s", key, stepText))
    end
end

function QuestManager:stop()
    self:stopActive()
    pcall(function() self.inspector:unregister() end)
    pcall(function() self.sidebar:setVisible(false) end)
    Event.GameStateChanged.Unsubscribe("questhelper:gamestate")
    Event.ServerLogic.Unsubscribe("questhelper:tick")
    Event.Draw.Unsubscribe("questhelper:draw")
end

return QuestManager
