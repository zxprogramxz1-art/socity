-- ANTIGRAVITY HUB v41.0 - AIR STEALTH MASTER (UPDATED FOR ONE PIECE)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 7) or LocalPlayer:FindFirstChildOfClass("PlayerGui")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")

for _, UI in ipairs(PlayerGui:GetChildren()) do
    if UI.Name:find("AG_HUB") or UI.Name == "AG_HUB_V40_MASTER" then
        pcall(function() UI:Destroy() end)
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AG_HUB_V41_MASTER"
ScreenGui.ResetOnSpawn = false
if PlayerGui then ScreenGui.Parent = PlayerGui end

local IsRunning = true
local FarmActive = false
local ClickActive = false
local ChestActive = false
local FishActive = false
local TargetMobList = {}
local CurrentTargetModel = nil
local CollectedChests = {}

local OriginalPosition = nil
local isCast = false
local AirPlatform = nil
local TargetAirCFrame = CFrame.new(1850, 150, 1850)

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 230, 0, 440)
MainFrame.Position = UDim2.new(1, -240, 0, 70)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
TopBar.BorderSizePixel = 0
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "☠ AG Hub v41 (Air Stealth Master)"
Title.TextColor3 = Color3.fromRGB(255, 69, 0)
Title.TextSize = 12
Title.Font = Enum.Font.SourceSansBold
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -30, 0.5, -12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(211, 47, 47)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.TextSize = 12
CloseBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 4)
CloseBtn.MouseButton1Click:Connect(function()
    IsRunning = false FarmActive = false ClickActive = false ChestActive = false FishActive = false
    if AirPlatform then AirPlatform:Destroy() end
    ScreenGui:Destroy()
end)

local FarmBtn = Instance.new("TextButton", MainFrame)
FarmBtn.Size = UDim2.new(0, 210, 0, 34)
FarmBtn.Position = UDim2.new(0.5, -105, 0, 46)
FarmBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
FarmBtn.Text = "▶ AUTO FARM MOB: OFF"
FarmBtn.TextColor3 = Color3.new(1, 1, 1)
FarmBtn.TextSize = 12
FarmBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", FarmBtn).CornerRadius = UDim.new(0, 6)

local ClickBtn = Instance.new("TextButton", MainFrame)
ClickBtn.Size = UDim2.new(0, 210, 0, 34)
ClickBtn.Position = UDim2.new(0.5, -105, 0, 86)
ClickBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
ClickBtn.Text = "▶ AUTO CLICK: OFF"
ClickBtn.TextColor3 = Color3.new(1, 1, 1)
ClickBtn.TextSize = 12
ClickBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", ClickBtn).CornerRadius = UDim.new(0, 6)

local ChestBtn = Instance.new("TextButton", MainFrame)
ChestBtn.Size = UDim2.new(0, 210, 0, 34)
ChestBtn.Position = UDim2.new(0.5, -105, 0, 126)
ChestBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
ChestBtn.Text = "👑 AUTO FARM CHEST: OFF"
ChestBtn.TextColor3 = Color3.new(1, 1, 1)
ChestBtn.TextSize = 12
ChestBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", ChestBtn).CornerRadius = UDim.new(0, 6)

local FishBtn = Instance.new("TextButton", MainFrame)
FishBtn.Size = UDim2.new(0, 210, 0, 34)
FishBtn.Position = UDim2.new(0.5, -105, 0, 166)
FishBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
FishBtn.Text = "🎣 AIR AUTO-FISHING: OFF"
FishBtn.TextColor3 = Color3.new(1, 1, 1)
FishBtn.TextSize = 12
FishBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", FishBtn).CornerRadius = UDim.new(0, 6)

local RefreshBtn = Instance.new("TextButton", MainFrame)
RefreshBtn.Size = UDim2.new(0, 210, 0, 26)
RefreshBtn.Position = UDim2.new(0.5, -105, 0, 206)
RefreshBtn.BackgroundColor3 = Color3.fromRGB(21, 101, 192)
RefreshBtn.Text = "🔄 Refresh Mob List"
RefreshBtn.TextColor3 = Color3.new(1, 1, 1)
RefreshBtn.TextSize = 11
RefreshBtn.Font = Enum.Font.SourceSansSemibold
Instance.new("UICorner", RefreshBtn).CornerRadius = UDim.new(0, 6)

