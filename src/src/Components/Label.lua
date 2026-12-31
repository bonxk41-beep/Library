local Effects = require(script.Parent.Parent.Effects)
local Theme = require(script.Parent.Parent.Theme)

local Label = {}
function Label.Create(parent, config)
    config = config or {}
    local label = Instance.new("TextLabel")
    label.Name = config.Name or "Label"
    label.Size = config.Size or UDim2.new(1, 0, 0, 30)
    label.BackgroundTransparency = 1
    label.Text = config.Text or config.Name or "Label"
    label.TextColor3 = Theme.Text
    label.FontFace = Theme.FontFace
    label.TextScaled = true
    label.Parent = parent
    if config.Styled then Effects.StyleText(label, label.Text, 1.2) end
    return label
end
return Label
