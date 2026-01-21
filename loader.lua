-- BananaHub Read v2 (Bear-style UI, Safe Demo)
-- Theme: Dark + Banana Yellow
-- By PHUCMODDERVN

local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

pcall(function()
    if game.CoreGui:FindFirstChild("BananaHubRead") then
        game.CoreGui.BananaHubRead:Destroy()
    end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "BananaHubRead"
gui.Parent = game.CoreGui

-- Toggle Button
local toggle = Instance.new("TextButton", gui)
toggle.Size = UDim2.new(0, 45, 0, 45)
toggle.Position = UDim2.new(0.03, 0, 0.25, 0)
toggle.Text = "🍌"
toggle.TextSize = 22
toggle.BackgroundColor3 = Color3.fromRGB(255, 221, 0)
toggle.TextColor3 = Color3.fromRGB(0,0,0)
toggle.Active = true
toggle.Draggable = true
Instance.new("UICorner", toggle).CornerRadius = UDim.new(1,0)

-- Main
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 560, 0, 340)
main.Position = UDim2.new(0.5, -280, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(16,16,16)
main.Active = true
main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,16)

-- Header
local header = Instance.new("Frame", main)
header.Size = UDim2.new(1,0,0,45)
header.BackgroundColor3 = Color3.fromRGB(20,20,20)
Instance.new("UICorner", header).CornerRadius = UDim.new(0,16)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "🍌 BananaHub Read"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(255,221,0)

-- Sidebar
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0,130,1,-45)
sidebar.Position = UDim2.new(0,0,0,45)
sidebar.BackgroundColor3 = Color3.fromRGB(22,22,22)

-- Content
local content = Instance.new("Frame", main)
content.Size = UDim2.new(1,-130,1,-45)
content.Position = UDim2.new(0,130,0,45)
content.BackgroundTransparency = 1

-- Notification
local function notify(txt)
    local n = Instance.new("TextLabel", gui)
    n.Size = UDim2.new(0,320,0,60)
    n.Position = UDim2.new(0.5,-160,0.8,0)
    n.BackgroundColor3 = Color3.fromRGB(25,25,25)
    n.TextColor3 = Color3.fromRGB(255,221,0)
    n.Font = Enum.Font.GothamBold
    n.TextSize = 14
    n.Text = txt
    Instance.new("UICorner", n).CornerRadius = UDim.new(0,12)
    n.Parent = gui

    TweenService:Create(n, TweenInfo.new(0.3), {Position = UDim2.new(0.5,-160,0.7,0)}):Play()
    task.delay(1.5, function()
        TweenService:Create(n, TweenInfo.new(0.3), {TextTransparency = 1, BackgroundTransparency = 1}):Play()
        task.wait(0.3)
        n:Destroy()
    end)
end

-- Tabs
local tabs = {"Farm","Player","Teleport","Misc","Settings"}
local pages = {}

for i, name in ipairs(tabs) do
    local btn = Instance.new("TextButton", sidebar)
    btn.Size = UDim2.new(1,-12,0,38)
    btn.Position = UDim2.new(0,6,0,(i-1)*45 + 8)
    btn.Text = name
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.BackgroundColor3 = Color3.fromRGB(255,221,0)
    btn.TextColor3 = Color3.fromRGB(0,0,0)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)

    local page = Instance.new("Frame", content)
    page.Size = UDim2.new(1,0,1,0)
    page.Visible = false
    pages[name] = page

    local label = Instance.new("TextLabel", page)
    label.Size = UDim2.new(1,0,1,0)
    label.BackgroundTransparency = 1
    label.Text = name.." - Read Mode"
    label.Font = Enum.Font.GothamBold
    label.TextSize = 18
    label.TextColor3 = Color3.fromRGB(255,221,0)

    btn.MouseButton1Click:Connect(function()
        for _,p in pairs(pages) do p.Visible = false end
        page.Visible = true
        notify("Opened "..name.." (Read)")
    end)
end

pages["Farm"].Visible = true

toggle.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

notify("BananaHub Read v2 Loaded!")
