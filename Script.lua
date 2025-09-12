-- Modern Alex Gamer Fly Script UI - Fixed Version
-- Preserving original fly code with modern GUI (thanks phycoeclipse) for help with ui anims

local TweenService = game:GetService("TweenService")

-- Create main GUI
local main = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TopBar = Instance.new("Frame")
local TitleLabel = Instance.new("TextLabel")
local CloseButton = Instance.new("TextButton")
local MinimizeButton = Instance.new("TextButton")
local ContentFrame = Instance.new("Frame")

-- Control buttons
local FlyToggle = Instance.new("TextButton")
local SpeedFrame = Instance.new("Frame")
local SpeedLabel = Instance.new("TextLabel")
local SpeedValue = Instance.new("TextLabel")
local SpeedMinus = Instance.new("TextButton")
local SpeedPlus = Instance.new("TextButton")

-- Movement controls
local MovementFrame = Instance.new("Frame")
local UpButton = Instance.new("TextButton")
local DownButton = Instance.new("TextButton")

-- Minimize restore button
local RestoreButton = Instance.new("TextButton")

-- Setup main GUI
main.Name = "AlexGamerFlyGUI"
main.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
main.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
main.ResetOnSpawn = false

-- Main Frame with modern styling
MainFrame.Name = "MainFrame"
MainFrame.Parent = main
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.1, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 320, 0, 180)
MainFrame.Active = true
MainFrame.Draggable = true

-- Add rounded corners to main frame
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

-- Add subtle gradient
local MainGradient = Instance.new("UIGradient")
MainGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 50)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 30))
}
MainGradient.Rotation = 45
MainGradient.Parent = MainFrame

-- Top Bar
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 35)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 12)
TopCorner.Parent = TopBar

-- Fix top bar corners
local TopBarFix = Instance.new("Frame")
TopBarFix.Parent = TopBar
TopBarFix.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
TopBarFix.BorderSizePixel = 0
TopBarFix.Position = UDim2.new(0, 0, 0.5, 0)
TopBarFix.Size = UDim2.new(1, 0, 0.5, 0)

-- Title Label
TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = TopBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.Size = UDim2.new(1, -80, 1, 0)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "Alex Gamer Fly v2.0"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Close Button
CloseButton.Name = "CloseButton"
CloseButton.Parent = TopBar
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -30, 0, 7.5)
CloseButton.Size = UDim2.new(0, 20, 0, 20)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 14

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 10)
CloseCorner.Parent = CloseButton

-- Minimize Button
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Parent = TopBar
MinimizeButton.BackgroundColor3 = Color3.fromRGB(255, 185, 85)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Position = UDim2.new(1, -55, 0, 7.5)
MinimizeButton.Size = UDim2.new(0, 20, 0, 20)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextSize = 14

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 10)
MinCorner.Parent = MinimizeButton

-- Content Frame
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 0, 0, 35)
ContentFrame.Size = UDim2.new(1, 0, 1, -35)

-- Fly Toggle Button
FlyToggle.Name = "FlyToggle"
FlyToggle.Parent = ContentFrame
FlyToggle.BackgroundColor3 = Color3.fromRGB(85, 170, 255)
FlyToggle.BorderSizePixel = 0
FlyToggle.Position = UDim2.new(0, 20, 0, 20)
FlyToggle.Size = UDim2.new(0, 120, 0, 35)
FlyToggle.Font = Enum.Font.GothamBold
FlyToggle.Text = "Start Flying"
FlyToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyToggle.TextSize = 14

local FlyCorner = Instance.new("UICorner")
FlyCorner.CornerRadius = UDim.new(0, 8)
FlyCorner.Parent = FlyToggle

-- Speed Frame
SpeedFrame.Name = "SpeedFrame"
SpeedFrame.Parent = ContentFrame
SpeedFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
SpeedFrame.BorderSizePixel = 0
SpeedFrame.Position = UDim2.new(0, 20, 0, 70)
SpeedFrame.Size = UDim2.new(0, 120, 0, 55)

local SpeedFrameCorner = Instance.new("UICorner")
SpeedFrameCorner.CornerRadius = UDim.new(0, 8)
SpeedFrameCorner.Parent = SpeedFrame

