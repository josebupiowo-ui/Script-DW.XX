-- ==========================================
-- DANDY'S WORLD MOBILE SCRIPT (UI REDESIGN)
-- ==========================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Esperar a que el juego cargue
task.wait(5)

-- ==========================================
-- 1. GUI CREATION (Estilo Dibujo)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DW_Menu_Mobile"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Botón para abrir/cerrar el menú (M)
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

-- Ventana Principal
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 220) -- Más ancha para el menú lateral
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
-- 2. SIDEBAR (Menú Lateral Izquierdo)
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
-- 3. CONTENT AREA (Lado Derecho)
-- ==========================================
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -70, 1, 0)
ContentArea.Position = UDim2.new(0, 70, 0, 0)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

-- Título "NAME SCRIPT"
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 10, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "NAME SCRIPT"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = ContentArea

-- Línea separadora
local Line = Instance.new("Frame")
Line.Size = UDim2.new(1, -20, 0, 2)
Line.Position = UDim2.new(0, 10, 0, 50)
Line.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
Line.BorderSizePixel = 0
Line.Parent = ContentArea

-- Contenedores de Pestañas (Ocultos por defecto)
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

-- ==========================================
-- 4. BOTONES DE LAS PESTAÑAS (Sidebar)
-- ==========================================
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
        -- Ocultar todas
        Tab1_Main.Visible = false
        Tab2_Automation.Visible = false
        Tab3_InstaKill.Visible = false
        -- Mostrar la seleccionada
        tabToShow.Visible = true
    end)
end

createTabButton("1", 20, Tab1_Main)
createTabButton("2", 70, Tab2_Automation)
createTabButton("3", 120, Tab3_InstaKill)

-- ==========================================
-- 5. FUNCIONES DEL JUEGO
-- ==========================================
local flyActive = false
local noclipActive = false

local function killInstant()
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char.Humanoid.Health = 0
    end
end

local function toggleNoclip()
    noclipActive = not noclipActive
    task.spawn(function()
        while noclipActive do
            task.wait(0.1)
            if LocalPlayer.Character then
                for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
        end
    end)
end

local function toggleFly()
    flyActive = not flyActive
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    if flyActive then
        local bv = Instance.new("BodyVelocity")
        bv.Name = "FlyV"
        bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        bv.Parent = hrp
        local bg = Instance.new("BodyGyro")
        bg.Name = "FlyG"
        bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        bg.Parent = hrp
        
        RunService.RenderStepped:Connect(function()
            if not flyActive or not char:FindFirstChild("HumanoidRootPart") then return end
            hrp.FlyV.Velocity = char.Humanoid.MoveDirection * 50
            hrp.FlyG.CFrame = workspace.CurrentCamera.CFrame
        end)
    else
        if hrp:FindFirstChild("FlyV") then hrp.FlyV:Destroy() end
        if hrp:FindFirstChild("FlyG") then hrp.FlyG:Destroy() end
    end
end

local function toggleAutoFarm()
    print("Auto Farm encendido")
    -- Aquí va la lógica del farm
end

local function instaKillMonsters()
    -- Intenta matar a los Twisteds
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Humanoid") and obj.Parent ~= LocalPlayer.Character then
            if string.find(obj.Parent.Name:lower(), "twisted") then
                obj.Health = 0
            end
        end
    end
end

-- ==========================================
-- 6. CREACIÓN DE BOTONES EN LAS PESTAÑAS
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

-- Pestaña 1: Main
createFunctionButton(Tab1_Main, "Fly", 10, toggleFly)
createFunctionButton(Tab1_Main, "Noclip", 55, toggleNoclip)
createFunctionButton(Tab1_Main, "Kill Instant", 100, killInstant)

-- Pestaña 2: Automation
createFunctionButton(Tab2_Automation, "Auto Farm", 10, toggleAutoFarm)
createFunctionButton(Tab2_Automation, "Auto TP Elevator", 55, function() print("TP Elevator") end)

-- Pestaña 3: Insta Kill
createFunctionButton(Tab3_InstaKill, "Insta Kill Twisteds", 10, instaKillMonsters)

print("Interfaz cargada correctamente")
