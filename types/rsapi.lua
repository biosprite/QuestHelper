---@meta
-- RuneScape client API definitions for the Lua language server.
-- Generated from the client's TypeScript typings; do not hand-edit.

-- ===== core.d.ts =====
---@class ClientOption
---@field setting number
---@field hasLabels boolean
---@field isToggle boolean
---@field isModifiable boolean
---@field min number
---@field max number
---@field minMaxRange number[]
local ClientOption = {}
---@param setting number
---@return boolean
function ClientOption:Set(setting) end
---@param setting number
---@return boolean
function ClientOption:CheckIsValidSetting(setting) end
---@param setting number
---@return string?
function ClientOption:GetLabel(setting) end

---@class ClientOptions
---@field AmbientOcclusion ClientOption
---@field AnimationQuality ClientOption
---@field AnisotropicFiltering ClientOption
---@field AntialiasingMode ClientOption
---@field AntialiasingQuality ClientOption
---@field Bloom ClientOption
---@field CanopyCutout ClientOption
---@field CustomPlayerModelCount ClientOption
---@field DOF ClientOption
---@field DrawDistance ClientOption
---@field EntityHighlights ClientOption
---@field GameRenderScale ClientOption
---@field GroundBlending ClientOption
---@field GroundDecor ClientOption
---@field LightingQuality ClientOption
---@field ParticleQuality ClientOption
---@field Reflections ClientOption
---@field ShadowQuality ClientOption
---@field Shadows ClientOption
---@field SmoothClipFade ClientOption
---@field Texturing ClientOption
---@field MaxBackgroundFps ClientOption
---@field MaxForegroundFps ClientOption
---@field VolumetricLighting ClientOption
---@field VSync ClientOption
---@field VolumeBackgroundEffects ClientOption
---@field VolumeLoginMusic ClientOption
---@field VolumeMainEffects ClientOption
---@field VolumeMainMusic ClientOption
---@field VolumeMaster ClientOption
---@field VolumeSpeech ClientOption
---@field RemoveRoof ClientOption
---@field CursorScale ClientOption
---@field CutsceneSubtitles ClientOption
---@field Language ClientOption
---@field InterfaceScale ClientOption
---@field Brightness ClientOption
---@field ConsoleKey ClientOption
---@field CustomCursors ClientOption
---@field DeviceCapOverrides ClientOption
---@field Diagnostics ClientOption
---@field RichPresence ClientOption
---@field HapticFeedback ClientOption
local ClientOptions = {}

---@class game
---@field options ClientOptions
game = {}
game.ClientOption = ClientOption
game.ClientOptions = ClientOptions

---@enum EntityType
EntityType = { NPC = 1, PLAYER = 2, OBJSTACK = 3, NONE = 127, UNKNOWN = -1 }

---@enum GameState
GameState = { BOOT = 0, INIT = 1, LOGINSCREEN = 10, LOBBY = 20, ACCOUNT_CREATE = 23, GAME = 30, RECONNECTING = 35, RECONNECTING_FULL = 36, SWITCH_WORLD = 37, LOADING = 40 }

---@enum ChatType
ChatType = { GENERAL = 0, MOD = 1, PUBLIC = 2, PRIVATE_INCOMING = 3, ENGINE = 4, LOGIN_LOGOUT = 5, PRIVATE_OUTGOING = 6, MOD_PRIVATE_INCOMING = 7, FRIEND_CHAT = 9, FRIEND_CHAT_NOTIFICATION = 11, QUICKCHAT_PUBLIC = 17, QUICKCHAT_PRIVATE_INCOMING = 18, QUICKCHAT_PRIVATE_OUTGOING = 19, QUICKCHAT_FRIEND_CHAT = 20, GROUP_SAME_TEAM = 22, QUICKCHAT_GROUP_SAME_TEAM = 23, GROUP_ALL = 24, QUICKCHAT_GROUP_ALL = 25, SNAPSHOT_FEEDBACK = 26, OBJ_EXAMINE = 27, NPC_EXAMINE = 28, LOC_EXAMINE = 29, FRIEND_NOTIFICATION = 30, IGNORE_NOTIFICATION = 31, CLANCHANNEL_AFFINED_CHAT = 41, CLANCHANNEL_AFFINED_QUICKCHAT = 42, CLANCHANNEL_AFFINED_NOTIFICATION = 43, CLANCHANNEL_GUEST_CHAT = 44, CLANCHANNEL_GUEST_QUICKCHAT = 45, CLANCHANNEL_GUEST_NOTIFICATION = 46, CONSOLE_ERROR = 96, CONSOLE_BUFFER_REPLACE = 98, CONSOLE = 99, TRADE_REQUEST = 100, CHALLENGE = 101, ASSIST_REQUEST = 102, TRADE_NOTIFICATION = 103, ASSIST_NOTIFICATION = 104, CLAN_CHALLENGE = 107, ALLY_REQUEST = 108, SPAM = 109, DUNGEON_INVITE = 111, CONQUEST_REGULAR_CHALLENGE = 113, SYSTEM_BROADCAST = 115, NPC_CHAT = 116, CLAN_JOIN = 117, RATED_CLAN_WAR = 118, IGNORABLE_TRADE_NOTIFICATION = 119, ALL_PANES = 120, RAID_HIGH = 122, RAID_DND = 123, BROADCAST = 125, WORLD_EVENT = 126, MISC_BROADCAST = 127, GROUPCHAT_NOTIFICATION = 128, DUEL_ANY_REQUEST = 132, TEMPORARY_EVENT = 133, HATI_FENRIR = 134, LATEST_NEWSPOST = 135, MOTD = 136, BROADCAST_GLOBAL = 137, BROADCAST_WORLD = 138, BROADCAST_FRIENDS = 139, INTERFACE_OPEN = 140, TIMED_EVENT = 142, INTERFACE_OPEN_FILTERED = 143, GROUP_IRONMAN_NOTIFICATION = 144, GENERAL_LINKABLE = 145 }

---@class EventChannel
local EventChannel = {}
---@param refName string
---@param callback fun(e: any, ...): any
function EventChannel.Subscribe(refName, callback) end
---@param refName string
function EventChannel.Unsubscribe(refName) end

---@class Event
---@field Logic EventChannel
---@field ServerLogic EventChannel
---@field Draw EventChannel
---@field KeyUp EventChannel
---@field KeyDown EventChannel
---@field KeyTyped EventChannel
---@field VarTransmit EventChannel
---@field ChatMessage EventChannel
---@field PlayerEntityAdded EventChannel
---@field PlayerEntityRemoved EventChannel
---@field NPCEntityAdded EventChannel
---@field NPCEntityRemoved EventChannel
---@field ObjStackEntityAdded EventChannel
---@field ObjStackEntityRemoved EventChannel
---@field ObjStackEntityChanged EventChannel
---@field WindowFocusChanged EventChannel
---@field GameStateChanged EventChannel
---@field EntityDraw EventChannel
---@field WindowSizeChanged EventChannel
---@field SkillTransmit EventChannel
---@field RunEnergyTransmit EventChannel
---@field RunWeightTransmit EventChannel
---@field MiniMenuOpened EventChannel
---@field MiniMenuClosed EventChannel
---@field MiniMenuReady EventChannel
---@field MiniMenuEntryAdded EventChannel
---@field MiniMenuEntrySelected EventChannel
Event = {}

---@enum ModifierKey
ModifierKey = { SHIFT = 1, CONTROL = 2, ALT = 4, META = 8, ANY = 7, ANY_INC_META = 15 }

---@enum GameKey
GameKey = { F1 = 1, F2 = 2, F3 = 3, F4 = 4, F5 = 5, F6 = 6, F7 = 7, F8 = 8, F9 = 9, F10 = 10, F11 = 11, F12 = 12, ESCAPE = 13, _1 = 16, _2 = 17, _3 = 18, _4 = 19, _5 = 20, _6 = 21, _7 = 22, _8 = 23, _9 = 24, _0 = 25, MINUS = 26, EQUALS = 27, CONSOLE = 28, Q = 32, W = 33, E = 34, R = 35, T = 36, Y = 37, U = 38, I = 39, O = 40, P = 41, LEFT_BRACKET = 42, RIGHT_BRACKET = 43, A = 48, S = 49, D = 50, F = 51, G = 52, H = 53, J = 54, K = 55, L = 56, SEMICOLON = 57, APOSTROPHE = 58, HASH = 59, Z = 64, X = 65, C = 66, V = 67, B = 68, N = 69, M = 70, COMMA = 71, FULLSTOP = 72, SLASH = 73, BACKSLASH = 74, TAB = 80, SHIFT = 81, CONTROL = 82, SPACE = 83, ENTER = 84, BACKSPACE = 85, ALT = 86, NUMPAD_ADD = 87, NUMPAD_SUBTRACT = 88, NUMPAD_MULTIPLY = 89, NUMPAD_DIVIDE = 90, CLEAR = 91, LEFT = 96, RIGHT = 97, UP = 98, DOWN = 99, INSERT = 100, DELETE = 101, HOME = 102, END = 103, PAGE_UP = 104, PAGE_DOWN = 105 }

---@enum SystemKey
SystemKey = { BACKSPACE = 8, TAB = 9, CLEAR = 12, RETURN = 13, ENTER = 13, SHIFT_LEFT = 16, CONTROL_LEFT = 17, ALT_LEFT = 18, ESCAPE = 27, SPACE = 32, PAGE_UP = 33, PAGE_DOWN = 34, END = 35, HOME = 36, LEFT = 37, UP = 38, RIGHT = 39, DOWN = 40, INSERT = 45, DELETE = 46, _0 = 48, _1 = 49, _2 = 50, _3 = 51, _4 = 52, _5 = 53, _6 = 54, _7 = 55, _8 = 56, _9 = 57, A = 65, B = 66, C = 67, D = 68, E = 69, F = 70, G = 71, H = 72, I = 73, J = 74, K = 75, L = 76, M = 77, N = 78, O = 79, P = 80, Q = 81, R = 82, S = 83, T = 84, U = 85, V = 86, W = 87, X = 88, Y = 89, Z = 90, NUMPAD_MULTIPLY = 106, NUMPAD_ADD = 107, NUMPAD_SUBTRACT = 109, NUMPAD_DECIMAL = 110, NUMPAD_DIVIDE = 111, F1 = 112, F2 = 113, F3 = 114, F4 = 115, F5 = 116, F6 = 117, F7 = 118, F8 = 119, F9 = 120, F10 = 121, F11 = 122, F12 = 123, SEMICOLON = 186, EQUALS = 187, COMMA = 188, MINUS = 189, FULLSTOP = 190, SLASH = 191, APOSTROPHE = 192, LEFT_BRACKET = 219, BACKSLASH = 220, RIGHT_BRACKET = 221, HASH = 222, CONSOLE = 7331 }

---@class Keyboard
Keyboard = {}
---@return boolean
function Keyboard.IsAvailable() end
---@return boolean
function Keyboard.IsBlocked() end
---@return boolean
function Keyboard.IsShiftDown() end
---@return boolean
function Keyboard.IsControlDown() end
---@return boolean
function Keyboard.IsAltDown() end
---@return boolean
function Keyboard.IsMetaDown() end
---@param key GameKey
---@return boolean
function Keyboard.IsGameKeyDown(key) end
---@return GameKey[]
function Keyboard.GetGameKeysDown() end

---@class Mouse
Mouse = {}
---@return boolean
function Mouse.IsAvailable() end
---@return Vector2?
function Mouse.GetPosition() end
---@return number?
function Mouse.GetX() end
---@return number?
function Mouse.GetY() end

---@class os
os = {}
---@return number
function os.time() end
---@param format string
---@param time? number
---@return string
function os.date(format, time) end

