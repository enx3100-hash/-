local Players=game:GetService("Players")
local LP=Players.LocalPlayer
local oldGui
pcall(function()
 local hui=(gethui and gethui()) or game:GetService("CoreGui")
 oldGui=hui:FindFirstChild("恩脚本")
 if oldGui then oldGui:Destroy() end
end)
local WindUI=loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local Window=WindUI:CreateWindow({
 Title="恩脚本",
 Icon="zap",
 Author="EN",
 Folder="EnScript",
 Theme="Dark",
 Transparent=true,
 Resizable=true,
 SideBarWidth=170,
 ScrollBarEnabled=true
})
task.spawn(function()
 local Gui,Blur
 local ok,err=pcall(function()
  local TweenService=game:GetService("TweenService")
  local Lighting=game:GetService("Lighting")
  local Info=TweenInfo.new(.85,Enum.EasingStyle.Cubic,Enum.EasingDirection.Out)
  local Parent
  pcall(function() if gethui then Parent=gethui() end end)
  Parent=Parent or game:GetService("CoreGui")

  Gui=Instance.new("ScreenGui")
  Gui.Name="恩脚本开场"
  Gui.IgnoreGuiInset=true
  Gui.ResetOnSpawn=false
  Gui.DisplayOrder=1000000
  Gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
  Gui.Parent=Parent

  local function New(class,props)
   local o=Instance.new(class)
   for k,v in pairs(props) do o[k]=v end
   return o
  end

  local BG=New("Frame",{
   Parent=Gui,
   Size=UDim2.fromScale(1,1),
   BackgroundColor3=Color3.new(0,0,0),
   BackgroundTransparency=1,
   BorderSizePixel=0
  })

  pcall(function()
   Blur=New("BlurEffect",{Parent=Lighting,Size=0})
  end)

  local Box=New("Frame",{
   Parent=Gui,
   AnchorPoint=Vector2.new(.5,.5),
   Position=UDim2.fromScale(.5,.5),
   Size=UDim2.fromOffset(360,115),
   BackgroundTransparency=1
  })

  New("UISizeConstraint",{
   Parent=Box,
   MaxSize=Vector2.new(420,130),
   MinSize=Vector2.new(280,100)
  })

  local Scale=New("UIScale",{Parent=Box,Scale=.92})

  local function Text(value,y,size,color,font)
   local L=New("TextLabel",{
    Parent=Box,
    BackgroundTransparency=1,
    Position=UDim2.new(0,0,0,y),
    Size=UDim2.new(1,0,0,28),
    Text=value,
    TextColor3=color,
    TextSize=size,
    Font=font,
    TextTransparency=1,
    TextXAlignment=Enum.TextXAlignment.Center
   })
   New("UIStroke",{
    Parent=L,
    Color=color,
    Thickness=.5,
    Transparency=1
   })
   return L
  end

  local Face=Text("(◣_◢)",0,17,Color3.fromRGB(225,225,225),Enum.Font.GothamBold)
  local Title=Text("恩脚本已成功加载",35,25,Color3.fromRGB(225,55,55),Enum.Font.GothamBold)
  local Desc=Text("正在启动界面...",75,13,Color3.fromRGB(145,145,145),Enum.Font.Gotham)

  local function Play(obj,props)
   local t=TweenService:Create(obj,Info,props)
   t:Play()
   return t
  end

  Play(BG,{BackgroundTransparency=.42})
  if Blur then Play(Blur,{Size=22}) end
  Play(Scale,{Scale=1})

  for _,v in ipairs({Face,Title,Desc}) do
   Play(v,{TextTransparency=0})
   Play(v.UIStroke,{Transparency=.45})
  end

  task.wait(1.5)

  for _,v in ipairs({Face,Title,Desc}) do
   Play(v,{TextTransparency=1})
   Play(v.UIStroke,{Transparency=1})
  end

  Play(BG,{BackgroundTransparency=1})
  if Blur then Play(Blur,{Size=0}) end
  Play(Scale,{Scale=1.04})

  task.wait(.95)
 end)

 if Gui then pcall(function() Gui:Destroy() end) end
 if Blur then pcall(function() Blur:Destroy() end) end
 if not ok then warn("恩脚本开场动画错误："..tostring(err)) end
end)
local AnnouncementTab=Window:Tab({Title="公告",Icon="megaphone"})
local PlayerTab=Window:Tab({Title="玩家",Icon="user-round"})
local FunTab=Window:Tab({Title="娱乐",Icon="gamepad-2"})
local VCTab=Window:Tab({Title="VC麦",Icon="mic"})
local TeleportTab=Window:Tab({Title="传送",Icon="map-pin"})
local BladeBallTab=Window:Tab({Title="刀刃球",Icon="swords"})
local ChinaTab=Window:Tab({Title="国内脚本",Icon="flag"})
local ForeignDrawTab=Window:Tab({Title="外国绘制",Icon="scan-eye"})
local UIS=game:GetService("UserInputService")
local Stats=game:GetService("Stats")
local MarketplaceService=game:GetService("MarketplaceService")
local fps=0
local frameCount=0
local fpsStart=os.clock()
local RunService=game:GetService("RunService")
RunService.RenderStepped:Connect(function()
 frameCount+=1
 local now=os.clock()
 if now-fpsStart>=1 then
  fps=math.floor(frameCount/(now-fpsStart)+0.5)
  frameCount=0
  fpsStart=now
 end
end)
local function deviceName()
 if UIS.TouchEnabled and not UIS.KeyboardEnabled then return "触屏设备" end
 if UIS.TouchEnabled then return "触屏 + 键盘设备" end
 return "电脑设备"
end
local function membership()
 return tostring(LP.MembershipType):find("Premium") and "Roblox Premium" or "普通会员"
end
local gameName="读取失败"
pcall(function() gameName=MarketplaceService:GetProductInfo(game.PlaceId).Name end)
AnnouncementTab:Section({Title="账户公告 / 当前登录账号"})
local accountCard=AnnouncementTab:Paragraph({Title="账户资料",Desc="正在读取账户信息..."})
local gameCard=AnnouncementTab:Paragraph({Title="游戏与设备",Desc="正在读取游戏信息..."})
local runtimeCard=AnnouncementTab:Paragraph({Title="实时运行状态",Desc="正在读取运行状态..."})
local function refreshAccountInfo()
 local age=tonumber(LP.AccountAge) or 0
 local estimated=os.date("!%Y-%m-%d",os.time()-age*86400)
 local verified="未知"
 pcall(function() verified=LP.HasVerifiedBadge and "已认证" or "未认证" end)
 accountCard:SetDesc(
  "用户名："..LP.Name.."\n显示名称："..LP.DisplayName..
  "\nUserId："..tostring(LP.UserId)..
  "\n账号年龄："..age.." 天"..
  "\n估算注册日期："..estimated..
  "\n会员类型："..membership()..
  "\n认证徽章："..verified
 )
 gameCard:SetDesc(
  "游戏名称："..gameName..
  "\nPlaceId："..tostring(game.PlaceId)..
  "\nGameId："..tostring(game.GameId)..
  "\n服务器人数："..#Players:GetPlayers().." / "..tostring(Players.MaxPlayers)..
  "\n设备："..deviceName()..
  "\n语言："..tostring(LP.LocaleId)
 )
 local ping="读取失败"
 pcall(function() ping=Stats.Network.ServerStatsItem["Data Ping"]:GetValueString() end)
 local char=LP.Character
 local hum=char and char:FindFirstChildOfClass("Humanoid")
 local root=char and char:FindFirstChild("HumanoidRootPart")
 local health=hum and (math.floor(hum.Health).." / "..math.floor(hum.MaxHealth)) or "角色未加载"
 local pos=root and root.Position
 local coords=pos and (math.floor(pos.X)..", "..math.floor(pos.Y)..", "..math.floor(pos.Z)) or "未知"
 runtimeCard:SetDesc(
  "FPS："..tostring(fps)..
  "\nPing："..tostring(ping)..
  "\n生命值："..health..
  "\n移动速度："..(hum and tostring(hum.WalkSpeed) or "未知")..
  "\n跳跃数值："..(hum and tostring(hum.UseJumpPower and hum.JumpPower or hum.JumpHeight) or "未知")..
  "\n当前位置："..coords
 )
end
AnnouncementTab:Button({Title="刷新个人信息",Icon="refresh-cw",Callback=refreshAccountInfo})
refreshAccountInfo()
task.spawn(function()
 while LP.Parent do
  task.wait(2)
  pcall(refreshAccountInfo)
 end
end)
local PairTab=Window:Tab({Title="配人",Icon="users"})
local function RunScript(title,source)
 local fn,err=loadstring(source)
 if not fn then
  warn("[恩脚本] "..title.." 编译失败: "..tostring(err))
  if WindUI.Notify then WindUI:Notify({Title=title,Content="编译失败，请查看执行器日志",Duration=4}) end
  return
 end
 local ok,result=pcall(fn)
 if not ok then
  warn("[恩脚本] "..title.." 执行失败: "..tostring(result))
  if WindUI.Notify then WindUI:Notify({Title=title,Content="执行失败，请查看执行器日志",Duration=4}) end
  return
 end
 if WindUI.Notify then WindUI:Notify({Title=title,Content="已启动",Duration=3}) end
end
local dexCode=[=[
local CoreGui=game:GetService("CoreGui")
local UI
pcall(function() UI=gethui() end)
UI=UI or CoreGui
for _,v in ipairs(UI:GetChildren()) do
 if v.Name=="恩脚本_DexV5" then v:Destroy() end
end
local words={
Workspace="工作区（游戏场景）",Players="玩家列表",CoreGui="核心界面",CorePackages="核心程序包",Lighting="光照设置",MaterialService="材质服务",NetworkClient="网络客户端",PlatformLibraries="平台库",ReplicatedFirst="优先复制资源",ReplicatedStorage="共享资源库",ServerStorage="服务器存储",ServerScriptService="服务器脚本服务",StarterGui="初始界面",StarterPack="初始背包",StarterPlayer="初始玩家",StarterPlayerScripts="玩家初始脚本",StarterCharacterScripts="角色初始脚本",Teams="队伍",SoundService="声音服务",Chat="聊天服务",
Explorer="资源管理器",Properties="属性面板",Data="数据（对象信息）",Behavior="行为（运行设置）",Name="名称",ClassName="对象类型",Parent="所属位置",Source="源码（脚本内容）",LinkedSource="关联源码",Archivable="是否允许复制存档",Disabled="是否禁用",Enabled="是否启用",RunContext="运行位置",Value="数值",Position="位置",Size="大小",Rotation="旋转角度",Transparency="透明度",Anchored="是否固定",CanCollide="是否可以碰撞",Visible="是否显示",DisplayName="显示名称",PrimaryPart="主要零件",AssemblyMass="组合质量",AssemblyLinearVelocity="组合移动速度",AssemblyAngularVelocity="组合旋转速度",Attributes="自定义属性",Tags="标签",
Part="零件",MeshPart="网格零件",Model="模型",Folder="文件夹",Tool="工具",Humanoid="角色控制器",Script="服务器脚本",LocalScript="本地脚本",ModuleScript="模块脚本",RemoteEvent="远程事件",RemoteFunction="远程函数",BindableEvent="绑定事件",BindableFunction="绑定函数",Attachment="附件点",BasePart="基础零件",Sound="声音",Animation="动画",Decal="贴图",Texture="纹理",ScreenGui="屏幕界面",Frame="界面容器",TextLabel="文字标签",TextButton="文字按钮",TextBox="文字输入框",
Insert="插入",Delete="删除",Copy="复制",Paste="粘贴",Duplicate="复制对象",Rename="重命名",Refresh="刷新",Clear="清除",Close="关闭",Open="打开",Cancel="取消",Select="选择",Move="移动",Find="查找",Search="搜索",True="是",False="否",
["Resource Manager"]="资源管理器",["Search Workspace"]="搜索工作区",["Search Properties"]="搜索属性",["Insert Object"]="插入对象",["Add Attribute"]="添加属性",["Add Tag"]="添加标签",["Expand All"]="全部展开",["Collapse All"]="全部折叠"}
local enabled=true
local cache=setmetatable({},{__mode="k"})
local busy=setmetatable({},{__mode="k"})
local watched=setmetatable({},{__mode="k"})
local function convert(s)
 if words[s] then return words[s] end
 return (s:gsub("[%w_]+",function(w) return words[w] or w end))
end
local function translate(obj,prop)
 if not enabled or busy[obj] then return end
 local current
 local ok=pcall(function() current=obj[prop] end)
 if not ok or type(current)~="string" then return end
 local old=cache[obj]
 if old and old[prop]==current then return end
 local result=convert(current)
 if result==current then if old then old[prop]=nil end return end
 cache[obj]=cache[obj] or {}
 cache[obj][prop]=result
 busy[obj]=true
 pcall(function() obj[prop]=result end)
 busy[obj]=nil
end
local function watch(obj)
 if watched[obj] or not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then return end
 watched[obj]=true
 translate(obj,"Text")
 obj:GetPropertyChangedSignal("Text"):Connect(function() translate(obj,"Text") end)
 if obj:IsA("TextBox") then
  translate(obj,"PlaceholderText")
  obj:GetPropertyChangedSignal("PlaceholderText"):Connect(function() translate(obj,"PlaceholderText") end)
 end
end
local roots={CoreGui}
if UI~=CoreGui then table.insert(roots,UI) end
local function scan(root)
 for _,obj in ipairs(root:GetDescendants()) do watch(obj) end
 root.DescendantAdded:Connect(function(obj) task.defer(function() watch(obj) end) end)
end
for _,root in ipairs(roots) do scan(root) end
local gui=Instance.new("ScreenGui")
gui.Name="恩脚本_DexV5"
gui.ResetOnSpawn=false
gui.DisplayOrder=999999
gui.Parent=UI
local b=Instance.new("TextButton")
b.Size=UDim2.fromOffset(165,44)
b.Position=UDim2.new(0,18,0.55,0)
b.BackgroundColor3=Color3.fromRGB(12,25,42)
b.TextColor3=Color3.fromRGB(65,210,255)
b.TextSize=14
b.Text="恩脚本 | 中文锁定 ON"
b.Active=true
b.Draggable=true
b.Parent=gui
Instance.new("UICorner",b).CornerRadius=UDim.new(0,10)
b.MouseButton1Click:Connect(function()
 enabled=not enabled
 b.Text=enabled and "恩脚本 | 中文锁定 ON" or "恩脚本 | 翻译暂停"
 if enabled then for _,root in ipairs(roots) do scan(root) end end
end)
print("恩脚本 DEX 中文增强 V5 已启动")
]=]
local teleportCode=[=[
local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local LP=Players.LocalPlayer
local PG=LP:WaitForChild("PlayerGui")
local old=PG:FindFirstChild("NeonTeleport")
if old then old:Destroy() end
local gui=Instance.new("ScreenGui")
gui.Name="NeonTeleport";gui.ResetOnSpawn=false;gui.IgnoreGuiInset=true;gui.DisplayOrder=999;gui.Parent=PG
local cyan=Color3.fromRGB(35,220,255)
local panel=Instance.new("Frame")
panel.Size=UDim2.fromOffset(340,370);panel.Position=UDim2.new(.5,-170,.5,-185);panel.BackgroundColor3=Color3.fromRGB(12,18,31);panel.BorderSizePixel=0;panel.Parent=gui
Instance.new("UICorner",panel).CornerRadius=UDim.new(0,14)
local stroke=Instance.new("UIStroke",panel);stroke.Color=cyan;stroke.Thickness=1.5
local function label(parent,text,size,pos,color)
 local x=Instance.new("TextLabel");x.BackgroundTransparency=1;x.Text=text;x.Font=Enum.Font.GothamSemibold;x.TextSize=size;x.TextColor3=color or Color3.new(1,1,1);x.Position=pos;x.Size=UDim2.new(1,0,0,24);x.TextXAlignment=Enum.TextXAlignment.Left;x.Parent=parent;return x
end
local function button(parent,text,pos,size)
 local b=Instance.new("TextButton");b.Text=text;b.Font=Enum.Font.GothamSemibold;b.TextSize=13;b.TextColor3=Color3.fromRGB(230,250,255);b.BackgroundColor3=Color3.fromRGB(22,43,62);b.Position=pos;b.Size=size;b.BorderSizePixel=0;b.Parent=parent;Instance.new("UICorner",b).CornerRadius=UDim.new(0,8);local s=Instance.new("UIStroke",b);s.Color=Color3.fromRGB(25,145,180);s.Transparency=.25;return b
end
local function input(parent,hint,pos,size)
 local t=Instance.new("TextBox");t.PlaceholderText=hint;t.Text="";t.ClearTextOnFocus=false;t.Font=Enum.Font.Gotham;t.TextSize=14;t.TextColor3=Color3.new(1,1,1);t.PlaceholderColor3=Color3.fromRGB(130,155,170);t.BackgroundColor3=Color3.fromRGB(20,30,46);t.Position=pos;t.Size=size;t.BorderSizePixel=0;t.Parent=parent;Instance.new("UICorner",t).CornerRadius=UDim.new(0,7);return t
end
local head=Instance.new("Frame");head.Size=UDim2.new(1,0,0,42);head.BackgroundColor3=Color3.fromRGB(17,34,51);head.BorderSizePixel=0;head.Parent=panel;Instance.new("UICorner",head).CornerRadius=UDim.new(0,14)
label(head,"NEON / TELEPORT",14,UDim2.new(0,14,0,9),cyan)
local close=button(head,"—",UDim2.new(1,-42,0,7),UDim2.fromOffset(30,28));close.TextSize=18
local status=label(panel,"● 系统就绪",11,UDim2.new(0,14,0,43),Color3.fromRGB(100,255,170))
local coords={}
for i,v in ipairs({"X","Y","Z"}) do coords[i]=input(panel,v,UDim2.new(0,14+(i-1)*105,0,78),UDim2.fromOffset(98,34)) end
local go=button(panel,"传送到坐标",UDim2.new(0,14,0,120),UDim2.fromOffset(150,34))
local here=button(panel,"读取当前位置",UDim2.new(0,174,0,120),UDim2.fromOffset(152,34))
local pick=button(panel,"点击地图选点：关闭",UDim2.new(0,14,0,163),UDim2.new(1,-28,0,34))
label(panel,"已保存地点（点击名称传送）",12,UDim2.new(0,14,0,205),cyan)
local nameBox=input(panel,"地点名称，例如：出生点",UDim2.new(0,14,0,233),UDim2.fromOffset(196,32))
local save=button(panel,"保存当前位置",UDim2.new(0,218,0,233),UDim2.fromOffset(108,32))
local list=Instance.new("ScrollingFrame");list.Position=UDim2.new(0,14,0,275);list.Size=UDim2.new(1,-28,0,66);list.BackgroundColor3=Color3.fromRGB(15,25,39);list.BorderSizePixel=0;list.ScrollBarThickness=4;list.CanvasSize=UDim2.new();list.Parent=panel;Instance.new("UICorner",list).CornerRadius=UDim.new(0,8)
local layout=Instance.new("UIListLayout",list);layout.Padding=UDim.new(0,4)
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() list.CanvasSize=UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+4) end)
local float=button(gui,"N",UDim2.new(0,18,.5,-24),UDim2.fromOffset(48,48));float.TextSize=20
local function setStatus(text,ok) status.Text="● "..text;status.TextColor3=ok and Color3.fromRGB(100,255,170) or Color3.fromRGB(255,175,95) end
local function root() local c=LP.Character;return c and c:FindFirstChild("HumanoidRootPart"),c and c:FindFirstChildOfClass("Humanoid") end
local function teleport(pos)
 local r,h=root()
 if not r or not h or h.Health<=0 then setStatus("角色未准备好",false);return end
 r.CFrame=CFrame.new(pos+Vector3.new(0,3,0));setStatus(("传送完成：%.1f, %.1f, %.1f"):format(pos.X,pos.Y,pos.Z),true)
