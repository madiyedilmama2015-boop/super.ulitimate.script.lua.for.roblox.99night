print("MADI DIAMOND HUB ULTIMATE 2 Loaded")

local plr = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

repeat task.wait() until plr and plr.Character

-- Settings
local settings = {
    bringEnabled = false,
    bringRange = 5,
    resourceType = "Flower",
    autoEnabled = false,
    autoCampfire = false,
    autoFood = false,
    autoBolts = false,
    teleportEnabled = false,
    rgbTheme = false,
}

local resources = {
    Flower = "Flower",
    Gold = "GoldStack",
    Wood = "WoodLog",
    Stone = "Stone",
    Berry = "Berry",
    Mushroom = "Mushroom",
}

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = plr:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

-- ANIMATION
local splashFrame = Instance.new("Frame", gui)
splashFrame.Size = UDim2.new(0, 400, 0, 150)
splashFrame.Position = UDim2.new(0.5, -200, 0.5, -75)
splashFrame.BackgroundColor3 = Color3.fromRGB(25, 10, 15)
splashFrame.BackgroundTransparency = 1
splashFrame.BorderSizePixel = 0
Instance.new("UICorner", splashFrame).CornerRadius = UDim.new(0, 20)

local splashText = Instance.new("TextLabel", splashFrame)
splashText.Size = UDim2.new(1, 0, 1, 0)
splashText.BackgroundTransparency = 1
splashText.Text = "Madi Hub Ultimate Upgrade 2"
splashText.TextColor3 = Color3.fromRGB(255, 100, 150)
splashText.TextSize = 28
splashText.Font = Enum.Font.GothamBold
splashText.TextScaled = true

local subText = Instance.new("TextLabel", splashFrame)
subText.Size = UDim2.new(1, 0, 0, 30)
subText.Position = UDim2.new(0, 0, 1, -35)
subText.BackgroundTransparency = 1
subText.Text = "💎 VOIDWARE EDITION 💎"
subText.TextColor3 = Color3.fromRGB(255, 180, 100)
subText.TextSize = 14
subText.Font = Enum.Font.Gotham

splashFrame:TweenSize(UDim2.new(0, 450, 0, 180), "Out", "Sine", 0.6, true)
TweenService:Create(splashText, TweenInfo.new(0.5), {TextColor3 = Color3.fromRGB(255, 200, 200)}):Play()
TweenService:Create(splashFrame, TweenInfo.new(0.4), {BackgroundTransparency = 0.2}):Play()
task.wait(0.8)
TweenService:Create(splashFrame, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
TweenService:Create(splashText, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
TweenService:Create(subText, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
task.wait(0.3)
splashFrame:Destroy()

-- OPEN BUTTON ➕
local openBtn = Instance.new("TextButton", gui)
openBtn.Size = UDim2.new(0,50,0,50)
openBtn.Position = UDim2.new(0,20,0.5,-25)
openBtn.Text = "+"
openBtn.BackgroundColor3 = Color3.fromRGB(120,40,60)
openBtn.TextColor3 = Color3.new(1,1,1)
openBtn.Visible = false
openBtn.TextSize = 24
Instance.new("UICorner", openBtn)

-- MAIN
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,650,0,550)
main.Position = UDim2.new(0.5,-325,0.5,-275)
main.BackgroundColor3 = Color3.fromRGB(45,10,20)
main.BackgroundTransparency = 0.05
Instance.new("UICorner", main)

-- TOP
local top = Instance.new("Frame", main)
top.Size = UDim2.new(1,0,0,45)
top.BackgroundColor3 = Color3.fromRGB(60,10,25)
Instance.new("UICorner", top)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "💎 MADI DIAMOND HUB | ULTIMATE 2"
title.TextColor3 = Color3.fromRGB(255,180,200)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

-- HIDE BUTTON ➖
local hide = Instance.new("TextButton", top)
hide.Size = UDim2.new(0,40,0,30)
hide.Position = UDim2.new(1,-45,0.5,-15)
hide.Text = "-"
hide.BackgroundColor3 = Color3.fromRGB(120,40,60)
hide.TextColor3 = Color3.new(1,1,1)
hide.TextSize = 20
Instance.new("UICorner", hide)

-- DRAG
local dragging=false
local dragStart,startPos

top.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=true
        dragStart=input.Position
        startPos=main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging then
        local delta=input.Position-dragStart
        main.Position=UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset+delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=false
    end
end)

-- SIDEBAR
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0,170,1,-45)
sidebar.Position = UDim2.new(0,0,0,45)
sidebar.BackgroundColor3 = Color3.fromRGB(55,15,25)