---@class HTTPRequest
---@field data string
---@field header string
---@field cancelled boolean
---@field finished boolean
---@field successful boolean
---@field failed boolean
---@field timedOut boolean
---@field responseCode number
---@field errorCode number
---@field errorInfo string
---@field progress number?
---@field url string
---@field downloadedBytes number
---@field downloadTotalBytes number
HTTPRequest = {}
---@param baseURL string
---@param path? string
---@return HTTPRequest
function HTTPRequest.new(baseURL, path) end
---@param completionCallback? fun(self: HTTPRequest, ...)
---@param progressCallback? fun(self: HTTPRequest, ...)
function HTTPRequest:Get(completionCallback, progressCallback) end
---@param data string
---@param completionCallback? fun(self: HTTPRequest, ...)
---@param progressCallback? fun(self: HTTPRequest, ...)
function HTTPRequest:Post(data, completionCallback, progressCallback) end
function HTTPRequest:Cancel() end
---@param key string
---@param value string
function HTTPRequest:AddHeader(key, value) end

---@enum PersistentDBType
PersistentDBType = { BOOL = 0, INT = 1, FLOAT = 2, STRING = 3, STRUCTURED_DATA = 4 }

---@class PersistentDBObject
PersistentDBObject = {}
---@param key string
---@return (boolean|number|string|table)?
function PersistentDBObject:Get(key) end
---@param key string
---@return boolean?
function PersistentDBObject:GetBool(key) end
---@param key string
---@return number?
function PersistentDBObject:GetInt(key) end
---@param key string
---@return number?
function PersistentDBObject:GetFloat(key) end
---@param key string
---@return string?
function PersistentDBObject:GetString(key) end
---@param key string
---@return table?
function PersistentDBObject:GetStructuredData(key) end
---@param key string
---@param value boolean|number|string|table
---@return boolean
function PersistentDBObject:Set(key, value) end
---@param key string
---@param value boolean
---@return boolean
function PersistentDBObject:SetBool(key, value) end
---@param key string
---@param value number
---@return boolean
function PersistentDBObject:SetInt(key, value) end
---@param key string
---@param value number
---@return boolean
function PersistentDBObject:SetFloat(key, value) end
---@param key string
---@param value string
---@return boolean
function PersistentDBObject:SetString(key, value) end
---@param key string
---@param value table
---@return boolean
function PersistentDBObject:SetStructuredData(key, value) end
---@param key string
---@return boolean
function PersistentDBObject:CheckExists(key) end
---@param key string
---@param type PersistentDBType
---@return boolean
function PersistentDBObject:CheckExistsTyped(key, type) end
---@param callback fun(key: string, value: boolean|number|string|table, ...): boolean
---@return number
function PersistentDBObject:IterateEntries(callback) end
---@param key string
---@return boolean
function PersistentDBObject:Delete(key) end
---@return boolean
function PersistentDBObject:Clear() end

---@type PersistentDBObject
PersistentDB = {}

---@enum PluginPermissions
PluginPermissions = { httpAccess = 0 }

---@enum PluginResourceLoadResult
PluginResourceLoadResult = { success = 0, errorFilesystem = 1, errorDecode = 2, errorExceedsLimits = 3, errorConstruction = 4 }

---@class Plugin
---@field urls table<string, string>
---@field resources table<string, any>
Plugin = {}
---@param permission PluginPermissions
---@return boolean
function Plugin.HasPermission(permission) end

-- ===== game.d.ts =====
---@alias QuestTypeEnum QuestType
---@enum SkillType
SkillType = { ATTACK = 0, DEFENCE = 1, STRENGTH = 2, HITPOINTS = 3, RANGED = 4, PRAYER = 5, MAGIC = 6, COOKING = 7, WOODCUTTING = 8, FLETCHING = 9, FISHING = 10, FIREMAKING = 11, CRAFTING = 12, SMITHING = 13, MINING = 14, HERBLORE = 15, AGILITY = 16, THIEVING = 17, SLAYER = 18, FARMING = 19, RUNECRAFTING = 20, HUNTER = 21, CONSTRUCTION = 22, SUMMONING = 23, DUNGEONEERING = 24, DIVINATION = 25, INVENTION = 26, ARCHAEOLOGY = 27, NECROMANCY = 28 }

---@class Player
Player = {}
---@return boolean
function Player.IsAvailable() end
---@param skill SkillType
---@return number
function Player.GetLevelGameplay(skill) end
---@param skill SkillType
---@return number
function Player.GetLevelCapped(skill) end
---@param skill SkillType
---@return number
function Player.GetLevelUncapped(skill) end
---@param skill SkillType
---@return number
function Player.GetXPCapped(skill) end
---@param skill SkillType
---@return number
function Player.GetXPUncapped(skill) end
---@return number
function Player.GetRunEnergy() end
---@return number
function Player.GetWeight() end
---@return PlayerEntity
function Player.GetEntity() end

---@class CoordGrid
---@field level number
---@field x number
---@field z number
---@field mapSquareX number
---@field mapSquareZ number
---@field localX number
---@field localZ number
CoordGrid = {}
---@overload fun(level: number, mapSquareX: number, mapSquareZ: number): CoordGrid
---@overload fun(level: number, mapSquareX: number, mapSquareZ: number, localTileX: number, localTileZ: number): CoordGrid
---@overload fun(level: number, position: Vector3): CoordGrid
---@overload fun(coordFine: CoordFine): CoordGrid
---@overload fun(coordGrid: CoordGrid): CoordGrid
---@param bitPacked number
---@return CoordGrid
function CoordGrid.new(bitPacked) end
---@param coordFine CoordFine
---@return CoordGrid
function CoordGrid.FromCoordFine(coordFine) end
---@return number
function CoordGrid:ToPacked() end
---@param fromCentre boolean
---@return CoordFine
function CoordGrid:ToCoordFine(fromCentre) end

---@class CoordFine
---@field level number
---@field x number
---@field y number
---@field z number
---@field position Vector3
---@field mapSquareX number
---@field mapSquareZ number
---@field localX number
---@field localZ number
CoordFine = {}
---@overload fun(level: number, x: number, y: number, z: number): CoordFine
---@overload fun(level: number, position: Vector3): CoordFine
---@overload fun(coordGrid: CoordGrid, fromCentre: boolean): CoordFine
---@overload fun(coordFine: CoordFine): CoordFine
---@param level number
---@param x number
---@param z number
---@return CoordFine
function CoordFine.new(level, x, z) end
---@param coordGrid CoordGrid
---@param fromCentre boolean
---@return CoordFine
function CoordFine.FromCoordGrid(coordGrid, fromCentre) end
---@return CoordGrid
function CoordFine:ToCoordGrid() end

---@class ScreenConvert
ScreenConvert = {}
---@overload fun(position: Vector2, level: number): CoordGrid?
---@overload fun(x: number, y: number): CoordGrid?
---@overload fun(x: number, y: number, level: number): CoordGrid?
---@param position Vector2
---@return CoordGrid?
function ScreenConvert.ScreenToCoordGrid(position) end
---@overload fun(position: Vector2, level: number): CoordFine?
---@overload fun(x: number, y: number): CoordFine?
---@overload fun(x: number, y: number, level: number): CoordFine?
---@param position Vector2
---@return CoordFine?
function ScreenConvert.ScreenToCoordFine(position) end
---@param coordGrid CoordGrid
---@param heightAboveGround number
---@return Vector2?
function ScreenConvert.CoordGridToScreen(coordGrid, heightAboveGround) end
---@param coordFine CoordFine
---@param heightAboveGround number
---@return Vector2?
function ScreenConvert.CoordFineToScreen(coordFine, heightAboveGround) end
---@param vec3 Vector3
---@return Vector2?
function ScreenConvert.Vector3ToScreen(vec3) end

---@enum MiniMenuEntryType
MiniMenuEntryType = { NONE = 0, INTERFACE = 1, OBJ = 2, LOC = 3, NPC = 4, OTHER = 5, MINIMENU = 6, PLAYER = 7, SELF = 8, MAP = 9, PLUGIN = 10 }

---@enum MiniMenuActionVerbType
MiniMenuActionVerbType = { ATTACK = 0, EXAMINE = 1, OP = 2, UNSPECIFIED = 3 }

---@enum MiniMenuActionType
MiniMenuActionType = { TGT_LOC = 2, OP_LOC1 = 3, OP_LOC2 = 4, OP_LOC3 = 5, OP_LOC4 = 6, TGT_NPC = 8, OP_NPC1 = 9, OP_NPC2 = 10, OP_NPC3 = 11, OP_NPC4 = 12, OP_NPC5 = 13, TGT_PLAYER = 15, TGT_SELF = 16, TGT_OBJ = 17, OP_OBJ1 = 18, OP_OBJ2 = 19, OP_OBJ3 = 20, OP_OBJ4 = 21, OP_OBJ5 = 22, WALK = 23, TGT_BUTTON = 25, PAUSE_BUTTON = 30, OP_PLAYER1 = 44, OP_PLAYER2 = 45, OP_PLAYER3 = 46, OP_PLAYER4 = 47, OP_PLAYER5 = 48, OP_PLAYER6 = 49, OP_PLAYER7 = 50, OP_PLAYER8 = 51, OP_PLAYER9 = 52, OP_PLAYER10 = 53, IF_BUTTONX1 = 57, IF_BUTTONT = 58, TGT_GROUND = 59, FACE_SQUARE = 60, OP_LOC5 = 1001, OP_LOC6 = 1002, OP_NPC6 = 1003, OP_OBJ6 = 1004, WIKI = 1005, CANCEL = 1006, IF_BUTTONX2 = 1007, OP_MAPELEMENT1 = 1008, OP_MAPELEMENT2 = 1009, OP_MAPELEMENT3 = 1010, OP_MAPELEMENT4 = 1011, OP_MAPELEMENT5 = 1012, OP_NPC1_LOWPRIORITY = 2009, OP_NPC2_LOWPRIORITY = 2010, OP_NPC3_LOWPRIORITY = 2011, OP_NPC4_LOWPRIORITY = 2012, OP_NPC5_LOWPRIORITY = 2013, OP_PLAYER1_LOWPRIORITY = 2044, OP_PLAYER2_LOWPRIORITY = 2045, OP_PLAYER3_LOWPRIORITY = 2046, OP_PLAYER4_LOWPRIORITY = 2047, OP_PLAYER5_LOWPRIORITY = 2048, OP_PLAYER6_LOWPRIORITY = 2049, OP_PLAYER7_LOWPRIORITY = 2050, OP_PLAYER8_LOWPRIORITY = 2051, OP_PLAYER9_LOWPRIORITY = 2052, OP_PLAYER10_LOWPRIORITY = 2053, OP_NPC6_LOWPRIORITY = 3003 }

---@class NPCData
---@field entity NPCEntity
local NPCData = {}

---@class LocData
---@field coordGridX number
---@field coordGridZ number
---@field config LocType
local LocData = {}

---@class ObjData
---@field entity ObjStackEntity
---@field stackIndex number
---@field config ObjType
local ObjData = {}

---@class PlayerData
---@field entity PlayerEntity
local PlayerData = {}

---@class GroundData
---@field coordGridX number
---@field coordGridZ number
---@field fromMiniMap boolean
local GroundData = {}

---@class MapElementData
---@field mapElementID number
---@field categoryID number
local MapElementData = {}

---@class ComponentData
---@field opIndex number
---@field objConfig? ObjType
---@field component Component
local ComponentData = {}

---@class MiniMenuEntry
---@field actionType MiniMenuActionType
---@field actionEntryType MiniMenuEntryType
---@field actionVerbType MiniMenuActionVerbType
---@field verbText string
---@field subjectText string
---@field extraText string
---@field fullText string
---@field cursorID number
---@field iconSpriteIDs number[]
---@field subjectOnOtherLevel boolean
---@field subjectHash number
---@field npcData? NPCData
---@field locData? LocData
---@field objData? ObjData
---@field playerData? PlayerData
---@field groundData? GroundData
---@field mapElementData? MapElementData
---@field componentData? ComponentData
local MiniMenuEntry = {}

---@class MiniMenu
---@field isOpen boolean
---@field entryCount number
---@field entries MiniMenuEntry[]
local MiniMenu = {}
---@param indexA number
---@param indexB number
function MiniMenu:Swap(indexA, indexB) end