end
local function readPos()
 local r=root();if not r then setStatus("找不到角色",false);return end
 for i,n in ipairs({r.Position.X,r.Position.Y,r.Position.Z}) do coords[i].Text=tostring(math.floor(n*10)/10) end
end
here.Activated:Connect(readPos)
go.Activated:Connect(function()
 local n={};for i,t in ipairs(coords) do n[i]=tonumber(t.Text);if not n[i] or n[i]~=n[i] or math.abs(n[i])>1000000 then setStatus("请输入有效的 X / Y / Z",false);return end end
 teleport(Vector3.new(n[1],n[2],n[3]))
end)
local saved={}
local function refresh()
 for _,v in ipairs(list:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
 for i,item in ipairs(saved) do
  local b=button(list,item.name,UDim2.new(),UDim2.new(1,-8,0,27));b.LayoutOrder=i;b.Text=item.name.." | "..math.floor(item.pos.X)..", "..math.floor(item.pos.Y)..", "..math.floor(item.pos.Z);b.Activated:Connect(function() teleport(item.pos) end)
  b.InputBegan:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton2 then table.remove(saved,i);refresh() end end)
 end
end
save.Activated:Connect(function()
 local r=root();if not r then setStatus("找不到角色",false);return end
 if #saved>=20 then setStatus("最多保存20个地点",false);return end
 local name=nameBox.Text:gsub("^%s+",""):gsub("%s+$","");if name=="" then name="地点 "..(#saved+1) end
 for _,it in ipairs(saved) do if it.name==name then setStatus("地点名称已存在",false);return end end
 table.insert(saved,{name=name,pos=r.Position});nameBox.Text="";refresh();setStatus("地点已保存",true)
end)
local selecting=false;local mouse=LP:GetMouse()
pick.Activated:Connect(function() selecting=not selecting;pick.Text=selecting and "点击地图选点：开启" or "点击地图选点：关闭";setStatus(selecting and "请点击地图表面" or "已退出选点",true) end)
mouse.Button1Down:Connect(function()
 if not selecting then return end
 local target=mouse.Target
 if target and target:IsA("BasePart") and not target:IsDescendantOf(LP.Character or gui) then teleport(mouse.Hit.Position);selecting=false;pick.Text="点击地图选点：关闭" end
end)
close.Activated:Connect(function() panel.Visible=false end);float.Activated:Connect(function() panel.Visible=not panel.Visible end)
local function drag(obj,handle)
 local active,start,origin;handle=handle or obj
 handle.InputBegan:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then active=true;start=i.Position;origin=obj.Position;i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then active=false end end) end
 end)
 UIS.InputChanged:Connect(function(i) if active and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-start;obj.Position=UDim2.new(origin.X.Scale,origin.X.Offset+d.X,origin.Y.Scale,origin.Y.Offset+d.Y) end end)
end
drag(panel,head);drag(float)
local function fit()
 local cam=workspace.CurrentCamera;if not cam then return end;local v=cam.ViewportSize;local w=math.min(340,v.X-20);local h=math.min(370,v.Y-30);panel.Size=UDim2.fromOffset(w,h);panel.Position=UDim2.new(.5,-w/2,.5,-h/2)
