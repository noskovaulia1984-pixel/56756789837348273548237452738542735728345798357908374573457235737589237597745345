local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui", PlayerGui)
screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false

local flagColors = {
    Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 165, 0), 
    Color3.fromRGB(255, 255, 0), Color3.fromRGB(0, 128, 0), 
    Color3.fromRGB(0, 0, 255), Color3.fromRGB(128, 0, 128)
}

local function createExtremeFlag()
    -- Используем CanvasGroup для оптимизации отрисовки 6 полос как одного объекта
    local container = Instance.new("CanvasGroup")
    container.Size = UDim2.new(0, 30, 0, 20)
    container.Position = UDim2.new(math.random(), 0, -0.1, 0)
    container.BackgroundTransparency = 1
    container.GroupTransparency = 0
    container.Parent = screenGui
    
    for i = 1, 6 do
        local stripe = Instance.new("Frame", container)
        stripe.Size = UDim2.new(1, 0, 0.166, 0)
        stripe.Position = UDim2.new(0, 0, (i-1)*0.166, 0)
        stripe.BackgroundColor3 = flagColors[i]
        stripe.BorderSizePixel = 0
    end
    
    task.spawn(function()
        local speed = 0.02 + math.random() * 0.03
        while container.Position.Y.Scale < 1.1 do
            container.Position = container.Position + UDim2.new(0, 0, speed, 0)
            RunService.Heartbeat:Wait()
        end
        container:Destroy()
    end)
end

-- Безумная плотность
task.spawn(function()
    while true do
        for i = 1, 200 do 
            createExtremeFlag()
        end
        task.wait(0.005)
    end
end)