---@class NPCEntity
---@field isValid boolean
---@field uid number
---@field displayName string
---@field config NPCType
---@field parentConfig NPCType
---@field configID number
---@field parentConfigID number
---@field isMultiNPC boolean
---@field position Vector3
---@field coordGrid CoordGrid
---@field facing number
---@field facingTarget number
NPCEntity = {}

---@class ObjEntry
---@field config ObjType
---@field configID number
---@field count number
ObjEntry = {}

---@class ObjStackEntity
---@field isValid boolean
---@field position Vector3
---@field coordGrid CoordGrid
---@field stackSize number
ObjStackEntity = {}
---@param index number
---@return ObjEntry
function ObjStackEntity:GetEntry(index) end
---@param objType ObjType
---@return boolean
function ObjStackEntity:HasObj(objType) end
---@param objTypeID number
---@return boolean
function ObjStackEntity:HasObjID(objTypeID) end

---@class PlayerEntity
---@field isValid boolean
---@field uid number
---@field displayName string
---@field position Vector3
---@field coordGrid CoordGrid
---@field facing number
---@field facingTarget number
PlayerEntity = {}

---@class NPCFilterSet
---@field uid? number
---@field name? string
---@field coordGrid? CoordGrid
---@field range? number
---@field config? NPCType
---@field configID? number
---@field func? fun(npc: NPCEntity, ...): boolean
local NPCFilterSet = {}

---@class NPCList
NPCList = {}
---@return NPCEntity[]
function NPCList.All() end
---@param uid number
---@return NPCEntity[]
function NPCList.ByUID(uid) end
---@param name string
---@return NPCEntity[]
function NPCList.ByName(name) end
---@param coordGrid CoordGrid
---@param range number
---@return NPCEntity[]
function NPCList.ByDistance(coordGrid, range) end
---@param npcType NPCType
---@return NPCEntity[]
function NPCList.ByConfig(npcType) end
---@param npcTypeID number
---@return NPCEntity[]
function NPCList.ByConfigID(npcTypeID) end
---@param filterSet NPCFilterSet
---@return NPCEntity[]
function NPCList.Filter(filterSet) end

---@class ObjStackFilterSet
---@field name? string
---@field coordGrid? CoordGrid
---@field range? number
---@field config? ObjType
---@field configID? number
---@field func? fun(objStack: ObjStackEntity, ...): boolean
local ObjStackFilterSet = {}

---@class ObjStackList
ObjStackList = {}
---@return ObjStackEntity[]
function ObjStackList.All() end
---@param name string
---@return ObjStackEntity[]
function ObjStackList.ByName(name) end
---@param coordGrid CoordGrid
---@param range number
---@return ObjStackEntity[]
function ObjStackList.ByDistance(coordGrid, range) end
---@param objType ObjType
---@return ObjStackEntity[]
function ObjStackList.ByConfig(objType) end
---@param objTypeID number
---@return ObjStackEntity[]
function ObjStackList.ByConfigID(objTypeID) end
---@param filterSet ObjStackFilterSet
---@return ObjStackEntity[]
function ObjStackList.Filter(filterSet) end

---@class PlayerFilterSet
---@field uid? number
---@field name? string
---@field coordGrid? CoordGrid
---@field range? number
---@field func? fun(player: PlayerEntity, ...): boolean
local PlayerFilterSet = {}

---@class PlayerList
PlayerList = {}
---@return PlayerEntity
function PlayerList.Self() end
---@return PlayerEntity[]
function PlayerList.All() end
---@param uid number
---@return PlayerEntity[]
function PlayerList.ByUID(uid) end
---@param name string
---@return PlayerEntity[]
function PlayerList.ByName(name) end
---@param coordGrid CoordGrid
---@param range number
---@return PlayerEntity[]
function PlayerList.ByDistance(coordGrid, range) end
---@param filterSet PlayerFilterSet
---@return PlayerEntity[]
function PlayerList.Filter(filterSet) end

---@enum QuestType
QuestType = { NORMAL = 0, SEASONAL = 1, TUTORIAL = 2 }

---@enum QuestDifficulty
QuestDifficulty = { NOVICE = 0, INTERMEDIATE = 1, EXPERIENCED = 2, MASTER = 3, GRANDMASTER = 4, MULTIDIFFICULTY = 5 }

---@enum AchievementProgressType
AchievementProgressType = { READY = 0, LOCKED = -1, COMPLETE = -2, GRACE = -3, DEPRECATED = -4 }

---@enum AchievementDescriptionType
AchievementDescriptionType = { DEFAULT = 0, IRONMAN = 1, GROUP_IRONMAN_SIZE_2 = 2, GROUP_IRONMAN_SIZE_3 = 3, GROUP_IRONMAN_SIZE_4 = 4, GROUP_IRONMAN_SIZE_5 = 5 }

---@enum AchievementHiddenType
AchievementHiddenType = { NEVER = 0, IF_LOCKED = 1, UNTIL_COMPLETE = 2 }

---@class config.Achievement
config.Achievement = {}
---@param id number
---@return AchievementType
function config.Achievement.FromID(id) end

---@class config.BaseAnimSet
config.BaseAnimSet = {}
---@param id number
---@return BaseAnimSetType
function config.BaseAnimSet.FromID(id) end

---@class config.Cursor
config.Cursor = {}
---@param id number
---@return CursorType
function config.Cursor.FromID(id) end

---@class config.DBRow
config.DBRow = {}
---@param id number
---@return DBRowType
function config.DBRow.FromID(id) end

---@class config.DBTable
config.DBTable = {}
---@param id number
---@return DBTableType
function config.DBTable.FromID(id) end

---@class config.Enum
config.Enum = {}
---@param id number
---@return EnumType
function config.Enum.FromID(id) end

---@class config.Font
config.Font = {}
---@param id number
---@return FontType
function config.Font.FromID(id) end

---@class config.Headbar
config.Headbar = {}
---@param id number
---@return HeadbarType
function config.Headbar.FromID(id) end

---@class config.Hitmark
config.Hitmark = {}
---@param id number
---@return HitmarkType
function config.Hitmark.FromID(id) end

---@class config.Inv
config.Inv = {}
---@param id number
---@return InvType
function config.Inv.FromID(id) end

---@class config.Loc
config.Loc = {}
---@param id number
---@return LocType
function config.Loc.FromID(id) end

---@class config.NPC
config.NPC = {}
---@param id number
---@return NPCType
function config.NPC.FromID(id) end

---@class config.Obj
config.Obj = {}
---@param id number
---@return ObjType
function config.Obj.FromID(id) end

---@class config.Param
config.Param = {}
---@param id number
---@return ParamType
function config.Param.FromID(id) end

---@class config.Quest
config.Quest = {}
---@param id number
---@return QuestType
function config.Quest.FromID(id) end

---@class config.SpotAnim
config.SpotAnim = {}
---@param id number
---@return SpotAnimType
function config.SpotAnim.FromID(id) end

---@class config.Struct
config.Struct = {}
---@param id number
---@return StructType
function config.Struct.FromID(id) end

---@enum ValueType
ValueType = { UNSUPPORTED = -1, ACHIEVEMENT = 131, AREA = 16, BASEANIMSET = 44, BOOLEAN = 1, CATEGORY = 41, CHAR = 42, CHATCAT = 29, CHATPHRASE = 24, COMPONENT = 9, COORDGRID = 22, CURSOR = 5, CUTSCENE2D = 138, DBTABLE = 129, DBROW = 74, ENUM = 26, FONT = 25, HITMARK = 62, IDKIT = 10, INTEGER = 0, INV = 39, LOC = 30, LONG = 110, MAPELEMENT = 59, MATERIAL = 102, MODEL = 31, NPC = 32, NPC_UID = 38, OBJ = 33, OVERLAYINTERFACE = 99, PLAYER_UID = 34, QUEST = 3, SEQ = 6, SPOTANIM = 37, SKILL = 17, SPRITE = 23, STRING = 36, STRUCT = 73, SYNTH = 14, VAR_INT = 209, VORBIS = 57 }

---@class AchievementTestSkill
---@field group number
---@field skillTypes SkillType[]
---@field totalLevels number
---@field description string
---@field isComplete boolean
local AchievementTestSkill = {}

---@class AchievementTestQuest
---@field group number
---@field quest QuestType
---@field description string
---@field isComplete boolean
local AchievementTestQuest = {}

---@class AchievementTestAchievement
---@field group number
---@field achievement AchievementType
---@field description string
---@field isComplete boolean
local AchievementTestAchievement = {}

---@class AchievementTestVarTotal
---@field group number
---@field vars VarType[]
---@field totalValue number
---@field description string
---@field isComplete boolean
local AchievementTestVarTotal = {}

---@class AchievementTestVarTestBit
---@field group number
---@field var VarType
---@field bitIndex number
---@field bitValue number
---@field description string
---@field isComplete boolean
local AchievementTestVarTestBit = {}

---@class AchievementTests
---@field skills AchievementTestSkill[]
---@field quests AchievementTestQuest[]
---@field achievements AchievementTestAchievement[]
---@field varTotals AchievementTestVarTotal[]
---@field varTestBits AchievementTestVarTestBit[]
local AchievementTests = {}

---@class AchievementDescription
---@field type AchievementDescriptionType
---@field text string
local AchievementDescription = {}

---@class AchievementType
---@field id number
---@field configName string
---@field typeName string
---@field name string
---@field reward string
---@field isMembers boolean
---@field category number
---@field subCategory number
---@field spriteID number
---@field runeScore number
---@field hiddenType AchievementHiddenType
---@field graceExpiryRunedate number
---@field hasRequirementDescriptions boolean
---@field totalPrereqCount number
---@field totalRequirementCount number
---@field dbRowConfig DBRowType?
---@field tallyTarget number
---@field tallyProgress number
---@field descriptions AchievementDescription[]
---@field prereqs AchievementTests
---@field requirements AchievementTests
---@field progress number
---@field prereqsComplete boolean
---@field prereqGroupCount number
---@field completionCountForPrereqGroups number
---@field requirementGroupCount number
---@field completionCountForRequirementGroups number
local AchievementType = {}
---@param group number
---@return boolean
function AchievementType:GetPrereqGroupComplete(group) end
---@param group number
---@return number
function AchievementType:GetSubItemCompletionCountForPrereqGroup(group) end
---@param group number
---@return number
function AchievementType:GetSubItemCompletionCountForRequirementGroup(group) end

---@class BaseAnimSetType
---@field id number
---@field configName string
---@field typeName string
---@field overlayHeight number
local BaseAnimSetType = {}

---@class CursorType
---@field id number
---@field configName string
---@field typeName string
---@field hotspotX number
---@field hotspotY number
---@field spriteID number
local CursorType = {}

---@class DBRowType
---@field id number
---@field configName string
---@field typeName string
---@field columnCount number
---@field ownerDBTable DBTableType
local DBRowType = {}
---@param columnIndex number
---@return number
function DBRowType:GetColumnValueCount(columnIndex) end
---@param columnIndex number
---@return ValueType[]
function DBRowType:GetColumnValueTypes(columnIndex) end
---@param columnIndex number
---@return any?[]
function DBRowType:GetColumnValues(columnIndex) end

---@class DBTableType
---@field id number
---@field configName string
---@field typeName string
---@field columnCount number
local DBTableType = {}
---@param columnIndex number
---@return number
function DBTableType:GetColumnValueCount(columnIndex) end
---@param columnIndex number
---@return ValueType[]
function DBTableType:GetColumnValueTypes(columnIndex) end
---@param columnIndex number
---@return boolean
function DBTableType:GetColumnHasDefaultValues(columnIndex) end
---@param columnIndex number
---@return any?[]
function DBTableType:GetColumnDefaultValues(columnIndex) end

---@class EnumType
---@field id number
---@field configName string
---@field typeName string
---@field valueCount number
---@field values any[][]
---@field inputValueType ValueType
---@field outputValueType ValueType
local EnumType = {}
---@param inputValue any
---@return any?
function EnumType:GetOutputValue(inputValue) end
---@param outputValue any
---@return boolean
function EnumType:HasOutputValue(outputValue) end
---@param outputValue any
---@return any[]
function EnumType:GetInputValues(outputValue) end