-- Speed Label
SpeedLabel.Name = "SpeedLabel"
SpeedLabel.Parent = SpeedFrame
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Position = UDim2.new(0, 10, 0, 5)
SpeedLabel.Size = UDim2.new(1, -20, 0, 20)
SpeedLabel.Font = Enum.Font.Gotham
SpeedLabel.Text = "Speed Control"
SpeedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
SpeedLabel.TextSize = 12
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Speed Value
SpeedValue.Name = "SpeedValue"
SpeedValue.Parent = SpeedFrame
SpeedValue.BackgroundTransparency = 1
SpeedValue.Position = UDim2.new(0, 45, 0, 25)
SpeedValue.Size = UDim2.new(0, 30, 0, 25)
SpeedValue.Font = Enum.Font.GothamBold
SpeedValue.Text = "1"
SpeedValue.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedValue.TextSize = 16

-- Speed Minus Button
SpeedMinus.Name = "SpeedMinus"
SpeedMinus.Parent = SpeedFrame
SpeedMinus.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
SpeedMinus.BorderSizePixel = 0
SpeedMinus.Position = UDim2.new(0, 10, 0, 25)
SpeedMinus.Size = UDim2.new(0, 25, 0, 25)
SpeedMinus.Font = Enum.Font.GothamBold
SpeedMinus.Text = "-"
SpeedMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedMinus.TextSize = 14

local MinusCorner = Instance.new("UICorner")
MinusCorner.CornerRadius = UDim.new(0, 6)
MinusCorner.Parent = SpeedMinus

-- Speed Plus Button
SpeedPlus.Name = "SpeedPlus"
SpeedPlus.Parent = SpeedFrame
SpeedPlus.BackgroundColor3 = Color3.fromRGB(85, 255, 85)
SpeedPlus.BorderSizePixel = 0
SpeedPlus.Position = UDim2.new(0, 85, 0, 25)
SpeedPlus.Size = UDim2.new(0, 25, 0, 25)
SpeedPlus.Font = Enum.Font.GothamBold
SpeedPlus.Text = "+"
SpeedPlus.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedPlus.TextSize = 14

local PlusCorner = Instance.new("UICorner")
PlusCorner.CornerRadius = UDim.new(0, 6)
PlusCorner.Parent = SpeedPlus

-- Movement Frame
MovementFrame.Name = "MovementFrame"
MovementFrame.Parent = ContentFrame
MovementFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
MovementFrame.BorderSizePixel = 0
MovementFrame.Position = UDim2.new(0, 160, 0, 20)
MovementFrame.Size = UDim2.new(0, 140, 0, 105)

local MoveFrameCorner = Instance.new("UICorner")
MoveFrameCorner.CornerRadius = UDim.new(0, 8)
MoveFrameCorner.Parent = MovementFrame

-- Movement Title
local MoveTitle = Instance.new("TextLabel")
MoveTitle.Name = "MoveTitle"
MoveTitle.Parent = MovementFrame
MoveTitle.BackgroundTransparency = 1
MoveTitle.Position = UDim2.new(0, 10, 0, 5)
MoveTitle.Size = UDim2.new(1, -20, 0, 20)
MoveTitle.Font = Enum.Font.Gotham
MoveTitle.Text = "Manual Controls"
MoveTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
MoveTitle.TextSize = 12
MoveTitle.TextXAlignment = Enum.TextXAlignment.Left

-- Up Button
UpButton.Name = "UpButton"
UpButton.Parent = MovementFrame
UpButton.BackgroundColor3 = Color3.fromRGB(85, 255, 170)
UpButton.BorderSizePixel = 0
UpButton.Position = UDim2.new(0, 10, 0, 30)
UpButton.Size = UDim2.new(1, -20, 0, 30)
UpButton.Font = Enum.Font.GothamBold
UpButton.Text = "Up"
UpButton.TextColor3 = Color3.fromRGB(255, 255, 255)
UpButton.TextSize = 12

local UpCorner = Instance.new("UICorner")
UpCorner.CornerRadius = UDim.new(0, 6)
UpCorner.Parent = UpButton

-- Down Button
DownButton.Name = "DownButton"
DownButton.Parent = MovementFrame
DownButton.BackgroundColor3 = Color3.fromRGB(255, 170, 85)
DownButton.BorderSizePixel = 0
DownButton.Position = UDim2.new(0, 10, 0, 65)
DownButton.Size = UDim2.new(1, -20, 0, 30)
DownButton.Font = Enum.Font.GothamBold
DownButton.Text = "Down"
DownButton.TextColor3 = Color3.fromRGB(255, 255, 255)
DownButton.TextSize = 12

local DownCorner = Instance.new("UICorner")
DownCorner.CornerRadius = UDim.new(0, 6)
DownCorner.Parent = DownButton

