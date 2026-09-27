---@meta

---@alias EntryType
---| "quest"
---| "achievement" -- for example, TBD
---| "misc"

---@alias ImplementationType
---| "table" A table representation which will get parsed by the spec and converted into a usable class
---| "data" Raw data that needs to be parsed and converted into a usable class
---| "class" A direct implmenetation, meaning no parsing or conversion needs to take place

---Entry is a high-level, abstract class which is implemented by the
---different types of helpers, which are in turn instantiated by the manager
---@class Entry
---@field name string The display name of the Entry
---@field path string? The path to the implementation in this project
---@field data string? Direct data of the implementation, used when e.g. sharing implementations over the internet
---@field implementation ImplementationType
---@field complete boolean? Whether the helper is finished; incomplete ones are not offered
---@field _helper Helper? The instantiated helper

---@class Quest: Entry
---@field configName string? The name to get the QuestType (config.Quest.<configName>)

---@class Achievement: Entry
---@field configName string?
