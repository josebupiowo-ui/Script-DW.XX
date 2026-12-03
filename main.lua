local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Variables
local flyActive = false
local noclipActive = false

-- ==========================================
-- 1. GUI CREATION (Rounded Corners)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DW_Menu_Mobile"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 200, 0, 260)
MainFrame.Position = UDim2.new(0, 20, 0, 100)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true 
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Title.Text = "DW Mobile"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = Title

-- ==========================================
-- 2. BUTTON FUNCTIONS
-- ==========================================

-- Kill Instant (Auto Die)
local function killInstant()
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.Health = 0
            print("Kill Instant executed.")
        end
    end
end

-- Fly (Mobile Joystick)
local function toggleFly()
    flyActive = not flyActive
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    if flyActive then
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Name = "FlyVelocity"
        bodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = hrp
        
        local bodyGyro = Instance.new("BodyGyro")
        bodyGyro.Name = "FlyGyro"
        bodyGyro.MaxTorque = Vector3.new(100000, 100000, 100000)
        bodyGyro.P = 1000
        bodyGyro.Parent = hrp
        
        RunService.RenderStepped:Connect(function()
            if not flyActive or not char:FindFirstChild("HumanoidRootPart") then return end
            local moveDir = char.Humanoid.MoveDirection
            
            if moveDir.Magnitude > 0 then
                hrp.FlyVelocity.Velocity = moveDir * 60
            else
                hrp.FlyVelocity.Velocity = Vector3.new(0, 0, 0)
            end
            hrp.FlyGyro.CFrame = workspace.CurrentCamera.CFrame
        end)
        print("Fly: ON")
    else
        if hrp:FindFirstChild("FlyVelocity") then hrp.FlyVelocity:Destroy() end
        if hrp:FindFirstChild("FlyGyro") then hrp.FlyGyro:Destroy() end
        print("Fly: OFF")
    end
end

-- Noclip
local function toggleNoclip()
    noclipActive = not noclipActive
    
    RunService.Stepped:Connect(function()
        if noclipActive and LocalPlayer.Character then
            for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                if v:IsA("BasePart") and v.CanCollide then
                    v.CanCollide = false
                end
            end
        end
    end)
    print("Noclip: " .. (noclipActive and "ON" or "OFF"))
end

-- ==========================================
-- 3. BUTTON CREATION
-- ==========================================
local function createButton(text, posY, func)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.Position = UDim2.new(0.05, 0, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.Parent = MainFrame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn
    
    btn.MouseButton1Click:Connect(func)
end

createButton("Kill Instant", 50, killInstant)
createButton("Fly", 100, toggleFly)
createButton("Noclip", 150, toggleNoclip)
createButton("Coming Soon", 200, function() 
    print("Coming Soon") 
end)

print("Mobile Menu Loaded")
