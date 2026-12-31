local Effects = require(script.Parent.Parent.Effects)
local Theme = require(script.Parent.Parent.Theme)

local Toggle = {}
function Toggle.Create(parent, config)
    config = config or {}
    local state = config.Default == true
    local button = Instance.new("TextButton")
    button.Name = config.Name or "Toggle"
    button.Size = config.Size or UDim2.new(1, 0, 0, 42)
    button.BackgroundColor3 = Theme.BackgroundMid
    button.BorderSizePixel = 0
    button.Text = ""
    button.Parent = parent
    Effects.Round(button, 9)
    Effects.Stroke(button, Theme.Stroke, 1, 0.45)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromScale(0.04, 0)
    label.Size = UDim2.fromScale(0.68, 1)
    label.Text = config.Name or "Toggle"
    label.TextColor3 = Theme.Text
    label.FontFace = Theme.FontFace
    label.TextScaled = true
    label.Parent = button

    local indicator = Instance.new("Frame")
    indicator.AnchorPoint = Vector2.new(1, 0.5)
    indicator.Position = UDim2.fromScale(0.96, 0.5)
    indicator.Size = UDim2.fromOffset(34, 20)
    indicator.BackgroundColor3 = state and Theme.EmeraldLight or Color3.fromRGB(65, 85, 77)
    indicator.BorderSizePixel = 0
    indicator.Parent = button
    Effects.Round(indicator, 10)

    local function update()
        indicator.BackgroundColor3 = state and Theme.EmeraldLight or Color3.fromRGB(65, 85, 77)
    end
    button.Activated:Connect(function()
        state = not state
        update()
        if config.Callback then config.Callback(state) end
    end)
    return button, function() return state end
end
return Toggle
