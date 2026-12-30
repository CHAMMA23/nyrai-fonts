local config = require 'config.client'

local fontIds = {}

local function registerAllFonts()
    for i = 1, #config do
        local font = config[i]

        RegisterFontFile(font.fileName)
        local fontId = RegisterFontId(font.fileName)

        fontIds[font.fileName] = fontId

        TriggerEvent('fonts:fileRegistered', font.fileName, fontId)
    end
end

-- Register immediately so font IDs are available to other resources on load
registerAllFonts()

---@param fileName string
---@return number
exports('GetFontId', function(fileName)
    if not fontIds[fileName] then
        registerAllFonts()
    end
    return fontIds[fileName] or 0
end)
