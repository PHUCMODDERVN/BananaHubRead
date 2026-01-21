-- BananaHub Read - UI Demo (Safe)
-- Theme: Dark + Banana Yellow
-- By PHUCMODDERVN

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- Clean old
if game.CoreGui:FindFirstChild("BananaHubRead") then
    game.CoreGui.BananaHubRead:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "BananaHubRead"
gui.Parent = game.CoreGui

-- Toggle button
local toggle = Instance.new("TextButton", gui)
toggle.Size = UDim2.new(0, 40, 0, 40)
toggle.Position = UDim2.new(0.05, 0, 0.2, 0)
toggle.Text = "🍌"
toggle.TextSize = 20
toggle.BackgroundColor3 = Color3.fromRGB(255, 221, 0)
toggle.TextColor3 = Color3.fromRGB(0,0,0)
toggle.Draggable = true
toggle.Active = true
Instance.new("UICorner", toggle).CornerRadius = UDim.new(1,0)

-- Main window
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 520, 0, 320)
main.Position = UDim2.new(0.5, -260, 0.5, -160)
main.BackgroundColor3 = Color3.fromRGB(18,18,18)
main.Visible = true
main.Active = true
main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

-- Header
local header = Instance.new("TextLabel", main)
header.Size = UDim2.new(1,0,0,40)
header.BackgroundTransparency = 1
header.Text = "🍌 BananaHub Read"
header.Font = Enum.Font.GothamBold
header.TextSize = 18
header.TextColor3 = Color3.fromRGB(255,221,0)

-- Sidebar
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0,120,1,-40)
sidebar.Position = UDim2.new(0,0,0,40)
sidebar.BackgroundColor3 = Color3.fromRGB(25,25,25)

-- Content
local content = Instance.new("Frame", main)
content.Size = UDim2.new(1,-120,1,-40)
content.Position = UDim2.new(0,120,0,40)
content.BackgroundTransparency = 1

-- Notify
local function notify(text)
    local n = Instance.new("TextLabel", gui)
    n.Size = UDim2.new(0,300,0,60)
    n.Position = UDim2.new(0.5,-150,0.5,-30)
    n.BackgroundColor3 = Color3.fromRGB(30,30,30)
    n.TextColor3 = Color3.fromRGB(255,221,0)
    n.Font = Enum.Font.GothamBold
    n.TextSize = 14
    n.Text = text
    Instance.new("UICorner", n).CornerRadius = UDim.new(0,10)
    n.Parent = gui

    TweenService:Create(n, TweenInfo.new(0.3), {BackgroundTransparency = 0}):Play()
    task.delay(1.5, function()
        TweenService:Create(n, TweenInfo.new(0.3), {TextTransparency = 1, BackgroundTransparency = 1}):Play()
        task.wait(0.3)
        n:Destroy()
    end)
end

-- Tabs
local tabs = {"Farm","PvP","Player","Misc","Settings"}
local pages = {}

for i,name in ipairs(tabs) do
    local b = Instance.new("TextButton", sidebar)
    b.Size = UDim2.new(1,-10,0,35)
    b.Position = UDim2.new(0,5,0,(i-1)*40 + 5)
    b.Text = name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.TextColor3 = Color3.fromRGB(0,0,0)
    b.BackgroundColor3 = Color3.fromRGB(255,221,0)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,8)

    local page = Instance.new("Frame", content)
    page.Size = UDim2.new(1,0,1,0)
    page.Visible = false
    pages[name] = page

    local label = Instance.new("TextLabel", page)
    label.Size = UDim2.new(1,0,1,0)
    label.BackgroundTransparency = 1
    label.Text = name.." Tab (Read Mode)"
    label.Font = Enum.Font.GothamBold
    label.TextSize = 16
    label.TextColor3 = Color3.fromRGB(255,221,0)

    b.MouseButton1Click:Connect(function()
        for _,p in pairs(pages) do p.Visible = false end
        page.Visible = true
        notify("Opened "..name.." (Read Mode)")
    end)
end

pages["Farm"].Visible = true

-- Toggle logic
toggle.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

notify("BananaHub Read Loaded!")
