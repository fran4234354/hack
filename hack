-- Script de Menú Emergente para Roblox
-- Cargado desde GitHub con loadstring

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Variables globales
local speedEnabled = false
local invisibilityEnabled = false
local currentSpeed = 16

-- Crear ScreenGui principal
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MenuEmergente"
screenGui.Parent = player.PlayerGui

-- Crear Frame principal
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 200)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

-- Crear título
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
title.Text = "Roblox Menu"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.SourceSansBold
title.Parent = mainFrame

-- Crear botón de velocidad
local speedButton = Instance.new("TextButton")
speedButton.Name = "SpeedButton"
speedButton.Size = UDim2.new(0.8, 0, 0, 30)
speedButton.Position = UDim2.new(0.1, 0, 0, 50)
speedButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
speedButton.Text = "Speed: OFF"
speedButton.TextColor3 = Color3.fromRGB(255, 255, 255)
speedButton.TextScaled = true
speedButton.Font = Enum.Font.SourceSans
speedButton.Parent = mainFrame

-- Crear botón de invisibilidad
local invisButton = Instance.new("TextButton")
invisButton.Name = "InvisButton"
invisButton.Size = UDim2.new(0.8, 0, 0, 30)
invisButton.Position = UDim2.new(0.1, 0, 0, 90)
invisButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
invisButton.Text = "Invisibility: OFF"
invisButton.TextColor3 = Color3.fromRGB(255, 255, 255)
invisButton.TextScaled = true
invisButton.Font = Enum.Font.SourceSans
invisButton.Parent = mainFrame

-- Función para toggle velocidad
local function toggleSpeed()
    speedEnabled = not speedEnabled
    if speedEnabled then
        speedButton.Text = "Speed: ON"
        speedButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        player.Character.Humanoid.WalkSpeed = 50
    else
        speedButton.Text = "Speed: OFF"
        speedButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
        player.Character.Humanoid.WalkSpeed = 16
    end
end

-- Función para toggle invisibilidad
local function toggleInvisibility()
    invisibilityEnabled = not invisibilityEnabled
    if invisibilityEnabled then
        invisButton.Text = "Invisibility: ON"
        invisButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        for _, part in pairs(player.Character:GetChildren()) do
            if part:IsA("BasePart") then
                part.Transparency = 0.5
            end
        end
    else
        invisButton.Text = "Invisibility: OFF"
        invisButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
        for _, part in pairs(player.Character:GetChildren()) do
            if part:IsA("BasePart") then
                part.Transparency = 0
            end
        end
    end
end

-- Conectar eventos
speedButton.MouseButton1Click:Connect(toggleSpeed)
invisButton.MouseButton1Click:Connect(toggleInvisibility)

-- Función para cerrar menú
local function closeMenu()
    screenGui:Destroy()
end

-- Botón de cerrar
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 20, 0, 20)
closeButton.Position = UDim2.new(1, -25, 0, 5)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.SourceSansBold
closeButton.Parent = mainFrame

closeButton.MouseButton1Click:Connect(closeMenu)
