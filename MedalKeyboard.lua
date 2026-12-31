--==================================================
-- MEDAL KEYBOARD V18.3
-- DEVELOPED BY VHS | DELTA EXECUTOR | MOBILE
-- 17 ORIGINAL THEMES + 83 CUSTOM THEMES = 100
-- SPECIAL EDITION: PALETA DOS 100 TEMAS
--==================================================

local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

pcall(function()
    for _, name in ipairs({"MedalKeyboardV12", "MedalKeyboardV13", "MedalKeyboardV14", "MedalKeyboardV15", "MedalKeyboardV16", "MedalKeyboardV16_1", "MedalKeyboardV17", "MedalKeyboardV18", "MedalKeyboardV18_3"}) do
        local old = CoreGui:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "MedalKeyboardV18_3"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
gui.Parent = CoreGui

local connections = {}
local function track(connection)
    table.insert(connections, connection)
    return connection
end

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
    return c
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Parent = obj
    return s
end

local function tween(obj, duration, props, style)
    local t = TweenService:Create(obj, TweenInfo.new(duration, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local function rgb(r,g,b) return Color3.fromRGB(r,g,b) end

--==================================================
-- 17 TEMAS ORIGINAIS
--==================================================
local themes = {
RED={Panel=rgb(24,10,14),Section=rgb(39,17,23),Key=rgb(65,23,32),Accent=rgb(235,45,70),Text=rgb(255,245,245),KeyText=rgb(255,255,255),Border=rgb(190,35,55)},
BLUE={Panel=rgb(10,17,30),Section=rgb(19,31,52),Key=rgb(29,48,78),Accent=rgb(55,135,255),Text=rgb(240,247,255),KeyText=rgb(255,255,255),Border=rgb(40,105,210)},
PURPLE={Panel=rgb(20,11,31),Section=rgb(37,21,55),Key=rgb(59,32,83),Accent=rgb(177,100,255),Text=rgb(250,242,255),KeyText=rgb(255,255,255),Border=rgb(125,65,190)},
GREEN={Panel=rgb(10,25,18),Section=rgb(19,43,30),Key=rgb(29,64,44),Accent=rgb(65,210,130),Text=rgb(240,255,245),KeyText=rgb(255,255,255),Border=rgb(40,145,85)},
WHITE={Panel=rgb(220,224,232),Section=rgb(239,242,248),Key=rgb(211,216,226),Accent=rgb(65,125,210),SelectedKey=rgb(185,202,226),Active=rgb(175,198,230),Text=rgb(10,10,10),KeyText=rgb(25,25,25),Border=rgb(110,150,205),MenuButton=rgb(235,239,247),MenuButtonText=rgb(0,0,0)},
ORANGE={Panel=rgb(31,17,9),Section=rgb(52,29,15),Key=rgb(79,43,20),Accent=rgb(255,145,55),Text=rgb(255,247,235),KeyText=rgb(255,255,255),Border=rgb(190,95,30)},
BLACK={Panel=rgb(0,0,0),Section=rgb(12,12,12),Key=rgb(0,0,0),Accent=rgb(130,130,130),SelectedKey=rgb(55,55,55),Active=rgb(75,75,75),Text=rgb(245,245,245),KeyText=rgb(255,255,255),Border=rgb(80,80,80),MenuButton=rgb(48,48,48),MenuButtonText=rgb(255,255,255)},
CYAN={Panel=rgb(8,25,29),Section=rgb(15,43,48),Key=rgb(24,65,70),Accent=rgb(50,220,225),Text=rgb(235,255,255),KeyText=rgb(255,255,255),Border=rgb(35,155,165)},
PINK={Panel=rgb(35,12,26),Section=rgb(58,20,43),Key=rgb(85,30,62),Accent=rgb(255,105,180),Text=rgb(255,240,248),KeyText=rgb(255,255,255),Border=rgb(190,65,130)},
GOLD={Panel=rgb(31,24,10),Section=rgb(54,42,17),Key=rgb(82,62,23),Accent=rgb(235,190,65),Text=rgb(255,250,225),KeyText=rgb(255,255,255),Border=rgb(175,135,40)},
ICE={Panel=rgb(12,27,40),Section=rgb(23,48,67),Key=rgb(36,68,91),Accent=rgb(145,220,255),Text=rgb(235,248,255),KeyText=rgb(255,255,255),Border=rgb(85,165,205)},
LIME={Panel=rgb(19,28,10),Section=rgb(35,49,17),Key=rgb(52,72,23),Accent=rgb(170,220,65),Text=rgb(245,255,225),KeyText=rgb(255,255,255),Border=rgb(120,165,40)},
MEDAL={Panel=rgb(12,9,8),Section=rgb(29,20,15),Key=rgb(53,36,23),Accent=rgb(244,194,95),SelectedKey=rgb(117,78,34),Active=rgb(156,108,45),Text=rgb(255,239,205),KeyText=rgb(255,226,160),Border=rgb(186,132,52),MenuButton=rgb(244,194,95),MenuButtonText=rgb(25,18,10)},
STEEL={Panel=rgb(18,20,24),Section=rgb(34,38,44),Key=rgb(53,59,68),Accent=rgb(160,175,190),Text=rgb(240,245,250),KeyText=rgb(255,255,255),Border=rgb(100,115,130)},
BLOOD={Panel=rgb(12,5,7),Section=rgb(32,8,12),Key=rgb(58,10,17),Accent=rgb(190,15,35),Text=rgb(255,230,230),KeyText=rgb(255,255,255),Border=rgb(115,10,25)},
OBSIDIAN={Panel=rgb(8,7,12),Section=rgb(19,16,25),Key=rgb(34,28,43),Accent=rgb(145,100,190),Text=rgb(245,235,255),KeyText=rgb(255,255,255),Border=rgb(85,60,115)},
SUNSET={Panel=rgb(35,14,20),Section=rgb(65,25,31),Key=rgb(100,39,40),Accent=rgb(255,145,90),Text=rgb(255,240,225),KeyText=rgb(255,255,255),Border=rgb(190,75,55)}
}

local themeNames = {"RED","BLUE","PURPLE","GREEN","WHITE","ORANGE","BLACK","CYAN","PINK","GOLD","ICE","LIME","MEDAL","STEEL","BLOOD","OBSIDIAN","SUNSET"}

--==================================================
-- 83 CORES PERSONALIZADAS
--==================================================
local customColors = {
COCOA=rgb(112,72,43), CRIMSON=rgb(220,20,60), SCARLET=rgb(255,36,0), CHERRY=rgb(190,35,75), RUBY=rgb(155,17,30),
ROSE=rgb(232,80,120), CORAL=rgb(255,110,95), SALMON=rgb(250,128,114), PEACH=rgb(255,190,150), APRICOT=rgb(251,150,90),
TANGERINE=rgb(245,110,20), PAPAYA=rgb(255,145,65), AMBER=rgb(255,190,35), HONEY=rgb(220,160,45), GOLDENROD=rgb(218,165,32),
MUSTARD=rgb(190,150,25), LEMON=rgb(245,235,55), CANARY=rgb(255,245,80), CHARTREUSE=rgb(150,220,30), JADE=rgb(0,168,107),
EMERALD=rgb(0,190,110), MINT=rgb(110,230,180), SAGE=rgb(145,175,130), OLIVE=rgb(115,125,35), MOSS=rgb(80,115,55),
FOREST=rgb(20,95,55), PINE=rgb(25,105,75), TEAL=rgb(0,135,135), TURQUOISE=rgb(45,210,190), AQUAMARINE=rgb(100,220,200),
AZURE=rgb(0,145,255), SKY=rgb(90,190,255), CERULEAN=rgb(0,125,190), COBALT=rgb(25,70,190), SAPPHIRE=rgb(35,90,210),
NAVY=rgb(15,30,85), INDIGO=rgb(75,45,150), VIOLET=rgb(135,65,220), LAVENDER=rgb(185,155,235), LILAC=rgb(195,145,220),
ORCHID=rgb(205,90,210), AMETHYST=rgb(150,75,190), MAGENTA=rgb(220,0,170), FUCHSIA=rgb(245,40,180), PLUM=rgb(110,45,100),
BERRY=rgb(155,35,90), WINE=rgb(105,20,45), BURGUNDY=rgb(115,25,45), GRAPHITE=rgb(65,70,80), CHARCOAL=rgb(45,48,55),
SLATE=rgb(90,105,120), ASH=rgb(125,130,135), SMOKE=rgb(100,105,110), SILVER=rgb(175,185,195), CHROME=rgb(205,215,225),
PLATINUM=rgb(195,195,185), PEARL=rgb(235,225,210), IVORY=rgb(245,238,215), SNOW=rgb(245,250,255), FROST=rgb(190,225,245),
GLACIER=rgb(135,200,225), ARCTIC=rgb(170,225,245), ICEBERG=rgb(155,210,235), STORM=rgb(75,90,115), MIDNIGHT=rgb(15,20,45),
SHADOW=rgb(40,35,55), ONYX=rgb(20,20,25), ABYSS=rgb(8,18,35), COSMIC=rgb(65,35,120), GALAXY=rgb(95,35,150),
AURORA=rgb(65,220,170), NEBULA=rgb(125,55,185), TWILIGHT=rgb(70,65,135), DUSK=rgb(105,65,90), DAWN=rgb(255,170,145),
ELECTRIC=rgb(40,110,255), NEON=rgb(80,255,70), LAVA=rgb(235,65,20), VOLCANIC=rgb(125,35,25), IRIDESCENT=rgb(170,110,210),
ULTRAMARINE=rgb(45,55,190), PERIWINKLE=rgb(135,145,235), CERISE=rgb(220,55,120)
}

local customNames = {"COCOA","CRIMSON","SCARLET","CHERRY","RUBY","ROSE","CORAL","SALMON","PEACH","APRICOT","TANGERINE","PAPAYA","AMBER","HONEY","GOLDENROD","MUSTARD","LEMON","CANARY","CHARTREUSE","JADE","EMERALD","MINT","SAGE","OLIVE","MOSS","FOREST","PINE","TEAL","TURQUOISE","AQUAMARINE","AZURE","SKY","CERULEAN","COBALT","SAPPHIRE","NAVY","INDIGO","VIOLET","LAVENDER","LILAC","ORCHID","AMETHYST","MAGENTA","FUCHSIA","PLUM","BERRY","WINE","BURGUNDY","GRAPHITE","CHARCOAL","SLATE","ASH","SMOKE","SILVER","CHROME","PLATINUM","PEARL","IVORY","SNOW","FROST","GLACIER","ARCTIC","ICEBERG","STORM","MIDNIGHT","SHADOW","ONYX","ABYSS","COSMIC","GALAXY","AURORA","NEBULA","TWILIGHT","DUSK","DAWN","ELECTRIC","NEON","LAVA","VOLCANIC","IRIDESCENT","ULTRAMARINE","PERIWINKLE","CERISE"}

local function makeCustomTheme(accent)
    local dark = rgb(5,6,10)
    return {
        Panel=accent:Lerp(dark,0.91), Section=accent:Lerp(dark,0.79), Key=accent:Lerp(dark,0.66),
        Accent=accent, SelectedKey=accent:Lerp(dark,0.42), Active=accent:Lerp(dark,0.30),
        Text=rgb(248,248,250), KeyText=rgb(255,255,255), Border=accent:Lerp(dark,0.18),
        MenuButton=accent, MenuButtonText=rgb(15,15,18)
    }
end

for _, name in ipairs(customNames) do
    if customColors[name] then
        themes[name] = makeCustomTheme(customColors[name])
        table.insert(themeNames, name)
    end
end

local theme = themes.MEDAL
local currentThemeName = "MEDAL"
local specialEnabled = false
local specialConnection = nil
local previousTheme = "MEDAL"

--==================================================
-- TECLAS E ESTADO
--==================================================
local keys = {"W","A","S","D","Q","E","R","F","SHIFT","CTRL","SPACE","ALT","1","2","3","4","5","6","7","8","9"}
local keyCodes = {W=0x57,A=0x41,S=0x53,D=0x44,Q=0x51,E=0x45,R=0x52,F=0x46,SHIFT=0x10,CTRL=0x11,SPACE=0x20,ALT=0x12,["1"]=0x31,["2"]=0x32,["3"]=0x33,["4"]=0x34,["5"]=0x35,["6"]=0x36,["7"]=0x37,["8"]=0x38,["9"]=0x39}
local inputAvailable = type(keypress)=="function" and type(keyrelease)=="function"
local selected, positions, keyObjects = {}, {}, {}
local selectionButtons, heldInputs, dragData = {}, {}, {}
local editing, keySize, opacity = false, 48, 0.15
for i,key in ipairs(keys) do positions[key]=UDim2.fromOffset(((i-1)%5)*55,math.floor((i-1)/5)*55) end

local function release(key)
    if not heldInputs[key] then return end
    heldInputs[key]=nil
    if inputAvailable then pcall(keyrelease,keyCodes[key]) end
end
local function releaseAll()
    local copy={}
    for key in pairs(heldInputs) do table.insert(copy,key) end
    for _,key in ipairs(copy) do release(key) end
end

--==================================================
-- LOADING SCREEN
--==================================================
local loading=Instance.new("Frame")
loading.Name="LoadingScreen"; loading.Size=UDim2.fromScale(1,1); loading.BackgroundColor3=rgb(7,7,10); loading.BorderSizePixel=0; loading.Active=true; loading.ZIndex=100; loading.Parent=gui
local bg=Instance.new("UIGradient"); bg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,rgb(34,23,12)),ColorSequenceKeypoint.new(0.5,rgb(8,8,11)),ColorSequenceKeypoint.new(1,rgb(28,9,14))}); bg.Rotation=35; bg.Parent=loading
for i=1,12 do local line=Instance.new("Frame"); line.Size=UDim2.new(0.78,0,0,1); line.Position=UDim2.new(0.11,0,i/13,0); line.BackgroundColor3=rgb(190,145,65); line.BackgroundTransparency=0.91; line.BorderSizePixel=0; line.ZIndex=101; line.Parent=loading end
local glow=Instance.new("Frame"); glow.Size=UDim2.fromOffset(160,160); glow.Position=UDim2.new(0.5,-80,0.16,0); glow.BackgroundColor3=rgb(170,115,40); glow.BackgroundTransparency=0.84; glow.BorderSizePixel=0; glow.ZIndex=102; glow.Parent=loading; corner(glow,100)
local emblem=Instance.new("Frame"); emblem.Size=UDim2.fromOffset(126,126); emblem.Position=UDim2.new(0.5,-63,0.19,0); emblem.BackgroundColor3=rgb(35,25,13); emblem.BorderSizePixel=0; emblem.ZIndex=103; emblem.Parent=loading; corner(emblem,100); stroke(emblem,rgb(239,190,91),3)
local eg=Instance.new("UIGradient"); eg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,rgb(255,230,160)),ColorSequenceKeypoint.new(0.5,rgb(110,72,25)),ColorSequenceKeypoint.new(1,rgb(235,185,75))}); eg.Rotation=45; eg.Parent=emblem
local inner=Instance.new("Frame"); inner.Size=UDim2.fromOffset(104,104); inner.Position=UDim2.fromOffset(11,11); inner.BackgroundColor3=rgb(12,10,9); inner.BorderSizePixel=0; inner.ZIndex=104; inner.Parent=emblem; corner(inner,100); stroke(inner,rgb(255,220,140),1.5)
local letter=Instance.new("TextLabel"); letter.Size=UDim2.fromScale(1,1); letter.BackgroundTransparency=1; letter.Text="M"; letter.TextColor3=rgb(255,220,145); letter.Font=Enum.Font.GothamBlack; letter.TextSize=65; letter.ZIndex=105; letter.Parent=inner
local orbit=Instance.new("Frame"); orbit.Name="Orbit"; orbit.Size=UDim2.fromOffset(148,148); orbit.Position=UDim2.new(0.5,-74,0.19,-11); orbit.BackgroundTransparency=1; orbit.BorderSizePixel=0; orbit.ZIndex=104; orbit.Parent=loading
corner(orbit,100); stroke(orbit,rgb(205,158,75),1)
local orbitDot=Instance.new("Frame"); orbitDot.Size=UDim2.fromOffset(9,9); orbitDot.Position=UDim2.new(0.5,-4.5,0,-4.5); orbitDot.BackgroundColor3=rgb(255,224,145); orbitDot.BorderSizePixel=0; orbitDot.ZIndex=105; orbitDot.Parent=orbit; corner(orbitDot,100)
local orbitCore=Instance.new("Frame"); orbitCore.Size=UDim2.fromOffset(4,4); orbitCore.Position=UDim2.fromOffset(2.5,2.5); orbitCore.BackgroundColor3=rgb(255,255,225); orbitCore.BorderSizePixel=0; orbitCore.ZIndex=106; orbitCore.Parent=orbitDot; corner(orbitCore,100)
local emblemScale=Instance.new("UIScale"); emblemScale.Scale=1; emblemScale.Parent=emblem
local title=Instance.new("TextLabel"); title.Size=UDim2.new(1,0,0,42); title.Position=UDim2.new(0,0,0.49,0); title.BackgroundTransparency=1; title.Text="MEDAL KEYBOARD"; title.TextColor3=rgb(255,224,155); title.Font=Enum.Font.GothamBlack; title.TextSize=24; title.TextTransparency=1; title.ZIndex=106; title.Parent=loading
local subtitle=Instance.new("TextLabel"); subtitle.Size=UDim2.new(1,0,0,22); subtitle.Position=UDim2.new(0,0,0.59,0); subtitle.BackgroundTransparency=1; subtitle.Text="CARREGANDO"; subtitle.TextColor3=rgb(165,150,125); subtitle.Font=Enum.Font.GothamMedium; subtitle.TextSize=10; subtitle.ZIndex=106; subtitle.Parent=loading
local barBG=Instance.new("Frame"); barBG.Size=UDim2.fromOffset(260,7); barBG.Position=UDim2.new(0.5,-130,0.68,0); barBG.BackgroundColor3=rgb(45,36,25); barBG.BorderSizePixel=0; barBG.ZIndex=106; barBG.Parent=loading; corner(barBG,5)
local bar=Instance.new("Frame"); bar.Size=UDim2.fromScale(0,1); bar.BackgroundColor3=rgb(232,183,83); bar.BorderSizePixel=0; bar.ZIndex=107; bar.Parent=barBG; corner(bar,5)
local barGrad=Instance.new("UIGradient"); barGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,rgb(150,95,30)),ColorSequenceKeypoint.new(0.5,rgb(255,225,145)),ColorSequenceKeypoint.new(1,rgb(190,135,50))}); barGrad.Parent=bar
local percentage=Instance.new("TextLabel"); percentage.Size=UDim2.new(1,0,0,22); percentage.Position=UDim2.new(0,0,0.68,13); percentage.BackgroundTransparency=1; percentage.Text="0%"; percentage.TextColor3=rgb(255,220,145); percentage.Font=Enum.Font.GothamBold; percentage.TextSize=12; percentage.ZIndex=106; percentage.Parent=loading
local version=Instance.new("TextLabel"); version.Size=UDim2.new(1,0,0,20); version.Position=UDim2.new(0,0,1,-35); version.BackgroundTransparency=1; version.Text="Developed by Vhs"; version.TextColor3=rgb(115,100,80); version.Font=Enum.Font.Gotham; version.TextSize=9; version.ZIndex=106; version.Parent=loading

