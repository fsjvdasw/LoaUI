local a=(function()local a={}a.url=
[[https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua]]local b=
nil local c=false local d={}local function loadLibrary()if c then return b end c
=true local e,f=pcall(function()local e=loadstring if type(e)~='function'or
type(game.HttpGetAsync)~='function'then return nil end return e(game:
HttpGetAsync(a.url))()end)if e and type(f)=='table'then b=f pcall(function()b.
SetIconsType('lucide')end)end return b end function a.setType(e)local f=
loadLibrary()if f then pcall(function()f.SetIconsType(e)end)d={}end end function
a.ready()return loadLibrary()~=nil end function a.get(e)if type(e)~='string'or e
==''then return nil end if d[e]then return d[e]end local f=loadLibrary()if not f
then return nil end local g,h=pcall(function()return f.GetIcon(e)end)if g and
type(h)=='string'and h~=''then d[e]=h return h end return nil end function a.
image(e,f,g)g=g or{}local h=a.get(f)local i=Instance.new('ImageLabel')i.
BackgroundTransparency=1 i.BorderSizePixel=0 i.Image=h or''i.ImageTransparency=
if h then(g.Transparency or 0)else 1 i.Size=g.Size or UDim2.fromOffset(16,16)i.
Position=g.Position i.AnchorPoint=g.AnchorPoint i.ImageColor3=g.Color or Color3.
fromRGB(255,255,255)i.ZIndex=g.ZIndex i.Name=g.Name or'Icon'i.Visible=h~=nil i.
ScaleType=Enum.ScaleType.Fit i.Parent=e return i end return a end)()local b=(
function()local b=game:GetService('HttpService')local c={}c.root='Liquid'
local function available()return type(writefile)=='function'and type(readfile)==
'function'and type(isfile)=='function'and type(makefolder)=='function'end
function c.ready()return available()end local function placeFolder()return c.
root..'/'..tostring(game.PlaceId)end local function configPath(d)return
placeFolder()..'/'..tostring(d)..'.json'end local function ensureFolder()if not
available()then return end pcall(function()if type(isfolder)=='function'and not
isfolder(c.root)then makefolder(c.root)end end)pcall(function()if type(isfolder)
=='function'and not isfolder(placeFolder())then makefolder(placeFolder())end end
)end function c.save(d,e)if not available()then return false,
'executor does not support file saving'end e=e or d.configName or'default'
ensureFolder()local f={}for g,h in ipairs(d.controls)do if h.Flag and h.Flag~=''
then local i,j=pcall(function()if h.Serialize then return h:Serialize()end
return h:Get()end)if i then f[h.Flag]=j end end end local g,h=pcall(function()
return b:JSONEncode(f)end)if not g then return false,'could not encode config'
end local i=pcall(function()writefile(configPath(e),h)end)if not i then return
false,'could not write config'end return true,e end function c.load(d,e)if not
available()then return false,'executor does not support file reading'end e=e or
d.configName or'default'if type(isfile)=='function'and not isfile(configPath(e))
then return false,'config not found'end local f,g=pcall(function()return
readfile(configPath(e))end)if not f or type(g)~='string'then return false,
'could not read config'end local h,i=pcall(function()return b:JSONDecode(g)end)
if not h or type(i)~='table'then return false,'config is not valid'end for j,k
in ipairs(d.controls)do local l=k.Flag and i[k.Flag]if l~=nil then task.spawn(
function()local m=pcall(function()if k.Deserialize then k:Deserialize(l)else k:
Set(l)end end)if not m and d.Notify then d:Notify({Title='Config',Content=
tostring(k.Flag)..' could not be loaded',Type='error'})end end)end end return
true,e end function c.delete(d)if not available()then return false,
'executor does not support file deletion'end local e=configPath(d)if type(isfile
)=='function'and not isfile(e)then return false,'config not found'end if type(
delfile)=='function'then local f=pcall(function()delfile(e)end)return f end
return false,'executor does not support file deletion'end function c.list()if
not available()or type(listfiles)~='function'then return{}end local d,e=pcall(
function()return listfiles(placeFolder())end)if not d or type(e)~='table'then
return{}end local f={}for g,h in ipairs(e)do local i=tostring(h):match(
'([^/\\]+)%.json$')if i then table.insert(f,i)end end table.sort(f)return f end
return c end)()local c=(function()local c={}c.Name='Obsidian'c.Version='1.0.0'c.
Background=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(6,7,11)
),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(10,12,18)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(15,18,26))})c.BackgroundRotation=120 c.
BackgroundTransparency=0.02 c.WindowTransparency=0.04 c.Glass=Color3.fromRGB(255
,255,255)c.GlassTransparency=0.958 c.GlassGradient=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.
new(0.42,Color3.fromRGB(214,226,255)),ColorSequenceKeypoint.new(1,Color3.
fromRGB(255,255,255))})c.GlassGradientTransparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,0.88),NumberSequenceKeypoint.new(0.45,0.975),
NumberSequenceKeypoint.new(1,0.93)})c.Surface=Color3.fromRGB(255,255,255)c.
SurfaceTransparency=0.955 c.SurfaceHoverTransparency=0.915 c.
SurfaceActiveTransparency=0.88 c.Field=Color3.fromRGB(10,12,18)c.
FieldTransparency=0.35 c.FieldStrokeTransparency=0.86 c.ElementStroke=Color3.
fromRGB(255,255,255)c.ElementStrokeTransparency=0.94 c.
ElementStrokeHoverTransparency=0.86 c.RimTransparency=0.82 c.Divider=Color3.
fromRGB(255,255,255)c.DividerTransparency=0.93 c.Text=Color3.fromRGB(242,245,252
)c.TextMuted=Color3.fromRGB(150,158,178)c.TextDim=Color3.fromRGB(104,112,132)c.
TextDisabled=Color3.fromRGB(84,91,108)c.Accent=Color3.fromRGB(130,201,255)c.
AccentDeep=Color3.fromRGB(74,148,214)c.AccentTransparency=0 c.AccentGlow=0.58 c.
AccentShadow=Color3.fromRGB(96,178,255)c.AccentText=Color3.fromRGB(8,18,28)c.
Success=Color3.fromRGB(112,232,186)c.Warning=Color3.fromRGB(250,206,128)c.Error=
Color3.fromRGB(255,140,148)c.Info=Color3.fromRGB(130,201,255)c.Font=Enum.Font.
Gotham c.SemiboldFont=Enum.Font.GothamSemibold c.TitleFont=Enum.Font.GothamBold
c.MonoFont=Enum.Font.Code c.Corner=UDim.new(0,12)c.ElementCorner=UDim.new(0,10)c
.WindowCorner=UDim.new(0,18)c.PillCorner=UDim.new(1,0)c.WindowSize=UDim2.
fromOffset(632,442)c.SidebarWidth=158 c.HeaderHeight=54 c.StrokeThickness=1
return c end)()local d=(function()local d=game:GetService('TweenService')local e
=game:GetService('UserInputService')local f=game:GetService('TextService')local
g={}g.shadowAsset='rbxassetid://1316045217'function g.new(h,i,j)local k=Instance
.new(h)for l,m in pairs(i or{})do if l~='Parent'then pcall(function()k[l]=m end)
end end if j then for l,m in ipairs(j)do m.Parent=k end end if i and i.Parent
then k.Parent=i.Parent end return k end function g.corner(h,i)return g.new(
'UICorner',{Parent=h,CornerRadius=i or UDim.new(0,12)})end function g.stroke(h,i
,j,k)return g.new('UIStroke',{Parent=h,Color=i or Color3.fromRGB(255,255,255),
Transparency=j or 0,Thickness=k or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border
})end function g.gradient(h,i,j,k)return g.new('UIGradient',{Parent=h,Color=i or
ColorSequence.new(Color3.fromRGB(255,255,255)),Rotation=j or 90,Transparency=k
or NumberSequence.new(0)})end function g.padding(h,i,j,k,l)return g.new(
'UIPadding',{Parent=h,PaddingTop=UDim.new(0,i or 0),PaddingRight=UDim.new(0,j or
0),PaddingBottom=UDim.new(0,k or 0),PaddingLeft=UDim.new(0,l or 0)})end function
g.list(h,i)i=i or{}return g.new('UIListLayout',{Parent=h,Padding=i.Padding or
UDim.new(0,0),FillDirection=i.FillDirection or Enum.FillDirection.Vertical,
HorizontalAlignment=i.HorizontalAlignment or Enum.HorizontalAlignment.Left,
VerticalAlignment=i.VerticalAlignment or Enum.VerticalAlignment.Top,SortOrder=i.
SortOrder or Enum.SortOrder.LayoutOrder})end function g.text(h,i)i=i or{}local j
=g.new(i.ClassName or'TextLabel',{Parent=h,Name=i.Name,BackgroundTransparency=1,
BorderSizePixel=0,Text=i.Text or'',TextSize=i.TextSize or 14,Font=i.Font or Enum
.Font.Gotham,TextColor3=i.TextColor3 or Color3.fromRGB(255,255,255),
TextTransparency=i.TextTransparency or 0,TextXAlignment=i.TextXAlignment or Enum
.TextXAlignment.Left,TextYAlignment=i.TextYAlignment or Enum.TextYAlignment.
Center,Size=i.Size or UDim2.new(1,0,1,0),Position=i.Position,AnchorPoint=i.
AnchorPoint,TextWrapped=i.TextWrapped,TextTruncate=i.TextTruncate,AutomaticSize=
i.AutomaticSize,TextScaled=i.TextScaled,ZIndex=i.ZIndex,LayoutOrder=i.
LayoutOrder,ClipsDescendants=i.ClipsDescendants})j.RichText=i.RichText==true
return j end function g.sequence(h)local i={}for j,k in ipairs(h)do local l=if#h
==1 then 0 else(j-1)/(#h-1)table.insert(i,ColorSequenceKeypoint.new(l,k))end
return ColorSequence.new(i)end function g.numberSequence(h)local i={}for j,k in
ipairs(h)do local l=if#h==1 then 0 else(j-1)/(#h-1)table.insert(i,
NumberSequenceKeypoint.new(l,k))end return NumberSequence.new(i)end function g.
tween(h,i,j,k,l,m)local n=TweenInfo.new(i or 0.25,k or Enum.EasingStyle.Quint,l
or Enum.EasingDirection.Out,0,false,m or 0)local o=d:Create(h,n,j)o:Play()return
o end function g.shadow(h,i,j)return g.new('ImageLabel',{Parent=h,Name='Shadow',
BackgroundTransparency=1,BorderSizePixel=0,Image=g.shadowAsset,ImageColor3=
Color3.fromRGB(0,0,0),ImageTransparency=j or 0.45,ScaleType=Enum.ScaleType.Slice
,SliceCenter=Rect.new(250,250,250,250),Size=UDim2.new(1,i or 64,1,i or 64),
Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),ZIndex=0})end
function g.textWidth(h,i,j)local k,l=pcall(function()return f:GetTextSize(j or''
,i,h,Vector2.new(100000,100000)).X end)if k then return l end return#tostring(j
or'')*i*0.55 end function g.drag(h,i,j)j=j or{}local k=false local l=nil local m
=nil local n={}local function isIgnored(o)for p,q in ipairs(j.ignore or{})do if
o==q or o:IsDescendantOf(q)then return true end end return false end
local function finish()k=false l=nil if j.onEnd then j.onEnd()end end table.
insert(n,h.InputBegan:Connect(function(o)if o.UserInputType~=Enum.UserInputType.
MouseButton1 and o.UserInputType~=Enum.UserInputType.Touch then return end if o.
Target and isIgnored(o.Target)then return end k=true l=o.Position m=i.Position
if j.onStart then j.onStart()end table.insert(n,o.Changed:Connect(function()if o
.UserInputState==Enum.UserInputState.End then finish()end end))end))table.
insert(n,e.InputChanged:Connect(function(o)if not k or not l or not m then
return end if o.UserInputType~=Enum.UserInputType.MouseMovement and o.
UserInputType~=Enum.UserInputType.Touch then return end local p=o.Position-l
local q=m.X.Offset+p.X local r=m.Y.Offset+p.Y if j.viewport then local s=i.
Parent and i.Parent.AbsoluteSize or Vector2.new(1920,1080)q=math.clamp(q,-s.X/2+
80,s.X/2-80)r=math.clamp(r,-s.Y/2+30,s.Y/2-30)end i.Position=UDim2.new(m.X.Scale
,q,m.Y.Scale,r)end))return n end function g.hex(h)local i,j=pcall(function()
return h:ToHex()end)if i then return'#'..j:upper()end return'#FFFFFF'end return
g end)()local e=(function()local e=d local f=a local g={}g.__index=g local h={
info='info',success='circle-check',warning='triangle-alert',error='circle-x',
loading='loader'}local i=4 function g.new(j,k)k=k or{}local l=j.theme local m=
setmetatable({},g)m.window=j m.theme=l m.title=k.Title or k.title or
'Notification'm.content=k.Content or k.content or''m.type=k.Type or k.type or
'info'm.icon=k.Icon or k.icon or h[m.type]or'bell'm.closed=false m.hovered=false
local n=k.Color or l[({info='Info',success='Success',warning='Warning',error=
'Error'})[m.type]or'Info']if m.type=='error'then n=k.Color or l.Error end local
o=k.Duration or k.duration if o==nil then o=math.clamp(3+#m.content*0.035,3,9)
end m.duration=o m.item=e.new('Frame',{Parent=j.notificationContainer,Name=
'Notification',BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,BorderSizePixel=0,LayoutOrder=j:NextNotificationOrder()})m.
card=e.new('CanvasGroup',{Parent=m.item,Name='Card',BackgroundColor3=l.Glass,
BackgroundTransparency=0,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BorderSizePixel=0,Position=UDim2.new(0,56,0,0),GroupTransparency
=1})e.corner(m.card,UDim.new(0,14))e.gradient(m.card,l.GlassGradient,135,l.
GlassGradientTransparency)m.stroke=e.stroke(m.card,l.ElementStroke,1)e.padding(m
.card,13,14,13,13)local p=e.new('UIListLayout',{Parent=m.card,FillDirection=Enum
.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Top,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,12)})p.HorizontalAlignment=Enum.
HorizontalAlignment.Left local q=e.new('Frame',{Parent=m.card,BackgroundColor3=n
,BackgroundTransparency=0.86,Size=UDim2.fromOffset(30,30),BorderSizePixel=0,
LayoutOrder=1})e.corner(q,UDim.new(1,0))e.stroke(q,n,0.82)f.image(q,m.icon,{Size
=UDim2.fromOffset(15,15),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.
new(0.5,0.5),Color=n})local r=e.new('Frame',{Parent=m.card,
BackgroundTransparency=1,Size=UDim2.new(1,-42,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BorderSizePixel=0,LayoutOrder=2})e.new('UIListLayout',{Parent=r,
FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder,
Padding=UDim.new(0,3)})m.titleLabel=e.text(r,{Name='Title',Text=m.title,TextSize
=13,Font=l.SemiboldFont,TextColor3=l.Text,Size=UDim2.new(1,0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,TextWrapped=true,LayoutOrder=1})if m.content~=''then e.
text(r,{Name='Content',Text=m.content,TextSize=12,Font=l.Font,TextColor3=l.
TextMuted,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped
=true,TextTransparency=0.15,LayoutOrder=2})end e.corner(m.item,UDim.new(0,14))j:
Connect(m.item.MouseEnter,function()m.hovered=true end)j:Connect(m.item.
MouseLeave,function()m.hovered=false end)j:Connect(m.item.InputBegan,function(s)
if s.UserInputType==Enum.UserInputType.MouseButton1 or s.UserInputType==Enum.
UserInputType.Touch then m:Close()end end)table.insert(j.notifications,m)while#j
.notifications>i do local s=table.remove(j.notifications,1)if s and s~=m then s:
Close()end end task.spawn(function()e.tween(m.card,0.5,{GroupTransparency=0},
Enum.EasingStyle.Exponential)e.tween(m.card,0.55,{Position=UDim2.new(0,0,0,0)},
Enum.EasingStyle.Exponential)e.tween(m.stroke,0.4,{Transparency=l.
ElementStrokeTransparency})end)task.spawn(function()local s=0 while s<m.duration
and not m.closed and m.item.Parent do local t=task.wait(0.05)if not m.hovered
then s+=t end end m:Close()end)return m end function g:Close()if self.closed
then return end self.closed=true for j,k in ipairs(self.window.notifications)do
if k==self then table.remove(self.window.notifications,j)break end end if not
self.item.Parent then return end e.tween(self.card,0.3,{GroupTransparency=1},
Enum.EasingStyle.Quart)e.tween(self.stroke,0.2,{Transparency=1})local j=e.tween(
self.card,0.32,{Position=UDim2.new(0,56,0,0)},Enum.EasingStyle.Quart)j.Completed
:Wait()if self.item.Parent then self.item:Destroy()end end return g end)()local
f=(function()local f=d local g=a local h={}h.__index=h function h.new(i,j)j=j or
{}local k=i.theme local l=setmetatable({},h)l.window=i l.theme=k l.closed=false
l.dismissable=j.Dismissable~=false l.scrim=f.new('TextButton',{Parent=i.
overlayLayer,Name='PopupScrim',BackgroundColor3=Color3.fromRGB(2,3,6),
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Text='',
AutoButtonColor=false,ZIndex=20})l.scrimGroup=nil local m=f.new('CanvasGroup',{
Parent=l.scrim,Name='Popup',BackgroundColor3=k.Glass,BackgroundTransparency=0,
Size=UDim2.fromOffset(348,0),AutomaticSize=Enum.AutomaticSize.Y,Position=UDim2.
fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,
GroupTransparency=1,ZIndex=21})f.corner(m,UDim.new(0,16))f.gradient(m,k.
GlassGradient,135,k.GlassGradientTransparency)l.stroke=f.stroke(m,k.
ElementStroke,1)f.padding(m,18,18,16,18)f.new('UIListLayout',{Parent=m,
FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder,
Padding=UDim.new(0,8)})local n=f.new('Frame',{Parent=m,BackgroundTransparency=1,
Size=UDim2.new(1,0,0,22),LayoutOrder=1})g.image(n,j.Icon or'circle-alert',{Size=
UDim2.fromOffset(17,17),Position=UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0,
0.5),Color=k.Accent})l.titleLabel=f.text(n,{Text=j.Title or'Are you sure?',
TextSize=15,Font=k.SemiboldFont,TextColor3=k.Text,Size=UDim2.new(1,-26,1,0),
Position=UDim2.new(0,24,0,0),TextXAlignment=Enum.TextXAlignment.Left})if j.
Content and j.Content~=''then f.text(m,{Name='Content',Text=j.Content,TextSize=
13,Font=k.Font,TextColor3=k.TextMuted,Size=UDim2.new(1,0,0,0),AutomaticSize=true
,TextWrapped=true,LayoutOrder=2})end local o=f.new('Frame',{Parent=m,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,4),LayoutOrder=3})local p=j.
Buttons if type(p)~='table'or#p==0 then p={{Text='Close',Style='Secondary'}}end
local q=f.new('Frame',{Parent=m,BackgroundTransparency=1,Size=UDim2.new(1,0,0,0)
,AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=4})f.new('UIListLayout',{Parent=
q,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder
,Padding=UDim.new(0,7)})l.connections={}for r,s in ipairs(p)do local t=s.Style==
'Primary'or(r==#p and#p>1)local u=s.Style=='Danger'local v=f.new('TextButton',{
Parent=q,Name='Button',BackgroundColor3=if u then k.Error elseif t then k.Accent
else k.Surface,BackgroundTransparency=if t or u then 0.82 else 0.95,Size=UDim2.
new(1,0,0,34),BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=r})f.
corner(v,UDim.new(0,10))local w=f.stroke(v,if u then k.Error elseif t then k.
Accent else k.ElementStroke,if t or u then 0.7 else k.ElementStrokeTransparency)
local x=f.text(v,{Text=s.Text or'Confirm',TextSize=13,Font=k.SemiboldFont,
TextColor3=if t or u then k.Text else k.TextMuted,TextXAlignment=Enum.
TextXAlignment.Center,Size=UDim2.fromScale(1,1)})table.insert(l.connections,i:
Connect(v.MouseEnter,function()f.tween(v,0.18,{BackgroundTransparency=if t or u
then 0.72 else 0.9})f.tween(x,0.18,{TextColor3=k.Text})end))table.insert(l.
connections,i:Connect(v.MouseLeave,function()f.tween(v,0.18,{
BackgroundTransparency=if t or u then 0.82 else 0.95})f.tween(x,0.18,{TextColor3
=if t or u then k.Text else k.TextMuted})end))table.insert(l.connections,i:
Connect(v.MouseButton1Click,function()local y=s.Callback l:Close()if type(y)==
'function'then task.spawn(function()local z,A=pcall(y)if not z then i:Notify({
Title='Callback error',Content=tostring(A),Type='error'})end end)end end))end if
l.dismissable then table.insert(l.connections,i:Connect(l.scrim.
MouseButton1Click,function()l:Close()end))end f.tween(l.scrim,0.25,{
BackgroundTransparency=0.45})f.tween(m,0.4,{GroupTransparency=0},Enum.
EasingStyle.Exponential)f.tween(l.stroke,0.35,{Transparency=k.
ElementStrokeTransparency})return l end function h:Close()if self.closed then
return end self.closed=true for i,j in ipairs(self.connections)do if j.Connected
then j:Disconnect()end end if not self.scrim.Parent then return end local i=self
.scrim:FindFirstChild('Popup')f.tween(self.scrim,0.2,{BackgroundTransparency=1})
if i then f.tween(i,0.22,{GroupTransparency=1})f.tween(self.stroke,0.22,{
Transparency=1})end task.delay(0.25,function()if self.scrim.Parent then self.
scrim:Destroy()end end)end return h end)()local g=(function()local g=d local h=a
local i={}i.__index=i local j=3 local function avatarImage(k)if type(k)~=
'number'then return nil end return string.format(
'rbxthumb://type=AvatarHeadShot&id=%d&w=420&h=420',k)end function i.new(k,l)l=l
or{}local m=k.theme local n=setmetatable({},i)n.window=k n.closed=false n.
hovered=false local o=l.Avatar~=nil or l.UserId~=nil local p=l.Avatar or l.
UserId n.pill=g.new('CanvasGroup',{Parent=k.toastContainer,Name='Toast',
BackgroundColor3=m.Glass,BackgroundTransparency=0,Size=UDim2.new(0,0,0,0),
AutomaticSize=Enum.AutomaticSize.XY,Position=UDim2.new(0.5,0,0,-84),AnchorPoint=
Vector2.new(0.5,0),BorderSizePixel=0,GroupTransparency=1,ZIndex=2})g.corner(n.
pill,UDim.new(1,0))g.gradient(n.pill,m.GlassGradient,120,m.
GlassGradientTransparency)n.stroke=g.stroke(n.pill,m.ElementStroke,1)g.padding(n
.pill,11,if o then 22 else 20,11,if o then 11 else 20)local q=g.new(
'UIListLayout',{Parent=n.pill,FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.
new(0,12)})q.HorizontalAlignment=Enum.HorizontalAlignment.Center if o then local
r=g.new('Frame',{Parent=n.pill,BackgroundTransparency=1,Size=UDim2.fromOffset(34
,34),LayoutOrder=1})n.avatar=g.new('ImageLabel',{Parent=r,Name='Avatar',
BackgroundColor3=m.Surface,BackgroundTransparency=0.2,Image=avatarImage(p)or'',
BorderSizePixel=0,Size=UDim2.fromOffset(34,34),ImageTransparency=1})g.corner(n.
avatar,UDim.new(1,0))local s=g.stroke(n.avatar,m.Accent,0.65,1.5)n.avatarStroke=
s elseif l.Icon then local r=g.new('Frame',{Parent=n.pill,BackgroundColor3=m.
Accent,BackgroundTransparency=0.86,Size=UDim2.fromOffset(28,28),LayoutOrder=1})g
.corner(r,UDim.new(1,0))h.image(r,l.Icon,{Size=UDim2.fromOffset(14,14),Position=
UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),Color=m.Accent})end
local r=g.new('Frame',{Parent=n.pill,BackgroundTransparency=1,Size=UDim2.
fromOffset(0,0),AutomaticSize=Enum.AutomaticSize.XY,LayoutOrder=2})g.new(
'UIListLayout',{Parent=r,FillDirection=Enum.FillDirection.Vertical,SortOrder=
Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,1)})n.titleLabel=g.text(r,{Name=
'Title',Text=l.Title or'Welcome',TextSize=14,Font=m.SemiboldFont,TextColor3=m.
Text,Size=UDim2.fromOffset(0,17),AutomaticSize=true,LayoutOrder=1})n.
subtitleLabel=g.text(r,{Name='Subtitle',Text=l.Subtitle or'',TextSize=11,Font=m.
Font,TextColor3=m.TextMuted,Size=UDim2.fromOffset(0,14),AutomaticSize=true,
LayoutOrder=2})k:Connect(n.pill.MouseEnter,function()n.hovered=true end)k:
Connect(n.pill.MouseLeave,function()n.hovered=false end)k:Connect(n.pill.
InputBegan,function(s)if s.UserInputType==Enum.UserInputType.MouseButton1 or s.
UserInputType==Enum.UserInputType.Touch then n:Close()end end)table.insert(k.
toasts,n)while#k.toasts>j do local s=table.remove(k.toasts,1)if s and s~=n then
s:Close()end end task.spawn(function()g.tween(n.pill,0.5,{GroupTransparency=0},
Enum.EasingStyle.Exponential)g.tween(n.pill,0.65,{Position=UDim2.new(0.5,0,0,20)
},Enum.EasingStyle.Exponential)g.tween(n.stroke,0.4,{Transparency=m.
ElementStrokeTransparency})if n.avatar then g.tween(n.avatar,0.4,{
ImageTransparency=0},Enum.EasingStyle.Quart,nil,0.08)end end)task.spawn(function
()local s=l.Duration or 6 local t=0 while t<s and not n.closed and n.pill.Parent
do local u=task.wait(0.05)if not n.hovered then t+=u end end n:Close()end)return
n end function i:Close()if self.closed then return end self.closed=true for k,l
in ipairs(self.window.toasts)do if l==self then table.remove(self.window.toasts,
k)break end end if not self.pill.Parent then return end g.tween(self.pill,0.28,{
GroupTransparency=1},Enum.EasingStyle.Quart)g.tween(self.stroke,0.2,{
Transparency=1})g.tween(self.pill,0.42,{Position=UDim2.new(0.5,0,0,-84)},Enum.
EasingStyle.Exponential)task.delay(0.45,function()if self.pill.Parent then self.
pill:Destroy()end end)end return i end)()local h=(function()local h=d local i=a
local j={}function j.new(k,l,m)m=m or{}local n=k.theme local o=type(m.
Description)=='string'and m.Description~=''local p=m.Height or(o and 56 or 46)
local q=m.Icon~=nil local r=m.ControlWidth or 0 local s=if q then 40 else 14
local t=14 local u=h.new('Frame',{Parent=l,Name=m.Name or'Element',
BackgroundColor3=n.Surface,BackgroundTransparency=n.SurfaceTransparency,Size=
UDim2.new(1,0,0,p),BorderSizePixel=0,ZIndex=m.ZIndex or 1})h.corner(u,n.
ElementCorner)local v=h.stroke(u,n.ElementStroke,n.ElementStrokeTransparency)
local w=h.new('Frame',{Parent=u,Name='Info',BackgroundTransparency=1,Size=UDim2.
new(1,-(s+t+r),0,p),Position=UDim2.new(0,s,0.5,0),AnchorPoint=Vector2.new(0,0.5)
})local x=h.new('UIListLayout',{Parent=w,FillDirection=Enum.FillDirection.
Vertical,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,2)})x.HorizontalAlignment=Enum.
HorizontalAlignment.Left local y=h.text(w,{Name='Title',Text=m.Name==nil and''or
m.Name,TextSize=14,Font=n.Font,TextColor3=n.Text,Size=UDim2.new(1,0,0,16),
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=1})local z=nil if o then z=h.text(w,{Name='Description',Text=m.
Description,TextSize=12,Font=n.Font,TextColor3=n.TextMuted,Size=UDim2.new(1,0,0,
14),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd
,LayoutOrder=2})end local A=nil if q then A=i.image(u,m.Icon,{Size=UDim2.
fromOffset(17,17),Position=UDim2.new(0,14,0.5,0),AnchorPoint=Vector2.new(0,0.5),
Color=m.IconColor or n.TextMuted})end local B=h.new('Frame',{Parent=u,Name=
'Control',BackgroundTransparency=1,Size=UDim2.fromOffset(r,30),Position=UDim2.
new(1,-14,0.5,0),AnchorPoint=Vector2.new(1,0.5)})local C=false local function
setHovered(D)C=D h.tween(u,0.2,{BackgroundTransparency=D and n.
SurfaceHoverTransparency or n.SurfaceTransparency})h.tween(v,0.2,{Transparency=D
and n.ElementStrokeHoverTransparency or n.ElementStrokeTransparency})end u.
MouseEnter:Connect(function()setHovered(true)end)u.MouseLeave:Connect(function()
setHovered(false)end)local D={Frame=u,Stroke=v,Info=w,Control=B,Title=y,
Description=z,Icon=A,Hovered=function()return C end}function D:SetName(E)y.Text=
E end function D:SetDescription(E)if z then z.Text=E end end function D:
SetIconColor(E)if A then A.ImageColor3=E end end return D end function j.header(
k,l,m,n)local o=k.theme local p=h.new('Frame',{Parent=l,Name='Header',
BackgroundTransparency=1,Size=UDim2.new(1,0,0,24)})if n then i.image(p,n,{Size=
UDim2.fromOffset(13,13),Position=UDim2.new(0,2,0.5,0),AnchorPoint=Vector2.new(0,
0.5),Color=o.Accent})end local q=h.text(p,{Text=m,TextSize=12,Font=o.
SemiboldFont,TextColor3=o.TextMuted,Size=UDim2.new(1,-(if n then 24 else 4)-12,0
,16),Position=UDim2.new(0,if n then 22 else 2,0.5,0),AnchorPoint=Vector2.new(0,
0.5),TextTruncate=Enum.TextTruncate.AtEnd})h.new('Frame',{Parent=p,
BackgroundColor3=o.Divider,BackgroundTransparency=o.DividerTransparency,
BorderSizePixel=0,Size=UDim2.new(0,16,0,1),Position=UDim2.new(1,-2,0.5,0),
AnchorPoint=Vector2.new(1,0.5)})return q end return j end)()local i=(function()
local i=d local j=a local k=h local l={}l.__index=l function l.new(m,n,o)o=o or{
}local p=m.theme local q=setmetatable({},l)q.window=m q.name=o.Name or o.name or
'Button'q.callback=o.Callback or o.callback or function()end local r=k.new(m,n,{
Name=q.name,Description=o.Description,Icon=o.Icon,ControlWidth=20})q.row=r q.
destroyed=false local s=j.image(r.Control,'chevron-right',{Size=UDim2.
fromOffset(15,15),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,
0.5),Color=p.TextDim})local t=i.new('TextButton',{Parent=r.Frame,Name='Hitbox',
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Text='',
AutoButtonColor=false,ZIndex=5})m:Connect(t.MouseEnter,function()if s then i.
tween(s,0.2,{ImageColor3=p.Accent})end end)m:Connect(t.MouseLeave,function()if s
then i.tween(s,0.2,{ImageColor3=p.TextDim})end end)m:Connect(t.MouseButton1Down,
function()i.tween(r.Frame,0.12,{Size=UDim2.new(1,-6,0,r.Frame.Size.Y.Offset)})
end)m:Connect(t.MouseButton1Up,function()i.tween(r.Frame,0.2,{Size=UDim2.new(1,0
,0,r.Frame.Size.Y.Offset)},Enum.EasingStyle.Exponential)end)m:Connect(t.
MouseButton1Click,function()if o.Confirm then m:Popup({Title=o.ConfirmTitle or q
.name,Content=o.ConfirmText or'This action cannot be undone.',Icon=o.Icon or
'circle-alert',Buttons={{Text='Cancel',Style='Secondary'},{Text='Confirm',Style=
'Primary',Callback=function()q:Fire()end}}})return end q:Fire()end)return q end
function l:Fire()if self.destroyed then return end task.spawn(function()local m,
n=pcall(self.callback)if not m then self.window:Notify({Title='Callback error',
Content=tostring(n),Type='error'})end end)end function l:SetText(m)self.name=m
self.row:SetName(m)end function l:Destroy()self.destroyed=true if self.row and
self.row.Frame then self.row.Frame:Destroy()end end return l end)()local j=(
function()local j=d local k=h local l={}l.__index=l function l.new(m,n,o)o=o or{
}local p=m.theme local q=setmetatable({},l)q.window=m q.name=o.Name or o.name or
'Toggle'q.Flag=o.Flag or q.name q.callback=o.Callback or o.callback or function(
)end q.value=o.Value==true q.destroyed=false local r=k.new(m,n,{Name=q.name,
Description=o.Description,Icon=o.Icon,ControlWidth=46})q.row=r local s=j.new(
'Frame',{Parent=r.Control,Name='Track',BackgroundColor3=Color3.fromRGB(255,255,
255),BackgroundTransparency=0.9,Size=UDim2.fromOffset(42,22),Position=UDim2.
fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0})j.corner(
s,UDim.new(1,0))local t=j.stroke(s,p.ElementStroke,0.9)q.track=s local u=j.new(
'Frame',{Parent=s,Name='Glow',BackgroundColor3=p.Accent,BackgroundTransparency=1
,Size=UDim2.fromOffset(18,18),Position=UDim2.new(0,3,0.5,0),AnchorPoint=Vector2.
new(0,0.5),BorderSizePixel=0})j.corner(u,UDim.new(1,0))local v=j.new('Frame',{
Parent=s,Name='Knob',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=0.72,Size=UDim2.fromOffset(16,16),Position=UDim2.new(0,3,
0.5,0),AnchorPoint=Vector2.new(0,0.5),BorderSizePixel=0})j.corner(v,UDim.new(1,0
))q.knob=v q.knobStroke=j.stroke(v,p.ElementStroke,0.9)local w=j.new(
'TextButton',{Parent=r.Frame,Name='Hitbox',BackgroundTransparency=1,Size=UDim2.
fromScale(1,1),BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=5})m:
Connect(w.MouseButton1Click,function()q:Set(not q.value)end)q:Apply(false)m:
Register(q)return q end function l:Apply(m)local n=self.window.theme if self.
value then j.tween(self.track,if m then 0.25 else 0,{BackgroundColor3=n.Accent,
BackgroundTransparency=0.78})j.tween(self.knob,if m then 0.3 else 0,{Position=
UDim2.new(1,-19,0.5,0),BackgroundColor3=n.Accent,BackgroundTransparency=0},Enum.
EasingStyle.Exponential)j.tween(self.knobStroke,if m then 0.3 else 0,{Color=n.
Accent,Transparency=0.2})j.tween(self.track,if m then 0.3 else 0,{})else j.
tween(self.track,if m then 0.25 else 0,{BackgroundColor3=Color3.fromRGB(255,255,
255),BackgroundTransparency=0.9})j.tween(self.knob,if m then 0.3 else 0,{
Position=UDim2.new(0,3,0.5,0),BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=0.72},Enum.EasingStyle.Exponential)j.tween(self.
knobStroke,if m then 0.3 else 0,{Color=n.ElementStroke,Transparency=0.9})end end
function l:Set(m,n)m=m==true local o=m~=self.value self.value=m self:Apply(true)
if not n then local p,q=pcall(self.callback,m)if not p then self.window:Notify({
Title='Callback error',Content=tostring(q),Type='error'})end if o then self.
window:_scheduleSave()end end end function l:Get()return self.value end function
l:Destroy()self.destroyed=true if self.row and self.row.Frame then self.row.
Frame:Destroy()end end return l end)()local k=(function()local k=d local l=h
local m=game:GetService('UserInputService')local n={}n.__index=n function n.new(
o,p,q)q=q or{}local r=o.theme local s=setmetatable({},n)s.window=o s.name=q.Name
or q.name or'Slider's.Flag=q.Flag or s.name s.callback=q.Callback or q.callback
or function()end s.min=q.Min or q.min or 0 s.max=q.Max or q.max or 100 s.
decimals=q.Decimals or(q.Step and 2 or 0)s.destroyed=false s.dragging=false s.
value=q.Value or s.min local t=l.new(o,p,{Name=s.name,Description=q.Description,
Icon=q.Icon,ControlWidth=62,Height=if q.Description then 66 else 56})s.row=t s.
valueLabel=k.text(t.Control,{Name='Value',Text='0',TextSize=13,Font=r.
SemiboldFont,TextColor3=r.Accent,TextXAlignment=Enum.TextXAlignment.Right,Size=
UDim2.new(1,0,1,0)})local u=k.new('Frame',{Parent=t.Frame,Name='Track',
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.88,Size=
UDim2.new(1,-28,0,4),Position=UDim2.new(0,14,1,-15),BorderSizePixel=0,ZIndex=3})
k.corner(u,UDim.new(1,0))s.track=u local v=k.new('Frame',{Parent=u,Name='Fill',
BackgroundColor3=r.Accent,BackgroundTransparency=0,Size=UDim2.new(0,0,1,0),
BorderSizePixel=0})k.corner(v,UDim.new(1,0))k.gradient(v,k.sequence({r.
AccentDeep,r.Accent}),0,k.numberSequence({0.1,0}))s.fill=v local w=k.new('Frame'
,{Parent=u,Name='Knob',BackgroundColor3=Color3.fromRGB(255,255,255),Size=UDim2.
fromOffset(12,12),Position=UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5)
,BorderSizePixel=0,ZIndex=4})k.corner(w,UDim.new(1,0))k.stroke(w,r.Accent,0.2)s.
knob=w local x=k.new('TextButton',{Parent=t.Frame,Name='Hitbox',
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Text='',
AutoButtonColor=false,ZIndex=5})local function applyFromInput(y)local z=u.
AbsoluteSize.X if z<=0 then return end local A=math.clamp((y-u.AbsolutePosition.
X)/z,0,1)local B=s.min+(s.max-s.min)*A local C=q.Step if C and C>0 then B=math.
floor(B/C+0.5)*C elseif s.decimals>0 then local D=10^s.decimals B=math.floor(B*D
+0.5)/D end s:Set(B)end o:Connect(x.InputBegan,function(y)if y.UserInputType~=
Enum.UserInputType.MouseButton1 and y.UserInputType~=Enum.UserInputType.Touch
then return end s.dragging=true applyFromInput(y.Position.X)k.tween(w,0.15,{Size
=UDim2.fromOffset(14,14)})end)o:Connect(m.InputChanged,function(y)if not s.
dragging then return end if y.UserInputType~=Enum.UserInputType.MouseMovement
and y.UserInputType~=Enum.UserInputType.Touch then return end applyFromInput(y.
Position.X)end)o:Connect(m.InputEnded,function(y)if y.UserInputType==Enum.
UserInputType.MouseButton1 or y.UserInputType==Enum.UserInputType.Touch then if
s.dragging then s.dragging=false k.tween(w,0.2,{Size=UDim2.fromOffset(12,12)})
end end end)s:Apply()o:Register(s)return s end function n:Format(o)return string
.format('%.'..tostring(self.decimals)..'f',o)end function n:Apply()local o=if
self.max~=self.min then(self.value-self.min)/(self.max-self.min)else 0 o=math.
clamp(o,0,1)self.fill.Size=UDim2.new(o,0,1,0)self.knob.Position=UDim2.new(o,0,
0.5,0)self.valueLabel.Text=self:Format(self.value)end function n:Set(o,p)local q
=tonumber(o)if not q then return end self.value=math.clamp(q,self.min,self.max)
self:Apply()if not p then local r,s=pcall(self.callback,self.value)if not r then
self.window:Notify({Title='Callback error',Content=tostring(s),Type='error'})end
self.window:_scheduleSave()end end function n:Get()return self.value end
function n:Destroy()self.destroyed=true if self.row and self.row.Frame then self
.row.Frame:Destroy()end end return n end)()local l=(function()local l=d local m=
a local n=h local o={}o.__index=o local function normalize(p)local q={}for r,s
in ipairs(p or{})do if type(s)=='table'then table.insert(q,{Label=tostring(s.
Name or s.Label or s.Value or''),Value=if s.Value~=nil then s.Value else(s.Name
or s.Label)})else table.insert(q,{Label=tostring(s),Value=s})end end return q
end function o.new(p,q,r)r=r or{}local s=p.theme local t=setmetatable({},o)t.
window=p t.name=r.Name or r.name or'Dropdown't.Flag=r.Flag or t.name t.callback=
r.Callback or r.callback or function()end t.multi=r.Multi==true t.options=
normalize(r.Options or r.options)t.value=if t.multi then{}else nil t.selected=if
t.multi then{}else{}t.open=false t.destroyed=false local u=n.new(p,q,{Name=t.
name,Description=r.Description,Icon=r.Icon,ControlWidth=150})t.row=u local v=l.
new('TextButton',{Parent=u.Control,Name='Field',BackgroundColor3=s.Field,
BackgroundTransparency=s.FieldTransparency,Size=UDim2.new(1,0,0,30),Position=
UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,Text
='',AutoButtonColor=false})l.corner(v,UDim.new(0,8))t.stroke=l.stroke(v,s.
ElementStroke,s.FieldStrokeTransparency)t.field=v t.label=l.text(v,{Text=
'Select',TextSize=12,Font=s.Font,TextColor3=s.TextMuted,Size=UDim2.new(1,-30,1,0
),Position=UDim2.fromOffset(9,0),TextTruncate=Enum.TextTruncate.AtEnd})t.chevron
=m.image(v,'chevron-down',{Size=UDim2.fromOffset(13,13),Position=UDim2.new(1,-9,
0.5,0),AnchorPoint=Vector2.new(1,0.5),Color=s.TextDim})t.panel=l.new('Frame',{
Parent=p.overlayLayer,Name='DropdownMenu',BackgroundColor3=Color3.fromRGB(11,13,
19),BackgroundTransparency=0.03,Size=UDim2.fromOffset(150,40),BorderSizePixel=0,
Visible=false,ClipsDescendants=true,ZIndex=8})l.corner(t.panel,UDim.new(0,10))l.
stroke(t.panel,s.ElementStroke,0.85)l.padding(t.panel,5,4,5,4)t.scroll=l.new(
'ScrollingFrame',{Parent=t.panel,Name='Options',BackgroundTransparency=1,
BorderSizePixel=0,Size=UDim2.new(1,0,1,0),CanvasSize=UDim2.fromOffset(0,0),
AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=2,
ScrollBarImageColor3=s.TextDim,ScrollBarImageTransparency=0.5,ElasticBehavior=
Enum.ElasticBehavior.Never,ClipsDescendants=true})l.new('UIListLayout',{Parent=t
.scroll,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,1)})t.scrim=nil t.optionButtons={}t:
_buildOptions()p:Connect(v.MouseButton1Click,function()t:Toggle()end)p:Connect(v
.MouseEnter,function()if not t.open then l.tween(t.stroke,0.18,{Transparency=
0.75})end end)p:Connect(v.MouseLeave,function()if not t.open then l.tween(t.
stroke,0.18,{Transparency=s.FieldStrokeTransparency})end end)if t.multi then t.
value={}elseif r.Value~=nil then t:Set(r.Value,true)end p:Register(t)return t
end function o:_buildOptions()for p,q in ipairs(self.optionButtons)do q:Destroy(
)end self.optionButtons={}local p=self.window.theme for q,r in ipairs(self.
options)do local s=l.new('TextButton',{Parent=self.scroll,Name='Option',
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Size=UDim2
.new(1,0,0,28),BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=q})l.
corner(s,UDim.new(0,7))local t=l.text(s,{Text=r.Label,TextSize=12,Font=p.Font,
TextColor3=p.TextMuted,Size=UDim2.new(1,-26,1,0),Position=UDim2.fromOffset(8,0),
TextTruncate=Enum.TextTruncate.AtEnd})local u=m.image(s,'check',{Size=UDim2.
fromOffset(12,12),Position=UDim2.new(1,-8,0.5,0),AnchorPoint=Vector2.new(1,0.5),
Color=p.Accent,Transparency=1})self.window:Connect(s.MouseEnter,function()l.
tween(s,0.15,{BackgroundTransparency=0.93})end)self.window:Connect(s.MouseLeave,
function()l.tween(s,0.15,{BackgroundTransparency=1})end)self.window:Connect(s.
MouseButton1Click,function()self:_select(r)end)table.insert(self.optionButtons,s
)self:_syncOption(q,t,u)end end function o:_isSelected(p)if self.multi then for
q,r in ipairs(self.selected)do if r==p.Value then return true end end return
false end return self.selected[1]==p.Value end function o:_syncOption(p,q,r)
local s=self.window.theme local t=self:_isSelected(self.options[p])if q and r
then q.TextColor3=if t then s.Text else s.TextMuted r.ImageTransparency=if t
then 0 else 1 end end function o:_refresh()local p=self.window.theme for q,r in
ipairs(self.optionButtons)do local s=r:FindFirstChildOfClass('TextLabel')local t
=r:FindFirstChild('Icon')self:_syncOption(q,s,t)end if self.multi then if#self.
selected==0 then self.label.Text='Select'self.label.TextColor3=p.TextMuted
elseif#self.selected==1 then for q,r in ipairs(self.options)do if r.Value==self.
selected[1]then self.label.Text=r.Label break end end self.label.TextColor3=p.
Text else self.label.Text=tostring(#self.selected)..' selected'self.label.
TextColor3=p.Text end if self.value then self.value=table.clone(self.selected)
end else local q=nil for r,s in ipairs(self.options)do if s.Value==self.selected
[1]then q=s break end end self.label.Text=if q then q.Label else'Select'self.
label.TextColor3=if q then p.Text else p.TextMuted self.value=if q then q.Value
else nil end end function o:_select(p)local q=self.window.theme if self.multi
then local r=table.find(self.selected,p.Value)if r then table.remove(self.
selected,r)else table.insert(self.selected,p.Value)end self:_refresh()local s,t=
pcall(self.callback,table.clone(self.selected))if not s then self.window:Notify(
{Title='Callback error',Content=tostring(t),Type='error'})end self.window:
_scheduleSave()return end self.selected={p.Value}self.value=p.Value self:
_refresh()self:Close()local r,s=pcall(self.callback,p.Value)if not r then self.
window:Notify({Title='Callback error',Content=tostring(s),Type='error'})end self
.window:_scheduleSave()end function o:Toggle()if self.open then self:Close()else
self:Open()end end function o:Open()if self.open or self.destroyed then return
end local p=self.window.theme if self.window.activeDropdown and self.window.
activeDropdown~=self then self.window.activeDropdown:Close()end self.window.
activeDropdown=self self.open=true local q=math.min(#self.options*29+10,172)self
.panel.Size=UDim2.fromOffset(150,q)self.scroll.CanvasSize=UDim2.fromOffset(0,0)
local r=self.field.AbsolutePosition local s=self.field.AbsoluteSize local t=
workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(
1280,720)local u=r.X+s.X-150 local v=r.Y+s.Y+6 if v+q>t.Y-12 then v=r.Y-q-6 end
u=math.clamp(u,8,math.max(t.X-158,8))v=math.max(v,8)self.panel.Position=UDim2.
fromOffset(u,v)self.panel.Visible=true self.scrim=l.new('TextButton',{Parent=
self.window.overlayLayer,Name='DropdownScrim',BackgroundTransparency=1,Size=
UDim2.fromScale(1,1),BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=7})
self.window:Connect(self.scrim.MouseButton1Click,function()self:Close()end)l.
tween(self.stroke,0.18,{Color=p.Accent,Transparency=0.5})l.tween(self.chevron,
0.22,{Rotation=180})end function o:Close()if not self.open then return end self.
open=false if self.window.activeDropdown==self then self.window.activeDropdown=
nil end self.panel.Visible=false if self.scrim then self.scrim:Destroy()self.
scrim=nil end if self.stroke then l.tween(self.stroke,0.18,{Color=self.window.
theme.ElementStroke,Transparency=self.window.theme.FieldStrokeTransparency})end
if self.chevron then l.tween(self.chevron,0.22,{Rotation=0})end end function o:
Set(p,q)if self.multi then local r={}if type(p)=='table'then for s,t in ipairs(p
)do table.insert(r,t)end elseif p~=nil then table.insert(r,p)end self.selected=r
else self.selected=if p~=nil then{p}else{}end self:_refresh()if not q then local
r,s=pcall(self.callback,if self.multi then table.clone(self.selected)else self.
value)if not r then self.window:Notify({Title='Callback error',Content=tostring(
s),Type='error'})end self.window:_scheduleSave()end end function o:Get()return
if self.multi then table.clone(self.selected)else self.value end function o:
SetOptions(p,q)self.options=normalize(p)if self.multi then self.selected={}end
self:_buildOptions()self:_refresh()if not q and self.scroll then self.scroll.
CanvasPosition=Vector2.new(0,0)end end function o:Destroy()self.destroyed=true
self:Close()if self.panel then self.panel:Destroy()end if self.row and self.row.
Frame then self.row.Frame:Destroy()end end return o end)()local m=(function()
local m=d local n=h local o={}o.__index=o function o.new(p,q,r)r=r or{}local s=p
.theme local t=setmetatable({},o)t.window=p t.name=r.Name or r.name or'Input't.
Flag=r.Flag or t.name t.callback=r.Callback or r.callback or function()end t.
destroyed=false local u=n.new(p,q,{Name=t.name,Description=r.Description,Icon=r.
Icon,ControlWidth=160})t.row=u local v=m.new('Frame',{Parent=u.Control,Name=
'Field',BackgroundColor3=s.Field,BackgroundTransparency=s.FieldTransparency,Size
=UDim2.new(1,0,0,30),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(
0.5,0.5),BorderSizePixel=0})m.corner(v,UDim.new(0,8))t.stroke=m.stroke(v,s.
ElementStroke,s.FieldStrokeTransparency)t.box=m.new('TextBox',{Parent=v,Name=
'TextBox',BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,-16,1,0),
Position=UDim2.fromOffset(8,0),Text=r.Value and tostring(r.Value)or'',
PlaceholderText=r.Placeholder or'Type here',PlaceholderColor3=s.TextDim,TextSize
=12,Font=s.Font,TextColor3=s.Text,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=r.ClearTextOnFocus==true,
TextEditable=r.ReadOnly~=true})p:Connect(t.box.Focused,function()m.tween(t.
stroke,0.2,{Color=s.Accent,Transparency=0.55})end)p:Connect(t.box.FocusLost,
function(w)m.tween(t.stroke,0.2,{Color=s.ElementStroke,Transparency=s.
FieldStrokeTransparency})if w then local x,y=pcall(t.callback,t.box.Text)if not
x then p:Notify({Title='Callback error',Content=tostring(y),Type='error'})end p:
_scheduleSave()end end)p:Connect(t.box:GetPropertyChangedSignal('Text'),function
()if t.box.TextBounds.X>=t.box.AbsoluteSize.X-8 then t.box.TextXAlignment=Enum.
TextXAlignment.Right else t.box.TextXAlignment=Enum.TextXAlignment.Left end end)
p:Register(t)return t end function o:Set(p,q)self.box.Text=tostring(p)if not q
then local r,s=pcall(self.callback,self.box.Text)if not r then self.window:
Notify({Title='Callback error',Content=tostring(s),Type='error'})end self.window
:_scheduleSave()end end function o:Get()return self.box.Text end function o:
SetPlaceholder(p)self.box.PlaceholderText=p end function o:Destroy()self.
destroyed=true if self.row and self.row.Frame then self.row.Frame:Destroy()end
end return o end)()local n=(function()local n=d local o=h local p=game:
GetService('UserInputService')local q={}q.__index=q function q.new(r,s,t)t=t or{
}local u=r.theme local v=setmetatable({},q)v.window=r v.name=t.Name or t.name or
'Keybind'v.Flag=t.Flag or v.name v.callback=t.Callback or t.callback or function
()end v.key=t.Default or t.Value or Enum.KeyCode.Unknown v.listening=false v.
destroyed=false local w=o.new(r,s,{Name=v.name,Description=t.Description,Icon=t.
Icon,ControlWidth=132})v.row=w local x=n.new('TextButton',{Parent=w.Control,Name
='Field',BackgroundColor3=u.Field,BackgroundTransparency=u.FieldTransparency,
Size=UDim2.new(1,0,0,30),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.
new(0.5,0.5),BorderSizePixel=0,Text='',AutoButtonColor=false})n.corner(x,UDim.
new(0,8))v.stroke=n.stroke(x,u.ElementStroke,u.FieldStrokeTransparency)v.label=n
.text(x,{Text='None',TextSize=12,Font=u.SemiboldFont,TextColor3=u.TextMuted,
TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.fromScale(1,1)})r:Connect(x
.MouseButton1Click,function()v.listening=not v.listening v:Apply()end)r:Connect(
x.MouseEnter,function()if not v.listening then n.tween(v.stroke,0.18,{
Transparency=0.75})end end)r:Connect(x.MouseLeave,function()if not v.listening
then n.tween(v.stroke,0.18,{Transparency=u.FieldStrokeTransparency})end end)v.
connection=p.InputBegan:Connect(function(y,z)if v.destroyed or z then return end
if p:GetFocusedTextBox()then return end local A=y.KeyCode if A==Enum.KeyCode.
Unknown then return end if v.listening then if A==Enum.KeyCode.Escape then v.
listening=false v:Apply()return end v.key=A v.listening=false v:Apply()local B,C
=pcall(v.callback,A)if not B then r:Notify({Title='Callback error',Content=
tostring(C),Type='error'})end r:_scheduleSave()return end if A==v.key and v.key
~=Enum.KeyCode.Unknown then local B,C=pcall(v.callback,A)if not B then r:Notify(
{Title='Callback error',Content=tostring(C),Type='error'})end n.tween(v.label,
0.1,{TextColor3=u.Accent})task.delay(0.18,function()if not v.destroyed then n.
tween(v.label,0.25,{TextColor3=u.Text})end end)end end)v:Apply()r:Register(v)
return v end function q:Apply()local r=self.window.theme if self.listening then
self.label.Text='Press a key'self.label.TextColor3=r.Accent n.tween(self.stroke,
0.2,{Color=r.Accent,Transparency=0.55})return end self.label.Text=if self.key~=
Enum.KeyCode.Unknown then self.key.Name else'None'self.label.TextColor3=if self.
key~=Enum.KeyCode.Unknown then r.Text else r.TextMuted n.tween(self.stroke,0.2,{
Color=r.ElementStroke,Transparency=r.FieldStrokeTransparency})end function q:Set
(r,s)self.key=r or Enum.KeyCode.Unknown self.listening=false self:Apply()if not
s then local t,u=pcall(self.callback,self.key)if not t then self.window:Notify({
Title='Callback error',Content=tostring(u),Type='error'})end self.window:
_scheduleSave()end end function q:Get()return self.key end function q:Serialize(
)return if self.key~=Enum.KeyCode.Unknown then self.key.Name else nil end
function q:Deserialize(r)local s,t=pcall(function()return Enum.KeyCode[r]end)if
s and t then self:Set(t)end end function q:Destroy()self.destroyed=true if self.
connection then self.connection:Disconnect()end if self.row and self.row.Frame
then self.row.Frame:Destroy()end end return q end)()local o=(function()local o=d
local p=h local q=game:GetService('UserInputService')local r={}r.__index=r local
s=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),
ColorSequenceKeypoint.new(0.17,Color3.fromRGB(255,255,0)),ColorSequenceKeypoint.
new(0.33,Color3.fromRGB(0,255,0)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(0
,255,255)),ColorSequenceKeypoint.new(0.67,Color3.fromRGB(0,0,255)),
ColorSequenceKeypoint.new(0.83,Color3.fromRGB(255,0,255)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(255,0,0))})function r.new(t,u,v)v=v or{}local w=t.theme
local x=setmetatable({},r)x.window=t x.name=v.Name or v.name or'Color'x.Flag=v.
Flag or x.name x.callback=v.Callback or v.callback or function()end x.color=v.
Value or w.Accent x.h,x.s,x.v=Color3.toHSV(x.color)x.open=false x.dragging=nil x
.destroyed=false local y=p.new(t,u,{Name=x.name,Description=v.Description,Icon=v
.Icon,ControlWidth=96})x.row=y local z=o.new('TextButton',{Parent=y.Control,Name
='Field',BackgroundColor3=w.Field,BackgroundTransparency=w.FieldTransparency,
Size=UDim2.new(1,0,0,30),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.
new(0.5,0.5),BorderSizePixel=0,Text='',AutoButtonColor=false})o.corner(z,UDim.
new(0,8))x.stroke=o.stroke(z,w.ElementStroke,w.FieldStrokeTransparency)x.field=z
x.chip=o.new('Frame',{Parent=z,Name='Chip',BackgroundColor3=x.color,Size=UDim2.
fromOffset(16,16),Position=UDim2.new(0,7,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BorderSizePixel=0})o.corner(x.chip,UDim.new(0,5))o.stroke(x.chip,w.ElementStroke
,0.7)x.hexLabel=o.text(z,{Text='#FFFFFF',TextSize=10,Font=w.MonoFont,TextColor3=
w.TextMuted,Size=UDim2.new(1,-32,1,0),Position=UDim2.fromOffset(29,0)})x.panel=o
.new('Frame',{Parent=t.overlayLayer,Name='ColorPicker',BackgroundColor3=Color3.
fromRGB(11,13,19),BackgroundTransparency=0.03,Size=UDim2.fromOffset(190,188),
BorderSizePixel=0,Visible=false,ClipsDescendants=true,ZIndex=8})o.corner(x.panel
,UDim.new(0,12))o.stroke(x.panel,w.ElementStroke,0.85)x.square=o.new('Frame',{
Parent=x.panel,Name='Saturation',BackgroundColor3=Color3.fromHSV(x.h,1,1),Size=
UDim2.fromOffset(162,104),Position=UDim2.fromOffset(14,14),BorderSizePixel=0,
ClipsDescendants=true})o.corner(x.square,UDim.new(0,8))local A=o.new('Frame',{
Parent=x.square,BackgroundColor3=Color3.fromRGB(255,255,255),Size=UDim2.
fromScale(1,1),BorderSizePixel=0})o.gradient(A,ColorSequence.new(Color3.fromRGB(
255,255,255)),0,o.numberSequence({0,1}))local B=o.new('Frame',{Parent=x.square,
BackgroundColor3=Color3.fromRGB(0,0,0),Size=UDim2.fromScale(1,1),BorderSizePixel
=0})o.gradient(B,ColorSequence.new(Color3.fromRGB(0,0,0)),90,o.numberSequence({1
,0}))x.knob=o.new('Frame',{Parent=x.square,Name='Knob',BackgroundColor3=Color3.
fromRGB(255,255,255),Size=UDim2.fromOffset(10,10),AnchorPoint=Vector2.new(0.5,
0.5),BorderSizePixel=0,ZIndex=2})o.corner(x.knob,UDim.new(1,0))o.stroke(x.knob,
Color3.fromRGB(0,0,0),0.5,1.5)x.hue=o.new('Frame',{Parent=x.panel,Name='Hue',
BackgroundColor3=Color3.fromRGB(255,255,255),Size=UDim2.fromOffset(162,10),
Position=UDim2.fromOffset(14,128),BorderSizePixel=0})o.corner(x.hue,UDim.new(1,0
))o.gradient(x.hue,s,0)x.hueKnob=o.new('Frame',{Parent=x.hue,Name='Knob',
BackgroundColor3=Color3.fromRGB(255,255,255),Size=UDim2.new(0,4,1,4),AnchorPoint
=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),BorderSizePixel=0,ZIndex=2
})o.corner(x.hueKnob,UDim.new(1,0))o.stroke(x.hueKnob,Color3.fromRGB(0,0,0),0.5)
local C=o.new('Frame',{Parent=x.panel,Name='HexField',BackgroundColor3=w.Field,
BackgroundTransparency=w.FieldTransparency,Size=UDim2.fromOffset(162,26),
Position=UDim2.fromOffset(14,148),BorderSizePixel=0})o.corner(C,UDim.new(0,7))o.
stroke(C,w.ElementStroke,w.FieldStrokeTransparency)x.hexBox=o.new('TextBox',{
Parent=C,Name='Hex',BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,
-16,1,0),Position=UDim2.fromOffset(8,0),Text='#FFFFFF',TextSize=11,Font=w.
MonoFont,TextColor3=w.Text,TextXAlignment=Enum.TextXAlignment.Left,
ClearTextOnFocus=false})local function apply(D,E)if E=='sv'then local F=x.square
.AbsoluteSize if F.X<=0 or F.Y<=0 then return end x.s=math.clamp((D.X-x.square.
AbsolutePosition.X)/F.X,0,1)x.v=1-math.clamp((D.Y-x.square.AbsolutePosition.Y)/F
.Y,0,1)elseif E=='hue'then local F=x.hue.AbsoluteSize if F.X<=0 then return end
x.h=math.clamp((D.X-x.hue.AbsolutePosition.X)/F.X,0,1)end x.color=Color3.
fromHSV(x.h,x.s,x.v)x:Apply()local F,G=pcall(x.callback,x.color)if not F then t:
Notify({Title='Callback error',Content=tostring(G),Type='error'})end end t:
Connect(x.square.InputBegan,function(D)if D.UserInputType~=Enum.UserInputType.
MouseButton1 and D.UserInputType~=Enum.UserInputType.Touch then return end x.
dragging='sv'apply(D.Position,'sv')end)t:Connect(x.hue.InputBegan,function(D)if
D.UserInputType~=Enum.UserInputType.MouseButton1 and D.UserInputType~=Enum.
UserInputType.Touch then return end x.dragging='hue'apply(D.Position,'hue')end)t
:Connect(q.InputChanged,function(D)if not x.dragging then return end if D.
UserInputType~=Enum.UserInputType.MouseMovement and D.UserInputType~=Enum.
UserInputType.Touch then return end apply(D.Position,x.dragging)end)t:Connect(q.
InputEnded,function(D)if D.UserInputType==Enum.UserInputType.MouseButton1 or D.
UserInputType==Enum.UserInputType.Touch then if x.dragging then x.dragging=nil t
:_scheduleSave()end end end)t:Connect(x.hexBox.FocusLost,function()local D,E=
pcall(function()return Color3.fromHex(x.hexBox.Text)end)if D and E then x:Set(E)
else x.hexBox.Text=o.hex(x.color)end end)t:Connect(z.MouseButton1Click,function(
)x:Toggle()end)t:Connect(z.MouseEnter,function()if not x.open then o.tween(x.
stroke,0.18,{Transparency=0.75})end end)t:Connect(z.MouseLeave,function()if not
x.open then o.tween(x.stroke,0.18,{Transparency=w.FieldStrokeTransparency})end
end)x.scrim=nil x:Apply()t:Register(x)return x end function r:Apply()self.square
.BackgroundColor3=Color3.fromHSV(self.h,1,1)self.knob.Position=UDim2.fromScale(
self.s,1-self.v)self.hueKnob.Position=UDim2.new(self.h,0,0.5,0)self.chip.
BackgroundColor3=self.color if not self.hexBox:IsFocused()then self.hexBox.Text=
o.hex(self.color)end self.hexLabel.Text=o.hex(self.color)end function r:Toggle()
if self.open then self:Close()else self:Open()end end function r:Open()if self.
open or self.destroyed then return end local t=self.window.theme if self.window.
activePicker and self.window.activePicker~=self then self.window.activePicker:
Close()end self.window.activePicker=self self.open=true local u=self.field.
AbsolutePosition local v=self.field.AbsoluteSize local w=workspace.CurrentCamera
and workspace.CurrentCamera.ViewportSize or Vector2.new(1280,720)local x=u.X+v.X
-190 local y=u.Y+v.Y+6 if y+188>w.Y-12 then y=u.Y-194 end x=math.clamp(x,8,math.
max(w.X-198,8))y=math.max(y,8)self.panel.Position=UDim2.fromOffset(x,y)self.
panel.Visible=true self.scrim=o.new('TextButton',{Parent=self.window.
overlayLayer,Name='ColorScrim',BackgroundTransparency=1,Size=UDim2.fromScale(1,1
),BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=7})self.window:Connect(
self.scrim.MouseButton1Click,function()self:Close()end)o.tween(self.stroke,0.18,
{Color=t.Accent,Transparency=0.5})end function r:Close()if not self.open then
return end self.open=false self.dragging=nil if self.window.activePicker==self
then self.window.activePicker=nil end self.panel.Visible=false if self.scrim
then self.scrim:Destroy()self.scrim=nil end if self.stroke then o.tween(self.
stroke,0.18,{Color=self.window.theme.ElementStroke,Transparency=self.window.
theme.FieldStrokeTransparency})end end function r:Set(t,u)if typeof(t)~='Color3'
then return end self.color=t self.h,self.s,self.v=Color3.toHSV(t)self:Apply()if
not u then local v,w=pcall(self.callback,self.color)if not v then self.window:
Notify({Title='Callback error',Content=tostring(w),Type='error'})end self.window
:_scheduleSave()end end function r:Get()return self.color end function r:
Serialize()return o.hex(self.color)end function r:Deserialize(t)local u,v=pcall(
function()return Color3.fromHex(tostring(t))end)if u and v then self:Set(v)end
end function r:Destroy()self.destroyed=true self:Close()if self.panel then self.
panel:Destroy()end if self.row and self.row.Frame then self.row.Frame:Destroy()
end end return r end)()local p=(function()local p=d local q=h local r={}r.
__index=r function r.new(s,t,u)u=u or{}local v=s.theme local w=setmetatable({},r
)w.window=s w.name=u.Name or u.name or'Stat'w.value=tostring(u.Value or'')w.Flag
=u.Flag local x=q.new(s,t,{Name=w.name,Description=u.Description,Icon=u.Icon,
ControlWidth=132,Height=if u.Description then 56 else 46})w.row=x w.valueLabel=p
.text(x.Control,{Name='Value',Text=w.value,TextSize=14,Font=v.SemiboldFont,
TextColor3=v.Accent,TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.
TextTruncate.AtEnd,Size=UDim2.new(1,0,1,0)})return w end function r:Set(s,t)self
.value=tostring(s)self.valueLabel.Text=self.value if not t then self.window:
_scheduleSave()end end function r:Get()return self.value end function r:Destroy(
)if self.row and self.row.Frame then self.row.Frame:Destroy()end end return r
end)()local q=(function()local q=d local r=h local s={}s.__index=s function s.
new(t,u,v)v=v or{}local w=t.theme local x=setmetatable({},s)x.window=t x.name=v.
Name or v.name or'Progress'x.Flag=v.Flag x.value=math.clamp(tonumber(v.Value)or
0,0,1)x.destroyed=false local y=r.new(t,u,{Name=x.name,Description=v.Description
,Icon=v.Icon,ControlWidth=52,Height=if v.Description then 70 else 58})x.row=y x.
percentLabel=q.text(y.Control,{Name='Percent',Text='0%',TextSize=12,Font=w.
SemiboldFont,TextColor3=w.TextMuted,TextXAlignment=Enum.TextXAlignment.Right,
Size=UDim2.new(1,0,1,0)})local z=q.new('Frame',{Parent=y.Frame,Name='Track',
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.9,Size=
UDim2.new(1,-28,0,6),Position=UDim2.new(0,14,1,-17),BorderSizePixel=0,ZIndex=3})
q.corner(z,UDim.new(1,0))x.fill=q.new('Frame',{Parent=z,Name='Fill',
BackgroundColor3=w.Accent,Size=UDim2.new(0,0,1,0),BorderSizePixel=0})q.corner(x.
fill,UDim.new(1,0))q.gradient(x.fill,q.sequence({w.AccentDeep,w.Accent}),0,q.
numberSequence({0.05,0}))x:Apply(true)return x end function s:Apply(t)local u=
math.floor(self.value*100+0.5)self.percentLabel.Text=tostring(u)..'%'if t then
self.fill.Size=UDim2.new(self.value,0,1,0)else q.tween(self.fill,0.45,{Size=
UDim2.new(self.value,0,1,0)},Enum.EasingStyle.Exponential)end end function s:Set
(t,u)local v=tonumber(t)or 0 if v>1 then v=v/100 end self.value=math.clamp(v,0,1
)self:Apply(false)if not u then self.window:_scheduleSave()end end function s:
Get()return self.value end function s:Destroy()self.destroyed=true if self.row
and self.row.Frame then self.row.Frame:Destroy()end end return s end)()local r=(
function()local r=d local s=a local t={}t.__index=t function t.new(u,v,w)w=w or{
}local x=u.theme local y=setmetatable({},t)y.window=u y.name=w.Name or w.name or
'Console'y.lines={}y.maxLines=w.MaxLines or 200 y.destroyed=false local z=r.new(
'Frame',{Parent=v,Name=y.name,BackgroundColor3=x.Field,BackgroundTransparency=x.
FieldTransparency,Size=UDim2.new(1,0,0,w.Height or 178),BorderSizePixel=0,ZIndex
=2})r.corner(z,x.ElementCorner)r.stroke(z,x.ElementStroke,x.
ElementStrokeTransparency)y.frame=z local A=r.new('Frame',{Parent=z,Name=
'Header',BackgroundTransparency=1,Size=UDim2.new(1,0,0,30)})y.header=A s.image(A
,w.Icon or'terminal',{Size=UDim2.fromOffset(13,13),Position=UDim2.new(0,12,0.5,0
),AnchorPoint=Vector2.new(0,0.5),Color=x.TextMuted})y.titleLabel=r.text(A,{Text=
y.name,TextSize=12,Font=x.SemiboldFont,TextColor3=x.TextMuted,Size=UDim2.new(1,-
80,1,0),Position=UDim2.new(0,32,0,0),TextTruncate=Enum.TextTruncate.AtEnd})local
B=r.new('TextButton',{Parent=A,Name='Clear',BackgroundTransparency=1,Text='',
Size=UDim2.fromOffset(22,22),Position=UDim2.new(1,-8,0.5,0),AnchorPoint=Vector2.
new(1,0.5),AutoButtonColor=false})local C=s.image(B,'trash-2',{Size=UDim2.
fromOffset(13,13),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,
0.5),Color=x.TextDim})u:Connect(B.MouseEnter,function()if C then r.tween(C,0.15,
{ImageColor3=x.Text})end end)u:Connect(B.MouseLeave,function()if C then r.tween(
C,0.15,{ImageColor3=x.TextDim})end end)u:Connect(B.MouseButton1Click,function()y
:Clear()end)r.new('Frame',{Parent=z,Name='HeaderDivider',BackgroundColor3=x.
Divider,BackgroundTransparency=x.DividerTransparency,Size=UDim2.new(1,-24,0,1),
Position=UDim2.new(0,12,0,30),BorderSizePixel=0})y.scroll=r.new('ScrollingFrame'
,{Parent=z,Name='Output',BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.
new(1,-20,1,-42),Position=UDim2.fromOffset(10,36),CanvasSize=UDim2.fromOffset(0,
0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=2,
ScrollBarImageColor3=x.TextDim,ScrollBarImageTransparency=0.5,ElasticBehavior=
Enum.ElasticBehavior.Never,ClipsDescendants=true})r.new('UIListLayout',{Parent=y
.scroll,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,2)})return y end function t:Log(u,v)local w=self.
window.theme local x='['..os.date('%H:%M:%S')..']'local y=r.new('Frame',{Parent=
self.scroll,Name='Line',BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BorderSizePixel=0,LayoutOrder=#self.lines+1})
r.new('UIListLayout',{Parent=y,FillDirection=Enum.FillDirection.Vertical,
SortOrder=Enum.SortOrder.LayoutOrder})local z=r.text(y,{Text=x..'  '..tostring(u
),TextSize=11,Font=w.MonoFont,TextColor3=v or w.TextMuted,Size=UDim2.new(1,0,0,0
),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true})table.insert(self.lines,y
)if#self.lines>self.maxLines then local A=table.remove(self.lines,1)if A then A:
Destroy()end end local A=self.scroll.AbsoluteCanvasSize self.scroll.
CanvasPosition=Vector2.new(0,math.max(A.Y-self.scroll.AbsoluteWindowSize.Y,0))
return z end function t:Clear()for u,v in ipairs(self.lines)do if v.Parent then
v:Destroy()end end self.lines={}end function t:SetTitle(u)self.name=u if self.
titleLabel then self.titleLabel.Text=u end end function t:Destroy()self.
destroyed=true if self.frame then self.frame:Destroy()end end return t end)()
local s=(function()local s=d local t={}t.__index=t function t.new(u,v,w)if type(
w)=='string'then w={Content=w}end w=w or{}local x=u.theme local y=setmetatable({
},t)y.window=u y.name=w.Name or'Text'local z=s.new('Frame',{Parent=v,Name=y.name
,BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BorderSizePixel=0})y.frame=z s.new('UIListLayout',{Parent=z,
FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder,
Padding=UDim.new(0,3)})if w.Title and w.Title~=''then s.text(z,{Text=w.Title,
TextSize=13,Font=x.SemiboldFont,TextColor3=x.Text,Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,LayoutOrder=1})end y.label=s
.text(z,{Text=w.Content or w.Text or'',TextSize=12,Font=x.Font,TextColor3=x.
TextMuted,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped
=true,LayoutOrder=2})return y end function t:SetContent(u)self.label.Text=u end
function t:Destroy()if self.frame then self.frame:Destroy()end end return t end
)()local t=(function()local t=d local u={}u.__index=u function u.new(v,w,x)if
type(x)=='string'then x={Text=x}end x=x or{}local y=v.theme local z=
setmetatable({},u)z.window=v local A=t.new('Frame',{Parent=w,Name='Divider',
BackgroundTransparency=1,Size=UDim2.new(1,0,0,x.Text and 24 or 14),
BorderSizePixel=0})z.frame=A if x.Text and x.Text~=''then local B=t.text(A,{Text
=x.Text,TextSize=11,Font=y.Font,TextColor3=y.TextDim,TextXAlignment=Enum.
TextXAlignment.Center,Size=UDim2.fromScale(0,1),AutomaticSize=Enum.AutomaticSize
.X,Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5)})local C=t
.textWidth(y.Font,11,x.Text)for D,E in ipairs({-1,1})do local F=t.new('Frame',{
Parent=A,BackgroundColor3=y.Divider,BackgroundTransparency=y.DividerTransparency
,Size=UDim2.new(0.5,-C/2-18,0,1),Position=UDim2.new(if E==1 then 0.5 else 0,if E
==1 then 14 else-14,0.5,0),BorderSizePixel=0})if E==-1 then F.AnchorPoint=
Vector2.new(1,0.5)F.Position=UDim2.new(0.5,-C/2-12,0.5,0)else F.Position=UDim2.
new(0.5,C/2+12,0.5,0)end end z.label=B else t.new('Frame',{Parent=A,
BackgroundColor3=y.Divider,BackgroundTransparency=y.DividerTransparency,Size=
UDim2.new(1,0,0,1),Position=UDim2.fromScale(0,0.5),BorderSizePixel=0})end return
z end function u:Destroy()if self.frame then self.frame:Destroy()end end return
u end)()local u=(function()local u=d local v=a local w={}w.__index=w function w.
new(x,y,z)if type(z)=='string'then z={Text=z}end z=z or{}local A=x.theme local B
=setmetatable({},w)B.window=x B.color=z.Color or A.Accent B.text=z.Text or z.
Name or'Tag'local C=u.new('Frame',{Parent=y,Name='Tag',BackgroundTransparency=1,
Size=UDim2.new(1,0,0,24),BorderSizePixel=0})B.holder=C local D=u.new('Frame',{
Parent=C,Name='Pill',BackgroundColor3=B.color,BackgroundTransparency=0.86,Size=
UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Position=UDim2.fromOffset(
0,0),BorderSizePixel=0})u.corner(D,UDim.new(1,0))u.stroke(D,B.color,0.7)u.
padding(D,0,10,0,10)B.pill=D B.stroke=D:FindFirstChildOfClass('UIStroke')B.icon=
nil if z.Icon then B.icon=v.image(D,z.Icon,{Size=UDim2.fromOffset(11,11),
Position=UDim2.fromOffset(0,0),Color=B.color})end u.new('UIListLayout',{Parent=D
,FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,5)})B.label=u.text(D,{Text=B.text,TextSize=11,Font=A.SemiboldFont,TextColor3=B.
color,Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,LayoutOrder=2})
return B end function w:SetText(x)self.text=x self.label.Text=x end function w:
SetColor(x)self.color=x self.pill.BackgroundColor3=x self.label.TextColor3=x if
self.icon then self.icon.ImageColor3=x end if self.stroke then self.stroke.Color
=x end end function w:Destroy()if self.holder then self.holder:Destroy()end end
return w end)()local v=(function()local v=d local w=h local x=i local y=j local
z=k local A=l local B=m local C=n local D=o local E=p local F=q local G=r local
H=s local I=t local J=u local K={}K.__index=K function K.new(L,M,N)if type(N)==
'string'then N={Name=N}end N=N or{}local O=L.window local P=O.theme local Q=
setmetatable({},K)Q.window=O Q.tab=L Q.name=N.Name or'Section'Q.elements={}local
R=v.new('Frame',{Parent=M,Name=Q.name,BackgroundTransparency=1,Size=UDim2.new(1,
0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BorderSizePixel=0})Q.frame=R v.new(
'UIListLayout',{Parent=R,FillDirection=Enum.FillDirection.Vertical,SortOrder=
Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4)})w.header(O,R,Q.name,N.Icon)
local S=v.new('Frame',{Parent=R,Name='Items',BackgroundTransparency=1,Size=UDim2
.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BorderSizePixel=0})Q.items=S v.
new('UIListLayout',{Parent=S,FillDirection=Enum.FillDirection.Vertical,SortOrder
=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,7)})if N.Collapsible then R.
LegacyCollapsible=true end return Q end function K:CreateButton(L)local M=x.new(
self.window,self.items,L)table.insert(self.elements,M)return M end function K:
CreateToggle(L)local M=y.new(self.window,self.items,L)table.insert(self.elements
,M)return M end function K:CreateSlider(L)local M=z.new(self.window,self.items,L
)table.insert(self.elements,M)return M end function K:CreateDropdown(L)local M=A
.new(self.window,self.items,L)table.insert(self.elements,M)return M end function
K:CreateInput(L)local M=B.new(self.window,self.items,L)table.insert(self.
elements,M)return M end function K:CreateKeybind(L)local M=C.new(self.window,
self.items,L)table.insert(self.elements,M)return M end function K:
CreateColorPicker(L)local M=D.new(self.window,self.items,L)table.insert(self.
elements,M)return M end function K:CreateStat(L)local M=E.new(self.window,self.
items,L)table.insert(self.elements,M)return M end function K:CreateProgress(L)
local M=F.new(self.window,self.items,L)table.insert(self.elements,M)return M end
function K:CreateConsole(L)local M=G.new(self.window,self.items,L)table.insert(
self.elements,M)return M end function K:CreateText(L)local M=H.new(self.window,
self.items,L)table.insert(self.elements,M)return M end function K:CreateDivider(
L)local M=I.new(self.window,self.items,L)table.insert(self.elements,M)return M
end function K:CreateTag(L)local M=J.new(self.window,self.items,L)table.insert(
self.elements,M)return M end function K:Destroy()if self.frame then self.frame:
Destroy()end end return K end)()local w=(function()local w=d local x=a local y=v
local z=i local A=j local B=k local C=l local D=m local E=n local F=o local G=p
local H=q local I=r local J=s local K=t local L=u local M={}M.__index=M function
M.new(N,O)O=O or{}local P=setmetatable({},M)P.window=N P.name=O.Name or O.name
or'Tab'P.icon=O.Icon or O.icon P.order=O.Order or(#N.tabs+1)P.elements={}P.
sections={}P.selected=false P:_buildButton()P:_buildPage()return P end function
M:_buildButton()local N=self.window.theme local O=w.new('TextButton',{Parent=
self.window.tabScroll,Name=self.name,BackgroundColor3=Color3.fromRGB(255,255,255
),BackgroundTransparency=1,Size=UDim2.new(1,0,0,34),BorderSizePixel=0,Text='',
AutoButtonColor=false,LayoutOrder=self.order})w.corner(O,UDim.new(0,9))self.
button=O self.stroke=w.stroke(O,N.ElementStroke,1)self.bar=w.new('Frame',{Parent
=O,Name='Accent',BackgroundColor3=N.Accent,BackgroundTransparency=0,Size=UDim2.
new(0,2,0,14),Position=UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BorderSizePixel=0,Visible=false})w.corner(self.bar,UDim.new(1,0))self.iconLabel=
x.image(O,self.icon or'circle',{Size=UDim2.fromOffset(15,15),Position=UDim2.new(
0,12,0.5,0),AnchorPoint=Vector2.new(0,0.5),Color=N.TextMuted})self.label=w.text(
O,{Text=self.name,TextSize=13,Font=N.Font,TextColor3=N.TextMuted,Size=UDim2.new(
1,-38,1,0),Position=UDim2.fromOffset(36,0),TextTruncate=Enum.TextTruncate.AtEnd}
)self.window:Connect(O.MouseButton1Click,function()self.window:SelectTab(self)
end)self.window:Connect(O.MouseEnter,function()if not self.selected then w.
tween(O,0.18,{BackgroundTransparency=0.955})w.tween(self.label,0.18,{TextColor3=
N.Text})if self.iconLabel then w.tween(self.iconLabel,0.18,{ImageColor3=N.
TextMuted})end end end)self.window:Connect(O.MouseLeave,function()if not self.
selected then w.tween(O,0.18,{BackgroundTransparency=1})w.tween(self.label,0.18,
{TextColor3=N.TextMuted})if self.iconLabel then w.tween(self.iconLabel,0.18,{
ImageColor3=N.TextMuted})end end end)self:UpdateAppearance()end function M:
_buildPage()local N=w.new('ScrollingFrame',{Parent=self.window.content,Name=self
.name,BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.fromScale(1,1),
CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollBarThickness=2,ScrollBarImageColor3=self.window.theme.TextDim,
ScrollBarImageTransparency=0.4,ElasticBehavior=Enum.ElasticBehavior.Never,
ClipsDescendants=true,Visible=false})w.padding(N,14,10,18,14)w.new(
'UIListLayout',{Parent=N,FillDirection=Enum.FillDirection.Vertical,SortOrder=
Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,10)})self.page=N end function M:
UpdateAppearance()local N=self.window.theme if not self.button then return end
if self.selected then w.tween(self.button,0.22,{BackgroundTransparency=0.88})w.
tween(self.stroke,0.22,{Transparency=0.9})w.tween(self.label,0.22,{TextColor3=N.
Text})if self.iconLabel then w.tween(self.iconLabel,0.22,{ImageColor3=N.Accent})
end self.bar.Visible=true else w.tween(self.button,0.22,{BackgroundTransparency=
1})w.tween(self.stroke,0.22,{Transparency=1})w.tween(self.label,0.22,{TextColor3
=N.TextMuted})if self.iconLabel then w.tween(self.iconLabel,0.22,{ImageColor3=N.
TextMuted})end self.bar.Visible=false end end function M:_target()if#self.
sections>0 then return self.sections[#self.sections].items end return self.page
end function M:CreateSection(N)local O=y.new(self,self.page,N)table.insert(self.
sections,O)return O end function M:CreateButton(N)local O=z.new(self.window,self
:_target(),N)table.insert(self.elements,O)return O end function M:CreateToggle(N
)local O=A.new(self.window,self:_target(),N)table.insert(self.elements,O)return
O end function M:CreateSlider(N)local O=B.new(self.window,self:_target(),N)table
.insert(self.elements,O)return O end function M:CreateDropdown(N)local O=C.new(
self.window,self:_target(),N)table.insert(self.elements,O)return O end function
M:CreateInput(N)local O=D.new(self.window,self:_target(),N)table.insert(self.
elements,O)return O end function M:CreateKeybind(N)local O=E.new(self.window,
self:_target(),N)table.insert(self.elements,O)return O end function M:
CreateColorPicker(N)local O=F.new(self.window,self:_target(),N)table.insert(self
.elements,O)return O end function M:CreateStat(N)local O=G.new(self.window,self:
_target(),N)table.insert(self.elements,O)return O end function M:CreateProgress(
N)local O=H.new(self.window,self:_target(),N)table.insert(self.elements,O)return
O end function M:CreateConsole(N)local O=I.new(self.window,self:_target(),N)
table.insert(self.elements,O)return O end function M:CreateText(N)local O=J.new(
self.window,self:_target(),N)table.insert(self.elements,O)return O end function
M:CreateDivider(N)local O=K.new(self.window,self:_target(),N)table.insert(self.
elements,O)return O end function M:CreateTag(N)local O=L.new(self.window,self:
_target(),N)table.insert(self.elements,O)return O end function M:Destroy()for N,
O in ipairs(self.elements)do if O.Destroy then O:Destroy()end end if self.page
then self.page:Destroy()end if self.button then self.button:Destroy()end end
return M end)()local x=(function()local x=d local y=a local z=b local A=e local
B=f local C=g local D=w local E=game:GetService('Players')local F=game:
GetService('UserInputService')local G={}G.__index=G local function guiContainer(
)local H=gethui if type(H)=='function'then local I,J=pcall(H)if I and J then
return J end end local I=game:GetService('CoreGui')local J=pcall(function()local
J=Instance.new('Folder')J.Parent=I J:Destroy()end)if J then return I end return
E.LocalPlayer:WaitForChild('PlayerGui')end function G.new(H,I)I=I or{}local J=
setmetatable({},G)J.library=H J.theme=I.Theme or H.theme J.properties=I J.title=
I.Title or I.title or'Liquid'J.subtitle=I.Subtitle or I.subtitle or''J.icon=I.
Icon or I.icon or'droplets'J.size=I.Size or J.theme.WindowSize J.configName=I.
ConfigName or'config'J.autoSave=I.AutoSave~=false J.toggleKey=I.ToggleKey J.tabs
={}J.controls={}J.connections={}J.notifications={}J.toasts={}J.notificationOrder
=0 J.visible=false J.minimized=false J.destroyed=false J.saveToken=0 J:
_createGui()J:_buildBody()J:_buildHeader()J:_buildSidebar()J:_buildContent()J:
_bindInput()J:_intro()if I.Welcome~=false then task.delay(I.WelcomeDelay or 0.85
,function()if J.destroyed or not J.visible then return end local K=E.LocalPlayer
local L=K.DisplayName local M=I.WelcomeText or'Welcome to'J:Toast({Avatar=if I.
WelcomeAvatar==false then nil else K.UserId,Title=L,Subtitle=M..' '..J.title,
Duration=I.WelcomeDuration or 6})end)end return J end function G:_createGui()
local H=guiContainer()self.screenGui=x.new('ScreenGui',{Name='Liquid_'..
tostring(math.random(100000,999999)),ResetOnSpawn=false,IgnoreGuiInset=true,
DisplayOrder=500,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,ClipToDeviceSafeArea
=false})self.screenGui.Parent=H self.overlayLayer=x.new('Frame',{Parent=self.
screenGui,Name='Overlay',BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
ZIndex=50,Active=false})self.notificationContainer=x.new('Frame',{Parent=self.
screenGui,Name='Notifications',BackgroundTransparency=1,Size=UDim2.fromOffset(
320,0),AutomaticSize=Enum.AutomaticSize.Y,Position=UDim2.new(1,-16,0,16),
AnchorPoint=Vector2.new(1,0),ZIndex=80})x.new('UIListLayout',{Parent=self.
notificationContainer,FillDirection=Enum.FillDirection.Vertical,
HorizontalAlignment=Enum.HorizontalAlignment.Right,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,8)})self.toastContainer=x.new('Frame',{Parent=
self.screenGui,Name='Toasts',BackgroundTransparency=1,Size=UDim2.new(1,0,0,180),
Position=UDim2.fromOffset(0,0),ZIndex=75})self.holder=x.new('Frame',{Parent=self
.screenGui,Name='Window',BackgroundTransparency=1,Size=self.size,Position=UDim2.
fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),ZIndex=1})self.shadow=x.
shadow(self.holder,74,1)self.shadow.ZIndex=1 self.body=x.new('CanvasGroup',{
Parent=self.holder,Name='Body',BackgroundColor3=Color3.fromRGB(8,9,14),
BackgroundTransparency=self.theme.WindowTransparency,Size=UDim2.fromScale(1,1),
BorderSizePixel=0,ClipsDescendants=true,ZIndex=2})x.corner(self.body,self.theme.
WindowCorner)x.gradient(self.body,self.theme.Background,self.theme.
BackgroundRotation)self.rim=x.stroke(self.body,Color3.fromRGB(255,255,255),0,1)x
.gradient(self.rim,ColorSequence.new(Color3.fromRGB(255,255,255)),120,x.
numberSequence({0.62,0.9,0.74}))local I=x.new('Frame',{Parent=self.body,Name=
'Glass',BackgroundColor3=self.theme.Glass,BackgroundTransparency=0,Size=UDim2.
fromScale(1,1),BorderSizePixel=0,ZIndex=0})x.gradient(I,self.theme.GlassGradient
,135,self.theme.GlassGradientTransparency)local J=x.new('Frame',{Parent=self.
body,Name='Sheen',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=0,Size=UDim2.new(1,-44,0,1),Position=UDim2.new(0,22,0,1),
BorderSizePixel=0,ZIndex=0})x.gradient(J,ColorSequence.new(Color3.fromRGB(255,
255,255)),0,x.numberSequence({1,0.55,1}))end function G:_buildBody()self.header=
x.new('Frame',{Parent=self.body,Name='Header',BackgroundTransparency=1,Size=
UDim2.new(1,0,0,self.theme.HeaderHeight),ZIndex=4})self.headerDivider=x.new(
'Frame',{Parent=self.body,Name='HeaderDivider',BackgroundColor3=self.theme.
Divider,BackgroundTransparency=self.theme.DividerTransparency,Size=UDim2.new(1,-
32,0,1),Position=UDim2.new(0,16,0,self.theme.HeaderHeight),BorderSizePixel=0,
ZIndex=4})end function G:_buildHeader()local H=self.theme local I=x.new('Frame',
{Parent=self.header,Name='Logo',BackgroundColor3=H.Accent,BackgroundTransparency
=0.86,Size=UDim2.fromOffset(30,30),Position=UDim2.new(0,16,0.5,0),AnchorPoint=
Vector2.new(0,0.5),BorderSizePixel=0,ZIndex=5})x.corner(I,UDim.new(0,9))x.
stroke(I,H.Accent,0.72)y.image(I,self.icon,{Size=UDim2.fromOffset(16,16),
Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),Color=H.
Accent})x.text(self.header,{Name='Title',Text=self.title,TextSize=14,Font=H.
SemiboldFont,TextColor3=H.Text,Size=UDim2.new(0.5,0,0,17),Position=UDim2.new(0,
56,0.5,-8),TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=5})self.subtitleLabel=x.
text(self.header,{Name='Subtitle',Text=self.subtitle,TextSize=11,Font=H.Font,
TextColor3=H.TextMuted,Size=UDim2.new(0.5,0,0,14),Position=UDim2.new(0,56,0.5,9)
,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=5})self.buttons={}local function
addButton(J,K,L,M)local N=x.new('TextButton',{Parent=self.header,Name=J,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.97,Size=
UDim2.fromOffset(26,26),Position=UDim2.new(1,L,0.5,0),AnchorPoint=Vector2.new(1,
0.5),BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=6})x.corner(N,UDim.
new(0,8))local O=x.stroke(N,H.ElementStroke,0.94)local P=y.image(N,K,{Size=UDim2
.fromOffset(13,13),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5
,0.5),Color=H.TextMuted})self:Connect(N.MouseEnter,function()x.tween(N,0.18,{
BackgroundTransparency=0.88})x.tween(O,0.18,{Transparency=0.8})x.tween(P,0.18,{
ImageColor3=H.Text})end)self:Connect(N.MouseLeave,function()x.tween(N,0.18,{
BackgroundTransparency=0.97})x.tween(O,0.18,{Transparency=0.94})x.tween(P,0.18,{
ImageColor3=H.TextMuted})end)self:Connect(N.MouseButton1Click,M)table.insert(
self.buttons,N)return N end addButton('Minimize','minus',-46,function()self:
SetMinimized(not self.minimized)end)addButton('Close','x',-14,function()self:
SetVisible(false)end)self:Connect(self.header.InputBegan,function(J)if J.
UserInputType~=Enum.UserInputType.MouseButton1 and J.UserInputType~=Enum.
UserInputType.Touch then return end local K=J.Target if K then for L,M in
ipairs(self.buttons)do if K==M or K:IsDescendantOf(M)then return end end end
self.dragging=true self.dragStart=J.Position self.dragOrigin=self.holder.
Position self:Connect(J.Changed,function()if J.UserInputState==Enum.
UserInputState.End then self.dragging=false end end)end)self:Connect(F.
InputChanged,function(J)if not self.dragging or not self.dragStart or not self.
dragOrigin then return end if J.UserInputType~=Enum.UserInputType.MouseMovement
and J.UserInputType~=Enum.UserInputType.Touch then return end local K=J.Position
-self.dragStart self.holder.Position=UDim2.new(self.dragOrigin.X.Scale,self.
dragOrigin.X.Offset+K.X,self.dragOrigin.Y.Scale,self.dragOrigin.Y.Offset+K.Y)end
)end function G:_buildSidebar()local H=self.theme self.sidebar=x.new('Frame',{
Parent=self.body,Name='Sidebar',BackgroundTransparency=1,Size=UDim2.new(0,H.
SidebarWidth,1,-H.HeaderHeight),Position=UDim2.new(0,0,0,H.HeaderHeight),ZIndex=
3})self.sidebarDivider=x.new('Frame',{Parent=self.body,Name='SidebarDivider',
BackgroundColor3=H.Divider,BackgroundTransparency=H.DividerTransparency,Size=
UDim2.new(0,1,1,-H.HeaderHeight-24),Position=UDim2.new(0,H.SidebarWidth,0,H.
HeaderHeight+12),BorderSizePixel=0,ZIndex=3})self.tabScroll=x.new(
'ScrollingFrame',{Parent=self.sidebar,Name='Tabs',BackgroundTransparency=1,
BorderSizePixel=0,Size=UDim2.new(1,-14,1,-30),Position=UDim2.fromOffset(8,12),
CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollBarThickness=2,ScrollBarImageColor3=H.TextDim,ScrollBarImageTransparency=
0.5,ElasticBehavior=Enum.ElasticBehavior.Never,ZIndex=3})x.new('UIListLayout',{
Parent=self.tabScroll,FillDirection=Enum.FillDirection.Vertical,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,5)})x.padding(self.tabScroll,0,4,8,0)x.text(self.
sidebar,{Name='Footer',Text=self.title..'  '..self.library.Version,TextSize=10,
Font=H.Font,TextColor3=H.TextDim,TextXAlignment=Enum.TextXAlignment.Center,Size=
UDim2.new(1,-14,0,14),Position=UDim2.new(0,8,1,-22),ZIndex=3})end function G:
_buildContent()self.content=x.new('Frame',{Parent=self.body,Name='Content',
BackgroundTransparency=1,Size=UDim2.new(1,-self.theme.SidebarWidth,1,-self.theme
.HeaderHeight),Position=UDim2.new(0,self.theme.SidebarWidth,0,self.theme.
HeaderHeight),ClipsDescendants=true,ZIndex=3})end function G:_bindInput()self:
Connect(F.InputBegan,function(H,I)if I then return end if not self.toggleKey or
H.KeyCode~=self.toggleKey then return end local J=F:GetFocusedTextBox()if J then
return end self:SetVisible(not self.visible)end)end function G:_intro()self.
holder.Visible=true self.holder.Size=UDim2.fromOffset(self.size.X.Offset-26,self
.size.Y.Offset-18)self.body.GroupTransparency=1 self.visible=true x.tween(self.
body,0.55,{GroupTransparency=0},Enum.EasingStyle.Quint)x.tween(self.holder,0.6,{
Size=self.size},Enum.EasingStyle.Exponential)x.tween(self.shadow,0.6,{
ImageTransparency=0.4},Enum.EasingStyle.Quint)end function G:Connect(H,I)local J
=H:Connect(I)table.insert(self.connections,J)return J end function G:
NextNotificationOrder()self.notificationOrder+=1 return self.notificationOrder
end function G:CreateTab(H)if type(H)=='string'then H={Name=H}end H=H or{}local
I=D.new(self,H)table.insert(self.tabs,I)if#self.tabs==1 then self:SelectTab(I)
end return I end function G:SelectTab(H)for I,J in ipairs(self.tabs)do local K=J
==H J.selected=K J.page.Visible=K J:UpdateAppearance()end if H and H.page then H
.page.CanvasPosition=Vector2.new(0,0)end end function G:GetTab(H)for I,J in
ipairs(self.tabs)do if J.name==H then return J end end return nil end function G
:SetToggleKey(H)self.toggleKey=H end function G:SetVisible(H)if self.destroyed
then return end H=if H==nil then not self.visible else H if H==self.visible then
return end self.visible=H local I=if self.minimized then UDim2.fromOffset(232,
self.theme.HeaderHeight)else self.size self.holder.Visible=true if H then self.
holder.Size=UDim2.fromOffset(I.X.Offset-18,I.Y.Offset-12)self.body.
GroupTransparency=1 x.tween(self.body,0.4,{GroupTransparency=0},Enum.EasingStyle
.Quint)x.tween(self.holder,0.45,{Size=I},Enum.EasingStyle.Exponential)else x.
tween(self.body,0.25,{GroupTransparency=1},Enum.EasingStyle.Quart)x.tween(self.
holder,0.3,{Size=UDim2.fromOffset(I.X.Offset-18,I.Y.Offset-12)},Enum.EasingStyle
.Quint)task.delay(0.32,function()if not self.visible and not self.destroyed then
self.holder.Visible=false end end)end end function G:Toggle()self:SetVisible(not
self.visible)end function G:SetMinimized(H)if self.destroyed then return end H=
if H==nil then not self.minimized else H if H==self.minimized then return end
self.minimized=H self.sidebar.Visible=not H self.sidebarDivider.Visible=not H
self.headerDivider.Visible=not H self.content.Visible=not H local I=if H then
UDim2.fromOffset(232,self.theme.HeaderHeight)else self.size x.tween(self.holder,
0.45,{Size=I},Enum.EasingStyle.Exponential)end function G:Notify(H)return A.new(
self,H)end function G:Toast(H)return C.new(self,H)end function G:Popup(H)return
B.new(self,H)end function G:Register(H)table.insert(self.controls,H)if self.
autoSave and type(writefile)=='function'then self:_scheduleSave()end return H
end function G:_scheduleSave()self.saveToken+=1 local H=self.saveToken task.
delay(2,function()if self.destroyed or H~=self.saveToken or not self.autoSave
then return end z.save(self,self.configName)end)end function G:Save(H)return z.
save(self,H or self.configName)end function G:Load(H)return z.load(self,H or
self.configName)end function G:Delete(H)return z.delete(H or self.configName)end
function G:GetConfigs()return z.list()end function G:SetAutoSave(H)self.autoSave
=H end function G:Destroy()if self.destroyed then return end self.destroyed=true
for H,I in ipairs(self.connections)do pcall(function()I:Disconnect()end)end self
.connections={}if self.screenGui then self.screenGui:Destroy()end end return G
end)()local y=a local z=b local A=c local B=x local C={}C.__index=C C.Version=
'1.0.0'C.Themes={Obsidian=A}C.Icons=y C.Saving=z local D=setmetatable({},C)D.
theme=A D.window=nil D.Version=C.Version D.Themes=C.Themes function C:SetTheme(E
)if type(E)=='string'then local F=C.Themes[E]if F then self.theme=F end return
self.theme end if type(E)=='table'then for F,G in pairs(E)do self.theme[F]=G end
end return self.theme end function C:SetIcons(E)y.setType(E)end function C:
CreateWindow(E)local F=B.new(self,E)self.window=F return F end function C:Notify
(E)if self.window then return self.window:Notify(E)end return nil end function C
:Toast(E)if self.window then return self.window:Toast(E)end return nil end
function C:Popup(E)if self.window then return self.window:Popup(E)end return nil
end return D