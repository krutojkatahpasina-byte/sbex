--[[
    MM2 Dupe — Delta Android | July 2026
    Executor: Delta Mobile (Android)
    Method: Lag Switch + Instant Disconnect
    GUI: Screen button. Red = OFF, Green = ON.
    Zero config. Paste and tap.
--]]

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local LP = Players.LocalPlayer
local pg = LP:WaitForChild("PlayerGui")

-- GUI Button
local sg = Instance.new("ScreenGui")
sg.Name = "Dupe4080"
sg.ResetOnSpawn = false
sg.Parent = pg

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 160, 0, 70)
btn.Position = UDim2.new(0.5, -80, 0.8, 0)
btn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
btn.Text = "DUPE: OFF"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.TextSize = 22
btn.Font = Enum.Font.GothamBold
btn.Parent = sg

local armed = false
local inTrade = false

-- Toggle
btn.MouseButton1Click:Connect(function()
    armed = not armed
    inTrade = false
    if armed then
        btn.Text = "DUPE: ON"
        btn.BackgroundColor3 = Color3.fromRGB(40, 220, 40)
        pcall(function()
            settings().Network.IncomingReplicationLag = 0.5
        end)
        print("[4080] ARMED")
    else
        btn.Text = "DUPE: OFF"
        btn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
        pcall(function()
            settings().Network.IncomingReplicationLag = 0
        end)
        print("[4080] DISARMED")
    end
end)

-- Trade detection
pg.ChildAdded:Connect(function(c)
    if c.Name:lower():find("trade") then
        inTrade = true
        print("[4080] Trade opened")
    end
end)

pg.ChildRemoved:Connect(function(c)
    if c.Name:lower():find("trade") then
        if armed and inTrade then
            print("[4080] PULLING WIRE")
            pcall(function()
                settings().Network.IncomingReplicationLag = 0
            end)
            task.wait(0.05)
            pcall(function() game:Shutdown() end)
            pcall(function() TeleportService:Teleport(0, LP) end)
        end
        inTrade = false
    end
end)

print("[4080] LOADED. Tap button to ARM before trading.")