end
fit();if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit) end
]=]
local watchCode=[=[
local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local LP=Players.LocalPlayer
local Watching=nil
local Buttons={}
local Camera=workspace.CurrentCamera
local CharacterConnection=nil
local Gui=Instance.new("ScreenGui")
Gui.Name="小恩专属监视脚本PLUS";Gui.ResetOnSpawn=false;Gui.DisplayOrder=999;Gui.Parent=LP:WaitForChild("PlayerGui")
local function New(class,props,parent) local o=Instance.new(class);for k,v in pairs(props) do o[k]=v end;o.Parent=parent;return o end
local function Corner(o,r) New("UICorner",{CornerRadius=UDim.new(0,r)},o) end
local Main=New("Frame",{Size=UDim2.fromOffset(440,340),Position=UDim2.new(.5,-220,.5,-170),BackgroundColor3=Color3.fromRGB(13,19,32),BorderSizePixel=0},Gui);Corner(Main,12)
New("UIStroke",{Color=Color3.fromRGB(0,190,255),Thickness=1.5},Main)
New("TextLabel",{Size=UDim2.new(1,-45,0,42),BackgroundTransparency=1,Text="  小恩专属监视脚本 PLUS",TextColor3=Color3.fromRGB(0,220,255),TextSize=14,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},Main)
local Close=New("TextButton",{Size=UDim2.fromOffset(35,32),Position=UDim2.new(1,-39,0,5),Text="×",TextSize=23,TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(170,45,55)},Main);Corner(Close,7)
local Search=New("TextBox",{Position=UDim2.fromOffset(10,48),Size=UDim2.fromOffset(155,32),BackgroundColor3=Color3.fromRGB(25,37,55),TextColor3=Color3.new(1,1,1),PlaceholderText="搜索玩家...",PlaceholderColor3=Color3.fromRGB(130,145,160),Text="",TextSize=12,ClearTextOnFocus=false},Main);Corner(Search,7)
local List=New("ScrollingFrame",{Position=UDim2.fromOffset(10,88),Size=UDim2.new(0,155,1,-98),BackgroundColor3=Color3.fromRGB(20,29,45),BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.new()},Main);Corner(List,8)
local Layout=New("UIListLayout",{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder},List)
local Info=New("Frame",{Position=UDim2.fromOffset(175,48),Size=UDim2.new(1,-185,1,-58),BackgroundColor3=Color3.fromRGB(20,29,45),BorderSizePixel=0},Main);Corner(Info,8)
local Name=New("TextLabel",{Position=UDim2.fromOffset(8,15),Size=UDim2.new(1,-16,0,45),BackgroundTransparency=1,Text="尚未选择玩家",TextColor3=Color3.new(1,1,1),TextSize=15,Font=Enum.Font.GothamBold,TextWrapped=true},Info)
local Status=New("TextLabel",{Position=UDim2.fromOffset(8,63),Size=UDim2.new(1,-16,0,30),BackgroundTransparency=1,Text="状态：等待选择",TextColor3=Color3.fromRGB(0,220,180),TextSize=12},Info)
local function Button(text,pos,size,color) local b=New("TextButton",{Position=pos,Size=size,Text=text,TextSize=12,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),BackgroundColor3=color or Color3.fromRGB(0,105,145),BorderSizePixel=0},Info);Corner(b,7);return b end
local Prev=Button("上一个",UDim2.fromOffset(8,112),UDim2.new(.46,-10,0,36))
local Next=Button("下一个",UDim2.new(.54,2,0,112),UDim2.new(.46,-10,0,36))
local Stop=Button("停止监视 / 恢复自己",UDim2.fromOffset(8,160),UDim2.new(1,-16,0,38),Color3.fromRGB(160,55,65))
local Count=New("TextLabel",{Position=UDim2.fromOffset(8,215),Size=UDim2.new(1,-16,0,28),BackgroundTransparency=1,Text="玩家数量：0",TextColor3=Color3.fromRGB(0,200,255),TextSize=12},Info)
local Float=New("TextButton",{Size=UDim2.fromOffset(48,48),Position=UDim2.fromOffset(15,180),Text="PLUS",TextSize=11,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(0,115,170),Visible=false},Gui);Corner(Float,24)
local function Restore()
 Watching=nil;if CharacterConnection then CharacterConnection:Disconnect();CharacterConnection=nil end
 Camera=workspace.CurrentCamera;local char=LP.Character;local hum=char and char:FindFirstChildOfClass("Humanoid")
 if hum then Camera.CameraType=Enum.CameraType.Custom;Camera.CameraSubject=hum end
 Name.Text="尚未选择玩家";Status.Text="状态：等待选择"
end
local function ApplyCamera(p)
 if Watching~=p or not p.Parent then return end
 Camera=workspace.CurrentCamera;local char=p.Character;local hum=char and char:FindFirstChildOfClass("Humanoid")
 if hum then Camera.CameraType=Enum.CameraType.Custom;Camera.CameraSubject=hum;Status.Text=hum.Health>0 and "状态：存活" or "状态：已死亡" else Status.Text="状态：等待角色重生" end
end
local function Watch(p)
 if not p or p==LP then return end
 if CharacterConnection then CharacterConnection:Disconnect();CharacterConnection=nil end
 Watching=p;Name.Text=p.Name.."（"..p.DisplayName.."）"
 CharacterConnection=p.CharacterAdded:Connect(function() task.wait(.3);ApplyCamera(p) end);ApplyCamera(p)
end
local function GetTargets()
 local result={};for _,p in ipairs(Players:GetPlayers()) do if p~=LP then table.insert(result,p) end end
 table.sort(result,function(a,b) return a.Name:lower()<b.Name:lower() end);return result
end
local function Refresh()
 for _,v in ipairs(Buttons) do v:Destroy() end;table.clear(Buttons)
 local targets=GetTargets();local keyword=Search.Text:lower()
 for i,p in ipairs(targets) do
  local full=(p.Name.." "..p.DisplayName):lower()
  if keyword=="" or string.find(full,keyword,1,true) then
   local item=New("Frame",{Size=UDim2.new(1,-10,0,44),BackgroundColor3=Color3.fromRGB(25,38,55),BorderSizePixel=0,LayoutOrder=i},List);Corner(item,6)
   local avatar=New("ImageLabel",{Position=UDim2.fromOffset(4,4),Size=UDim2.fromOffset(36,36),BackgroundTransparency=1,Image=""},item);Corner(avatar,18)
   local b=New("TextButton",{Position=UDim2.fromOffset(44,0),Size=UDim2.new(1,-46,1,0),BackgroundTransparency=1,Text=p.Name.."（"..p.DisplayName.."）",TextColor3=Color3.new(1,1,1),TextSize=10,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},item)
   b.MouseButton1Click:Connect(function() Watch(p) end);table.insert(Buttons,item)
   task.spawn(function() local ok,url=pcall(function() return Players:GetUserThumbnailAsync(p.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end);if ok and avatar.Parent then avatar.Image=url end end)
  end
 end
 List.CanvasSize=UDim2.fromOffset(0,Layout.AbsoluteContentSize.Y+8);Count.Text="玩家数量："..#targets
end
local function MoveTarget(step)
 local targets=GetTargets();if #targets==0 then Restore();return end
 local index=table.find(targets,Watching) or 0;index=((index-1+step)%#targets)+1;Watch(targets[index])
end
Prev.MouseButton1Click:Connect(function() MoveTarget(-1) end);Next.MouseButton1Click:Connect(function() MoveTarget(1) end);Stop.MouseButton1Click:Connect(Restore)
Close.MouseButton1Click:Connect(function() Main.Visible=false;Float.Visible=true end);Float.MouseButton1Click:Connect(function() Main.Visible=true;Float.Visible=false end)
Search:GetPropertyChangedSignal("Text"):Connect(Refresh);Players.PlayerAdded:Connect(Refresh)
Players.PlayerRemoving:Connect(function(p) if Watching==p then Restore() end;task.defer(Refresh) end)
LP.CharacterAdded:Connect(function() task.wait(.5);if not Watching then Restore() end end)
Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() List.CanvasSize=UDim2.fromOffset(0,Layout.AbsoluteContentSize.Y+8) end)
local function MakeDraggable(target,handle)
 local dragging=false;local start,pos
 handle.InputBegan:Connect(function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=true;start=input.Position;pos=target.Position end end)
 UIS.InputChanged:Connect(function(input) if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then local d=input.Position-start;target.Position=UDim2.new(pos.X.Scale,pos.X.Offset+d.X,pos.Y.Scale,pos.Y.Offset+d.Y) end end)
 UIS.InputEnded:Connect(function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=false end end)
end
MakeDraggable(Main,Main);MakeDraggable(Float,Float)
task.spawn(function() while Gui.Parent do task.wait(.5);if Watching then if not Watching.Parent then Restore() else ApplyCamera(Watching) end end end end)
Refresh()
]=]
local consoleCode=[=[
local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local CoreGui=game:GetService("CoreGui")
local Player=Players.LocalPlayer
pcall(function() local Old=CoreGui:FindFirstChild("DeltaLuaConsole");if Old then Old:Destroy() end end)
local Gui=Instance.new("ScreenGui");Gui.Name="DeltaLuaConsole";Gui.ResetOnSpawn=false;Gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
pcall(function() Gui.Parent=CoreGui end);if not Gui.Parent then Gui.Parent=Player:WaitForChild("PlayerGui") end
local Main=Instance.new("Frame");Main.Size=UDim2.new(0,430,0,420);Main.Position=UDim2.new(.5,-215,.5,-210);Main.BackgroundColor3=Color3.fromRGB(18,18,23);Main.BorderSizePixel=0;Main.Visible=true;Main.Parent=Gui
Instance.new("UICorner",Main).CornerRadius=UDim.new(0,12);local MainStroke=Instance.new("UIStroke",Main);MainStroke.Color=Color3.fromRGB(75,75,90);MainStroke.Thickness=1
local Header=Instance.new("Frame");Header.Size=UDim2.new(1,0,0,45);Header.BackgroundColor3=Color3.fromRGB(28,28,35);Header.BorderSizePixel=0;Header.Parent=Main;Instance.new("UICorner",Header).CornerRadius=UDim.new(0,12)
local Title=Instance.new("TextLabel");Title.Size=UDim2.new(1,-60,1,0);Title.Position=UDim2.new(0,15,0,0);Title.BackgroundTransparency=1;Title.Text="⌨  Delta Lua Console";Title.TextColor3=Color3.new(1,1,1);Title.TextSize=16;Title.Font=Enum.Font.GothamBold;Title.TextXAlignment=Enum.TextXAlignment.Left;Title.Parent=Header
local Close=Instance.new("TextButton");Close.Size=UDim2.new(0,35,0,35);Close.Position=UDim2.new(1,-42,0,5);Close.BackgroundColor3=Color3.fromRGB(48,48,57);Close.Text="×";Close.TextColor3=Color3.fromRGB(255,100,100);Close.TextSize=23;Close.Font=Enum.Font.GothamBold;Close.Parent=Header;Instance.new("UICorner",Close).CornerRadius=UDim.new(0,8)
local CodeBox=Instance.new("TextBox");CodeBox.Size=UDim2.new(1,-30,0,125);CodeBox.Position=UDim2.new(0,15,0,60);CodeBox.BackgroundColor3=Color3.fromRGB(9,9,12);CodeBox.BorderSizePixel=0;CodeBox.ClearTextOnFocus=false;CodeBox.MultiLine=true;CodeBox.TextWrapped=false;CodeBox.TextXAlignment=Enum.TextXAlignment.Left;CodeBox.TextYAlignment=Enum.TextYAlignment.Top;CodeBox.Font=Enum.Font.Code;CodeBox.TextSize=14;CodeBox.TextColor3=Color3.fromRGB(220,220,225);CodeBox.PlaceholderText="-- 在这里输入 Luau 代码";CodeBox.PlaceholderColor3=Color3.fromRGB(100,100,110);CodeBox.Text="";CodeBox.Parent=Main;Instance.new("UICorner",CodeBox).CornerRadius=UDim.new(0,8)
local CodePadding=Instance.new("UIPadding");CodePadding.PaddingLeft=UDim.new(0,10);CodePadding.PaddingRight=UDim.new(0,10);CodePadding.PaddingTop=UDim.new(0,8);CodePadding.Parent=CodeBox
local Execute=Instance.new("TextButton");Execute.Size=UDim2.new(.48,-5,0,38);Execute.Position=UDim2.new(0,15,0,195);Execute.BackgroundColor3=Color3.fromRGB(55,150,90);Execute.Text="▶  执行";Execute.TextColor3=Color3.new(1,1,1);Execute.TextSize=14;Execute.Font=Enum.Font.GothamBold;Execute.Parent=Main;Instance.new("UICorner",Execute).CornerRadius=UDim.new(0,8)
local Clear=Instance.new("TextButton");Clear.Size=UDim2.new(.48,-5,0,38);Clear.Position=UDim2.new(.52,0,0,195);Clear.BackgroundColor3=Color3.fromRGB(55,55,65);Clear.Text="🧹  一键清空";Clear.TextColor3=Color3.new(1,1,1);Clear.TextSize=14;Clear.Font=Enum.Font.GothamBold;Clear.Parent=Main;Instance.new("UICorner",Clear).CornerRadius=UDim.new(0,8)
local OutputTitle=Instance.new("TextLabel");OutputTitle.Size=UDim2.new(1,-30,0,25);OutputTitle.Position=UDim2.new(0,15,0,240);OutputTitle.BackgroundTransparency=1;OutputTitle.Text="输出日志";OutputTitle.TextColor3=Color3.fromarent=Main;Instance.new("UICorner",Output).CornerRadius=UDim.new(0,8)
local LogLayout=Instance.new("UIListLayout");LogLayout.Padding=UDim.new(0,3);LogLayout.SortOrder=Enum.SortOrder.LayoutOrder;LogLayout.Parent=Output
local LogPadding=Instance.new("UIPadding");LogPadding.PaddingTop=UDim.new(0,8);LogPadding.PaddingLeft=UDim.new(0,8);LogPadding.PaddingRight=UDim.new(0,8);LogPadding.Parent=Output
local function AddLog(Text,Error)
 local Label=Instance.new("TextLabel");Label.Size=UDim2.new(1,-5,0,20);Label.AutomaticSize=Enum.AutomaticSize.Y;Label.BackgroundTransparency=1;Label.Text=tostring(Text);Label.TextWrapped=true;Label.TextXAlignment=Enum.TextXAlignment.Left;Label.TextYAlignment=Enum.TextYAlignment.Top;Label.Font=Enum.Font.Code;Label.TextSize=13;Label.TextColor3=Error and Color3.fromRGB(255,90,90) or Color3.fromRGB(210,210,215);Label.Parent=Output
 task.defer(function() Output.CanvasSize=UDim2.new(0,0,0,LogLayout.AbsoluteContentSize.Y+15);Output.CanvasPosition=Vector2.new(0,math.max(0,Output.CanvasSize.Y.Offset)) end)
end
local function ExecuteCode(Source)
 if not Source or Source:match("^%s*$") then AddLog("没有输入代码",true);return end
 AddLog("> 执行代码")
 if type(loadstring)~="function" then AddLog("当前环境不支持 loadstring",true);return end
 local Func,CompileError=loadstring(Source);if not Func then AddLog("编译错误: "..tostring(CompileError),true);return end
 local Success,Result=pcall(Func);if Success then if Result~=nil then AddLog("返回值: "..tostring(Result)) end;AddLog("✓ 执行成功") else AddLog("运行错误: "..tostring(Result),true) end
end
Execute.MouseButton1Click:Connect(function() ExecuteCode(CodeBox.Text) end)
Clear.MouseButton1Click:Connect(function() CodeBox.Text="";for _,Child in ipairs(Output:GetChildren()) do if Child:IsA("TextLabel") then Child:Destroy() end end;Output.CanvasSize=UDim2.new(0,0,0,0);Output.CanvasPosition=Vector2.new(0,0) end)
local Float=Instance.new("TextButton");Float.Name="ConsoleFloat";Float.Size=UDim2.new(0,58,0,58);Float.Position=UDim2.new(1,-72,0,120);Float.BackgroundColor3=Color3.fromRGB(30,30,38);Float.Text="⌨";Float.TextColor3=Color3.new(1,1,1);Float.TextSize=24;Float.Font=Enum.Font.GothamBold;Float.Parent=Gui;Instance.new("UICorner",Float).CornerRadius=UDim.new(1,0)
local FloatStroke=Instance.new("UIStroke",Float);FloatStroke.Color=Color3.fromRGB(90,90,110);FloatStroke.Thickness=2
Float.MouseButton1Click:Connect(function() Main.Visible=not Main.Visible end)
local MainDragging,MainDragStart,MainStartPos=false,nil,nil
Header.InputBegan:Connect(function(Input) if Input.UserInputType==Enum.UserInputType.MouseButton1 or Input.UserInputType==Enum.UserInputType.Touch then MainDragging=true;MainDragStart=Input.Position;MainStartPos=Main.Position end end)
UIS.InputChanged:Connect(function(Input) if MainDragging and (Input.UserInputType==Enum.UserInputType.MouseMovement or Input.UserInputType==Enum.UserInputType.Touch) then local Delta=Input.Position-MainDragStart;Main.Position=UDim2.new(MainStartPos.X.Scale,MainStartPos.X.Offset+Delta.X,MainStartPos.Y.Scale,MainStartPos.Y.Offset+Delta.Y) end end)
UIS.InputEnded:Connect(function(Input) if Input.UserInputType==Enum.UserInputType.MouseButton1 or Input.UserInputType==Enum.UserInputType.Touch then MainDragging=false end end)
local FloatDragging,FloatDragStart,FloatStartPos=false,nil,nil
Float.InputBegan:Connect(function(Input) if Input.UserInputType==Enum.UserInputType.MouseButton1 or Input.UserInputType==Enum.UserInputType.Touch then FloatDragging=true;FloatDragStart=Input.Position;FloatStartPos=Float.Position end end)
UIS.InputChanged:Connect(function(Input) if FloatDragging and (Input.UserInputType==Enum.UserInputType.MouseMovement or Input.UserInputType==Enum.UserInputType.Touch) then local Delta=Input.Position-FloatDragStart;Float.Position=UDim2.new(FloatStartPos.X.Scale,FloatStartPos.X.Offset+Delta.X,FloatStartPos.Y.Scale,FloatStartPos.Y.Offset+Delta.Y) end end)
UIS.InputEnded:Connect(function(Input) if Input.UserInputType==Enum.UserInputType.MouseButton1 or Input.UserInputType==Enum.UserInputType.Touch then FloatDragging=false end end)
Close.MouseButton1Click:Connect(function() Main.Visible=false end)
local function ResizeUI()
 local Camera=workspace.CurrentCamera;if not Camera then return end;local Size=Camera.ViewportSize
 if Size.X<600 then Main.Size=UDim2.new(.90,0,0,420);Main.Position=UDim2.new(.05,0,.5,-210)
 else Main.Size=UDim2.new(0,430,0,420);Main.Position=UDim2.new(.5,-215,.5,-210) end
end
ResizeUI();workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(ResizeUI)
AddLog("Delta Lua Console V2");AddLog("控制台启动成功");AddLog("输入代码后点击「执行」")
]=]
local RunService=game:GetService("RunService")
local Speed=16
local Jump=50
local SpeedOn=false
local JumpOn=false
local Hum
local OldSpeed=16
local OldJump=50
local Connection
local function GetHum()
 local C=LP.Character
 return C and C:FindFirstChildOfClass("Humanoid")
end
local function Apply()
 Hum=GetHum()
 if not Hum then return end
 if SpeedOn then Hum.WalkSpeed=Speed end
 if JumpOn then
  if Hum.UseJumpPower then Hum.JumpPower=Jump else Hum.JumpHeight=Jump end
 end
end
local function StartMonitor()
 if Connection then return end
 Connection=RunService.Heartbeat:Connect(function()
  if SpeedOn or JumpOn then Apply() else
   Connection:Disconnect()
   Connection=nil
  end
 end)
end
local function StopMonitor()
 if Connection then Connection:Disconnect();Connection=nil end
end
Hum=GetHum()
if Hum then
 OldSpeed=Hum.WalkSpeed
 OldJump=Hum.UseJumpPower and Hum.JumpPower or Hum.JumpHeight
end
PlayerTab:Section({Title="移动速度"})
PlayerTab:Toggle({
 Title="持续移动速度",
 Value=false,
 Callback=function(v)
  SpeedOn=v
  if v then Apply();StartMonitor()
  else
   Hum=GetHum()
   if Hum then Hum.WalkSpeed=OldSpeed end
   if not JumpOn then StopMonitor() end
  end
 end
})
PlayerTab:Slider({
 Title="移动速度数值",
 Value={Min=16,Max=150,Default=16},
 Step=1,
 Callback=function(v)
  Speed=tonumber(v) or Speed
  if SpeedOn then Apply() end
 end
})
PlayerTab:Section({Title="跳跃设置"})
PlayerTab:Input({
 Title="输入跳跃数值",
 Placeholder="例如：100",
 Callback=function(v)
  local n=tonumber(v)
  if n and n>=0 and n<=500 then
   Jump=n
   if JumpOn then Apply() end
  end
 end
})
PlayerTab:Toggle({
 Title="持续跳跃高度",
 Value=false,
 Callback=function(v)
  JumpOn=v
  if v then Apply();StartMonitor()
  else
   Hum=GetHum()
   if Hum then
    if Hum.UseJumpPower then Hum.JumpPower=OldJump else Hum.JumpHeight=OldJump end
   end
   if not SpeedOn then StopMonitor() end
  end
 end
})
PlayerTab:Button({
 Title="恢复默认",
 Callback=function()
  SpeedOn=false;JumpOn=false;Speed=16;Jump=50
  Hum=GetHum()
  if Hum then
   Hum.WalkSpeed=OldSpeed
   if Hum.UseJumpPower then Hum.JumpPower=OldJump else Hum.JumpHeight=OldJump end
  end
  StopMonitor()
 end
})
local FlySpeed=55
local Flying=false
local FlyBV,FlyBG,FlyConnection
local FlyGui
local function StopFly()
 Flying=false
 if FlyConnection then FlyConnection:Disconnect();FlyConnection=nil end
 if FlyBV then FlyBV:Destroy();FlyBV=nil end
 if FlyBG then FlyBG:Destroy();FlyBG=nil end
 local h=GetHum();if h then h.PlatformStand=false end
end
local function StartFly()
 local char=LP.Character
 local root=char and char:FindFirstChild("HumanoidRootPart")
 local hum=char and char:FindFirstChildOfClass("Humanoid")
 if not root or not hum then return false end
 StopFly();Flying=true;hum.PlatformStand=true
 FlyBV=Instance.new("BodyVelocity");FlyBV.MaxForce=Vector3.new(1e9,1e9,1e9);FlyBV.Velocity=Vector3.zero;FlyBV.Parent=root
 FlyBG=Instance.new("BodyGyro");FlyBG.MaxTorque=Vector3.new(1e9,1e9,1e9);FlyBG.P=9e4;FlyBG.CFrame=root.CFrame;FlyBG.Parent=root
 FlyConnection=RunService.RenderStepped:Connect(function()
  if not Flying or not root.Parent or not hum.Parent then StopFly();return end
  local cam=workspace.CurrentCamera
  if not cam then return end
  local look=cam.CFrame.LookVector
  local right=cam.CFrame.RightVector
  local move=hum.MoveDirection
  local flatLook=Vector3.new(look.X,0,look.Z)
  local flatRight=Vector3.new(right.X,0,right.Z)
  if flatLook.Magnitude>0.001 then flatLook=flatLook.Unit end
  if flatRight.Magnitude>0.001 then flatRight=flatRight.Unit end
  local forward=move:Dot(flatLook)
  local side=move:Dot(flatRight)
  local direction=look*forward+right*side
  if direction.Magnitude>1 then direction=direction.Unit end
  FlyBV.Velocity=direction*FlySpeed
  FlyBG.CFrame=cam.CFrame
 end)
 return true