---@class FontType
---@field id number
---@field configName string
---@field typeName string
---@field baseline number
---@field upperCaseAscent number
---@field lowerCaseAscent number
---@field maxAscent number
---@field maxDescent number
local FontType = {}
---@param text string
---@param ignoreTags? boolean
---@return number
function FontType:GetStringWidth(text, ignoreTags) end
---@param text string
---@param wrapWidth number
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return number
function FontType:GetStringWidthMultiline(text, wrapWidth, ignoreTags, noWordWrapping, noTrimEdges) end
---@param text string
---@param wrapWidth number
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return number
function FontType:GetStringLineCount(text, wrapWidth, ignoreTags, noWordWrapping, noTrimEdges) end
---@param text string
---@param wrapWidth number
---@param lineSpacing number
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return number[]
function FontType:GetStringHeightAndLineCount(text, wrapWidth, lineSpacing, ignoreTags, noWordWrapping, noTrimEdges) end
---@param text string
---@param wrapWidth number
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return string[]
function FontType:SplitString(text, wrapWidth, ignoreTags, noWordWrapping, noTrimEdges) end
---@param text string
---@param lineIndex number
---@param wrapWidth number
---@param ignoreTags? boolean
---@param noWordWrapping? boolean
---@param noTrimEdges? boolean
---@return string
function FontType:GetSplitStringLine(text, lineIndex, wrapWidth, ignoreTags, noWordWrapping, noTrimEdges) end

---@class HeadbarType
---@field id number
---@field configName string
---@field typeName string
---@field displayOrder number
local HeadbarType = {}

---@class HitmarkType
---@field id number
---@field configName string
---@field typeName string
---@field duration number
local HitmarkType = {}

---@class InvType
---@field id number
---@field configName string
---@field typeName string
---@field size number
---@field stockCount number
local InvType = {}

---@class LocType
---@field id number
---@field configName string
---@field typeName string
---@field name string
---@field fastPicking boolean
---@field params ParamType[]
local LocType = {}
---@param param ParamType
---@return any
function LocType:GetParamValue(param) end
---@param param ParamType
---@return boolean
function LocType:HasParam(param) end

---@class NPCType
---@field id number
---@field configName string
---@field typeName string
---@field name string
---@field attackOpPriority boolean
---@field visibleCombatLevel number
---@field castsShadows boolean
---@field overlayHeight number
---@field walkSmoothing boolean
---@field isExamineOnly boolean
---@field attackOpIndex number
---@field examineOpIndex number
---@field firstUniqueOpIndex number
---@field fastPicking boolean
---@field roughBounding number
---@field resize Vector3
---@field gridSize number
---@field turnSpeed number
---@field isActive boolean
---@field isFamiliar boolean
---@field isAlwaysOnTop boolean
---@field isAlwaysOnBottom boolean
---@field priorityOffset number
---@field isOnMiniMap boolean
---@field mapElement number
---@field isMultiNPC boolean
---@field multiVarp number
---@field multiVarpBit number
---@field hasCustomBounding boolean
---@field hasBackgroundSound boolean
---@field backgroundSoundReady number
---@field backgroundSoundCrawl number
---@field backgroundSoundWalk number
---@field backgroundSoundRun number
---@field backgroundSoundRange number
---@field backgroundSoundDropoffRange number
---@field backgroundSoundVolume number
---@field params ParamType[]
local NPCType = {}
---@param param ParamType
---@return any
function NPCType:GetParamValue(param) end
---@param param ParamType
---@return boolean
function NPCType:HasParam(param) end

---@class ObjType
---@field id number
---@field configName string
---@field typeName string
---@field name string
---@field cost number
---@field params ParamType[]
local ObjType = {}
---@param param ParamType
---@return any
function ObjType:GetParamValue(param) end
---@param param ParamType
---@return boolean
function ObjType:HasParam(param) end

---@class ParamType
---@field id number
---@field configName string
---@field typeName string
---@field valueType ValueType
---@field defaultValue any
local ParamType = {}

---@class MasterQuestVarPlayer
---@field varPlayer VarType
---@field startState number
---@field endState number
local MasterQuestVarPlayer = {}

---@class QuestPreReqSkill
---@field skillType SkillType
---@field minimumLevel number
local QuestPreReqSkill = {}

---@class SpotAnimType
---@field id number
---@field configName string
---@field typeName string
---@field seqID number
local SpotAnimType = {}

---@class StructType
---@field id number
---@field configName string
---@field typeName string
---@field paramCount number
---@field paramValues ParamType[][]
---@field params ParamType[]
local StructType = {}
---@param param ParamType
---@return any
function StructType:GetParamValue(param) end
---@param param ParamType
---@return boolean
function StructType:HasParam(param) end

---@class VarType
---@field id number
---@field configName string
---@field typeName string
---@field value any
---@field valueType ValueType
---@field isVarBit boolean
---@field baseVar VarType
---@field varBitMask number
local VarType = {}

---@class config
config = {}
config.ValueType = ValueType
config.AchievementTestSkill = AchievementTestSkill
config.AchievementTestQuest = AchievementTestQuest
config.AchievementTestAchievement = AchievementTestAchievement
config.AchievementTestVarTotal = AchievementTestVarTotal
config.AchievementTestVarTestBit = AchievementTestVarTestBit
config.AchievementTests = AchievementTests
config.AchievementDescription = AchievementDescription
config.AchievementType = AchievementType
config.BaseAnimSetType = BaseAnimSetType
config.CursorType = CursorType
config.DBRowType = DBRowType
config.DBTableType = DBTableType
config.EnumType = EnumType
config.FontType = FontType
config.HeadbarType = HeadbarType
config.HitmarkType = HitmarkType
config.InvType = InvType
config.LocType = LocType
config.NPCType = NPCType
config.ObjType = ObjType
config.ParamType = ParamType
config.MasterQuestVarPlayer = MasterQuestVarPlayer
config.QuestPreReqSkill = QuestPreReqSkill
config.SpotAnimType = SpotAnimType
config.StructType = StructType
config.VarType = VarType

-- ===== ui.d.ts =====
---@alias LabelData TextData
---@class RuntimeSprite
local RuntimeSprite = {}

---@class Rect
local Rect = {}

---@class Pos
---@field x number
---@field y number
---@field xParentPc number
---@field yParentPc number
---@field xSelfPc number
---@field ySelfPc number
local Pos = {}
---@overload fun(other: Pos): Pos
---@overload fun(x: number, y: number): Pos
---@overload fun(x: number, y: number, xParentPc: number, yParentPc: number): Pos
---@overload fun(x: number, y: number, xParentPc: number, yParentPc: number, xSelfPc: number, ySelfPc: number): Pos
---@return Pos
function Pos.new() end

---@class Size
---@field width number
---@field height number
---@field widthParentPc number
---@field heightParentPc number
local Size = {}
---@overload fun(other: Size): Size
---@overload fun(width: number, height: number): Size
---@overload fun(width: number, height: number, widthParentPc: number, heightParentPc: number): Size
---@return Size
function Size.new() end

---@class Margin
---@field left number
---@field top number
---@field right number
---@field bottom number
local Margin = {}
---@overload fun(allSides: number): Margin
---@overload fun(left: number, top: number, right: number, bottom: number): Margin
---@return Margin
function Margin.new() end

---@class TextDataConfig
local TextDataConfig = {}

---@class TextData
---@field content string
---@field font number
---@field lineSpacing number
---@field alignHorizontal AlignMode
---@field alignVertical AlignMode
---@field maxLines number
---@field alpha number
---@field colour Vector4
---@field rgba number
---@field shadowColour Vector4
---@field shadowRGBA number
---@field isShadowed boolean
local TextData = {}
---@overload fun(self: TextData, horizontalAlignment: AlignMode, verticalAlignment: AlignMode)
---@param alignment AlignMode
function TextData:AlignTo(alignment) end
---@param config TextDataConfig
function TextData:SetConfig(config) end
---@return TextDataConfig
function TextData:GetConfigCopy() end

---@class SpriteDataConfig
local SpriteDataConfig = {}

---@class SpriteData
---@field sprite number|RuntimeSprite
---@field spriteID number
---@field runtimeSprite RuntimeSprite?
---@field visualMargins Margin
---@field outlineWidth number
---@field rotationRadians number
---@field rotationDegrees number
---@field alpha number
---@field colour Vector4
---@field rgba number
---@field shadowColour Vector4
---@field shadowRGBA number
---@field isFlippedHorizontally boolean
---@field isFlippedVertical boolean
---@field isTiling boolean
local SpriteData = {}
---@param config SpriteDataConfig
function SpriteData:SetConfig(config) end
---@return SpriteDataConfig
function SpriteData:GetConfigCopy() end

---@class ScrollBar
---@field size number
---@field visible boolean
---@field autohide boolean
---@field buttonLength number
---@field backgroundSprite SpriteData
---@field buttonSprite SpriteData
---@field handleSprite SpriteData
local ScrollBar = {}

---@class OpNameFilter
---@field filterString string
---@field exactMatch boolean
---@field invertFilter boolean
local OpNameFilter = {}
---@overload fun(filterString: string, exactMatch: boolean, invertFilter: boolean): OpNameFilter
---@return OpNameFilter
function OpNameFilter.new() end
---@param testString string
---@return boolean
function OpNameFilter:Test(testString) end

---@class ComponentOpConfig
---@field pauseText string
---@field opWikiText string
---@field numOpNames number
---@field numOpCursors number
---@field opNames string[]
---@field opBaseName string
---@field opCursors number[]
---@field targetOpVerb string
---@field targetOpCursor number
local ComponentOpConfig = {}
---@param opIndex number
---@return string
function ComponentOpConfig:GetOpName(opIndex) end
function ComponentOpConfig:ClearOpNames() end
---@param opIndex number
---@return number
function ComponentOpConfig:GetOpCursor(opIndex) end
---@param opIndex number
---@param cursorID number
function ComponentOpConfig:SetOpCursor(opIndex, cursorID) end
function ComponentOpConfig:ClearOpCursors() end
---@return boolean
function ComponentOpConfig:HasHiddenTests() end
---@param opIndex number
---@return boolean
function ComponentOpConfig:TestOpIsHidden(opIndex) end
function ComponentOpConfig:ClearHiddenOps() end
---@param opIndex number
---@param hidden boolean
function ComponentOpConfig:SetOpIDHidden(opIndex, hidden) end
---@param opIndex number
---@return boolean
function ComponentOpConfig:GetOpIDHidden(opIndex) end
---@param filter OpNameFilter
function ComponentOpConfig:SetOpNameHidden(filter) end
---@return OpNameFilter
function ComponentOpConfig:GetOpNameHidden() end
---@return boolean
function ComponentOpConfig:HasHighPriorityTests() end
---@param opIndex number
---@return boolean
function ComponentOpConfig:TestOpIsHighPriority(opIndex) end
function ComponentOpConfig:ClearHighPriorityOps() end
---@param opIndex number
---@param highPriority boolean
function ComponentOpConfig:SetOpIDHighPriority(opIndex, highPriority) end
---@param opIndex number
---@return boolean
function ComponentOpConfig:GetOpIDHighPriority(opIndex) end
---@param filter OpNameFilter
function ComponentOpConfig:SetOpNameHighPriority(filter) end
---@return OpNameFilter
function ComponentOpConfig:GetOpNameHighPriority() end

---@class ComponentSwipeConfig
---@field directionMask number
---@field deadZoneHorizontal number
---@field deadZoneVertical number
---@field deceleration number
---@field stopExponent number
local ComponentSwipeConfig = {}
---@param horizontal number
---@param vertical number
function ComponentSwipeConfig:SetDeadZone(horizontal, vertical) end

---@class ComponentDragConfig
---@field draggedComponent Component
---@field renderBehaviour DragRenderBehaviour
---@field dragDelayTicks number
---@field deadZone number
local ComponentDragConfig = {}