task.spawn(function()
    while loading.Parent do
        local t=tween(orbit,3.2,{Rotation=360},Enum.EasingStyle.Linear); t.Completed:Wait()
        if not loading.Parent then break end
        orbit.Rotation=0
    end
end)
task.spawn(function()
    while loading.Parent do
        tween(bg,7,{Rotation=395},Enum.EasingStyle.Sine); task.wait(7)
        if not loading.Parent then break end
        bg.Rotation=35
    end
end)
task.spawn(function()
    while loading.Parent do
        tween(glow,1.25,{BackgroundTransparency=0.70},Enum.EasingStyle.Sine); tween(emblemScale,1.25,{Scale=1.045},Enum.EasingStyle.Sine); task.wait(1.25)
        if not loading.Parent then break end
        tween(glow,1.25,{BackgroundTransparency=0.88},Enum.EasingStyle.Sine); tween(emblemScale,1.25,{Scale=1},Enum.EasingStyle.Sine); task.wait(1.25)
    end
end)
task.spawn(function()
    while loading.Parent do
        tween(title,0.9,{TextTransparency=0},Enum.EasingStyle.Sine); task.wait(1.8)
        if not loading.Parent then break end
        tween(title,0.9,{TextTransparency=0.18},Enum.EasingStyle.Sine); task.wait(0.9)
    end
end)
task.spawn(function()
    while loading.Parent do
        tween(barGrad,1.1,{Offset=Vector2.new(1,0)},Enum.EasingStyle.Sine); task.wait(1.1)
        if not loading.Parent then break end
        barGrad.Offset=Vector2.new(-1,0)
    end
end)

