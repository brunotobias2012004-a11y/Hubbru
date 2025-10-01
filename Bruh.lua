local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local savedPosition = nil
local screenGui = script.Parent -- El ScreenGui que creaste

-- Función para crear botones
local function createButton(text, posY)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 120, 0, 40)
    btn.Position = UDim2.new(0, 50, 0, posY)
    btn.Text = text
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 20
    btn.Parent = screenGui
    return btn
end

-- Botones
local tpBtn = createButton("TP", 100)
local tp2Btn = createButton("TP2", 150)
local trasBtn = createButton("TRAS", 200)

-- Guardar posición
tpBtn.MouseButton1Click:Connect(function()
    savedPosition = humanoidRootPart.CFrame
    game.StarterGui:SetCore("SendNotification", {
        Title = "BruHub";
        Text = "📍 Posición guardada!";
        Duration = 2;
    })
end)

-- Teleport a posición guardada
tp2Btn.MouseButton1Click:Connect(function()
    if savedPosition then
        humanoidRootPart.CFrame = savedPosition
        game.StarterGui:SetCore("SendNotification", {
            Title = "BruHub";
            Text = "✅ Teletransportado!";
            Duration = 2;
        })
    else
        game.StarterGui:SetCore("SendNotification", {
            Title = "BruHub";
            Text = "⚠️ No guardaste posición!";
            Duration = 2;
        })
    end
end)

-- Atravesar paredes
trasBtn.MouseButton1Click:Connect(function()
    for _, part in pairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not part.CanCollide
        end
    end
    game.StarterGui:SetCore("SendNotification", {
        Title = "BruHub";
        Text = "🚪 Traspasar activado/desactivado!";
        Duration = 2;
    })
end)