---@class ComponentPinchConfig
---@field directionMask number
---@field threshold number
local ComponentPinchConfig = {}

---@class ComponentCursorConfig
---@field mouseOverCursor number
---@field targetValidCursor number
---@field targetInvalidCursor number
local ComponentCursorConfig = {}

---@class ComponentParamsConfig
---@field valid boolean
local ComponentParamsConfig = {}
---@param paramID number
---@return (number|string)?
function ComponentParamsConfig:Get(paramID) end
---@param paramID number
---@return boolean
function ComponentParamsConfig:CheckExists(paramID) end

---@class Component
---@field position Pos
---@field size Size
---@field isSafeAreaRelative boolean
---@field x number
---@field y number
---@field width number
---@field height number
---@field alpha number
---@field rgb number
---@field rgba number
---@field colour Vector4
---@field hidden boolean
---@field visible boolean
---@field stylesheetID number
---@field aspectRatioProportion number
---@field aspectRatioWidth number
---@field aspectRatioHeight number
---@field aspectRatioMode AspectRatioMode
---@field enabled boolean
---@field clickthrough boolean
---@field isMouseOver boolean
---@field isClicked boolean
---@field opConfig ComponentOpConfig
---@field dragConfig ComponentDragConfig
---@field swipeConfig ComponentSwipeConfig
---@field pinchConfig ComponentPinchConfig
---@field cursorConfig ComponentCursorConfig
---@field paramsConfig ComponentParamsConfig
---@field type ComponentType
---@field parentInterface Interface
---@field interfaceID number
---@field staticID number
---@field categoryID number
---@field dynamicID number
---@field isRestricted boolean
local Component = {}
---@param x number
---@param parentPercentageX? number
---@param selfPercentageX? number
function Component:SetX(x, parentPercentageX, selfPercentageX) end
---@param y number
---@param parentPercentageY? number
---@param selfPercentageY? number
function Component:SetY(y, parentPercentageY, selfPercentageY) end
---@param x number
---@param y number
---@param parentPercentageX? number
---@param parentPercentageY? number
---@param selfPercentageX? number
---@param selfPercentageY? number
function Component:SetPos(x, y, parentPercentageX, parentPercentageY, selfPercentageX, selfPercentageY) end
---@param x number
---@param parentPercentageX? number
function Component:SetWidth(x, parentPercentageX) end
---@param y number
---@param parentPercentageY? number
function Component:SetHeight(y, parentPercentageY) end
---@param x number
---@param y number
---@param parentPercentageX? number
---@param parentPercentageY? number
function Component:SetSize(x, y, parentPercentageX, parentPercentageY) end
---@param widthRatio number
---@param heightRatio number
---@param mode AspectRatioMode
function Component:SetAspectRatio(widthRatio, heightRatio, mode) end
function Component:Destroy() end
function Component:MoveToFront() end
function Component:MoveToBack() end
function Component:UpdateLayout() end
---@overload fun(self: Component, hook: Hook, id: string, callback: fun(component: Component, scrollWheelYDelta?: number, ...): boolean|nil)
---@param hook Hook
---@param callback fun(component: Component, scrollWheelYDelta?: number, ...): boolean|nil
function Component:Subscribe(hook, callback) end
---@overload fun(self: Component, hook: Hook, id: string)
---@param hook Hook
function Component:Unsubscribe(hook) end
---@param hook Hook
function Component:UnsubscribeAll(hook) end
function Component:FlagRestricted() end

---@class ComponentCollection : Component
---@field scrollable boolean
---@field scrollX number
---@field scrollY number
---@field scrollWidth number
---@field scrollHeight number
local ComponentCollection = {}
---@param callback fun(component: Component, visible: boolean, ...): boolean
function ComponentCollection:IterateStaticComponents(callback) end
---@param callback fun(component: Component, visible: boolean, ...): boolean
function ComponentCollection:IterateDynamicComponents(callback) end
---@overload fun(self: ComponentCollection, categoryID: number, dynamicID: number): Component?
---@param staticID number
---@return Component?
function ComponentCollection:GetChild(staticID) end
---@param categoryID number
---@param dynamicID number
---@return boolean
function ComponentCollection:Delete(categoryID, dynamicID) end
function ComponentCollection:DeleteAll() end
---@param x number
---@param y number
function ComponentCollection:SetScrollPos(x, y) end
---@param width number
---@param height number
function ComponentCollection:SetScrollSize(width, height) end

---@class Canvas : Component
---@field numElements number
local Canvas = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Canvas
function Canvas.new(parent, categoryID, dynamicID) end
---@overload fun(self: Canvas, x: number, y: number, endX: number, endY: number, thickness: number, colour: Vector4)
---@param x number
---@param y number
---@param endX number
---@param endY number
---@param thickness number
---@param colourRGBA number
function Canvas:AddLine(x, y, endX, endY, thickness, colourRGBA) end
---@overload fun(self: Canvas, x: number, y: number, width: number, height: number, thickness: number, colour: Vector4)
---@param x number
---@param y number
---@param width number
---@param height number
---@param thickness number
---@param colourRGBA number
function Canvas:AddOutline(x, y, width, height, thickness, colourRGBA) end
---@overload fun(self: Canvas, x: number, y: number, width: number, height: number, colour: Vector4)
---@param x number
---@param y number
---@param width number
---@param height number
---@param colourRGBA number
function Canvas:AddRectangle(x, y, width, height, colourRGBA) end
---@overload fun(self: Canvas, x: number, y: number, width: number, height: number, startColour: Vector4, endColour: Vector4)
---@param x number
---@param y number
---@param width number
---@param height number
---@param startColourRGBA number
---@param endColourRGBA number
function Canvas:AddGradientH(x, y, width, height, startColourRGBA, endColourRGBA) end
---@overload fun(self: Canvas, x: number, y: number, width: number, height: number, startColour: Vector4, endColour: Vector4)
---@param x number
---@param y number
---@param width number
---@param height number
---@param startColourRGBA number
---@param endColourRGBA number
function Canvas:AddGradientV(x, y, width, height, startColourRGBA, endColourRGBA) end
---@overload fun(self: Canvas, p0X: number, p0Y: number, p1X: number, p1Y: number, p2X: number, p2Y: number, colour: Vector4)
---@param p0X number
---@param p0Y number
---@param p1X number
---@param p1Y number
---@param p2X number
---@param p2Y number
---@param colourRGBA number
function Canvas:AddTriangle(p0X, p0Y, p1X, p1Y, p2X, p2Y, colourRGBA) end
---@overload fun(self: Canvas, x: number, y: number, width: number, height: number, spriteID: number, uvs: Rect, colourRGBA: number)
---@overload fun(self: Canvas, x: number, y: number, width: number, height: number, spriteID: number, uvs: Rect, spriteConfig: SpriteDataConfig)
---@param x number
---@param y number
---@param width number
---@param height number
---@param spriteID number
---@param colourRGBA number
function Canvas:AddSprite(x, y, width, height, spriteID, colourRGBA) end
---@overload fun(self: Canvas, x: number, y: number, text: string, fontID: number, colour: Vector4)
---@overload fun(self: Canvas, x: number, y: number, text: string, textConfig: TextDataConfig)
---@overload fun(self: Canvas, x: number, y: number, areaWidth: number, areaHeight: number, text: string, textConfig: TextDataConfig)
---@param x number
---@param y number
---@param text string
---@param fontID number
---@param colourRGBA number
function Canvas:AddText(x, y, text, fontID, colourRGBA) end
function Canvas:Clear() end
function Canvas:Undo() end

---@class Line : Component
---@field invert boolean
---@field width number
local Line = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Line
function Line.new(parent, categoryID, dynamicID) end

---@class Rectangle : Component
---@field fill boolean
---@field outlineThickness number
local Rectangle = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Rectangle
function Rectangle.new(parent, categoryID, dynamicID) end

---@class Text : Component
---@field associatedObjectID number
---@field associatedObjectQuantity number
---@field content string
---@field font number
---@field lineSpacing number
---@field alignHorizontal AlignMode
---@field alignVertical AlignMode
---@field maxLines number
---@field shadowColour Vector4
---@field shadowRGBA number
---@field isShadowed boolean
local Text = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Text
function Text.new(parent, categoryID, dynamicID) end
---@param objectID number
---@param quantity? number
function Text:SetAssociatedObject(objectID, quantity) end
---@overload fun(self: Text, horizontalAlignment: AlignMode, verticalAlignment: AlignMode)
---@param alignment AlignMode
function Text:AlignTo(alignment) end
---@param config TextDataConfig
function Text:SetConfig(config) end
---@return TextDataConfig
function Text:GetConfigCopy() end

---@class Sprite : Component
---@field associatedObjectID number
---@field associatedObjectQuantity number
---@field associatedObjectQuantityMode ObjectQuantityDisplayMode
---@field sprite number|RuntimeSprite
---@field spriteID number
---@field runtimeSprite RuntimeSprite
---@field visualMargins Margin
---@field outlineWidth number
---@field rotationDegrees number
---@field rotationRadians number
---@field isFlippedHorizontally boolean
---@field isFlippedVertical boolean
---@field isTiling boolean
---@field shadowColour Vector4
---@field shadowRGBA number
local Sprite = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Sprite
function Sprite.new(parent, categoryID, dynamicID) end
---@param objectID number
---@param quantity? number
function Sprite:SetAssociatedObject(objectID, quantity) end
---@overload fun(self: Sprite, horizontalAlignment: AlignMode, verticalAlignment: AlignMode)
---@param alignment AlignMode
function Sprite:AlignTo(alignment) end
---@param config SpriteDataConfig
function Sprite:SetConfig(config) end
---@return SpriteDataConfig
function Sprite:GetConfigCopy() end

---@class ModelEnvironment
---@field ambient number
---@field contrast number
---@field anticontrast number
---@field sunRGB Vector3
---@field sunDirection Vector3
---@field shadowBias number
---@field envMapID number
---@field exposureKey number
---@field minAutoExposure number
---@field maxAutoExposure number
---@field bloomScale number
local ModelEnvironment = {}

---@class NPCCustomisation
---@field isPlayerClone boolean
---@field modelList number[]
---@field modelScaleList number[]
---@field modelRotationList Vector3[]
---@field modelTranslationList Vector3[]
---@field modelRecolourList table<number, number[]>
---@field modelRematerialList table<number, number[]>
---@field recolourDest number[]
---@field rematerialDest number[]
---@field playerIdkColour number[]
local NPCCustomisation = {}
---@overload fun(npcID: number, customisingBody: boolean): NPCCustomisation
---@param customisingBody boolean
---@return NPCCustomisation
function NPCCustomisation.new(customisingBody) end
---@param modelSlot number
---@param modelID number
---@param scale? number
---@param translation? Vector3
---@param rotationYawPitchRoll? Vector3
function NPCCustomisation:SetModelSlot(modelSlot, modelID, scale, translation, rotationYawPitchRoll) end
---@param modelSlot number
---@param rematerialSlot number
---@param sourceMaterialID number
---@param replacementMaterialID number
function NPCCustomisation:SetModelSlotRematerial(modelSlot, rematerialSlot, sourceMaterialID, replacementMaterialID) end
---@param modelSlot number
---@param recolourSlot number
---@param sourceColourHSL number
---@param replacementColourHSL number
function NPCCustomisation:SetModelSlotRecolour(modelSlot, recolourSlot, sourceColourHSL, replacementColourHSL) end

