local L,S,U=game.Players.LocalPlayer,game:GetService("RunService"),game:GetService("UserInputService")
local G={E=false,H=false,B=false,K=false,SA=false,GE=false}
local GS=Instance.new("ScreenGui",L.PlayerGui)GS.ResetOnSpawn=false
local M=Instance.new("Frame",GS)M.Size,M.Position,M.BackgroundColor3,M.Visible,M.Active,M.Draggable=UDim2.new(0,210,0,340),UDim2.new(0.5,-105,0.5,-170),Color3.fromRGB(10,10,12),false,true,true
Instance.new("UICorner",M)
local Tl=Instance.new("TextLabel",M)Tl.Size,Tl.Text,Tl.TextColor3,Tl.BackgroundColor3=UDim2.new(1,0,0,35),"AWESOME HUB [AC]",Color3.fromRGB(0,180,255),Color3.fromRGB(15,15,25)
local Sc=Instance.new("ScrollingFrame",M)Sc.Size,Sc.Position,Sc.CanvasSize,Sc.BackgroundTransparency=UDim2.new(1,0,1,-40),UDim2.new(0,0,0,40),UDim2.new(0,0,0,500),1
local function BT(n,k,c)
local b=Instance.new("TextButton",Sc)b.Size,b.Position=UDim2.new(0.9,0,0,35),UDim2.new(0.05,0,0,(#Sc:GetChildren()-1)*40)
b.Text,b.BackgroundColor3,b.TextColor3=n..(k and": OFF"or""),Color3.fromRGB(25,25,35),Color3.new(1,1,1)
Instance.new("UICorner",b)
b.MouseButton1Click:Connect(function()if k then G[k]=not G[k]b.Text=n..(G[k] and": ON"or": OFF")b.BackgroundColor3=G[k] and Color3.fromRGB(0,120,255)or Color3.fromRGB(25,25,35)end c(G[k])end)
end
local T=Instance.new("TextButton",GS)T.Size,T.Position,T.Text,T.Draggable,T.Active=UDim2.new(0,55,0,55),UDim2.new(0.1,0,0.1,0),"AC",true,true
T.BackgroundColor3,T.TextColor3,T.TextSize=Color3.fromRGB(5,5,10),Color3.fromRGB(0,180,255),20
Instance.new("UICorner",T).CornerRadius=UDim.new(1,0)T.MouseButton1Click:Connect(function()M.Visible=not M.Visible end)
BT("ESP Roles","E",function(s)spawn(function()while G.E do for _,v in pairs(game.Players:GetPlayers()) do if v~=L and v.Character then local h=v.Character:FindFirstChild("Highlight") or Instance.new("Highlight",v.Character)local m=v.Backpack:FindFirstChild("Knife") or v.Character:FindFirstChild("Knife")local sh=v.Backpack:FindFirstChild("Gun") or v.Character:FindFirstChild("Gun")h.FillColor=m and Color3.new(1,0,0) or (sh and Color3.new(0,0,1) or Color3.new(0,1,0))end end task.wait(1)end end)end)
BT("Hitbox Expander","H",function(s)S.RenderStepped:Connect(function()if G.H then for _,v in pairs(game.Players:GetPlayers()) do if v~=L and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then local r=v.Character.HumanoidRootPart r.Size,r.Transparency,r.CanCollide=Vector3.new(10,10,10),0.8,false end end else for _,v in pairs(game.Players:GetPlayers()) do if v.Character and v.Character:FindFirstChild("HumanoidRootPart") then v.Character.HumanoidRootPart.Size,v.Character.HumanoidRootPart.CanCollide=Vector3.new(2,2,1),true end end end end)end)
BT("Knife Silent Aim","K",function(s)spawn(function()while G.K do task.wait()local k=L.Character:FindFirstChild("Knife")if k and k:FindFirstChild("Throw") then for _,v in pairs(game.Players:GetPlayers()) do if v~=L and v.Character and (v.Character.HumanoidRootPart.Position-L.Character.HumanoidRootPart.Position).Magnitude<35 then k.Throw:FireServer(v.Character.HumanoidRootPart.Position)end end end end end)end)
BT("Gun Silent Aim","SA",function(s)spawn(function()while G.SA do task.wait()local g=L.Character:FindFirstChild("Gun")if g then for _,v in pairs(game.Players:GetPlayers()) do if v.Character and (v.Backpack:FindFirstChild("Knife") or v.Character:FindFirstChild("Knife")) then g.Shoot:FireServer(v.Character.HumanoidRootPart.Position)end end end end end)end)
BT("Grab Gun (Safe)",nil,function()if L.Backpack:FindFirstChild("Knife") or L.Character:FindFirstChild("Knife") then return end local d=workspace:FindFirstChild("GunDrop") or workspace:FindFirstChild("Pickup")if d then L.Character.HumanoidRootPart.CFrame=d:IsA("BasePart") and d.CFrame or d:FindFirstChildWhichIsA("BasePart").CFrame end end)BT("Auto TP on Throw","B",function(s)_G.AutoTP=s end)
workspace.ChildAdded:Connect(function(o)if _G.AutoTP and o.Name:find("Bomb") then task.wait()o.CFrame=L.Character.HumanoidRootPart.CFrame-Vector3.new(0,3,0)L.Character.Humanoid.Jump=true end end)
local BC=Instance.new("TextButton",GS)BC.Size,BC.Position,BC.Text,BC.Draggable,BC.Active=UDim2.new(0,75,0,45),UDim2.new(0.8,0,0.5,0),"CLUTCH",true,true BC.BackgroundColor3,BC.TextColor3=Color3.fromRGB(0,100,200),Color3.new(1,1,1)Instance.new("UICorner",BC)BC.MouseButton1Click:Connect(function()local b=L.Backpack:FindFirstChildWhichIsA("Tool") or L.Character:FindFirstChildWhichIsA("Tool")if b then L.Character.Humanoid:EquipTool(b)task.wait(0.01)b:Activate()end end)