--==================================================
-- PAINEL PRINCIPAL
--==================================================
local main=Instance.new("Frame"); main.Name="MainPanel"; main.Size=UDim2.fromOffset(650,280); main.Position=UDim2.new(0.5,-325,0,12); main.BackgroundColor3=theme.Panel; main.BorderSizePixel=0; main.Visible=false; main.Parent=gui; corner(main,11)
local mainStroke=stroke(main,theme.Border,2)
local scale=Instance.new("UIScale"); scale.Parent=main
local function fitPanel()
    local camera=Workspace.CurrentCamera; if not camera then return end
    local v=camera.ViewportSize
    scale.Scale=math.max(0.35,math.min(1,(v.X-16)/650,(v.Y-16)/280))
    local h=280*scale.Scale; local w=650*scale.Scale
    main.Position=UDim2.new(0.5,-w/2,0,math.clamp(main.Position.Y.Offset,5,math.max(5,v.Y-h-5)))
end
local cameraConnection
local function connectCamera()
    if cameraConnection then cameraConnection:Disconnect() end
    local camera=Workspace.CurrentCamera
    if camera then cameraConnection=track(camera:GetPropertyChangedSignal("ViewportSize"):Connect(fitPanel)) end
    fitPanel()
end
track(Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(connectCamera)); connectCamera()

