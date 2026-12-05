local P,R,U,L,M,V,T,H=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("Lighting"),game.Players.LocalPlayer:GetMouse(),game:GetService("VirtualInputManager"),game:GetService("TeleportService"),game:GetService("HttpService")
local LP,Cam=P.LocalPlayer,workspace.CurrentCamera
local ok,pg=pcall(function()return gethui()end);if not ok or not pg then pg=game:GetService("CoreGui")end
if pg:FindFirstChild("LEP_V3")then pg.LEP_V3:Destroy()end

local lsg=Instance.new("ScreenGui",pg);lsg.Name="LEP_Load";lsg.IgnoreGuiInset=true
local lbg=Instance.new("Frame",lsg);lbg.Size=UDim2.new(0,310,0,125);lbg.Position=UDim2.new(0.5,-155,0.5,-62);lbg.BackgroundColor3=Color3.fromRGB(12,14,20);Instance.new("UICorner",lbg).CornerRadius=UDim.new(0,14);local lst=Instance.new("UIStroke",lbg);lst.Color=Color3.fromRGB(0,255,210);lst.Thickness=2
local ltt=Instance.new("TextLabel",lbg);ltt.Size=UDim2.new(1,0,0,45);ltt.Position=UDim2.new(0,0,0,8);ltt.BackgroundTransparency=1;ltt.Text="⚡ ลูกอีแพลว V3 ULTIMATE ⚡";ltt.TextColor3=Color3.fromRGB(0,255,210);ltt.Font=Enum.Font.GothamBlack;ltt.TextSize=18
local lsub=Instance.new("TextLabel",lbg);lsub.Size=UDim2.new(1,0,0,20);lsub.Position=UDim2.new(0,0,0,52);lsub.BackgroundTransparency=1;lsub.Text="กำลังติดตั้งระบบทั้งหมด... 0%";lsub.TextColor3=Color3.fromRGB(200,210,230);lsub.Font=Enum.Font.GothamBold;lsub.TextSize=12
local lbar=Instance.new("Frame",lbg);lbar.Size=UDim2.new(0.84,0,0,10);lbar.Position=UDim2.new(0.08,0,0,84);lbar.BackgroundColor3=Color3.fromRGB(30,35,50);Instance.new("UICorner",lbar).CornerRadius=UDim.new(1,0)
local lfill=Instance.new("Frame",lbar);lfill.Size=UDim2.new(0,0,1,0);lfill.BackgroundColor3=Color3.fromRGB(0,255,210);Instance.new("UICorner",lfill).CornerRadius=UDim.new(1,0)
for i=1,100,5 do lfill.Size=UDim2.new(i/100,0,1,0);lsub.Text="กำลังติดตั้งระบบทั้งหมด... "..i.."%";task.wait(0.02)end
lsub.Text="พร้อมใช้งานครบทุกฟังก์ชัน!";task.wait(0.3);lsg:Destroy()

local sg=Instance.new("ScreenGui",pg);sg.Name="LEP_V3";sg.ResetOnSpawn=false;sg.IgnoreGuiInset=true
local fov=Instance.new("Frame",sg);fov.AnchorPoint=Vector2.new(0.5,0.5);fov.Position=UDim2.new(0.5,0,0.5,0);fov.Size=UDim2.new(0,200,0,200);fov.BackgroundTransparency=1;fov.Visible=false
Instance.new("UICorner",fov).CornerRadius=UDim.new(1,0);local fs=Instance.new("UIStroke",fov);fs.Color=Color3.fromRGB(0,255,210);fs.Thickness=1.5
local xhair=Instance.new("Frame",sg);xhair.AnchorPoint=Vector2.new(0.5,0.5);xhair.Position=UDim2.new(0.5,0,0.5,0);xhair.Size=UDim2.new(0,14,0,14);xhair.BackgroundTransparency=1;xhair.Visible=false
local xh1=Instance.new("Frame",xhair);xh1.Size=UDim2.new(1,0,0,2);xh1.Position=UDim2.new(0,0,0.5,-1);xh1.BackgroundColor3=Color3.fromRGB(0,255,210);xh1.BorderSizePixel=0
local xh2=Instance.new("Frame",xhair);xh2.Size=UDim2.new(0,2,1,0);xh2.Position=UDim2.new(0.5,-1,0,0);xh2.BackgroundColor3=Color3.fromRGB(0,255,210);xh2.BorderSizePixel=0

local ob=Instance.new("TextButton",sg);ob.Size=UDim2.new(0,48,0,48);ob.Position=UDim2.new(0.04,0,0.16,0);ob.BackgroundColor3=Color3.fromRGB(14,16,24);ob.Text="⚡";ob.TextColor3=Color3.fromRGB(0,255,210);ob.TextSize=24;ob.Font=Enum.Font.GothamBlack;Instance.new("UICorner",ob).CornerRadius=UDim.new(0,14);local os=Instance.new("UIStroke",ob);os.Color=Color3.fromRGB(0,255,210);os.Thickness=2
local mf=Instance.new("Frame",sg);mf.Size=UDim2.new(0,380,0,305);mf.Position=UDim2.new(0.5,-190,0.5,-152);mf.BackgroundColor3=Color3.fromRGB(12,14,20);mf.Active=true;mf.Draggable=true;Instance.new("UICorner",mf).CornerRadius=UDim.new(0,16);local ms=Instance.new("UIStroke",mf);ms.Color=Color3.fromRGB(0,255,210);ms.Thickness=1.8
ob.MouseButton1Click:Connect(function()mf.Visible=not mf.Visible end)

local hd=Instance.new("Frame",mf);hd.Size=UDim2.new(1,0,0,40);hd.BackgroundColor3=Color3.fromRGB(18,21,30);Instance.new("UICorner",hd).CornerRadius=UDim.new(0,16)
local tt=Instance.new("TextLabel",hd);tt.Size=UDim2.new(1,-50,1,0);tt.Position=UDim2.new(0,15,0,0);tt.BackgroundTransparency=1;tt.Text="⚡ ลูกอีแพลว V3 • ULTIMATE";tt.TextColor3=Color3.fromRGB(0,255,210);tt.Font=Enum.Font.GothamBlack;tt.TextSize=14;tt.TextXAlignment=Enum.TextXAlignment.Left
local cb=Instance.new("TextButton",hd);cb.Size=UDim2.new(0,28,0,28);cb.Position=UDim2.new(1,-34,0.5,-14);cb.BackgroundColor3=Color3.fromRGB(255,65,85);cb.Text="✕";cb.TextColor3=Color3.new(1,1,1);cb.Font=Enum.Font.GothamBold;cb.TextSize=13;Instance.new("UICorner",cb).CornerRadius=UDim.new(0,8);cb.MouseButton1Click:Connect(function()mf.Visible=false end)

