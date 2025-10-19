local player = game.Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local run_service = game:GetService("RunService")
local A = "DStep"
local B = "GPlat"
local H = 200 
local S = nil
local U = nil
local D = false 
local h = 0 

local C = Instance.new("ScreenGui")
C.Name = "DesyncActivationGui"
C.Parent = PlayerGui

local T = Instance.new("TextButton")
T.Name = "ActivateDesyncButton"
T.Size = UDim2.new(0, 150, 0, 50)
T.Position = UDim2.new(0.8, -75, 0.9, -25) 
T.TextColor3 = Color3.fromRGB(255, 255, 255)
T.Text = "DESYNC"
T.Font = Enum.Font.SourceSansBold
T.TextSize = 20
T.Parent = C

local function R(dt)
 h = h + dt * 0.1 
 if h >= 1 then
  h = 0
 end
 T.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
end

run_service:BindToRenderStep("RStep", Enum.RenderPriority.Camera.Value + 1, R)

local function cln()
 local p = workspace:FindFirstChild(B)
 if p then
  p:Destroy()
 end
end

local function crt(pos)
 local p = Instance.new("Part")
 p.Name = B
 p.Size = Vector3.new(20, 1, 20)
 p.Position = pos
 p.Anchored = true
 p.CanCollide = true
 p.Transparency = 1 
 p.Parent = workspace
 return p
end

local function loop()
 if not D or not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then return end

 local HRP = player.Character.HumanoidRootPart
 if not HRP then return end

 pcall(function()
  HRP.CFrame = CFrame.new(U)
 end)

 HRP.CFrame = CFrame.new(S)
end

local function start(char)
 if D then return end 

 local HRP = char:WaitForChild("HumanoidRootPart", 5)
 if not HRP then return end

 cln()

 D = true 
 T.Text = "ACTIVE (2S)"

 S = HRP.CFrame.Position
 U = S - Vector3.new(0, H, 0)

 local p = crt(U)

 HRP.CFrame = p.CFrame * CFrame.new(0, HRP.Size.Y / 2 + p.Size.Y / 2, 0)

 wait(2)

 HRP.CFrame = CFrame.new(S)

 run_service:BindToRenderStep(A, Enum.RenderPriority.Heartbeat.Value, loop)

 T.Text = "DESYNC ACTIVE"
end

T.MouseButton1Click:Connect(function()
 if not D then
  start(player.Character or player.CharacterAdded:Wait())
 end
end)

player.CharacterAdded:Connect(function(char)
 if D then
  if run_service:IsBound(A) then
   run_service:UnbindFromRenderStep(A)
  end
  D = false
  T.Text = "DESYNC"

  wait(0.5) 
  start(char)
 end
end)