local ScrollFrame = Instance.new("ScrollingFrame", MainFrame)
ScrollFrame.Size = UDim2.new(0, 210, 0, 160)
ScrollFrame.Position = UDim2.new(0.5, -105, 0, 238)
ScrollFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 69, 0)
Instance.new("UICorner", ScrollFrame).CornerRadius = UDim.new(0, 6)

local HintLabel = Instance.new("TextLabel", MainFrame)
HintLabel.Size = UDim2.new(1, 0, 0, 20)
HintLabel.Position = UDim2.new(0, 0, 1, -22)
HintLabel.BackgroundTransparency = 1
HintLabel.Text = "⌨ กดปุ่ม [ Right Control ] เพื่อซ่อนเมนู"
HintLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
HintLabel.TextSize = 11
HintLabel.Font = Enum.Font.SourceSansItalic

local ListLayout = Instance.new("UIListLayout", ScrollFrame)
ListLayout.Padding = UDim.new(0, 4)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightControl then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

local function scanForMobs(object, list)
    if not object then return end
    pcall(function()
        for _, v in ipairs(object:GetChildren()) do
            if v:IsA("Model") and v ~= LocalPlayer.Character and not Players:GetPlayerFromCharacter(v) then
                if v:FindFirstChildOfClass("Humanoid") or v:FindFirstChild("HumanoidRootPart") then
                    local name = v.Name
                    if name ~= "NPC" and name ~= "AnimSaves" and not name:find("Effect") and not name:find("Part") and not name:find("Chest") then
                        list[name] = true
                    end
                end
            end
            if v:IsA("Folder") or v:IsA("Model") then scanForMobs(v, list) end
        end
    end)
end

local function getMobs()
    local list = {} scanForMobs(workspace, list) return list
end

local function refreshMenu()
    pcall(function()
        for _, child in ipairs(ScrollFrame:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
        local currentMobs = getMobs()
        local index = 0
        for mName in pairs(currentMobs) do
            index = index + 1
            local MButton = Instance.new("TextButton", ScrollFrame)
            MButton.Size = UDim2.new(1, -8, 0, 28)
            MButton.BorderSizePixel = 0
            MButton.TextColor3 = Color3.new(1, 1, 1)
            MButton.TextSize = 11
            MButton.Font = Enum.Font.SourceSansSemibold
            Instance.new("UICorner", MButton).CornerRadius = UDim.new(0, 6)
            local function updateButtonVisual()
                if TargetMobList[mName] then
                    MButton.BackgroundColor3 = Color3.fromRGB(46, 125, 50) MButton.Text = "✔ " .. mName
                else
                    MButton.BackgroundColor3 = Color3.fromRGB(66, 66, 66) MButton.Text = mName
                end
            end
            updateButtonVisual()
            MButton.MouseButton1Click:Connect(function()
                if TargetMobList[mName] then TargetMobList[mName] = nil else TargetMobList[mName] = true end
                updateButtonVisual()
            end)
        end
        ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, (index * 32) + 10)
    end)
end
RefreshBtn.MouseButton1Click:Connect(refreshMenu)
refreshMenu()

local function toggleAirStealthPlatform(state)
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    if state then
        OriginalPosition = char.HumanoidRootPart.CFrame
        if not AirPlatform then
            AirPlatform = Instance.new("Part")
            AirPlatform.Size = Vector3.new(30, 2, 30)
            AirPlatform.Position = TargetAirCFrame.Position - Vector3.new(0, 2.5, 0)
            AirPlatform.Anchored = true
            AirPlatform.Material = Enum.Material.SmoothPlastic
            AirPlatform.Color = Color3.fromRGB(30, 30, 35)
            AirPlatform.Parent = workspace
        end
        char.HumanoidRootPart.CFrame = TargetAirCFrame
        task.wait(0.5)
    else
        if AirPlatform then AirPlatform:Destroy() AirPlatform = nil end
        char.HumanoidRootPart.Anchored = false
        if OriginalPosition then
            char.HumanoidRootPart.CFrame = OriginalPosition
            OriginalPosition = nil
        end
        isCast = false
    end
end

FarmBtn.MouseButton1Click:Connect(function()
    FarmActive = not FarmActive
    if FarmActive then
        FarmBtn.Text = "⏸ AUTO FARM MOB: ON" FarmBtn.BackgroundColor3 = Color3.fromRGB(46, 125, 50)
        ChestActive = false ChestBtn.Text = "👑 AUTO FARM CHEST: OFF" ChestBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
        if FishActive then FishActive = false FishBtn.Text = "🎣 AIR AUTO-FISHING: OFF" FishBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40) toggleAirStealthPlatform(false) end
    else
        FarmBtn.Text = "▶ AUTO FARM MOB: OFF" FarmBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40) CurrentTargetModel = nil
    end