local tb=Instance.new("Frame",mf);tb.Position=UDim2.new(0.03,0,0.16,0);tb.Size=UDim2.new(0.28,0,0.8,0);tb.BackgroundColor3=Color3.fromRGB(18,21,30);Instance.new("UICorner",tb).CornerRadius=UDim.new(0,12)
local tl=Instance.new("UIListLayout",tb);tl.Padding=UDim.new(0,6);tl.HorizontalAlignment=Enum.HorizontalAlignment.Center;tl.VerticalAlignment=Enum.VerticalAlignment.Center
local pb=Instance.new("Frame",mf);pb.Position=UDim2.new(0.33,0,0.16,0);pb.Size=UDim2.new(0.64,0,0.8,0);pb.BackgroundColor3=Color3.fromRGB(18,21,30);Instance.new("UICorner",pb).CornerRadius=UDim.new(0,12)
local lang,curTab="th",1
local acCol=Color3.fromRGB(0,255,210)
local langItems,acObjs,toggles,trCache={},{},{},{}
local function RegLang(obj,th,en,fn)table.insert(langItems,{o=obj,t=th,e=en,f=fn})end
local function TranslateText(txt,target)
    if target=="th"or target=="en"then return nil end
    local key=target.."_"..txt;if trCache[key]then return trCache[key]end
    local clean=txt:gsub("^%s*","")
    local okRes,res=pcall(function()
        local api="https://translate.googleapis.".."com/translate_a/single?client=gtx&sl=en&tl="..target.."&dt=t&q="..H:UrlEncode(clean)
        local raw=game:HttpGet(api);local dec=H:JSONDecode(raw);return dec[1][1][1]
    end)
    if okRes and res then trCache[key]=res;return res end
    return clean
end
local function SetLang(l)
    lang=l:lower()
    task.spawn(function()
        for _,v in pairs(langItems)do
            if v.f then v.f(lang)
            else
                if lang=="th"then v.o.Text=v.t
                elseif lang=="en"then v.o.Text=v.e
                else local pad=v.e:match("^(%s*)")or"";local tr=TranslateText(v.e,lang);if tr then v.o.Text=pad..tr end end
            end
        end
    end)
end
local function SetTheme(ac,bg,sub)
    acCol=ac;fs.Color=ac;os.Color=ac;ms.Color=ac;ob.TextColor3=ac;tt.TextColor3=ac;xh1.BackgroundColor3=ac;xh2.BackgroundColor3=ac
    mf.BackgroundColor3=bg;hd.BackgroundColor3=sub;tb.BackgroundColor3=sub;pb.BackgroundColor3=sub
    for _,v in pairs(acObjs)do if v.check and v.check()then v.o[v.p]=ac end end
end

local tabs,pages={},{}
local function Tab(th,en,cSz)
    local idx=#tabs+1
    local b=Instance.new("TextButton",tb);b.Size=UDim2.new(0.88,0,0,36);b.BackgroundColor3=Color3.fromRGB(28,32,45);b.Font=Enum.Font.GothamBold;b.Text=th;b.TextColor3=Color3.fromRGB(180,190,210);b.TextSize=11;Instance.new("UICorner",b).CornerRadius=UDim.new(0,9)
    RegLang(b,th,en);table.insert(acObjs,{o=b,p="BackgroundColor3",check=function()return curTab==idx end})
    local p=Instance.new("ScrollingFrame",pb);p.Size=UDim2.new(1,0,1,0);p.BackgroundTransparency=1;p.ScrollBarThickness=3;p.ScrollBarImageColor3=acCol;p.CanvasSize=UDim2.new(0,0,0,cSz or 700);p.Visible=false
    table.insert(acObjs,{o=p,p="ScrollBarImageColor3",check=function()return true end})
    local l=Instance.new("UIListLayout",p);l.Padding=UDim.new(0,6);l.HorizontalAlignment=Enum.HorizontalAlignment.Center;Instance.new("UIPadding",p).PaddingTop=UDim.new(0,8)
    b.MouseButton1Click:Connect(function()curTab=idx;for _,v in pairs(pages)do v.Visible=false end;for _,v in pairs(tabs)do v.BackgroundColor3=Color3.fromRGB(28,32,45);v.TextColor3=Color3.fromRGB(180,190,210)end;p.Visible=true;b.BackgroundColor3=acCol;b.TextColor3=Color3.fromRGB(12,14,20)end)
    table.insert(tabs,b);table.insert(pages,p);return p,b
end

local st={aim=false,sil=false,trig=false,tm=false,part="Head",fov=false,rad=100,hb=false,hbp="Head",hsz=10,esp=false,trc=false,xh=false,fb=false,xray=false,cfov=70,fly=false,fsp=60,spd=false,wsp=50,jp=false,jpv=80,ij=false,nc=false,plat=false,lowg=false,frz=false,ctp=false,spec=false,flw=false,god=false,inv=false,sz=1,rbw=false,spin=false,nsit=false,avoid=false,afk=false,ac=false,cps=15,look=false,dodge=false,parry=false,grp=false,fps=false,skel=false,hbar=false,wep=false,nofog=false,tp3=false,ncam=false,water=false,orbit=false,swim=false,cdel=false,vspd=false,vval=100,resp=false,eauto=false,col=false,fdead=false,ff=false,hdls=false,mute=false}
local tpIdx,tpTg,savedPos,lastDeath=0,nil,nil,nil

local function Add(p,th,en,key,fn)
    local b=Instance.new("TextButton",p);b.Size=UDim2.new(0.92,0,0,30);b.BackgroundColor3=Color3.fromRGB(28,32,45);b.Text="  "..th;b.TextColor3=Color3.new(1,1,1);b.Font=Enum.Font.GothamBold;b.TextSize=11;b.TextXAlignment=Enum.TextXAlignment.Left;Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    RegLang(b,"  "..th,"  "..en);table.insert(acObjs,{o=b,p="TextColor3",check=function()return st[key]end})
    local pill=Instance.new("Frame",b);pill.Size=UDim2.new(0,34,0,16);pill.Position=UDim2.new(1,-42,0.5,-8);pill.BackgroundColor3=Color3.fromRGB(50,55,70);Instance.new("UICorner",pill).CornerRadius=UDim.new(1,0)
    table.insert(acObjs,{o=pill,p="BackgroundColor3",check=function()return st[key]end})
    local dot=Instance.new("Frame",pill);dot.Size=UDim2.new(0,12,0,12);dot.Position=UDim2.new(0,2,0.5,-6);dot.BackgroundColor3=Color3.new(1,1,1);Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
    local function setState(val)st[key]=val;pill.BackgroundColor3=val and acCol or Color3.fromRGB(50,55,70);dot.Position=val and UDim2.new(1,-14,0.5,-6)or UDim2.new(0,2,0.5,-6);b.TextColor3=val and acCol or Color3.new(1,1,1);if fn then fn(val)end end
    table.insert(toggles,setState)
    b.MouseButton1Click:Connect(function()setState(not st[key])end)