local header=Instance.new("TextButton"); header.Size=UDim2.new(1,-12,0,34); header.Position=UDim2.fromOffset(6,5); header.BackgroundColor3=theme.Section; header.Text="Medal Keyboard"; header.TextColor3=theme.Accent; header.Font=Enum.Font.GothamBold; header.TextSize=12; header.Parent=main; corner(header,6)
do
    local dragging,startPos,origin,activeInput=false,nil,nil,nil
    track(header.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then dragging=true; activeInput=input; startPos=input.Position; origin=main.Position end
    end))
    track(UIS.InputChanged:Connect(function(input)
        if not dragging then return end
        if input==activeInput or input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then
            local d=input.Position-startPos
            main.Position=UDim2.new(origin.X.Scale,origin.X.Offset+d.X,origin.Y.Scale,origin.Y.Offset+d.Y)
        end
    end))
    track(UIS.InputEnded:Connect(function(input) if input==activeInput then dragging=false; activeInput=nil end end))
end

local function column(x,w,titleText)
    local f=Instance.new("Frame"); f.Position=UDim2.fromOffset(x,44); f.Size=UDim2.fromOffset(w,228); f.BackgroundColor3=theme.Section; f.BorderSizePixel=0; f.Parent=main; corner(f,7)
    local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,0,0,23); t.Position=UDim2.fromOffset(0,2); t.BackgroundTransparency=1; t.Text=titleText; t.TextColor3=theme.Accent; t.Font=Enum.Font.GothamBold; t.TextSize=10; t.Parent=f
    return f