end)

ClickBtn.MouseButton1Click:Connect(function()
    ClickActive = not ClickActive
    if ClickActive then
        ClickBtn.Text = "⏸ AUTO CLICK: ON" ClickBtn.BackgroundColor3 = Color3.fromRGB(46, 125, 50)
    else
        ClickBtn.Text = "▶ AUTO CLICK: OFF" ClickBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
    end
end)

ChestBtn.MouseButton1Click:Connect(function()
    ChestActive = not ChestActive
    if ChestActive then
        ChestBtn.Text = "⏸ AUTO CHEST: ON" ChestBtn.BackgroundColor3 = Color3.fromRGB(46, 125, 50)
        FarmActive = false FarmBtn.Text = "▶ AUTO FARM MOB: OFF" FarmBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
        if FishActive then FishActive = false FishBtn.Text = "🎣 AIR AUTO-FISHING: OFF" FishBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40) toggleAirStealthPlatform(false) end
        table.clear(CollectedChests)
    else
        ChestBtn.Text = "👑 AUTO FARM CHEST: OFF" ChestBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
    end
end)

FishBtn.MouseButton1Click:Connect(function()
    FishActive = not FishActive
    if FishActive then
        FishBtn.Text = "⏸ FISHING: ON" FishBtn.BackgroundColor3 = Color3.fromRGB(46, 125, 50)
        FarmActive = false FarmBtn.Text = "▶ AUTO FARM MOB: OFF" FarmBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
        ChestActive = false ChestBtn.Text = "👑 AUTO FARM CHEST: OFF" ChestBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
        toggleAirStealthPlatform(true)
    else
        FishBtn.Text = "🎣 AIR AUTO-FISHING: OFF" FishBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
        toggleAirStealthPlatform(false)
    end
end)

-- [Loop 1: วาร์ปฟาร์มมอนสเตอร์]
task.spawn(function()
    while IsRunning do
        task.wait(0.15)
        if FarmActive and not FishActive then
            pcall(function()
                local char = LocalPlayer.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    if CurrentTargetModel and CurrentTargetModel.Parent and CurrentTargetModel:FindFirstChildOfClass("Humanoid") and CurrentTargetModel:FindFirstChildOfClass("Humanoid").Health > 0 then
                        local root = CurrentTargetModel:FindFirstChild("HumanoidRootPart") or CurrentTargetModel:FindFirstChild("Torso")
                        if root then char.HumanoidRootPart.CFrame = root.CFrame * CFrame.new(0, 1.5, 2) return end
                    end
                    local nearMob, targetPart, minDistance = nil, nil, 5000
                    local function checkObject(obj)
                        for _, v in ipairs(obj:GetChildren()) do
                            if v:IsA("Model") and TargetMobList[v.Name] and v ~= char then
                                local root = v:FindFirstChild("HumanoidRootPart") or v:FindFirstChild("Torso")
                                local hum = v:FindFirstChildOfClass("Humanoid")
                                if root and hum and hum.Health > 0 then
                                    local dist = (char.HumanoidRootPart.Position - root.Position).Magnitude
                                    if dist < minDistance then minDistance = dist nearMob = v targetPart = root end
                                end
                            end
                            if v:IsA("Folder") or v:IsA("Model") then checkObject(v) end
                        end
                    end
                    checkObject(workspace)
                    if nearMob and targetPart then CurrentTargetModel = nearMob char.HumanoidRootPart.CFrame = targetPart.CFrame * CFrame.new(0, 1.5, 2) end
                end
            end)
        end
    end
end)

-- [Loop 2: คลิกโจมตีออโต้]
task.spawn(function()
    while IsRunning do
        task.wait(0.02)
        if ClickActive then
            pcall(function()
                local char = LocalPlayer.Character
                if char then
                    local tool = char:FindFirstChildOfClass("Tool") or LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
                    if tool and tool.Parent ~= char then tool.Parent = char end
                    VirtualUser:ClickButton1(Vector2.new(0, 0))
                end
            end)
        end
    end
end)