local content = Instance.new("Frame", main)
content.Size = UDim2.new(1,-170,1,-45)
content.Position = UDim2.new(0,170,0,45)
content.BackgroundTransparency = 1

-- TABS
local function tab(name,y)
    local b = Instance.new("TextButton", sidebar)
    b.Size = UDim2.new(1,0,0,50)
    b.Position = UDim2.new(0,0,0,y)
    b.Text = name
    b.BackgroundColor3 = Color3.fromRGB(80,20,35)
    b.TextColor3 = Color3.fromRGB(255,200,210)
    b.Font = Enum.Font.Gotham
    Instance.new("UICorner", b)

    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(110,30,50)}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80,20,35)}):Play()
    end)
    return b
end

local tabs = {
    Main = tab("MAIN", 0),
    Bring = tab("BRING", 55),
    Auto = tab("AUTO", 110),
    Teleport = tab("TELEPORT", 165),
    Settings = tab("SETTINGS", 220)
}

-- PAGES
local pages = {}
for k,_ in pairs(tabs) do
    local p = Instance.new("ScrollingFrame", content)
    p.Size = UDim2.new(1,-20,1,-20)
    p.Position = UDim2.new(0,10,0,10)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.CanvasSize = UDim2.new(0,0,0,0)
    p.ScrollBarThickness = 4
    pages[k] = p
end
pages.Main.Visible = true

for name,btn in pairs(tabs) do
    btn.MouseButton1Click:Connect(function()
        for _,p in pairs(pages) do p.Visible=false end
        pages[name].Visible=true
    end)
end

