
-- função para ativar/desativar noclip
local noclipPlayers = {}

local function toggleNoclip(player)
    if noclipPlayers[player.UserId] then
        noclipPlayers[player.UserId] = nil
        print(player.Name .. " desativou noclip!")
    else
        noclipPlayers[player.UserId] = true
        print(player.Name .. " ativou noclip!")
    end
end

-- Loop que desativa colisões se noclip estiver ativo
game:GetService("RunService").Stepped:Connect(function()
    for _, player in ipairs(Players:GetPlayers()) do
        if noclipPlayers[player.UserId] and player.Character then
            for _, part in ipairs(player.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- Função para processar comandos
local function onChatted(player, msg)
    if not isAdmin(player) then return end

    msg = string.lower(msg)

    if msg == "!speed" then
        player.Character.Humanoid.WalkSpeed = 60
        print(player.Name .. " ativou velocidade aumentada!")
        
    elseif msg == "!jump" then
        player.Character.Humanoid.JumpPower = 150
        print(player.Name .. " ativou super pulo!")

    elseif msg == "!heal" then
        player.Character.Humanoid.Health = player.Character.Humanoid.MaxHealth
        print(player.Name .. " se curou completamente!")

    elseif msg == "!fly" then
        local humanoidRootPart = player.Character:WaitForChild("HumanoidRootPart")
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Velocity = Vector3.new(0,50,0)
        bodyVelocity.Parent = humanoidRootPart
        print(player.Name .. " está voando!")

    elseif msg == "!noclip" then
        toggleNoclip(player)
    end
end

-- Conectar evento
Players.PlayerAdded:Connect(function(player)
    player.Chatted:Connect(function(msg)
        onChatted(player, msg)
    end)
end)
