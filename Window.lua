local Theme = require(script.Parent.Theme)
local Effects = require(script.Parent.Effects)
local Button = require(script.Parent.Components.Button)
local Toggle = require(script.Parent.Components.Toggle)
local Slider = require(script.Parent.Components.Slider)
local Dropdown = require(script.Parent.Components.Dropdown)
local Label = require(script.Parent.Components.Label)
local Notification = require(script.Parent.Components.Notification)

local Window = {}
Window.__index = Window

function Window.new(config)
    config = config or {}
    local player = game:GetService("Players").LocalPlayer
    assert(player, "Emerald UI must be created from a LocalScript")
    local gui = Instance.new("ScreenGui")
    gui.Name = config.GuiName or "EmeraldUI"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = player:WaitForChild("PlayerGui")

    local openButton = Instance.new("TextButton")
    openButton.Name = "TombolMenu"
    openButton.Size = UDim2.new(0, 132, 0, 42)
    openButton.Position = UDim2.new(0.03, 0, 0.45, 0)
    openButton.ZIndex = 5
    openButton.Parent = gui
    Effects.StyleButton(openButton, config.OpenText or "Buka Menu", 10)

    local shadow = Instance.new("Frame")
    shadow.Name = "BayanganPanel"
    shadow.AnchorPoint = Vector2.new(0.5, 0.5)
    shadow.Position = UDim2.fromScale(0.5, 0.5) + UDim2.fromOffset(6, 8)
    shadow.Size = config.Size or UDim2.fromScale(0.72, 0.58)
    shadow.BackgroundColor3 = Color3.fromRGB(2, 18, 12)
    shadow.BackgroundTransparency = 0.5
    shadow.BorderSizePixel = 0
    shadow.Visible = false
    shadow.ZIndex = 1
    shadow.Parent = gui
    Effects.Round(shadow, 14)

    local panel = Instance.new("Frame")
    panel.Name = "PanelMenu"
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.Size = config.Size or UDim2.fromScale(0.72, 0.58)
    panel.BackgroundColor3 = Color3.new(1, 1, 1)
    panel.BorderSizePixel = 0
    panel.ClipsDescendants = true
    panel.Visible = false
    panel.ZIndex = 2
    panel.Parent = gui
    Effects.Round(panel, 14)

    local panelGradient = Instance.new("UIGradient")
    panelGradient.Rotation = 35
    panelGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.BackgroundTop),
        ColorSequenceKeypoint.new(0.5, Theme.BackgroundMid),
        ColorSequenceKeypoint.new(1, Theme.Background),
    })
    panelGradient.Parent = panel
    Effects.Stroke(panel, Theme.Stroke, 2.5, 0)

    local rim = Instance.new("Frame")
    rim.Name = "BingkaiDalam"
    rim.AnchorPoint = Vector2.new(0.5, 0.5)
    rim.Position = UDim2.fromScale(0.5, 0.5)
    rim.Size = UDim2.new(1, -10, 1, -10)
    rim.BackgroundTransparency = 1
    rim.ZIndex = 3
    rim.Parent = panel
    Effects.Round(rim, 10)
    Effects.Stroke(rim, Color3.fromRGB(205, 255, 234), 1, 0.55)
    Effects.Shine(panel, 0.24, 3.8)

    local title = Instance.new("TextLabel")
    title.Name = "JudulMenu"
    title.AnchorPoint = Vector2.new(0.5, 0)
    title.Position = UDim2.new(0.5, 0, 0.04, 0)
    title.Size = UDim2.new(0.78, 0, 0, 34)
    title.BackgroundTransparency = 1
    title.ZIndex = 6
    title.Parent = panel
    Effects.StyleText(title, config.Title or "Menu Utama", 2)

    local close = Instance.new("TextButton")
    close.Name = "TombolTutup"
    close.AnchorPoint = Vector2.new(1, 0)
    close.Position = UDim2.new(1, -12, 0, 10)
    close.Size = UDim2.fromOffset(36, 32)
    close.ZIndex = 8
    close.Parent = panel
    Effects.StyleButton(close, "X", 8)

    local content = Instance.new("ScrollingFrame")
    content.Name = "Content"
    content.Position = UDim2.new(0, 12, 0, 54)
    content.Size = UDim2.new(1, -24, 1, -68)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 4
    content.CanvasSize = UDim2.new()
    content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    content.ZIndex = 5
    content.Parent = panel

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = content

    local padding = Instance.new("UIPadding")
    padding.PaddingBottom = UDim.new(0, 8)
    padding.Parent = content

    local drag = Instance.new("UIDragDetector")
    drag.BoundingUI = gui
    drag.Parent = panel
    panel:GetPropertyChangedSignal("Position"):Connect(function()
        shadow.Position = panel.Position + UDim2.fromOffset(6, 8)
    end)

    local self = setmetatable({
        Gui = gui,
        Panel = panel,
        Content = content,
        _tabs = {},
    }, Window)

    local function setVisible(value)
        panel.Visible = value
        shadow.Visible = value
    end
    openButton.Activated:Connect(function() setVisible(not panel.Visible) end)
    close.Activated:Connect(function() setVisible(false) end)
    self.SetVisible = setVisible
    self.Notify = function(_, notificationConfig)
        return Notification.Show(gui, notificationConfig)
    end
    return self
end

function Window:CreateTab(name)
    local page = Instance.new("Frame")
    page.Name = name or ("Tab" .. tostring(#self._tabs + 1))
    page.Size = UDim2.new(1, 0, 0, 0)
    page.AutomaticSize = Enum.AutomaticSize.Y
    page.BackgroundTransparency = 1
    page.Parent = self.Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    local tab = {}
    tab.CreateButton = function(_, config) return Button.Create(page, config) end
    tab.CreateToggle = function(_, config) return Toggle.Create(page, config) end
    tab.CreateSlider = function(_, config) return Slider.Create(page, config) end
    tab.CreateDropdown = function(_, config) return Dropdown.Create(page, config) end
    tab.CreateLabel = function(_, config) return Label.Create(page, config) end
    table.insert(self._tabs, tab)
    return tab
end

function Window:Destroy()
    if self.Gui then self.Gui:Destroy() end
end

return Window
