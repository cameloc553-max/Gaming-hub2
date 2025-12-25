-- AutoClicker Blade World | Turbo sem travar celular!
-- cameloc553-max

local sg = Instance.new("ScreenGui", (gethui and gethui()) or game.CoreGui)
sg.Name = "BWAutoClickerMenu"

local frame = Instance.new("Frame", sg)
frame.Size = UDim2.new(0, 310, 0, 115)
frame.Position = UDim2.new(0.5, -155, 0, 310)
frame.BackgroundColor3 = Color3.fromRGB(28,28,40)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true

local UICorner = Instance.new("UICorner", frame)
UICorner.CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,30)
title.Position = UDim2.new(0,0,0,0)
title.BackgroundTransparency = 1
title.Text = "AutoClicker Blade World"
title.TextColor3 = Color3.fromRGB(101,184,255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold

local status = Instance.new("TextLabel", frame)
status.Size = UDim2.new(1,-20,0,22)
status.Position = UDim2.new(0,10,0,38)
status.BackgroundTransparency = 1
status.Text = "Status: Desativado"
status.TextColor3 = Color3.fromRGB(155,180,210)
status.TextSize = 14
status.Font = Enum.Font.Gotham

local ativarBtn = Instance.new("TextButton", frame)
ativarBtn.Size = UDim2.new(0, 115, 0, 32)
ativarBtn.Position = UDim2.new(0, 23, 0, 72)
ativarBtn.BackgroundColor3 = Color3.fromRGB(60,130,220)
ativarBtn.Text = "ATIVAR"
ativarBtn.TextColor3 = Color3.fromRGB(255,255,255)
ativarBtn.TextSize = 16
ativarBtn.Font = Enum.Font.GothamBold
local CornerA = Instance.new("UICorner", ativarBtn); CornerA.CornerRadius = UDim.new(0,7)

local desativarBtn = Instance.new("TextButton", frame)
desativarBtn.Size = UDim2.new(0, 115, 0, 32)
desativarBtn.Position = UDim2.new(0, 170, 0, 72)
desativarBtn.BackgroundColor3 = Color3.fromRGB(100,30,50)
desativarBtn.Text = "DESATIVAR"
desativarBtn.TextColor3 = Color3.fromRGB(255,255,255)
desativarBtn.TextSize = 16
desativarBtn.Font = Enum.Font.GothamBold
local CornerD = Instance.new("UICorner", desativarBtn); CornerD.CornerRadius = UDim.new(0,7)

-- Lógica segura de autoclick
local farming = false
local farmThread

ativarBtn.MouseButton1Click:Connect(function()
    if not farming then
        farming = true
        status.Text = "Status: Ativado"
        farmThread = coroutine.create(function()
            local vu = game:GetService("VirtualUser")
            while farming do
                vu:Button1Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
                vu:Button1Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
                task.wait(0.01) -- ~100 cliques por segundo, rápido e não trava o celular!
            end
        end)
        coroutine.resume(farmThread)
    end
end)

desativarBtn.MouseButton1Click:Connect(function()
    if farming then
        farming = false
        status.Text = "Status: Desativado"
    end
end)