-- [Loop 3: วาร์ปเก็บกล่อง]
task.spawn(function()
    while IsRunning do
        task.wait(0.5)
        if ChestActive and not FishActive then
            pcall(function()
                local char = LocalPlayer.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    local currentTargetChest = nil
                    local function findNextChest(obj)
                        for _, v in ipairs(obj:GetChildren()) do
                            if v:IsA("Part") or v:IsA("MeshPart") or v:IsA("Model") then
                                local lowName = v.Name:lower()
                                if (lowName:find("chest") or lowName:find("box") or lowName:find("treasure") or lowName:find("กล่อง")) and not CollectedChests[v] then
                                    currentTargetChest = v return
                                end
                            end
                            if v:IsA("Folder") or v:IsA("Model") or v:IsA("Workspace") then
                                findNextChest(v)
                                if currentTargetChest then return end
                            end
                        end
                    end
                    findNextChest(workspace)
                    if currentTargetChest then
                        CollectedChests[currentTargetChest] = true
                        local chestCFrame = currentTargetChest:IsA("Model") and currentTargetChest:GetPivot() or currentTargetChest.CFrame
                        char.HumanoidRootPart.CFrame = chestCFrame
                    else
                        table.clear(CollectedChests)
                    end
                end
            end)
        end
    end
end)

-- [Loop 4: ระบบตกปลาอัตโนมัติบนแท่นลอยฟ้า - Fixed v41.1]
task.spawn(function()
    local castTime = 0
    local CAST_TIMEOUT = 8 -- recast ถ้าเกิน 8 วิ ไม่มีปลากิน

    while IsRunning do
        task.wait(0.1)
        if FishActive then
            pcall(function()
                local char = LocalPlayer.Character
                if not char then return end
                local hum = char:FindFirstChildOfClass("Humanoid")
                if not hum or hum.Health <= 0 then return end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                -- position guard: ถ้าหลุดจากแท่น teleport กลับ
                if AirPlatform and (hrp.Position - TargetAirCFrame.Position).Magnitude > 20 then
                    hrp.CFrame = TargetAirCFrame
                    task.wait(0.3)
                    return
                end

                -- หาและสวมเบ็ดตกปลา
                local rod = char:FindFirstChildOfClass("Tool")
                if not rod or not rod.Name:lower():find("rod") then
                    rod = nil
                    for _, item in ipairs(LocalPlayer.Backpack:GetChildren()) do
                        if item:IsA("Tool") and item.Name:lower():find("rod") then
                            item.Parent = char
                            rod = item
                            task.wait(0.2)
                            break
                        end
                    end
                end
                if not rod then isCast = false return end

                -- Cast ครั้งแรก
                if not isCast then
                    task.wait(0.3)
                    VirtualUser:ClickButton1(Vector2.new(math.random(600, 700), math.random(300, 400)))
                    isCast = true
                    castTime = tick()
                    task.wait(1.5)
                    return
                end

                -- Timeout recast ถ้าสายค้างนานเกินไป
                if tick() - castTime > CAST_TIMEOUT then
                    VirtualUser:ClickButton1(Vector2.new(math.random(600, 700), math.random(300, 400)))
                    isCast = false
                    task.wait(0.5)
                    return
                end

                -- Detection: ตรวจจับสัญญาณปลากิน
                local bite = false

                -- วิธี 1: เช็ค GUI ที่ pop ขึ้นช่วง cast (One Piece มักขึ้น ScreenGui/BillboardGui)
                for _, gui in ipairs(PlayerGui:GetChildren()) do
                    local n = gui.Name:lower()
                    if n:find("fish") or n:find("catch") or n:find("bite") or n:find("reel") then
                        bite = true break
                    end
                end

                -- วิธี 2: เช็ค Highlight หรือ SelectionBox ที่ enable บน workspace
                if not bite then
                    for _, v in ipairs(workspace:GetDescendants()) do
                        if (v:IsA("SelectionBox") or v:IsA("Highlight")) and v.Enabled then
                            bite = true break
                        end
                    end
                end

                -- วิธี 3: เช็ค Value objects ใน rod
                if not bite then
                    for _, v in ipairs(rod:GetDescendants()) do
                        local n = v.Name:lower()
                        if n:find("bite") or n:find("caught") or n:find("fish") or n:find("reel") then
                            if (v:IsA("BoolValue") and v.Value == true) or
                               (v:IsA("IntValue") and v.Value > 0) or
                               (v:IsA("StringValue") and v.Value ~= "") then
                                bite = true break
                            end
                        end
                    end
                end

                if bite then
                    task.wait(0.05)
                    VirtualUser:ClickButton1(Vector2.new(math.random(600, 700), math.random(300, 400)))
                    isCast = false
                    task.wait(1.2)
                end
            end)
        else
            isCast = false
        end
    end
end)