end
local selectCol=column(7,205,"KEY SELECTION")
local controlCol=column(219,205,"CONTROLS")
local themeCol=column(431,212,"THEME CUSTOMIZATION")
local function button(parent,txt,w,h)
    local b=Instance.new("TextButton"); b.Size=UDim2.fromOffset(w,h); b.BackgroundColor3=theme.Key; b.Text=txt; b.TextColor3=theme.KeyText; b.Font=Enum.Font.GothamBold; b.TextSize=10; b.BorderSizePixel=0; b.Parent=parent; corner(b,6); return b
end
local function label(parent,txt)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,0,0,23); l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=theme.Accent; l.Font=Enum.Font.GothamBold; l.TextSize=10; l.Parent=parent; return l
end

--==================================================
-- TECLADO FLUTUANTE E ARRASTE
--==================================================
local board=Instance.new("Frame"); board.Name="KeyboardDisplay"; board.Size=UDim2.fromOffset(600,450); board.Position=UDim2.new(0.5,-300,0.5,-150); board.BackgroundTransparency=1; board.Visible=false; board.Parent=gui
local function createKey(key)
    local b=Instance.new("TextButton"); b.Name="Key_"..key; b.Size=UDim2.fromOffset(keySize,keySize); b.Position=positions[key]; b.BackgroundColor3=theme.Key; b.BackgroundTransparency=opacity; b.Text=key; b.TextColor3=theme.KeyText; b.Font=Enum.Font.GothamBold; b.TextSize=13; b.BorderSizePixel=0; b.Parent=board; corner(b,7); stroke(b,theme.Border,1.5)
    track(b.InputBegan:Connect(function(input)
        if input.UserInputType~=Enum.UserInputType.Touch and input.UserInputType~=Enum.UserInputType.MouseButton1 then return end
        if editing then dragData[key]={input=input,start=input.Position,origin=positions[key]}; return end
        if heldInputs[key] then return end
        heldInputs[key]=input
        if inputAvailable then pcall(keypress,keyCodes[key]) end
    end))
    keyObjects[key]=b
end
local function refresh()
    releaseAll()
    for _,obj in pairs(keyObjects) do obj:Destroy() end
    keyObjects={}
    for _,key in ipairs(keys) do if selected[key] then createKey(key) end end
end
track(UIS.InputChanged:Connect(function(input)
    for key,data in pairs(dragData) do
        if input==data.input or input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then
            if editing and keyObjects[key] then
                local d=input.Position-data.start
                positions[key]=UDim2.new(data.origin.X.Scale,data.origin.X.Offset+d.X,data.origin.Y.Scale,data.origin.Y.Offset+d.Y)
                keyObjects[key].Position=positions[key]
            end
        end
    end
end))
track(UIS.InputEnded:Connect(function(input)
    for key,data in pairs(dragData) do if input==data.input then dragData[key]=nil end end
    local copy={}; for key,activeInput in pairs(heldInputs) do if input==activeInput then table.insert(copy,key) end end
    for _,key in ipairs(copy) do release(key) end
end))

--==================================================
-- SELEÇÃO DE TECLAS
--==================================================
local selector=Instance.new("ScrollingFrame"); selector.Position=UDim2.fromOffset(7,29); selector.Size=UDim2.fromOffset(191,143); selector.BackgroundTransparency=1; selector.BorderSizePixel=0; selector.ScrollBarThickness=3; selector.Parent=selectCol
local grid=Instance.new("UIGridLayout"); grid.CellSize=UDim2.fromOffset(55,29); grid.CellPadding=UDim2.fromOffset(5,5); grid.Parent=selector
track(grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() selector.CanvasSize=UDim2.fromOffset(0,grid.AbsoluteContentSize.Y+5) end))
for _,key in ipairs(keys) do
    local b=button(selector,key,55,29); selectionButtons[key]=b
    track(b.MouseButton1Click:Connect(function()
        selected[key]=not selected[key]
        refresh()
        b.BackgroundColor3=selected[key] and (theme.SelectedKey or theme.Accent) or theme.Key
    end))