-- Restore Button (hidden initially)
RestoreButton.Name = "RestoreButton"
RestoreButton.Parent = main
RestoreButton.BackgroundColor3 = Color3.fromRGB(85, 170, 255)
RestoreButton.BorderSizePixel = 0
RestoreButton.Position = UDim2.new(0.1, 0, 0.3, 0)
RestoreButton.Size = UDim2.new(0, 100, 0, 30)
RestoreButton.Font = Enum.Font.GothamBold
RestoreButton.Text = "Restore Fly GUI"
RestoreButton.TextColor3 = Color3.fromRGB(255, 255, 255)
RestoreButton.TextSize = 12
RestoreButton.Visible = false

local RestoreCorner = Instance.new("UICorner")
RestoreCorner.CornerRadius = UDim.new(0, 8)
RestoreCorner.Parent = RestoreButton

-- YOUR ORIGINAL CODE VARIABLES (PRESERVED EXACTLY)
local speeds = 1
local speaker = game:GetService("Players").LocalPlayer
local chr = game.Players.LocalPlayer.Character
local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")
local nowe = false

-- Noclip variables (from your original code)
local noclipEnabled = false
local noclipConnection

-- Noclip function (from your original code)
local function enableNoclip()
    if not noclipEnabled then
        noclipEnabled = true
        noclipConnection = game:GetService("RunService").Stepped:Connect(function()
            if speaker.Character and speaker.Character:FindFirstChild("HumanoidRootPart") then
                for _, part in pairs(speaker.Character:GetChildren()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end
end

local function disableNoclip()
    if noclipEnabled then
        noclipEnabled = false
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
        if speaker.Character then
            for _, part in pairs(speaker.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- Original notification
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "[alex_gamer]Fly Script Alex Gamer";
    Text = "BY Alex Gamer";
    Icon = "rbxthumb://type=Asset&id=5107182114&w=150&h=150";
    Duration = 5;
})

-- YOUR ORIGINAL FLY TOGGLE CODE (PRESERVED EXACTLY)
FlyToggle.MouseButton1Down:Connect(function()
    if nowe == true then
        nowe = false
        FlyToggle.Text = "Start Flying"
        FlyToggle.BackgroundColor3 = Color3.fromRGB(85, 170, 255)
        
        -- Disable noclip when fly is disabled
        disableNoclip()

        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,true)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,true)
        speaker.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
    else
        nowe = true
        FlyToggle.Text = "Stop Flying"
        FlyToggle.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
        
        -- Enable noclip when fly is enabled
        enableNoclip()

        for i = 1, speeds do
            spawn(function()
                local hb = game:GetService("RunService").Heartbeat	      
                tpwalking = true      
                local chr = game.Players.LocalPlayer.Character      
                local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")      
                while tpwalking and hb:Wait() and chr and hum and hum.Parent do      
                    if hum.MoveDirection.Magnitude > 0 then      
                        chr:TranslateBy(hum.MoveDirection)      
                    end      
                end      
            end)
        end
        
        game.Players.LocalPlayer.Character.Animate.Disabled = true
        local Char = game.Players.LocalPlayer.Character
        local Hum = Char:FindFirstChildOfClass("Humanoid") or Char:FindFirstChildOfClass("AnimationController")

        for i,v in next, Hum:GetPlayingAnimationTracks() do
            v:AdjustSpeed(0)
        end
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,false)
        speaker.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)

        -- YOUR ORIGINAL FLY PHYSICS CODE (PRESERVED EXACTLY)
        if game:GetService("Players").LocalPlayer.Character:FindFirstChildOfClass("Humanoid").RigType == Enum.HumanoidRigType.R6 then
            local plr = game.Players.LocalPlayer
            local torso = plr.Character.Torso
            local flying = true
            local deb = true
            local ctrl = {f = 0, b = 0, l = 0, r = 0}
            local lastctrl = {f = 0, b = 0, l = 0, r = 0}
            local maxspeed = 50
            local speed = 0

            local bg = Instance.new("BodyGyro", torso)
            bg.P = 9e4
            bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
            bg.cframe = torso.CFrame
            local bv = Instance.new("BodyVelocity", torso)
            bv.velocity = Vector3.new(0,0.1,0)
            bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
            if nowe == true then
                plr.Character.Humanoid.PlatformStand = true
            end
            while nowe == true or game:GetService("Players").LocalPlayer.Character.Humanoid.Health == 0 do
                game:GetService("RunService").RenderStepped:Wait()

                if ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0 then      
                    speed = speed+.5+(speed/maxspeed)      
                    if speed > maxspeed then      
                        speed = maxspeed      
                    end      
                elseif not (ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0) and speed ~= 0 then      
                    speed = speed-1      
                    if speed < 0 then      
                        speed = 0      
                    end      
                end      
                if (ctrl.l + ctrl.r) ~= 0 or (ctrl.f + ctrl.b) ~= 0 then      
                    bv.velocity = ((game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (ctrl.f+ctrl.b)) + ((game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(ctrl.l+ctrl.r,(ctrl.f+ctrl.b)*.2,0).p) - game.Workspace.CurrentCamera.CoordinateFrame.p))*speed      
                    lastctrl = {f = ctrl.f, b = ctrl.b, l = ctrl.l, r = ctrl.r}      
                elseif (ctrl.l + ctrl.r) == 0 and (ctrl.f + ctrl.b) == 0 and speed ~= 0 then      
                    bv.velocity = ((game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (lastctrl.f+lastctrl.b)) + ((game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(lastctrl.l+lastctrl.r,(lastctrl.f+lastctrl.b)*.2,0).p) - game.Workspace.CurrentCamera.CoordinateFrame.p))*speed      
                else      
                    bv.velocity = Vector3.new(0,0,0)      
                end      
                bg.cframe = game.Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((ctrl.f+ctrl.b)*50*speed/maxspeed),0,0)
            end
            ctrl = {f = 0, b = 0, l = 0, r = 0}
            lastctrl = {f = 0, b = 0, l = 0, r = 0}
            speed = 0
            bg:Destroy()
            bv:Destroy()
            plr.Character.Humanoid.PlatformStand = false
            game.Players.LocalPlayer.Character.Animate.Disabled = false
            tpwalking = false
        else
            local plr = game.Players.LocalPlayer
            local UpperTorso = plr.Character.UpperTorso
            local flying = true
            local deb = true
            local ctrl = {f = 0, b = 0, l = 0, r = 0}
            local lastctrl = {f = 0, b = 0, l = 0, r = 0}
            local maxspeed = 50
            local speed = 0

            local bg = Instance.new("BodyGyro", UpperTorso)
            bg.P = 9e4
            bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
            bg.cframe = UpperTorso.CFrame
            local bv = Instance.new("BodyVelocity", UpperTorso)
            bv.velocity = Vector3.new(0,0.1,0)
            bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
            if nowe == true then
                plr.Character.Humanoid.PlatformStand = true
            end
            while nowe == true or game:GetService("Players").LocalPlayer.Character.Humanoid.Health == 0 do
                wait()

                if ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0 then      
                    speed = speed+.5+(speed/maxspeed)      
                    if speed > maxspeed then      
                        speed = maxspeed      
                    end      
                elseif not (ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0) and speed ~= 0 then      
                    speed = speed-1      
                    if speed < 0 then      
                        speed = 0      
                    end      
                end      
                if (ctrl.l + ctrl.r) ~= 0 or (ctrl.f + ctrl.b) ~= 0 then      
                    bv.velocity = ((game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (ctrl.f+ctrl.b)) + ((game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(ctrl.l+ctrl.r,(ctrl.f+ctrl.b)*.2,0).p) - game.Workspace.CurrentCamera.CoordinateFrame.p))*speed      
                    lastctrl = {f = ctrl.f, b = ctrl.b, l = ctrl.l, r = ctrl.r}      
                elseif (ctrl.l + ctrl.r) == 0 and (ctrl.f + ctrl.b) == 0 and speed ~= 0 then      
                    bv.velocity = ((game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (lastctrl.f+lastctrl.b)) + ((game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(lastctrl.l+lastctrl.r,(lastctrl.f+lastctrl.b)*.2,0).p) - game.Workspace.CurrentCamera.CoordinateFrame.p))*speed      
                else      
                    bv.velocity = Vector3.new(0,0,0)      
                end      
                bg.cframe = game.Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((ctrl.f+ctrl.b)*50*speed/maxspeed),0,0)
            end
            ctrl = {f = 0, b = 0, l = 0, r = 0}
            lastctrl = {f = 0, b = 0, l = 0, r = 0}
            speed = 0
            bg:Destroy()
            bv:Destroy()
            plr.Character.Humanoid.PlatformStand = false
            game.Players.LocalPlayer.Character.Animate.Disabled = false
            tpwalking = false
        end
    end
