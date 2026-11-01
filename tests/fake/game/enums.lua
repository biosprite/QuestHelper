local core = require("tests/fake/game/core")
local types = require("tests/fake/game/types")

return {
  ---@param game FakeGame
  install = function(game)
    local owners = core.enumNames()
    game.expose("SkillType", core.enum("SkillType", owners.SkillType or types.SKILLS))
    game.expose("ValueType", core.strict("ValueType", function(k) return types.VALUE_TYPES[k] end))
    game.expose("HeightOffsetType", core.enum("HeightOffsetType", types.HEIGHT_OFFSET_TYPE))
  end,
}