end
local all=button(selectCol,"SELECT ALL",91,29); all.Position=UDim2.fromOffset(7,181)
local none=button(selectCol,"SELECT NONE",91,29); none.Position=UDim2.fromOffset(107,181)
track(all.MouseButton1Click:Connect(function() for _,key in ipairs(keys) do selected[key]=true end; refresh(); for key,b in pairs(selectionButtons) do b.BackgroundColor3=theme.SelectedKey or theme.Accent end end))
track(none.MouseButton1Click:Connect(function() selected={}; refresh(); for _,b in pairs(selectionButtons) do b.BackgroundColor3=theme.Key end end))

--==================================================
-- CONTROLES
--==================================================
local edit=button(controlCol,"EDIT MODE: OFF",191,30); edit.Position=UDim2.fromOffset(7,30)
track(edit.MouseButton1Click:Connect(function() editing=not editing; releaseAll(); edit.Text=editing and "EDIT MODE: ON" or "EDIT MODE: OFF"; edit.BackgroundColor3=editing and (theme.Active or theme.Accent) or theme.Key end))
local sizeLabel=label(controlCol,"KEY SIZE: "..keySize); sizeLabel.Position=UDim2.fromOffset(7,64)
local minus=button(controlCol,"SIZE -",91,29); minus.Position=UDim2.fromOffset(7,90)
local plus=button(controlCol,"SIZE +",91,29); plus.Position=UDim2.fromOffset(107,90)
local function changeSize(n) keySize=math.clamp(keySize+n,25,100); sizeLabel.Text="KEY SIZE: "..keySize; for _,obj in pairs(keyObjects) do obj.Size=UDim2.fromOffset(keySize,keySize) end end
track(minus.MouseButton1Click:Connect(function() changeSize(-5) end))
track(plus.MouseButton1Click:Connect(function() changeSize(5) end))
local opacityButton=button(controlCol,"OPACITY: 85%",191,29); opacityButton.Position=UDim2.fromOffset(7,128)
track(opacityButton.MouseButton1Click:Connect(function() opacity=opacity+0.10; if opacity>0.80 then opacity=0 end; opacityButton.Text="OPACITY: "..math.floor((1-opacity)*100).."%"; for _,obj in pairs(keyObjects) do obj.BackgroundTransparency=opacity end end))
local reset=button(controlCol,"RESET POSITIONS",191,29); reset.Position=UDim2.fromOffset(7,166)
track(reset.MouseButton1Click:Connect(function() for i,key in ipairs(keys) do positions[key]=UDim2.fromOffset(((i-1)%5)*55,math.floor((i-1)/5)*55) end; refresh() end))
local special=button(controlCol,"SPECIAL EDITION: OFF",191,27); special.Position=UDim2.fromOffset(7,199)

--==================================================
-- TEMAS
--==================================================
local themeScroll=Instance.new("ScrollingFrame"); themeScroll.Name="ThemeList"; themeScroll.Position=UDim2.fromOffset(7,29); themeScroll.Size=UDim2.fromOffset(198,151); themeScroll.BackgroundTransparency=1; themeScroll.BorderSizePixel=0; themeScroll.ScrollBarThickness=4; themeScroll.ScrollBarImageColor3=theme.Accent; themeScroll.Parent=themeCol
local themeGrid=Instance.new("UIGridLayout"); themeGrid.CellSize=UDim2.fromOffset(91,25); themeGrid.CellPadding=UDim2.fromOffset(6,5); themeGrid.SortOrder=Enum.SortOrder.LayoutOrder; themeGrid.Parent=themeScroll
track(themeGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() themeScroll.CanvasSize=UDim2.fromOffset(0,themeGrid.AbsoluteContentSize.Y+8) end))
local function readableText(color) local brightness=color.R*0.299+color.G*0.587+color.B*0.114; return brightness>0.62 and rgb(25,29,38) or rgb(255,255,255) end
local themeButtons, themeButtonStrokes={},{}
for i,name in ipairs(themeNames) do
    local b=button(themeScroll,name,91,25); b.Name="Theme_"..name; b.LayoutOrder=i
    local sample=themes[name].Accent
    if name=="WHITE" then sample=rgb(225,229,237) elseif name=="BLACK" then sample=rgb(48,48,48) end
    b.BackgroundColor3=sample; b.TextColor3=readableText(sample); themeButtons[name]=b
    local outline=stroke(b,rgb(90,90,90),1); outline.Transparency=1; themeButtonStrokes[name]=outline
end
local hide=button(themeCol,"HIDE MENU",198,27); hide.Position=UDim2.fromOffset(7,190)

-- BLOQUEIO VISUAL DOS TEMAS DURANTE A SPECIAL EDITION
local specialCover=Instance.new("Frame")
specialCover.Name="SpecialEditionCover"
specialCover.Position=UDim2.fromOffset(3,2)
-- Cobre também o título, mas termina antes do HIDE MENU (y=190).
specialCover.Size=UDim2.new(1,-6,0,185)
specialCover.Active=true
specialCover.BackgroundColor3=rgb(7,8,13)
specialCover.BackgroundTransparency=0.06
specialCover.BorderSizePixel=0
specialCover.Visible=false
specialCover.ZIndex=30
specialCover.Parent=themeCol
corner(specialCover,7)
local coverStroke=stroke(specialCover,rgb(110,85,170),1.5)
coverStroke.Transparency=0.12

-- Cadeado desenhado com elementos nativos para funcionar no Roblox mobile
local lockShackle=Instance.new("Frame")
lockShackle.Name="LockShackle"
lockShackle.Size=UDim2.fromOffset(42,43)
lockShackle.Position=UDim2.new(0.5,-21,0.5,-65)
lockShackle.BackgroundTransparency=1
lockShackle.BorderSizePixel=0
lockShackle.ZIndex=31
lockShackle.Parent=specialCover
corner(lockShackle,20)
local shackleStroke=stroke(lockShackle,rgb(190,165,255),5)
shackleStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border

