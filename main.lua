-- Quest Helper — multi-file plugin entry point.
loadfile = function(path)
    local m = require(path)
    if m == nil then
        error("module not found, or it returned a non-table: " .. tostring(path))
    end
    return m
end

require("src/bootstrap")
