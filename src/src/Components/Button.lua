local Effects = require(script.Parent.Parent.Effects)

local Button = {}
function Button.Create(parent, config)
    config = config or {}
    local button = Instance.new("TextButton")
    button.Name = config.Name or "Button"
    button.Size = config.Size or UDim2.new(1, 0, 0, 42)
    button.BackgroundTransparency = 0
    button.ZIndex = config.ZIndex or 5
    button.Parent = parent
    Effects.StyleButton(button, config.Name or "Button", config.Radius or 10)
    button.Activated:Connect(function()
        if config.Callback then config.Callback() end
    end)
    return button
end
return Button
