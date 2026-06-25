-- ============================================================
-- DoD Time Tracker – Complete GUI
-- ============================================================

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

-- Destroy any existing copy to avoid duplicates
if CoreGui:FindFirstChild("TimePlayedTracker") then
    CoreGui.TimePlayedTracker:Destroy()
end

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TimePlayedTracker"
screenGui.Parent = CoreGui
screenGui.ResetOnSpawn = false

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 350, 0, 400)
mainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

-- Rounded corners
local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 8)
uiCorner.Parent = mainFrame

-- Shadow effect
local shadow = Instance.new("ImageLabel")
shadow.Size = UDim2.new(1, 10, 1, 10)
shadow.Position = UDim2.new(0, -5, 0, -5)
shadow.BackgroundTransparency = 1
shadow.Image = "rbxassetid://1316045217"
shadow.ImageColor3 = Color3.new(0, 0, 0)
shadow.ImageTransparency = 0.8
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(10, 10, 118, 118)
shadow.Parent = mainFrame
shadow.ZIndex = 0

-- Title bar (draggable)
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
titleBar.BorderSizePixel = 0
titleBar.ZIndex = 3
titleBar.Parent = mainFrame

local titleBarCorner = Instance.new("UICorner")
titleBarCorner.CornerRadius = UDim.new(0, 8, 0, 0)
titleBarCorner.Parent = titleBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.new(0, 5, 0, 0)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Text = "Player Time Tracker"
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 4
title.Parent = titleBar

-- Close button
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 20, 0, 20)
closeButton.Position = UDim2.new(1, -25, 0, 2)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Text = "X"
closeButton.Font = Enum.Font.GothamBold
closeButton.ZIndex = 4
closeButton.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 4)
closeCorner.Parent = closeButton
closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Scrolling frame for player list
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, -20, 1, -50)
scrollFrame.Position = UDim2.new(0, 10, 0, 40)
scrollFrame.BackgroundTransparency = 1
scrollFrame.ScrollBarThickness = 6
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 100)
scrollFrame.ZIndex = 2
scrollFrame.Parent = mainFrame

local uiList = Instance.new("UIListLayout")
uiList.Padding = UDim.new(0, 5)
uiList.Parent = scrollFrame

-- Dragging logic
local dragging = false
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- Player entries management
local playerEntries = {}

local function createPlayerEntry(targetPlayer)
    local timePlayed = targetPlayer:FindFirstChild("leaderstats")
        and targetPlayer.leaderstats:FindFirstChild("TimePlayed")
        or targetPlayer:FindFirstChild("Stats")
        and targetPlayer.Stats:FindFirstChild("TimePlayed")
    if not timePlayed then
        return nil
    end

    local entryFrame = Instance.new("Frame")
    entryFrame.Size = UDim2.new(1, 0, 0, 60)
    entryFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    entryFrame.BackgroundTransparency = 0.2
    entryFrame.ZIndex = 2
    entryFrame.Parent = scrollFrame

    local entryCorner = Instance.new("UICorner")
    entryCorner.CornerRadius = UDim.new(0, 6)
    entryCorner.Parent = entryFrame

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, -10, 0, 20)
    nameLabel.Position = UDim2.new(0, 5, 0, 5)
    nameLabel.BackgroundTransparency = 1
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.Text = targetPlayer.Name
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextScaled = true
    nameLabel.ZIndex = 3
    nameLabel.Parent = entryFrame

    local timeLabel = Instance.new("TextLabel")
    timeLabel.Size = UDim2.new(1, -10, 0, 20)
    timeLabel.Position = UDim2.new(0, 5, 0, 25)
    timeLabel.BackgroundTransparency = 1
    timeLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    timeLabel.TextXAlignment = Enum.TextXAlignment.Left
    timeLabel.Font = Enum.Font.Gotham
    timeLabel.TextScaled = true
    timeLabel.ZIndex = 3
    timeLabel.Parent = entryFrame

    local statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(0, 80, 0, 20)
    statusLabel.Position = UDim2.new(1, -85, 0, 5)
    statusLabel.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    statusLabel.Font = Enum.Font.GothamBold
    statusLabel.TextScaled = true
    statusLabel.Visible = false
    statusLabel.ZIndex = 3
    statusLabel.Parent = entryFrame

    local statusCorner = Instance.new("UICorner")
    statusCorner.CornerRadius = UDim.new(0, 4)
    statusCorner.Parent = statusLabel

    playerEntries[targetPlayer] = {
        frame = entryFrame,
        nameLabel = nameLabel,
        timeLabel = timeLabel,
        statusLabel = statusLabel,
    }

    return entryFrame
end

local function updatePlayerEntry(targetPlayer)
    local entry = playerEntries[targetPlayer]
    if not entry then
        return
    end

    local timePlayed = targetPlayer:FindFirstChild("leaderstats")
        and targetPlayer.leaderstats:FindFirstChild("TimePlayed")
        or targetPlayer:FindFirstChild("Stats")
        and targetPlayer.Stats:FindFirstChild("TimePlayed")
    if not timePlayed then
        entry.frame:Destroy()
        playerEntries[targetPlayer] = nil
        return
    end

    local totalSeconds = timePlayed.Value
    local days = math.floor(totalSeconds / 86400)
    local hours = math.floor((totalSeconds % 86400) / 3600)
    local minutes = math.floor((totalSeconds % 3600) / 60)
    local seconds = math.floor(totalSeconds % 60)

    entry.timeLabel.Text = string.format("%dd %dh %dm %ds", days, hours, minutes, seconds)

    if days >= 4 then
        entry.timeLabel.TextColor3 = Color3.fromRGB(255, 50, 50) -- Red
        entry.statusLabel.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        entry.statusLabel.Text = "JOBLESS"
        entry.statusLabel.Visible = true
    elseif days >= 2 then
        entry.timeLabel.TextColor3 = Color3.fromRGB(255, 165, 0) -- Orange
        entry.statusLabel.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
        entry.statusLabel.Text = "SWEAT ALERT"
        entry.statusLabel.Visible = true
    else
        entry.timeLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
        entry.statusLabel.Visible = false
    end
end

local function removePlayerEntry(targetPlayer)
    local entry = playerEntries[targetPlayer]
    if entry then
        entry.frame:Destroy()
        playerEntries[targetPlayer] = nil
    end
end

local function updateAllPlayerEntries()
    local players = Players:GetPlayers()
    local entryCount = 0

    -- Create entries for new players
    for _, p in ipairs(players) do
        if not playerEntries[p] then
            if createPlayerEntry(p) then
                entryCount = entryCount + 1
            end
        else
            entryCount = entryCount + 1
        end
    end

    -- Remove entries for players who left
    for p in pairs(playerEntries) do
        if not table.find(players, p) then
            removePlayerEntry(p)
        end
    end

    -- Update all existing entries
    for p in pairs(playerEntries) do
        updatePlayerEntry(p)
    end

    -- Adjust canvas size
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, entryCount * 65)
end

-- Event connections
Players.PlayerAdded:Connect(function()
    task.wait(1)
    updateAllPlayerEntries()
end)

Players.PlayerRemoving:Connect(function(leavingPlayer)
    removePlayerEntry(leavingPlayer)
    updateAllPlayerEntries()
end)

-- Initial update
updateAllPlayerEntries()

-- Periodic update (every 5 seconds)
task.spawn(function()
    while screenGui and screenGui.Parent do
        task.wait(5)
        updateAllPlayerEntries()
    end
end)