---@class Model : Component
---@field npcCustomisation NPCCustomisation
---@field environment ModelEnvironment
---@field modelType ModelType
---@field modelID1 number
---@field modelID2 number
---@field animID number
---@field rotation Vector3
---@field viewDistance number
---@field worldOffset Vector3
---@field screenOffset Vector3
---@field modelWidth number
---@field modelHeight number
---@field orthographic boolean
---@field disableZWrite boolean
---@field associatedObjectID number
---@field associatedObjectQuantity number
---@field usePlayerModelRecolour boolean
local Model = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Model
function Model.new(parent, categoryID, dynamicID) end
---@param type ModelType
---@param modelID number
---@param secondaryModelID? number
function Model:SetModel(type, modelID, secondaryModelID) end
---@param ambient number
---@param contrast number
---@param antiContrast number
---@param sunRGB Vector3
---@param sunDirection Vector3
---@param envMapID number
function Model:SetLighting(ambient, contrast, antiContrast, sunRGB, sunDirection, envMapID) end
---@param position Vector3
---@param rotationYawPitchRoll Vector3
---@param scale Vector3
---@param durationMs number
function Model:SetTransform(position, rotationYawPitchRoll, scale, durationMs) end
---@param slot number
---@param sourceColourHSL number
---@param replacementColourHSL number
function Model:SetRecolour(slot, sourceColourHSL, replacementColourHSL) end
---@param slot number
---@param sourceMaterialID number
---@param replacementMaterialID number
function Model:SetRematerial(slot, sourceMaterialID, replacementMaterialID) end
---@param objectID number
---@param quantity? number
function Model:SetAssociatedObject(objectID, quantity) end
---@param logicTick number
function Model:RestartAnimation(logicTick) end
function Model:ResetEnvironment() end

---@class ModelCamera
---@field clearColour Vector4
---@field useLookAt boolean
---@field transitionRatio number
---@field transitionType ModelCameraTransition
---@field transitionMaskSprite number
---@field isTransitionInProgress boolean
---@field isTransitionComplete boolean
---@field sortModelsUsingComponentOrder boolean
---@field fov number
---@field position Vector3
---@field lookAt Vector3
---@field yawPitchRoll Vector3
---@field nearPlane number
---@field farPlane number
local ModelCamera = {}
---@param transition ModelCameraTransition
---@param maskSpriteID number
---@param durationMs number
function ModelCamera:StartTransition(transition, maskSpriteID, durationMs) end
function ModelCamera:ClearTransition() end
---@param fov number
---@param durationMs number
function ModelCamera:SetFOV(fov, durationMs) end
---@param position Vector3
---@param durationMs number
function ModelCamera:SetPosition(position, durationMs) end
---@param target Vector3
---@param durationMs number
function ModelCamera:SetLookAt(target, durationMs) end
---@param yawPitchRoll Vector3
---@param durationMs number
function ModelCamera:SetYawPitchRoll(yawPitchRoll, durationMs) end
---@param near number
---@param far number
function ModelCamera:SetClipPlanes(near, far) end

---@class ModelCameraInfo
---@field clearColour Vector4
---@field useLookAt boolean
local ModelCameraInfo = {}
---@return ModelCameraInfo
function ModelCameraInfo.new() end
---@param fov number
---@param durationMs number
function ModelCameraInfo:SetFOV(fov, durationMs) end
---@param position Vector3
---@param durationMs number
function ModelCameraInfo:SetPosition(position, durationMs) end
---@param target Vector3
---@param durationMs number
function ModelCameraInfo:SetLookAt(target, durationMs) end
---@param yawPitchRoll Vector3
---@param durationMs number
function ModelCameraInfo:SetYawPitchRoll(yawPitchRoll, durationMs) end

---@class ModelGroup : ComponentCollection
---@field activeCameraID number
---@field activeCamera ModelCamera?
local ModelGroup = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return ModelGroup
function ModelGroup.new(parent, categoryID, dynamicID) end
---@overload fun(self: ModelGroup, camera: ModelCamera): number
---@overload fun(self: ModelGroup, camera: ModelCameraInfo): number
---@return number
function ModelGroup:AddCamera() end
---@param cameraIndex number
function ModelGroup:DeleteCamera(cameraIndex) end
---@param cameraIndex number
---@param transition ModelCameraTransition
---@param transitionMaskSpriteID number
---@param transitionDurationMs number
---@return boolean
function ModelGroup:SwitchCamera(cameraIndex, transition, transitionMaskSpriteID, transitionDurationMs) end
---@param cameraIndex number
---@return boolean
function ModelGroup:IsValidCameraID(cameraIndex) end
---@param cameraIndex number
---@return ModelCamera?
function ModelGroup:GetCamera(cameraIndex) end

---@class RadialProgressOverlay : Component
---@field curValue number
---@field initialValue number
---@field endValue number
---@field progress number
---@field maskSprite SpriteData
local RadialProgressOverlay = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return RadialProgressOverlay
function RadialProgressOverlay.new(parent, categoryID, dynamicID) end
---@param initialValue number
---@param endValue number
---@param flags number
function RadialProgressOverlay:Start(initialValue, endValue, flags) end

---@class Button : Component
---@field label string
---@field isToggled boolean
---@field canToggle boolean
---@field mode TriggerMode
---@field associatedObjectID number
---@field associatedObjectQuantity number
---@field showAssociatedObjectText boolean
---@field showAssociatedObjectSprite boolean
---@field contentMargin Margin
---@field text TextData
---@field sprite SpriteData
local Button = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Button
function Button.new(parent, categoryID, dynamicID) end
---@param objectID number
---@param quantity? number
function Button:SetAssociatedObject(objectID, quantity) end

---@class Check : Component
---@field label string
---@field value boolean
---@field alignment CheckAlignMode
---@field buttonSize number
---@field text TextData
---@field sprite SpriteData
local Check = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Check
function Check.new(parent, categoryID, dynamicID) end

---@class ComboEntry
---@field text string
---@field id number
---@field selectable boolean
local ComboEntry = {}

---@class ComboField : Component
---@field hasSelection boolean
---@field selectedID number
---@field selectedLabel string
---@field entryHeight number
---@field dropdownMaxVisibleEntries number
---@field entries ComboEntry[]
---@field numEntries number
---@field mouseoverForegroundColour Vector4
---@field mouseoverForegroundRGBA number
---@field mouseoverBackgroundColour Vector4
---@field mouseoverBackgroundRGBA number
---@field selectedForegroundColour Vector4
---@field selectedForegroundRGBA number
---@field selectedBackgroundColour Vector4
---@field selectedBackgroundRGBA number
---@field disabledForegroundColour Vector4
---@field disabledForegroundRGBA number
---@field caretColour Vector4
---@field caretRGBA number
---@field errorCaretColour Vector4
---@field errorCaretRGBA number
---@field selectionHighlightColour Vector4
---@field selectionHighlightRGBA number
---@field contentMargin Margin
---@field headerMargin Margin
---@field entryText TextData
---@field entrySprite SpriteData
---@field buttonSprite SpriteData
---@field headerSprite SpriteData
---@field scrollbar ScrollBar
local ComboField = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return ComboField
function ComboField.new(parent, categoryID, dynamicID) end
---@param label string
---@param id number
---@return boolean
function ComboField:Add(label, id) end
---@param id number
---@return boolean
function ComboField:Remove(id) end
function ComboField:Clear() end
function ComboField:UnselectAll() end
---@param id number
---@param triggerEvents? boolean
---@return boolean
function ComboField:Select(id, triggerEvents) end
---@param id number
---@return boolean
function ComboField:HasEntry(id) end
---@overload fun(self: ComboField, entriesMap: table<string, number>, selectedID?: number): boolean
---@param entries string[]
---@param selectedID? number
---@return boolean
function ComboField:SetEntries(entries, selectedID) end

---@class InputField : Component
---@field content string
---@field contentQuantity number?
---@field visibility TextContentVisibilityMode
---@field filterMode InputFieldFilterMode
---@field maxLength number
---@field inputMode InputFieldKeyHandlingMode
---@field emptyText string
---@field caretColour Vector4
---@field caretRGBA number
---@field errorCaretColour Vector4
---@field errorCaretRGBA number
---@field selectionHighlightColour Vector4
---@field selectionHighlightRGBA number
---@field emptyTextColour Vector4
---@field emptyTextRGBA number
---@field contentMargin Margin
---@field text TextData
---@field containerSprite SpriteData
---@field scrollbar ScrollBar
local InputField = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return InputField
function InputField.new(parent, categoryID, dynamicID) end
---@param visibility TextContentVisibilityMode
---@param filter InputFieldFilterMode
---@param maxLength number
function InputField:Setup(visibility, filter, maxLength) end

---@class ListEntry
---@field text string
---@field id number
---@field enabled boolean
---@field visible boolean
---@field selected boolean
local ListEntry = {}

---@class List : Component
---@field numSelectedEntries number
---@field selectedEntries ListEntry[]
---@field entryHeight number
---@field entryIconScale number
---@field dropdownButtonOffset number
---@field dropdownButtonSize number
---@field dropdownMaxVisibleEntries number
---@field isDropdown boolean
---@field maxSelected number
---@field entries ListEntry[]
---@field contentMargin Margin
---@field headerMargin Margin
---@field scrollbar ScrollBar
---@field entryText TextData
---@field entrySprite SpriteData
---@field buttonSprite SpriteData
---@field headerSprite SpriteData
local List = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return List
function List.new(parent, categoryID, dynamicID) end
---@param label string
---@param id number
---@return boolean
function List:Add(label, id) end
---@overload fun(self: List, entriesMap: table<string, number>, selectedID?: number): boolean
---@param entries string[]
---@param selectedID? number
---@return boolean
function List:SetEntries(entries, selectedID) end
function List:Clear() end
function List:UnselectAll() end
---@param id number
---@param enabled boolean
---@return boolean
function List:SetEntryEnabled(id, enabled) end
---@param id number
---@param visible boolean
---@return boolean
function List:SetEntryVisible(id, visible) end
---@param id number
---@param selected boolean
---@param triggerEvents? boolean
---@return boolean
function List:SetEntrySelected(id, selected, triggerEvents) end
---@param id number
---@param spriteID number
---@return boolean
function List:SetEntryIcon(id, spriteID) end
---@param id number
---@return boolean
function List:GetEntryEnabled(id) end
---@param id number
---@return boolean
function List:GetEntryVisible(id) end
---@param id number
---@return boolean
function List:GetEntrySelected(id) end
---@param id number
---@return boolean
function List:HasEntry(id) end

---@class RadioGroup : Component
---@field numSelected number
---@field selectedValues number[]
---@field selectedLabels string[]
---@field entryMargin Margin
---@field labelsText TextData
---@field buttonSprite SpriteData
local RadioGroup = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return RadioGroup
function RadioGroup.new(parent, categoryID, dynamicID) end
---@param id number
---@param label string
---@return boolean
function RadioGroup:Add(id, label) end
---@param id number
---@return boolean
function RadioGroup:Remove(id) end
---@param id number
---@return boolean
function RadioGroup:HasEntry(id) end
---@param entries table<string, number>
---@return boolean
function RadioGroup:SetEntries(entries) end
---@param selectionIndex number
---@return number
function RadioGroup:GetSelectedValue(selectionIndex) end
---@param selectionIndex number
---@return string
function RadioGroup:GetSelectedLabel(selectionIndex) end
---@param id number
---@return boolean
function RadioGroup:GetOptionEnabled(id) end
---@param id number
---@param enabled boolean
---@return boolean
function RadioGroup:SetOptionEnabled(id, enabled) end
---@param id number
---@return boolean
function RadioGroup:GetOptionSelected(id) end
---@param id number
---@param selected boolean
---@param triggerEvents? boolean
---@return boolean
function RadioGroup:SetOptionSelected(id, selected, triggerEvents) end
---@param numColumns number
---@param spacing number
---@param buttonSize number
---@param buttonLabelSpacing number
function RadioGroup:SetVisualParams(numColumns, spacing, buttonSize, buttonLabelSpacing) end
---@param minSelectedEntries number
---@param maxSelectedEntries number
---@return boolean
function RadioGroup:SetSelectionLimits(minSelectedEntries, maxSelectedEntries) end

