local TweenService = game:GetService("TweenService")
local Theme = require(script.Parent.Theme)

local Effects = {}

function Effects.Round(gui, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 10)
    corner.Parent = gui
    return corner
end

function Effects.Stroke(gui, color, thickness, transparency)
    local stroke = Instance.new("UIStroke")
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Color = color or Theme.Stroke
    stroke.Thickness = thickness or 1.5
    stroke.Transparency = transparency or 0
    stroke.Parent = gui
    return stroke
end

function Effects.StyleText(label, text, strokeSize)
    label.RichText = false
    label.FontFace = Theme.FontFace
    label.Text = text or ""
    label.TextColor3 = Theme.Text
    label.TextStrokeTransparency = 1
    label.TextScaled = true

    local gradient = Instance.new("UIGradient")
    gradient.Rotation = 90
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 253, 240)),
        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(224, 255, 240)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(132, 238, 194)),
    })
    gradient.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    stroke.Thickness = strokeSize or 1.8
    stroke.Color = Color3.fromRGB(2, 46, 32)
    stroke.Transparency = 0.25
    stroke.Parent = label

    local shadow = Instance.new("TextLabel")
    shadow.Name = "BayanganTeks"
    shadow.AnchorPoint = label.AnchorPoint
    shadow.Size = label.Size
    shadow.Position = label.Position + UDim2.fromOffset(2, 3)
    shadow.BackgroundTransparency = 1
    shadow.FontFace = Theme.FontFace
    shadow.Text = text or ""
    shadow.TextColor3 = Theme.TextDark
    shadow.TextTransparency = 0.48
    shadow.TextScaled = true
    shadow.Active = false
    shadow.ZIndex = math.max(1, label.ZIndex - 1)
    shadow.Parent = label.Parent
    return label
end

function Effects.Shine(target, width, delaySeconds)
    local shine = Instance.new("Frame")
    shine.Name = "KilapHijau"
    shine.AnchorPoint = Vector2.new(0.5, 0.5)
    shine.Position = UDim2.new(-0.35, 0, 0.5, 0)
    shine.Size = UDim2.new(width or 0.3, 0, 2.2, 0)
    shine.Rotation = 25
    shine.BackgroundColor3 = Color3.fromRGB(115, 255, 195)
    shine.BackgroundTransparency = 0.35
    shine.BorderSizePixel = 0
    shine.Active = false
    shine.ZIndex = target.ZIndex + 2
    shine.Parent = target

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 220, 148)),
        ColorSequenceKeypoint.new(0.5, Theme.Mint),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 220, 148)),
    })
    gradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.15),
        NumberSequenceKeypoint.new(1, 1),
    })
    gradient.Parent = shine

    task.spawn(function()
        local info = TweenInfo.new(0.95, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        while target.Parent and shine.Parent do
            shine.Position = UDim2.new(-0.35, 0, 0.5, 0)
            local tween = TweenService:Create(shine, info, {
                Position = UDim2.new(1.35, 0, 0.5, 0),
            })
            tween:Play()
            task.wait(delaySeconds or 3)
        end
    end)
    return shine
end

function Effects.StyleButton(button, text, radius)
    button.ClipsDescendants = true
    button.BorderSizePixel = 0
    button.BackgroundColor3 = Color3.new(1, 1, 1)
    button.Text = ""
    Effects.Round(button, radius or 10)

    local gradient = Instance.new("UIGradient")
    gradient.Rotation = 35
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.EmeraldLight),
        ColorSequenceKeypoint.new(0.45, Theme.Emerald),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 88, 63)),
    })
    gradient.Parent = button
    Effects.Stroke(button, Color3.fromRGB(190, 255, 224), 2, 0)

    local label = Instance.new("TextLabel")
    label.Name = "LabelScript"
    label.AnchorPoint = Vector2.new(0.5, 0.5)
    label.Position = UDim2.fromScale(0.5, 0.5)
    label.Size = UDim2.fromScale(0.84, 0.72)
    label.BackgroundTransparency = 1
    label.Active = false
    label.ZIndex = button.ZIndex + 4
    label.Parent = button
    Effects.StyleText(label, text, 1.5)
    Effects.Shine(button, 0.3, 3)
    return label
end

return Effects
