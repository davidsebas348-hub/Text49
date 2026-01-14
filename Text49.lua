local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

-- Verificar juego correcto
if game.PlaceId ~= 80692223709267 then return end

local TOOL_NAME = "FusionCoil"

local function giveFusionCoil()
    local backpack = player:WaitForChild("Backpack")
    local char = player.Character or player.CharacterAdded:Wait()

    local toolFolder = ReplicatedStorage:FindFirstChild("TemporaryToolFolder") or ReplicatedStorage.Tools
    local tool = toolFolder:FindFirstChild(TOOL_NAME)
    if tool then
        if backpack:FindFirstChild(TOOL_NAME) then
            backpack:FindFirstChild(TOOL_NAME):Destroy()
        end

        local clone = tool:Clone()
        clone.Parent = backpack

        -- Equip/Uneq effect vacío porque no hay simulación
        clone.Equipped:Connect(function() end)
        clone.Unequipped:Connect(function() end)
    end
end

-- Dar FusionCoil al cargar
giveFusionCoil()
player.CharacterAdded:Connect(function()
    task.wait(0.01)
    giveFusionCoil()
end)
