-- Small UI helpers shared by the panels.
local M = {}

M.LINE_H = 16
M.FALLBACK_W = 200

function M.wrap(text, maxChars)
    text = text or ""
    maxChars = (maxChars and maxChars > 4) and maxChars or 30
    if #text <= maxChars then return { text } end
    local out, line = {}, ""
    for word in text:gmatch("%S+") do
        if line == "" then
            line = word
        elseif #line + 1 + #word <= maxChars then
            line = line .. " " .. word
        else
            out[#out + 1] = line
            line = word
        end
    end
    if line ~= "" then out[#out + 1] = line end
    if #out == 0 then out[1] = "" end
    return out
end

function M.maxChars(width)
    local w = (width and width > 20) and width or M.FALLBACK_W
    return math.max(16, math.floor(w / 7))
end

return M
