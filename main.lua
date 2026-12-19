-- PTK PANEL V1
-- Created by PTK

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "PTK_PANEL"
gui.ResetOnSpawn = false

local ok = pcall(function()
    gui.Parent = game:GetService("CoreGui")
end)

if not ok then
    gui.Parent = player:WaitForChild("PlayerGui")
end

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0,320,0,190)
panel.Position = UDim2.new(0.5,-160,0.5,-95)
panel.BackgroundColor3 = Color3.fromRGB(25,23,15)
panel.Parent = gui

Instance.new("UICorner",panel).CornerRadius =
    UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,55)
title.BackgroundTransparency = 1
title.Text = "PTK PANEL"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 25
title.Parent = panel

local function button(name,y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,280,0,45)
    b.Position = UDim2.new(0.5,-140,0,y)
    b.BackgroundColor3 = Color3.fromRGB(0,65,180)
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 17
    b.Text = name.." : OFF"
    b.Parent = panel

    Instance.new("UICorner",b).CornerRadius =
        UDim.new(0,8)

    return b
end

local freeze = button("Freeze Demo",65)
local accept = button("Accept Demo",120)

local function toggle(b,name)
    local state = false
    b.MouseButton1Click:Connect(function()
        state = not state
        b.Text = name.." : "..(state and "ON" or "OFF")
    end)
end

toggle(freeze,"Freeze Demo")
toggle(accept,"Accept Demo")

print("PTK PANEL LOADED")