end
local function Val(p,th,en,fn)
    local b=Instance.new("TextButton",p);b.Size=UDim2.new(0.92,0,0,30);b.BackgroundColor3=Color3.fromRGB(34,40,56);b.Text=th;b.TextColor3=acCol;b.Font=Enum.Font.GothamBold;b.TextSize=11;Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    RegLang(b,th,en);table.insert(acObjs,{o=b,p="TextColor3",check=function()return true end});b.MouseButton1Click:Connect(function()fn(b)end);return b
end
local function Sld(p,th,en,mn,mx,df,cb)
    local curV=df
    local f=Instance.new("Frame",p);f.Size=UDim2.new(0.92,0,0,40);f.BackgroundColor3=Color3.fromRGB(24,28,40);Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
    local lb=Instance.new("TextLabel",f);lb.Size=UDim2.new(1,-16,0,16);lb.Position=UDim2.new(0,8,0,3);lb.BackgroundTransparency=1;lb.Text=th..": "..df;lb.TextColor3=Color3.fromRGB(220,230,245);lb.TextSize=11;lb.Font=Enum.Font.GothamBold;lb.TextXAlignment=Enum.TextXAlignment.Left
    RegLang(lb,th,en,function(l)if l=="th"then lb.Text=th..": "..curV elseif l=="en"then lb.Text=en..": "..curV else local tr=TranslateText(en,l)or en;lb.Text=tr..": "..curV end end)
    local bg=Instance.new("Frame",f);bg.Position=UDim2.new(0,8,0,24);bg.Size=UDim2.new(1,-16,0,8);bg.BackgroundColor3=Color3.fromRGB(45,50,68);Instance.new("UICorner",bg).CornerRadius=UDim.new(1,0)
    local pc=math.clamp((df-mn)/(mx-mn),0,1);local fl=Instance.new("Frame",bg);fl.Size=UDim2.new(pc,0,1,0);fl.BackgroundColor3=acCol;Instance.new("UICorner",fl).CornerRadius=UDim.new(1,0)
    table.insert(acObjs,{o=fl,p="BackgroundColor3",check=function()return true end})
    local kb=Instance.new("TextButton",bg);kb.Size=UDim2.new(0,16,0,16);kb.Position=UDim2.new(pc,-8,0.5,-8);kb.BackgroundColor3=Color3.new(1,1,1);kb.Text="";Instance.new("UICorner",kb).CornerRadius=UDim.new(1,0)
    local dg=false
    kb.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=true end end)
    U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=false end end)
    U.InputChanged:Connect(function(i)if dg and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local x=math.clamp((i.Position.X-bg.AbsolutePosition.X)/bg.AbsoluteSize.X,0,1);kb.Position=UDim2.new(x,-8,0.5,-8);fl.Size=UDim2.new(x,0,1,0);curV=math.floor(mn+x*(mx-mn));local base=(lang=="th"and th)or(lang=="en"and en)or(TranslateText(en,lang)or en);lb.Text=base..": "..curV;cb(curV)end end)
end
local p1,t1=Tab("⚔️ ต่อสู้","⚔️ Combat",580)
local p2=Tab("👁️ มองทะลุ","👁️ Visual",580)
local p3=Tab("🕊️ เคลื่อนที่","🕊️ Move",1060)
local p4=Tab("🛡️ ตัวละคร","🛡️ Player",780)
local p5=Tab("⚙️ ตั้งค่า","⚙️ Settings",640)
t1.BackgroundColor3=acCol;t1.TextColor3=Color3.fromRGB(12,14,20);p1.Visible=true

Add(p1,"🎯 Aimbot (ล็อกจอ)","🎯 Aimbot (Cam)","aim")
Add(p1,"👻 Silent Aim (ไม่ล็อกจอ)","👻 Silent Aim","sil")
Add(p1,"🔫 Trigger Bot (ยิงออโต้)","🔫 Trigger Bot","trig")
Add(p1,"👀 หันตัวตามเป้า (Look At)","👀 Look At Target","look")
Add(p1,"↩️ ถอยหลบอัตโนมัติ (Dodge)","↩️ Auto Dodge","dodge")
Add(p1,"🛡️ ปัดป้องอัตโนมัติ (Parry)","🛡️ Auto Parry","parry")
Add(p1,"🕸️ ยิงใยโหนตัว (Grapple)","🕸️ Grapple Hook","grp")
Add(p1,"🤝 เช็กทีม (ไม่ล็อกเพื่อน)","🤝 Team Check","tm")
local bPt=Val(p1,"📍 จุดเล็ง: หัว (Head)","📍 Target: Head",function(b)st.part=st.part=="Head"and"Torso"or"Head";b.Text=lang=="th"and("📍 จุดเล็ง: "..(st.part=="Head"and"หัว (Head)"or"ตัว (Torso)"))or("📍 Target: "..st.part)end)
RegLang(bPt,"","",function(l)bPt.Text=l=="th"and("📍 จุดเล็ง: "..(st.part=="Head"and"หัว (Head)"or"ตัว (Torso)"))or("📍 Target: "..st.part)end)
Add(p1,"⭕ วงกลม FOV","⭕ FOV Circle","fov",function(s)fov.Visible=s end)
Sld(p1,"📏 ขนาดวงกลม FOV","📏 FOV Radius",30,350,100,function(v)st.rad=v;fov.Size=UDim2.new(0,v*2,0,v*2)end)
Add(p1,"💥 Hitbox ขยายเป้า","💥 Hitbox Expander","hb")
local bHb=Val(p1,"🎯 จุดขยาย: หัว (Head)","🎯 Expand: Head",function(b)st.hbp=st.hbp=="Head"and"Torso"or"Head";b.Text=lang=="th"and("🎯 จุดขยาย: "..(st.hbp=="Head"and"หัว (Head)"or"ตัว (Torso)"))or("🎯 Expand: "..st.hbp)end)
RegLang(bHb,"","",function(l)bHb.Text=l=="th"and("🎯 จุดขยาย: "..(st.hbp=="Head"and"หัว (Head)"or"ตัว (Torso)"))or("🎯 Expand: "..st.hbp)end)
Sld(p1,"🗿 ขนาดเป้า Hitbox","🗿 Hitbox Size",2,50,10,function(v)st.hsz=v end)

