-- CLIMAX HUB V2.0 BETA | BY VICTOR (BLACK2K)
-- NOVIDADES: PAINEL ARRASTÁVEL + WALL CHECK + EQUIP CHECK

local P = game:GetService("Players")
local LP = P.LocalPlayer
local RS = game:GetService("RunService")
local CG = game:GetService("CoreGui")
local Camera = workspace.CurrentCamera
local Mouse = LP:GetMouse()

-- Deleta versão anterior para não bugar
if CG:FindFirstChild("CLIMAX_V2_BETA") then CG.CLIMAX_V2_BETA:Destroy() end

local AimbotActive = false

-- Interface Principal
local G = Instance.new("ScreenGui", CG)
G.Name = "CLIMAX_V2_BETA"

local F = Instance.new("Frame", G)
F.Size = UDim2.new(0, 220, 0, 180)
F.Position = UDim2.new(0.5, -110, 0.5, -90)
F.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
F.BorderSizePixel = 0
F.Active = true
F.Draggable = true -- Deixa o painel arrastável

local Corner = Instance.new("UICorner", F)
Corner.CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel", F)
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Text = "CLIMAX V2 BETA"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundColor3 = Color3.fromRGB(120, 0, 255)
Instance.new("UICorner", Title)

-- Botão Aimbot (Com as melhorias pedidas pelo Space e Josinete)
local B1 = Instance.new("TextButton", F)
B1.Size = UDim2.new(0.9, 0, 0, 45)
B1.Position = UDim2.new(0.05, 0, 0.3, 0)
B1.Text = "AIMBOT (WALL CHECK): OFF"
B1.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
B1.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", B1)

B1.MouseButton1Click:Connect(function()
    AimbotActive = not AimbotActive
    B1.Text = "AIMBOT (WALL CHECK): " .. (AimbotActive and "ON" or "OFF")
    B1.BackgroundColor3 = AimbotActive and Color3.fromRGB(120, 0, 255) or Color3.fromRGB(40, 40, 40)
end)

local Aviso = Instance.new("TextLabel", F)
Aviso.Size = UDim2.new(1, 0, 0, 20)
Aviso.Position = UDim2.new(0, 0, 0.8, 0)
Aviso.Text = "Somente com arma na mão"
Aviso.TextColor3 = Color3.fromRGB(200, 200, 200)
Aviso.BackgroundTransparency = 1
Aviso.TextSize = 12

-- Função de Visibilidade (Wall Check)
local function isVisible(part)
    local char = LP.Character
    if not char then return false end
    local ray = Ray.new(Camera.CFrame.Position, (part.Position - Camera.CFrame.Position).unit * 500)
    local hit = workspace:FindPartOnRayWithIgnoreList(ray, {char, part.Parent, workspace.CurrentCamera})
    return hit == nil
end

-- Loop de Mira
RS.RenderStepped:Connect(function()
    if AimbotActive and LP.Character and LP.Character:FindFirstChildOfClass("Tool") then
        local target = nil
        local dist = 150
        
        for _, v in pairs(P:GetPlayers()) do
            if v ~= LP and v.Character and v.Character:FindFirstChild("Head") and v.Team ~= LP.Team then
                local head = v.Character.Head
                local pos, onScreen = Camera:WorldToViewportPoint(head.Position)
                
                if onScreen and isVisible(head) then
                    local mag = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                    if mag < dist then
                        target = head
                        dist = mag
                    end
                end
            end
        end
        if target then
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, target.Position), 0.15)
        end
    end
end)

print("CLIMAX V2 BETA CARREGADA!")
