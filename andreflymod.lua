-- Andre Fly Mod Menu (Brainrot Skibidi Rizzler Edition)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local player = Players.LocalPlayer
local infiniteJumpEnabled = false
local flyEnabled = false
local flySpeed = 50 -- Default fly speed (1-100)
local bodyVelocity = nil
local bodyGyro = nil

-- Create GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AndreFlyGui"
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 250, 0, 300)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -150)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 2
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Title.Text = "Andre Fly - Skibidi Rizzler"
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

-- Toggle Infinite Jump Button
local JumpToggle = Instance.new("TextButton")
JumpToggle.Size = UDim2.new(0.9, 0, 0, 50)
JumpToggle.Position = UDim2.new(0.05, 0, 0.2, 0)
JumpToggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
JumpToggle.Text = "Infinite Jump: OFF"
JumpToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpToggle.TextScaled = true
JumpToggle.Font = Enum.Font.SourceSans
JumpToggle.Parent = MainFrame

-- Toggle Fly Button
local FlyToggle = Instance.new("TextButton")
FlyToggle.Size = UDim2.new(0.9, 0, 0, 50)
FlyToggle.Position = UDim2.new(0.05, 0, 0.35, 0)
FlyToggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
FlyToggle.Text = "Fly: OFF"
FlyToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyToggle.TextScaled = true
FlyToggle.Font = Enum.Font.SourceSans
FlyToggle.Parent = MainFrame

-- Fly Speed Slider (TextBox for input)
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0.9, 0, 0, 30)
SpeedLabel.Position = UDim2.new(0.05, 0, 0.5, 0)
SpeedLabel.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SpeedLabel.Text = "Fly Speed: 50"
SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedLabel.TextScaled = true
SpeedLabel.Font = Enum.Font.SourceSans
SpeedLabel.Parent = MainFrame

local SpeedInput = Instance.new("TextBox")
SpeedInput.Size = UDim2.new(0.9, 0, 0, 30)
SpeedInput.Position = UDim2.new(0.05, 0, 0.6, 0)
SpeedInput.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
SpeedInput.Text = "50"
SpeedInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedInput.TextScaled = true
SpeedInput.Font = Enum.Font.SourceSans
SpeedInput.Parent = MainFrame

-- Hide/Show Button
local HideButton = Instance.new("TextButton")
HideButton.Size = UDim2.new(0.9, 0, 0, 30)
HideButton.Position = UDim2.new(0.05, 0, 0.75, 0)
HideButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
HideButton.Text = "Hide Menu"
HideButton.TextColor3 = Color3.fromRGB(255, 255, 255)
HideButton.TextScaled = true
HideButton.Font = Enum.Font.SourceSans
HideButton.Parent = MainFrame

-- Infinite Jump Function
UserInputService.JumpRequest:Connect(function()
    if infiniteJumpEnabled then
        local character = player.Character
        if character then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                game:GetService("Chat"):Chat(character.Head, "SKIBIDI JUMP! RIZZLER VIBES!", Enum.ChatColor.Green)
            end
        end
    end
end)

