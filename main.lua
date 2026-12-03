-- ==========================================
-- DANDY'S WORLD MOBILE SCRIPT (DW. XX)
-- ==========================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Esperar a que el juego cargue un poco (para pasar desapercibido)
task.wait(3)

-- ==========================================
-- 1. GUI CREATION (Diseño del dibujo)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DW_Menu_Mobile"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Botón flotante (M) para abrir el menú (Así no está siempre visible)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 40, 0, 40)
ToggleBtn.Position = UDim2.new(0, 20, 0, 100)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ToggleBtn.Text = "M"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 20
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleBtn

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 220)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -110)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true 
MainFrame.Parent = ScreenGui
MainFrame.Visible = false

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- ==========================================
-- 2. SIDEBAR (Menú Lateral)
-- ==========================================
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 70, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SidebarCorner = Instance.new("UICorner")
SidebarCorner.CornerRadius = UDim.new(0, 12)
SidebarCorner.Parent = Sidebar

-- ==========================================
-- 3. CONTENT AREA
-- ==========================================
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -70, 1, 0)
ContentArea.Position = UDim2.new(0, 70, 0, 0)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

-- El Título (DW. XX)
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 10, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "DW. XX"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = ContentArea

local Line = Instance.new("Frame")
Line.Size = UDim2.new(1, -20, 0, 2)
Line.Position = UDim2.new(0, 10, 0, 50)
Line.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
Line.BorderSizePixel = 0
Line.Parent = ContentArea

-- Pestañas
local Tab1_Main = Instance.new("Frame")
Tab1_Main.Size = UDim2.new(1, -20, 1, -60)
Tab1_Main.Position = UDim2.new(0, 10, 0, 60)
Tab1_Main.BackgroundTransparency = 1
Tab1_Main.Parent = ContentArea
Tab1_Main.Visible = true

local Tab2_Automation = Instance.new("Frame")
Tab2_Automation.Size = UDim2.new(1, -20, 1, -60)
Tab2_Automation.Position = UDim2.new(0, 10, 0, 60)
Tab2_Automation.BackgroundTransparency = 1
Tab2_Automation.Parent = ContentArea
Tab2_Automation.Visible = false

local Tab3_InstaKill = Instance.new("Frame")
Tab3_InstaKill.Size = UDim2.new(1, -20, 1, -60)
Tab3_InstaKill.Position = UDim2.new(0, 10, 0, 60)
Tab3_InstaKill.BackgroundTransparency = 1
Tab3_InstaKill.Parent = ContentArea
Tab3_InstaKill.Visible = false

-- Botones del Sidebar
local function createTabButton(text, posY, tabToShow)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.8, 0, 0, 40)
    btn.Position = UDim2.new(0.1, 0, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.Parent = Sidebar
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        Tab1_Main.Visible = false
        Tab2_Automation.Visible = false
        Tab3_InstaKill.Visible = false
        tabToShow.Visible = true
    end)
end

createTabButton("1", 20, Tab1_Main)
createTabButton("2", 70, Tab2_Automation)
createTabButton("3", 120, Tab3_InstaKill)

-- ==========================================
-- 4. FUNCIONES
-- ==========================================
local farmActive = false

-- Auto Farm
local function toggleAutoFarm()
    farmActive = not farmActive
    print("Auto Farm: " .. (farmActive and "ON" or "OFF"))
    
    task.spawn(function()
        while farmActive do
            task.wait(1)
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("Humanoid") then
                for _, obj in pairs(workspace:GetDescendants()) do
                    if not farmActive then break end
                    if obj:IsA("BasePart") and (string.find(obj.Name:lower(), "tape") or string.find(obj.Name:lower(), "item") or string.find(obj.Name:lower(), "machine")) then
                        char.Humanoid:MoveTo(obj.Position) 
                        task.wait(2)
                    end
                end
            end
        end
    end)
end

-- Kill Instant (Intentar matar a los Twisteds)
local function killInstant()
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") then
            local name = obj.Name:lower()
            if string.find(name, "twisted") or string.find(name, "monster") then
                local humanoid = obj:FindFirstChildOfClass("Humanoid")
                if humanoid and humanoid.Health > 0 then
                    humanoid.Health = 0 
                end
            end
        end
    end
    print("Kill Instant ejecutado")
end

-- ==========================================
-- 5. CREACIÓN DE BOTONES
-- ==========================================
local function createFunctionButton(parent, text, posY, func)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Position = UDim2.new(0, 0, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    
    btn.MouseButton1Click:Connect(func)
end

-- Pestaña 1: Main (Auto Farm)
createFunctionButton(Tab1_Main, "Auto Farm", 10, toggleAutoFarm)

-- Pestaña 2: Automation (Próximamente)
local autoLabel = Instance.new("TextLabel")
autoLabel.Size = UDim2.new(1, 0, 1, 0)
autoLabel.BackgroundTransparency = 1
autoLabel.Text = "Coming Soon"
autoLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
autoLabel.Font = Enum.Font.Gotham
autoLabel.TextSize = 14
autoLabel.Parent = Tab2_Automation

-- Pestaña 3: Insta Kill
createFunctionButton(Tab3_InstaKill, "Insta Kill", 10, killInstant)

print("DW. XX Cargado")
