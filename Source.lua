-- M7nk Ultimate GUI + Speed + Freeze
local P = game.Players.LocalPlayer
local W = game.Workspace
local R = game:GetService("RunService")
local C = P.Character or P.CharacterAdded:Wait()
local H = C:WaitForChild("Humanoid")
local RPart = C:WaitForChild("HumanoidRootPart")

-- 1. بناء الواجهة
local Gui = Instance.new("ScreenGui", P:WaitForChild("PlayerGui"))
local Main = Instance.new("Frame", Gui); Main.Size = UDim2.new(0, 200, 0, 250); Main.Position = UDim2.new(0.2, 0, 0.5, 0); Main.BackgroundColor3 = Color3.fromRGB(30,30,30); Main.Draggable = true; Main.Visible = false
local Toggle = Instance.new("TextButton", Gui); Toggle.Size = UDim2.new(0, 50, 0, 50); Toggle.Position = UDim2.new(0.1, 0, 0.5, 0); Toggle.Text = "M7nk"; Toggle.BackgroundColor3 = Color3.fromRGB(0,100,50); Toggle.Draggable = true
Toggle.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

-- 2. الأزرار
local Enabled = false
local SpeedEnabled = false
local FreezeEnabled = false

local ActivateBtn = Instance.new("TextButton", Main); ActivateBtn.Size = UDim2.new(0.9, 0, 0.2, 0); ActivateBtn.Position = UDim2.new(0.05, 0, 0.05, 0); ActivateBtn.Text = "Activate All"
ActivateBtn.MouseButton1Click:Connect(function() Enabled = not Enabled; ActivateBtn.Text = Enabled and "Deactivate All" or "Activate All" end)

local SpeedBtn = Instance.new("TextButton", Main); SpeedBtn.Size = UDim2.new(0.9, 0, 0.2, 0); SpeedBtn.Position = UDim2.new(0.05, 0, 0.3, 0); SpeedBtn.Text = "Speed: OFF"
SpeedBtn.MouseButton1Click:Connect(function() SpeedEnabled = not SpeedEnabled; H.WalkSpeed = SpeedEnabled and 100 or 16; SpeedBtn.Text = SpeedEnabled and "Speed: ON" or "Speed: OFF" end)

local FreezeBtn = Instance.new("TextButton", Main); FreezeBtn.Size = UDim2.new(0.9, 0, 0.2, 0); FreezeBtn.Position = UDim2.new(0.05, 0, 0.55, 0); FreezeBtn.Text = "Freeze: OFF"
FreezeBtn.MouseButton1Click:Connect(function() FreezeEnabled = not FreezeEnabled; FreezeBtn.Text = FreezeEnabled and "Freeze: ON" or "Freeze: OFF" end)

-- 3. الميزات (اللوب الأساسي)
R.Heartbeat:Connect(function()
    if not Enabled then return end
    
    -- حماية
    H.Health = H.MaxHealth
    
    for _,v in pairs(W:GetDescendants()) do
        if v:IsA("Model") and v ~= C and v:FindFirstChild("Humanoid") and v.PrimaryPart then
            local dist = (v.PrimaryPart.Position - RPart.Position).Magnitude
            
            -- تجميد الوحوش
            if FreezeEnabled and dist < 50 then
                v.Humanoid.WalkSpeed = 0
            elseif not FreezeEnabled and dist < 50 then
                v.Humanoid.WalkSpeed = 16 -- يرجع طبيعي إذا طفيت التجميد
            end
            
            -- قتل تلقائي
            if dist < 30 then v.Humanoid.Health = 0 end
        end
        
        -- تجميع موارد
        if v:IsA("BasePart") and (v.Position - RPart.Position).Magnitude < 50 then
            if v.Name:lower():find("wood") or v.Name:lower():find("iron") or v.Name:lower():find("food") then v.CFrame = RPart.CFrame end
        end
    end
end)

print("M7nk Ultimate GUI [Speed + Freeze] Ready! 🗿🦾")