end)

-- YOUR ORIGINAL UP/DOWN MOVEMENT CODE (PRESERVED EXACTLY)
local tis
UpButton.MouseButton1Down:Connect(function()
    tis = UpButton.MouseEnter:Connect(function()
        while tis do
            wait()
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0,1,0)
        end
    end)
end)

UpButton.MouseLeave:Connect(function()
    if tis then
        tis:Disconnect()
        tis = nil
    end
end)

local dis
DownButton.MouseButton1Down:Connect(function()
    dis = DownButton.MouseEnter:Connect(function()
        while dis do
            wait()
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0,-1,0)
        end
    end)
end)

DownButton.MouseLeave:Connect(function()
    if dis then
        dis:Disconnect()
        dis = nil
    end
end)

-- YOUR ORIGINAL CHARACTER RESPAWN HANDLER (PRESERVED EXACTLY)
game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function(char)
    wait(0.7)
    game.Players.LocalPlayer.Character.Humanoid.PlatformStand = false
    game.Players.LocalPlayer.Character.Animate.Disabled = false
end)

-- YOUR ORIGINAL SPEED CONTROLS (PRESERVED EXACTLY)
SpeedPlus.MouseButton1Down:Connect(function()
    speeds = speeds + 1
    SpeedValue.Text = speeds
    if nowe == true then
        tpwalking = false
        for i = 1, speeds do
            spawn(function()
                local hb = game:GetService("RunService").Heartbeat
                tpwalking = true      
                local chr = game.Players.LocalPlayer.Character      
                local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")      
                while tpwalking and hb:Wait() and chr and hum and hum.Parent do      
                    if hum.MoveDirection.Magnitude > 0 then      
                        chr:TranslateBy(hum.MoveDirection)      
                    end      
                end      
            end)
        end
    end
end)