local lockBody=Instance.new("Frame")
lockBody.Name="LockBody"
lockBody.Size=UDim2.fromOffset(62,49)
lockBody.Position=UDim2.new(0.5,-31,0.5,-39)
lockBody.BackgroundColor3=rgb(115,82,190)
lockBody.BorderSizePixel=0
lockBody.ZIndex=32
lockBody.Parent=specialCover
corner(lockBody,8)
stroke(lockBody,rgb(205,185,255),2)
local lockHole=Instance.new("Frame")
lockHole.Size=UDim2.fromOffset(10,10)
lockHole.Position=UDim2.new(0.5,-5,0.5,-7)
lockHole.BackgroundColor3=rgb(20,15,35)
lockHole.BorderSizePixel=0
lockHole.ZIndex=33
lockHole.Parent=lockBody
corner(lockHole,5)
local lockStem=Instance.new("Frame")
lockStem.Size=UDim2.fromOffset(4,9)
lockStem.Position=UDim2.new(0.5,-2,0.5,1)
lockStem.BackgroundColor3=rgb(20,15,35)
lockStem.BorderSizePixel=0
lockStem.ZIndex=33
lockStem.Parent=lockBody

local coverTitle=Instance.new("TextLabel")
coverTitle.Name="CoverTitle"
coverTitle.Size=UDim2.new(1,-12,0,38)
coverTitle.Position=UDim2.new(0,6,0.5,20)
coverTitle.BackgroundTransparency=1
coverTitle.Text="SPECIAL EDITION IN EXECUTION"
coverTitle.TextColor3=rgb(225,210,255)
coverTitle.Font=Enum.Font.GothamBlack
coverTitle.TextSize=11
coverTitle.TextWrapped=true
coverTitle.ZIndex=33
coverTitle.Parent=specialCover
local coverSub=Instance.new("TextLabel")
coverSub.Size=UDim2.new(1,-12,0,25)
coverSub.Position=UDim2.new(0,6,0.5,51)
coverSub.BackgroundTransparency=1
coverSub.Text="THEMES TEMPORARILY LOCKED"
coverSub.TextColor3=rgb(145,130,175)
coverSub.Font=Enum.Font.GothamMedium
coverSub.TextSize=8
coverSub.ZIndex=33
coverSub.Parent=specialCover
local reopen=Instance.new("TextButton"); reopen.Name="MedalButton"; reopen.Size=UDim2.fromOffset(45,45); reopen.Position=UDim2.new(0,10,0.5,-22); reopen.BackgroundColor3=theme.MenuButton; reopen.Text="M"; reopen.TextColor3=theme.MenuButtonText; reopen.Font=Enum.Font.GothamBlack; reopen.TextSize=17; reopen.BorderSizePixel=0; reopen.Visible=false; reopen.Parent=gui; corner(reopen,22)
local reopenStroke=stroke(reopen,theme.Border,1.5)

local function applyTheme(name)
    if not themes[name] then return end
    theme=themes[name]
    currentThemeName=name
    main.BackgroundColor3=theme.Panel; mainStroke.Color=theme.Border
    header.BackgroundColor3=theme.Section; header.TextColor3=theme.Accent
    selectCol.BackgroundColor3=theme.Section; controlCol.BackgroundColor3=theme.Section; themeCol.BackgroundColor3=theme.Section
    for _,col in ipairs({selectCol,controlCol,themeCol}) do
        for _,obj in ipairs(col:GetChildren()) do if obj:IsA("TextLabel") then obj.TextColor3=theme.Accent end end
    end
    for key,b in pairs(selectionButtons) do b.BackgroundColor3=selected[key] and (theme.SelectedKey or theme.Accent) or theme.Key; b.TextColor3=theme.KeyText end
    for _,b in ipairs({all,none,edit,minus,plus,opacityButton,reset,special,hide}) do b.BackgroundColor3=theme.Key; b.TextColor3=theme.KeyText end
    edit.BackgroundColor3=editing and (theme.Active or theme.Accent) or theme.Key
    sizeLabel.TextColor3=theme.Accent
    for _,obj in pairs(keyObjects) do
        obj.BackgroundColor3=theme.Key; obj.TextColor3=theme.KeyText
        for _,child in ipairs(obj:GetChildren()) do if child:IsA("UIStroke") then child.Color=theme.Border end end
    end
    themeScroll.ScrollBarImageColor3=theme.Accent
    for themeName,b in pairs(themeButtons) do
        local sample=themes[themeName].Accent
        if themeName=="WHITE" then sample=rgb(225,229,237) elseif themeName=="BLACK" then sample=rgb(48,48,48) end
        b.BackgroundColor3=sample; b.TextColor3=readableText(sample)
        local outline=themeButtonStrokes[themeName]
        if themeName==name then outline.Color=theme.Border; outline.Thickness=2; outline.Transparency=0 else outline.Transparency=1 end
    end
    reopen.BackgroundColor3=theme.MenuButton or theme.Accent; reopen.TextColor3=theme.MenuButtonText or theme.KeyText; reopenStroke.Color=theme.Border
end

--==================================================
-- SPECIAL EDITION: CICLO PELAS CORES REAIS DOS 100 TEMAS
--==================================================
local function stopSpecial()
    if specialConnection then
        specialConnection:Disconnect()
        specialConnection=nil
    end
    specialEnabled=false
    special.Text="SPECIAL EDITION: OFF"
    specialCover.Visible=false
    applyTheme(previousTheme)
end

