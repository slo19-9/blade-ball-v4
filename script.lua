if game.PlaceId~=13772394625 then return warn("Blade Ball only") end
local P,RS,R,U=game:GetService("Players"),game:GetService("ReplicatedStorage"),game:GetService("RunService"),game:GetService("UserInputService")
local lp=P.LocalPlayer
local rem=RS:WaitForChild("Remotes",10)
local parry=rem and rem:WaitForChild("ParryButtonPress",10)
local C={p=false,t=0.18,o=0.02,d=0.55,s=3,g=0.03,me=true,ab=false,esp=false,ln=false}
local SW,SWs,EM,EMs,AB,ABs={},{},{},{},{},{}
local R2={}
local acc=Color3.fromRGB(160,90,255)
local function mk(c,pr,pa) local o=Instance.new(c) for k,v in pairs(pr) do o[k]=v end o.Parent=pa return o end
local function cr(o,r) mk("UICorner",{CornerRadius=UDim.new(0,r)},o) end
local function fr(pats,ex) for _,o in ipairs(RS:GetDescendants()) do if o:IsA("RemoteEvent") or o:IsA("RemoteFunction") then local n=o.Name:lower() local sk=false if ex then for _,e in ipairs(ex) do if n:find(e) then sk=true break end end end if not sk then for _,x in ipairs(pats) do if n:find(x) then return o end end end end end
local function res() R2.sw=fr({"equipsword","swordskin"},{"abilitybutton"}) R2.em=fr({"emote","dance"},{"abilitybutton"}) R2.ab=fr({"equipabilit"},{"abilitybutton"}) R2.bt=fr({"abilitybutton"}) end
local function col(pats,arr,seen) for _,o in ipairs(RS:GetDescendants()) do if o:IsA("Folder") then local n=o.Name:lower() for _,x in ipairs(pats) do if n:find(x) then for _,c in ipairs(o:GetChildren()) do if #arr<600 and not seen[c.Name] then seen[c.Name]=true arr[#arr+1]=c.Name end end break end end end end end
local function fire(r,...) if not r then return end local ok=pcall(function() r:FireServer(...) end) if not ok then pcall(function() r:InvokeServer(...) end) end end
local function rt() local c=lp.Character return c and c:FindFirstChild("HumanoidRootPart") end
local h=(gethui and gethui())or lp:WaitForChild("PlayerGui")
local sg=mk("ScreenGui",{Name="VH",ResetOnSpawn=false,IgnoreGuiInset=true},h)
local m=mk("Frame",{Size=UDim2.new(0,300,0,400),Position=UDim2.new(0,60,0,100),BackgroundColor3=Color3.fromRGB(18,16,26)},sg) cr(m,10)
local bar=mk("Frame",{Size=UDim2.new(1,0,0,30),BackgroundColor3=Color3.fromRGB(28,25,40)},m) cr(bar,10)
mk("TextLabel",{Text="VENICE HUB",Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Font=Enum.Font.GothamBlack,TextSize=13,TextColor3=Color3.new(1,1,1)},bar)
local body=mk("Frame",{Size=UDim2.new(1,-16,1,-42),Position=UDim2.new(0,8,0,36),BackgroundTransparency=1},m)
local list=mk("ScrollingFrame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ScrollBarThickness=3,CanvasSize=UDim2.new()},body)
list.AutomaticCanvasSize=Enum.AutomaticSize.Y
local y=0
local function row(hh) local f2=mk("Frame",{Size=UDim2.new(1,-6,0,hh),Position=UDim2.new(0,0,0,y),BackgroundColor3=Color3.fromRGB(30,27,42)},list) cr(f2,6) y=y+hh+4 return f2 end
local function lbl(t) local l=mk("TextLabel",{Text=t,Size=UDim2.new(1,-6,0,18),Position=UDim2.new(0,0,0,y),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=acc,TextXAlignment=Enum.TextXAlignment.Left},list) y=y+22 return l end
local function tog(t,dv,cb) local f2=row(30) mk("TextLabel",{Text=t,Size=UDim2.new(1,-50,1,0),Position=UDim2.new(0,8,0,0),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=12,TextColor3=Color3.new(1,1,1),TextXAlignment=Enum.TextXAlignment.Left},f2) local b=mk("TextButton",{Text="",Size=UDim2.new(0,36,0,18),Position=UDim2.new(1,-44,0,6),BackgroundColor3=dv and acc or Color3.fromRGB(50,46,62)},f2) cr(b,9) local on=dv b.Activated:Connect(function() on=not on b.BackgroundColor3=on and acc or Color3.fromRGB(50,46,62) cb(on) end) end
local function sld(t,mn,mx,ic,dv,cb) local f2=row(38) mk("TextLabel",{Text=t,Size=UDim2.new(1,-60,0,16),Position=UDim2.new(0,8,0,2),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=11,TextColor3=Color3.new(1,1,1)},f2) local tr=mk("Frame",{Size=UDim2.new(1,-16,0,6),Position=UDim2.new(0,8,0,26),BackgroundColor3=Color3.fromRGB(48,44,60)},f2) cr(tr,3) local fl=mk("Frame",{Size=UDim2.new((dv-mn)/(mx-mn),0,1,0),BackgroundColor3=acc},tr) cr(fl,3) local hit=mk("TextButton",{Text="",Size=UDim2.new(1,0,1,14),Position=UDim2.new(0,0,0,-4),BackgroundTransparency=1},tr) local hd=false local function go(x) local v=math.clamp(math.round((mn+((x-tr.AbsolutePosition.X)/tr.AbsoluteSize.X)*(mx-mn))/ic)*ic,mn,mx) fl.Size=UDim2.new((v-mn)/(mx-mn),0,1,0) cb(v) end hit.InputBegan:Connect(function(i) hd=true go(i.Position.X) end) U.InputChanged:Connect(function(i) if hd and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then go(i.Position.X) end end) U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then hd=false end end) end
local function btn(t,cb) local f2=row(30) local b=mk("TextButton",{Text=t,Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12},f2) b.Activated:Connect(cb) end
lbl("AUTO PARRY")
tog("Auto Parry",false,function(v) C.p=v end)
sld("Parry window",0.05,0.6,0.01,0.18,function(v) C.t=v end)
sld("Spam count",1,6,1,3,function(v) C.s=v end)
sld("Spam gap",0.01,0.1,0.01,0.03,function(v) C.g=v end)
sld("Ping offset",0,0.12,0.01,0.02,function(v) C.o=v end)
sld("Direction filter",0.2,0.95,0.05,0.55,function(v) C.d=v end)
tog("Only balls aimed at me",true,function(v) C.me=v end)
tog("Auto Ability",false,function(v) C.ab=v end)
lbl("UNLOCK")
local st=lbl("0 items")
btn("Scan catalog",function() table.clear(SW) table.clear(SWs) table.clear(EM) table.clear(EMs) table.clear(AB) table.clear(ABs) col({"sword","blade"},SW,SWs) col({"emote","dance"},EM,EMs) col({"abilit"},AB,ABs) st.Text=#SW.." / "..#EM.." / "..#AB end)
btn("Unlock all swords",function() if not R2.sw then res() end for i,n in ipairs(SW) do fire(R2.sw,n) if i%20==0 then task.wait(0.2) end end end)
btn("Unlock all emotes",function() if not R2.em then res() end for i,n in ipairs(EM) do fire(R2.em,n) if i%20==0 then task.wait(0.2) end end end)
btn("Unlock all abilities",function() if not R2.ab then res() end for i,n in ipairs(AB) do fire(R2.ab,n) if i%10==0 then task.wait(0.2) end end end)
lbl("VISUAL")
tog("Ball glow",false,function(v) C.esp=v end)
tog("Ball path line",false,function(v) C.ln=v end)
btn("Clear visuals",function() for _,o in ipairs(workspace:GetDescendants()) do if o.Name=="VH" then o:Destroy() end end end)
local dr,ds,sp
bar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=true ds=i.Position sp=m.Position end end)
U.InputChanged:Connect(function(i) if dr and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local dd=i.Position-ds m.Position=UDim2.new(sp.X.Scale,sp.X.Offset+dd.X,sp.Y.Scale,sp.Y.Offset+dd.Y) end end)
U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=false end end)
local function tta(b,r) local rl=b.Position-r.Position local v=b.AssemblyLinearVelocity if v.Magnitude<5 then return 1e9 end local c=-rl:Dot(v.Unit) if c<=0 then return 1e9 end return rl.Magnitude/c end
local lb,la=0,0
R.Heartbeat:Connect(function()
local r=rt() if not r then return end
local f=workspace:FindFirstChild("Balls") if not f then return end
local bst,bt=nil,1e9
for _,b in ipairs(f:GetChildren()) do if b:IsA("BasePart") then if C.esp and not b:FindFirstChild("VH") then local hl=Instance.new("Highlight") hl.Name="VH" hl.FillColor=Color3.fromRGB(255,60,80) hl.Parent=b end local t=tta(b,r) if t<bt then bst,bt=b,t end end end
if not bst then return end
local v=bst.AssemblyLinearVelocity
local ok=v.Magnitude>0 and (r.Position-bst.Position).Unit:Dot(v.Unit)>=C.d
if C.p and ((not C.me) or ok) and bt<=(C.t+C.o) and tick()-lb>0.14 then lb=tick() local sn,gp=C.s,C.g task.spawn(function() for _=1,sn do if parry then pcall(function() parry:FireServer() end) end task.wait(gp) end end) end
if C.ab and bt<=0.5 and tick()-la>0.6 then la=tick() if not R2.bt then res() end if R2.bt then pcall(function() R2.bt:FireServer() end) end end
end)
local ls={}
R.RenderStepped:Connect(function()
if not C.ln then for b,l in pairs(ls) do pcall(function() l:Remove() end) end table.clear(ls) return end
local f=workspace:FindFirstChild("Balls") if not f then return end
local r=rt()
for _,b in ipairs(f:GetChildren()) do if b:IsA("BasePart") and not ls[b] and Drawing then local o,l=pcall(function() local d=Drawing.new("Line") d.Thickness=2 d.Color=Color3.fromRGB(255,80,100) d.Transparency=1 return d end) if o then ls[b]=l end end end
for b,l in pairs(ls) do if b.Parent and r then l.From=b.Position l.To=r.Position l.Visible=true else pcall(function() l:Remove() end) ls[b]=nil end end
end)
res()