-- BUTTON FUNCTION
local function button(parent,text,y, callback)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(0.8,0,0,45)
    b.Position = UDim2.new(0.1,0,0,y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(120,40,60)
    b.TextColor3 = Color3.fromRGB(255,220,230)
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    Instance.new("UICorner", b)
    if callback then
        b.MouseButton1Click:Connect(callback)
    end
    return b
end

local function slider(parent, label, minV, maxV, defaultV, y, callback)
    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(0.8,0,0,70)
    frame.Position = UDim2.new(0.1,0,0,y)
    frame.BackgroundTransparency = 1
    
    local lbl = Instance.new("TextLabel", frame)
    lbl.Size = UDim2.new(1,0,0,25)
    lbl.BackgroundTransparency = 1
    lbl.Text = label .. ": " .. defaultV
    lbl.TextColor3 = Color3.fromRGB(200,200,200)
    lbl.TextSize = 13
    
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(1,0,0,35)
    btn.Position = UDim2.new(0,0,0,28)
    btn.BackgroundColor3 = Color3.fromRGB(80,40,55)
    btn.Text = tostring(defaultV)
    btn.TextColor3 = Color3.new(1,1,1)
    
    local vals = {}
    for v = minV, maxV, (maxV-minV)/8 do vals[#vals+1] = math.floor(v) end
    local idx = 1
    for i,v in ipairs(vals) do if v >= defaultV then idx = i; break end end
    
    btn.MouseButton1Click:Connect(function()
        idx = idx % #vals + 1
        local val = vals[idx]
        btn.Text = tostring(val)
        lbl.Text = label .. ": " .. val
        callback(val)
    end)
    return frame
end

local function dropdown(parent, label, options, default, y, callback)
    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(0.8,0,0,70)
    frame.Position = UDim2.new(0.1,0,0,y)
    frame.BackgroundTransparency = 1
    
    local lbl = Instance.new("TextLabel", frame)
    lbl.Size = UDim2.new(1,0,0,25)
    lbl.BackgroundTransparency = 1
    lbl.Text = label .. ": " .. default
    lbl.TextColor3 = Color3.fromRGB(200,200,200)
    lbl.TextSize = 13
    
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(1,0,0,35)
    btn.Position = UDim2.new(0,0,0,28)
    btn.BackgroundColor3 = Color3.fromRGB(80,40,55)
    btn.Text = default
    btn.TextColor3 = Color3.new(1,1,1)
    
    local idx = 1
    for i, opt in ipairs(options) do if opt == default then idx = i; break end end
    
    btn.MouseButton1Click:Connect(function()
        idx = idx % #options + 1
        local val = options[idx]
        btn.Text = val
        lbl.Text = label .. ": " .. val
        callback(val)
    end)
    return frame
end

-- MAIN PAGE
local y = 10
button(pages.Main, "INFO: Click buttons to enable", y, function() end)
y = y + 55
local statusText = Instance.new("TextLabel", pages.Main)
statusText.Size = UDim2.new(0.8,0,0,30)
statusText.Position = UDim2.new(0.1,0,0,y)
statusText.BackgroundTransparency = 1
statusText.Text = "BRING: OFF | AUTO: OFF"
statusText.TextColor3 = Color3.fromRGB(255,200,100)
statusText.TextSize = 12

-- BRING PAGE
local yb = 10
local bringBtn = button(pages.Bring, "BRING STUFF: OFF", yb, function()
    settings.bringEnabled = not settings.bringEnabled
    bringBtn.Text = "BRING STUFF: " .. (settings.bringEnabled and "ON" or "OFF")
    bringBtn.BackgroundColor3 = settings.bringEnabled and Color3.fromRGB(80,50,70) or Color3.fromRGB(120,40,60)
    statusText.Text = "BRING: " .. (settings.bringEnabled and "ON" or "OFF") .. " | AUTO: " .. (settings.autoEnabled and "ON" or "OFF")
    print("Bring Stuff:", settings.bringEnabled and "ON" or "OFF")
end)
yb = yb + 55
dropdown(pages.Bring, "RESOURCE TYPE", {"Flower","Gold","Wood","Stone","Berry","Mushroom"}, settings.resourceType, yb, function(v)
    settings.resourceType = v
    print("Resource type changed to:", v)
end)
yb = yb + 80
slider(pages.Bring, "SPAWN DISTANCE", 1, 15, settings.bringRange, yb, function(v)
    settings.bringRange = v
    print("Spawn distance changed to:", v)
end)

-- AUTO PAGE (FULL FEATURES)
local ya = 10
local autoBtn = button(pages.Auto, "AUTO FARM: OFF", ya, function()
    settings.autoEnabled = not settings.autoEnabled
    autoBtn.Text = "AUTO FARM: " .. (settings.autoEnabled and "ON" or "OFF")
    autoBtn.BackgroundColor3 = settings.autoEnabled and Color3.fromRGB(80,50,70) or Color3.fromRGB(120,40,60)
    statusText.Text = "BRING: " .. (settings.bringEnabled and "ON" or "OFF") .. " | AUTO: " .. (settings.autoEnabled and "ON" or "OFF")
    print("Auto Farm:", settings.autoEnabled and "ON" or "OFF")
end)
ya = ya + 55

local campfireBtn = button(pages.Auto, "AUTO CAMPFIRE: OFF", ya, function()
    settings.autoCampfire = not settings.autoCampfire
    campfireBtn.Text = "AUTO CAMPFIRE: " .. (settings.autoCampfire and "ON" or "OFF")
    campfireBtn.BackgroundColor3 = settings.autoCampfire and Color3.fromRGB(80,50,70) or Color3.fromRGB(120,40,60)
    print("Auto Campfire:", settings.autoCampfire and "ON" or "OFF")
end)
ya = ya + 55

local foodBtn = button(pages.Auto, "AUTO FOOD: OFF", ya, function()
    settings.autoFood = not settings.autoFood
    foodBtn.Text = "AUTO FOOD: " .. (settings.autoFood and "ON" or "OFF")
    foodBtn.BackgroundColor3 = settings.autoFood and Color3.fromRGB(80,50,70) or Color3.fromRGB(120,40,60)
    print("Auto Food:", settings.autoFood and "ON" or "OFF")
end)
ya = ya + 55

local boltsBtn = button(pages.Auto, "AUTO BOLTS: OFF", ya, function()
    settings.autoBolts = not settings.autoBolts
    boltsBtn.Text = "AUTO BOLTS: " .. (settings.autoBolts and "ON" or "OFF")
    boltsBtn.BackgroundColor3 = settings.autoBolts and Color3.fromRGB(80,50,70) or Color3.fromRGB(120,40,60)
    print("Auto Bolts:", settings.autoBolts and "ON" or "OFF")
end)
ya = ya + 55

button(pages.Auto, "COLLECT FLOWERS", ya, function()
    print("Collecting flowers...")
    local char = plr.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and string.lower(v.Name):find("flower") then
                firetouchinterest(char.HumanoidRootPart, v, 0)
                firetouchinterest(char.HumanoidRootPart, v, 1)
            end
        end
    end
end)
ya = ya + 55

button(pages.Auto, "COLLECT GOLD", ya, function()
    print("Collecting gold...")
    local char = plr.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and (string.lower(v.Name):find("gold") or string.lower(v.Name):find("coin")) then
                firetouchinterest(char.HumanoidRootPart, v, 0)
                firetouchinterest(char.HumanoidRootPart, v, 1)
            end
        end
    end
end)
ya = ya + 55

button(pages.Auto, "COLLECT BOLTS", ya, function()
    print("Collecting bolts...")
    local char = plr.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and (string.lower(v.Name):find("bolt") or string.lower(v.Name):find("screw")) then
                firetouchinterest(char.HumanoidRootPart, v, 0)
                firetouchinterest(char.HumanoidRootPart, v, 1)
            end
        end
    end
end)

-- TELEPORT PAGE
local yt = 10
local teleportBtn = button(pages.Teleport, "TELEPORT: OFF", yt, function()
    settings.teleportEnabled = not settings.teleportEnabled
    teleportBtn.Text = "TELEPORT: " .. (settings.teleportEnabled and "ON" or "OFF")
    teleportBtn.BackgroundColor3 = settings.teleportEnabled and Color3.fromRGB(80,50,70) or Color3.fromRGB(120,40,60)
    print("Auto Teleport:", settings.teleportEnabled and "ON" or "OFF")
end)
yt = yt + 55
button(pages.Teleport, "TELEPORT TO SPAWN", yt, function()
    if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
        plr.Character.HumanoidRootPart.CFrame = CFrame.new(0, 5, 0)
        print("Teleported to Spawn")
    end
end)
yt = yt + 55
button(pages.Teleport, "TELEPORT TO FARM", yt, function()
    if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
        plr.Character.HumanoidRootPart.CFrame = CFrame.new(0, 5, 200)
        print("Teleported to Farm")
    end
end)
yt = yt + 55
button(pages.Teleport, "TELEPORT TO STRONGHOLD", yt, function()
    if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
        plr.Character.HumanoidRootPart.CFrame = CFrame.new(0, 5, 500)
        print("Teleported to Stronghold")
    end
end)

-- SETTINGS PAGE
local ys = 10
button(pages.Settings, "TOGGLE RGB THEME", ys, function()
    settings.rgbTheme = not settings.rgbTheme
    if settings.rgbTheme then
        main.BackgroundColor3 = Color3.fromRGB(20, 10, 45)
        top.BackgroundColor3 = Color3.fromRGB(35, 20, 55)
        sidebar.BackgroundColor3 = Color3.fromRGB(40, 15, 50)
        print("RGB Theme ON")
    else
        main.BackgroundColor3 = Color3.fromRGB(45, 10, 20)
        top.BackgroundColor3 = Color3.fromRGB(60, 10, 25)
        sidebar.BackgroundColor3 = Color3.fromRGB(55, 15, 25)
        print("RGB Theme OFF")
    end
end)
ys = ys + 55
button(pages.Settings, "RESET ALL SETTINGS", ys, function()
    settings.bringEnabled = false
    settings.autoEnabled = false
    settings.autoCampfire = false
    settings.autoFood = false
    settings.autoBolts = false
    settings.teleportEnabled = false
    settings.rgbTheme = false
    bringBtn.Text = "BRING STUFF: OFF"
    bringBtn.BackgroundColor3 = Color3.fromRGB(120,40,60)
    autoBtn.Text = "AUTO FARM: OFF"
    autoBtn.BackgroundColor3 = Color3.fromRGB(120,40,60)
    campfireBtn.Text = "AUTO CAMPFIRE: OFF"
    campfireBtn.BackgroundColor3 = Color3.fromRGB(120,40,60)
    foodBtn.Text = "AUTO FOOD: OFF"
    foodBtn.BackgroundColor3 = Color3.fromRGB(120,40,60)
    boltsBtn.Text = "AUTO BOLTS: OFF"
    boltsBtn.BackgroundColor3 = Color3.fromRGB(120,40,60)
    teleportBtn.Text = "TELEPORT: OFF"
    teleportBtn.BackgroundColor3 = Color3.fromRGB(120,40,60)
    main.BackgroundColor3 = Color3.fromRGB(45,10,20)
    top.BackgroundColor3 = Color3.fromRGB(60,10,25)
    sidebar.BackgroundColor3 = Color3.fromRGB(55,15,25)
    statusText.Text = "BRING: OFF | AUTO: OFF"
    print("All settings reset")
end)

-- BRING FUNCTION (SPAWN RESOURCES)
local function bringStuff()
    if not settings.bringEnabled then return end
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    local spawnPos = hrp.Position + hrp.CFrame.LookVector * settings.bringRange
    local part = Instance.new("Part")
    part.Size = Vector3.new(2,2,2)
    part.Position = spawnPos
    part.Anchored = true
    part.Name = resources[settings.resourceType] or "Resource"
    
    if settings.resourceType == "Flower" then
        part.BrickColor = BrickColor.new("Pink")
        part.Material = Enum.Material.SmoothPlastic
    elseif settings.resourceType == "Gold" then
        part.BrickColor = BrickColor.new("Gold")
        part.Material = Enum.Material.Neon
    elseif settings.resourceType == "Wood" then
        part.BrickColor = BrickColor.new("Brown")
        part.Material = Enum.Material.Wood
    elseif settings.resourceType == "Stone" then
        part.BrickColor = BrickColor.new("Medium stone grey")
        part.Material = Enum.Material.Slate
    elseif settings.resourceType == "Berry" then
        part.BrickColor = BrickColor.new("Red")
        part.Material = Enum.Material.SmoothPlastic
    elseif settings.resourceType == "Mushroom" then
        part.BrickColor = BrickColor.new("White")
        part.Material = Enum.Material.Fabric
    end
    
    part.Parent = workspace
    game:GetService("Debris"):AddItem(part, 5)
end

-- AUTO FUNCTIONS
local function autoFarm()
    if not settings.autoEnabled then return end
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            local name = string.lower(v.Name)
            if name:find("flower") or name:find("gold") or name:find("coin") then
                if (v.Position - hrp.Position).Magnitude <= 15 then
                    firetouchinterest(hrp, v, 0)
                    firetouchinterest(hrp, v, 1)
                end
            end
        end
    end
end

local function autoCampfire()
    if not settings.autoCampfire then return end
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and (string.lower(v.Name):find("campfire") or string.lower(v.Name):find("fire")) then
            if (v.Position - hrp.Position).Magnitude <= 20 then
                firetouchinterest(hrp, v, 0)
                firetouchinterest(hrp, v, 1)
                print("Campfire activated")
            end
        end
    end
end

local function autoFood()
    if not settings.autoFood then return end
    local char = plr.Character
    if not char then return end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return end
    
    -- Auto eat food when hungry
    if humanoid.Health < humanoid.MaxHealth - 20 then
        for _, v in pairs(plr.Backpack:GetChildren()) do
            if v:IsA("Tool") and (string.lower(v.Name):find("food") or string.lower(v.Name):find("berry") or string.lower(v.Name):find("meat")) then
                v.Parent = plr.Character
                task.wait(0.1)
                v:Activate()
                print("Ate:", v.Name)
                break
            end
        end
    end
end

local funct