---@class Slider : Component
---@field value number
---@field valueLabel string
---@field minValue number
---@field maxValue number
---@field numValues number
---@field scale number
---@field rate number
---@field labelsText TextData
---@field thumbSprite SpriteData
---@field trackSprite SpriteData
---@field notchSprite SpriteData
local Slider = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Slider
function Slider.new(parent, categoryID, dynamicID) end
---@overload fun(self: Slider, min: number, max: number, curValue: number, valueDisplayDivisor: number, incrementRate: number): boolean
---@overload fun(self: Slider, entries: string[], selectedValue?: number): boolean
---@overload fun(self: Slider, entriesMap: table<string, number>, selectedValue?: number): boolean
---@param max number
---@param curValue number
---@return boolean
function Slider:Setup(max, curValue) end
---@param value number
---@param triggerEvents? boolean
---@return boolean
function Slider:SetValue(value, triggerEvents) end

---@class Carousel : Component
---@field selectedID number
---@field buttonWidth number
---@field buttonHeight number
---@field buttonOffset number
---@field contentMargin Margin
---@field entryText TextData
---@field buttonSprite SpriteData
---@field backgroundSprite SpriteData
local Carousel = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Carousel
function Carousel.new(parent, categoryID, dynamicID) end
---@overload fun(self: Carousel, id: number, iconSpriteID: number): boolean
---@param id number
---@param label string
---@return boolean
function Carousel:Add(id, label) end
function Carousel:Clear() end
---@param id number
---@return boolean
function Carousel:HasEntry(id) end
---@param id number
---@param enabled boolean
---@return boolean
function Carousel:SetEntryEnabled(id, enabled) end
---@param id number
---@return boolean
function Carousel:GetEntryEnabled(id) end
---@param id number
---@param triggerEvents? boolean
---@return boolean
function Carousel:Select(id, triggerEvents) end

---@class Layer : ComponentCollection
local Layer = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Layer
function Layer.new(parent, categoryID, dynamicID) end

---@class CutsceneLayer : Layer
local CutsceneLayer = {}

---@class Panel : ComponentCollection
---@field isVertical boolean
---@field spacing number
local Panel = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Panel
function Panel.new(parent, categoryID, dynamicID) end

---@class Grid : ComponentCollection
---@field cellWidth number
---@field cellHeight number
---@field columns number
---@field rows number
---@field hasFixedCellSizes boolean
---@field spacing number
local Grid = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return Grid
function Grid.new(parent, categoryID, dynamicID) end
---@param columns number
---@param rows number
function Grid:SetColumnRows(columns, rows) end
---@param width number
---@param height number
function Grid:SetCellSize(width, height) end

---@class GroupBox : ComponentCollection
---@field headerWidth number
---@field headerHeight number
---@field headerOffsetX number
---@field headerOffsetY number
---@field headerAlignment GroupBoxHeaderAlignMode
---@field headerText LabelData
---@field contentBackgroundSprite SpriteData
---@field headerBackgroundSprite SpriteData
---@field contentMargin Margin
local GroupBox = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return GroupBox
function GroupBox.new(parent, categoryID, dynamicID) end
---@param width number
---@param height number
---@param offsetX number
---@param offsetY number
---@param alignment GroupBoxHeaderAlignMode
function GroupBox:SetHeaderLayout(width, height, offsetX, offsetY, alignment) end

---@class PagedLayerHeader : Component
---@field target PagedLayer
---@field isHorizontal boolean
---@field contentMargin Margin
---@field pageHeaderMargin Margin
---@field entryText TextData
---@field backgroundSprite SpriteData
---@field disabledPageIcon SpriteData
---@field pageHeaderSprite SpriteData
local PagedLayerHeader = {}

---@class PagedLayer : ComponentCollection
---@field activePage number
---@field numPages number
---@field numBuiltinPages number
---@field contentMargin Margin
---@field backgroundSprite SpriteData
local PagedLayer = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return PagedLayer
function PagedLayer.new(parent, categoryID, dynamicID) end
---@param pageIndex number
---@param enabled boolean
function PagedLayer:SetPageEnabled(pageIndex, enabled) end
---@param pageIndex number
---@return boolean
function PagedLayer:GetPageEnabled(pageIndex) end
---@param pageIndex number
---@param label string
function PagedLayer:SetPageLabel(pageIndex, label) end
---@param pageIndex number
---@return string
function PagedLayer:GetPageLabel(pageIndex) end
---@param pageIndex number
---@param iconSpriteID number
function PagedLayer:SetPageIcon(pageIndex, iconSpriteID) end
---@param pageIndex number
---@return number
function PagedLayer:GetPageIcon(pageIndex) end
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return PagedLayerHeader
function PagedLayer:AddHeader(parent, categoryID, dynamicID) end

---@class PagedCarousel : PagedLayer
---@field isSinglePageDisplay boolean
---@field numFullyVisiblePages number
---@field isSwitchingPages boolean
---@field pageSpacing number
---@field inactivePageVisibility number
---@field inactivePageScale number
---@field inactivePageReceiveInput boolean
---@field inactivePageFadeRegionSize number
---@field buttonWidth number
---@field buttonHeight number
---@field buttonDisplayMode CarouselButtonDisplayMode
---@field buttonSprite SpriteData
---@field pageBackgroundSprite SpriteData
---@field pageContentMargin Margin
local PagedCarousel = {}
---@param parent ComponentCollection
---@param categoryID? number
---@param dynamicID? number
---@return PagedCarousel
function PagedCarousel.new(parent, categoryID, dynamicID) end

---@class StyleSheet
---@field id number
---@field parent StyleSheet
---@field parentID number
local StyleSheet = {}
---@param property number
---@return number?
function StyleSheet:GetValue(property) end
---@param property number
---@param value number
function StyleSheet:SetValue(property, value) end
---@param property number
---@return boolean
function StyleSheet:HasValue(property) end

---@class Interface
---@field id number
---@field clientOnly boolean
local Interface = {}
---@overload fun(self: Interface, interfaceID: number, staticID: number, categoryID: number, dynamicID: number): Component?
---@param interfaceID number
---@param staticID number
---@return Component?
function Interface:GetComponent(interfaceID, staticID) end

---@class InterfacesHelper
local InterfacesHelper = {}
---@param interfaceID number
---@return Interface?
function InterfacesHelper:GetInterface(interfaceID) end
---@overload fun(self: InterfacesHelper, interfaceID: number, staticID: number): Component?
---@overload fun(self: InterfacesHelper, interfaceID: number, staticID: number, categoryID: number, dynamicID: number): Component?
---@param combinedID number
---@return Component?
function InterfacesHelper:GetComponent(combinedID) end

---@class StyleSheetsHelper
local StyleSheetsHelper = {}
---@param styleSheetID number
---@return StyleSheet?
function StyleSheetsHelper:Find(styleSheetID) end
---@param styleSheetID number
---@return boolean
function StyleSheetsHelper:Contains(styleSheetID) end

---@enum Hook
Hook = { ONBUTTONPRESSED = 0, ONCONTENTCHANGED = 1, ONSELECTIONCHANGED = 2, ONCUTSCENEFINISHED = 3, ONCLICK = 4, ONCLICKREPEAT = 5, ONRELEASE = 6, ONHOLD = 7, ONMOUSEOVER = 8, ONMOUSEREPEAT = 9, ONMOUSELEAVE = 10, ONDRAG = 11, ONDRAGCOMPLETE = 12, ONSCROLLWHEEL = 13, ONKEY = 14, ONSWIPEVERTICAL = 15, ONSWIPEHORIZONTAL = 16, ONSWIPECOMPLETE = 17, ONPINCHHORIZONTAL = 18, ONPINCHVERTICAL = 19, ONPINCHCOMPLETE = 20, ONOP = 21, ONOPT = 22, ONTARGETENTER = 23, ONTARGETLEAVE = 24, ONVARPTRANSMIT = 25, ONINVTRANSMIT = 26, ONSTATTRANSMIT = 27, ONVARCTRANSMIT = 28, ONVARCSTRTRANSMIT = 29, ONVARCLANTRANSMIT = 30, ONCHATTRANSMIT = 31, ONFRIENDTRANSMIT = 32, ONCLANTRANSMIT = 33, ONCLANSETTINGSTRANSMIT = 34, ONCLANCHANNELTRANSMIT = 35, ONRELATIONSHIPSETTRANSMIT = 36, ONMISCTRANSMIT = 37, ONSTOCKTRANSMIT = 38, ONPLAYERGROUPTRANSMIT = 39, ONPLAYERGROUPVARPTRANSMIT = 40, ONCAMERAUPDATETRANSMIT = 41, ONTIMER = 42, ONDIALOGABORT = 43, ONSUBCHANGE = 44, ONCAMFINISHED = 45, ONRESIZE = 46 }

---@enum ComponentType
ComponentType = { LINE = 0, RECTANGLE = 1, LABEL = 2, SPRITE = 3, MODEL = 4, MODEL_GROUP = 5, RADIAL_PROGRESS_OVERLAY = 6, CUTSCENE_LAYER = 7, CANVAS = 8, BUTTON = 9, CHECK = 10, LIST = 11, INPUTFIELD = 12, SLIDER = 13, COMBO = 14, PAGED_LAYER_HEADER = 15, CAROUSEL = 16, PAGED_CAROUSEL = 17, RADIO_GROUP = 18, LAYER = 19, PANEL = 20, GRID = 21, PAGED_LAYER = 22, GROUP_BOX = 23 }

---@enum AlignMode
AlignMode = { TOPLEFT = 0, CENTRE = 1, BOTTOMRIGHT = 2, JUSTIFY = 3 }

---@enum AspectRatioMode
AspectRatioMode = { NO_SCALING = 0, SCALE_WIDTH = 1, SCALE_HEIGHT = 2 }

---@enum SelectionChangeEvent
SelectionChangeEvent = { DESELECTED = 0, SELECTED = 1, ERROR_MAX_SELECTED = 2, ERROR_NOT_SELECTABLE = 3 }

---@enum DragRenderBehaviour
DragRenderBehaviour = { TRANSPARENT_OVERLAY = 0, OPAQUE = 1, OPAQUE_OVERLAY = 2, INVISIBLE = 3 }

---@enum PlayerOpType
PlayerOpType = { NONE = 0, FRIEND = 1, GROUP_MEMBER = 2, GROUP_BANNED = 3, CLAN_MEMBER = 4, CLAN_GUEST = 5, FRIEND_CHAT = 6 }

---@enum PinchAxisBit
PinchAxisBit = { HORIZONTAL = 0, VERTICAL = 1 }

---@enum SwipeDirectionBit
SwipeDirectionBit = { LEFT = 0, RIGHT = 1, UP = 2, DOWN = 3 }

---@enum TriggerMode
TriggerMode = { ONPRESS_FINISH = 0, ONPRESS = 1, ONRELEASE = 2, REPEAT = 3 }

---@enum CheckAlignMode
CheckAlignMode = { INLINE = 0, INLINE_INVERTED = 1, LEFT = 2, RIGHT = 3 }

---@enum InputFieldKeyHandlingMode
InputFieldKeyHandlingMode = { DEFAULT = 0, CHAT = 1 }

---@enum InputFieldFilterMode
InputFieldFilterMode = { NONE = 0, ALPHANUMERIC = 1, NUMERIC = 2, QUANTITY = 3, NUMBERS_AS_TEXT = 4 }

---@enum InputFieldActionResult
InputFieldActionResult = { NONE = 0, ERROR = 1, CONTENT_CHANGE = 2, SUBMIT = 3, SUBMIT_ON_ESCAPE = 4, SUBMIT_ON_FOCUS_LOSS = 5 }

---@enum TextContentVisibilityMode
TextContentVisibilityMode = { VISIBLE = 0, SHOW_LAST = 1, HIDDEN = 2 }

---@enum ModelType
ModelType = { NONE = 0, MODEL = 1, NPC_HEAD = 2, PLAYER_HEAD = 3, OBJECT = 4, PLAYER_MODEL = 5, NPC_MODEL = 6, PLAYER_HEAD_NOWORN = 7, INV_MANWEAR_MODEL = 8, INV_WOMANWEAR_MODEL = 9 }

---@enum ModelCameraTransition
ModelCameraTransition = { NONE = 0, FADE = 1, CROSSFADE = 2 }

