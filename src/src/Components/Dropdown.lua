local Effects = require(script.Parent.Parent.Effects)
local Theme = require(script.Parent.Parent.Theme)

local Dropdown = {}
function Dropdown.Create(parent, config)
    config = config or {}
    local options = config.Options or {}
    local selected = config.Default or options[1]
    local button = Instance.new("TextButton")
    button.Name = config.Name or "Dropdown"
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
    label.Size = UDim2.fromScale(0.92, 1)
    label.TextColor3 = Theme.Text
    label.FontFace = Theme.FontFace
    label.TextScaled = true
    label.Text = (config.Name or "Select") .. ": " .. tostring(selected or "None") .. "  ▾"
    label.Parent = button

    local index = 0
    button.Activated:Connect(function()
        if #options == 0 then return end
        index = index % #options + 1
        selected = options[index]
        label.Text = (config.Name or "Select") .. ": " .. tostring(selected) .. "  ▾"
        if config.Callback then config.Callback(selected) end
    end)
    return button, function() return selected end
end
return Dropdown