SpeedMinus.MouseButton1Down:Connect(function()
    if speeds == 1 then
        SpeedValue.Text = 'cannot be less than 1'
        wait(1)
        SpeedValue.Text = speeds
    else
        speeds = speeds - 1
        SpeedValue.Text = speeds
        if nowe == true then
            tpwalking = false
            for i = 1, speeds do
                spawn(function()
                    local hb = game:GetService("RunService").Heartbeat
                    tpwalking = true
                    local chr = game.Players.LocalPlayer.Character
                    local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")
                    while tpwalking and hb:Wait() and chr and hum and hum.Parent do
                        if hum.MoveDirection.Magnitude > 0 then
                            chr:TranslateBy(hum.MoveDirection)
                        end
                    end
                end)      
            end
        end
    end
end)

-- MODERN GUI WINDOW CONTROLS
CloseButton.MouseButton1Click:Connect(function()
    main:Destroy()
end)

MinimizeButton.MouseButton1Click:Connect(function()
    -- Hide all content elements
    ContentFrame.Visible = false
    RestoreButton.Visible = true
    
    -- Animate main frame to smaller size
    local minimizeTween = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
        Size = UDim2.new(0, 0, 0, 0)
    })
    minimizeTween:Play()
    
    minimizeTween.Completed:Connect(function()
        MainFrame.Visible = false
    end)
end)

RestoreButton.MouseButton1Click:Connect(function()
    RestoreButton.Visible = false
    MainFrame.Visible = true
    ContentFrame.Visible = true
    
    -- Animate main frame back to normal size
    local restoreTween = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 320, 0, 180)
    })
    restoreTween:Play()
end)

-- ADD SIMPLE HOVER EFFECTS FOR MODERN FEEL
local function addHoverEffect(button, hoverColor, originalColor)
    button.MouseEnter:Connect(function()
        if TweenService then
            TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = hoverColor}):Play()
        end
    end)
    
    button.MouseLeave:Connect(function()
        if TweenService then
            TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = originalColor}):Play()
        end
    end)
end

-- Apply hover effects
addHoverEffect(FlyToggle, Color3.fromRGB(100, 185, 255), Color3.fromRGB(85, 170, 255))
addHoverEffect(CloseButton, Color3.fromRGB(255, 100, 100), Color3.fromRGB(255, 85, 85))
addHoverEffect(MinimizeButton, Color3.fromRGB(255, 200, 100), Color3.fromRGB(255, 185, 85))
addHoverEffect(SpeedPlus, Color3.fromRGB(100, 255, 100), Color3.fromRGB(85, 255, 85))
addHoverEffect(SpeedMinus, Color3.fromRGB(255, 100, 100), Color3.fromRGB(255, 85, 85))
addHoverEffect(UpButton, Color3.fromRGB(100, 255, 185), Color3.fromRGB(85, 255, 170))
addHoverEffect(DownButton, Color3.fromRGB(255, 185, 100), Color3.fromRGB(255, 170, 85))
addHoverEffect(RestoreButton, Color3.fromRGB(100, 185, 255), Color3.fromRGB(85, 170, 255))

-- ENTRANCE ANIMATION
MainFrame.Size = UDim2.new(0, 0, 0, 0)
if TweenService then
    local entranceTween = TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 320, 0, 180)
    })
    entranceTween:Play()
end
