# Emerald UI Library

Roblox Luau UI library based on the original `UI GUI` script in the `bonxk41-beep/Library` repository.

## Included
- Emerald gradient buttons and panel
- Kalam bold italic text, mint gradient, dark stroke and text shadow
- Animated green shine
- Draggable window
- Window show/hide and close controls
- Reusable Button, Toggle, Slider, Dropdown, Label and Notification components
- Example LocalScript

## Important Roblox setup

This project is source code, not a Roblox model file. Roblox does not load a GitHub folder as ModuleScripts automatically.

1. In Roblox Studio, create a `Folder` named `EmeraldUI` inside `ReplicatedStorage`.
2. Create ModuleScripts using the folder/file layout under `src`:
   - `Library` (ModuleScript)
   - `Theme` (ModuleScript)
   - `Effects` (ModuleScript)
   - `Components` (Folder) containing `Button`, `Toggle`, `Slider`, `Dropdown`, `Label`, `Notification` ModuleScripts.
3. Paste each matching `.lua` file into its ModuleScript. For `Library.lua`, use the contents of `src/Library.lua`.
4. Put `Examples/Main.client.lua` into a `LocalScript` under `StarterPlayer > StarterPlayerScripts`.
5. Test in Roblox Studio. The LocalScript requires `ReplicatedStorage.EmeraldUI.Library`.

> Android note: You can manage/upload these files to GitHub from your phone browser, but Roblox Studio's full editing and testing workflow requires a supported desktop environment.

## Example API

```lua
local Library = require(game:GetService("ReplicatedStorage").EmeraldUI.Library)

local Window = Library:CreateWindow({
    Title = "Emerald UI",
    Size = UDim2.fromScale(0.72, 0.58),
})

local Main = Window:CreateTab("Main")
Main:CreateButton({Name = "Click me", Callback = function()
    print("Clicked")
end})
Main:CreateToggle({Name = "Enabled", Default = false, Callback = print})
Main:CreateSlider({Name = "Volume", Min = 0, Max = 100, Default = 50, Callback = print})
Main:CreateDropdown({Name = "Mode", Options = {"Easy", "Normal", "Hard"}, Default = "Normal", Callback = print})
Main:CreateLabel({Text = "Emerald theme"})
Window:Notify({Title = "Ready", Text = "Library loaded"})
```

## Source relationship
The original source's `hiasTeksScript`, `tambahKilapHijau`, `hiasTombol`, emerald palette, panel glow/rim/shadow, draggable panel, and open/close behavior are retained or refactored into reusable modules.
