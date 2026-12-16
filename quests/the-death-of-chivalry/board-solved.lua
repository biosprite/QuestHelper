local Requirement = require("src/requirements/requirement")

---Met once every pair of tiles is matched
---@class BoardSolved: Requirement
---@field private _board TilePuzzleStep
local BoardSolved = setmetatable({}, Requirement)
BoardSolved.__index = BoardSolved

---@param board TilePuzzleStep
---@return BoardSolved
function BoardSolved:new(board)
  local r = Requirement.new(self, "Every pair of tiles matched")
  r._board = board
  return r
end

---@return boolean
function BoardSolved:_check() return self._board:nextPair() == nil end

return BoardSolved