-- Fly Function
local function startFly()
    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    local rootPart = character.HumanoidRootPart
    local humanoid = character:FindFirstChildOfClass("Humanoid")

    -- Buat BodyVelocity untuk gerakan
    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.Parent = rootPart

    -- Buat BodyGyro untuk orientasi
    bodyGyro = Instance.new("BodyGyro")
    bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    bodyGyro.CFrame = rootPart.CFrame
    bodyGyro.Parent = rootPart

    -- Update gerakan terbang
    RunService:BindToRenderStep("Fly", Enum.RenderPriority.Character.Value, function()
        if not flyEnabled or not character or not rootPart then
            RunService:UnbindFromRenderStep("Fly")
            if bodyVelocity then bodyVelocity:Destroy() end
            if bodyGyro then bodyGyro:Destroy() end
            return
        end

        local moveDirection = Vector3.new(0, 0, 0)
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveDirection = moveDirection + Vector3.new(0, 0, -1)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveDirection = moveDirection + Vector3.new(0, 0, 1)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveDirection = moveDirection + Vector3.new(-1, 0, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveDirection = moveDirection + Vector3.new(1, 0, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            moveDirection = moveDirection + Vector3.new(0, 1, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            moveDirection = moveDirection + Vector3.new(0, -1, 0)
        end

        bodyVelocity.Velocity = (rootPart.CFrame.LookVector * moveDirection.Z + rootPart.CFrame.RightVector * moveDirection.X + Vector3.new(0, moveDirection.Y, 0)) * flySpeed
        bodyGyro.CFrame = game.Workspace.CurrentCamera.CFrame
    end)

    game:GetService("Chat"):Chat(character.Head, "FLY MODE: OHIO AIR RIZZLER! Speed: " .. flySpeed, Enum.ChatColor.Red)
end

-- Toggle Infinite Jump
JumpToggle.MouseButton1Click:Connect(function()
    infiniteJumpEnabled = not infiniteJumpEnabled
    JumpToggle.Text = infiniteJumpEnabled and "Infinite Jump: ON" or "Infinite Jump: OFF"
    local status = infiniteJumpEnabled and "Infinite Jump: SKIBIDI MODE ON!" or "No Skibidi, Jump OFF!"
    print(status)
    if player.Character then
        game:GetService("Chat"):Chat(player.Character.Head, status, Enum.ChatColor.Yellow)
    end
end)

-- Toggle Fly
FlyToggle.MouseButton1Click:Connect(function()
    flyEnabled = not flyEnabled
    FlyToggle.Text = flyEnabled and "Fly: ON" or "Fly: OFF"
    if flyEnabled then
        startFly()
    else
        if bodyVelocity then bodyVelocity:Destroy() end
        if bodyGyro then bodyGyro:Destroy() end
        RunService:UnbindFromRenderStep("Fly")
        if player.Character then
            game:GetService("Chat"):Chat(player.Character.Head, "Fly OFF: Grounded in Ohio!", Enum.ChatColor.Blue)
        end
    end
    print(flyEnabled and "Fly Mode: ON! Speed: " .. flySpeed or "Fly Mode: OFF!")
end)

-- Fly Speed Input
SpeedInput.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local input = tonumber(SpeedInput.Text)
        if input then
            flySpeed = math.clamp(input, 1, 100) -- Batasi antara 1-100
            SpeedInput.Text = tostring(flySpeed)
            SpeedLabel.Text = "Fly Speed: " .. flySpeed
            if player.Character and flyEnabled then
                game:GetService("Chat"):Chat(player.Character.Head, "Rizzler Speed: " .. flySpeed, Enum.ChatColor.Cyan)
            end
            print("Fly Speed set to: " .. flySpeed)
        else
            SpeedInput.Text = tostring(flySpeed)
            print("Invalid input! Fly Speed unchanged: " .. flySpeed)
        end
    end
end)

-- Hide/Show Menu
local isHidden = false
HideButton.MouseButton1Click:Connect(function()
    isHidden = not isHidden
    MainFrame.Visible = not isHidden
    HideButton.Text = isHidden and "Show Menu" or "Hide Menu"
    print(isHidden and "Andre Fly Menu Hidden!" or "Andre Fly Menu Shown!")
end)

-- Keybind to toggle menu visibility (H)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.H then
        isHidden = not isHidden
        MainFrame.Visible = not isHidden
        HideButton.Text = isHidden and "Show Menu" or "Hide Menu"
        print(isHidden and "Andre Fly Menu Hidden!" or "Andre Fly Menu Shown!")
    end
end)

-- Notify user
StarterGui:SetCore("SendNotification", {
    Title = "Andre Fly Loaded!",
    Text = "Press H to toggle menu. Skibidi Rizzler vibes only!",
    Duration = 5
})
print("Andre Fly Mod Menu Loaded! SPACE to Jump, Click buttons to toggle, H to hide/show. Skibidi vibes!")