local hudLbl=Instance.new("TextLabel",sg);hudLbl.Size=UDim2.new(0,180,0,26);hudLbl.Position=UDim2.new(0.5,-90,0,6);hudLbl.BackgroundColor3=Color3.fromRGB(12,14,20);hudLbl.BackgroundTransparency=0.3;hudLbl.TextColor3=acCol;hudLbl.Font=Enum.Font.GothamBold;hudLbl.TextSize=12;hudLbl.Visible=false;Instance.new("UICorner",hudLbl).CornerRadius=UDim.new(0,8)
Add(p2,"📊 แถบวัด FPS & Ping","📊 FPS & Ping HUD","fps",function(s)hudLbl.Visible=s end)
Add(p2,"👁️ มองทะลุกรอบ+ชื่อ+ระยะ","👁️ ESP Box + Name + Dist","esp")
Add(p2,"🦴 โครงกระดูก (Skeleton)","🦴 Skeleton ESP","skel")
Add(p2,"❤️ หลอดเลือดข้างกรอบ","❤️ Health Bar ESP","hbar")
Add(p2,"🗡️ โชว์อาวุธในมือศัตรู","🗡️ Show Enemy Tool","wep")
Add(p2,"〰️ เส้นนำทาง (Tracers)","〰️ Player Tracers","trc")
Add(p2,"➕ เป้าเล็งกลางจอ (Crosshair)","➕ Custom Crosshair","xh",function(s)xhair.Visible=s end)
Add(p2,"☀️ สว่างทั้งแมพ (Fullbright)","☀️ Fullbright","fb",function(s)L.Brightness=s and 3 or 1;L.GlobalShadows=not s;L.ClockTime=s and 14 or L.ClockTime end)
Add(p2,"🌫️ ลบหมอกในฉาก (No Fog)","🌫️ Remove Fog","nofog",function(s)L.FogEnd=s and 9e9 or 1000 end)
Add(p2,"🧱 กำแพงโปร่งใส (X-Ray)","🧱 X-Ray Walls","xray",function(s)for _,v in pairs(workspace:GetDescendants())do if v:IsA("BasePart")and not v:IsDescendantOf(LP.Character or workspace)and v.Size.Magnitude>15 then v.LocalTransparencyModifier=s and 0.6 or 0 end end end)
Add(p2,"👤 ปลดล็อกมุมมองบุคคลที่ 3","👤 Unlock 3rd Person","tp3",function(s)if s then LP.CameraMode=Enum.CameraMode.Classic;LP.CameraMinZoomDistance=0.5 end end)
Add(p2,"📷 กล้องทะลุกำแพง","📷 Noclip Camera","ncam",function(s)LP.DevCameraOcclusionMode=s and Enum.DevCameraOcclusionMode.Invisicam or Enum.DevCameraOcclusionMode.Zoom end)
Sld(p2,"🎥 มุมมองกว้าง (Camera FOV)","🎥 Camera FOV",70,120,70,function(v)st.cfov=v;Cam.FieldOfView=v end)
Val(p2,"🔭 ปลดล็อกซูมไกลไม่จำกัด","🔭 Unlock Max Zoom",function()LP.CameraMaxZoomDistance=99999;LP.DevCameraOcclusionMode=Enum.DevCameraOcclusionMode.Invisicam end)
local bv,airPart
Add(p3,"🕊️ บิน (Fly)","🕊️ Fly","fly",function(s)if bv then bv:Destroy();bv=nil end;local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");if s and r then bv=Instance.new("BodyVelocity",r);bv.MaxForce=Vector3.new(9e9,9e9,9e9)end end)
Sld(p3,"🚀 ความเร็วบิน","🚀 Fly Speed",10,300,60,function(v)st.fsp=v end)
Add(p3,"⚡ วิ่งไว (Speed)","⚡ WalkSpeed","spd",function(s)local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then h.WalkSpeed=s and st.wsp or 16 end end)
Sld(p3,"👟 ความเร็ววิ่ง","👟 Speed Value",16,250,50,function(v)st.wsp=v;if st.spd and LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")then LP.Character:FindFirstChildOfClass("Humanoid").WalkSpeed=v end end)
Add(p3,"🦘 กระโดดสูง (Jump)","🦘 Jump Power","jp",function(s)local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then h.UseJumpPower=true;h.JumpPower=s and st.jpv or 50 end end)
Sld(p3,"⬆️ แรงกระโดด","⬆️ Jump Value",50,300,80,function(v)st.jpv=v;if st.jp and LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")then LP.Character:FindFirstChildOfClass("Humanoid").JumpPower=v end end)
Add(p3,"🪽 กระโดดไม่จำกัด","🪽 Infinite Jump","ij")
Add(p3,"🧱 ทะลุกำแพง (Noclip)","🧱 Noclip","nc",function(s)if not s and LP.Character then for _,v in pairs(LP.Character:GetDescendants())do if v:IsA("BasePart")then v.CanCollide=true end end end end)
Add(p3,"🛸 เสกพื้นใต้เท้า (Air Walk)","🛸 Air Platform","plat",function(s)if not s and airPart then airPart:Destroy();airPart=nil end end)
Add(p3,"🌊 เดินบนผิวน้ำ (Water Walk)","🌊 Walk on Water","water")
Add(p3,"🏊 ว่ายน้ำกลางอากาศ","🏊 Swim in Air","swim",function(s)local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then h:SetStateEnabled(Enum.HumanoidStateType.GettingUp,not s);if s then h:ChangeState(Enum.HumanoidStateType.Swimming)end end end)
Val(p3,"💨 พุ่งไปข้างหน้า (Dash)","💨 Dash Forward",function()local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");if r then r.CFrame=r.CFrame*CFrame.new(0,0,-25)end end)
Add(p3,"🌙 แรงโน้มถ่วงต่ำ (Low Gravity)","🌙 Low Gravity","lowg",function(s)workspace.Gravity=s and 45 or 196.2 end)
Add(p3,"❄️ ล็อกตัวค้างกลางอากาศ","❄️ Freeze in Air","frz",function(s)local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");if r then r.Anchored=s end end)
Add(p3,"🗑️ คลิกลบสิ่งกีดขวาง","🗑️ Click Delete Part","cdel")
Add(p3,"🏎️ เร่งความเร็วรถ (Vehicle)","🏎️ Vehicle Speed","vspd")
Sld(p3,"🏁 แรงม้ารถ (Vehicle Spd)","🏁 Vehicle Power",50,500,100,function(v)st.vval=v end)
Val(p3,"📌 บันทึกจุดยืน (Save Pos)","📌 Save Position",function(b)local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");if r then savedPos=r.CFrame;b.Text=lang=="th"and"📌 บันทึกพิกัดแล้ว!"or"📌 Position Saved!"end end)
Val(p3,"📍 วาร์ปกลับจุดที่บันทึก","📍 Load Saved Pos",function()local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");if r and savedPos then r.CFrame=savedPos end end)
Add(p3,"🖱️ คลิกวาร์ป (Click TP)","🖱️ Click TP","ctp")
Val(p3,"⚡ วาร์ปไปหลังศัตรูใกล้สุด","⚡ TP Behind Nearest",function()local t=GetClosest();local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");if t and r then r.CFrame=t.CFrame*CFrame.new(0,0,4)end end)
Val(p3,"👤 เลือกคน: ยังไม่เลือก","👤 Select: None",function(b)local ls={}for _,p in pairs(P:GetPlayers())do if p~=LP then table.insert(ls,p)end end;if #ls==0 then tpTg=nil;b.Text=lang=="th"and"👤 ไม่มีคนอื่น"or"👤 No Players";return end;tpIdx=(tpIdx%#ls)+1;tpTg=ls[tpIdx];b.Text="👤 "..tpTg.Name end)
Val(p3,"🌀 วาร์ปไปหา (TP)","🌀 Teleport to Player",function()local r1=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");local r2=tpTg and tpTg.Character and tpTg.Character:FindFirstChild("HumanoidRootPart");if r1 and r2 then r1.CFrame=r2.CFrame*CFrame.new(0,0,3)end end)
Add(p3,"🪐 บินวนรอบคน (Orbit)","🪐 Orbit Target","orbit")
Add(p3,"🏃 เดินตามคน (Follow)","🏃 Follow Player","flw")
Add(p3,"🎥 ส่องดูคน (Spectate)","🎥 Spectate Player","spec",function(s)if not s and LP.Character then Cam.CameraSubject=LP.Character:FindFirstChildOfClass("Humanoid")end end)

local origSz={}
local function SetScale(v)st.sz=v;local c=LP.Character;local h=c and c:FindFirstChildOfClass("Humanoid");if not h then return end;local r15=false;for _,n in pairs({"BodyHeightScale","BodyWidthScale","BodyDepthScale","HeadScale"})do local s=h:FindFirstChild(n);if s then s.Value=v;r15=true end end;if not r15 then for _,p in pairs(c:GetDescendants())do if p:IsA("BasePart")and p.Name~="HumanoidRootPart"then if not origSz[p]then origSz[p]=p.Size end;p.Size=origSz[p]*v elseif p:IsA("Motor6D")then if not origSz[p]then origSz[p]={p.C0,p.C1}end;p.C0=CFrame.new(origSz[p][1].Position*v)*(origSz[p][1]-origSz[p][1].Position);p.C1=CFrame.new(origSz[p][2].Position*v)*(origSz[p][2]-origSz[p][2].Position)end end;h.HipHeight=(v-1)*2.5 end end
local function SetInv(s)local c=LP.Character;if not c then return end;for _,v in pairs(c:GetDescendants())do if(v:IsA("BasePart")and v.Name~="HumanoidRootPart")or v:IsA("Decal")then v.Transparency=s and 1 or 0 elseif v:IsA("BillboardGui")then v.Enabled=not s end end;local h=c:FindFirstChildOfClass("Humanoid");if h then h.DisplayDistanceType=s and Enum.HumanoidDisplayDistanceType.None or Enum.HumanoidDisplayDistanceType.Viewer end end

Add(p4,"🖱️ Auto Click (คลิกออโต้)","🖱️ Auto Click","ac")
Sld(p4,"⚡ ความไวคลิก (ครั้ง/วิ)","⚡ Click Speed (CPS)",1,50,15,function(v)st.cps=v end)
Add(p4,"🔘 กดปุ่ม E อัตโนมัติ","🔘 Auto Interact (E)","eauto")
Add(p4,"🧲 ดูดของ/เหรียญอัตโนมัติ","🧲 Auto Collect Items","col")
Add(p4,"🛡️ อมตะ (God Mode)","🛡️ God Mode","god")
Add(p4,"♻️ เกิดใหม่จุดเดิมทันที","♻️ Auto Respawn Pos","resp")
Add(p4,"👻 ล่องหน+ซ่อนชื่อ","👻 Invisible + Hide Name","inv",SetInv)
Add(p4,"🎃 หัวล่องหน (Headless)","🎃 Headless Visual","hdls",function(s)local hd=LP.Character and LP.Character:FindFirstChild("Head");if hd then hd.Transparency=s and 1 or 0;for _,d in pairs(hd:GetChildren())do if d:IsA("Decal")then d.Transparency=s and 1 or 0 end end end end)
Add(p4,"🔮 ตัวละครเกราะพลังงาน","🔮 ForceField Body","ff",function(s)local c=LP.Character;if not c then return end;for _,v in pairs(c:GetDescendants())do if v:IsA("BasePart")then v.Material=s and Enum.Material.ForceField or Enum.Material.Plastic end end end)
Add(p4,"😵 แกล้งตาย (Fake Dead)","😵 Fake Dead","fdead",function(s)local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then h.PlatformStand=s end end)
Sld(p4,"🦖 ขยายตัว (เท่า)","🦖 Character Scale",1,10,1,SetScale)
Add(p4,"🌈 ตัวละครสีรุ้ง (Rainbow)","🌈 Rainbow Character","rbw")
Add(p4,"🌪️ หมุนตัวรอบทิศ (Spin)","🌪️ Spin Bot","spin")
Add(p4,"🪑 กันนั่งเก้าอี้ (Anti-Sit)","🪑 Anti-Sit","nsit")
Add(p4,"🕳️ กันตกเหว (Anti-Void)","🕳️ Anti-Void","avoid")
Add(p4,"💤 กันหลุด AFK","💤 Anti-AFK","afk")
Val(p4,"💀 รีเซ็ตตัวละคร","💀 Reset Character",function()local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then h.Health=0 end end)

local popLangs={{"th","🇹🇭 ไทย (Thai)"},{"en","🇺🇸 อังกฤษ (English)"},{"ja","🇯🇵 ญี่ปุ่น (Japanese)"},{"ko","🇰🇷 เกาหลี (Korean)"},{"zh-CN","🇨🇳 จีน (Chinese)"},{"vi","🇻🇳 เวียดนาม (Vietnamese)"},{"id","🇮🇩 อินโดนีเซีย (Indonesian)"},{"ru","🇷🇺 รัสเซีย (Russian)"},{"es","🇪🇸 สเปน (Spanish)"},{"fr","🇫🇷 ฝรั่งเศส (French)"},{"de","🇩🇪 เยอรมัน (German)"},{"ar","🇸🇦 อาหรับ (Arabic)"},{"hi","🇮🇳 อินเดีย (Hindi)"}}
local lIdx=1
Val(p5,"🌐 เลือกภาษา: 🇹🇭 ไทย (Thai)","🌐 Select Lang: 🇹🇭 Thai",function(b)
    lIdx=(lIdx%#popLangs)+1;local code,name=popLangs[lIdx][1],popLangs[lIdx][2]
    b.Text="🌐 "..name;SetLang(code)
end)
local lBoxFrame=Instance.new("Frame",p5);lBoxFrame.Size=UDim2.new(0.92,0,0,32);lBoxFrame.BackgroundColor3=Color3.fromRGB(24,28,40);Instance.new("UICorner",lBoxFrame).CornerRadius=UDim.new(0,8)
local lInput=Instance.new("TextBox",lBoxFrame);lInput.Size=UDim2.new(0.65,0,1,0);lInput.Position=UDim2.new(0,8,0,0);lInput.BackgroundTransparency=1;lInput.PlaceholderText="พิมพ์รหัสประเทศ เช่น pt, it, tr...";lInput.Text="";lInput.TextColor3=Color3.new(1,1,1);lInput.Font=Enum.Font.GothamBold;lInput.TextSize=11;lInput.TextXAlignment=Enum.TextXAlignment.Left
local lGo=Instance.new("TextButton",lBoxFrame);lGo.Size=UDim2.new(0.3,0,0,24);lGo.Position=UDim2.new(0.68,0,0.5,-12);lGo.BackgroundColor3=acCol;lGo.Text="แปลภาษา";lGo.TextColor3=Color3.fromRGB(12,14,20);lGo.Font=Enum.Font.GothamBlack;lGo.TextSize=11;Instance.new("UICorner",lGo).CornerRadius=UDim.new(0,6)
table.insert(acObjs,{o=lGo,p="BackgroundColor3",check=function()return true end})
lGo.MouseButton1Click:Connect(function()if lInput.Text~=""then SetLang(lInput.Text:gsub("%s+",""))end end)

Val(p5,"🎨 ธีม 1: ไซเบอร์เขียวมินต์","🎨 Theme 1: Cyber Teal",function()SetTheme(Color3.fromRGB(0,255,210),Color3.fromRGB(12,14,20),Color3.fromRGB(18,21,30))end)
Val(p5,"🎨 ธีม 2: ดำแดงดุดัน","🎨 Theme 2: Crimson Red",function()SetTheme(Color3.fromRGB(255,55,75),Color3.fromRGB(18,10,12),Color3.fromRGB(28,16,20))end)
Val(p5,"🎨 ธีม 3: ม่วงนีออน","🎨 Theme 3: Neon Purple",function()SetTheme(Color3.fromRGB(185,85,255),Color3.fromRGB(16,12,24),Color3.fromRGB(25,18,36))end)
Val(p5,"🎨 ธีม 4: ทองหรูหรา","🎨 Theme 4: Royal Gold",function()SetTheme(Color3.fromRGB(255,200,50),Color3.fromRGB(18,16,12),Color3.fromRGB(28,24,18))end)
Val(p5,"🎨 ธีม 5: ฟ้าสว่าง","🎨 Theme 5: Ocean Blue",function()SetTheme(Color3.fromRGB(0,180,255),Color3.fromRGB(10,16,26),Color3.fromRGB(16,24,38))end)
Val(p5,"🎨 ธีม 6: ขาวคลีน (Light)","🎨 Theme 6: Light Mode",function()SetTheme(Color3.fromRGB(0,140,255),Color3.fromRGB(235,240,248),Color3.fromRGB(215,222,235))end)
function GetClosest()local best,dist=nil,st.fov and st.rad or math.huge;local mid=Vector2.new(Cam.ViewportSize.X/2,Cam.ViewportSize.Y/2);for _,p in pairs(P:GetPlayers())do if p~=LP and p.Character and(not st.tm or p.Team~=LP.Team)then local hm=p.Character:FindFirstChildOfClass("Humanoid");local pt=st.part=="Head"and p.Character:FindFirstChild("Head")or p.Character:FindFirstChild("HumanoidRootPart");if hm and hm.Health>0 and pt then local pos,vis=Cam:WorldToViewportPoint(pt.Position);if vis then local d=(Vector2.new(pos.X,pos.Y)-mid).Magnitude if d<dist then dist=d;best=pt end end end end end;return best end

pcall(function()local mt=getrawmetatable(game);local old=mt.__index;setreadonly(mt,false);mt.__index=newcclosure(function(t,k)if st.sil and not checkcaller()and t:IsA("Mouse")and(k=="Hit"or k=="Target")then local tg=GetClosest()if tg then return k=="Hit"and CFrame.new(tg.Position)or tg end end return old(t,k)end);setreadonly(mt,true)end)

local waterPart,grpRope,grpAtt0,grpAtt1
M.Button1Down:Connect(function()
    if st.ctp and M.Hit and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")then LP.Character.HumanoidRootPart.CFrame=CFrame.new(M.Hit.Position+Vector3.new(0,3,0))end
    if st.cdel and M.Target and not M.Target.Locked then M.Target:Destroy()end
    if st.grp and M.Hit and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")then
        local r=LP.Character.HumanoidRootPart
        if grpRope then grpRope:Destroy()end;if grpAtt0 then grpAtt0:Destroy()end;if grpAtt1 then grpAtt1:Destroy()end
        grpAtt0=Instance.new("Attachment",r);grpAtt1=Instance.new("Attachment",workspace.Terrain);grpAtt1.WorldPosition=M.Hit.Position
        grpRope=Instance.new("RopeConstraint",r);grpRope.Attachment0=grpAtt0;grpRope.Attachment1=grpAtt1;grpRope.Visible=true;grpRope.Color=BrickColor.new("Bright green");grpRope.Length=(r.Position-M.Hit.Position).Magnitude*0.5
        task.delay(0.6,function()if grpRope then grpRope:Destroy()end;if grpAtt0 then grpAtt0:Destroy()end;if grpAtt1 then grpAtt1:Destroy()end end)
    end
end)

LP.CharacterAdded:Connect(function(c)
    local h=c:WaitForChild("Humanoid",5)
    if h then h.Died:Connect(function()local r=c:FindFirstChild("HumanoidRootPart");if r then lastDeath=r.CFrame end end)end
    if st.resp and lastDeath then local r=c:WaitForChild("HumanoidRootPart",5);if r then task.wait(0.2);r.CFrame=lastDeath end end
end)

LP.Idled:Connect(function()if st.afk then pcall(function()game:GetService("VirtualUser"):CaptureController();game:GetService("VirtualUser"):ClickButton2(Vector2.new())end)end end)
R.Stepped:Connect(function()if st.nc and LP.Character then for _,v in pairs(LP.Character:GetDescendants())do if v:IsA("BasePart")then v.CanCollide=false end end end end)
U.JumpRequest:Connect(function()if st.ij and LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")then LP.Character:FindFirstChildOfClass("Humanoid"):ChangeState(3)end end)

local espFolder=Instance.new("Folder",sg);espFolder.Name="ESP_2D"
local skelFolder=Instance.new("Folder",sg);skelFolder.Name="SKEL_2D"
local espBoxes,skelLines={},{}
local bones={{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"Head","Torso"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"}}
local function ClearESP(p)
    if espBoxes[p]then espBoxes[p]:Destroy();espBoxes[p]=nil end
    if skelLines[p]then for _,ln in pairs(skelLines[p])do ln:Destroy()end;skelLines[p]=nil end
    local ln=espFolder:FindFirstChild("Ln_"..p.Name);if ln then ln:Destroy()end
end
P.PlayerRemoving:Connect(ClearESP)
local orbAng,fpsCnt,fpsLast=0,0,tick()
R.RenderStepped:Connect(function()
    fpsCnt=fpsCnt+1
    if tick()-fpsLast>=0.5 then
        if st.fps then local ping=math.floor(LP:GetNetworkPing()*1000);hudLbl.TextColor3=acCol;hudLbl.Text="FPS: "..(fpsCnt*2).." | Ping: "..ping.."ms"end
        fpsCnt=0;fpsLast=tick()
    end
    local myC=LP.Character;local myR=myC and myC:FindFirstChild("HumanoidRootPart");local myH=myC and myC:FindFirstChildOfClass("Humanoid")
    if st.aim then local t=GetClosest()if t then Cam.CFrame=CFrame.new(Cam.CFrame.Position,t.Position)end end
    if st.trig and M.Target then local tc=M.Target:FindFirstAncestorOfClass("Model");local tp=tc and P:GetPlayerFromCharacter(tc);if tp and tp~=LP and(not st.tm or tp.Team~=LP.Team)then local tool=myC and myC:FindFirstChildOfClass("Tool");if tool then tool:Activate()end end end
    if st.look and myR then local t=GetClosest()if t then myR.CFrame=CFrame.new(myR.Position,Vector3.new(t.Position.X,myR.Position.Y,t.Position.Z))end end
    if st.dodge and myR then local t=GetClosest()if t and(t.Position-myR.Position).Magnitude<14 then myR.CFrame=myR.CFrame*CFrame.new(0,0,6)end end
    if st.parry and myC then local t=GetClosest()if t and(t.Position-myR.Position).Magnitude<12 then local tl=myC:FindFirstChildOfClass("Tool");if tl then tl:Activate()end end end
    if st.fly and bv and myH then bv.Velocity=myH.MoveDirection.Magnitude>0 and Cam.CFrame.LookVector*st.fsp or Vector3.zero end
    if st.plat and myR then if not airPart then airPart=Instance.new("Part",workspace);airPart.Size=Vector3.new(6,0.5,6);airPart.Anchored=true;airPart.Transparency=0.7;airPart.Color=acCol end;airPart.CFrame=CFrame.new(myR.Position-Vector3.new(0,3.2,0))end
    if st.water and myR then
        if not waterPart then waterPart=Instance.new("Part",workspace);waterPart.Size=Vector3.new(12,0.5,12);waterPart.Anchored=true;waterPart.Transparency=1 end
        local ray=workspace:Raycast(myR.Position+Vector3.new(0,2,0),Vector3.new(0,-8,0))
        if ray and ray.Material==Enum.Material.Water then waterPart.CFrame=CFrame.new(myR.Position.X,ray.Position.Y,myR.Position.Z);waterPart.CanCollide=true else waterPart.CanCollide=false end
    elseif waterPart then waterPart:Destroy();waterPart=nil end
    if st.swim and myH then myH:ChangeState(Enum.HumanoidStateType.Swimming)end
    if st.vspd and myH and myH.SeatPart and myH.SeatPart:IsA("VehicleSeat")then myH.SeatPart.MaxSpeed=st.vval end
    if st.spin and myR then myR.CFrame=myR.CFrame*CFrame.Angles(0,math.rad(25),0)end
    if st.avoid and myR and myR.Position.Y<-150 then myR.CFrame=CFrame.new(0,50,0)end
    if st.orbit and myR and tpTg and tpTg.Character and tpTg.Character:FindFirstChild("HumanoidRootPart")then orbAng=(orbAng+0.15)%(math.pi*2);local tr=tpTg.Character.HumanoidRootPart;myR.CFrame=CFrame.new(tr.Position+Vector3.new(math.cos(orbAng)*8,2,math.sin(orbAng)*8),tr.Position)end
    if st.flw and myH and tpTg and tpTg.Character and tpTg.Character:FindFirstChild("HumanoidRootPart")then myH:MoveTo(tpTg.Character.HumanoidRootPart.Position)end
    if st.spec and tpTg and tpTg.Character and tpTg.Character:FindFirstChildOfClass("Humanoid")then Cam.CameraSubject=tpTg.Character:FindFirstChildOfClass("Humanoid")end

    for _,p in pairs(P:GetPlayers())do if p~=LP then
        local c=p.Character;local rt=c and c:FindFirstChild("HumanoidRootPart");local hm=c and c:FindFirstChildOfClass("Humanoid")
        if(st.esp or st.trc or st.hbar)and c and rt and hm and hm.Health>0 then
            local pos,vis=Cam:WorldToViewportPoint(rt.Position)
            if vis then
                local bx=espBoxes[p]
                if not bx then
                    bx=Instance.new("Frame",espFolder);bx.BackgroundTransparency=1
                    local sk=Instance.new("UIStroke",bx);sk.Name="Sk";sk.Thickness=1.5
                    local tx=Instance.new("TextLabel",bx);tx.Name="Tx";tx.Size=UDim2.new(0,180,0,20);tx.Position=UDim2.new(0.5,-90,0,-22);tx.BackgroundTransparency=1;tx.Font=Enum.Font.GothamBold;tx.TextSize=12;tx.TextStrokeTransparency=0.2
                    local ln=Instance.new("Frame",espFolder);ln.Name="Ln_"..p.Name;ln.AnchorPoint=Vector2.new(0.5,0.5);ln.BorderSizePixel=0
                    espBoxes[p]=bx
                end
                local ln=espFolder:FindFirstChild("Ln_"..p.Name)
                local col=(not st.tm or p.Team~=LP.Team)and acCol or Color3.fromRGB(0,170,255)
                local top=Cam:WorldToViewportPoint(rt.Position+Vector3.new(0,3,0));local bot=Cam:WorldToViewportPoint(rt.Position-Vector3.new(0,3.5,0))
                local hgt=math.abs(top.Y-bot.Y);local wdt=hgt*0.65
                bx.Visible=st.esp or st.hbar;bx.Size=UDim2.new(0,wdt,0,hgt);bx.Position=UDim2.new(0,pos.X-wdt/2,0,top.Y)
                bx.Sk.Transparency=st.esp and 0 or 1;bx.Sk.Color=col;bx.Tx.Visible=st.esp;bx.Tx.TextColor3=col
                local dst=myR and math.floor((myR.Position-rt.Position).Magnitude)or 0
                local wepTxt=""
                if st.wep then local tl=c:FindFirstChildOfClass("Tool");if tl then wepTxt=" ["..tl.Name.."]"end end
                bx.Tx.Text=p.Name.." ["..math.floor(hm.Health).."] ("..dst.."m)"..wepTxt
                local hb=bx:FindFirstChild("HBar")
                if st.hbar then
                    if not hb then hb=Instance.new("Frame",bx);hb.Name="HBar";hb.BorderSizePixel=0 end
                    local pct=math.clamp(hm.Health/math.max(1,hm.MaxHealth),0,1)
                    hb.Visible=true;hb.Size=UDim2.new(0,3,pct,0);hb.Position=UDim2.new(0,-6,1-pct,0);hb.BackgroundColor3=Color3.fromHSV(pct*0.33,1,1)
                elseif hb then hb.Visible=false end
                if st.trc and ln then
                    local p1v=Vector2.new(Cam.ViewportSize.X/2,Cam.ViewportSize.Y);local p2v=Vector2.new(pos.X,pos.Y);local df=p2v-p1v
                    ln.Visible=true;ln.BackgroundColor3=col;ln.Size=UDim2.new(0,df.Magnitude,0,1.5);ln.Position=UDim2.new(0,(p1v.X+p2v.X)/2,0,(p1v.Y+p2v.Y)/2);ln.Rotation=math.deg(math.atan2(df.Y,df.X))
                elseif ln then ln.Visible=false end
            else if espBoxes[p]then espBoxes[p].Visible=false;local ln=espFolder:FindFirstChild("Ln_"..p.Name);if ln then ln.Visible=false end end end
        else ClearESP(p)end
        if st.skel and c and hm and hm.Health>0 then
            if not skelLines[p]then skelLines[p]={}end
            for i,bn in ipairs(bones)do
                local pA,pB=c:FindFirstChild(bn[1]),c:FindFirstChild(bn[2])
                local ln=skelLines[p][i]
                if pA and pB then
                    local v1,vis1=Cam:WorldToViewportPoint(pA.Position);local v2,vis2=Cam:WorldToViewportPoint(pB.Position)
                    if vis1 and vis2 then
                        if not ln then ln=Instance.new("Frame",skelFolder);ln.AnchorPoint=Vector2.new(0.5,0.5);ln.BorderSizePixel=0;skelLines[p][i]=ln end
                        local d=Vector2.new(v2.X-v1.X,v2.Y-v1.Y);ln.Visible=true;ln.BackgroundColor3=acCol;ln.Size=UDim2.new(0,d.Magnitude,0,1.2);ln.Position=UDim2.new(0,(v1.X+v2.X)/2,0,(v1.Y+v2.Y)/2);ln.Rotation=math.deg(math.atan2(d.Y,d.X))
                    elseif ln then ln.Visible=false end
                elseif ln then ln.Visible=false end
            end
        elseif skelLines[p]then for _,ln in pairs(skelLines[p])do ln:Destroy()end;skelLines[p]=nil end
    end end
end)

task.spawn(function()while sg.Parent do if st.ac then local tool=LP.Character and LP.Character:FindFirstChildOfClass("Tool");if tool then tool:Activate()end;pcall(function()local x,y=Cam.ViewportSize.X/2,Cam.ViewportSize.Y/2;V:SendMouseButtonEvent(x,y,0,true,game,0);V:SendMouseButtonEvent(x,y,0,false,game,0)end)end;task.wait(1/math.max(1,st.cps))end end)
task.spawn(function()local hue=0;while sg.Parent do
    hue=(hue+0.03)%1
    local myR=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    for _,p in pairs(P:GetPlayers())do if p~=LP and p.Character then
        local c=p.Character;local hd,rt=c:FindFirstChild("Head"),c:FindFirstChild("HumanoidRootPart")
        local ene=not st.tm or p.Team~=LP.Team
        if hd then local onH=st.hb and st.hbp=="Head"and ene;hd.Size=onH and Vector3.new(st.hsz,st.hsz,st.hsz)or Vector3.new(2,1,1);hd.Transparency=onH and 0.6 or 0;hd.CanCollide=false;hd.Massless=onH end
        if rt then local onT=st.hb and st.hbp=="Torso"and ene;rt.Size=onT and Vector3.new(st.hsz,st.hsz,st.hsz)or Vector3.new(2,2,1);rt.Transparency=onT and 0.6 or 1;rt.CanCollide=false;rt.Massless=onT end
    end end
    local myC=LP.Character;local h=myC and myC:FindFirstChildOfClass("Humanoid")
    if h then if st.spd then h.WalkSpeed=st.wsp end;if st.jp then h.UseJumpPower=true;h.JumpPower=st.jpv end;if st.god then h.MaxHealth=9e9;h.Health=9e9 end;if st.nsit then h.Sit=false end end
    if st.rbw and myC then for _,v in pairs(myC:GetDescendants())do if v:IsA("BasePart")then v.Color=Color3.fromHSV(hue,1,1)end end end
    if st.inv then SetInv(true)end;if st.fb then L.Brightness=3;L.GlobalShadows=false end;if st.nofog then L.FogEnd=9e9 end
    if st.eauto then for _,v in pairs(workspace:GetDescendants())do if v:IsA("ProximityPrompt")and v.Enabled then pcall(function()fireproximityprompt(v)end)end end end
    if st.col and myR then for _,v in pairs(workspace:GetDescendants())do if v:IsA("TouchTransmitter")and v.Parent and v.Parent:IsA("BasePart")then pcall(function()firetouchinterest(myR,v.Parent,0);firetouchinterest(myR,v.Parent,1)end)end end end
    task.wait(0.15)
end end)
