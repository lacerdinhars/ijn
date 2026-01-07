-- DIVISIONAL NINJA V18 (ULTIMATE LOOSE MAGNET)
-- LIMPO | SEM CÍRCULO | SEM TRAVAS

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- CONFIGURAÇÃO IGUAL AO VÍDEO
local Suavidade = 0.16 -- Força do imã (Quanto maior, mais gruda)
local RaioInvisivel = 85 -- Só ativa quando a mira está perto

local function GetTarget()
    local target = nil
    local dist = RaioInvisivel

    for _, p in pairs(Players:GetPlayers()) do
        -- SÓ MIRA EM INIMIGOS VIVOS (Ignora aliados e você mesmo)
        if p ~= LocalPlayer and p.Team ~= LocalPlayer.Team and p.Character and p.Character:FindFirstChild("Head") and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
            local pos, onScreen = Camera:WorldToViewportPoint(p.Character.Head.Position)
            if onScreen then
                local mag = (Vector2.new(Mouse.X, Mouse.Y) - Vector2.new(pos.X, pos.Y)).Magnitude
                if mag < dist then
                    target = pos
                    dist = mag
                end
            end
        end
    end
    return target
end

RunService.RenderStepped:Connect(function()
    local target = GetTarget()
    if target then
        local mousePos = Vector2.new(Mouse.X, Mouse.Y)
        local moveX = (target.X - mousePos.X) * Suavidade
        local moveY = (target.Y - mousePos.Y) * Suavidade
        
        -- ESSA FUNÇÃO É O QUE FAZ O IMÃ FUNCIONAR SEM TRAVAR A CÂMERA
        if mousemoverel then
            mousemoverel(moveX, moveY)
        else
            -- Backup caso o executor não tenha mousemoverel
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, Camera:ViewportPointToRay(target.X, target.Y).Direction * 100 + Camera.CFrame.Position), Suavidade)
        end
    end
end)

-- Tecla V: ESP Discreto (Apenas contorno)
local Esp = false
Mouse.KeyDown:Connect(function(k)
    if k:lower() == "v" then
        Esp = not Esp
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                if Esp then
                    local h = p.Character:FindFirstChild("V18") or Instance.new("Highlight", p.Character)
                    h.Name = "V18"
                    h.FillTransparency = 1
                    h.OutlineColor = (p.Team == LocalPlayer.Team) and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
                else
                    if p.Character:FindFirstChild("V18") then p.Character.V18:Destroy() end
                end
            end
        end
    end
end)