end
local function OpenFlyPanel()
 local pg=LP:WaitForChild("PlayerGui")
 local old=pg:FindFirstChild("恩脚本_飞行控制")
 if old then old:Destroy() end
 FlyGui=Instance.new("ScreenGui");FlyGui.Name="恩脚本_飞行控制";FlyGui.ResetOnSpawn=false;FlyGui.DisplayOrder=99999;FlyGui.Parent=pg
 local panel=Instance.new("Frame");panel.Size=UDim2.fromOffset(218,126);panel.Position=UDim2.new(.5,-109,.62,-63);panel.BackgroundColor3=Color3.fromRGB(30,32,36);panel.BorderSizePixel=0;panel.Parent=FlyGui
 Instance.new("UICorner",panel).CornerRadius=UDim.new(0,8)
 local stroke=Instance.new("UIStroke",panel);stroke.Color=Color3.fromRGB(75,80,88);stroke.Thickness=1;stroke.Transparency=.35
 local top=Instance.new("Frame");top.Size=UDim2.new(1,0,0,32);top.BackgroundColor3=Color3.fromRGB(38,40,45);top.BorderSizePixel=0;top.Parent=panel
 Instance.new("UICorner",top).CornerRadius=UDim.new(0,8)
 local title=Instance.new("TextLabel");title.Size=UDim2.new(1,-42,1,0);title.Position=UDim2.fromOffset(11,0);title.BackgroundTransparency=1;title.Text="自由飞行";title.TextColor3=Color3.fromRGB(238,240,243);title.Font=Enum.Font.GothamMedium;title.TextSize=13;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=top
 local close=Instance.new("TextButton");close.Size=UDim2.fromOffset(28,26);close.Position=UDim2.new(1,-32,0,3);close.BackgroundTransparency=1;close.Text="×";close.TextColor3=Color3.fromRGB(185,189,196);close.Font=Enum.Font.Gotham;close.TextSize=20;close.Parent=top
 local status=Instance.new("TextLabel");status.Size=UDim2.new(1,-22,0,19);status.Position=UDim2.fromOffset(11,39);status.BackgroundTransparency=1;status.TextColor3=Color3.fromRGB(190,194,201);status.Font=Enum.Font.Gotham;status.TextSize=11;status.TextXAlignment=Enum.TextXAlignment.Left;status.Parent=panel
 local function refresh()
  status.Text=(Flying and "飞行中" or "已停止").."    速度："..FlySpeed
  status.TextColor3=Flying and Color3.fromRGB(116,205,153) or Color3.fromRGB(190,194,201)
 end
 local function btn(txt,x,w,accent)
  local b=Instance.new("TextButton");b.Size=UDim2.fromOffset(w,32);b.Position=UDim2.fromOffset(x,67);b.BackgroundColor3=accent and Color3.fromRGB(55,112,170) or Color3.fromRGB(52,55,61);b.BorderSizePixel=0;b.Text=txt;b.TextColor3=Color3.fromRGB(245,246,248);b.Font=Enum.Font.GothamMedium;b.TextSize=12;b.Parent=panel;Instance.new("UICorner",b).CornerRadius=UDim.new(0,6);return b
 end
 local toggle=btn("开启",11,91,true)
 toggle.MouseButton1Click:Connect(function()
  if Flying then StopFly();toggle.Text="开启" else
   if StartFly() then toggle.Text="停止" else status.Text="角色尚未准备好" end
  end
  refresh()
 end)
 btn("－",110,29,false).MouseButton1Click:Connect(function() FlySpeed=math.clamp(FlySpeed-5,10,200);refresh() end)
 btn("＋",145,29,false).MouseButton1Click:Connect(function() FlySpeed=math.clamp(FlySpeed+5,10,200);refresh() end)
 btn("关闭",180,27,false).MouseButton1Click:Connect(function() StopFly();FlyGui:Destroy() end)
 close.MouseButton1Click:Connect(function() StopFly();FlyGui:Destroy() end)
 refresh()
 top.Active=true
 local dragging=false;local dragStart;local startPos
 top.InputBegan:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true;dragStart=i.Position;startPos=panel.Position end
 end)
 local moveConn=UIS.InputChanged:Connect(function(i)
  if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
   local d=i.Position-dragStart;panel.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
  end
 end)
 local endConn=UIS.InputEnded:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end
 end)
 FlyGui.Destroying:Connect(function() moveConn:Disconnect();endConn:Disconnect() end)
end
PlayerTab:Button({Title="打开飞行控制",Desc="打开小型自由飞行面板，移动方向跟随摄像机视角",Callback=OpenFlyPanel})
local Noclip=false
local NoclipConnection
local NoclipAddedConnection
local CollisionCache=setmetatable({},{__mode="k"})
local function IsCharacterPart(part)
 local node=part.Parent
 while node and node~=workspace do
  if node:IsA("Model") and node:FindFirstChildOfClass("Humanoid") then return true end
  node=node.Parent
 end
 return false
end
local function IsFloorPart(part)
 local size=part.Size
 local up=part.CFrame.UpVector
 local short=math.min(size.X,size.Z)
 return up.Y>=0.72 and short>=1.25 and size.Y<=short*0.9
end
local function ApplyPart(part)
 if not part:IsA("BasePart") or IsCharacterPart(part) then return end
 if CollisionCache[part]==nil then
  CollisionCache[part]={CanCollide=part.CanCollide,Floor=IsFloorPart(part)}
 end
 local info=CollisionCache[part]
 pcall(function()
  part.CanCollide=info.Floor and info.CanCollide or false
 end)
end
local function RestoreNoclip()
 if NoclipAddedConnection then NoclipAddedConnection:Disconnect();NoclipAddedConnection=nil end
 for part,info in pairs(CollisionCache) do
  if part and part.Parent then pcall(function() part.CanCollide=info.CanCollide end) end
 end
 table.clear(CollisionCache)
end
local function ApplyNoclip()
 for _,part in ipairs(workspace:GetDescendants()) do ApplyPart(part) end
end
local function SetNoclip(v)
 Noclip=v
 if NoclipConnection then NoclipConnection:Disconnect();NoclipConnection=nil end
 if v then
  ApplyNoclip()
  NoclipAddedConnection=workspace.DescendantAdded:Connect(function(obj)
   if obj:IsA("BasePart") then ApplyPart(obj) end
  end)
  local last=0
  NoclipConnection=RunService.Heartbeat:Connect(function()
   if os.clock()-last<0.5 then return end
   last=os.clock()
   for part,info in pairs(CollisionCache) do
    if part and part.Parent then
     pcall(function() part.CanCollide=info.Floor and info.CanCollide or false end)
    end
   end
  end)
 else
  RestoreNoclip()
 end
end
PlayerTab:Section({Title="角色功能"})
PlayerTab:Toggle({Title="穿墙",Value=false,Callback=SetNoclip})
local InfiniteJump=false
local JumpConnection
PlayerTab:Toggle({Title="无限跳跃",Value=false,Callback=function(v)
 InfiniteJump=v
 if JumpConnection then JumpConnection:Disconnect();JumpConnection=nil end
 if v then JumpConnection=UIS.JumpRequest:Connect(function()
  local h=GetHum();if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
 end) end
end})
LP.CharacterAdded:Connect(function()
 StopFly()
 if Noclip then
  RestoreNoclip()
  SetNoclip(true)
 end
 task.wait(1)
 Hum=GetHum()
 if Hum then
  OldSpeed=Hum.WalkSpeed
  OldJump=Hum.UseJumpPower and Hum.JumpPower or Hum.JumpHeight
  Apply()
 end
end)
FunTab:Button({Title="DEX 中文翻译",Desc="点击启动原翻译脚本",Callback=function() RunScript("DEX 中文翻译",dexCode) end})
FunTab:Button({Title="地图位移",Desc="点击启动原地图位移脚本",Callback=function() RunScript("地图位移",teleportCode) end})
FunTab:Button({Title="玩家监视",Desc="点击启动原玩家监视脚本",Callback=function() RunScript("玩家监视",watchCode) end})
FunTab:Button({Title="控制台",Desc="点击启动原控制台脚本",Callback=function() RunScript("控制台",consoleCode) end})
FunTab:Button({
 Title="TX翻译脚本",
 Desc="全自动翻译 | TX Script",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/JsYb666/Item/refs/heads/main/Auto-language")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] TX翻译脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="TX翻译脚本",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="TX翻译脚本",Content="外部脚本已执行",Duration=3})
  end
 end
})
FunTab:Button({
 Title="spy",
 Desc="点击加载 Spy 外部脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/renlua/Script-Tutorial/refs/heads/main/Spy.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] spy 启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="spy",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="spy",Content="外部脚本已执行",Duration=3})
  end
 end
})
FunTab:Button({
 Title="dex中文",
 Desc="点击加载 Dex 中文脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://gitee.com/cmbhbh/cmbh/raw/master/Bex.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] dex中文启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="dex中文",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="dex中文",Content="外部脚本已执行",Duration=3})
  end
 end
})
VCTab:Button({
 Title="启动 VC麦",
 Desc="点击执行你提供的原加载器",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://novoline.pro")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then warn("[恩脚本] VC麦启动失败: "..tostring(err)) end
 end
})
VCTab:Button({
 Title="可以配人的老外VC脚本",
 Desc="点击加载 absent.wtf 外部脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://absent.wtf/AKADMIN.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] 可以配人的老外VC脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="VC麦",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="VC麦",Content="外部脚本已执行",Duration=3})
  end
 end
})
BladeBallTab:Button({
 Title="好用脚本",
 Desc="无卡密 | 点击启动 Misty 刀刃球脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/ZesMisty/Misty/refs/heads/main/Mist.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] 好用脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="好用脚本",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="好用脚本",Content="外部脚本已执行",Duration=3})
  end
 end
})
BladeBallTab:Button({
 Title="老外脚本",
 Desc="点击加载 Blade Ball 外部脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/iarfscript/BladeBall/refs/heads/main/script.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] 刀刃球老外脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="刀刃球",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="刀刃球",Content="外部脚本已执行",Duration=3})
  end
 end
})
ChinaTab:Button({
 Title="叶脚本",
 Desc="点击加载叶脚本外部脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/roblox-ye/QQ515966991/refs/heads/main/ROBLOX-CNVIP-XIAOYE.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] 叶脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="叶脚本",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="叶脚本",Content="外部脚本已执行",Duration=3})
  end
 end
})
local TeleportTarget=nil
local TeleportDropdown
local function GetTeleportPlayers()
 local values={"请选择目标玩家"}
 for _,p in ipairs(Players:GetPlayers()) do
  if p~=LP then table.insert(values,p.Name.." | "..p.DisplayName) end
 end
 table.sort(values,function(a,b)
  if a=="请选择目标玩家" then return true end
  if b=="请选择目标玩家" then return false end
  return a<b
 end)
 return values
end
local function FindTeleportPlayer(value)
 if not value or value=="请选择目标玩家" then return nil end
 local username=value:match("^(.-) | ")
 return username and Players:FindFirstChild(username) or nil
