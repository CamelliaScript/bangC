-- TOGGLE C: Animaciones combinadas (R6/R15) + HoldOntoEgg + Laser-Rifle

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local active = false
local mainTrack, hugTrack, rifleTrack

-- Animaciones
local r6AnimId   = "rbxassetid://148840371"   -- animación rápida R6
local r15AnimId  = "rbxassetid://5918726674"  -- animación rápida R15
local hugAnimId  = "rbxassetid://225975820"   -- HoldOntoEgg
local rifleAnimId= "rbxassetid://283545583"   -- Laser-Rifle-Using-Scope

local mainSpeed = 5

-- Detectar si es R15
local function isR15(char)
    return char:FindFirstChild("UpperTorso") ~= nil
end

local function toggle()
    if active then
        if mainTrack then mainTrack:Stop(); mainTrack:Destroy(); mainTrack=nil end
        if hugTrack then hugTrack:Stop(); hugTrack:Destroy(); hugTrack=nil end
        if rifleTrack then rifleTrack:Stop(); rifleTrack:Destroy(); rifleTrack=nil end
        active = false
        warn("Todas las animaciones detenidas")
    else
        -- Animación rápida (R6 o R15)
        local anim = Instance.new("Animation")
        anim.AnimationId = isR15(character) and r15AnimId or r6AnimId
        mainTrack = humanoid:LoadAnimation(anim)
        mainTrack:Play()
        mainTrack:AdjustSpeed(mainSpeed)

        -- HoldOntoEgg
        local hugAnim = Instance.new("Animation")
        hugAnim.AnimationId = hugAnimId
        hugTrack = humanoid:LoadAnimation(hugAnim)
        hugTrack.Priority = Enum.AnimationPriority.Action
        hugTrack.Looped = true
        hugTrack:Play()

        -- Laser-Rifle-Using-Scope
        local rifleAnim = Instance.new("Animation")
        rifleAnim.AnimationId = rifleAnimId
        rifleTrack = humanoid:LoadAnimation(rifleAnim)
        rifleTrack.Priority = Enum.AnimationPriority.Action
        rifleTrack.Looped = true
        rifleTrack:Play()

        active = true
        warn("Todas las animaciones activadas")
    end
end

-- Detectar tecla C
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.C then
        toggle()
    end
end)

-- Reiniciar referencias al morir / reaparecer
player.CharacterAdded:Connect(function(char)
    character = char
    humanoid = char:WaitForChild("Humanoid")
    active = false
    mainTrack, hugTrack, rifleTrack = nil, nil, nil
end)
