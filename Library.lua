local Window = require(script.Parent.Window)

local Library = {}
Library.Version = "1.0.0"

function Library:CreateWindow(config)
    return Window.new(config)
end

return Library
