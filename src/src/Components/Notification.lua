local Effects = require(script.Parent.Parent.Effects)
local Theme = require(script.Parent.Parent.Theme)
local TweenService = game:GetService("TweenService")

local Notification = {}
function Notification.Show(screenGui, config)
    config = config or {}
    local frame = Instance.new("Frame")
    frame.Name = "EmeraldNotification"
    frame.AnchorPoint = Vector2.new(1, 0)
    frame.Position = UDim2.new(1, 320, 0, 18)
    frame.Size = UDim2.fromOffset(280, 76)
    frame.BackgroundColor3 = Theme.Background
    frame.BorderSizePixel = 0
    frame.ZIndex = 30
    frame.Parent = screenGui
    Effects.Round(frame, 12)
    Effects.Stroke(frame, Theme.Stroke, 1.5, 0.1)

    local title = Instance.new("TextLabel")
    title.BackgroundTransparency = 1
    title.Position = UDim2.fromOffset(12, 7)
    title.Size = UDim2.new(1, -24, 0, 25)
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Text = config.Title or "Notification"
    title.TextColor3 = Theme.Mint
    title.FontFace = Theme.FontFace
    title.TextScaled = true
    title.ZIndex = 31
    title.Parent = frame

    local body = Instance.new("TextLabel")
    body.BackgroundTransparency = 1
    body.Position = UDim2.fromOffset(12, 34)
    body.Size = UDim2.new(1, -24, 0, 30)
    body.TextXAlignment = Enum.TextXAlignment.Left
    body.Text = config.Text or ""
    body.TextColor3 = Theme.Text
    body.TextScaled = true
    body.ZIndex = 31
    body.Parent = frame

    TweenService:Create(frame, TweenInfo.new(0.3), {
        Position = UDim2.new(1, -16, 0, 18)
    }):Play()
    task.delay(config.Duration or 3, function()
        if frame.Parent then
            local tween = TweenService:Create(frame, TweenInfo.new(0.25), {
                Position = UDim2.new(1, 320, 0, 18),
                BackgroundTransparency = 1,
            })
            tween:Play()
            tween.Completed:Wait()
            frame:Destroy()
        end
    end)
    return frame
end
return Notification
