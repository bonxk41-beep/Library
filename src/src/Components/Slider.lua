local Effects = require(script.Parent.Parent.Effects)
local Theme = require(script.Parent.Parent.Theme)
local UserInputService = game:GetService("UserInputService")

local Slider = {}
function Slider.Create(parent, config)
    config = config or {}
    local min = config.Min or 0
    local max = config.Max or 100
    assert(max > min, "Slider Max must be greater than Min")
    local value = math.clamp(config.Default or min, min, max)

    local frame = Instance.new("Frame")
    frame.Name = config.Name or "Slider"
    frame.Size = config.Size or UDim2.new(1, 0, 0, 58)
    frame.BackgroundColor3 = Theme.BackgroundMid
    frame.BorderSizePixel = 0
    frame.Parent = parent
    Effects.Round(frame, 9)

    local title = Instance.new("TextLabel")
    title.BackgroundTransparency = 1
    title.Position = UDim2.fromOffset(10, 2)
    title.Size = UDim2.new(0.75, 0, 0, 24)
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Text = (config.Name or "Slider") .. ": " .. tostring(value)
    title.TextColor3 = Theme.Text
    title.FontFace = Theme.FontFace
    title.TextScaled = true
    title.Parent = frame

    local bar = Instance.new("Frame")
    bar.Position = UDim2.new(0, 10, 0, 34)
    bar.Size = UDim2.new(1, -20, 0, 12)
    bar.BackgroundColor3 = Color3.fromRGB(35, 75, 60)
    bar.BorderSizePixel = 0
    bar.Parent = frame
    Effects.Round(bar, 8)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Theme.EmeraldLight
    fill.BorderSizePixel = 0
    fill.Parent = bar
    Effects.Round(fill, 8)

    local dragging = false
    local function setFromX(x)
        local alpha = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        value = min + (max - min) * alpha
        if config.Integer ~= false then value = math.floor(value + 0.5) end
        fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
        title.Text = (config.Name or "Slider") .. ": " .. tostring(value)
        if config.Callback then config.Callback(value) end
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return frame, function() return value end
end
return Slider