---@enum RadialProgressOverlayFlag
RadialProgressOverlayFlag = { AUTOMATIC = 0, REVERSE = 1, FLIP_HORIZONTAL = 2, FLIP_VERTICAL = 3 }

---@enum ObjectQuantityDisplayMode
ObjectQuantityDisplayMode = { NEVER = 0, ALWAYS = 1, MULTIPLE = 2 }

---@enum GroupBoxHeaderAlignMode
GroupBoxHeaderAlignMode = { LEFT = 0, CENTRE = 1, RIGHT = 2 }

---@enum CarouselButtonDisplayMode
CarouselButtonDisplayMode = { SIDES = 0 }

---@enum CutscenePlaybackEndReason
CutscenePlaybackEndReason = { FINISHED = 0, CANCELLED = 1, INTERRUPTED = 2, INTERFACE_CLOSED = 3 }

---@class ui
---@field Interfaces InterfacesHelper
---@field StyleSheets StyleSheetsHelper
ui = {}
ui.Pos = Pos
ui.Size = Size
ui.Margin = Margin
ui.TextDataConfig = TextDataConfig
ui.TextData = TextData
ui.SpriteDataConfig = SpriteDataConfig
ui.SpriteData = SpriteData
ui.ScrollBar = ScrollBar
ui.OpNameFilter = OpNameFilter
ui.ComponentOpConfig = ComponentOpConfig
ui.ComponentSwipeConfig = ComponentSwipeConfig
ui.ComponentDragConfig = ComponentDragConfig
ui.ComponentPinchConfig = ComponentPinchConfig
ui.ComponentCursorConfig = ComponentCursorConfig
ui.ComponentParamsConfig = ComponentParamsConfig
ui.Component = Component
ui.ComponentCollection = ComponentCollection
ui.Canvas = Canvas
ui.Line = Line
ui.Rectangle = Rectangle
ui.Text = Text
ui.Sprite = Sprite
ui.ModelEnvironment = ModelEnvironment
ui.NPCCustomisation = NPCCustomisation
ui.Model = Model
ui.ModelCamera = ModelCamera
ui.ModelCameraInfo = ModelCameraInfo
ui.ModelGroup = ModelGroup
ui.RadialProgressOverlay = RadialProgressOverlay
ui.Button = Button
ui.Check = Check
ui.ComboEntry = ComboEntry
ui.ComboField = ComboField
ui.InputField = InputField
ui.ListEntry = ListEntry
ui.List = List
ui.RadioGroup = RadioGroup
ui.Slider = Slider
ui.Carousel = Carousel
ui.Layer = Layer
ui.CutsceneLayer = CutsceneLayer
ui.Panel = Panel
ui.Grid = Grid
ui.GroupBox = GroupBox
ui.PagedLayerHeader = PagedLayerHeader
ui.PagedLayer = PagedLayer
ui.PagedCarousel = PagedCarousel
ui.StyleSheet = StyleSheet
ui.Interface = Interface
ui.InterfacesHelper = InterfacesHelper
ui.StyleSheetsHelper = StyleSheetsHelper
ui.Hook = Hook
ui.ComponentType = ComponentType
ui.AlignMode = AlignMode
ui.AspectRatioMode = AspectRatioMode
ui.SelectionChangeEvent = SelectionChangeEvent
ui.DragRenderBehaviour = DragRenderBehaviour
ui.PlayerOpType = PlayerOpType
ui.PinchAxisBit = PinchAxisBit
ui.SwipeDirectionBit = SwipeDirectionBit
ui.TriggerMode = TriggerMode
ui.CheckAlignMode = CheckAlignMode
ui.InputFieldKeyHandlingMode = InputFieldKeyHandlingMode
ui.InputFieldFilterMode = InputFieldFilterMode
ui.InputFieldActionResult = InputFieldActionResult
ui.TextContentVisibilityMode = TextContentVisibilityMode
ui.ModelType = ModelType
ui.ModelCameraTransition = ModelCameraTransition
ui.RadialProgressOverlayFlag = RadialProgressOverlayFlag
ui.ObjectQuantityDisplayMode = ObjectQuantityDisplayMode
ui.GroupBoxHeaderAlignMode = GroupBoxHeaderAlignMode
ui.CarouselButtonDisplayMode = CarouselButtonDisplayMode
ui.CutscenePlaybackEndReason = CutscenePlaybackEndReason

-- ===== math.d.ts =====
---@class Vector2
---@field x number
---@field y number
---@field u number
---@field v number
---@field isNormal boolean
---@field length number
---@field lengthSq number
---@field invLength number
Vector2 = {}
---@overload fun(v: number): Vector2
---@overload fun(x: number, y: number): Vector2
---@return Vector2
function Vector2.new() end
---@return Vector2
function Vector2:Abs() end
---@return Vector2
function Vector2:Ceil() end
---@return Vector2
function Vector2:Floor() end
---@param other Vector2
---@return number
function Vector2:Dot(other) end
---@param other Vector2
---@return Vector2
function Vector2:Max(other) end
---@param other Vector2
---@return Vector2
function Vector2:Min(other) end
function Vector2:Normalise() end
---@param fallback Vector2
---@return Vector2
function Vector2:NormaliseSafe(fallback) end

---@class Vector3
---@field x number
---@field y number
---@field z number
---@field isNormal boolean
---@field length number
---@field lengthSq number
---@field invLength number
Vector3 = {}
---@overload fun(v: number): Vector3
---@overload fun(x: number, y: number, z: number): Vector3
---@return Vector3
function Vector3.new() end
---@return Vector3
function Vector3:Abs() end
---@return Vector3
function Vector3:Ceil() end
---@return Vector3
function Vector3:Floor() end
---@param other Vector3
---@return number
function Vector3:Dot(other) end
---@param other Vector3
---@return Vector3
function Vector3:Max(other) end
---@param other Vector3
---@return Vector3
function Vector3:Min(other) end
function Vector3:Normalise() end
---@param fallback Vector3
---@return Vector3
function Vector3:NormaliseSafe(fallback) end
---@param other Vector3
---@return Vector3
function Vector3:Cross(other) end
---@param normal Vector3
---@return Vector3
function Vector3:Reflect(normal) end
---@param rotation Quaternion
---@return Vector3
function Vector3:Rotate(rotation) end

---@class Vector4
---@field x number
---@field y number
---@field z number
---@field w number
---@field r number
---@field g number
---@field b number
---@field a number
---@field xyz Vector3
---@field rgb Vector3
---@field xy Vector2
---@field zw Vector2
---@field isNormal boolean
---@field length number
---@field lengthSq number
---@field invLength number
Vector4 = {}
---@overload fun(v: number): Vector4
---@overload fun(x: number, y: number, z: number, w: number): Vector4
---@overload fun(xy: Vector2, zw: Vector2): Vector4
---@return Vector4
function Vector4.new() end
---@return Vector4
function Vector4:Abs() end
---@return Vector4
function Vector4:Ceil() end
---@return Vector4
function Vector4:Floor() end
---@param other Vector4
---@return number
function Vector4:Dot(other) end
---@param other Vector4
---@return Vector4
function Vector4:Max(other) end
---@param other Vector4
---@return Vector4
function Vector4:Min(other) end
function Vector4:Normalise() end
---@param fallback Vector4
---@return Vector4
function Vector4:NormaliseSafe(fallback) end

---@class Matrix33
Matrix33 = {}
---@param rotationAmount number
---@return Matrix33
function Matrix33.rotationY(rotationAmount) end
---@param rotation Quaternion
---@return Matrix33
function Matrix33.fromQuaternion(rotation) end

---@class Quaternion
Quaternion = {}
---@param yaw number
---@param pitch number
---@param roll number
---@return Quaternion
function Quaternion.fromYawPitchRoll(yaw, pitch, roll) end
---@param source Matrix33
---@return Quaternion
function Quaternion.fromMatrix(source) end
---@param rotation Quaternion
---@return Quaternion
function Quaternion:rotateBy(rotation) end

---@param start number
---@param final number
---@param t number
---@return number
function lerp(start, final, t) end

---@param start Vector2
---@param final Vector2
---@param t number
---@return Vector2
function lerp(start, final, t) end

---@param start Vector3
---@param final Vector3
---@param t number
---@return Vector3
function lerp(start, final, t) end

---@param start Vector4
---@param final Vector4
---@param t number
---@return Vector4
function lerp(start, final, t) end

---@param start Matrix33
---@param final Matrix33
---@param t number
---@return Matrix33
function lerp(start, final, t) end

---@param start Vector3
---@param final Vector3
---@param t number
---@return Vector3
function slerp(start, final, t) end

---@param start Quaternion
---@param final Quaternion
---@param t number
---@return Quaternion
function slerp(start, final, t) end

---@param value number
---@param min number
---@param max number
---@return number
function clamp(value, min, max) end

---@param min number
---@param max number
---@return number
function random(min, max) end

-- ===== audio.d.ts =====
---@class PluginAudioResource
local PluginAudioResource = {}

---@class SoundInstance
---@field isPlaying boolean
---@field isPaused boolean
---@field id number
local SoundInstance = {}
---@param ticksDelay? number
function SoundInstance:Start(ticksDelay) end
function SoundInstance:Stop() end
function SoundInstance:Pause() end
function SoundInstance:Resume() end

---@class SoundPlaybackParams
---@field type SoundType
---@field numLoops number
---@field volume number
---@field audioBus AudioBus
---@field emitterShape EmitterShape
---@field minDistance number
---@field maxDistance number
---@field origin Vector3
---@field level number
---@field samplingRate number
---@field delayTick number
local SoundPlaybackParams = {}
---@return SoundPlaybackParams
function SoundPlaybackParams.new() end

---@enum SoundType
SoundType = { INVALID = 255, ENTITY = 0, LOCATION = 1, LOCATION_RANDOM = 2, GENERAL_ANIMATION = 3, LOCATION_ANIMATION = 4, ENTITY_ANIMATION = 5, SPOT_ANIMATION = 6, SCRIPT = 7, SERVER_TRIGGERED = 8, MUSIC = 9, JINGLE = 10, ENTITY_MOVEMENT = 11, INTERFACE_ANIMATION = 12 }

---@enum AudioBus
AudioBus = { MASTER = 0, SFX = 1, MUSIC = 2, MUSIC_LOGIC = 3, AMBIENT = 4, VOICEOVER = 5, SFX_SUB = 6, MUSIC_SUB = 7, DIALOG_SUB = 8, PLAYER_ANIMATION_SUB = 9, NPC_ANIMATION_SUB = 10, LOCATION_ANIMATION_SUB = 11, GENERAL_ANIMATION_SUB = 12, LOCATIONS_SUB = 13, LOCATION_RANDOM_SUB = 14, LOCATION_GENERIC_SUB = 15 }

---@enum EmitterShape
EmitterShape = { SPHERE = 0, BOX = 1, SPHERE_NO_PANNING = 2, BOX_NO_PANNING = 3, NONE = 4 }

---@class audio
audio = {}
audio.SoundInstance = SoundInstance
audio.SoundPlaybackParams = SoundPlaybackParams
audio.SoundType = SoundType
audio.AudioBus = AudioBus
audio.EmitterShape = EmitterShape
---@overload fun(builtinResourceID: number, params?: SoundPlaybackParams): SoundInstance?
---@param resource PluginAudioResource
---@param params? SoundPlaybackParams
---@return SoundInstance?
function audio.Play(resource, params) end
---@param soundInstanceID number
function audio.Stop(soundInstanceID) end
---@overload fun(builtinResourceID: number)
---@param resource PluginAudioResource
function audio.StopSoundsUsingResource(resource) end

-- ===== id constants (values live in the huge rs3-ids d.ts; typed generically) =====
---@class idlib
---@field [string] table<string, integer>
id = {}

---@class varlib
---@field VarPlayer table<string, VarType>
---@field VarClient table<string, VarType>
var = {}

-- Quest Helper loads modules with loadfile(path) and uses the return value.
-- Type it as returning a module (any) so results are not treated as possibly-nil.
---@param path string
---@return any
function loadfile(path) end

