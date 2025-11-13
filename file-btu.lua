local player = game.Players.LocalPlayer
local humanoid = player.Character:WaitForChild("Humanoid")

local function onMonsterSpawn(monster)
    local notification = Instance.new("ScreenGui")
    notification.Name = "MonsterSpawnNotification"
    notification.Parent = player:WaitForChild("PlayerGui")

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(0, 200, 0, 50)
    textLabel.Position = UDim2.new(0.5, -100, 0.5, -25)
    textLabel.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.Text = "Monster Spawned!"
    textLabel.TextScaled = true
    textLabel.Parent = notification

    spawn(function()
        wait(3)
        notification:Destroy()
    end)
end

local function highlightDoors()
    for _, door in ipairs(workspace:GetChildren()) do
        if door.Name == "Door" then
            local selectionBox = Instance.new("SelectionBox")
            selectionBox.Adornee = door
            selectionBox.Color3 = Color3.fromRGB(0, 255, 0)
            selectionBox.LineThickness = 0.1
            selectionBox.Parent = door
        end
    end
end

local function setSpeed(newSpeed)
    humanoid.WalkSpeed = newSpeed
end

game.Workspace.ChildAdded:Connect(function(child)
    if child:IsA("Model") and child.Name == "Monster" then
        onMonsterSpawn(child)
    end
end)

highlightDoors()
setSpeed(50)