end
TeleportTab:Section({Title="TP玩家 | 手动加载列表"})
TeleportDropdown=TeleportTab:Dropdown({
 Title="选择目标玩家",
 Desc="先点击刷新玩家列表，再选择目标；选择后不会自动传送",
 Values={"请选择目标玩家"},
 Value="请选择目标玩家",
 SearchBarEnabled=true,
 Callback=function(value)
  TeleportTarget=FindTeleportPlayer(value)
  if TeleportTarget and WindUI.Notify then
   WindUI:Notify({Title="TP玩家",Content="已选择："..TeleportTarget.DisplayName.."，点击传送执行",Duration=3})
  end
 end
})
TeleportTab:Button({
 Title="刷新玩家列表",
 Desc="手动加载当前服务器玩家，不会自动选择或传送",
 Callback=function()
  local values=GetTeleportPlayers()
  TeleportTarget=nil
  TeleportDropdown:Refresh(values)
  TeleportDropdown:Select("请选择目标玩家")
  if WindUI.Notify then
   WindUI:Notify({Title="TP玩家",Content="列表已刷新，共 "..math.max(#values-1,0).." 人",Duration=3})
  end
 end
})
TeleportTab:Button({
 Title="传送到玩家",
 Desc="手动传送到所选玩家旁边",
 Callback=function()
  local target=TeleportTarget
  if not target or not target.Parent then
   if WindUI.Notify then WindUI:Notify({Title="TP玩家",Content="请先刷新列表并选择玩家",Duration=3}) end
   return
  end
  local char=LP.Character
  local hum=char and char:FindFirstChildOfClass("Humanoid")
  local root=char and char:FindFirstChild("HumanoidRootPart")
  local targetChar=target.Character
  local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
  local targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
  if not root or not hum or hum.Health<=0 or not targetRoot or (targetHum and targetHum.Health<=0) then
   if WindUI.Notify then WindUI:Notify({Title="TP玩家",Content="你或目标玩家的角色尚未准备好",Duration=3}) end
   return
  end
  root.CFrame=targetRoot.CFrame*CFrame.new(3,0,0)
  if WindUI.Notify then
   WindUI:Notify({Title="TP玩家",Content="已尝试传送到 "..target.DisplayName.." 旁边",Duration=3})
  end
 end
})
Players.PlayerRemoving:Connect(function(p)
 if p==TeleportTarget then TeleportTarget=nil end
end)
local PairTarget=nil
local PairMode="停止"
local PairConnection=nil
local PairArmConnection=nil
local PairArmMotor=nil
local PairArmOriginal=nil
local PairStarted=os.clock()
local PairForward=1.5
local PairAmplitude=1.2
local PairSpeed=2
local PairSelectedMode="静止站位"
local function GetPairPlayers()
 local list={"请选择目标玩家"}
 for _,p in ipairs(Players:GetPlayers()) do
  if p~=LP then table.insert(list,p.Name.." | "..p.DisplayName) end
 end
 table.sort(list,function(a,b)
  if a=="请选择目标玩家" then return true end
  if b=="请选择目标玩家" then return false end
  return a<b
 end)
 return list
end
local function FindPairPlayer(value)
 if not value or value=="请选择目标玩家" then return nil end
 local username=value:match("^(.-) | ")
 return username and Players:FindFirstChild(username) or nil
end
local function RestorePairArm()
 if PairArmConnection then PairArmConnection:Disconnect();PairArmConnection=nil end
 if PairArmMotor and PairArmMotor.Parent then
  pcall(function() PairArmMotor.Transform=PairArmOriginal or CFrame.identity end)
 end
 PairArmMotor=nil;PairArmOriginal=nil
end
local function SetPairArmPose()
 RestorePairArm()
 local c=LP.Character
 if not c then return end
 local torso=c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso")
 if not torso then return end
 PairArmMotor=torso:FindFirstChild("RightShoulder") or torso:FindFirstChild("Right Shoulder")
 if not PairArmMotor or not PairArmMotor:IsA("Motor6D") then PairArmMotor=nil;return end
 PairArmOriginal=PairArmMotor.Transform
 PairArmConnection=RunService.RenderStepped:Connect(function()
  if PairMode~="手拉手" or not PairArmMotor or not PairArmMotor.Parent then RestorePairArm();return end
  local c2=LP.Character
  local h=c2 and c2:FindFirstChildOfClass("Humanoid")
  local moving=h and h.MoveDirection.Magnitude>0.08
  local swing=moving and math.sin(os.clock()*7)*5 or 0
  PairArmMotor.Transform=CFrame.Angles(math.rad(-8),math.rad(4),math.rad(62+swing))
 end)
end
local function StopPair()
 PairMode="停止"
 if PairConnection then PairConnection:Disconnect();PairConnection=nil end
 RestorePairArm()
 local c=LP.Character
 local h=c and c:FindFirstChildOfClass("Humanoid")
 if h then h.AutoRotate=true end
end
local function StartPair(mode)
 if not PairTarget or not PairTarget.Parent then
  if WindUI.Notify then WindUI:Notify({Title="配人",Content="请先手动选择目标玩家",Duration=3}) end
  return
 end
 StopPair()
 PairMode=mode
 PairStarted=os.clock()
 if mode=="手拉手" then SetPairArmPose() end
 PairConnection=RunService.Heartbeat:Connect(function(dt)
  if not PairTarget or not PairTarget.Parent then StopPair();return end
  local myChar=LP.Character
  local targetChar=PairTarget.Character
  local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
  local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
  local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
  if not myRoot or not myHum or not targetRoot or myHum.Health<=0 then return end
  local look=targetRoot.CFrame.LookVector
  local forward=Vector3.new(look.X,0,look.Z)
  if forward.Magnitude<0.001 then return end
  forward=forward.Unit
  local destination
  local goal
  if PairMode=="手拉手" then
   local right=targetRoot.CFrame.RightVector
   destination=targetRoot.Position+right*1.2
   destination=Vector3.new(destination.X,myRoot.Position.Y,destination.Z)
   goal=CFrame.lookAt(destination,destination+forward)
  else
   local offset=PairForward
   if PairMode=="往返移动" then
    offset=PairForward+math.sin((os.clock()-PairStarted)*PairSpeed)*PairAmplitude
   elseif PairMode=="背对背" then
    offset=-1.2
   end
   destination=targetRoot.Position+forward*offset
   destination=Vector3.new(destination.X,myRoot.Position.Y,destination.Z)
   local faceDirection=PairMode=="背对背" and -forward or (targetRoot.Position-destination)
   faceDirection=Vector3.new(faceDirection.X,0,faceDirection.Z)
   if faceDirection.Magnitude<0.001 then faceDirection=forward end
   goal=CFrame.lookAt(destination,destination+faceDirection.Unit)
  end
  local alpha=1-math.exp(-7*math.clamp(dt,0,0.05))
  myRoot.CFrame=myRoot.CFrame:Lerp(goal,alpha)
  myHum.AutoRotate=false
 end)
end
PairTab:Section({Title="目标玩家 | 手动选择"})
local PairDropdown
local function RefreshPairPlayers()
 local values=GetPairPlayers()
 if PairDropdown then
  PairDropdown:Refresh(values)
  if PairTarget and PairTarget.Parent then
   PairDropdown:Select(PairTarget.Name.." | "..PairTarget.DisplayName)
  else
   PairDropdown:Select("请选择目标玩家")
  end
 end
 local count=math.max(#values-1,0)
 return count
end
PairDropdown=PairTab:Dropdown({
 Title="选择目标玩家",
 Desc="这里只选择对象，不会传送或启动跟随；需要手动点击动作按钮",
 Values=GetPairPlayers(),
 Value="请选择目标玩家",
 SearchBarEnabled=true,
 Callback=function(value)
  StopPair()
  PairTarget=FindPairPlayer(value)
  if PairTarget and WindUI.Notify then
   WindUI:Notify({Title="配人",Content="已选择："..PairTarget.DisplayName.."，点击动作按钮开始实时跟随",Duration=3})
  end
 end
})
PairTab:Button({
 Title="刷新玩家列表",
 Desc="手动更新列表，不会自动选择或传送到任何玩家",
 Callback=function()
  local count=RefreshPairPlayers()
  if WindUI.Notify then WindUI:Notify({Title="配人",Content="玩家列表已刷新，共 "..count.." 人",Duration=2}) end
 end
})
Players.PlayerRemoving:Connect(function(p)
 if p==PairTarget then StopPair();PairTarget=nil end
end)
PairTab:Section({Title="跟随距离与速度"})
PairTab:Slider({Title="正前方距离",Value={Min=0,Max=6,Default=1.5},Step=0.5,Callback=function(v) PairForward=tonumber(v) or PairForward end})
PairTab:Slider({Title="往返幅度",Value={Min=0,Max=3,Default=1.2},Step=0.1,Callback=function(v) PairAmplitude=tonumber(v) or PairAmplitude end})
PairTab:Slider({Title="移动速度",Value={Min=0.5,Max=6,Default=2},Step=0.1,Callback=function(v) PairSpeed=tonumber(v) or PairSpeed end})
PairTab:Section({Title="动作选择 | 手动控制"})
PairTab:Dropdown({
 Title="自由选择动作",
 Desc="先选动作，再手动点击开始；切换选项不会自动执行",
 Values={"静止站位","往返移动","手拉手","背对背"},
 Value="静止站位",
 SearchBarEnabled=false,
 Callback=function(value) PairSelectedMode=value end
})
PairTab:Button({
 Title="开始",
 Desc="按当前选择的动作开始实时跟随",
 Callback=function()
  StartPair(PairSelectedMode)
 end
})
PairTab:Button({
 Title="关闭",
 Desc="停止跟随并恢复角色控制",
 Callback=function()
  StopPair()
  if WindUI.Notify then WindUI:Notify({Title="配人",Content="已关闭，角色控制已恢复",Duration=3}) end
 end
})
LP.CharacterAdded:Connect(function()
 StopPair()
end)
print("恩脚本已加载：公告 / 玩家 / 娱乐 / VC麦 / 传送 / 配人 / 飞行 / 穿墙 / 无限跳跃")

--================ 外国绘制 | 执行器绘制模块 ================--
-- 仅用于你自己开发/管理的 Roblox 游戏调试；不包含自瞄或自动攻击。
local FESPEnv=(getgenv and getgenv()) or _G
pcall(function() if FESPEnv.__EnForeignDrawCleanup then FESPEnv.__EnForeignDrawCleanup() end end)
local FESP={Running=false,Players=true,NPCs=true,Names=true,Health=true,Distance=true,Boxes=true,Tracers=false,HeadDots=false,Skeleton=false,Chams=false,TeamCheck=false,MaxDistance=1000,Objects={},NPCList={},LastNPCScan=0,Connections={}}
local FESPColor=Color3.fromRGB(70,210,255)
local FESPTeamColor=Color3.fromRGB(80,255,150)
local FESPRed=Color3.fromRGB(255,75,85)
local FESPCamera=workspace.CurrentCamera
local FESPLinks={
 {"Head","UpperTorso"},{"UpperTorso","LowerTorso"},
 {"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},
 {"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},
 {"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},
 {"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"}
}
local FESPR6Links={{"Head","Torso"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"}}
local function FESPNew(kind)
 local ok,obj=pcall(function() return Drawing.new(kind) end)
 if not ok then return nil end
 return obj
end
local function FESPHideObject(o)
 if o then pcall(function() o.Visible=false end) end
end
local function FESPRemoveObject(o)
 if o then pcall(function() o:Remove() end) end
end
local function FESPRecord()
 return {Box=FESPNew("Square"),Name=FESPNew("Text"),Info=FESPNew("Text"),HealthBack=FESPNew("Line"),HealthFill=FESPNew("Line"),Tracer=FESPNew("Line"),Head=FESPNew("Circle"),Bones={}}
end
local function FESPStyle(r)
 if r.Box then r.Box.Thickness=1.5;r.Box.Filled=false;r.Box.Color=FESPColor;r.Box.Visible=false end
 for _,k in ipairs({"Name","Info"}) do local o=r[k];if o then o.Size=13;o.Center=true;o.Outline=true;o.Color=Color3.new(1,1,1);o.Visible=false end end
 for _,k in ipairs({"HealthBack","HealthFill","Tracer"}) do local o=r[k];if o then o.Thickness=2;o.Visible=false end end
 if r.HealthBack then r.HealthBack.Color=Color3.fromRGB(25,25,30) end
 if r.HealthFill then r.HealthFill.Color=FESPTeamColor end
 if r.Tracer then r.Tracer.Color=FESPColor end
 if r.Head then r.Head.Radius=3;r.Head.Filled=true;r.Head.Color=FESPColor;r.Head.Visible=false end
end
local function FESPGetRecord(key)
 if not FESP.Objects[key] then
  local r=FESPRecord();FESPStyle(r);FESP.Objects[key]=r
 end
 return FESP.Objects[key]
end
local function FESPHide(r)
 for _,k in ipairs({"Box","Name","Info","HealthBack","HealthFill","Tracer","Head"}) do FESPHideObject(r[k]) end
 for _,o in ipairs(r.Bones) do FESPHideObject(o) end
 if r.Highlight then pcall(function() r.Highlight.Enabled=false end) end
end
local function FESPClearRecord(key)
 local r=FESP.Objects[key]
 if not r then return end
 for _,k in ipairs({"Box","Name","Info","HealthBack","HealthFill","Tracer","Head"}) do FESPRemoveObject(r[k]) end
 for _,o in ipairs(r.Bones) do FESPRemoveObject(o) end
 if r.Highlight then pcall(function() r.Highlight:Destroy() end) end
 FESP.Objects[key]=nil
end
local function FESPProject(pos)
 local cam=workspace.CurrentCamera
 if not cam then return nil end
 local v,on=cam:WorldToViewportPoint(pos)
 if not on or v.Z<=0 then return nil end
 return Vector2.new(v.X,v.Y),v.Z
end
local function FESPTeamAllowed(plr)
 if not FESP.TeamCheck or not plr then return true end
 if not LP.Team or not plr.Team then return true end
 return LP.Team~=plr.Team
end
local function FESPDraw(model,key,plr)
 local r=FESPGetRecord(key)
 local hum=model and model:FindFirstChildOfClass("Humanoid")
 local root=model and (model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso"))
 local head=model and model:FindFirstChild("Head")
 if not model or not model.Parent or not hum or not root or hum.Health<=0 or (plr and not FESPTeamAllowed(plr)) then FESPHide(r);return end
 local cam=workspace.CurrentCamera
 if not cam then FESPHide(r);return end
 local dist=(cam.CFrame.Position-root.Position).Magnitude
 if dist>FESP.MaxDistance then FESPHide(r);return end
 local topPart=head or root
 local top=FESPProject(topPart.Position+Vector3.new(0,topPart.Size.Y*.6,0))
 local bottom=FESPProject(root.Position-Vector3.new(0,hum.HipHeight+root.Size.Y*.65,0))
 local center,z=FESPProject(root.Position)
 if not top or not bottom or not center then FESPHide(r);return end
 local h=math.max(8,math.abs(bottom.Y-top.Y))
 local w=math.max(5,h*.48)
 local x=center.X-w/2
 local y=math.min(top.Y,bottom.Y)
 local color=(plr and plr.TeamColor and FESP.TeamCheck) and plr.TeamColor.Color or FESPColor
 if FESP.Boxes and r.Box then r.Box.Position=Vector2.new(x,y);r.Box.Size=Vector2.new(w,h);r.Box.Color=color;r.Box.Visible=true else FESPHideObject(r.Box) end
 if FESP.Names and FESP.Players or FESP.Names and not plr then
  if r.Name then r.Name.Text=(plr and (plr.DisplayName or plr.Name) or model.Name);r.Name.Position=Vector2.new(center.X,y-16);r.Name.Color=color;r.Name.Visible=true end
 else FESPHideObject(r.Name) end
 if FESP.Health or FESP.Distance then
  local parts={}
  if FESP.Health then table.insert(parts,math.floor(hum.Health).."/"..math.floor(hum.MaxHealth)) end
  if FESP.Distance then table.insert(parts,math.floor(dist).."m") end
  if r.Info then r.Info.Text=table.concat(parts,"  ");r.Info.Position=Vector2.new(center.X,bottom.Y+3);r.Info.Visible=#parts>0 end
 else FESPHideObject(r.Info) end
 if FESP.Health and r.HealthBack and r.HealthFill then
  local bx=x-5;r.HealthBack.From=Vector2.new(bx,y);r.HealthBack.To=Vector2.new(bx,bottom.Y);r.HealthBack.Visible=true
  local ratio=math.clamp(hum.Health/math.max(hum.MaxHealth,1),0,1)
  r.HealthFill.From=Vector2.new(bx,bottom.Y);r.HealthFill.To=Vector2.new(bx,bottom.Y-h*ratio);r.HealthFill.Color=Color3.fromRGB(255*(1-ratio),220*ratio,70);r.HealthFill.Visible=true
 else FESPHideObject(r.HealthBack);FESPHideObject(r.HealthFill) end
 if FESP.Tracers and r.Tracer then r.Tracer.From=Vector2.new(cam.ViewportSize.X/2,cam.ViewportSize.Y);r.Tracer.To=center;r.Tracer.Color=color;r.Tracer.Visible=true else FESPHideObject(r.Tracer) end
 if FESP.HeadDots and r.Head and head then
  local hp=FESPProject(head.Position);if hp then r.Head.Position=hp;r.Head.Visible=true else FESPHideObject(r.Head) end
 else FESPHideObject(r.Head) end
 if FESP.Skeleton then
  local links=(model:FindFirstChild("UpperTorso") and FESPLinks) or FESPR6Links
  for i,link in ipairs(links) do
   local a=model:FindFirstChild(link[1]);local b=model:FindFirstChild(link[2])
   if a and b then
    local pa=FESPProject(a.Position);local pb=FESPProject(b.Position)
    if pa and pb then
     local line=r.Bones[i] or FESPNew("Line");r.Bones[i]=line
     if line then line.From=pa;line.To=pb;line.Color=color;line.Thickness=1.4;line.Visible=true end
    elseif r.Bones[i] then FESPHideObject(r.Bones[i]) end
   elseif r.Bones[i] then FESPHideObject(r.Bones[i]) end
  end
  for i=#links+1,#r.Bones do FESPHideObject(r.Bones[i]) end
 else for _,o in ipairs(r.Bones) do FESPHideObject(o) end end
 if FESP.Chams then
  if not r.Highlight then
   local ok,hl=pcall(function() local v=Instance.new("Highlight");v.Name="恩脚本_外国绘制";v.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;v.Parent=workspace;return v end)
   if ok then r.Highlight=hl end
  end
  if r.Highlight then r.Highlight.Adornee=model;r.Highlight.FillColor=color;r.Highlight.OutlineColor=color;r.Highlight.FillTransparency=.82;r.Highlight.OutlineTransparency=.1;r.Highlight.Enabled=true end
 elseif r.Highlight then pcall(function() r.Highlight.Enabled=false end) end
end
local function FESPScanNPCs()
 FESP.NPCList={}
 local playerChars={}
 for _,p in ipairs(Players:GetPlayers()) do if p.Character then playerChars[p.Character]=true end end
 for _,obj in ipairs(workspace:GetDescendants()) do
  if obj:IsA("Model") and not playerChars[obj] and obj~=LP.Character and obj:FindFirstChildOfClass("Humanoid") and (obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso")) then
   table.insert(FESP.NPCList,obj)
  end
 end
 FESP.LastNPCScan=os.clock()
end
local function FESPStop()
 FESP.Running=false
 for _,c in ipairs(FESP.Connections) do pcall(function() c:Disconnect() end) end
 table.clear(FESP.Connections)
 for key in pairs(FESP.Objects) do FESPClearRecord(key) end
end
FESPEnv.__EnForeignDrawCleanup=FESPStop
local function FESPStart()
 if FESP.Running then return end
 if not Drawing or type(Drawing.new)~="function" then
  if WindUI.Notify then WindUI:Notify({Title="外国绘制",Content="当前执行器不支持 Drawing API",Duration=4}) end
  return
 end
 FESP.Running=true
 table.insert(FESP.Connections,RunService.RenderStepped:Connect(function()
  if not FESP.Running then return end
  local alive={}
  if FESP.Players then
   for _,p in ipairs(Players:GetPlayers()) do
    if p~=LP and p.Character then local key="P_"..p.UserId;alive[key]=true;pcall(FESPDraw,p.Character,key,p) end
   end
  end
  if FESP.NPCs then
   if os.clock()-FESP.LastNPCScan>2 then FESPScanNPCs() end
   for i,m in ipairs(FESP.NPCList) do local key="N_"..tostring(m);alive[key]=true;pcall(FESPDraw,m,key,nil) end
  end
  for key in pairs(FESP.Objects) do if not alive[key] then FESPClearRecord(key) end end
 end))
 if WindUI.Notify then WindUI:Notify({Title="外国绘制",Content="绘制已启动",Duration=3}) end
end
ForeignDrawTab:Section({Title="绘制控制 | 执行器 Drawing"})
ForeignDrawTab:Button({Title="点击启动绘制",Desc="启动实时玩家与 NPC 绘制",Callback=FESPStart})
ForeignDrawTab:Button({Title="点击关闭绘制",Desc="停止更新并清除全部绘制对象",Callback=FESPStop})
ForeignDrawTab:Section({Title="绘制对象"})
ForeignDrawTab:Toggle({Title="玩家绘制",Value=true,Callback=function(v) FESP.Players=v end})
ForeignDrawTab:Toggle({Title="NPC 绘制",Value=true,Callback=function(v) FESP.NPCs=v end})
ForeignDrawTab:Toggle({Title="队伍过滤",Value=false,Callback=function(v) FESP.TeamCheck=v end})
ForeignDrawTab:Section({Title="显示内容"})
ForeignDrawTab:Toggle({Title="名称",Value=true,Callback=function(v) FESP.Names=v end})
ForeignDrawTab:Toggle({Title="方框",Value=true,Callback=function(v) FESP.Boxes=v end})
ForeignDrawTab:Toggle({Title="血量数值与血条",Value=true,Callback=function(v) FESP.Health=v end})
ForeignDrawTab:Toggle({Title="距离",Value=true,Callback=function(v) FESP.Distance=v end})
ForeignDrawTab:Toggle({Title="骨骼",Value=false,Callback=function(v) FESP.Skeleton=v end})
ForeignDrawTab:Toggle({Title="头部圆点",Value=false,Callback=function(v) FESP.HeadDots=v end})
ForeignDrawTab:Toggle({Title="底部射线",Value=false,Callback=function(v) FESP.Tracers=v end})
ForeignDrawTab:Toggle({Title="高亮轮廓",Value=false,Callback=function(v) FESP.Chams=v end})
ForeignDrawTab:Slider({Title="最大绘制距离",Value={Min=100,Max=1000,Default=1000},Step=50,Callback=function(v) FESP.MaxDistance=tonumber(v) or 1000 end})
ForeignDrawTab:Button({Title="清理绘制对象",Callback=FESPStop})
LP.CharacterAdded:Connect(function() task.wait(1);if FESP.Running then FESPScanNPCs() end end)RGB(180,180,190);OutputTitle.TextSize=13;OutputTitle.Font=Enum.Font.GothamBold;OutputTitle.TextXAlignment=Enum.TextXAlignment.Left;OutputTitle.Parent=Main
local Output=Instance.new("ScrollingFrame");Output.Size=UDim2.new(1,-30,0,125);Output.Position=UDim2.new(0,15,0,270);Output.BackgroundColor3=Color3.fromRGB(8,8,11);Output.BorderSizePixel=0;Output.ScrollBarThickness=4;Output.CanvasSize=UDim2.new(0,0,0,0);Output.Parent=Main;Instance.new("UICorner",Output).CornerRadius=UDim.new(0,8)
local LogLayout=Instance.new("UIListLayout");LogLayout.Padding=UDim.new(0,3);LogLayout.SortOrder=Enum.SortOrder.LayoutOrder;LogLayout.Parent=Output
local LogPadding=Instance.new("UIPadding");LogPadding.PaddingTop=UDim.new(0,8);LogPadding.PaddingLeft=UDim.new(0,8);LogPadding.PaddingRight=UDim.new(0,8);LogPadding.Parent=Output
local function AddLog(Text,Error)
 local Label=Instance.new("TextLabel");Label.Size=UDim2.new(1,-5,0,20);Label.AutomaticSize=Enum.AutomaticSize.Y;Label.BackgroundTransparency=1;Label.Text=tostring(Text);Label.TextWrapped=true;Label.TextXAlignment=Enum.TextXAlignment.Left;Label.TextYAlignment=Enum.TextYAlignment.Top;Label.Font=Enum.Font.Code;Label.TextSize=13;Label.TextColor3=Error and Color3.fromRGB(255,90,90) or Color3.fromRGB(210,210,215);Label.Parent=Output
 task.defer(function() Output.CanvasSize=UDim2.new(0,0,0,LogLayout.AbsoluteContentSize.Y+15);Output.CanvasPosition=Vector2.new(0,math.max(0,Output.CanvasSize.Y.Offset)) end)
end
local function ExecuteCode(Source)
 if not Source or Source:match("^%s*$") then AddLog("没有输入代码",true);return end
 AddLog("> 执行代码")
 if type(loadstring)~="function" then AddLog("当前环境不支持 loadstring",true);return end
 local Func,CompileError=loadstring(Source);if not Func then AddLog("编译错误: "..tostring(CompileError),true);return end
 local Success,Result=pcall(Func);if Success then if Result~=nil then AddLog("返回值: "..tostring(Result)) end;AddLog("✓ 执行成功") else AddLog("运行错误: "..tostring(Result),true) end
end
Execute.MouseButton1Click:Connect(function() ExecuteCode(CodeBox.Text) end)
Clear.MouseButton1Click:Connect(function() CodeBox.Text="";for _,Child in ipairs(Output:GetChildren()) do if Child:IsA("TextLabel") then Child:Destroy() end end;Output.CanvasSize=UDim2.new(0,0,0,0);Output.CanvasPosition=Vector2.new(0,0) end)
local Float=Instance.new("TextButton");Float.Name="ConsoleFloat";Float.Size=UDim2.new(0,58,0,58);Float.Position=UDim2.new(1,-72,0,120);Float.BackgroundColor3=Color3.fromRGB(30,30,38);Float.Text="⌨";Float.TextColor3=Color3.new(1,1,1);Float.TextSize=24;Float.Font=Enum.Font.GothamBold;Float.Parent=Gui;Instance.new("UICorner",Float).CornerRadius=UDim.new(1,0)
local FloatStroke=Instance.new("UIStroke",Float);FloatStroke.Color=Color3.fromRGB(90,90,110);FloatStroke.Thickness=2
Float.MouseButton1Click:Connect(function() Main.Visible=not Main.Visible end)
local MainDragging,MainDragStart,MainStartPos=false,nil,nil
Header.InputBegan:Connect(function(Input) if Input.UserInputType==Enum.UserInputType.MouseButton1 or Input.UserInputType==Enum.UserInputType.Touch then MainDragging=true;MainDragStart=Input.Position;MainStartPos=Main.Position end end)
UIS.InputChanged:Connect(function(Input) if MainDragging and (Input.UserInputType==Enum.UserInputType.MouseMovement or Input.UserInputType==Enum.UserInputType.Touch) then local Delta=Input.Position-MainDragStart;Main.Position=UDim2.new(MainStartPos.X.Scale,MainStartPos.X.Offset+Delta.X,MainStartPos.Y.Scale,MainStartPos.Y.Offset+Delta.Y) end end)
UIS.InputEnded:Connect(function(Input) if Input.UserInputType==Enum.UserInputType.MouseButton1 or Input.UserInputType==Enum.UserInputType.Touch then MainDragging=false end end)
local FloatDragging,FloatDragStart,FloatStartPos=false,nil,nil
Float.InputBegan:Connect(function(Input) if Input.UserInputType==Enum.UserInputType.MouseButton1 or Input.UserInputType==Enum.UserInputType.Touch then FloatDragging=true;FloatDragStart=Input.Position;FloatStartPos=Float.Position end end)
UIS.InputChanged:Connect(function(Input) if FloatDragging and (Input.UserInputType==Enum.UserInputType.MouseMovement or Input.UserInputType==Enum.UserInputType.Touch) then local Delta=Input.Position-FloatDragStart;Float.Position=UDim2.new(FloatStartPos.X.Scale,FloatStartPos.X.Offset+Delta.X,FloatStartPos.Y.Scale,FloatStartPos.Y.Offset+Delta.Y) end end)
UIS.InputEnded:Connect(function(Input) if Input.UserInputType==Enum.UserInputType.MouseButton1 or Input.UserInputType==Enum.UserInputType.Touch then FloatDragging=false end end)
Close.MouseButton1Click:Connect(function() Main.Visible=false end)
local function ResizeUI()
 local Camera=workspace.CurrentCamera;if not Camera then return end;local Size=Camera.ViewportSize
 if Size.X<600 then Main.Size=UDim2.new(.90,0,0,420);Main.Position=UDim2.new(.05,0,.5,-210)
 else Main.Size=UDim2.new(0,430,0,420);Main.Position=UDim2.new(.5,-215,.5,-210) end
end
ResizeUI();workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(ResizeUI)
AddLog("Delta Lua Console V2");AddLog("控制台启动成功");AddLog("输入代码后点击「执行」")
]=]
local RunService=game:GetService("RunService")
local Speed=16
local Jump=50
local SpeedOn=false
local JumpOn=false
local Hum
local OldSpeed=16
local OldJump=50
local Connection
local function GetHum()
 local C=LP.Character
 return C and C:FindFirstChildOfClass("Humanoid")
end
local function Apply()
 Hum=GetHum()
 if not Hum then return end
 if SpeedOn then Hum.WalkSpeed=Speed end
 if JumpOn then
  if Hum.UseJumpPower then Hum.JumpPower=Jump else Hum.JumpHeight=Jump end
 end
end
local function StartMonitor()
 if Connection then return end
 Connection=RunService.Heartbeat:Connect(function()
  if SpeedOn or JumpOn then Apply() else
   Connection:Disconnect()
   Connection=nil
  end
 end)
end
local function StopMonitor()
 if Connection then Connection:Disconnect();Connection=nil end
end
Hum=GetHum()
if Hum then
 OldSpeed=Hum.WalkSpeed
 OldJump=Hum.UseJumpPower and Hum.JumpPower or Hum.JumpHeight
end
PlayerTab:Section({Title="移动速度"})
PlayerTab:Toggle({
 Title="持续移动速度",
 Value=false,
 Callback=function(v)
  SpeedOn=v
  if v then Apply();StartMonitor()
  else
   Hum=GetHum()
   if Hum then Hum.WalkSpeed=OldSpeed end
   if not JumpOn then StopMonitor() end
  end
 end
})
PlayerTab:Slider({
 Title="移动速度数值",
 Value={Min=16,Max=150,Default=16},
 Step=1,
 Callback=function(v)
  Speed=tonumber(v) or Speed
  if SpeedOn then Apply() end
 end
})
PlayerTab:Section({Title="跳跃设置"})
PlayerTab:Input({
 Title="输入跳跃数值",
 Placeholder="例如：100",
 Callback=function(v)
  local n=tonumber(v)
  if n and n>=0 and n<=500 then
   Jump=n
   if JumpOn then Apply() end
  end
 end
})
PlayerTab:Toggle({
 Title="持续跳跃高度",
 Value=false,
 Callback=function(v)
  JumpOn=v
  if v then Apply();StartMonitor()
  else
   Hum=GetHum()
   if Hum then
    if Hum.UseJumpPower then Hum.JumpPower=OldJump else Hum.JumpHeight=OldJump end
   end
   if not SpeedOn then StopMonitor() end
  end
 end
})
PlayerTab:Button({
 Title="恢复默认",
 Callback=function()
  SpeedOn=false;JumpOn=false;Speed=16;Jump=50
  Hum=GetHum()
  if Hum then
   Hum.WalkSpeed=OldSpeed
   if Hum.UseJumpPower then Hum.JumpPower=OldJump else Hum.JumpHeight=OldJump end
  end
  StopMonitor()
 end
})
local FlySpeed=55
local Flying=false
local FlyBV,FlyBG,FlyConnection
local FlyGui
local function StopFly()
 Flying=false
 if FlyConnection then FlyConnection:Disconnect();FlyConnection=nil end
 if FlyBV then FlyBV:Destroy();FlyBV=nil end
 if FlyBG then FlyBG:Destroy();FlyBG=nil end
 local h=GetHum();if h then h.PlatformStand=false end
end
local function StartFly()
 local char=LP.Character
 local root=char and char:FindFirstChild("HumanoidRootPart")
 local hum=char and char:FindFirstChildOfClass("Humanoid")
 if not root or not hum then return false end
 StopFly();Flying=true;hum.PlatformStand=true
 FlyBV=Instance.new("BodyVelocity");FlyBV.MaxForce=Vector3.new(1e9,1e9,1e9);FlyBV.Velocity=Vector3.zero;FlyBV.Parent=root
 FlyBG=Instance.new("BodyGyro");FlyBG.MaxTorque=Vector3.new(1e9,1e9,1e9);FlyBG.P=9e4;FlyBG.CFrame=root.CFrame;FlyBG.Parent=root
 FlyConnection=RunService.RenderStepped:Connect(function()
  if not Flying or not root.Parent or not hum.Parent then StopFly();return end
  local cam=workspace.CurrentCamera
  if not cam then return end
  local look=cam.CFrame.LookVector
  local right=cam.CFrame.RightVector
  local move=hum.MoveDirection
  local flatLook=Vector3.new(look.X,0,look.Z)
  local flatRight=Vector3.new(right.X,0,right.Z)
  if flatLook.Magnitude>0.001 then flatLook=flatLook.Unit end
  if flatRight.Magnitude>0.001 then flatRight=flatRight.Unit end
  local forward=move:Dot(flatLook)
  local side=move:Dot(flatRight)
  local direction=look*forward+right*side
  if direction.Magnitude>1 then direction=direction.Unit end
  FlyBV.Velocity=direction*FlySpeed
  FlyBG.CFrame=cam.CFrame
 end)
 return true
end
local function OpenFlyPanel()
 local pg=LP:WaitForChild("PlayerGui")
 local old=pg:FindFirstChild("恩脚本_飞行控制")
 if old then old:Destroy() end
 FlyGui=Instance.new("ScreenGui");FlyGui.Name="恩脚本_飞行控制";FlyGui.ResetOnSpawn=false;FlyGui.DisplayOrder=99999;FlyGui.Parent=pg
 local panel=Instance.new("Frame");panel.Size=UDim2.fromOffset(218,126);panel.Position=UDim2.new(.5,-109,.62,-63);panel.BackgroundColor3=Color3.fromRGB(30,32,36);panel.BorderSizePixel=0;panel.Parent=FlyGui
 Instance.new("UICorner",panel).CornerRadius=UDim.new(0,8)
 local stroke=Instance.new("UIStroke",panel);stroke.Color=Color3.fromRGB(75,80,88);stroke.Thickness=1;stroke.Transparency=.35
 local top=Instance.new("Frame");top.Size=UDim2.new(1,0,0,32);top.BackgroundColor3=Color3.fromRGB(38,40,45);top.BorderSizePixel=0;top.Parent=panel
 Instance.new("UICorner",top).CornerRadius=UDim.new(0,8)
 local title=Instance.new("TextLabel");title.Size=UDim2.new(1,-42,1,0);title.Position=UDim2.fromOffset(11,0);title.BackgroundTransparency=1;title.Text="自由飞行";title.TextColor3=Color3.fromRGB(238,240,243);title.Font=Enum.Font.GothamMedium;title.TextSize=13;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=top
 local close=Instance.new("TextButton");close.Size=UDim2.fromOffset(28,26);close.Position=UDim2.new(1,-32,0,3);close.BackgroundTransparency=1;close.Text="×";close.TextColor3=Color3.fromRGB(185,189,196);close.Font=Enum.Font.Gotham;close.TextSize=20;close.Parent=top
 local status=Instance.new("TextLabel");status.Size=UDim2.new(1,-22,0,19);status.Position=UDim2.fromOffset(11,39);status.BackgroundTransparency=1;status.TextColor3=Color3.fromRGB(190,194,201);status.Font=Enum.Font.Gotham;status.TextSize=11;status.TextXAlignment=Enum.TextXAlignment.Left;status.Parent=panel
 local function refresh()
  status.Text=(Flying and "飞行中" or "已停止").."    速度："..FlySpeed
  status.TextColor3=Flying and Color3.fromRGB(116,205,153) or Color3.fromRGB(190,194,201)
 end
 local function btn(txt,x,w,accent)
  local b=Instance.new("TextButton");b.Size=UDim2.fromOffset(w,32);b.Position=UDim2.fromOffset(x,67);b.BackgroundColor3=accent and Color3.fromRGB(55,112,170) or Color3.fromRGB(52,55,61);b.BorderSizePixel=0;b.Text=txt;b.TextColor3=Color3.fromRGB(245,246,248);b.Font=Enum.Font.GothamMedium;b.TextSize=12;b.Parent=panel;Instance.new("UICorner",b).CornerRadius=UDim.new(0,6);return b
 end
 local toggle=btn("开启",11,91,true)
 toggle.MouseButton1Click:Connect(function()
  if Flying then StopFly();toggle.Text="开启" else
   if StartFly() then toggle.Text="停止" else status.Text="角色尚未准备好" end
  end
  refresh()
 end)
 btn("－",110,29,false).MouseButton1Click:Connect(function() FlySpeed=math.clamp(FlySpeed-5,10,200);refresh() end)
 btn("＋",145,29,false).MouseButton1Click:Connect(function() FlySpeed=math.clamp(FlySpeed+5,10,200);refresh() end)
 btn("关闭",180,27,false).MouseButton1Click:Connect(function() StopFly();FlyGui:Destroy() end)
 close.MouseButton1Click:Connect(function() StopFly();FlyGui:Destroy() end)
 refresh()
 top.Active=true
 local dragging=false;local dragStart;local startPos
 top.InputBegan:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true;dragStart=i.Position;startPos=panel.Position end
 end)
 local moveConn=UIS.InputChanged:Connect(function(i)
  if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
   local d=i.Position-dragStart;panel.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
  end
 end)
 local endConn=UIS.InputEnded:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end
 end)
 FlyGui.Destroying:Connect(function() moveConn:Disconnect();endConn:Disconnect() end)
end
PlayerTab:Button({Title="打开飞行控制",Desc="打开小型自由飞行面板，移动方向跟随摄像机视角",Callback=OpenFlyPanel})
local Noclip=false
local NoclipConnection
local NoclipAddedConnection
local CollisionCache=setmetatable({},{__mode="k"})
local function IsCharacterPart(part)
 local node=part.Parent
 while node and node~=workspace do
  if node:IsA("Model") and node:FindFirstChildOfClass("Humanoid") then return true end
  node=node.Parent
 end
 return false
end
local function IsFloorPart(part)
 local size=part.Size
 local up=part.CFrame.UpVector
 local short=math.min(size.X,size.Z)
 return up.Y>=0.72 and short>=1.25 and size.Y<=short*0.9
end
local function ApplyPart(part)
 if not part:IsA("BasePart") or IsCharacterPart(part) then return end
 if CollisionCache[part]==nil then
  CollisionCache[part]={CanCollide=part.CanCollide,Floor=IsFloorPart(part)}
 end
 local info=CollisionCache[part]
 pcall(function()
  part.CanCollide=info.Floor and info.CanCollide or false
 end)
end
local function RestoreNoclip()
 if NoclipAddedConnection then NoclipAddedConnection:Disconnect();NoclipAddedConnection=nil end
 for part,info in pairs(CollisionCache) do
  if part and part.Parent then pcall(function() part.CanCollide=info.CanCollide end) end
 end
 table.clear(CollisionCache)
end
local function ApplyNoclip()
 for _,part in ipairs(workspace:GetDescendants()) do ApplyPart(part) end
end
local function SetNoclip(v)
 Noclip=v
 if NoclipConnection then NoclipConnection:Disconnect();NoclipConnection=nil end
 if v then
  ApplyNoclip()
  NoclipAddedConnection=workspace.DescendantAdded:Connect(function(obj)
   if obj:IsA("BasePart") then ApplyPart(obj) end
  end)
  local last=0
  NoclipConnection=RunService.Heartbeat:Connect(function()
   if os.clock()-last<0.5 then return end
   last=os.clock()
   for part,info in pairs(CollisionCache) do
    if part and part.Parent then
     pcall(function() part.CanCollide=info.Floor and info.CanCollide or false end)
    end
   end
  end)
 else
  RestoreNoclip()
 end
end
PlayerTab:Section({Title="角色功能"})
PlayerTab:Toggle({Title="穿墙",Value=false,Callback=SetNoclip})
local InfiniteJump=false
local JumpConnection
PlayerTab:Toggle({Title="无限跳跃",Value=false,Callback=function(v)
 InfiniteJump=v
 if JumpConnection then JumpConnection:Disconnect();JumpConnection=nil end
 if v then JumpConnection=UIS.JumpRequest:Connect(function()
  local h=GetHum();if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
 end) end
end})
LP.CharacterAdded:Connect(function()
 StopFly()
 if Noclip then
  RestoreNoclip()
  SetNoclip(true)
 end
 task.wait(1)
 Hum=GetHum()
 if Hum then
  OldSpeed=Hum.WalkSpeed
  OldJump=Hum.UseJumpPower and Hum.JumpPower or Hum.JumpHeight
  Apply()
 end
end)
FunTab:Button({Title="DEX 中文翻译",Desc="点击启动原翻译脚本",Callback=function() RunScript("DEX 中文翻译",dexCode) end})
FunTab:Button({Title="地图位移",Desc="点击启动原地图位移脚本",Callback=function() RunScript("地图位移",teleportCode) end})
FunTab:Button({Title="玩家监视",Desc="点击启动原玩家监视脚本",Callback=function() RunScript("玩家监视",watchCode) end})
FunTab:Button({Title="控制台",Desc="点击启动原控制台脚本",Callback=function() RunScript("控制台",consoleCode) end})
FunTab:Button({
 Title="TX翻译脚本",
 Desc="全自动翻译 | TX Script",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/JsYb666/Item/refs/heads/main/Auto-language")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] TX翻译脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="TX翻译脚本",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="TX翻译脚本",Content="外部脚本已执行",Duration=3})
  end
 end
})
FunTab:Button({
 Title="spy",
 Desc="点击加载 Spy 外部脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/renlua/Script-Tutorial/refs/heads/main/Spy.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] spy 启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="spy",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="spy",Content="外部脚本已执行",Duration=3})
  end
 end
})
FunTab:Button({
 Title="dex中文",
 Desc="点击加载 Dex 中文脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://gitee.com/cmbhbh/cmbh/raw/master/Bex.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] dex中文启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="dex中文",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="dex中文",Content="外部脚本已执行",Duration=3})
  end
 end
})
VCTab:Button({
 Title="启动 VC麦",
 Desc="点击执行你提供的原加载器",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://novoline.pro")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then warn("[恩脚本] VC麦启动失败: "..tostring(err)) end
 end
})
VCTab:Button({
 Title="可以配人的老外VC脚本",
 Desc="点击加载 absent.wtf 外部脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://absent.wtf/AKADMIN.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] 可以配人的老外VC脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="VC麦",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="VC麦",Content="外部脚本已执行",Duration=3})
  end
 end
})
BladeBallTab:Button({
 Title="好用脚本",
 Desc="无卡密 | 点击启动 Misty 刀刃球脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/ZesMisty/Misty/refs/heads/main/Mist.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] 好用脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="好用脚本",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="好用脚本",Content="外部脚本已执行",Duration=3})
  end
 end
})
BladeBallTab:Button({
 Title="老外脚本",
 Desc="点击加载 Blade Ball 外部脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/iarfscript/BladeBall/refs/heads/main/script.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] 刀刃球老外脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="刀刃球",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="刀刃球",Content="外部脚本已执行",Duration=3})
  end
 end
})
ChinaTab:Button({
 Title="叶脚本",
 Desc="点击加载叶脚本外部脚本",
 Callback=function()
  local ok,err=pcall(function()
   local src=game:HttpGet("https://raw.githubusercontent.com/roblox-ye/QQ515966991/refs/heads/main/ROBLOX-CNVIP-XIAOYE.lua")
   local fn,e=loadstring(src)
   if not fn then error(e) end
   fn()
  end)
  if not ok then
   warn("[恩脚本] 叶脚本启动失败: "..tostring(err))
   if WindUI.Notify then WindUI:Notify({Title="叶脚本",Content="加载失败，请查看执行器日志",Duration=4}) end
  elseif WindUI.Notify then
   WindUI:Notify({Title="叶脚本",Content="外部脚本已执行",Duration=3})
  end
 end
})
local TeleportTarget=nil
local TeleportDropdown
local function GetTeleportPlayers()
 local values={"请选择目标玩家"}
 for _,p in ipairs(Players:GetPlayers()) do
  if p~=LP then table.insert(values,p.Name.." | "..p.DisplayName) end
 end
 table.sort(values,function(a,b)
  if a=="请选择目标玩家" then return true end
  if b=="请选择目标玩家" then return false end
  return a<b
 end)
 return values
end
local function FindTeleportPlayer(value)
 if not value or value=="请选择目标玩家" then return nil end
 local username=value:match("^(.-) | ")
 return username and Players:FindFirstChild(username) or nil
end
TeleportTab:Section({Title="TP玩家 | 手动加载列表"})
TeleportDropdown=TeleportTab:Dropdown({
 Title="选择目标玩家",
 Desc="先点击刷新玩家列表，再选择目标；选择后不会自动传送",
 Values={"请选择目标玩家"},
 Value="请选择目标玩家",
 SearchBarEnabled=true,
 Callback=function(value)
  TeleportTarget=FindTeleportPlayer(value)
  if TeleportTarget and WindUI.Notify then
   WindUI:Notify({Title="TP玩家",Content="已选择："..TeleportTarget.DisplayName.."，点击传送执行",Duration=3})
  end
 end
})
TeleportTab:Button({
 Title="刷新玩家列表",
 Desc="手动加载当前服务器玩家，不会自动选择或传送",
 Callback=function()
  local values=GetTeleportPlayers()
  TeleportTarget=nil
  TeleportDropdown:Refresh(values)
  TeleportDropdown:Select("请选择目标玩家")
  if WindUI.Notify then
   WindUI:Notify({Title="TP玩家",Content="列表已刷新，共 "..math.max(#values-1,0).." 人",Duration=3})
  end
 end
})
TeleportTab:Button({
 Title="传送到玩家",
 Desc="手动传送到所选玩家旁边",
 Callback=function()
  local target=TeleportTarget
  if not target or not target.Parent then
   if WindUI.Notify then WindUI:Notify({Title="TP玩家",Content="请先刷新列表并选择玩家",Duration=3}) end
   return
  end
  local char=LP.Character
  local hum=char and char:FindFirstChildOfClass("Humanoid")
  local root=char and char:FindFirstChild("HumanoidRootPart")
  local targetChar=target.Character
  local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
  local targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
  if not root or not hum or hum.Health<=0 or not targetRoot or (targetHum and targetHum.Health<=0) then
   if WindUI.Notify then WindUI:Notify({Title="TP玩家",Content="你或目标玩家的角色尚未准备好",Duration=3}) end
   return
  end
  root.CFrame=targetRoot.CFrame*CFrame.new(3,0,0)
  if WindUI.Notify then
   WindUI:Notify({Title="TP玩家",Content="已尝试传送到 "..target.DisplayName.." 旁边",Duration=3})
  end
 end
})
Players.PlayerRemoving:Connect(function(p)
 if p==TeleportTarget then TeleportTarget=nil end
end)
local PairTarget=nil
local PairMode="停止"
local PairConnection=nil
local PairArmConnection=nil
local PairArmMotor=nil
local PairArmOriginal=nil
local PairStarted=os.clock()
local PairForward=1.5
local PairAmplitude=1.2
local PairSpeed=2
local PairSelectedMode="静止站位"
local function GetPairPlayers()
 local list={"请选择目标玩家"}
 for _,p in ipairs(Players:GetPlayers()) do
  if p~=LP then table.insert(list,p.Name.." | "..p.DisplayName) end
 end
 table.sort(list,function(a,b)
  if a=="请选择目标玩家" then return true end
  if b=="请选择目标玩家" then return false end
  return a<b
 end)
 return list
end
local function FindPairPlayer(value)
 if not value or value=="请选择目标玩家" then return nil end
 local username=value:match("^(.-) | ")
 return username and Players:FindFirstChild(username) or nil
end
local function RestorePairArm()
 if PairArmConnection then PairArmConnection:Disconnect();PairArmConnection=nil end
 if PairArmMotor and PairArmMotor.Parent then
  pcall(function() PairArmMotor.Transform=PairArmOriginal or CFrame.identity end)
 end
 PairArmMotor=nil;PairArmOriginal=nil
end
local function SetPairArmPose()
 RestorePairArm()
 local c=LP.Character
 if not c then return end
 local torso=c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso")
 if not torso then return end
 PairArmMotor=torso:FindFirstChild("RightShoulder") or torso:FindFirstChild("Right Shoulder")
 if not PairArmMotor or not PairArmMotor:IsA("Motor6D") then PairArmMotor=nil;return end
 PairArmOriginal=PairArmMotor.Transform
 PairArmConnection=RunService.RenderStepped:Connect(function()
  if PairMode~="手拉手" or not PairArmMotor or not PairArmMotor.Parent then RestorePairArm();return end
  local c2=LP.Character
  local h=c2 and c2:FindFirstChildOfClass("Humanoid")
  local moving=h and h.MoveDirection.Magnitude>0.08
  local swing=moving and math.sin(os.clock()*7)*5 or 0
  PairArmMotor.Transform=CFrame.Angles(math.rad(-8),math.rad(4),math.rad(62+swing))
 end)
end
local function StopPair()
 PairMode="停止"
 if PairConnection then PairConnection:Disconnect();PairConnection=nil end
 RestorePairArm()
 local c=LP.Character
 local h=c and c:FindFirstChildOfClass("Humanoid")
 if h then h.AutoRotate=true end
end
local function StartPair(mode)
 if not PairTarget or not PairTarget.Parent then
  if WindUI.Notify then WindUI:Notify({Title="配人",Content="请先手动选择目标玩家",Duration=3}) end
  return
 end
 StopPair()
 PairMode=mode
 PairStarted=os.clock()
 if mode=="手拉手" then SetPairArmPose() end
 PairConnection=RunService.Heartbeat:Connect(function(dt)
  if not PairTarget or not PairTarget.Parent then StopPair();return end
  local myChar=LP.Character
  local targetChar=PairTarget.Character
  local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
  local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
  local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
  if not myRoot or not myHum or not targetRoot or myHum.Health<=0 then return end
  local look=targetRoot.CFrame.LookVector
  local forward=Vector3.new(look.X,0,look.Z)
  if forward.Magnitude<0.001 then return end
  forward=forward.Unit
  local destination
  local goal
  if PairMode=="手拉手" then
   local right=targetRoot.CFrame.RightVector
   destination=targetRoot.Position+right*1.2
   destination=Vector3.new(destination.X,myRoot.Position.Y,destination.Z)
   goal=CFrame.lookAt(destination,destination+forward)
  else
   local offset=PairForward
   if PairMode=="往返移动" then
    offset=PairForward+math.sin((os.clock()-PairStarted)*PairSpeed)*PairAmplitude
   elseif PairMode=="背对背" then
    offset=-1.2
   end
   destination=targetRoot.Position+forward*offset
   destination=Vector3.new(destination.X,myRoot.Position.Y,destination.Z)
   local faceDirection=PairMode=="背对背" and -forward or (targetRoot.Position-destination)
   faceDirection=Vector3.new(faceDirection.X,0,faceDirection.Z)
   if faceDirection.Magnitude<0.001 then faceDirection=forward end
   goal=CFrame.lookAt(destination,destination+faceDirection.Unit)
  end
  local alpha=1-math.exp(-7*math.clamp(dt,0,0.05))
  myRoot.CFrame=myRoot.CFrame:Lerp(goal,alpha)
  myHum.AutoRotate=false
 end)
end
PairTab:Section({Title="目标玩家 | 手动选择"})
local PairDropdown
local function RefreshPairPlayers()
 local values=GetPairPlayers()
 if PairDropdown then
  PairDropdown:Refresh(values)
  if PairTarget and PairTarget.Parent then
   PairDropdown:Select(PairTarget.Name.." | "..PairTarget.DisplayName)
  else
   PairDropdown:Select("请选择目标玩家")
  end
 end
 local count=math.max(#values-1,0)
 return count
end
PairDropdown=PairTab:Dropdown({
 Title="选择目标玩家",
 Desc="这里只选择对象，不会传送或启动跟随；需要手动点击动作按钮",
 Values=GetPairPlayers(),
 Value="请选择目标玩家",
 SearchBarEnabled=true,
 Callback=function(value)
  StopPair()
  PairTarget=FindPairPlayer(value)
  if PairTarget and WindUI.Notify then
   WindUI:Notify({Title="配人",Content="已选择："..PairTarget.DisplayName.."，点击动作按钮开始实时跟随",Duration=3})
  end
 end
})
PairTab:Button({
 Title="刷新玩家列表",
 Desc="手动更新列表，不会自动选择或传送到任何玩家",
 Callback=function()
  local count=RefreshPairPlayers()
  if WindUI.Notify then WindUI:Notify({Title="配人",Content="玩家列表已刷新，共 "..count.." 人",Duration=2}) end
 end
})
Players.PlayerRemoving:Connect(function(p)
 if p==PairTarget then StopPair();PairTarget=nil end
end)
PairTab:Section({Title="跟随距离与速度"})
PairTab:Slider({Title="正前方距离",Value={Min=0,Max=6,Default=1.5},Step=0.5,Callback=function(v) PairForward=tonumber(v) or PairForward end})
PairTab:Slider({Title="往返幅度",Value={Min=0,Max=3,Default=1.2},Step=0.1,Callback=function(v) PairAmplitude=tonumber(v) or PairAmplitude end})
PairTab:Slider({Title="移动速度",Value={Min=0.5,Max=6,Default=2},Step=0.1,Callback=function(v) PairSpeed=tonumber(v) or PairSpeed end})
PairTab:Section({Title="动作选择 | 手动控制"})
PairTab:Dropdown({
 Title="自由选择动作",
 Desc="先选动作，再手动点击开始；切换选项不会自动执行",
 Values={"静止站位","往返移动","手拉手","背对背"},
 Value="静止站位",
 SearchBarEnabled=false,
 Callback=function(value) PairSelectedMode=value end
})
PairTab:Button({
 Title="开始",
 Desc="按当前选择的动作开始实时跟随",
 Callback=function()
  StartPair(PairSelectedMode)
 end
})
PairTab:Button({
 Title="关闭",
 Desc="停止跟随并恢复角色控制",
 Callback=function()
  StopPair()
  if WindUI.Notify then WindUI:Notify({Title="配人",Content="已关闭，角色控制已恢复",Duration=3}) end
 end
})
LP.CharacterAdded:Connect(function()
 StopPair()
end)
print("恩脚本已加载：公告 / 玩家 / 娱乐 / VC麦 / 传送 / 配人 / 飞行 / 穿墙 / 无限跳跃")

--================ 外国绘制 | 执行器绘制模块 ================--
-- 仅用于你自己开发/管理的 Roblox 游戏调试；不包含自瞄或自动攻击。
local FESPEnv=(getgenv and getgenv()) or _G
pcall(function() if FESPEnv.__EnForeignDrawCleanup then FESPEnv.__EnForeignDrawCleanup() end end)
local FESP={Running=false,Players=true,NPCs=true,Names=true,Health=true,Distance=true,Boxes=true,Tracers=false,HeadDots=false,Skeleton=false,Chams=false,TeamCheck=false,MaxDistance=1000,Objects={},NPCList={},LastNPCScan=0,Connections={}}
local FESPColor=Color3.fromRGB(70,210,255)
local FESPTeamColor=Color3.fromRGB(80,255,150)
local FESPRed=Color3.fromRGB(255,75,85)
local FESPCamera=workspace.CurrentCamera
local FESPLinks={
 {"Head","UpperTorso"},{"UpperTorso","LowerTorso"},
 {"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},
 {"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},
 {"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},
 {"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"}
}
local FESPR6Links={{"Head","Torso"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"}}
local function FESPNew(kind)
 local ok,obj=pcall(function() return Drawing.new(kind) end)
 if notok then return nil end
 return obj
end
local function FESPHideObject(o)
 if o then pcall(function() o.Visible=false end) end
end
local function FESPRemoveObject(o)
 if o then pcall(function() o:Remove() end) end
end
local function FESPRecord()
 return {Box=FESPNew("Square"),Name=FESPNew("Text"),Info=FESPNew("Text"),HealthBack=FESPNew("Line"),HealthFill=FESPNew("Line"),Tracer=FESPNew("Line"),Head=FESPNew("Circle"),Bones={}}
end
local function FESPStyle(r)
 if r.Box then r.Box.Thickness=1.5;r.Box.Filled=false;r.Box.Color=FESPColor;r.Box.Visible=false end
 for _,k in ipairs({"Name","Info"}) do local o=r[k];if o then o.Size=13;o.Center=true;o.Outline=true;o.Color=Color3.new(1,1,1);o.Visible=false end end
 for _,k in ipairs({"HealthBack","HealthFill","Tracer"}) do local o=r[k];if o then o.Thickness=2;o.Visible=false end end
 if r.HealthBack then r.HealthBack.Color=Color3.fromRGB(25,25,30) end
 if r.HealthFill then r.HealthFill.Color=FESPTeamColor end
 if r.Tracer then r.Tracer.Color=FESPColor end
 if r.Head then r.Head.Radius=3;r.Head.Filled=true;r.Head.Color=FESPColor;r.Head.Visible=false end
end
local function FESPGetRecord(key)
 if not FESP.Objects[key] then
  local r=FESPRecord();FESPStyle(r);FESP.Objects[key]=r
 end
 return FESP.Objects[key]
end
local function FESPHide(r)
 for _,k in ipairs({"Box","Name","Info","HealthBack","HealthFill","Tracer","Head"}) do FESPHideObject(r[k]) end
 for _,o in ipairs(r.Bones) do FESPHideObject(o) end
 if r.Highlight then pcall(function() r.Highlight.Enabled=false end) end
end
local function FESPClearRecord(key)
 local r=FESP.Objects[key]
 if not r then return end
 for _,k in ipairs({"Box","Name","Info","HealthBack","HealthFill","Tracer","Head"}) do FESPRemoveObject(r[k]) end
 for _,o in ipairs(r.Bones) do FESPRemoveObject(o) end
 if r.Highlight then pcall(function() r.Highlight:Destroy() end) end
 FESP.Objects[key]=nil
end
local function FESPProject(pos)
 local cam=workspace.CurrentCamera
 if not cam then return nil end
 local v,on=cam:WorldToViewportPoint(pos)
 if not on or v.Z<=0 then return nil end
 return Vector2.new(v.X,v.Y),v.Z
end
local function FESPTeamAllowed(plr)
 if not FESP.TeamCheck or not plr then return true end
 if not LP.Team or not plr.Team then return true end
 return LP.Team~=plr.Team
end
local function FESPDraw(model,key,plr)
 local r=FESPGetRecord(key)
 local hum=model and model:FindFirstChildOfClass("Humanoid")
 local root=model and (model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso"))
 local head=model and model:FindFirstChild("Head")
 if not model or not model.Parent or not hum or not root or hum.Health<=0 or (plr and not FESPTeamAllowed(plr)) then FESPHide(r);return end
 local cam=workspace.CurrentCamera
 if not cam then FESPHide(r);return end
 local dist=(cam.CFrame.Position-root.Position).Magnitude
 if dist>FESP.MaxDistance then FESPHide(r);return end
 local topPart=head or root
 local top=FESPProject(topPart.Position+Vector3.new(0,topPart.Size.Y*.6,0))
 local bottom=FESPProject(root.Position-Vector3.new(0,hum.HipHeight+root.Size.Y*.65,0))
 local center,z=FESPProject(root.Position)
 if not top or not bottom or not center then FESPHide(r);return end
 local h=math.max(8,math.abs(bottom.Y-top.Y))
 local w=math.max(5,h*.48)
 local x=center.X-w/2
 local y=math.min(top.Y,bottom.Y)
 local color=(plr and plr.TeamColor and FESP.TeamCheck) and plr.TeamColor.Color or FESPColor
 if FESP.Boxes and r.Box then r.Box.Position=Vector2.new(x,y);r.Box.Size=Vector2.new(w,h);r.Box.Color=color;r.Box.Visible=true else FESPHideObject(r.Box) end
 if FESP.Names and FESP.Players or FESP.Names and not plr then
  if r.Name then r.Name.Text=(plr and (plr.DisplayName or plr.Name) or model.Name);r.Name.Position=Vector2.new(center.X,y-16);r.Name.Color=color;r.Name.Visible=true end
 else FESPHideObject(r.Name) end
 if FESP.Health or FESP.Distance then
  local parts={}
  if FESP.Health then table.insert(parts,math.floor(hum.Health).."/"..math.floor(hum.MaxHealth)) end
  if FESP.Distance then table.insert(parts,math.floor(dist).."m") end
  if r.Info then r.Info.Text=table.concat(parts,"  ");r.Info.Position=Vector2.new(center.X,bottom.Y+3);r.Info.Visible=#parts>0 end
 else FESPHideObject(r.Info) end
 if FESP.Health and r.HealthBack and r.HealthFill then
  local bx=x-5;r.HealthBack.From=Vector2.new(bx,y);r.HealthBack.To=Vector2.new(bx,bottom.Y);r.HealthBack.Visible=true
  local ratio=math.clamp(hum.Health/math.max(hum.MaxHealth,1),0,1)
  r.HealthFill.From=Vector2.new(bx,bottom.Y);r.HealthFill.To=Vector2.new(bx,bottom.Y-h*ratio);r.HealthFill.Color=Color3.fromRGB(255*(1-ratio),220*ratio,70);r.HealthFill.Visible=true
 else FESPHideObject(r.HealthBack);FESPHideObject(r.HealthFill) end
 if FESP.Tracers and r.Tracer then r.Tracer.From=Vector2.new(cam.ViewportSize.X/2,cam.ViewportSize.Y);r.Tracer.To=center;r.Tracer.Color=color;r.Tracer.Visible=true else FESPHideObject(r.Tracer) end
 if FESP.HeadDots and r.Head and head then
  local hp=FESPProject(head.Position);if hp then r.Head.Position=hp;r.Head.Visible=true else FESPHideObject(r.Head) end
 else FESPHideObject(r.Head) end
 if FESP.Skeleton then
  local links=(model:FindFirstChild("UpperTorso") and FESPLinks) or FESPR6Links
  for i,link in ipairs(links) do
   local a=model:FindFirstChild(link[1]);local b=model:FindFirstChild(link[2])
   if a and b then
    local pa=FESPProject(a.Position);local pb=FESPProject(b.Position)
    if pa and pb then
     local line=r.Bones[i] or FESPNew("Line");r.Bones[i]=line
     if line then line.From=pa;line.To=pb;line.Color=color;line.Thickness=1.4;line.Visible=true end
    elseif r.Bones[i] then FESPHideObject(r.Bones[i]) end
   elseif r.Bones[i] then FESPHideObject(r.Bones[i]) end
  end
  for i=#links+1,#r.Bones do FESPHideObject(r.Bones[i]) end
 else for _,o in ipairs(r.Bones) do FESPHideObject(o) end end
 if FESP.Chams then
  if not r.Highlight then
   local ok,hl=pcall(function() local v=Instance.new("Highlight");v.Name="恩脚本_外国绘制";v.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;v.Parent=workspace;return v end)
   if ok then r.Highlight=hl end
  end
  if r.Highlight then r.Highlight.Adornee=model;r.Highlight.FillColor=color;r.Highlight.OutlineColor=color;r.Highlight.FillTransparency=.82;r.Highlight.OutlineTransparency=.1;r.Highlight.Enabled=true end
 elseif r.Highlight then pcall(function() r.Highlight.Enabled=false end) end
end
local function FESPScanNPCs()
 FESP.NPCList={}
 local playerChars={}
 for _,p in ipairs(Players:GetPlayers()) do if p.Character then playerChars[p.Character]=true end end
 for _,obj in ipairs(workspace:GetDescendants()) do
  if obj:IsA("Model") and not playerChars[obj] and obj~=LP.Character and obj:FindFirstChildOfClass("Humanoid") and (obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso")) then
   table.insert(FESP.NPCList,obj)
  end
 end
 FESP.LastNPCScan=os.clock()
end
local function FESPStop()
 FESP.Running=false
 for _,c in ipairs(FESP.Connections) do pcall(function() c:Disconnect() end) end
 table.clear(FESP.Connections)
 for key in pairs(FESP.Objects) do FESPClearRecord(key) end
end
FESPEnv.__EnForeignDrawCleanup=FESPStop
local function FESPStart()
 if FESP.Running then return end
 if not Drawing or type(Drawing.new)~="function" then
  if WindUI.Notify then WindUI:Notify({Title="外国绘制",Content="当前执行器不支持 Drawing API",Duration=4}) end
  return
 end
 FESP.Running=true
 table.insert(FESP.Connections,RunService.RenderStepped:Connect(function()
  if not FESP.Running then return end
  local alive={}
  if FESP.Players then
   for _,p in ipairs(Players:GetPlayers()) do
    if p~=LP and p.Character then local key="P_"..p.UserId;alive[key]=true;pcall(FESPDraw,p.Character,key,p) end
   end
  end
  if FESP.NPCs then
   if os.clock()-FESP.LastNPCScan>2 then FESPScanNPCs() end
   for i,m in ipairs(FESP.NPCList) do local key="N_"..tostring(m);alive[key]=true;pcall(FESPDraw,m,key,nil) end
  end
  for key in pairs(FESP.Objects) do if not alive[key] then FESPClearRecord(key) end end
 end))
 if WindUI.Notify then WindUI:Notify({Title="外国绘制",Content="绘制已启动",Duration=3}) end
end
ForeignDrawTab:Section({Title="绘制控制 | 执行器 Drawing"})
ForeignDrawTab:Button({Title="点击启动绘制",Desc="启动实时玩家与 NPC 绘制",Callback=FESPStart})
ForeignDrawTab:Button({Title="点击关闭绘制",Desc="停止更新并清除全部绘制对象",Callback=FESPStop})
ForeignDrawTab:Section({Title="绘制对象"})
ForeignDrawTab:Toggle({Title="玩家绘制",Value=true,Callback=function(v) FESP.Players=v end})
ForeignDrawTab:Toggle({Title="NPC 绘制",Value=true,Callback=function(v) FESP.NPCs=v end})
ForeignDrawTab:Toggle({Title="队伍过滤",Value=false,Callback=function(v) FESP.TeamCheck=v end})
ForeignDrawTab:Section({Title="显示内容"})
ForeignDrawTab:Toggle({Title="名称",Value=true,Callback=function(v) FESP.Names=v end})
ForeignDrawTab:Toggle({Title="方框",Value=true,Callback=function(v) FESP.Boxes=v end})
ForeignDrawTab:Toggle({Title="血量数值与血条",Value=true,Callback=function(v) FESP.Health=v end})
ForeignDrawTab:Toggle({Title="距离",Value=true,Callback=function(v) FESP.Distance=v end})
ForeignDrawTab:Toggle({Title="骨骼",Value=false,Callback=function(v) FESP.Skeleton=v end})
ForeignDrawTab:Toggle({Title="头部圆点",Value=false,Callback=function(v) FESP.HeadDots=v end})
ForeignDrawTab:Toggle({Title="底部射线",Value=false,Callback=function(v) FESP.Tracers=v end})
ForeignDrawTab:Toggle({Title="高亮轮廓",Value=false,Callback=function(v) FESP.Chams=v end})
ForeignDrawTab:Slider({Title="最大绘制距离",Value={Min=100,Max=1000,Default=1000},Step=50,Callback=function(v) FESP.MaxDistance=tonumber(v) or 1000 end})
ForeignDrawTab:Button({Title="清理绘制对象",Callback=FESPStop})
LP.CharacterAdded:Connect(function() task.wait(1);if FESP.Running then FESPScanNPCs() end end)