local function startSpecial()
    if specialEnabled then return end

    previousTheme=currentThemeName
    specialEnabled=true
    special.Text="SPECIAL EDITION: ON"
    specialCover.Visible=true

    -- A paleta é montada com Accent de cada tema existente.
    -- Nenhuma cor HSV é criada neste modo.
    local rgbPalette={}
    for _,name in ipairs(themeNames) do
        local data=themes[name]
        if data and data.Accent then
            table.insert(rgbPalette,data.Accent)
        end
    end

    if #rgbPalette==0 then
        specialEnabled=false
        special.Text="SPECIAL EDITION: OFF"
        specialCover.Visible=false
        return
    end

    local paletteObjects={}
    for _,obj in ipairs(gui:GetDescendants()) do
        local isKey=obj:IsA("TextButton") and obj.Name:sub(1,4)=="Key_"
        local isKeyStroke=obj:IsA("UIStroke") and obj.Parent
            and obj.Parent:IsA("TextButton")
            and obj.Parent.Name:sub(1,4)=="Key_"

        if not isKey and not isKeyStroke then
            if obj:IsA("UIStroke") then
                table.insert(paletteObjects,{object=obj,kind="stroke"})
            elseif obj:IsA("TextButton") then
                table.insert(paletteObjects,{object=obj,kind="button"})
            elseif obj:IsA("TextLabel") then
                table.insert(paletteObjects,{object=obj,kind="label"})
            elseif obj:IsA("Frame") and obj.BackgroundTransparency<1 then
                table.insert(paletteObjects,{object=obj,kind="panel"})
            end
        end
    end

    local elapsed=0
    local speed=1.35
    local total=#rgbPalette

    local function paletteColor(position)
        local base=math.floor(position)
        local index=(base%total)+1
        local nextIndex=(index%total)+1
        local alpha=position-base
        return rgbPalette[index]:Lerp(rgbPalette[nextIndex],alpha)
    end

    specialConnection=RunService.RenderStepped:Connect(function(dt)
        elapsed=elapsed+dt*speed
        local step=elapsed%total

        for index,entry in ipairs(paletteObjects) do
            local obj=entry.object
            if obj and obj.Parent then
                local color=paletteColor(step+(index-1)*0.12)

                if entry.kind=="stroke" then
                    obj.Color=color
                    obj.Thickness=1.6
                    obj.Transparency=0.05
                elseif entry.kind=="button" then
                    obj.BackgroundColor3=color:Lerp(Color3.new(0,0,0),0.78)
                    obj.TextColor3=color
                elseif entry.kind=="label" then
                    obj.TextColor3=color
                elseif entry.kind=="panel" then
                    obj.BackgroundColor3=color:Lerp(Color3.new(0,0,0),0.90)
                end
            end
        end

        -- Cada tecla recebe uma cor diferente, com espaçamento menor para uma onda RGB mais suave.
        for index,key in ipairs(keys) do
            local obj=keyObjects[key]
            if obj and obj.Parent then
                local color=paletteColor(step+(index-1)*0.22)
                obj.BackgroundColor3=color:Lerp(Color3.new(0,0,0),0.72)
                obj.TextColor3=Color3.new(1,1,1)

                for _,child in ipairs(obj:GetChildren()) do
                    if child:IsA("UIStroke") then
                        child.Color=color
                        child.Thickness=2
                        child.Transparency=0
                    end
                end
            end
        end

        themeScroll.ScrollBarImageColor3=paletteColor(step)
    end)
end

track(special.MouseButton1Click:Connect(function()
    if specialEnabled then
        stopSpecial()
    else
        startSpecial()
    end
end))

for name,b in pairs(themeButtons) do
    track(b.MouseButton1Click:Connect(function()
        -- Proteção extra: mesmo que algum toque atravesse a cobertura,
        -- nenhum tema normal pode ser aplicado enquanto o modo especial estiver ativo.
        if specialEnabled then return end
        applyTheme(name)
    end))
end

track(hide.MouseButton1Click:Connect(function()
    main.Visible=false
    reopen.Visible=true
end))
track(reopen.MouseButton1Click:Connect(function()
    main.Visible=true
    reopen.Visible=false
end))

--==================================================
-- INICIALIZAÇÃO E CARREGAMENTO
--==================================================
refresh()
applyTheme("MEDAL")

local duration=3.2
local loadTween=TweenService:Create(
    bar,
    TweenInfo.new(duration,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
    {Size=UDim2.fromScale(1,1)}
)
loadTween:Play()

local startTime=os.clock()
while os.clock()-startTime<duration do
    local progress=math.clamp((os.clock()-startTime)/duration,0,1)
    percentage.Text=math.floor(progress*100).."%"
    task.wait(0.04)
end

percentage.Text="100%"
subtitle.Text="PRONTO"
task.wait(0.45)

local fadeInfo=TweenInfo.new(0.8,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for _,obj in ipairs(loading:GetDescendants()) do
    if obj:IsA("TextLabel") then
        TweenService:Create(obj,fadeInfo,{TextTransparency=1}):Play()
    elseif obj:IsA("Frame") then
        TweenService:Create(obj,fadeInfo,{BackgroundTransparency=1}):Play()
    elseif obj:IsA("UIStroke") then
        TweenService:Create(obj,fadeInfo,{Transparency=1}):Play()
    end
end

TweenService:Create(loading,fadeInfo,{BackgroundTransparency=1}):Play()
task.wait(0.85)

if loading.Parent then loading:Destroy() end
main.Visible=true
board.Visible=true

gui.Destroying:Connect(function()
    releaseAll()
    if cameraConnection then cameraConnection:Disconnect() end
    if specialConnection then specialConnection:Disconnect() end
    for _,connection in ipairs(connections) do
        pcall(function() connection:Disconnect() end)
    end
end)

print("MEDAL KEYBOARD V18.3 LOADED | "..#themeNames.." THEMES | INPUT API: "..tostring(inputAvailable))
