--==================================================
-- MEDAL KEYBOARD V30.0
-- DEVELOPED BY VHS | DELTA EXECUTOR | MOBILE
-- 17 ORIGINAL THEMES + 83 CUSTOM THEMES = 100
-- SPECIAL EDITION: PALETA DOS 100 TEMAS
-- BOTAO M: ORBITA COM BOLINHA GIRANDO AO REDOR
-- TECLADO VIRTUAL ARRASTAVEL E REDIMENSIONAVEL: ABC, Fn, SYM1, SYM2
-- BOTAO M ARRASTAVEL: MOBILE + PC
--==================================================

local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

pcall(function()
    for _, name in ipairs({
        "MedalKeyboardV12","MedalKeyboardV13","MedalKeyboardV14",
        "MedalKeyboardV15","MedalKeyboardV16","MedalKeyboardV16_1",
        "MedalKeyboardV17","MedalKeyboardV18","MedalKeyboardV18_3",
        "MedalKeyboardV19", "MedalKeyboardV19_1", "MedalKeyboardV19_2", "MedalKeyboardV19_3",
        "MedalKeyboardV19_4","MedalKeyboardV19_5","MedalKeyboardV19_6","MedalKeyboardV19_7","MedalKeyboardV19_8","MedalKeyboardV19_9","MedalKeyboardV20","MedalKeyboardV21","MedalKeyboardV22","MedalKeyboardV23","MedalKeyboardV24","MedalKeyboardV25","MedalKeyboardV26","MedalKeyboardV27","MedalKeyboardV28","MedalKeyboardV29","MedalKeyboardV30"
    }) do
        local old = CoreGui:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "MedalKeyboardV30"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
gui.Parent = CoreGui

local connections = {}
local function track(c)
    table.insert(connections, c)
    return c
end

local function rgb(r,g,b) return Color3.fromRGB(r,g,b) end
local function corner(o,r)
    local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r); c.Parent=o; return c
end
local function stroke(o,color,thickness)
    local s=Instance.new("UIStroke"); s.Color=color; s.Thickness=thickness or 1
    if o:IsA("TextButton") or o:IsA("TextLabel") then s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border end
    s.Parent=o; return s
end
local function tween(o,d,p,style)
    local t=TweenService:Create(o,TweenInfo.new(d,style or Enum.EasingStyle.Quad,Enum.EasingDirection.Out),p)
    t:Play(); return t
end

--==================================================
-- TEMAS: 17 ORIGINAIS
--==================================================
local themes = {
RED={Panel=rgb(24,10,14),Section=rgb(39,17,23),Key=rgb(65,23,32),Accent=rgb(235,45,70),Text=rgb(255,245,245),KeyText=rgb(255,255,255),Border=rgb(190,35,55)},
BLUE={Panel=rgb(10,17,30),Section=rgb(19,31,52),Key=rgb(29,48,78),Accent=rgb(55,135,255),Text=rgb(240,247,255),KeyText=rgb(255,255,255),Border=rgb(40,105,210)},
PURPLE={Panel=rgb(20,11,31),Section=rgb(37,21,55),Key=rgb(59,32,83),Accent=rgb(177,100,255),Text=rgb(250,242,255),KeyText=rgb(255,255,255),Border=rgb(125,65,190)},
GREEN={Panel=rgb(10,25,18),Section=rgb(19,43,30),Key=rgb(29,64,44),Accent=rgb(65,210,130),Text=rgb(240,255,245),KeyText=rgb(255,255,255),Border=rgb(40,145,85)},
WHITE={Panel=rgb(222,224,227),Section=rgb(238,239,241),Key=rgb(249,249,250),Accent=rgb(112,115,121),SelectedKey=rgb(198,201,206),Active=rgb(184,187,193),Text=rgb(24,25,27),KeyText=rgb(32,33,36),Border=rgb(170,173,179),MenuButton=rgb(236,237,239),MenuButtonText=rgb(55,57,61)},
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
local themeNames={"RED","BLUE","PURPLE","GREEN","WHITE","ORANGE","BLACK","CYAN","PINK","GOLD","ICE","LIME","MEDAL","STEEL","BLOOD","OBSIDIAN","SUNSET"}

--==================================================
-- 83 TEMAS PERSONALIZADOS
--==================================================
local customColors={
COCOA=rgb(112,72,43),CRIMSON=rgb(220,20,60),SCARLET=rgb(255,36,0),CHERRY=rgb(190,35,75),RUBY=rgb(155,17,30),
ROSE=rgb(232,80,120),CORAL=rgb(255,110,95),SALMON=rgb(250,128,114),PEACH=rgb(255,190,150),APRICOT=rgb(251,150,90),
TANGERINE=rgb(245,110,20),PAPAYA=rgb(255,145,65),AMBER=rgb(255,190,35),HONEY=rgb(220,160,45),GOLDENROD=rgb(218,165,32),
MUSTARD=rgb(190,150,25),LEMON=rgb(245,235,55),CANARY=rgb(255,245,80),CHARTREUSE=rgb(150,220,30),JADE=rgb(0,168,107),
EMERALD=rgb(0,190,110),MINT=rgb(110,230,180),SAGE=rgb(145,175,130),OLIVE=rgb(115,125,35),MOSS=rgb(80,115,55),
FOREST=rgb(20,95,55),PINE=rgb(25,105,75),TEAL=rgb(0,135,135),TURQUOISE=rgb(45,210,190),AQUAMARINE=rgb(100,220,200),
AZURE=rgb(0,145,255),SKY=rgb(90,190,255),CERULEAN=rgb(0,125,190),COBALT=rgb(25,70,190),SAPPHIRE=rgb(35,90,210),
NAVY=rgb(15,30,85),INDIGO=rgb(75,45,150),VIOLET=rgb(135,65,220),LAVENDER=rgb(185,155,235),LILAC=rgb(195,145,220),
ORCHID=rgb(205,90,210),AMETHYST=rgb(150,75,190),MAGENTA=rgb(220,0,170),FUCHSIA=rgb(245,40,180),PLUM=rgb(110,45,100),
BERRY=rgb(155,35,90),WINE=rgb(105,20,45),BURGUNDY=rgb(115,25,45),GRAPHITE=rgb(65,70,80),CHARCOAL=rgb(45,48,55),
SLATE=rgb(90,105,120),ASH=rgb(125,130,135),SMOKE=rgb(100,105,110),SILVER=rgb(175,185,195),CHROME=rgb(205,215,225),
PLATINUM=rgb(195,195,185),PEARL=rgb(235,225,210),IVORY=rgb(245,238,215),SNOW=rgb(245,250,255),FROST=rgb(190,225,245),
GLACIER=rgb(135,200,225),ARCTIC=rgb(170,225,245),ICEBERG=rgb(155,210,235),STORM=rgb(75,90,115),MIDNIGHT=rgb(15,20,45),
SHADOW=rgb(40,35,55),ONYX=rgb(20,20,25),ABYSS=rgb(8,18,35),COSMIC=rgb(65,35,120),GALAXY=rgb(95,35,150),
AURORA=rgb(65,220,170),NEBULA=rgb(125,55,185),TWILIGHT=rgb(70,65,135),DUSK=rgb(105,65,90),DAWN=rgb(255,170,145),
ELECTRIC=rgb(40,110,255),NEON=rgb(80,255,70),LAVA=rgb(235,65,20),VOLCANIC=rgb(125,35,25),IRIDESCENT=rgb(170,110,210),
ULTRAMARINE=rgb(45,55,190),PERIWINKLE=rgb(135,145,235),CERISE=rgb(220,55,120)
}
local customNames={"COCOA","CRIMSON","SCARLET","CHERRY","RUBY","ROSE","CORAL","SALMON","PEACH","APRICOT","TANGERINE","PAPAYA","AMBER","HONEY","GOLDENROD","MUSTARD","LEMON","CANARY","CHARTREUSE","JADE","EMERALD","MINT","SAGE","OLIVE","MOSS","FOREST","PINE","TEAL","TURQUOISE","AQUAMARINE","AZURE","SKY","CERULEAN","COBALT","SAPPHIRE","NAVY","INDIGO","VIOLET","LAVENDER","LILAC","ORCHID","AMETHYST","MAGENTA","FUCHSIA","PLUM","BERRY","WINE","BURGUNDY","GRAPHITE","CHARCOAL","SLATE","ASH","SMOKE","SILVER","CHROME","PLATINUM","PEARL","IVORY","SNOW","FROST","GLACIER","ARCTIC","ICEBERG","STORM","MIDNIGHT","SHADOW","ONYX","ABYSS","COSMIC","GALAXY","AURORA","NEBULA","TWILIGHT","DUSK","DAWN","ELECTRIC","NEON","LAVA","VOLCANIC","IRIDESCENT","ULTRAMARINE","PERIWINKLE","CERISE"}
local function makeCustomTheme(accent)
    local dark=rgb(5,6,10)
    return {Panel=accent:Lerp(dark,.91),Section=accent:Lerp(dark,.79),Key=accent:Lerp(dark,.66),
        Accent=accent,SelectedKey=accent:Lerp(dark,.42),Active=accent:Lerp(dark,.30),
        Text=rgb(248,248,250),KeyText=rgb(255,255,255),Border=accent:Lerp(dark,.18),
        MenuButton=accent,MenuButtonText=rgb(15,15,18)}
end
for _,n in ipairs(customNames) do
    themes[n]=makeCustomTheme(customColors[n]); table.insert(themeNames,n)
end

local theme=themes.MEDAL
local currentThemeName="MEDAL"
local previousTheme="MEDAL"
local specialEnabled=false
local specialMode="RGB"
local specialConnection=nil

--==================================================
-- TECLAS E ESTADO
--==================================================
local keys={
    "ESC","F1","F2","F3","F4","F5","F6","F7","F8","F9","F10","F11","F12","PRTSC","SCRLK","PAUSE",
    "`","1","2","3","4","5","6","7","8","9","0","-","=","BACKSPACE",
    "TAB","Q","W","E","R","T","Y","U","I","O","P","[","]","\\","CAPS",
    "A","S","D","F","G","H","J","K","L",";","'","ENTER",
    "LSHIFT","Z","X","C","V","B","N","M",",",".","/","RSHIFT",
    "LCTRL","LWIN","LALT","SPACE","RALT","RWIN","MENU","RCTRL",
    "INS","HOME","PGUP","DEL","END","PGDN","UP","LEFT","DOWN","RIGHT",
    "NUMLOCK","NUM/","NUM*","NUM-","NUM7","NUM8","NUM9","NUM+","NUM4","NUM5","NUM6","NUM1","NUM2","NUM3","NUMENTER","NUM0","NUM.",
}
local keyCodes={
    ESC=0x1B, F1=0x70,F2=0x71,F3=0x72,F4=0x73,F5=0x74,F6=0x75,F7=0x76,F8=0x77,F9=0x78,F10=0x79,F11=0x7A,F12=0x7B,
    PRTSC=0x2C,SCRLK=0x91,PAUSE=0x13,
    ["`"]=0xC0,["1"]=0x31,["2"]=0x32,["3"]=0x33,["4"]=0x34,["5"]=0x35,["6"]=0x36,["7"]=0x37,["8"]=0x38,["9"]=0x39,["0"]=0x30,["-"]=0xBD,["="]=0xBB,BACKSPACE=0x08,
    TAB=0x09,Q=0x51,W=0x57,E=0x45,R=0x52,T=0x54,Y=0x59,U=0x55,I=0x49,O=0x4F,P=0x50,["["]=0xDB,["]"]=0xDD,["\\"]=0xDC,CAPS=0x14,
    A=0x41,S=0x53,D=0x44,F=0x46,G=0x47,H=0x48,J=0x4A,K=0x4B,L=0x4C,[";"]=0xBA,["'"]=0xDE,ENTER=0x0D,
    LSHIFT=0xA0,Z=0x5A,X=0x58,C=0x43,V=0x56,B=0x42,N=0x4E,M=0x4D,[","]=0xBC,["."]=0xBE,["/"]=0xBF,RSHIFT=0xA1,
    LCTRL=0xA2,LWIN=0x5B,LALT=0xA4,SPACE=0x20,RALT=0xA5,RWIN=0x5C,MENU=0x5D,RCTRL=0xA3,
    INS=0x2D,HOME=0x24,PGUP=0x21,DEL=0x2E,END=0x23,PGDN=0x22,UP=0x26,LEFT=0x25,DOWN=0x28,RIGHT=0x27,
    NUMLOCK=0x90,["NUM/"]=0x6F,["NUM*"]=0x6A,["NUM-"]=0x6D,NUM7=0x67,NUM8=0x68,NUM9=0x69,["NUM+"]=0x6B,NUM4=0x64,NUM5=0x65,NUM6=0x66,NUM1=0x61,NUM2=0x62,NUM3=0x63,NUMENTER=0x0D,NUM0=0x60,["NUM."]=0x6E
}
local inputAvailable=type(keypress)=="function" and type(keyrelease)=="function"
local selected,positions,keyObjects={},{},{}
local selectionButtons,heldInputs,dragData={},{},{}
local showMobileKeyboard=nil
local editing=false
local keySize=40
local opacity=.15
for i,k in ipairs(keys) do positions[k]=UDim2.fromOffset(((i-1)%12)*45,math.floor((i-1)/12)*45) end
local function release(k)
    if not heldInputs[k] then return end
    heldInputs[k]=nil
    if inputAvailable then pcall(keyrelease,keyCodes[k]) end
end
local function releaseAll()
    local copy={}; for k in pairs(heldInputs) do table.insert(copy,k) end
    for _,k in ipairs(copy) do release(k) end
end

--==================================================
-- LOADING SCREEN
--==================================================
local loading=Instance.new("Frame")
loading.Name="LoadingScreen"; loading.Size=UDim2.fromScale(1,1)
loading.BackgroundColor3=rgb(7,7,10); loading.BorderSizePixel=0
loading.Active=true; loading.ZIndex=100; loading.Parent=gui
local bg=Instance.new("UIGradient"); bg.Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0,rgb(34,23,12)),ColorSequenceKeypoint.new(.5,rgb(8,8,11)),
    ColorSequenceKeypoint.new(1,rgb(28,9,14))}); bg.Rotation=35; bg.Parent=loading
for i=1,12 do
    local line=Instance.new("Frame"); line.Size=UDim2.new(.78,0,0,1)
    line.Position=UDim2.new(.11,0,i/13,0); line.BackgroundColor3=rgb(190,145,65)
    line.BackgroundTransparency=.91; line.BorderSizePixel=0; line.ZIndex=101; line.Parent=loading
end
local glow=Instance.new("Frame"); glow.Size=UDim2.fromOffset(160,160)
glow.Position=UDim2.new(.5,-80,.16,0); glow.BackgroundColor3=rgb(170,115,40)
glow.BackgroundTransparency=.84; glow.BorderSizePixel=0; glow.ZIndex=102; glow.Parent=loading; corner(glow,100)
local emblem=Instance.new("Frame"); emblem.Size=UDim2.fromOffset(126,126)
emblem.Position=UDim2.new(.5,-63,.19,0); emblem.BackgroundColor3=rgb(35,25,13)
emblem.BorderSizePixel=0; emblem.ZIndex=103; emblem.Parent=loading; corner(emblem,100); stroke(emblem,rgb(239,190,91),3)
local eg=Instance.new("UIGradient"); eg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,rgb(255,230,160)),ColorSequenceKeypoint.new(.5,rgb(110,72,25)),ColorSequenceKeypoint.new(1,rgb(235,185,75))}); eg.Rotation=45; eg.Parent=emblem
local inner=Instance.new("Frame"); inner.Size=UDim2.fromOffset(104,104); inner.Position=UDim2.fromOffset(11,11)
inner.BackgroundColor3=rgb(12,10,9); inner.BorderSizePixel=0; inner.ZIndex=104; inner.Parent=emblem; corner(inner,100); stroke(inner,rgb(255,220,140),1.5)
local letter=Instance.new("TextLabel"); letter.Size=UDim2.fromScale(1,1); letter.BackgroundTransparency=1
letter.Text="M"; letter.TextColor3=rgb(255,220,145); letter.Font=Enum.Font.GothamBlack
letter.TextSize=65; letter.ZIndex=105; letter.Parent=inner
local orbit=Instance.new("Frame"); orbit.Size=UDim2.fromOffset(148,148); orbit.Position=UDim2.new(.5,-74,.19,-11)
orbit.BackgroundTransparency=1; orbit.BorderSizePixel=0; orbit.ZIndex=104; orbit.Parent=loading; corner(orbit,100); stroke(orbit,rgb(205,158,75),1)
local dot=Instance.new("Frame"); dot.Size=UDim2.fromOffset(9,9); dot.Position=UDim2.new(.5,-4.5,0,-4.5)
dot.BackgroundColor3=rgb(255,224,145); dot.BorderSizePixel=0; dot.ZIndex=105; dot.Parent=orbit; corner(dot,100)
local title=Instance.new("TextLabel"); title.Size=UDim2.new(1,0,0,42); title.Position=UDim2.new(0,0,.49,0)
title.BackgroundTransparency=1; title.Text="MEDAL KEYBOARD"; title.TextColor3=rgb(255,224,155)
title.Font=Enum.Font.GothamBlack; title.TextSize=24; title.TextTransparency=1; title.ZIndex=106; title.Parent=loading
local subtitle=Instance.new("TextLabel"); subtitle.Size=UDim2.new(1,0,0,22); subtitle.Position=UDim2.new(0,0,.59,0)
subtitle.BackgroundTransparency=1; subtitle.Text="CARREGANDO"; subtitle.TextColor3=rgb(165,150,125)
subtitle.Font=Enum.Font.GothamMedium; subtitle.TextSize=10; subtitle.ZIndex=106; subtitle.Parent=loading
local barBG=Instance.new("Frame"); barBG.Size=UDim2.fromOffset(260,7); barBG.Position=UDim2.new(.5,-130,.68,0)
barBG.BackgroundColor3=rgb(45,36,25); barBG.BorderSizePixel=0; barBG.ZIndex=106; barBG.Parent=loading; corner(barBG,5)
local bar=Instance.new("Frame"); bar.Size=UDim2.fromScale(0,1); bar.BackgroundColor3=rgb(232,183,83)
bar.BorderSizePixel=0; bar.ZIndex=107; bar.Parent=barBG; corner(bar,5)
local percent=Instance.new("TextLabel"); percent.Size=UDim2.new(1,0,0,22); percent.Position=UDim2.new(0,0,.68,13)
percent.BackgroundTransparency=1; percent.Text="0%"; percent.TextColor3=rgb(255,220,145)
percent.Font=Enum.Font.GothamBold; percent.TextSize=12; percent.ZIndex=106; percent.Parent=loading
local credit=Instance.new("TextLabel"); credit.Size=UDim2.new(1,0,0,20); credit.Position=UDim2.new(0,0,1,-35)
credit.BackgroundTransparency=1; credit.Text="Developed by VHS"; credit.TextColor3=rgb(115,100,80)
credit.Font=Enum.Font.Gotham; credit.TextSize=9; credit.ZIndex=106; credit.Parent=loading
task.spawn(function()
    while loading.Parent do tween(orbit,3.2,{Rotation=360},Enum.EasingStyle.Linear).Completed:Wait(); if loading.Parent then orbit.Rotation=0 end end
end)
task.spawn(function()
    while loading.Parent do tween(bg,7,{Rotation=395},Enum.EasingStyle.Sine); task.wait(7); if loading.Parent then bg.Rotation=35 end end
end)
task.spawn(function()
    while loading.Parent do
        local spin=tween(glow,8,{Rotation=360},Enum.EasingStyle.Linear)
        spin.Completed:Wait()
        if not loading.Parent then break end
        glow.Rotation=0
    end
end)
task.spawn(function()
    while loading.Parent do
        tween(emblem,1.8,{Rotation=5},Enum.EasingStyle.Sine).Completed:Wait()
        if not loading.Parent then break end
        tween(emblem,1.8,{Rotation=-5},Enum.EasingStyle.Sine).Completed:Wait()
        if not loading.Parent then break end
    end
end)
task.spawn(function()
    while loading.Parent do tween(title,.9,{TextTransparency=0},Enum.EasingStyle.Sine); task.wait(1.8); if not loading.Parent then break end; tween(title,.9,{TextTransparency=.18},Enum.EasingStyle.Sine); task.wait(.9) end
end)

--==================================================
-- PAINEL PRINCIPAL
--==================================================
local main=Instance.new("Frame"); main.Name="MainPanel"; main.Size=UDim2.fromOffset(650,280)
main.Position=UDim2.new(.5,-325,0,12); main.BackgroundColor3=theme.Panel
main.BorderSizePixel=0; main.Visible=false; main.Parent=gui; corner(main,11)
local mainStroke=stroke(main,theme.Border,2)
local scale=Instance.new("UIScale"); scale.Parent=main
local function fitPanel()
    local cam=Workspace.CurrentCamera; if not cam then return end
    local v=cam.ViewportSize
    scale.Scale=math.max(.35,math.min(1,(v.X-16)/650,(v.Y-16)/280))
    local h=280*scale.Scale; local w=650*scale.Scale
    main.Position=UDim2.new(.5,-w/2,0,math.clamp(main.Position.Y.Offset,5,math.max(5,v.Y-h-5)))
end
local cameraConnection
local function connectCamera()
    if cameraConnection then cameraConnection:Disconnect() end
    local cam=Workspace.CurrentCamera
    if cam then cameraConnection=track(cam:GetPropertyChangedSignal("ViewportSize"):Connect(fitPanel)) end
    fitPanel()
end
track(Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(connectCamera)); connectCamera()

local header=Instance.new("TextButton"); header.Size=UDim2.new(1,-12,0,34)
header.Position=UDim2.fromOffset(6,5); header.BackgroundColor3=theme.Section
header.Text="Medal Keyboard"; header.TextColor3=theme.Accent
header.Font=Enum.Font.GothamBold; header.TextSize=12; header.Parent=main; corner(header,6)
do
    local dragging,active,start,origin=false,nil,nil,nil
    track(header.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
            dragging=true; active=input; start=input.Position; origin=main.Position
        end
    end))
    track(UIS.InputChanged:Connect(function(input)
        if dragging and (input==active or (active.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then
            local d=input.Position-start
            main.Position=UDim2.new(origin.X.Scale,origin.X.Offset+d.X,origin.Y.Scale,origin.Y.Offset+d.Y)
        end
    end))
    track(UIS.InputEnded:Connect(function(input) if input==active then dragging=false; active=nil end end))
end

local function column(x,w,caption)
    local f=Instance.new("Frame"); f.Position=UDim2.fromOffset(x,44); f.Size=UDim2.fromOffset(w,228)
    f.BackgroundColor3=theme.Section; f.BorderSizePixel=0; f.Parent=main; corner(f,7)
    local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,0,0,23); t.Position=UDim2.fromOffset(0,2)
    t.BackgroundTransparency=1; t.Text=caption; t.TextColor3=theme.Accent
    t.Font=Enum.Font.GothamBold; t.TextSize=10; t.Parent=f
    return f
end
local selectCol=column(7,205,"KEY SELECTION")
local controlCol=column(219,205,"CONTROLS")
local themeCol=column(431,212,"THEME CUSTOMIZATION")
local function button(parent,txt,w,h)
    local b=Instance.new("TextButton"); b.Size=UDim2.fromOffset(w,h); b.BackgroundColor3=theme.Key
    b.Text=txt; b.TextColor3=theme.KeyText; b.Font=Enum.Font.GothamBold; b.TextSize=10
    b.BorderSizePixel=0; b.Parent=parent; corner(b,6); return b
end
-- brilho rápido em qualquer tecla tocada ou clicada
local medalOff={}
local customRemove,customLock=nil,false
local function pressFx(b)
    b.InputBegan:Connect(function(i)
        if medalOff.fx then return end
        if i.UserInputType~=Enum.UserInputType.Touch and i.UserInputType~=Enum.UserInputType.MouseButton1 then return end
        local f=Instance.new("Frame"); f.Name="KbTool"; f.Size=UDim2.fromScale(1,1)
        f.BackgroundColor3=Color3.new(1,1,1); f.BackgroundTransparency=.45
        f.BorderSizePixel=0; f.ZIndex=b.ZIndex+2; f.Parent=b; corner(f,7)
        local fade=TweenService:Create(f,TweenInfo.new(.3),{BackgroundTransparency=1})
        fade.Completed:Connect(function() f:Destroy() end); fade:Play()
    end)
end
local function label(parent,txt)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,0,0,23); l.BackgroundTransparency=1
    l.Text=txt; l.TextColor3=theme.Accent; l.Font=Enum.Font.GothamBold; l.TextSize=10; l.Parent=parent; return l
end

--==================================================
-- TECLADO FLUTUANTE (TECLAS ESCOLHIDAS NA MAO)
--==================================================
local board=Instance.new("Frame"); board.Name="KeyboardDisplay"; board.Size=UDim2.fromOffset(600,500)
board.Position=UDim2.new(.5,-300,.5,-150); board.BackgroundTransparency=1; board.Visible=false; board.Parent=gui
local function createKey(key)
    local b=Instance.new("TextButton"); b.Name="Key_"..key; b.Size=UDim2.fromOffset(keySize,keySize)
    b.Position=positions[key]; b.BackgroundColor3=theme.Key; b.BackgroundTransparency=opacity
    b.Text=key; b.TextColor3=theme.KeyText; b.Font=Enum.Font.GothamBold; b.TextSize=13
    b.BorderSizePixel=0; b.Parent=board; corner(b,7); stroke(b,theme.Border,1.5); pressFx(b)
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
    for _,k in ipairs(keys) do if selected[k] then createKey(k) end end
end
track(UIS.InputChanged:Connect(function(input)
    for k,data in pairs(dragData) do
        if input==data.input or (data.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement) then
            if editing and keyObjects[k] then
                local d=input.Position-data.start
                positions[k]=UDim2.new(data.origin.X.Scale,data.origin.X.Offset+d.X,data.origin.Y.Scale,data.origin.Y.Offset+d.Y)
                keyObjects[k].Position=positions[k]
            end
        end
    end
end))
track(UIS.InputEnded:Connect(function(input)
    for k,data in pairs(dragData) do if input==data.input then dragData[k]=nil end end
    local copy={}; for k,active in pairs(heldInputs) do if input==active then table.insert(copy,k) end end
    for _,k in ipairs(copy) do release(k) end
end))

--==================================================
-- SELECAO DE TECLAS
--==================================================
local selector=Instance.new("ScrollingFrame"); selector.Position=UDim2.fromOffset(7,29)
selector.Size=UDim2.fromOffset(191,143); selector.BackgroundTransparency=1
selector.BorderSizePixel=0; selector.ScrollBarThickness=3; selector.Parent=selectCol
local grid=Instance.new("UIGridLayout"); grid.CellSize=UDim2.fromOffset(55,29)
grid.CellPadding=UDim2.fromOffset(5,5); grid.Parent=selector
track(grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() selector.CanvasSize=UDim2.fromOffset(0,grid.AbsoluteContentSize.Y+5) end))
for _,k in ipairs(keys) do
    local b=button(selector,k,55,29); selectionButtons[k]=b
    track(b.MouseButton1Click:Connect(function()
        selected[k]=not selected[k]; refresh()
        b.BackgroundColor3=selected[k] and (theme.SelectedKey or theme.Accent) or theme.Key
    end))
end
local all=button(selectCol,"KEYBOARD",91,29); all.Position=UDim2.fromOffset(7,181)
local none=button(selectCol,"REMOVE ALL",91,29); none.Position=UDim2.fromOffset(107,181)
local function clearSelection()
    selected={}; refresh()
    for _,b in pairs(selectionButtons) do b.BackgroundColor3=theme.Key end
end
-- SELECT ALL abre somente o teclado completo, sem as teclas soltas
track(all.MouseButton1Click:Connect(function()
    clearSelection()
    if showMobileKeyboard then showMobileKeyboard(true) end
end))
track(none.MouseButton1Click:Connect(function()
    clearSelection()
end))

--==================================================
-- CONTROLES
--==================================================
local edit=button(controlCol,"EDIT MODE: OFF",191,30); edit.Position=UDim2.fromOffset(7,30)
track(edit.MouseButton1Click:Connect(function()
    editing=not editing; releaseAll()
    edit.Text=editing and "EDIT MODE: ON" or "EDIT MODE: OFF"
    edit.BackgroundColor3=editing and (theme.Active or theme.Accent) or theme.Key
end))
local sizeLabel=label(controlCol,"KEY SIZE: "..keySize); sizeLabel.Position=UDim2.fromOffset(7,64)
local minus=button(controlCol,"SIZE -",91,29); minus.Position=UDim2.fromOffset(7,90)
local plus=button(controlCol,"SIZE +",91,29); plus.Position=UDim2.fromOffset(107,90)
local function changeSize(n)
    keySize=math.clamp(keySize+n,25,100); sizeLabel.Text="KEY SIZE: "..keySize
    for _,obj in pairs(keyObjects) do obj.Size=UDim2.fromOffset(keySize,keySize) end
end
track(minus.MouseButton1Click:Connect(function() changeSize(-5) end))
track(plus.MouseButton1Click:Connect(function() changeSize(5) end))
local opacityButton=button(controlCol,"OPACITY: 85%",91,29); opacityButton.Position=UDim2.fromOffset(7,128)
track(opacityButton.MouseButton1Click:Connect(function()
    opacity=opacity+.10; if opacity>.80 then opacity=0 end
    opacityButton.Text="OPACITY: "..math.floor((1-opacity)*100).."%"
    for _,obj in pairs(keyObjects) do obj.BackgroundTransparency=opacity end
end))
local wallsOn=true
local randomButton=button(controlCol,"RANDOM",91,29); randomButton.Position=UDim2.fromOffset(107,166)
local wallButton=button(controlCol,"ANIMATION: ON",91,29); wallButton.Position=UDim2.fromOffset(107,128)
local reset=button(controlCol,"PERFIL",91,29); reset.Position=UDim2.fromOffset(7,166)


--==================================================
-- LISTA DE TEMAS
--==================================================
local themeScroll=Instance.new("ScrollingFrame"); themeScroll.Name="ThemeList"
themeScroll.Position=UDim2.fromOffset(7,29); themeScroll.Size=UDim2.fromOffset(198,151)
themeScroll.BackgroundTransparency=1; themeScroll.BorderSizePixel=0
themeScroll.ScrollBarThickness=4; themeScroll.ScrollBarImageColor3=theme.Accent; themeScroll.Parent=themeCol
local themeGrid=Instance.new("UIGridLayout"); themeGrid.CellSize=UDim2.fromOffset(91,25)
themeGrid.CellPadding=UDim2.fromOffset(6,5); themeGrid.SortOrder=Enum.SortOrder.LayoutOrder; themeGrid.Parent=themeScroll
track(themeGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() themeScroll.CanvasSize=UDim2.fromOffset(0,themeGrid.AbsoluteContentSize.Y+8) end))
local function readableText(c)
    local v=c.R*.299+c.G*.587+c.B*.114
    return v>.62 and rgb(25,29,38) or rgb(255,255,255)
end
local themeButtons,themeButtonStrokes={},{}
for i,n in ipairs(themeNames) do
    local b=button(themeScroll,n,91,25); b.Name="Theme_"..n; b.LayoutOrder=i
    local sample=themes[n].Accent
    if n=="WHITE" then sample=rgb(225,229,237) elseif n=="BLACK" then sample=rgb(48,48,48) end
    b.BackgroundColor3=sample; b.TextColor3=readableText(sample); themeButtons[n]=b
    local outline=stroke(b,rgb(90,90,90),1); outline.Transparency=1; themeButtonStrokes[n]=outline
end
local hide=button(controlCol,"HIDE MENU",191,27); hide.Position=UDim2.fromOffset(7,199)
local special=button(themeCol,"SURPRISE GIFT: OFF",198,27); special.Position=UDim2.fromOffset(7,190)

-- Bloqueio visual da lista durante Special Edition
local specialCover=Instance.new("Frame"); specialCover.Name="SpecialEditionCover"
specialCover.Position=UDim2.fromOffset(3,2); specialCover.Size=UDim2.new(1,-6,0,185)
specialCover.Active=true; specialCover.BackgroundColor3=rgb(7,8,13)
specialCover.BackgroundTransparency=.06; specialCover.BorderSizePixel=0
specialCover.Visible=false; specialCover.ZIndex=30; specialCover.Parent=themeCol; corner(specialCover,7)
local coverStroke=stroke(specialCover,rgb(110,85,170),1.5); coverStroke.Transparency=.12

local lockShackle=Instance.new("Frame")
lockShackle.Name="LockShackle"; lockShackle.Size=UDim2.fromOffset(42,43)
lockShackle.Position=UDim2.new(.5,-21,.5,-65); lockShackle.BackgroundTransparency=1
lockShackle.BorderSizePixel=0; lockShackle.ZIndex=31; lockShackle.Parent=specialCover
corner(lockShackle,20)
local shackleStroke=stroke(lockShackle,rgb(190,165,255),5)
shackleStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local lockBody=Instance.new("Frame")
lockBody.Name="LockBody"; lockBody.Size=UDim2.fromOffset(62,49)
lockBody.Position=UDim2.new(.5,-31,.5,-39); lockBody.BackgroundColor3=rgb(115,82,190)
lockBody.BorderSizePixel=0; lockBody.ZIndex=32; lockBody.Parent=specialCover
corner(lockBody,8); stroke(lockBody,rgb(205,185,255),2)
local lockHole=Instance.new("Frame")
lockHole.Size=UDim2.fromOffset(10,10); lockHole.Position=UDim2.new(.5,-5,.5,-7)
lockHole.BackgroundColor3=rgb(20,15,35); lockHole.BorderSizePixel=0
lockHole.ZIndex=33; lockHole.Parent=lockBody; corner(lockHole,5)
local lockStem=Instance.new("Frame")
lockStem.Size=UDim2.fromOffset(4,9); lockStem.Position=UDim2.new(.5,-2,.5,1)
lockStem.BackgroundColor3=rgb(20,15,35); lockStem.BorderSizePixel=0
lockStem.ZIndex=33; lockStem.Parent=lockBody
local coverTitle=Instance.new("TextLabel"); coverTitle.Size=UDim2.new(1,-12,0,38)
coverTitle.Position=UDim2.new(0,6,.5,20); coverTitle.BackgroundTransparency=1
coverTitle.Text="SPECIAL EDITION IN EXECUTION"; coverTitle.TextColor3=rgb(225,210,255)
coverTitle.Font=Enum.Font.GothamBlack; coverTitle.TextSize=11; coverTitle.TextWrapped=true
coverTitle.ZIndex=33; coverTitle.Parent=specialCover
local coverSub=Instance.new("TextLabel"); coverSub.Size=UDim2.new(1,-12,0,25)
coverSub.Position=UDim2.new(0,6,.5,51); coverSub.BackgroundTransparency=1
coverSub.Text="THEMES TEMPORARILY LOCKED"; coverSub.TextColor3=rgb(145,130,175)
coverSub.Font=Enum.Font.GothamMedium; coverSub.TextSize=8; coverSub.ZIndex=33; coverSub.Parent=specialCover

--==================================================
-- BOTAO M: ORBITA COM BOLINHA GIRANDO AO REDOR
--==================================================
local reopen=Instance.new("TextButton"); reopen.Name="MedalButton"
reopen.Size=UDim2.fromOffset(50,50); reopen.Position=UDim2.new(0,10,.5,-25)
reopen.BackgroundColor3=theme.Accent; reopen.BackgroundTransparency=.16
reopen.Text=""; reopen.BorderSizePixel=0; reopen.AutoButtonColor=false
reopen.Visible=false; reopen.Parent=gui; reopen.ZIndex=40
corner(reopen,13)
local reopenStroke=stroke(reopen,theme.Accent,2.2)

local buttonGradient=Instance.new("UIGradient")
buttonGradient.Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0,theme.Accent:Lerp(Color3.new(0,0,0),.30)),
    ColorSequenceKeypoint.new(.50,theme.Accent),
    ColorSequenceKeypoint.new(1,theme.Accent:Lerp(Color3.new(1,1,1),.24))
})
buttonGradient.Rotation=35; buttonGradient.Parent=reopen

local orbitRing=Instance.new("Frame")
orbitRing.Name="MedalOrbit"; orbitRing.Size=UDim2.fromOffset(39,39)
orbitRing.Position=UDim2.new(.5,-19.5,.5,-19.5)
orbitRing.BackgroundTransparency=1; orbitRing.BorderSizePixel=0
orbitRing.ZIndex=41; orbitRing.Parent=reopen
corner(orbitRing,100)
local orbitStroke=stroke(orbitRing,theme.Accent:Lerp(Color3.new(1,1,1),.28),1.35)
local orbitDot=Instance.new("Frame")
orbitDot.Name="OrbitLight"; orbitDot.Size=UDim2.fromOffset(7,7)
orbitDot.Position=UDim2.new(.5,-3.5,0,-3.5)
orbitDot.BackgroundColor3=Color3.new(1,1,1); orbitDot.BorderSizePixel=0
orbitDot.ZIndex=43; orbitDot.Parent=orbitRing
corner(orbitDot,100)
local orbitDotStroke=stroke(orbitDot,theme.Accent,1)

local reopenLetter=Instance.new("TextLabel")
reopenLetter.Name="LogoLetter"; reopenLetter.Size=UDim2.fromScale(1,1)
reopenLetter.BackgroundTransparency=1; reopenLetter.Text="M"
reopenLetter.TextColor3=theme.MenuButtonText or theme.KeyText or Color3.new(1,1,1)
reopenLetter.Font=Enum.Font.GothamBlack; reopenLetter.TextSize=23
reopenLetter.ZIndex=42; reopenLetter.Parent=reopen

task.spawn(function()
    while reopen.Parent do
        local spin=tween(orbitRing,2.6,{Rotation=360},Enum.EasingStyle.Linear)
        tween(buttonGradient,4.2,{Rotation=395},Enum.EasingStyle.Linear)
        spin.Completed:Wait()
        if not reopen.Parent then break end
        orbitRing.Rotation=0
    end
end)

--==================================================
-- TECLADO VIRTUAL COMPLETO (ABC, Fn, SYM1, SYM2)
--==================================================
local mobileKeyboard=Instance.new("Frame")
mobileKeyboard.Name="MobileVirtualKeyboard"
mobileKeyboard.Size=UDim2.fromOffset(650,265)
mobileKeyboard.Position=UDim2.new(.5,-325,0,300)
mobileKeyboard.BackgroundColor3=theme.Panel
mobileKeyboard.BorderSizePixel=0
mobileKeyboard.Visible=false
mobileKeyboard.ZIndex=2
mobileKeyboard.Parent=gui
corner(mobileKeyboard,10)
local mobileStroke=stroke(mobileKeyboard,theme.Border,1.8)

local mobileTop=Instance.new("TextButton")
mobileTop.Size=UDim2.new(1,-10,0,38); mobileTop.Position=UDim2.fromOffset(5,5)
mobileTop.BackgroundColor3=theme.Section; mobileTop.Text=""
mobileTop.BorderSizePixel=0; mobileTop.ZIndex=3; mobileTop.AutoButtonColor=false
mobileTop.Parent=mobileKeyboard; corner(mobileTop,8)

local mobileTitle=Instance.new("TextLabel")
mobileTitle.Size=UDim2.new(1,-65,1,0); mobileTitle.Position=UDim2.fromOffset(10,0)
mobileTitle.BackgroundTransparency=1; mobileTitle.TextColor3=theme.Text
mobileTitle.Font=Enum.Font.GothamBold; mobileTitle.TextSize=12
mobileTitle.TextXAlignment=Enum.TextXAlignment.Left
mobileTitle.ZIndex=4; mobileTitle.Parent=mobileTop

local mobileKeyboardButtons={}
local mobileGrip
local showToast,specialColor
local captureKey

local function setupKeyboard() -- função própria: o Luau limita as variáveis por função
    local mode="ABC"
    local fnEnabled=false
    local userScale=1
    local resizing=false
    local rows={}
    local render
    -- esticar teclado e chat
    local kbWidth,rowH,rowCount=650,40,5
    local chatMode,handles=false,{}
    -- teclado de celular (aparece quando o chat do Roblox é aberto)
    local phone,chatBox,dismissed=false,nil,false
    local page,shift,caps,lastShift="ABC",false,false,0

    local mobileScale=Instance.new("UIScale"); mobileScale.Parent=mobileKeyboard
    local function fit()
        local cam=Workspace.CurrentCamera; if not cam then return end
        local v=cam.ViewportSize
        local maxScale=math.min((v.X-16)/650,(v.Y-16)/308)
        mobileScale.Scale=math.max(.35,math.min(userScale,maxScale))
    end
    if Workspace.CurrentCamera then
        track(Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit))
    end

    -- botao de redimensionar (no lugar do X)
    local grip=Instance.new("TextButton")
    grip.Size=UDim2.fromOffset(42,29); grip.Position=UDim2.new(1,-49,.5,-14.5)
    grip.BackgroundColor3=rgb(130,90,230); grip.Text="⤡"
    grip.TextColor3=rgb(255,255,255); grip.Font=Enum.Font.GothamBold; grip.TextSize=20
    grip.BorderSizePixel=0; grip.ZIndex=5; grip.Parent=mobileTop; corner(grip,7)
    mobileGrip=grip

    local function isPress(i)
        return i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1
    end
    local function follows(i,active)
        return i==active or (active.UserInputType==Enum.UserInputType.MouseButton1
            and i.UserInputType==Enum.UserInputType.MouseMovement)
    end

    local sizeInput,sizeStart,scaleStart
    local moveInput,moveStart,moveOrigin
    track(grip.InputBegan:Connect(function(i)
        if not isPress(i) then return end
        resizing=true; sizeInput=i; sizeStart=i.Position; scaleStart=mobileScale.Scale
    end))
    track(mobileTop.InputBegan:Connect(function(i)
        if not isPress(i) then return end
        moveInput=i; moveStart=i.Position; moveOrigin=mobileKeyboard.Position
        tween(mobileTop,.07,{BackgroundColor3=theme.SelectedKey or theme.Accent})
    end))
    track(UIS.InputChanged:Connect(function(i)
        if resizing then
            if follows(i,sizeInput) then
                local d=i.Position-sizeStart
                userScale=math.clamp(scaleStart+(d.X+d.Y)/650,.35,2)
                fit()
            end
        elseif moveInput and follows(i,moveInput) then
            local d=i.Position-moveStart
            mobileKeyboard.Position=UDim2.new(moveOrigin.X.Scale,moveOrigin.X.Offset+d.X,
                moveOrigin.Y.Scale,moveOrigin.Y.Offset+d.Y)
        end
    end))
    track(UIS.InputEnded:Connect(function(i)
        if i==sizeInput then resizing=false; sizeInput=nil end
        if i==moveInput then
            moveInput=nil
            tween(mobileTop,.10,{BackgroundColor3=theme.Section})
        end
    end))

    -- simbolos que precisam de Shift (layout americano)
    local shifted={["@"]="2",["#"]="3",["$"]="4",["%"]="5",["^"]="6",["&"]="7",
        ["*"]="8",["("]="9",[")"]="0",["_"]="-",["+"]="=",['"']="'",[":"]=";",
        ["!"]="1",["?"]="/",["~"]="`",["|"]="\\",["{"]="[",["}"]="]"}
    local names={Esc="ESC",Del="DEL",Tab="TAB",Enter="ENTER",Caps="CAPS",Clr="BACKSPACE",
        Shift="LSHIFT",Ctrl="LCTRL",Alt="LALT",Space="SPACE",
        ["←"]="LEFT",["↑"]="UP",["↓"]="DOWN",["→"]="RIGHT"}
    local wide={Esc=1.05,Del=1.05,Tab=1.15,Enter=1.35,Caps=1.25,Clr=1.15,Shift=1.35,Ctrl=1.15}

    local function applySize()
        local top=47
        for n,r in ipairs(rows) do
            r.Size=UDim2.new(1,-12,0,rowH); r.Position=UDim2.fromOffset(6,top+(n-1)*(rowH+3))
        end
        mobileKeyboard.Size=UDim2.fromOffset(kbWidth,top+rowCount*(rowH+3)+3)
    end
    local function sendChat(message)
        task.spawn(function()
            local ok=pcall(function()
                local chat=game:GetService("TextChatService")
                if chat.ChatVersion==Enum.ChatVersion.TextChatService then
                    local config=chat:FindFirstChildOfClass("ChatInputBarConfiguration")
                    local channel=config and config.TargetTextChannel
                        or chat:WaitForChild("TextChannels",3):WaitForChild("RBXGeneral",3)
                    channel:SendAsync(message)
                else
                    game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(message,"All")
                end
            end)
            if not ok then showToast("Não foi possível enviar a mensagem no chat.") end
        end)
    end
    local lastSpace,popup,holding,keyIcons=0,nil,nil,{}
    local gx={native=nil,buttons={}}
    local boxes,mirrors,openBoxes={},{},{}
    local function onPhoneDevice() return UIS.TouchEnabled end
    local function setChatText(value)
        chatBox.Text=value
        for _,box in ipairs(openBoxes) do pcall(function() box.Text=value end) end
        if not onPhoneDevice() then
            local box=chatBox
            task.defer(function()
                pcall(function() box:CaptureFocus(); box.CursorPosition=#box.Text+1 end)
            end)
        end
    end
    local function autoCap()
        if not chatBox then return false end
        local v=chatBox.Text
        return v=="" or v:match("[%.!%?]%s+$")~=nil
    end
    local function write(action)
        if not chatBox or not chatBox.Parent then return end
        local value=chatBox.Text
        if action=="back" then
            local start=nil
            for first in utf8.graphemes(value) do start=first end
            if start then setChatText(value:sub(1,start-1)) end
        elseif action=="enter" then
            if value:match("%S") then sendChat(value); setChatText("") end
        elseif action==" " and os.clock()-lastSpace<.6 and value:match("[^%s%.!%?] $") then
            setChatText(value:sub(1,-2)..". ")
        elseif (utf8.len(value) or 0)<200 then
            setChatText(value..action)
        end
        lastSpace=action==" " and os.clock() or 0
    end
    local function refreshShift()
        if page~="ABC" or caps then return end
        local want=autoCap()
        if want~=shift then shift=want; render() end
    end
    local function closePopup()
        if popup then popup:Destroy(); popup=nil end
    end
    -- toque em cima de uma alça ou do balão de acentos não vale para a tecla de baixo
    local function covered(i)
        local list={popup}
        for _,h in ipairs(handles) do table.insert(list,h.button) end
        for _,o in pairs(list) do
            local p,z=o.AbsolutePosition,o.AbsoluteSize
            if o.Visible and i.Position.X>=p.X and i.Position.X<=p.X+z.X
                and i.Position.Y>=p.Y and i.Position.Y<=p.Y+z.Y then return true end
        end
        return false
    end
    local function phoneTap(text)
        closePopup()
        if text=="?123" then page="SYM1"
        elseif text=="=\\<" then page="SYM2"
        elseif text=="ABC" then page="ABC"; shift=caps or autoCap()
        elseif text=="12\n34" then page="NUM"
        elseif text=="!?#" then page="SYM1"
        elseif text=="☺" then page="EMOJI1"
        elseif text:match("^tab%d$") then page="EMOJI"..text:sub(4)
        elseif text=="⇧" then
            -- dois toques seguidos travam as maiúsculas
            local now=os.clock()
            if caps then caps,shift=false,false
            elseif now-lastShift<.4 then caps,shift=true,true
            else shift=not shift end
            lastShift=now
        elseif text=="⌫" then return
        elseif text=="↵" then write("enter"); refreshShift(); return
        else
            write((text=="space" or text=="␣") and " " or text)
            refreshShift(); return
        end
        render()
    end

    -- acentos e alternativas ao segurar a tecla (como no Gboard)
    local alternatives={
        q={"1"},w={"2"},e={"3","é","ê","è","ë"},r={"4"},t={"5"},y={"6","ý"},u={"7","ú","ü","ù","û"},
        i={"8","í","ì","î","ï"},o={"9","ó","ô","õ","ò","ö","º"},p={"0"},
        a={"á","ã","â","à","ä","ª"},c={"ç"},n={"ñ"},s={"ß","$"},
        ["."]={",","?","!",":",";","'",'"',"-","@","#"},[","]={";",":","_"},
        ["?"]={"¿"},["!"]={"¡"},["$"]={"R$","€","£","¥","¢"},["-"]={"–","—","_"},
    }
    local upper={["é"]="É",["ê"]="Ê",["è"]="È",["ë"]="Ë",["ý"]="Ý",["ú"]="Ú",["ü"]="Ü",["ù"]="Ù",["û"]="Û",
        ["í"]="Í",["ì"]="Ì",["î"]="Î",["ï"]="Ï",["ó"]="Ó",["ô"]="Ô",["õ"]="Õ",["ò"]="Ò",["ö"]="Ö",
        ["á"]="Á",["ã"]="Ã",["â"]="Â",["à"]="À",["ä"]="Ä",["ç"]="Ç",["ñ"]="Ñ"}
    local function showPopup(b,label)
        local list=alternatives[label:lower()]
        if not list then return false end
        closePopup()
        local scale=mobileScale.Scale
        local per=math.min(#list,6)
        local w,h=per*36+8,math.ceil(#list/per)*38+6
        local at=(b.AbsolutePosition-mobileKeyboard.AbsolutePosition)/scale
        popup=Instance.new("Frame"); popup.Name="KbTool"; popup.Size=UDim2.fromOffset(w,h)
        popup.Position=UDim2.fromOffset(math.clamp(at.X+b.AbsoluteSize.X/scale/2-w/2,2,math.max(2,kbWidth-w-2)),at.Y-h-3)
        popup.BackgroundColor3=theme.Section; popup.BorderSizePixel=0; popup.ZIndex=12; popup.Parent=mobileKeyboard
        corner(popup,9); stroke(popup,theme.Accent,1.5)
        for n,value in ipairs(list) do
            if label:match("^%u$") then value=upper[value] or value end
            local o=Instance.new("TextButton"); o.Size=UDim2.fromOffset(34,36)
            o.Position=UDim2.fromOffset(5+((n-1)%per)*36,4+math.floor((n-1)/per)*38)
            o.BackgroundColor3=theme.Key; o.Text=value; o.TextColor3=theme.KeyText
            o.Font=Enum.Font.GothamMedium; o.TextSize=16; o.BorderSizePixel=0; o.ZIndex=13; o.Parent=popup; corner(o,6); pressFx(o)
            o.Activated:Connect(function() closePopup(); write(value); refreshShift() end)
        end
        return true
    end

    -- ícones desenhados (a fonte do Roblox mostra quadrados no lugar dos símbolos)
    local function drawIcon(b,kind)
        local art=Instance.new("Frame"); art.Name="Icon"; art.AnchorPoint=Vector2.new(.5,.5)
        art.Position=UDim2.fromScale(.5,.5); art.Size=UDim2.fromOffset(22,18)
        art.BackgroundTransparency=1; art.ZIndex=5; art.Parent=b
        local function line(x1,y1,x2,y2)
            local f=Instance.new("Frame"); f.AnchorPoint=Vector2.new(.5,.5)
            f.Position=UDim2.fromOffset((x1+x2)/2,(y1+y2)/2)
            f.Size=UDim2.fromOffset(math.sqrt((x2-x1)^2+(y2-y1)^2)+1,2)
            f.Rotation=math.deg(math.atan2(y2-y1,x2-x1))
            f.BackgroundColor3=b.TextColor3; f.BorderSizePixel=0; f.ZIndex=5; f.Parent=art; corner(f,1)
            table.insert(keyIcons,{part=f,key=b,kind=kind})
        end
        local function path(points)
            for i=1,#points-3,2 do line(points[i],points[i+1],points[i+2],points[i+3]) end
        end
        local function ring(x,y,d)
            local f=Instance.new("Frame"); f.Position=UDim2.fromOffset(x,y); f.Size=UDim2.fromOffset(d,d)
            f.BackgroundTransparency=1; f.ZIndex=5; f.Parent=art; corner(f,math.ceil(d/2))
            table.insert(keyIcons,{part=stroke(f,b.TextColor3,1.6),key=b,kind=kind,prop="Color"})
        end
        if kind=="tab2" then -- joinha
            path({2,8,6,8,6,16,2,16,2,8}); path({6,8,10,2,12,3,11,7,19,7,20,9,18,16,6,16})
        elseif kind=="tab3" then -- coração
            path({11,16,3,9,3,5,5,3,8,3,11,6,14,3,17,3,19,5,19,9,11,16})
        elseif kind=="tab4" then -- pata
            ring(2,6,4); ring(6,1,4); ring(12,1,4); ring(16,6,4); ring(7,9,8)
        elseif kind=="tab5" then -- pizza
            path({3,4,19,4,11,17,3,4}); ring(7,6,3); ring(12,8,3)
        elseif kind=="tab6" then -- bola
            ring(3,1,16); path({11,5,15,8,13.5,13,8.5,13,7,8,11,5})
        elseif kind=="tab7" then -- carro
            path({2,13,2,9,6,9,8,5,15,5,17,9,20,9,20,13,2,13}); ring(4,11,5); ring(13,11,5)
        elseif kind=="tab8" then -- lâmpada
            ring(6,1,10); path({8,11,8,15,14,15,14,11}); path({9,17,13,17})
        elseif kind=="tab9" then -- bandeira
            path({4,17,4,2,18,2,15,6,18,10,4,10})
        elseif kind=="space" then
            path({3,8,3,12,19,12,19,8})
        elseif kind=="⌫" then
            path({1,9,7,2,21,2,21,16,7,16,1,9})
            line(10,6,16,12); line(16,6,10,12)
        elseif kind=="↵" then
            path({19,3,19,11,3,11}); path({8,6,3,11,8,16})
        elseif kind=="⇧" then
            path({11,1,2,9,7,9,7,15,15,15,15,9,20,9,11,1})
            if caps then line(7,18,15,18) end
        else
            local ring=Instance.new("Frame"); ring.Position=UDim2.fromOffset(3,1); ring.Size=UDim2.fromOffset(16,16)
            ring.BackgroundTransparency=1; ring.ZIndex=5; ring.Parent=art; corner(ring,8)
            table.insert(keyIcons,{part=stroke(ring,b.TextColor3,1.6),key=b,kind=kind,prop="Color"})
            line(8,7,8.5,7); line(13.5,7,14,7); path({7,11,9,13,13,13,15,11})
        end
    end

    local function phoneKey(row,label,x,w,y,h,special,pill,hint)
        local b=Instance.new("TextButton")
        b.Position=UDim2.new(x,2,y,0); b.Size=UDim2.new(w,-4,h,y>0 and -2 or 0)
        b.BackgroundColor3=special and theme.Key:Lerp(theme.Accent,.25) or theme.Key
        local tab=label:match("^tab(%d)$")
        local icon=label=="⌫" or label=="↵" or label=="⇧" or label=="☺" or tab
            or (label=="space" and page:match("^EMOJI")~=nil)
        b.Text=(icon or label=="space") and "" or label
        b:SetAttribute("Key",label); b.TextColor3=theme.KeyText; b.Font=Enum.Font.GothamMedium
        b.TextSize=(label:match("^%a$") or label:match("^%d$") or label:byte(1)>=240) and 18 or 14
        b.BorderSizePixel=0; b.AutoButtonColor=true
        b.BackgroundTransparency=mobileKeyboard:GetAttribute("KeyAlpha") or .04
        b.ZIndex=4; b.Parent=row; corner(b,pill and 20 or 7); pressFx(b)
        if hint then
            local l=Instance.new("TextLabel"); l.Size=UDim2.fromOffset(12,12); l.Position=UDim2.new(1,-14,0,2)
            l.BackgroundTransparency=1; l.Text=hint; l.TextColor3=theme.KeyText; l.Font=Enum.Font.Gotham
            l.TextSize=9; l.ZIndex=5; l.Parent=b
        end
        table.insert(mobileKeyboardButtons,b)
        if icon then drawIcon(b,tab=="1" and "☺" or label) end
        local held=false
        b.InputBegan:Connect(function(i)
            if captureKey or not isPress(i) or covered(i) then return end
            held=false
            if label=="⌫" then
                closePopup(); holding=i; write("back")
                task.spawn(function()
                    task.wait(.4)
                    while holding==i and chatBox do write("back"); task.wait(.07) end
                    refreshShift()
                end)
            else
                holding=i
                task.delay(.38,function()
                    if holding==i and b.Parent then held=showPopup(b,label) end
                end)
            end
        end)
        b.Activated:Connect(function()
            if captureKey and captureKey(label) then return end
            if held then held=false; return end
            phoneTap(label)
        end)
    end

    track(UIS.InputEnded:Connect(function(i)
        if i==holding then holding=nil end
    end))

    local emojiSets={
        "☹️ ☺️ 👹 👺 👻 👼 👽 👾 👿 💀 💩 😀 😁 😂 😃 😄 😅 😆 😇 😈 😉 😊 😋 😌 😍 😎 😏 😐 😑 😒 😓 😔 😕 😖 😗 😘 😙 😚 😛 😜 😝 😞 😟 😠 😡 😢 😣 😤 😥 😦 😧 😨 😩 😪 😫 😬 😭 😮 😮‍💨 😯 😰 😱 😲 😳 😴 😵 😵‍💫 😶 😶‍🌫 😷 😸 😹 😺 😻 😼 😽 😾 😿 🙀 🙁 🙂 🙂‍↔ 🙂‍↕ 🙃 🙄 🙈 🙉 🙊 🤐 🤑 🤒 🤓 🤔 🤕 🤖 🤗 🤠 🤡 🤢 🤣 🤤 🤥 🤧 🤨 🤩 🤪 🤫 🤬 🤭 🤮 🤯 🥰 🥱 🥲 🥳 🥴 🥵 🥶 🥷 🥸 🥹 🥺 🫠 🫡 🫢 🫣 🫤 🫥 🫦 🫧 🫨 🫩️",
        "☝️ ✊ ✋ ✌️ ✍️ 🏂 🏃 🏃‍♀ 🏃‍♀‍➡ 🏃‍♂ 🏃‍♂‍➡ 🏃‍➡ 🏄 🏄‍♀ 🏄‍♂ 🏅 🏆 🏇 🏈 🏉 🏊 🏊‍♀ 🏊‍♂ 🏋️ 🏋‍♀ 🏋‍♂ 🏌️ 🏌‍♀ 🏌‍♂ 👀 👁️ 👁‍🗨 👂 👃 👄 👅 👆 👇 👈 👉 👊 👋 👌 👍 👎 👏 👐 👑 👒 👓 👔 👕 👖 👗 👘 👙 👚 👛 👜 👝 👞 👟 👠 👡 👢 👣 👤 👥 👦 👦‍👦‍👨 👦‍👦‍👨‍👨 👦‍👦‍👩 👦‍👦‍👩‍👨 👦‍👦‍👩‍👩 👦‍👧‍👨 👦‍👧‍👨‍👨 👦‍👧‍👩 👦‍👧‍👩‍👨 👦‍👧‍👩‍👩 👦‍👨 👦‍👨‍👨 👦‍👩 👦‍👩‍👨 👦‍👩‍👩 👧 👧‍👧‍👨 👧‍👧‍👨‍👨 👧‍👧‍👩 👧‍👧‍👩‍👨 👧‍👧‍👩‍👩 👧‍👨 👧‍👨‍👨 👧‍👩 👧‍👩‍👨 👧‍👩‍👩 👨 👨‍⚕ 👨‍⚖ 👨‍✈ 👨‍❤‍👨 👨‍❤‍👩 👨‍❤‍💋‍👨 👨‍🌾 👨‍🍳 👨‍🍼 👨‍🎓 👨‍🎤 👨‍🎨 👨‍🏫 👨‍🏭 👨‍👦 👨‍👦‍👦 👨‍👧 👨‍👧‍👦 👨‍👧‍👧 👨‍👨‍👦 👨‍👨‍👦‍👦 👨‍👨‍👧 👨‍👨‍👧‍👦 👨‍👨‍👧‍👧 👨‍👩‍👦 👨‍👩‍👦‍👦 👨‍👩‍👧 👨‍👩‍👧‍👦 👨‍👩‍👧‍👧 👨‍💋‍❤‍👨 👨‍💋‍❤‍👩 👨‍💻 👨‍💼 👨‍🔧 👨‍🔬 👨‍🚀 👨‍🚒 👨‍🦯 👨‍🦯‍➡ 👨‍🦰 👨‍🦱 👨‍🦲 👨‍🦳 👨‍🦼 👨‍🦼‍➡ 👨‍🦽 👨‍🦽‍➡ 👩 👩‍⚕ 👩‍⚖ 👩‍✈ 👩‍❤‍👨 👩‍❤‍👩 👩‍❤‍💋‍👨 👩‍❤‍💋‍👩 👩‍🌾 👩‍🍳 👩‍🍼 👩‍🎓 👩‍🎤 👩‍🎨 👩‍🏫 👩‍🏭 👩‍👦 👩‍👦‍👦 👩‍👧 👩‍👧‍👦 👩‍👧‍👧 👩‍👩‍👦 👩‍👩‍👦‍👦 👩‍👩‍👧 👩‍👩‍👧‍👦 👩‍👩‍👧‍👧 👩‍💋‍❤‍👩 👩‍💻 👩‍💼 👩‍🔧 👩‍🔬 👩‍🚀 👩‍🚒 👩‍🦯 👩‍🦯‍➡ 👩‍🦰 👩‍🦱 👩‍🦲 👩‍🦳 👩‍🦼 👩‍🦼‍➡ 👩‍🦽 👩‍🦽‍➡ 👪 👫 👬 👭 👮 👮‍♀ 👮‍♂ 👯 👯‍♀ 👯‍♂ 👰 👰‍♀ 👰‍♂ 👱 👱‍♀ 👱‍♂ 👲 👳 👳‍♀ 👳‍♂ 👴 👵 👶 👷 👷‍♀ 👷‍♂ 👸 💁 💁‍♀ 💁‍♂ 💂 💂‍♀ 💂‍♂ 💃 💄 💅 💆 💆‍♀ 💆‍♂ 💇 💇‍♀ 💇‍♂ 🕴️ 🕵️ 🕵‍♀ 🕵‍♂ 🕶️ 🕷️ 🕸️ 🕹️ 🕺 🖐️ 🖕 🖖 🙅 🙅‍♀ 🙅‍♂ 🙆 🙆‍♀ 🙆‍♂ 🙇 🙇‍♀ 🙇‍♂ 🙋 🙋‍♀ 🙋‍♂ 🙌 🙍 🙍‍♀ 🙍‍♂ 🙎 🙎‍♀ 🙎‍♂ 🙏 🚣 🚣‍♀ 🚣‍♂ 🚴 🚴‍♀ 🚴‍♂ 🚵 🚵‍♀ 🚵‍♂ 🚶 🚶‍♀ 🚶‍♀‍➡ 🚶‍♂ 🚶‍♂‍➡ 🚶‍➡ 🤌 🤍 🤎 🤏 🤘 🤙 🤚 🤛 🤜 🤝 🤞 🤟 🤦 🤦‍♀ 🤦‍♂ 🤰 🤱 🤲 🤳 🤴 🤵 🤵‍♀ 🤵‍♂ 🤶 🤷 🤷‍♀ 🤷‍♂ 🤸 🤸‍♀ 🤸‍♂ 🤹 🤹‍♀ 🤹‍♂ 🤺 🤼 🤼‍♀ 🤼‍♂ 🤽 🤽‍♀ 🤽‍♂ 🤾 🤾‍♀ 🤾‍♂ 🦴 🦵 🦶 🦷 🦸 🦸‍♀ 🦸‍♂ 🦹 🦹‍♀ 🦹‍♂ 🦺 🦺‍🐕 🦻 🦼 🦼‍👨 🦼‍👩 🦼‍🧑 🦽 🦽‍👨 🦽‍👩 🦽‍🧑 🦾 🦿 🧀 🧁 🧂 🧃 🧄 🧅 🧆 🧇 🧈 🧉 🧊 🧋 🧌 🧍 🧍‍♀ 🧍‍♂ 🧎 🧎‍♀ 🧎‍♀‍➡ 🧎‍♂ 🧎‍♂‍➡ 🧎‍➡ 🧏 🧏‍♀ 🧏‍♂ 🧐 🧑 🧑‍⚕ 🧑‍⚖ 🧑‍✈ 🧑‍🌾 🧑‍🍳 🧑‍🍼 🧑‍🎄 🧑‍🎓 🧑‍🎤 🧑‍🎨 🧑‍🏫 🧑‍🏭 🧑‍💻 🧑‍💼 🧑‍🔧 🧑‍🔬 🧑‍🚀 🧑‍🚒 🧑‍🤝‍🧑 🧑‍🦯 🧑‍🦯‍➡ 🧑‍🦰 🧑‍🦱 🧑‍🦲 🧑‍🦳 🧑‍🦼 🧑‍🦼‍➡ 🧑‍🦽 🧑‍🦽‍➡ 🧑‍🧑‍🧒 🧑‍🧑‍🧒‍🧒 🧑‍🧒 🧑‍🧒‍🧒 🧒 🧒‍🧑 🧒‍🧑‍🧑 🧒‍🧒‍🧑 🧒‍🧒‍🧑‍🧑 🧓 🧔 🧔‍♀ 🧔‍♂ 🧕 🧖 🧖‍♀ 🧖‍♂ 🧗 🧗‍♀ 🧗‍♂ 🧘 🧘‍♀ 🧘‍♂ 🧙 🧙‍♀ 🧙‍♂ 🧚 🧚‍♀ 🧚‍♂ 🧛 🧛‍♀ 🧛‍♂ 🧜 🧜‍♀ 🧜‍♂ 🧝 🧝‍♀ 🧝‍♂ 🧞 🧞‍♀ 🧞‍♂ 🧟 🧟‍♀ 🧟‍♂ 🫀 🫁 🫂 🫃 🫄 🫅 🫰 🫱 🫲 🫳 🫴 🫵 🫶 🫷 🫸",
        "ℹ️ ↔️ ↔‍🙂 ↕️ ↕‍🙂 ↖️ ↗️ ↘️ ↙️ ↩️ ↪️ ⌚ ⌛ ⌨️ ⏏️ ⏩ ⏪ ⏫ ⏬ ⏭️ ⏮️ ⏯️ ⏰ ⏱️ ⏲️ ⏳ ⏸️ ⏹️ ⏺️ Ⓜ️ ▪️ ▫️ ▶️ ◀️ ◻️ ◼️ ◽ ◾ ☎️ ☑️ ☔ ☕ ☘️ ☠️ ☠‍🏴 ☢️ ☣️ ☦️ ☪️ ☮️ ☯️ ☸️ ♀️ ♀‍⛹ ♀‍🏃 ♀‍🏄 ♀‍🏊 ♀‍🏋 ♀‍🏌 ♀‍👮 ♀‍👯 ♀‍👰 ♀‍👱 ♀‍👳 ♀‍👷 ♀‍💁 ♀‍💂 ♀‍💆 ♀‍💇 ♀‍🕵 ♀‍🙅 ♀‍🙆 ♀‍🙇 ♀‍🙋 ♀‍🙍 ♀‍🙎 ♀‍🚣 ♀‍🚴 ♀‍🚵 ♀‍🚶 ♀‍🤦 ♀‍🤵 ♀‍🤷 ♀‍🤸 ♀‍🤹 ♀‍🤼 ♀‍🤽 ♀‍🤾 ♀‍🦸 ♀‍🦹 ♀‍🧍 ♀‍🧎 ♀‍🧏 ♀‍🧔 ♀‍🧖 ♀‍🧗 ♀‍🧘 ♀‍🧙 ♀‍🧚 ♀‍🧛 ♀‍🧜 ♀‍🧝 ♀‍🧞 ♀‍🧟 ♂️ ♂‍⛹ ♂‍🏃 ♂‍🏄 ♂‍🏊 ♂‍🏋 ♂‍🏌 ♂‍👮 ♂‍👯 ♂‍👰 ♂‍👱 ♂‍👳 ♂‍👷 ♂‍💁 ♂‍💂 ♂‍💆 ♂‍💇 ♂‍🕵 ♂‍🙅 ♂‍🙆 ♂‍🙇 ♂‍🙋 ♂‍🙍 ♂‍🙎 ♂‍🚣 ♂‍🚴 ♂‍🚵 ♂‍🚶 ♂‍🤦 ♂‍🤵 ♂‍🤷 ♂‍🤸 ♂‍🤹 ♂‍🤼 ♂‍🤽 ♂‍🤾 ♂‍🦸 ♂‍🦹 ♂‍🧍 ♂‍🧎 ♂‍🧏 ♂‍🧔 ♂‍🧖 ♂‍🧗 ♂‍🧘 ♂‍🧙 ♂‍🧚 ♂‍🧛 ♂‍🧜 ♂‍🧝 ♂‍🧞 ♂‍🧟 ♈ ♉ ♊ ♋ ♌ ♍ ♎ ♏ ♐ ♑ ♒ ♓ ♟️ ♠️ ♣️ ♥️ ♦️ ♨️ ♻️ ♾️ ♿ ⚒️ ⚓ ⚔️ ⚕️ ⚕‍👨 ⚕‍👩 ⚕‍🧑 ⚖️ ⚖‍👨 ⚖‍👩 ⚖‍🧑 ⚗️ ⚙️ ⚛️ ⚜️ ⚠️ ⚡ ⚧️ ⚧‍🏳 ⚪ ⚫ ⚰️ ⚱️ ⛄ ⛅ ⛈️ ⛎ ⛏️ ⛑️ ⛓️ ⛓‍💥 ⛔ ⛩️ ⛪ ⛽ ✂️ ✅ ✈️ ✈‍👨 ✈‍👩 ✈‍🧑 ✉️ ✏️ ✒️ ✔️ ✖️ ✝️ ✡️ ✨ ✳️ ✴️ ❄️ ❄‍🐻 ❇️ ❌ ❎ ❓ ❔ ❕ ❗ ❣️ ❤️ ❤‍🔥 ❤‍🩹 ➕ ➖ ➗ ➡️ ➡‍♀‍🏃 ➡‍♀‍🚶 ➡‍♀‍🧎 ➡‍♂‍🏃 ➡‍♂‍🚶 ➡‍♂‍🧎 ➡‍🏃 ➡‍🚶 ➡‍🦯‍👨 ➡‍🦯‍👩 ➡‍🦯‍🧑 ➡‍🦼‍👨 ➡‍🦼‍👩 ➡‍🦼‍🧑 ➡‍🦽‍👨 ➡‍🦽‍👩 ➡‍🦽‍🧑 ➡‍🧎 ➰ ➿ ⤴️ ⤵️ ⬅️ ⬆️ ⬇️ ⬛ ⬛‍🐈 ⬛‍🐦 ⬜ ⭐ ⭕ 〰 〽 ㊗ ㊙ 🀄 🃏 🅰️ 🅱️ 🅾️ 🅿️ 🆎 🆑 🆒 🆓 🆔 🆕 🆖 🆗 🆘 🆙 🆚 🈁 🈂 🈚 🈯 🈲 🈳 🈴 🈵 🈶 🈷 🈸 🈹 🈺 🉐 🉑 🏵️ 🏷️ 🏸 🏹 🏺 💓 💔 💕 💖 💗 💘 💙 💚 💛 💜 💝 💞 💟 💠 💢 💤 💥 💥‍⛓ 💦 💧 💨 💨‍😮 💪 💫 💫‍😵 💬 💭 💮 💯 🔀 🔁 🔂 🔃 🔄 🔅 🔆 🔘 🔙 🔚 🔛 🔜 🔝 🔞 🔟 🔠 🔡 🔢 🔣 🔤 🔥 🔥‍❤ 🔥‍🐦 🔯 🔰 🔱 🔲 🔳 🔴 🔵 🔶 🔷 🔸 🔹 🔺 🔻 🔼 🔽 🕉️ 🕊️ 🕋 🕌 🕍 🕎 🕐 🕑 🕒 🕓 🕔 🕕 🕖 🕗 🕘 🕙 🕚 🕛 🕜 🕝 🕞 🕟 🕠 🕡 🕢 🕣 🕤 🕥 🕦 🕧 🟠 🟡 🟢 🟣 🟤 🟥 🟦 🟧 🟨 🟩 🟩‍🍋 🟪 🟫 🟫‍🍄 🟰 🥻 🥼 🥽 🥾 🥿 🦯 🦯‍👨 🦯‍👩 🦯‍🧑 🦰‍👨 🦰‍👩 🦰‍🧑 🦱‍👨 🦱‍👩 🦱‍🧑 🦲‍👨 🦲‍👩 🦲‍🧑 🦳‍👨 🦳‍👩 🦳‍🧑 🪏️ 🫆️ 🫜️ 🫟️",
        "🌰 🌱 🌲 🌳 🌴 🌵 🌶️ 🌷 🌸 🌹 🌺 🌻 🌼 🌽 🌾 🌾‍👨 🌾‍👩 🌾‍🧑 🌿 🍀 🍁 🍂 🍃 🍄 🍄‍🟫 🐀 🐁 🐂 🐃 🐄 🐅 🐆 🐇 🐈 🐈‍⬛ 🐉 🐊 🐋 🐌 🐍 🐎 🐏 🐐 🐑 🐒 🐓 🐔 🐕 🐕‍🦺 🐖 🐗 🐘 🐙 🐚 🐛 🐜 🐝 🐞 🐟 🐠 🐡 🐢 🐣 🐤 🐥 🐦 🐦‍⬛ 🐦‍🔥 🐧 🐨 🐩 🐪 🐫 🐬 🐭 🐮 🐯 🐰 🐱 🐲 🐳 🐴 🐵 🐶 🐷 🐸 🐹 🐺 🐻 🐻‍❄ 🐼 🐽 🐾 🐿️ 🦀 🦁 🦂 🦃 🦄 🦅 🦆 🦇 🦈 🦉 🦊 🦋 🦌 🦍 🦎 🦏 🦐 🦑 🦒 🦓 🦔 🦕 🦖 🦗 🦘 🦙 🦚 🦛 🦜 🦝 🦞 🦟 🦠 🦡 🦢 🦣 🦤 🦥 🦦 🦧 🦨 🦩 🦪 🦫 🦬 🦭 🦮 🪰 🪱 🪲 🪳 🪴 🪵 🪶 🪷 🪸 🪹 🪺 🪻 🪼 🪽 🪾️ 🪿 🫎 🫏",
        "🌭 🌮 🌯 🍅 🍆 🍇 🍈 🍉 🍊 🍋 🍋‍🟩 🍌 🍍 🍎 🍏 🍐 🍑 🍒 🍓 🍔 🍕 🍖 🍗 🍘 🍙 🍚 🍛 🍜 🍝 🍞 🍟 🍠 🍡 🍢 🍣 🍤 🍥 🍦 🍧 🍨 🍩 🍪 🍫 🍬 🍭 🍮 🍯 🍰 🍱 🍲 🍳 🍳‍👨 🍳‍👩 🍳‍🧑 🍴 🍵 🍶 🍷 🍸 🍹 🍺 🍻 🍼 🍼‍👨 🍼‍👩 🍼‍🧑 🍽️ 🍾 🍿 🥐 🥑 🥒 🥓 🥔 🥕 🥖 🥗 🥘 🥙 🥚 🥛 🥜 🥝 🥞 🥟 🥠 🥡 🥢 🥣 🥤 🥥 🥦 🥧 🥨 🥩 🥪 🥫 🥬 🥭 🥮 🥯 🫐 🫑 🫒 🫓 🫔 🫕 🫖 🫗 🫘 🫙 🫚 🫛",
        "⚽ ⚾ 🎀 🎁 🎂 🎃 🎄 🎄‍🧑 🎅 🎆 🎇 🎈 🎉 🎊 🎋 🎍 🎎 🎏 🎐 🎑 🎒 🎓 🎓‍👨 🎓‍👩 🎓‍🧑 🎖️ 🎗️ 🎙️ 🎚️ 🎛️ 🎞️ 🎟️ 🎠 🎡 🎢 🎣 🎤 🎤‍👨 🎤‍👩 🎤‍🧑 🎥 🎦 🎧 🎨 🎨‍👨 🎨‍👩 🎨‍🧑 🎩 🎪 🎫 🎬 🎭 🎮 🎯 🎰 🎱 🎲 🎳 🎴 🎵 🎶 🎷 🎸 🎹 🎺 🎻 🎼 🎽 🎾 🎿 🏀 🏍️ 🏎️ 🏏 🏐 🏑 🏒 🏓 🤿 🥀 🥁 🥂 🥃 🥄 🥅 🥇 🥈 🥉 🥊 🥋 🥌 🥍 🥎 🥏 🪀 🪁 🪂 🪃 🪄 🪅 🪆 🪇 🪈 🪉️",
        "☀️ ☁️ ☂️ ☃️ ☄️ ⛰️ ⛱️ ⛲ ⛳ ⛴️ ⛵ ⛷️ ⛸️ ⛹️ ⛹‍♀ ⛹‍♂ ⛺ 🌀 🌁 🌂 🌃 🌄 🌅 🌆 🌇 🌈 🌈‍🏳 🌉 🌊 🌋 🌌 🌍 🌎 🌏 🌐 🌑 🌒 🌓 🌔 🌕 🌖 🌗 🌘 🌙 🌚 🌛 🌜 🌝 🌞 🌟 🌠 🌡️ 🌤️ 🌥️ 🌦️ 🌧️ 🌨️ 🌩️ 🌪️ 🌫️ 🌫‍😶 🌬️ 🏔️ 🏕️ 🏖️ 🏗️ 🏘️ 🏙️ 🏚️ 🏛️ 🏜️ 🏝️ 🏞️ 🏟️ 🏠 🏡 🏢 🏣 🏤 🏥 🏦 🏧 🏨 🏩 🏪 🏫 🏫‍👨 🏫‍👩 🏫‍🧑 🏬 🏭 🏭‍👨 🏭‍👩 🏭‍🧑 🏮 🏯 🏰 🚀 🚀‍👨 🚀‍👩 🚀‍🧑 🚁 🚂 🚃 🚄 🚅 🚆 🚇 🚈 🚉 🚊 🚋 🚌 🚍 🚎 🚏 🚐 🚑 🚒 🚒‍👨 🚒‍👩 🚒‍🧑 🚓 🚔 🚕 🚖 🚗 🚘 🚙 🚚 🚛 🚜 🚝 🚞 🚟 🚠 🚡 🚢 🚤 🚥 🚦 🚧 🚨 🚪 🚫 🚬 🚭 🚮 🚯 🚰 🚱 🚲 🚳 🚷 🚸 🚹 🚺 🚻 🚼 🚽 🚾 🚿 🛀 🛁 🛂 🛃 🛄 🛅 🛋️ 🛌 🛍️ 🛎️ 🛏️ 🛐 🛑 🛒 🛕 🛖 🛗 🛜 🛝 🛞 🛟 🛠️ 🛡️ 🛢️ 🛣️ 🛤️ 🛥️ 🛩️ 🛫 🛬 🛰️ 🛳️ 🛴 🛵 🛶 🛷 🛸 🛹 🛺 🛻 🛼",
        "💈 💉 💊 💋 💌 💍 💎 💏 💐 💑 💒 💡 💣 💰 💱 💲 💳 💴 💵 💶 💷 💸 💹 💺 💻 💻‍👨 💻‍👩 💻‍🧑 💼 💼‍👨 💼‍👩 💼‍🧑 💽 💾 💿 📀 📁 📂 📃 📄 📅 📆 📇 📈 📉 📊 📋 📌 📍 📎 📏 📐 📑 📒 📓 📔 📕 📖 📗 📘 📙 📚 📛 📜 📝 📞 📟 📠 📡 📢 📣 📤 📥 📦 📧 📨 📩 📪 📫 📬 📭 📮 📯 📰 📱 📲 📳 📴 📵 📶 📷 📸 📹 📺 📻 📼 📽️ 📿 🔇 🔈 🔉 🔊 🔋 🔌 🔍 🔎 🔏 🔐 🔑 🔒 🔓 🔔 🔕 🔖 🔗 🔦 🔧 🔧‍👨 🔧‍👩 🔧‍🧑 🔨 🔩 🔪 🔫 🔬 🔬‍👨 🔬‍👩 🔬‍🧑 🔭 🔮 🕯️ 🕰️ 🕳️ 🖇️ 🖊️ 🖋️ 🖌️ 🖍️ 🖤 🖥️ 🖨️ 🖱️ 🖲️ 🖼️ 🗂️ 🗃️ 🗄️ 🗑️ 🗒️ 🗓️ 🗜️ 🗝️ 🗞️ 🗡️ 🗣️ 🗨️ 🗨‍👁 🗯️ 🗳️ 🗺️ 🗻 🗼 🗽 🗾 🗿 🧠 🧡 🧢 🧣 🧤 🧥 🧦 🧧 🧨 🧩 🧪 🧫 🧬 🧭 🧮 🧯 🧰 🧱 🧲 🧳 🧴 🧵 🧶 🧷 🧸 🧹 🧺 🧻 🧼 🧽 🧾 🧿 🩰 🩱 🩲 🩳 🩴 🩵 🩶 🩷 🩸 🩹 🩹‍❤ 🩺 🩻 🩼 🪐 🪑 🪒 🪓 🪔 🪕 🪖 🪗 🪘 🪙 🪚 🪛 🪜 🪝 🪞 🪟 🪠 🪡 🪢 🪣 🪤 🪥 🪦 🪧 🪨 🪩 🪪 🪫 🪬 🪭 🪮 🪯",
        "🇦🇨 🇦🇩 🇦🇪 🇦🇫 🇦🇬 🇦🇮 🇦🇱 🇦🇲 🇦🇴 🇦🇶 🇦🇷 🇦🇸 🇦🇹 🇦🇺 🇦🇼 🇦🇽 🇦🇿 🇧🇦 🇧🇧 🇧🇩 🇧🇪 🇧🇫 🇧🇬 🇧🇭 🇧🇮 🇧🇯 🇧🇱 🇧🇲 🇧🇳 🇧🇴 🇧🇶 🇧🇷 🇧🇸 🇧🇹 🇧🇻 🇧🇼 🇧🇾 🇧🇿 🇨🇦 🇨🇨 🇨🇩 🇨🇫 🇨🇬 🇨🇭 🇨🇮 🇨🇰 🇨🇱 🇨🇲 🇨🇳 🇨🇴 🇨🇵 🇨🇶 🇨🇷 🇨🇺 🇨🇻 🇨🇼 🇨🇽 🇨🇾 🇨🇿 🇩🇪 🇩🇬 🇩🇯 🇩🇰 🇩🇲 🇩🇴 🇩🇿 🇪🇦 🇪🇨 🇪🇪 🇪🇬 🇪🇭 🇪🇷 🇪🇸 🇪🇹 🇪🇺 🇫🇮 🇫🇯 🇫🇰 🇫🇲 🇫🇴 🇫🇷 🇬🇦 🇬🇧 🇬🇩 🇬🇪 🇬🇫 🇬🇬 🇬🇭 🇬🇮 🇬🇱 🇬🇲 🇬🇳 🇬🇵 🇬🇶 🇬🇷 🇬🇸 🇬🇹 🇬🇺 🇬🇼 🇬🇾 🇭🇰 🇭🇲 🇭🇳 🇭🇷 🇭🇹 🇭🇺 🇮🇨 🇮🇩 🇮🇪 🇮🇱 🇮🇲 🇮🇳 🇮🇴 🇮🇶 🇮🇷 🇮🇸 🇮🇹 🇯🇪 🇯🇲 🇯🇴 🇯🇵 🇰🇪 🇰🇬 🇰🇭 🇰🇮 🇰🇲 🇰🇳 🇰🇵 🇰🇷 🇰🇼 🇰🇾 🇰🇿 🇱🇦 🇱🇧 🇱🇨 🇱🇮 🇱🇰 🇱🇷 🇱🇸 🇱🇹 🇱🇺 🇱🇻 🇱🇾 🇲🇦 🇲🇨 🇲🇩 🇲🇪 🇲🇫 🇲🇬 🇲🇭 🇲🇰 🇲🇱 🇲🇲 🇲🇳 🇲🇴 🇲🇵 🇲🇶 🇲🇷 🇲🇸 🇲🇹 🇲🇺 🇲🇻 🇲🇼 🇲🇽 🇲🇾 🇲🇿 🇳🇦 🇳🇨 🇳🇪 🇳🇫 🇳🇬 🇳🇮 🇳🇱 🇳🇴 🇳🇵 🇳🇷 🇳🇺 🇳🇿 🇴🇲 🇵🇦 🇵🇪 🇵🇫 🇵🇬 🇵🇭 🇵🇰 🇵🇱 🇵🇲 🇵🇳 🇵🇷 🇵🇸 🇵🇹 🇵🇼 🇵🇾 🇶🇦 🇷🇪 🇷🇴 🇷🇸 🇷🇺 🇷🇼 🇸🇦 🇸🇧 🇸🇨 🇸🇩 🇸🇪 🇸🇬 🇸🇭 🇸🇮 🇸🇯 🇸🇰 🇸🇱 🇸🇲 🇸🇳 🇸🇴 🇸🇷 🇸🇸 🇸🇹 🇸🇻 🇸🇽 🇸🇾 🇸🇿 🇹🇦 🇹🇨 🇹🇩 🇹🇫 🇹🇬 🇹🇭 🇹🇯 🇹🇰 🇹🇱 🇹🇲 🇹🇳 🇹🇴 🇹🇷 🇹🇹 🇹🇻 🇹🇼 🇹🇿 🇺🇦 🇺🇬 🇺🇲 🇺🇳 🇺🇸 🇺🇾 🇺🇿 🇻🇦 🇻🇨 🇻🇪 🇻🇬 🇻🇮 🇻🇳 🇻🇺 🇼🇫 🇼🇸 🇽🇰 🇾🇪 🇾🇹 🇿🇦 🇿🇲 🇿🇼 🎌 🏁 🏳️ 🏳‍⚧ 🏳‍🌈 🏴 🏴‍☠ 🏴󠁣󠁡󠁡󠁢󠁿 🏴󠁣󠁡󠁢󠁣󠁿 🏴󠁣󠁡󠁭󠁢󠁿 🏴󠁣󠁡󠁮󠁢󠁿 🏴󠁣󠁡󠁮󠁬󠁿 🏴󠁣󠁡󠁮󠁳󠁿 🏴󠁣󠁡󠁮󠁴󠁿 🏴󠁣󠁡󠁮󠁵󠁿 🏴󠁣󠁡󠁯󠁮󠁿 🏴󠁣󠁡󠁰󠁥󠁿 🏴󠁣󠁡󠁱󠁣󠁿 🏴󠁣󠁡󠁳󠁫󠁿 🏴󠁣󠁡󠁹󠁴󠁿 🏴󠁧󠁢󠁥󠁮󠁧󠁿 🏴󠁧󠁢󠁮󠁩󠁲󠁿 🏴󠁧󠁢󠁳󠁣󠁴󠁿 🏴󠁧󠁢󠁷󠁬󠁳󠁿 🏴󠁭󠁸󠁡󠁧󠁵󠁿 🏴󠁭󠁸󠁢󠁣󠁮󠁿 🏴󠁭󠁸󠁢󠁣󠁳󠁿 🏴󠁭󠁸󠁣󠁡󠁭󠁿 🏴󠁭󠁸󠁣󠁨󠁨󠁿 🏴󠁭󠁸󠁣󠁨󠁰󠁿 🏴󠁭󠁸󠁣󠁭󠁸󠁿 🏴󠁭󠁸󠁣󠁯󠁡󠁿 🏴󠁭󠁸󠁣󠁯󠁬󠁿 🏴󠁭󠁸󠁤󠁵󠁲󠁿 🏴󠁭󠁸󠁧󠁲󠁯󠁿 🏴󠁭󠁸󠁧󠁵󠁡󠁿 🏴󠁭󠁸󠁨󠁩󠁤󠁿 🏴󠁭󠁸󠁪󠁡󠁬󠁿 🏴󠁭󠁸󠁭󠁥󠁸󠁿 🏴󠁭󠁸󠁭󠁩󠁣󠁿 🏴󠁭󠁸󠁭󠁯󠁲󠁿 🏴󠁭󠁸󠁮󠁡󠁹󠁿 🏴󠁭󠁸󠁮󠁬󠁥󠁿 🏴󠁭󠁸󠁯󠁡󠁸󠁿 🏴󠁭󠁸󠁰󠁵󠁥󠁿 🏴󠁭󠁸󠁱󠁵󠁥󠁿 🏴󠁭󠁸󠁲󠁯󠁯󠁿 🏴󠁭󠁸󠁳󠁩󠁮󠁿 🏴󠁭󠁸󠁳󠁬󠁰󠁿 🏴󠁭󠁸󠁳󠁯󠁮󠁿 🏴󠁭󠁸󠁴󠁡󠁢󠁿 🏴󠁭󠁸󠁴󠁡󠁭󠁿 🏴󠁭󠁸󠁴󠁬󠁡󠁿 🏴󠁭󠁸󠁶󠁥󠁲󠁿 🏴󠁭󠁸󠁹󠁵󠁣󠁿 🏴󠁭󠁸󠁺󠁡󠁣󠁿 🏴󠁵󠁳󠁡󠁫󠁿 🏴󠁵󠁳󠁡󠁬󠁿 🏴󠁵󠁳󠁡󠁲󠁿 🏴󠁵󠁳󠁡󠁺󠁿 🏴󠁵󠁳󠁣󠁡󠁿 🏴󠁵󠁳󠁣󠁯󠁿 🏴󠁵󠁳󠁣󠁴󠁿 🏴󠁵󠁳󠁤󠁣󠁿 🏴󠁵󠁳󠁤󠁥󠁿 🏴󠁵󠁳󠁦󠁬󠁿 🏴󠁵󠁳󠁧󠁡󠁿 🏴󠁵󠁳󠁨󠁩󠁿 🏴󠁵󠁳󠁩󠁡󠁿 🏴󠁵󠁳󠁩󠁤󠁿 🏴󠁵󠁳󠁩󠁬󠁿 🏴󠁵󠁳󠁩󠁮󠁿 🏴󠁵󠁳󠁫󠁳󠁿 🏴󠁵󠁳󠁫󠁹󠁿 🏴󠁵󠁳󠁬󠁡󠁿 🏴󠁵󠁳󠁭󠁡󠁿 🏴󠁵󠁳󠁭󠁤󠁿 🏴󠁵󠁳󠁭󠁥󠁿 🏴󠁵󠁳󠁭󠁩󠁿 🏴󠁵󠁳󠁭󠁮󠁿 🏴󠁵󠁳󠁭󠁯󠁿 🏴󠁵󠁳󠁭󠁳󠁿 🏴󠁵󠁳󠁭󠁴󠁿 🏴󠁵󠁳󠁮󠁣󠁿 🏴󠁵󠁳󠁮󠁤󠁿 🏴󠁵󠁳󠁮󠁥󠁿 🏴󠁵󠁳󠁮󠁨󠁿 🏴󠁵󠁳󠁮󠁪󠁿 🏴󠁵󠁳󠁮󠁭󠁿 🏴󠁵󠁳󠁮󠁶󠁿 🏴󠁵󠁳󠁮󠁹󠁿 🏴󠁵󠁳󠁯󠁨󠁿 🏴󠁵󠁳󠁯󠁫󠁿 🏴󠁵󠁳󠁯󠁲󠁿 🏴󠁵󠁳󠁰󠁡󠁿 🏴󠁵󠁳󠁲󠁩󠁿 🏴󠁵󠁳󠁳󠁣󠁿 🏴󠁵󠁳󠁳󠁤󠁿 🏴󠁵󠁳󠁴󠁮󠁿 🏴󠁵󠁳󠁴󠁸󠁿 🏴󠁵󠁳󠁵󠁴󠁿 🏴󠁵󠁳󠁶󠁡󠁿 🏴󠁵󠁳󠁶󠁴󠁿 🏴󠁵󠁳󠁷󠁡󠁿 🏴󠁵󠁳󠁷󠁩󠁿 🏴󠁵󠁳󠁷󠁶󠁿 🏴󠁵󠁳󠁷󠁹󠁿 🏴󠁿 🚩",
    }
    local function renderPhone()
        closePopup(); table.clear(keyIcons)
        local function newRow()
            local row=Instance.new("Frame"); row.BackgroundTransparency=1; row.ZIndex=3; row.Parent=mobileKeyboard
            table.insert(rows,row); return row
        end
        -- linha: lista de {texto, largura, especial, pílula, número pequeno}
        local function fill(items,margin)
            local row,total=newRow(),(margin or 0)*2
            for _,k in ipairs(items) do total=total+(k[2] or 1) end
            local x=margin or 0
            for _,k in ipairs(items) do
                local w=k[2] or 1
                phoneKey(row,k[1],x/total,w/total,0,1,k[3],k[4],k[5])
                x=x+w
            end
        end
        local function plain(list)
            local items={}
            for _,t in ipairs(list) do table.insert(items,{t}) end
            return items
        end
        local function third(left,list)
            local items=plain(list)
            table.insert(items,1,{left,1.4,true}); table.insert(items,{"⌫",1.4,true})
            fill(items)
        end
        rowCount=4
        if page=="ABC" then
            local up=shift or caps
            local function letters(word,numbers)
                local items={}
                for i=1,#word do
                    local c=word:sub(i,i)
                    table.insert(items,{up and c:upper() or c,1,false,false,numbers and tostring(i%10)})
                end
                return items
            end
            fill(letters("qwertyuiop",true))
            fill(letters("asdfghjkl"),.5)
            local items=letters("zxcvbnm")
            table.insert(items,1,{"⇧",1.5,true}); table.insert(items,{"⌫",1.5,true})
            fill(items)
            fill({{"?123",1.5,true,true},{",",1,true},{"☺"},{"space",4},{".",1,true},{"↵",1.5,true,true}})
        elseif page=="SYM1" then
            fill(plain({"1","2","3","4","5","6","7","8","9","0"}))
            fill(plain({"@","#","$","_","&","-","+","(",")","/"}))
            third("=\\<",{"*",'"',"'",":",";","!","?"})
            fill({{"ABC",1.5,true,true},{",",1,true},{"12\n34"},{"space",4},{".",1,true},{"↵",1.5,true,true}})
        elseif page=="SYM2" then
            fill(plain({"~","`","|","•","√","π","÷","×","§","Δ"}))
            fill(plain({"£","¢","€","¥","^","°","=","{","}","\\"}))
            third("?123",{"%","©","®","™","✓","[","]"})
            fill({{"ABC",1.5,true,true},{"<",1,true},{"12\n34"},{"space",4},{">",1,true},{"↵",1.5,true,true}})
        elseif page:match("^EMOJI") then
            local number=tonumber(page:sub(6)) or 1
            local items={}
            for n=1,9 do table.insert(items,{"tab"..n,1,n==number}) end
            fill(items)
            local holder=newRow()
            local list=Instance.new("ScrollingFrame"); list.Size=UDim2.new(1,0,2,3); list.BackgroundTransparency=1
            list.BorderSizePixel=0; list.ScrollBarThickness=4; list.ZIndex=5; list.Active=true
            list.CanvasSize=UDim2.new(); list.AutomaticCanvasSize=Enum.AutomaticSize.Y; list.Parent=holder
            local grid=Instance.new("UIGridLayout"); grid.CellSize=UDim2.fromOffset(36,36); grid.CellPadding=UDim2.fromOffset(3,3)
            grid.HorizontalAlignment=Enum.HorizontalAlignment.Center; grid.SortOrder=Enum.SortOrder.LayoutOrder; grid.Parent=list
            newRow()
            task.spawn(function()
                for i,emoji in ipairs(string.split(emojiSets[number]," ")) do
                    if not list.Parent then return end
                    local b=Instance.new("TextButton"); b.BackgroundTransparency=1; b.Text=emoji; b.TextSize=24
                    b.Font=Enum.Font.GothamMedium; b.TextColor3=theme.KeyText; b.LayoutOrder=i; b.ZIndex=6; b.Parent=list
                    b.Activated:Connect(function() phoneTap(emoji) end)
                    if i%60==0 then task.wait() end
                end
            end)
            newRow()
            fill({{"ABC",1.5,true,true},{"space",5},{"⌫",1.5,true},{"↵",1.5,true,true}})
        else
            -- teclado numérico: coluna de operações ocupa as três primeiras linhas
            for n,list in ipairs({{"1","2","3","%"},{"4","5","6","␣"},{"7","8","9","⌫"}}) do
                local row=newRow()
                for i,t in ipairs(list) do
                    local w=i<4 and .233 or .15
                    phoneKey(row,t,.15+(i-1)*.233,w,0,1,i==4)
                end
                if n==1 then
                    for j,t in ipairs({"+","-","*","/"}) do
                        -- altura em múltiplos da linha (3 linhas divididas em 4)
                        phoneKey(row,t,0,.15,(j-1)*.76,.76,true)
                    end
                end
            end
            fill({{"ABC",1.5,true,true},{",",1,true},{"!?#",1.3},{"0",2.4},{"=",1.3},{".",1,true},{"↵",1.5,true,true}})
        end
        applySize()
        mobileTitle.Text="📱  MOBILE MD [CHAT]"
        fit()
    end

    local function send(text)
        local key=names[text] or shifted[text] or text
        if not keyCodes[key] then
            -- sem tecla fisica: copia o simbolo
            if type(setclipboard)=="function" then pcall(setclipboard,text) end
            return
        end
        if not inputAvailable then return end
        if shifted[text] then pcall(keypress,keyCodes.LSHIFT) end
        pcall(keypress,keyCodes[key])
        task.delay(.07,function()
            pcall(keyrelease,keyCodes[key])
            if shifted[text] then pcall(keyrelease,keyCodes.LSHIFT) end
        end)
    end

    local function makeKey(row,text,weight,total,order)
        local b=Instance.new("TextButton")
        b.Size=UDim2.new(weight/total,-4,1,0); b.LayoutOrder=order
        local isMode=text=="Fn" or text=="?123" or text=="ABC" or text=="=\\<"
        local on=(text=="Fn" and fnEnabled) or (isMode and text~="Fn" and mode~="ABC")
        b.BackgroundColor3=on and (theme.SelectedKey or theme.Accent) or theme.Key
        b.Text=text; b.TextColor3=theme.KeyText; b.Font=Enum.Font.GothamBold
        b.TextSize=13; b.BorderSizePixel=0; b.AutoButtonColor=false
        b.BackgroundTransparency=mobileKeyboard:GetAttribute("KeyAlpha") or .04
        b.ZIndex=4; b.Parent=row; corner(b,7); stroke(b,theme.Border,1); pressFx(b)
        table.insert(mobileKeyboardButtons,b)
        b:SetAttribute("Key",text)

        if isMode then
            track(b.Activated:Connect(function()
                if text=="Fn" then fnEnabled=not fnEnabled
                elseif text=="ABC" then mode="ABC"
                elseif text=="?123" then mode="SYM1"; fnEnabled=false
                else mode="SYM2" end
                render()
            end))
        else
            track(b.InputBegan:Connect(function(i)
                if not isPress(i) then return end
                -- toque em cima de uma alça não aperta a tecla de baixo
                for _,h in ipairs(handles) do
                    local p,z=h.button.AbsolutePosition,h.button.AbsoluteSize
                    if h.button.Visible and i.Position.X>=p.X and i.Position.X<=p.X+z.X
                        and i.Position.Y>=p.Y and i.Position.Y<=p.Y+z.Y then return end
                end
                if captureKey and captureKey(text) then return end
                local key=names[text] or text
                if mode=="ABC" and keyCodes[key] then
                    -- segura a tecla enquanto o dedo estiver nela
                    if heldInputs[key] then return end
                    heldInputs[key]=i
                    if inputAvailable then pcall(keypress,keyCodes[key]) end
                else
                    send(text)
                end
            end))
        end
    end

    render=function()
        releaseAll()
        for _,r in ipairs(rows) do r:Destroy() end
        rows={}; table.clear(mobileKeyboardButtons)
        if phone then renderPhone(); return end

        local layout
        if mode=="ABC" then
            layout={
                {"Esc","1","2","3","4","5","6","7","8","9","0","Del"},
                {"Tab","Q","W","E","R","T","Y","U","I","O","P","Enter"},
                {"Caps","A","S","D","F","G","H","J","K","L","Clr"},
                {"Shift","Z","X","C","V","B","N","M","Ctrl","Alt"},
                {"Fn","?123","Space","←","↑","↓","→"},
            }
            if fnEnabled then
                table.insert(layout,1,{"F1","F2","F3","F4","F5","F6","F7","F8","F9","F10","F11","F12"})
            end
        elseif mode=="SYM1" then
            layout={
                {"1","2","3","4","5","6","7","8","9","Del"},
                {",","@","#","$","_","&","-","+","(",")"},
                {"/","*",'"',"'",":",";","!","?","Enter"},
                {"ABC","=\\<","Space","←","→"},
            }
        else
            layout={
                {"~","`","|","•","√","π","÷","×","§","Del"},
                {"Δ","£","¢","€","¥","^","°","=","{","}"},
                {"\\","%","©","®","™","✓","[","]","Enter"},
                {"ABC","?123","Space","←","→"},
            }
        end

        rowCount=#layout

        for n,items in ipairs(layout) do
            local row=Instance.new("Frame")
            row.Size=UDim2.new(1,-12,0,40); row.Position=UDim2.fromOffset(6,47+(n-1)*43)
            row.BackgroundTransparency=1; row.ZIndex=3; row.Parent=mobileKeyboard
            local list=Instance.new("UIListLayout")
            list.FillDirection=Enum.FillDirection.Horizontal
            list.HorizontalAlignment=Enum.HorizontalAlignment.Center
            list.SortOrder=Enum.SortOrder.LayoutOrder
            list.Padding=UDim.new(0,4); list.Parent=row
            table.insert(rows,row)
            local total=0
            for _,t in ipairs(items) do total=total+(wide[t] or 1) end
            for i,t in ipairs(items) do makeKey(row,t,wide[t] or 1,total,i) end
        end

        applySize()
        local tag=mode
        if mode=="ABC" and fnEnabled then tag="ABC + Fn" end
        mobileTitle.Text="⌨  PC MD ["..tag.."]"
        fit()
    end

    -- BOTÕES: chat, esticar para os lados, esticar para cima/baixo
    local function toolButton(x,symbol)
        local b=Instance.new("TextButton"); b.Name="KbTool"
        b.Size=UDim2.fromOffset(42,29); b.Position=UDim2.new(1,x,.5,-14.5)
        b.Text=symbol; b.Font=Enum.Font.GothamBlack; b.TextSize=18
        b.BorderSizePixel=0; b.ZIndex=5; b.AutoButtonColor=false; b.Parent=mobileTop; corner(b,7)
        return b
    end
    mobileTitle.Size=UDim2.new(1,-350,1,0); mobileTitle.TextTruncate=Enum.TextTruncate.AtEnd
    local chatButton=toolButton(-337,"")
    local sideButton=toolButton(-289,"< >")
    local tallButton=toolButton(-241,"^\nv")
    tallButton.TextSize=12; tallButton.LineHeight=.8

    -- ícone: quatro quadrados
    local iconParts={}
    for _,p in ipairs({{12,5},{22,5},{12,15},{22,15}}) do
        local f=Instance.new("Frame"); f.Position=UDim2.fromOffset(p[1],p[2]); f.Size=UDim2.fromOffset(8,8)
        f.BorderSizePixel=0; f.ZIndex=6; f.Parent=chatButton; corner(f,2)
        table.insert(iconParts,{f,"BackgroundColor3"})
    end

    local function handle(kind,symbol,position,size)
        local b=Instance.new("TextButton"); b.Name="KbTool"
        b.AnchorPoint=Vector2.new(.5,.5); b.Position=position; b.Size=size
        b.Text=symbol; b.Font=Enum.Font.GothamBlack; b.TextSize=20
        b.BorderSizePixel=0; b.ZIndex=9; b.Visible=false; b.AutoButtonColor=false
        b.Parent=mobileKeyboard; corner(b,8)
        table.insert(handles,{button=b,kind=kind})
    end
    handle("left","‹",UDim2.new(0,14,.5,0),UDim2.fromOffset(28,74))
    handle("right","›",UDim2.new(1,-14,.5,0),UDim2.fromOffset(28,74))
    handle("top","↑",UDim2.new(.5,0,0,50),UDim2.fromOffset(74,26))
    handle("bottom","↓",UDim2.new(.5,0,1,-14),UDim2.fromOffset(74,26))

    local drag
    for _,h in ipairs(handles) do
        track(h.button.InputBegan:Connect(function(i)
            if not isPress(i) then return end
            drag={input=i,kind=h.kind,start=i.Position,width=kbWidth,row=rowH,origin=mobileKeyboard.Position}
        end))
    end
    track(UIS.InputChanged:Connect(function(i)
        if not drag or not follows(i,drag.input) then return end
        local scale=mobileScale.Scale
        local d=i.Position-drag.start
        local o=drag.origin
        if drag.kind=="left" or drag.kind=="right" then
            local sign=drag.kind=="left" and -1 or 1
            local widest=math.max(650,Workspace.CurrentCamera.ViewportSize.X/scale)
            kbWidth=math.floor(math.clamp(drag.width+sign*d.X/scale,260,widest))
            if drag.kind=="left" then
                mobileKeyboard.Position=UDim2.new(o.X.Scale,o.X.Offset+(drag.width-kbWidth)*scale,o.Y.Scale,o.Y.Offset)
            end
        else
            local sign=drag.kind=="top" and -1 or 1
            local view=Workspace.CurrentCamera.ViewportSize
            local tallest=math.max(60,(view.Y/scale-50)/rowCount-3)
            rowH=math.floor(math.clamp(drag.row+sign*d.Y/scale/rowCount,14,tallest))
            if drag.kind=="top" then
                mobileKeyboard.Position=UDim2.new(o.X.Scale,o.X.Offset,o.Y.Scale,o.Y.Offset-(rowH-drag.row)*rowCount*scale)
            end
        end
        applySize()
    end))
    track(UIS.InputEnded:Connect(function(i)
        if drag and i==drag.input then drag=nil end
    end))

    local function toggleHandles(a,b)
        for _,h in ipairs(handles) do
            if h.kind==a or h.kind==b then h.button.Visible=not h.button.Visible end
        end
    end
    track(sideButton.Activated:Connect(function() toggleHandles("left","right") end))
    track(tallButton.Activated:Connect(function() toggleHandles("top","bottom") end))
    -- troca entre o teclado de PC e o de celular
    local keyboardWasOpen=false
    local function setPhone(on)
        if phone==on then return end
        phone=on
        if on then
            keyboardWasOpen=mobileKeyboard.Visible
            page,caps="ABC",false; shift=autoCap()
            render(); mobileKeyboard.Visible=true; board.Visible=false
        else
            chatBox=nil; render()
            mobileKeyboard.Visible=keyboardWasOpen; board.Visible=not keyboardWasOpen
        end
    end
    track(UIS.TextBoxFocused:Connect(function(box)
        if chatMode and not gx.native and onPhoneDevice() and boxes[box] then box:ReleaseFocus() end
    end))
    local function unlockBoxes()
        for box in pairs(boxes) do
            if onPhoneDevice() then pcall(function() box.TextEditable=true end) end
            local m=mirrors[box]
            if m then pcall(function() box.TextTransparency=m.alpha; m.label:Destroy() end) end
            mirrors[box]=nil
        end
    end
    gui.Destroying:Connect(unlockBoxes)
    track(chatButton.Activated:Connect(function()
        chatMode=not chatMode; dismissed=false
        if chatMode then
            showToast("Mobile keyboard ativo, utilize esse teclado para escrever no chat de bate papo do Roblox. No pc, apenas continue digitando pelo teclado físico que o virtual irá responder visualmente na tela.")
        else unlockBoxes(); setPhone(false) end
    end))

    -- observa a caixa de digitação do chat do Roblox
    local function isChatBox(box)
        local o=box
        while o and o~=game do
            if o.Name:lower():find("chat") then return true end
            o=o.Parent
        end
        return false
    end
    local function watchBox(box)
        pcall(function()
            if not box:IsA("TextBox") or boxes[box] or box:IsDescendantOf(gui) or not isChatBox(box) then return end
            boxes[box]=true
            -- o chat pode religar a caixa sozinho (ao enviar várias vezes): bloqueia de novo
            track(box:GetPropertyChangedSignal("TextEditable"):Connect(function()
                if chatMode and not gx.native and onPhoneDevice() and box.TextEditable then box.TextEditable=false end
            end))
            track(box.Focused:Connect(function()
                if not chatMode or gx.native then return end
                chatBox=box; dismissed=false
                -- fecha o teclado do próprio celular
                if onPhoneDevice() then box:ReleaseFocus(); task.defer(function() box:ReleaseFocus() end) end
                setPhone(true)
            end))
        end)
    end
    -- o chat novo pode ficar em outra tela: procura em todas as telas do jogo
    local function watchRoot(root)
        if not root then return end
        for _,o in ipairs(root:GetDescendants()) do watchBox(o) end
        track(root.DescendantAdded:Connect(watchBox))
    end
    task.spawn(function() pcall(function() watchRoot(game:GetService("CoreGui")) end) end)
    task.spawn(function()
        pcall(function()
            watchRoot(game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui",10))
        end)
    end)
    local function onScreen(o)
        if o.AbsoluteSize.X<40 or o.AbsoluteSize.Y<8 then return false end
        while o do
            if o:IsA("GuiObject") and not o.Visible then return false end
            if o:IsA("LayerCollector") then return o.Enabled end
            o=o.Parent
        end
        return false
    end
    -- mostra dentro da barra do chat o que está sendo escrito
    local function mirror(box)
        pcall(function()
            local m=mirrors[box]
            if not m then
                local label=Instance.new("TextLabel"); label.Name="MedalMirror"
                label.Size=UDim2.fromScale(1,1); label.BackgroundTransparency=1
                label.TextXAlignment=Enum.TextXAlignment.Left; label.ZIndex=box.ZIndex+5
                label.Parent=box
                m={label=label,alpha=box.TextTransparency}; mirrors[box]=m
            end
            local value=box.Text
            local show=value~="" and not box:IsFocused()
            local length=utf8.len(value) or 0
            local fit=math.max(10,math.floor(box.AbsoluteSize.X/9))
            if length>fit then value="…"..value:sub(utf8.offset(value,length-fit+1)) end
            m.label.Text=value; m.label.Visible=show
            m.label.TextColor3=box.TextColor3; m.label.TextSize=math.max(14,box.TextSize)
            m.label.FontFace=box.FontFace
            box.TextTransparency=show and 1 or m.alpha
        end)
    end
    -- chat aberto = teclado de celular; chat fechado = teclado de PC
    track(RunService.Heartbeat:Connect(function()
        if not chatMode then return end
        local open
        table.clear(openBoxes)
        for box in pairs(boxes) do
            if not box.Parent then boxes[box]=nil; mirrors[box]=nil
            else
                if onPhoneDevice() and not gx.native then
                    -- caixa não editável não abre o teclado do aparelho
                    box.TextEditable=false
                    if box:IsFocused() then box:ReleaseFocus() end
                end
                if onScreen(box) then open=box; table.insert(openBoxes,box); mirror(box) end
            end
        end
        if not open then dismissed=false; setPhone(false)
        elseif not dismissed then
            if not (chatBox and table.find(openBoxes,chatBox)) then chatBox=open end
            setPhone(true)
        end
    end))

    -- X e área de transferência
    do
        local function draw(parent,x,y,w,h,radius)
            local f=Instance.new("Frame"); f.Position=UDim2.fromOffset(x,y); f.Size=UDim2.fromOffset(w,h)
            f.BorderSizePixel=0; f.ZIndex=6; f.Parent=parent; corner(f,radius or 1)
            table.insert(iconParts,{f,"BackgroundColor3",parent}); return f
        end
        local close=toolButton(-97,"X"); close.TextSize=14
        local clip=toolButton(-289,"")
        gx.buttons={close,clip}
        -- ícone pequeno e centralizado, no mesmo tamanho dos outros
        local art=Instance.new("Frame"); art.AnchorPoint=Vector2.new(.5,.5); art.Position=UDim2.fromScale(.5,.5)
        art.Size=UDim2.fromOffset(12,16); art.BackgroundTransparency=1; art.ZIndex=6; art.Parent=clip
        local function bit(x,y,w,h)
            local f=draw(art,x,y,w,h,1); iconParts[#iconParts][3]=clip; return f
        end
        bit(0,2,2,14); bit(10,2,2,14); bit(0,14,12,2); bit(0,2,3,2); bit(9,2,3,2); bit(3,0,6,4)
        bit(3,7,6,1); bit(3,10,6,1)
        gx.clipButton=clip
        track(close.Activated:Connect(function() showMobileKeyboard(false) end))

        local board,history=nil,{}
        local function closeClip() if board then board:Destroy(); board=nil end end
        gx.clipOpen=function() return board~=nil end
        local function paste(value)
            if not phone or not chatBox or not chatBox.Parent then showToast("Abra o chat para colar."); return end
            local text=(chatBox.Text..value):gsub("[\r\n]+"," ")
            if (utf8.len(text) or 0)>200 then text=text:sub(1,(utf8.offset(text,201) or #text+1)-1) end
            setChatText(text)
            closeClip()
        end
        track(clip.Activated:Connect(function()
            if not onPhoneDevice() then showToast("Função disponível apenas para usuários mobile."); return end
            if board then closeClip(); return end
            if type(getclipboard)=="function" then
                local ok,value=pcall(getclipboard)
                if ok and type(value)=="string" and value~="" then
                    local old=table.find(history,value); if old then table.remove(history,old) end
                    table.insert(history,1,value); history[6]=nil
                end
            end
            board=Instance.new("Frame"); board.Name="KbTool"; board.Position=UDim2.fromOffset(6,46)
            board.Size=UDim2.new(1,-12,1,-52); board.BackgroundColor3=theme.Section; board.BorderSizePixel=0
            board.Active=true; board.ZIndex=14; board.Parent=mobileKeyboard; corner(board,8)
            local function item(class,y,height,value)
                local o=Instance.new(class); o.Position=UDim2.fromOffset(6,y); o.Size=UDim2.new(1,-12,0,height)
                o.BackgroundColor3=theme.Key; o.TextColor3=theme.KeyText; o.Font=Enum.Font.GothamMedium
                o.TextSize=12; o.Text=value; o.TextTruncate=Enum.TextTruncate.AtEnd; o.BorderSizePixel=0
                o.ZIndex=15; o.Parent=board; corner(o,7); return o
            end
            item("TextLabel",6,24,"Área de transferência").BackgroundTransparency=1
            for i,value in ipairs(history) do
                if i<=4 then
                    item("TextButton",4+i*32,28,value).Activated:Connect(function() paste(value) end)
                end
            end
            if #history==0 then
                -- o executor não lê a área de transferência: cola pelo próprio aparelho
                local input=item("TextBox",36,40,""); input.PlaceholderText="Segure aqui e toque em Colar"
                input.ClearTextOnFocus=false
                item("TextButton",82,30,"Enviar para o chat").Activated:Connect(function()
                    if input.Text~="" then paste(input.Text) end
                end)
            end
        end))
        track(RunService.Heartbeat:Connect(function()
            if board and (not phone or not mobileKeyboard.Visible) then closeClip() end
        end))
        -- volta o teclado ao estado de quando foi aberto pela primeira vez
        local home=mobileKeyboard.Position
        local reset=toolButton(-337,"↺")
        table.insert(gx.buttons,reset)
        track(reset.Activated:Connect(function()
            closeClip(); closePopup()
            for _,h in ipairs(handles) do h.button.Visible=false end
            chatMode=false; dismissed=false; unlockBoxes(); setPhone(false)
            kbWidth,rowH,userScale=650,40,1
            mode,fnEnabled,page,shift,caps="ABC",false,"ABC",false,false
            mobileKeyboard.Position=home
            mobileKeyboard.Visible=true
            render(); fit()
        end))
        -- posição dos botões: encolhem quando o teclado fica estreito
        track(RunService.RenderStepped:Connect(function()
            if not mobileKeyboard.Visible then return end
            clip.Visible=phone
            local list={grip,close,tallButton,sideButton,chatButton,reset}
            if phone then table.insert(list,clip) end
            local step=math.min(48,(kbWidth-6)/#list)
            for i,b in ipairs(list) do
                b.Size=UDim2.fromOffset(math.min(42,step-4),29)
                b.Position=UDim2.new(1,-1-i*step,.5,-14.5)
            end
        end))
    end

    -- cores acompanham o tema (inclusive o RGB)
    track(RunService.RenderStepped:Connect(function()
        if not mobileKeyboard.Visible then return end
        local accent=(specialEnabled and specialMode=="RGB") and specialColor(0) or theme.Accent
        local function symbolOn(c) return (c.R*.299+c.G*.587+c.B*.114)>.72 and Color3.fromRGB(20,20,25) or Color3.new(1,1,1) end
        for _,b in ipairs({chatButton,sideButton,tallButton,table.unpack(gx.buttons)}) do
            local active=(b==chatButton and chatMode) or (b==gx.clipButton and gx.clipOpen())
            for _,h in ipairs(handles) do
                local side=h.kind=="left" or h.kind=="right"
                if h.button.Visible and b==(side and sideButton or tallButton) then active=true end
            end
            local bg=active and accent or theme.Key
            b.BackgroundColor3=bg; b.TextColor3=symbolOn(bg)
        end
        for _,v in ipairs(keyIcons) do
            v.part[v.prop or "BackgroundColor3"]=(v.kind=="⇧" and shift) and accent or v.key.TextColor3
        end
        for _,v in ipairs(iconParts) do v[1][v[2]]=symbolOn((v[3] or chatButton).BackgroundColor3) end
        for _,h in ipairs(handles) do h.button.BackgroundColor3=accent; h.button.TextColor3=symbolOn(accent) end
    end))

    local physical={Space="SPACE",Return="ENTER",KeypadEnter="ENTER",Backspace="BACKSPACE",Delete="DEL",Escape="ESC",
        Tab="TAB",CapsLock="CAPS",LeftShift="SHIFT",RightShift="SHIFT",LeftControl="CTRL",RightControl="CTRL",
        LeftAlt="ALT",RightAlt="ALT",Up="↑",Down="↓",Left="←",Right="→",
        Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9",
        Comma=",",Period=".",Semicolon=";",Quote="'",Slash="/",BackSlash="\\",Minus="-",Equals="=",
        LeftBracket="[",RightBracket="]",Backquote="`"}
    local aliases={["⌫"]="BACKSPACE",CLR="BACKSPACE",["↵"]="ENTER",["⇧"]="SHIFT",["␣"]="SPACE"}
    local lit={}
    track(UIS.InputBegan:Connect(function(i)
        if i.UserInputType~=Enum.UserInputType.Keyboard or not mobileKeyboard.Visible then return end
        local name=physical[i.KeyCode.Name] or i.KeyCode.Name:upper()
        for _,b in ipairs(mobileKeyboardButtons) do
            local key=(b:GetAttribute("Key") or ""):upper()
            if (aliases[key] or key)==name and not lit[b] then
                lit[b]={code=i.KeyCode,color=b.BackgroundColor3}
                b.BackgroundColor3=theme.SelectedKey or theme.Accent
            end
        end
    end))
    track(UIS.InputEnded:Connect(function(i)
        if i.UserInputType~=Enum.UserInputType.Keyboard then return end
        for b,v in pairs(lit) do
            if v.code==i.KeyCode then
                if b.Parent then b.BackgroundColor3=v.color end
                lit[b]=nil
            end
        end
    end))

    showMobileKeyboard=function(visible)
        phone,chatBox,dismissed=false,nil,not visible
        releaseAll()
        if visible then render() end
        mobileKeyboard.Visible=visible
        board.Visible=not visible
    end

    render()
end
setupKeyboard()

--==================================================
-- WALLPAPER DE CADA TEMA (desenhado pelo script)
--==================================================
local wallAnims={}
track(RunService.RenderStepped:Connect(function()
    local now=os.clock()
    for wall,list in pairs(wallAnims) do
        if not wall.Parent then wallAnims[wall]=nil
        elseif wall.Parent.Visible then
            for _,step in ipairs(list) do step(now) end
        end
    end
end))
-- 100 fundos unicos: 10 formas x 10 movimentos
local function paintWallpaper(panel,name,z,radius)
    local old=panel:FindFirstChild("Wallpaper")
    if old then old:Destroy() end
    local index=table.find(themeNames,name) or 1
    local shapeId=(index-1)%10+1
    local motion=math.floor((index-1)/10)%10+1
    local rand=Random.new(index*7919)
    local t=themes[name]
    local wall=Instance.new("Frame"); wall.Name="Wallpaper"; wall.Size=UDim2.fromScale(1,1)
    wall.BackgroundColor3=Color3.new(1,1,1); wall.BorderSizePixel=0; wall.ZIndex=z
    corner(wall,radius)
    local g=Instance.new("UIGradient")
    g.Color=ColorSequence.new(t.Panel,t.Panel:Lerp(t.Accent,.38))
    g.Rotation=(index*47)%360; g.Parent=wall
    local anims={}
    local baseRot=g.Rotation
    table.insert(anims,function(now) g.Rotation=baseRot+math.sin(now*.3)*35 end)

    local effect=(shapeId-1+motion-1)%10+1
    local parts={}
    local function part(parent,x,y,w,h,round,alpha,outline)
        local f=Instance.new("Frame")
        f.Position=UDim2.fromScale(x,y); f.Size=UDim2.fromScale(w,h)
        f.BackgroundColor3=t.Accent; f.BackgroundTransparency=outline and 1 or alpha
        f.BorderSizePixel=0; f.ZIndex=z; f.Parent=parent
        if round then local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(1,0); c.Parent=f end
        local e
        if outline then e=stroke(f,t.Accent,2); e.Transparency=alpha end
        table.insert(parts,{f=f,e=e,alpha=alpha})
    end
    local function makeShape(size,alpha)
        local h=Instance.new("Frame"); h.Size=UDim2.fromOffset(size,size)
        h.BackgroundTransparency=1; h.BorderSizePixel=0; h.ZIndex=z; h.Parent=wall
        if shapeId==1 then part(h,0,0,1,1,true,alpha)                  -- bola
        elseif shapeId==2 then part(h,0,0,1,1,true,alpha,true)         -- anel
        elseif shapeId==3 then part(h,0,0,1,1,false,alpha)             -- quadrado
        elseif shapeId==4 then part(h,0,0,1,1,false,alpha,true)        -- moldura
        elseif shapeId==5 then                                         -- cruz
            part(h,.38,0,.24,1,false,alpha); part(h,0,.38,.38,.24,false,alpha); part(h,.62,.38,.38,.24,false,alpha)
        elseif shapeId==6 then part(h,0,.4,1,.2,true,alpha)            -- traco deitado
        elseif shapeId==7 then part(h,.4,0,.2,1,true,alpha)            -- traco em pe
        elseif shapeId==8 then                                         -- igual
            part(h,0,.2,1,.18,true,alpha); part(h,0,.62,1,.18,true,alpha)
        elseif shapeId==9 then                                         -- alvo
            part(h,0,0,1,1,true,alpha,true); part(h,.35,.35,.3,.3,true,alpha)
        else                                                           -- quatro pontos
            for _,p in ipairs({{.33,0},{0,.33},{.66,.33},{.33,.66}}) do part(h,p[1],p[2],.34,.34,true,alpha) end
        end
        return h
    end

    local count=24
    for n=0,count-1 do
        local size=rand:NextInteger(10,30)
        local first=#parts+1
        local obj=makeShape(size,rand:NextNumber(.45,.75))
        local last=#parts
        local rx,ry=rand:NextNumber(),rand:NextNumber()
        local sp=rand:NextNumber(.6,1.4)
        local f=n/count
        local function place(now)
            local u,v
            if motion==1 then u=rx+math.sin(now*sp+n)*.03; v=(ry-now*.07*sp)%1          -- subindo
            elseif motion==2 then u=rx; v=(ry+now*.16*sp)%1                             -- chuva
            elseif motion==3 then u=(rx+now*.05*(1+n%3))%1; v=(n%6)/5                   -- faixas correndo
            elseif motion==4 then u=(n%8)/7; v=math.floor(n/8)/2+math.sin(now*2-n%8*.7)*.16 -- grade em onda
            elseif motion==5 then u=(f+now*.04)%1; v=.5+math.sin(u*12+now+(n%2)*3.14)*.4 -- serpentes
            elseif motion==6 then                                                       -- orbitas
                local r=.18+(n%3)*.15; local ang=f*18.85+now*(.3+(n%3)*.2)
                u=.5+math.cos(ang)*r; v=.5+math.sin(ang)*r
            elseif motion==7 then                                                       -- espiral
                local r=.05+f*.45; local ang=f*16+now*.6
                u=.5+math.cos(ang)*r; v=.5+math.sin(ang)*r
            elseif motion==8 then                                                       -- quicando
                u=math.abs((rx*2+now*.11*sp)%2-1); v=math.abs((ry*2+now*.19*sp)%2-1)
            elseif motion==9 then u=(f*3+now*.07)%1; v=(f*5+now*.07)%1                  -- diagonal
            else                                                                        -- explosao
                local p=(f+now*.18)%1; local ang=n*2.4
                u=.5+math.cos(ang)*p*.5; v=.5+math.sin(ang)*p*.5
            end
            u=math.clamp(u,0,1); v=math.clamp(v,0,1)
            obj.Position=UDim2.new(u,-size*u,v,-size*v)
        end
        place(0)
        table.insert(anims,place)
        local function fade(amount)
            for i=first,last do
                local p=parts[i]
                local a=math.clamp(p.alpha+amount,0,1)
                if p.e then p.e.Transparency=a else p.f.BackgroundTransparency=a end
            end
        end
        local function resize(a,b) obj.Size=UDim2.fromOffset(size*a,size*b) end
        table.insert(anims,function(now)
            if effect==1 then local k=1+math.sin(now*3+n)*.35; resize(k,k)              -- pulsar
            elseif effect==2 then fade(math.sin(now*5+n*1.7)*.4)                        -- piscar
            elseif effect==3 then local k=1+math.max(0,math.sin(now*4))^8*.8; resize(k,k) -- batida
            elseif effect==4 then resize(1+math.abs(math.sin(now*2+n))*.9,1)            -- esticar lado
            elseif effect==5 then resize(1,1+math.abs(math.sin(now*2+n))*.9)            -- esticar altura
            elseif effect==6 then obj.Rotation=(now*60*sp+n*15)%360                     -- girar
            elseif effect==7 then                                                       -- cintilar cor
                local c=t.Accent:Lerp(t.Text,(math.sin(now*2+n*.5)+1)/2)
                for i=first,last do local p=parts[i]; p.f.BackgroundColor3=c; if p.e then p.e.Color=c end end
            elseif effect==8 then local k=.4+((now*.4+f)%1); resize(k,k); fade(((now*.4+f)%1-.5)*.6) -- crescer
            elseif effect==9 then obj.Rotation=math.sin(now*9+n)*30                     -- tremer
            else fade(((now*8-n)%24<4) and -.4 or .15) end                              -- luz correndo
        end)
    end
    wall.Parent=panel
    wallAnims[wall]=anims
end

-- fundo exclusivo do Special Edition, com as cores do RGB dele
local specialPalette,specialStep={},0
function specialColor(offset)
    local total=#specialPalette
    if total==0 then return theme.Accent end
    local pos=(specialStep+offset)%total
    local base=math.floor(pos)
    return specialPalette[base+1]:Lerp(specialPalette[(base+1)%total+1],pos-base)
end
local function paintSpecialWallpaper(panel,z,radius)
    local old=panel:FindFirstChild("Wallpaper")
    if old then old:Destroy() end
    local wall=Instance.new("Frame"); wall.Name="Wallpaper"; wall.Size=UDim2.fromScale(1,1)
    wall.BackgroundColor3=rgb(7,7,11); wall.BorderSizePixel=0; wall.ZIndex=z; corner(wall,radius)
    local anims={}
    local function part(x,y,w,h,alpha)
        local f=Instance.new("Frame"); f.Position=UDim2.fromScale(x,y); f.Size=UDim2.new(w,0,h,0)
        f.BackgroundColor3=Color3.new(1,1,1); f.BackgroundTransparency=alpha
        f.BorderSizePixel=0; f.ZIndex=z; f.Parent=wall
        return f
    end
    -- grade discreta de circuito
    for i=1,11 do part(i/12,0,0,1,.95).Size=UDim2.new(0,1,1,0) end
    for i=1,5 do part(0,i/6,1,0,.95).Size=UDim2.new(1,0,0,1) end
    -- pulsos de luz correndo pela grade, com rastro
    local function pulse(i,vertical,line,speed)
        local f=part(0,0,0,0,.2)
        f.Size=vertical and UDim2.new(0,2,.28,0) or UDim2.new(.16,0,0,2)
        local g=Instance.new("UIGradient"); g.Rotation=vertical and 90 or 0
        g.Transparency=NumberSequence.new(1,0); g.Parent=f
        table.insert(anims,function(now)
            local p=(now*speed+i*.23)%1
            f.BackgroundColor3=specialColor(i*9)
            f.Position=vertical and UDim2.fromScale(line,p*.72) or UDim2.fromScale(p*.84,line)
        end)
    end
    for i=1,5 do pulse(i,false,i/6,.09+i*.012) end
    for i=1,5 do pulse(i+5,true,(i*2)/12,.07+i*.01) end
    -- brilho baixo respirando na parte de baixo
    local glow=part(0,.55,1,.45,0)
    local fade=Instance.new("UIGradient"); fade.Rotation=90; fade.Parent=glow
    fade.Transparency=NumberSequence.new(1,.72)
    table.insert(anims,function(now)
        glow.BackgroundColor3=specialColor(0)
        fade.Offset=Vector2.new(0,math.sin(now*.8)*.12)
    end)
    wall.Parent=panel
    wallAnims[wall]=anims
end

-- fundos do menu, do teclado PC MD e do painel secreto
local picker,stylePicker
local paintThemed
local function refreshWalls()
    for _,info in ipairs({{main,11},{mobileKeyboard,10},{picker,11}}) do
        if not info[1] then break end
        local panel,radius=info[1],info[2]
        local old=panel:FindFirstChild("Wallpaper")
        if old then old:Destroy() end
        if wallsOn or (specialEnabled and specialMode~="RGB") then
            if not specialEnabled then paintWallpaper(panel,currentThemeName,panel.ZIndex,radius)
            elseif specialMode=="RGB" then paintSpecialWallpaper(panel,panel.ZIndex,radius)
            else paintThemed(panel,panel.ZIndex,radius,specialMode) end
        end
    end
    for _,col in ipairs({selectCol,controlCol,themeCol}) do col.BackgroundTransparency=(specialEnabled and (specialMode~="RGB" or wallsOn)) and .65 or (wallsOn and .3 or 0) end
    local alpha=(specialEnabled and (specialMode~="RGB" or wallsOn)) and .6 or (wallsOn and .16 or 0)
    mobileKeyboard:SetAttribute("KeyAlpha",alpha)
    for _,b in ipairs(mobileKeyboardButtons) do b.BackgroundTransparency=alpha end
end

--==================================================
-- APLICACAO DE TEMA
--==================================================
local function applyTheme(name)
    if not themes[name] then return end
    theme=themes[name]; currentThemeName=name
    main.BackgroundColor3=theme.Panel; mainStroke.Color=theme.Border
    header.BackgroundColor3=theme.Section; header.TextColor3=theme.Accent
    selectCol.BackgroundColor3=theme.Section; controlCol.BackgroundColor3=theme.Section; themeCol.BackgroundColor3=theme.Section
    for _,col in ipairs({selectCol,controlCol,themeCol}) do
        for _,obj in ipairs(col:GetChildren()) do if obj:IsA("TextLabel") then obj.TextColor3=theme.Accent end end
    end
    for k,b in pairs(selectionButtons) do
        b.BackgroundColor3=selected[k] and (theme.SelectedKey or theme.Accent) or theme.Key
        b.TextColor3=theme.KeyText
    end
    for _,b in ipairs({all,none,edit,minus,plus,opacityButton,reset,special,hide,randomButton}) do
        b.BackgroundColor3=theme.Key; b.TextColor3=theme.KeyText
    end
    edit.BackgroundColor3=editing and (theme.Active or theme.Accent) or theme.Key
    sizeLabel.TextColor3=theme.Accent
    for _,obj in pairs(keyObjects) do
        obj.BackgroundColor3=theme.Key; obj.TextColor3=theme.KeyText; obj.BackgroundTransparency=opacity
        for _,child in ipairs(obj:GetChildren()) do if child:IsA("UIStroke") then child.Color=theme.Border end end
    end
    themeScroll.ScrollBarImageColor3=theme.Accent
    for n,b in pairs(themeButtons) do
        local sample=themes[n].Accent
        if n=="WHITE" then sample=rgb(225,229,237) elseif n=="BLACK" then sample=rgb(48,48,48) end
        b.BackgroundColor3=sample; b.TextColor3=readableText(sample)
        local outline=themeButtonStrokes[n]
        if n==name then outline.Color=theme.Border; outline.Thickness=2; outline.Transparency=0 else outline.Transparency=1 end
    end
    reopen.BackgroundColor3=theme.MenuButton or theme.Accent
    reopen.BackgroundTransparency=.20
    buttonGradient.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,theme.Accent:Lerp(Color3.new(0,0,0),.30)),
        ColorSequenceKeypoint.new(.50,theme.Accent),
        ColorSequenceKeypoint.new(1,theme.Accent:Lerp(Color3.new(1,1,1),.24))
    })
    reopenStroke.Color=theme.Accent
    orbitStroke.Color=theme.Accent:Lerp(Color3.new(1,1,1),.28)
    orbitDotStroke.Color=theme.Accent
    mobileKeyboard.BackgroundColor3=theme.Panel
    mobileStroke.Color=theme.Border
    if picker then picker.BackgroundColor3=theme.Panel end
    if stylePicker then stylePicker() end
    mobileTop.BackgroundColor3=theme.Section
    mobileTitle.TextColor3=theme.Text
    mobileGrip.BackgroundColor3=theme.Accent
    mobileGrip.TextColor3=readableText(theme.Accent)
    refreshWalls()
    wallButton.BackgroundColor3=theme.Key; wallButton.TextColor3=theme.KeyText
    for _,b in ipairs(mobileKeyboardButtons) do
        b.BackgroundColor3=theme.Key
        b.TextColor3=theme.KeyText
        for _,child in ipairs(b:GetChildren()) do
            if child:IsA("UIStroke") then child.Color=theme.Border end
        end
    end
    reopenLetter.TextColor3=theme.MenuButtonText or theme.KeyText or Color3.new(1,1,1)
end

--==================================================
-- SPECIAL EDITION: CICLO RGB PELA PALETA DOS 100 TEMAS
--==================================================
-- correntes em X com cadeado no botao ANIMATION
local function setAnimationLock(target,locked)
    local old=target:FindFirstChild("Chains")
    if old then old:Destroy() end
    if not locked then return end
    local z=target.ZIndex+1
    local holder=Instance.new("Frame"); holder.Name="Chains"; holder.Size=UDim2.fromScale(1,1)
    holder.BackgroundTransparency=1; holder.ZIndex=z; holder.Parent=target
    local function piece(x,y,w,h,color,alpha,round,zz)
        local f=Instance.new("Frame"); f.AnchorPoint=Vector2.new(.5,.5)
        f.Position=UDim2.fromScale(x,y); f.Size=UDim2.fromOffset(w,h)
        f.BackgroundColor3=color; f.BackgroundTransparency=alpha; f.BorderSizePixel=0
        f.ZIndex=zz; f.Parent=holder; corner(f,round); return f
    end
    for _,dir in ipairs({1,-1}) do
        for i=0,8 do
            local p=i/8
            local link=piece(.04+p*.92,dir==1 and (.08+p*.84) or (.92-p*.84),12,6,rgb(0,0,0),1,3,z)
            link.Rotation=17*dir
            stroke(link,i%2==0 and rgb(220,225,232) or rgb(140,148,160),1.6)
        end
    end
    local shackle=piece(.5,.36,9,11,rgb(0,0,0),1,5,z+1)
    stroke(shackle,rgb(210,216,226),2)
    local body=piece(.5,.62,15,12,rgb(196,202,212),0,3,z+2)
    stroke(body,rgb(105,112,125),1)
    piece(.5,.62,3,5,rgb(45,50,60),0,2,z+3)
end

-- aviso no topo da tela, nas cores do tema MEDAL
function showToast(message)
    local old=gui:FindFirstChild("MedalToast")
    if old then old:Destroy() end
    local m=theme
    if specialEnabled and specialMode=="RGB" then
        m={Panel=rgb(14,14,20),Accent=specialColor(0),Border=specialColor(0),Text=Color3.new(1,1,1)}
    end
    local toast=Instance.new("Frame"); toast.Name="MedalToast"; toast.AnchorPoint=Vector2.new(.5,0)
    local long=message~=nil and #message>110
    local tall,stay=long and 140 or 88,long and 7 or 3.5
    toast.Size=UDim2.fromOffset(340,tall); toast.Position=UDim2.new(.5,0,0,-tall-2)
    toast.BackgroundColor3=m.Panel; toast.BackgroundTransparency=.04; toast.BorderSizePixel=0
    toast.ZIndex=200; toast.Parent=gui; corner(toast,14); stroke(toast,m.Border,1.5)
    local icon=Instance.new("TextLabel"); icon.Size=UDim2.fromOffset(46,46); icon.Position=UDim2.fromOffset(14,13)
    icon.BackgroundColor3=m.Accent; icon.Text="M"; icon.TextColor3=readableText(m.Accent)
    icon.Font=Enum.Font.GothamBlack; icon.TextSize=26; icon.ZIndex=201; icon.Parent=toast; corner(icon,10)
    local function line(text,y,h,size,color,font)
        local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,-84,0,h); l.Position=UDim2.fromOffset(72,y)
        l.BackgroundTransparency=1; l.Text=text; l.TextColor3=color; l.Font=font; l.TextSize=size
        l.TextWrapped=true; l.TextXAlignment=Enum.TextXAlignment.Left; l.ZIndex=201; l.Parent=toast
    end
    line("MEDAL  •  AVISO",9,16,11,m.Accent,Enum.Font.GothamBold)
    line(message or "Você não pode usar esse recurso em special edition.",27,tall-40,12,m.Text,Enum.Font.GothamBold)
    local timeBar=Instance.new("Frame"); timeBar.Size=UDim2.new(1,-28,0,3); timeBar.Position=UDim2.new(0,14,1,-6)
    timeBar.BackgroundColor3=m.Accent; timeBar.BorderSizePixel=0; timeBar.ZIndex=201; timeBar.Parent=toast; corner(timeBar,2)
    tween(toast,.3,{Position=UDim2.new(.5,0,0,40)})
    tween(timeBar,stay,{Size=UDim2.new(0,0,0,3)},Enum.EasingStyle.Linear)
    task.delay(stay+.1,function()
        if not toast.Parent then return end
        tween(toast,.3,{Position=UDim2.new(.5,0,0,-tall-2)}).Completed:Wait()
        toast:Destroy()
    end)
end

local specialSaved={}
local rgbEdges={}
local function styleCover(bg,accent,light,text)
    specialCover.BackgroundColor3=bg; coverStroke.Color=accent; shackleStroke.Color=light
    lockBody.BackgroundColor3=accent
    local edge=lockBody:FindFirstChildWhichIsA("UIStroke")
    if edge then edge.Color=light end
    lockHole.BackgroundColor3=bg; lockStem.BackgroundColor3=bg
    coverTitle.TextColor3=text; coverSub.TextColor3=accent
end
local function stopSpecial()
    if specialConnection then specialConnection:Disconnect(); specialConnection=nil end
    specialEnabled=false; special.Text="SURPRISE GIFT: OFF"
    specialCover.Visible=false
    setAnimationLock(wallButton,false); setAnimationLock(randomButton,false)
    wallButton.Text=wallsOn and "ANIMATION: ON" or "ANIMATION: OFF"
    for _,e in ipairs(specialSaved) do
        for prop,value in pairs(e.old) do e.object[prop]=value end
    end
    specialSaved={}
    for _,edge in ipairs(rgbEdges) do edge:Destroy() end
    rgbEdges={}
    styleCover(rgb(7,8,13),rgb(115,82,190),rgb(205,185,255),rgb(225,210,255))
    refresh()
    applyTheme(previousTheme)
end
local function buildPalette()
    local colorful,neutral={},{}
    for _,n in ipairs(themeNames) do
        for _,c in ipairs({themes[n].Accent,themes[n].Border}) do
            local h,sat=c:ToHSV()
            local lum=c.R*.299+c.G*.587+c.B*.114
            if lum<.45 then c=c:Lerp(Color3.new(1,1,1),(.45-lum)/(1-lum)) end
            table.insert(sat<.2 and neutral or colorful,{key=sat<.2 and lum or h,color=c})
        end
    end
    local function byKey(a,b) return a.key<b.key end
    table.sort(colorful,byKey); table.sort(neutral,byKey)
    -- junta cores vizinhas em 24 tons para as transicoes combinarem
    local palette={}
    local size=#colorful/24
    for g=0,23 do
        local r,gr,b,count=0,0,0,0
        for i=math.floor(g*size)+1,math.floor((g+1)*size) do
            local c=colorful[i].color
            r,gr,b,count=r+c.R,gr+c.G,b+c.B,count+1
        end
        if count>0 then
            local h,sat,val=Color3.new(r/count,gr/count,b/count):ToHSV()
            table.insert(palette,Color3.fromHSV(h,math.clamp(sat,.55,.75),math.max(val,.92)))
        end
    end
    return palette
end
-- objetos pintados pelo Special Edition (guarda o original para restaurar)
local function inside(o,name)
    return o.Name==name or o:FindFirstAncestor(name)~=nil
end
local function collectSpecial()
    local function skip(o)
        return inside(o,"Wallpaper") or inside(o,"RGBOption") or inside(o,"Roulette") or inside(o,"Profile")
            or inside(o,"SpecialEditionCover") or inside(o,"MedalButton") or inside(o,"KbTool")
            or o.Name:sub(1,4)=="Key_" or (o.Parent and o.Parent.Name:sub(1,4)=="Key_")
    end
    for _,o in ipairs(gui:GetDescendants()) do
        if o:IsA("TextButton") and o.BackgroundTransparency<1 and not skip(o)
            and not o:FindFirstChildWhichIsA("UIStroke") then
            table.insert(rgbEdges,stroke(o,theme.Accent,1.4))
        end
    end
    local objects={}
    for _,o in ipairs(gui:GetDescendants()) do
        if not skip(o) then
            if o:IsA("UIStroke") then table.insert(objects,{object=o,kind="stroke"})
            elseif o:IsA("TextButton") then table.insert(objects,{object=o,kind="button"})
            elseif o:IsA("TextLabel") then table.insert(objects,{object=o,kind="label"})
            elseif o:IsA("Frame") and o.BackgroundTransparency<1 then table.insert(objects,{object=o,kind="panel"}) end
        end
    end
    local props={stroke={"Color","Thickness","Transparency"},button={"BackgroundColor3","TextColor3","BackgroundTransparency","TextStrokeColor3","TextStrokeTransparency"},
        label={"TextColor3"},panel={"BackgroundColor3"}}
    for _,e in ipairs(objects) do
        e.old={}
        for _,prop in ipairs(props[e.kind]) do e.old[prop]=e.object[prop] end
    end
    specialSaved=objects
    return objects
end

local function shadesOf(name)
    local white,black=Color3.new(1,1,1),Color3.new(0,0,0)
    if name=="CUTE" then return {rgb(255,228,240),rgb(255,110,175),rgb(255,190,220),rgb(232,120,214),rgb(255,145,170)} end
    local a=themes[name].Accent
    return {a,a:Lerp(white,.45),a:Lerp(black,.25),a:Lerp(white,.7)}
end
local function sample(list,pos)
    pos=pos%#list
    local base=math.floor(pos)
    local f=pos-base
    return list[base+1]:Lerp(list[(base+1)%#list+1],f*f*(3-2*f))
end

-- RGB antigo (V18.3): destaque de cada tema, na ordem da lista
local function oldPalette()
    local list={}
    for _,n in ipairs(themeNames) do table.insert(list,themes[n].Accent) end
    return list
end
local function oldColor(list,pos)
    local total=#list
    local base=math.floor(pos)
    local index=(base%total)+1
    local nextIndex=(index%total)+1
    return list[index]:Lerp(list[nextIndex],pos-base)
end

local function startEngine(mode)
    if customRemove then customRemove() end
    previousTheme=currentThemeName; specialEnabled=true; specialMode=mode
    special.Text="SURPRISE GIFT: ON"; specialCover.Visible=true
    local isRGB=mode=="RGB"
    local palette=isRGB and oldPalette() or shadesOf(mode)
    if isRGB then
        wallsOn=true; wallButton.Text="ANIMATION: ON"
        specialPalette=palette; refreshWalls()
    else applyTheme(mode) end
    local objects=collectSpecial()
    local white,black=Color3.new(1,1,1),Color3.new(0,0,0)
    local cute,duo=mode=="CUTE",mode=="PINK NIGHT"
    local pink,night=rgb(255,150,202),rgb(10,5,11)

    -- PINK NIGHT: fundos divididos ao meio
    if duo then
        for _,f in ipairs({main,mobileKeyboard,picker,controlCol,mobileTop}) do
            local g=Instance.new("UIGradient")
            g.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,night),ColorSequenceKeypoint.new(.499,night),
                ColorSequenceKeypoint.new(.5,pink),ColorSequenceKeypoint.new(1,pink)})
            g.Parent=f
            table.insert(rgbEdges,g)
        end
    end
    local split={[main]=true,[mobileKeyboard]=true,[picker]=true,[controlCol]=true,[mobileTop]=true}
    local function rightSide(o)
        local root=(inside(o,"MainPanel") and main) or (inside(o,"MobileVirtualKeyboard") and mobileKeyboard)
            or (inside(o,"SpecialPicker") and picker)
        if not root then return false end
        return o.AbsolutePosition.X+o.AbsoluteSize.X/2>root.AbsolutePosition.X+root.AbsoluteSize.X/2+4
    end

    setAnimationLock(wallButton,not isRGB); setAnimationLock(randomButton,true)
    if not isRGB then wallButton.Text="ANIMATION: ON" end
    local clock=0
    specialConnection=RunService.RenderStepped:Connect(function(dt)
        clock=clock+dt
        -- estilo RGB em todos os temas; Cute fica claro e Pink Night fica dividido
        local total=#palette
        local step=(clock*(isRGB and 1.35 or .9))%total
        if isRGB then specialStep=step end
        local cuteText,cuteEdge=rgb(92,22,58),rgb(232,84,148)
        local function glassButton(o,c,dark,right)
            local bg,txt,shadow=c:Lerp(black,dark),c,black
            if cute then bg,txt,shadow=c:Lerp(white,.35),cuteText,white
            elseif duo then
                if right then bg,txt,shadow=c:Lerp(white,.5),night,white
                else bg,txt=night:Lerp(c,.15),c:Lerp(white,.2) end
            end
            o.BackgroundColor3=bg; o.TextColor3=txt
            o.BackgroundTransparency=(not isRGB or wallsOn) and .6 or 0
            o.TextStrokeColor3=shadow; o.TextStrokeTransparency=.55
        end
        local function edgeColor(c,owner)
            if cute then return cuteEdge:Lerp(c,.5) end
            if duo and owner and owner:IsA("GuiObject") and rightSide(owner) then return night:Lerp(c,.25) end
            return c
        end
        for i,e in ipairs(objects) do
            local o=e.object
            if o and o.Parent then
                local c=oldColor(palette,step+(i-1)*.12)
                if e.kind=="stroke" then o.Color=edgeColor(c,o.Parent); o.Thickness=cute and 2.2 or 1.6; o.Transparency=.05
                elseif e.kind=="button" then glassButton(o,c,.78,duo and rightSide(o))
                elseif e.kind=="label" then
                    if cute then o.TextColor3=rgb(140,30,84)
                    elseif duo and rightSide(o) then o.TextColor3=night
                    else o.TextColor3=c end
                else
                    local root=o==main or o==mobileKeyboard or o==picker
                    if duo then o.BackgroundColor3=split[o] and white or (rightSide(o) and pink or night)
                    elseif cute then o.BackgroundColor3=white:Lerp(c,root and .55 or .3)
                    else o.BackgroundColor3=c:Lerp(black,isRGB and .9 or .84) end
                end
            end
        end
        for i,k in ipairs(keys) do
            local o=keyObjects[k]
            if o and o.Parent then
                local c=oldColor(palette,step+(i-1)*.22)
                glassButton(o,c,.72,false)
                if not cute then o.TextColor3=c:Lerp(white,.2) end
                for _,child in ipairs(o:GetChildren()) do
                    if child:IsA("UIStroke") then child.Color=edgeColor(c); child.Thickness=2; child.Transparency=0 end
                end
            end
        end
        for i,o in ipairs(mobileKeyboardButtons) do
            local c=oldColor(palette,step+(i-1)*.22)
            local right=duo and rightSide(o)
            glassButton(o,c,.72,right)
            if not cute and not right then o.TextColor3=white end
            local edge=o:FindFirstChildWhichIsA("UIStroke")
            if edge then edge.Color=edgeColor(c,o) end
        end
        local c=oldColor(palette,step)
        themeScroll.ScrollBarImageColor3=c
        reopenStroke.Color=c; orbitStroke.Color=c; reopen.BackgroundColor3=c:Lerp(black,.35)
        if cute then styleCover(rgb(255,228,240),c:Lerp(rgb(220,60,130),.5),c,rgb(150,40,92))
        else styleCover(c:Lerp(black,.9),c,c:Lerp(white,.4),c) end
    end)
end

--==================================================
-- TEMAS ESPECIAIS: CUTE + 8, CADA UM COM RGB DE UMA COR E WALLPAPER PROPRIO
--==================================================
do
    local dark=makeCustomTheme
    themes.CUTE={Panel=rgb(255,218,234),Section=rgb(255,240,247),Key=rgb(255,250,252),Accent=rgb(214,62,124),SelectedKey=rgb(255,186,214),Active=rgb(255,170,204),Text=rgb(104,30,66),KeyText=rgb(110,34,70),Border=rgb(244,138,186),MenuButton=rgb(255,250,252),MenuButtonText=rgb(214,62,124)}
    themes["GOTHIC CITY"]=dark(rgb(150,110,220))
    themes.VAMPIRE=dark(rgb(205,20,45))
    themes.MATRIX={Panel=rgb(0,3,0),Section=rgb(0,10,2),Key=rgb(0,18,5),Accent=rgb(0,225,65),Text=rgb(170,255,185),KeyText=rgb(140,255,160),Border=rgb(0,110,35)}
    themes["PINK NIGHT"]=dark(rgb(255,95,175))
    themes.SYNTHWAVE=dark(rgb(255,60,200))
    themes.THUNDER=dark(rgb(255,215,50))
    themes.FOREST_NIGHT=dark(rgb(150,225,70))
    themes.ROYAL=dark(rgb(220,175,60))

    paintThemed=function(panel,z,radius,name)
        local t=themes[name]
        local wall=Instance.new("Frame"); wall.Name="Wallpaper"; wall.Size=UDim2.fromScale(1,1)
        wall.BackgroundColor3=Color3.new(1,1,1); wall.BorderSizePixel=0; wall.ZIndex=z; corner(wall,radius)
        local sky=Instance.new("UIGradient"); sky.Rotation=90; sky.Parent=wall
        sky.Color=name=="CUTE" and ColorSequence.new(rgb(206,228,255),rgb(255,198,224))
            or ColorSequence.new(t.Panel,t.Panel:Lerp(t.Accent,name=="MATRIX" and .08 or .35))
        if name=="PINK NIGHT" then
            sky.Rotation=0
            local black,pink=rgb(9,5,10),rgb(255,150,202)
            sky.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,black),ColorSequenceKeypoint.new(.499,black),
                ColorSequenceKeypoint.new(.5,pink),ColorSequenceKeypoint.new(1,pink)})
        end
        local anims={}
        local rand=Random.new(#name*977)
        local white=Color3.new(1,1,1)
        local function part(parent,x,y,w,h,color,round,alpha)
            local f=Instance.new("Frame"); f.Position=UDim2.fromOffset(x,y); f.Size=UDim2.fromOffset(w,h)
            f.BackgroundColor3=color or white; f.BackgroundTransparency=color and (alpha or 0) or 1
            f.BorderSizePixel=0; f.ZIndex=z; f.Parent=parent
            if round then corner(f,round) end
            return f
        end
        local function add(fn) table.insert(anims,fn) end
        -- particulas que sobem (dir=-1) ou caem (dir=1)
        local function drift(count,dir,speed,sway,make)
            for i=1,count do
                local obj=make(i)
                local x,off,sp=rand:NextNumber(.02,.95),rand:NextNumber(),rand:NextNumber(.7,1.3)
                add(function(now)
                    local p=(off+now*speed*sp)%1
                    if dir<0 then p=1-p end
                    obj.Position=UDim2.new(x+math.sin(now*sp+i)*sway,0,p*.93,0)
                end)
            end
        end
        local function twinkle(count,color)
            for i=1,count do
                local size=rand:NextInteger(5,11)
                local star=part(wall,0,0,size,size)
                star.Position=UDim2.fromScale(rand:NextNumber(.02,.96),rand:NextNumber(.03,.9))
                local a=part(star,size*.4,0,size*.2,size,color,2); local b=part(star,0,size*.4,size,size*.2,color,2)
                add(function(now)
                    local tr=(math.sin(now*2.5+i*1.9)+1)*.4
                    a.BackgroundTransparency=tr; b.BackgroundTransparency=tr
                end)
            end
        end
        local function bats(count,color)
            for i=1,count do
                local bat=part(wall,0,0,36,14)
                part(bat,14,3,8,10,color,4); part(bat,15,0,2,5,color,1); part(bat,19,0,2,5,color,1)
                local left=part(bat,0,3,15,6,color,3); local right=part(bat,21,3,15,6,color,3)
                add(function(now)
                    local flap=math.sin(now*11+i)*5
                    left.Rotation=flap*4; right.Rotation=-flap*4
                    bat.Position=UDim2.new((now*.05*(1+i%3*.4)+i*.19)%.93,0,.08+(i%4)*.11+math.sin(now*2+i)*.04,0)
                end)
            end
        end

        if name=="CUTE" then
            local face,cheek=rgb(110,50,80),rgb(255,140,180)
            for i,p in ipairs({{.03,.08},{.38,.64},{.72,.14},{.6,.74}}) do
                local cloud=part(wall,0,0,80,50)
                part(cloud,0,22,80,28,white,14); part(cloud,10,11,32,32,white,16); part(cloud,32,0,38,38,white,19)
                part(cloud,28,28,5,7,face,3); part(cloud,50,28,5,7,face,3); part(cloud,37,37,9,4,face,2)
                part(cloud,17,35,9,5,cheek,3); part(cloud,58,35,9,5,cheek,3)
                add(function(now) cloud.Position=UDim2.new(p[1]+math.sin(now*.4+i*2)*.04,0,p[2],math.sin(now*1.5+i)*6) end)
            end
            drift(12,-1,.07,.02,function(i)
                local heart=part(wall,0,0,18,18)
                local c=i%2==0 and white or rgb(248,100,162)
                part(heart,0,2,10,10,c,5); part(heart,8,2,10,10,c,5)
                part(heart,4.5,5,9,9,c,1).Rotation=45
                return heart
            end)
            for i,p in ipairs({{.2,.4},{.52,.18},{.88,.55},{.12,.76}}) do
                local flower=part(wall,0,0,30,30); flower.Position=UDim2.fromScale(p[1],p[2])
                for k=0,4 do
                    local a=k*1.2566
                    part(flower,10+math.cos(a)*9,10+math.sin(a)*9,11,11,rgb(255,170,212),6)
                end
                part(flower,10,10,10,10,rgb(255,224,120),5)
                add(function(now) flower.Rotation=(now*25+i*30)%360 end)
            end
            twinkle(14,white)
        elseif name=="GOTHIC CITY" then
            part(wall,0,0,54,54,rgb(225,215,255),27,.1).Position=UDim2.fromScale(.78,.07)
            twinkle(18,rgb(220,205,255))
            local stone=rgb(12,8,22)
            for i=0,17 do
                local h=rand:NextNumber(.18,.55)
                local tower=part(wall,0,0,10,10,stone)
                tower.Position=UDim2.fromScale(i*.055,1-h); tower.Size=UDim2.fromScale(.05,h)
                if i%3==0 then
                    local spire=part(wall,0,0,4,24,stone,2); spire.Position=UDim2.new(i*.055+.023,0,1-h,-23)
                end
                for k=1,3 do
                    local win=part(tower,0,0,4,6,rgb(255,214,120),1)
                    win.Position=UDim2.fromScale(k%2==0 and .6 or .22,k*.22)
                    add(function(now) win.BackgroundTransparency=math.sin(now*1.3+i*k)>.3 and 0 or .75 end)
                end
            end
            bats(5,rgb(20,10,35))
        elseif name=="VAMPIRE" then
            local moon=part(wall,0,0,80,80,rgb(190,15,35),40,.15); moon.Position=UDim2.fromScale(.42,.15)
            add(function(now) moon.BackgroundTransparency=.2+math.sin(now*2)*.15 end)
            part(wall,0,0,10,8,rgb(150,0,20)).Size=UDim2.new(1,0,0,8)
            for i=0,19 do
                local drip=part(wall,0,0,8,10,rgb(160,0,22),4); drip.Position=UDim2.new(.02+i*.05,0,0,0)
                local len=rand:NextNumber(16,62)
                add(function(now) drip.Size=UDim2.fromOffset(8,len*(.55+math.sin(now*.9+i)*.45)) end)
            end
            drift(9,1,.14,0,function() return part(wall,0,0,5,9,rgb(225,20,45),3) end)
            bats(6,rgb(8,0,4))
        elseif name=="MATRIX" then
            local glyphs={"1","0","7","Z","X","4","=","+","9","K"}
            for i=0,31 do
                local text={}
                for k=1,8 do text[k]=glyphs[rand:NextInteger(1,#glyphs)] end
                local code=Instance.new("TextLabel"); code.BackgroundTransparency=1; code.Size=UDim2.fromOffset(12,104)
                code.Text=table.concat(text,"\n"); code.Font=Enum.Font.Code; code.TextSize=11
                code.TextColor3=rgb(0,225,65); code.ZIndex=z; code.Parent=wall
                local fade=Instance.new("UIGradient"); fade.Rotation=90; fade.Parent=code
                fade.Transparency=NumberSequence.new(1,.15)
                local sp,off=rand:NextNumber(.08,.22),rand:NextNumber()
                add(function(now) code.Position=UDim2.new(.005+i*.031,0,((now*sp+off)%1)*.63,0) end)
            end
        elseif name=="PINK NIGHT" then
            local dark,pink=rgb(20,8,18),rgb(255,130,190)
            for i=1,16 do
                local left=i<=8
                local c=left and pink or dark
                local heart=part(wall,0,0,18,18)
                part(heart,0,2,10,10,c,5); part(heart,8,2,10,10,c,5)
                part(heart,4.5,5,9,9,c,1).Rotation=45
                local x=(left and .03 or .53)+rand:NextNumber(0,.4)
                local off=rand:NextNumber()
                add(function(now)
                    local p=(off+now*.05)%1
                    if left then p=1-p end
                    heart.Position=UDim2.new(x+math.sin(now+i)*.015,0,p*.92,0)
                end)
            end
            twinkle(16,rgb(255,205,230))
        elseif name=="SYNTHWAVE" then
            local sun=part(wall,0,0,110,110,white,55); sun.Position=UDim2.new(.5,-55,.16,0)
            local g=Instance.new("UIGradient"); g.Rotation=90; g.Color=ColorSequence.new(rgb(255,225,80),rgb(255,40,160)); g.Parent=sun
            local floor=part(wall,0,0,10,10,rgb(20,4,34))
            floor.Size=UDim2.fromScale(1,.35); floor.Position=UDim2.fromScale(0,.65)
            for i=0,6 do
                local line=part(wall,0,0,10,1,rgb(255,60,200)); line.Size=UDim2.new(1,0,0,2)
                add(function(now) local p=(i/7+now*.06)%1; line.Position=UDim2.fromScale(0,.65+p*p*.34) end)
            end
            for i=0,12 do
                local line=part(wall,0,0,2,10,rgb(80,220,255),nil,.4)
                line.Position=UDim2.fromScale(i*.083,.65); line.Size=UDim2.new(0,2,.35,0)
            end
            twinkle(14,rgb(255,190,240))
        elseif name=="THUNDER" then
            local flash=part(wall,0,0,10,10,rgb(255,245,190),11,1); flash.Size=UDim2.fromScale(1,1)
            add(function(now) local p=(now%5)/5; flash.BackgroundTransparency=p<.06 and .75+p*4 or 1 end)
            for i,p in ipairs({{.04,.02},{.42,.05},{.74,.01}}) do
                local cloud=part(wall,0,0,120,44)
                part(cloud,0,16,120,28,rgb(62,62,82),14); part(cloud,18,2,48,38,rgb(62,62,82),19); part(cloud,56,8,40,32,rgb(62,62,82),16)
                add(function(now) cloud.Position=UDim2.new(p[1]+math.sin(now*.25+i)*.04,0,p[2],0) end)
            end
            drift(34,1,.45,0,function()
                local drop=part(wall,0,0,2,12,rgb(150,190,255),1,.4); drop.Rotation=10; return drop
            end)
        elseif name=="FOREST_NIGHT" then
            part(wall,0,0,48,48,rgb(240,250,200),24,.15).Position=UDim2.fromScale(.1,.08)
            for i=0,10 do
                local tree=part(wall,0,0,56,90); tree.Position=UDim2.new(i*.092,0,1,-90+(i%3)*14)
                for k=0,3 do part(tree,22-k*7,k*17,12+k*14,20,rgb(8,38,24),8) end
                part(tree,24,66,8,28,rgb(35,24,14),1)
            end
            for i=1,22 do
                local d=rand:NextInteger(3,6)
                local fly=part(wall,0,0,d,d,rgb(215,255,100),d)
                local x,y=rand:NextNumber(.04,.94),rand:NextNumber(.15,.85)
                add(function(now)
                    fly.Position=UDim2.fromScale(x+math.sin(now*.5+i)*.04,y+math.cos(now*.7+i*2)*.08)
                    fly.BackgroundTransparency=(math.sin(now*1.8+i*3)+1)*.4
                end)
            end
        else -- ROYAL
            local gold=rgb(235,190,70)
            local crown=part(wall,0,0,90,56)
            part(crown,8,34,74,16,gold,3)
            for i,x in ipairs({8,39,70}) do
                local h=i==2 and 32 or 24
                part(crown,x,36-h,12,h,gold,3); part(crown,x,28-h,12,12,rgb(255,230,150),6)
            end
            add(function(now) crown.Position=UDim2.new(.5,-45,.3,math.sin(now*1.2)*6) end)
            drift(26,1,.05,.02,function()
                local d=rand:NextInteger(3,8); return part(wall,0,0,d,d,gold,2,.15)
            end)
            twinkle(14,rgb(255,235,170))
        end
        wall.Parent=panel
        wallAnims[wall]=anims
    end

end

--==================================================
-- SEGUNDO PAINEL DO SPECIAL EDITION (ATRAS DO PRINCIPAL)
--==================================================
picker=Instance.new("Frame"); picker.Name="SpecialPicker"; picker.Size=UDim2.fromOffset(500,136)
picker.Position=UDim2.new(.5,-250,0,296); picker.BackgroundColor3=themes.MEDAL.Panel
picker.BorderSizePixel=0; picker.Visible=false; picker.Active=true; picker.ZIndex=6
picker.Parent=gui; corner(picker,11); stroke(picker,themes.MEDAL.Border,1.8)
refreshWalls()
local function pickerButton(text,x,y,w,h,color)
    local b=Instance.new("TextButton"); b.Position=UDim2.fromOffset(x,y); b.Size=UDim2.fromOffset(w,h)
    b.BackgroundColor3=color; b.Text=text; b.TextColor3=readableText(color)
    b.Font=Enum.Font.GothamBold; b.TextSize=12; b.BorderSizePixel=0
    b.ZIndex=7; b.Parent=picker; corner(b,8); return b
end
local pickerTop=pickerButton("SPECIAL EDITION",6,6,488,28,rgb(40,30,18))
local options={
    {"RGB","RGB"},{"Cute","CUTE"},{"Gothic City","GOTHIC CITY"},{"Vampire","VAMPIRE"},{"Matrix","MATRIX"},
    {"Pink Night","PINK NIGHT"},{"Synthwave","SYNTHWAVE"},{"Thunder","THUNDER"},{"Forest","FOREST_NIGHT"},{"Royal","ROYAL"}}
local optionButtons={}
for i,item in ipairs(options) do
    local b=pickerButton(item[1],6+((i-1)%5)*98,40+math.floor((i-1)/5)*32,94,28,rgb(12,12,18))
    b.Name="RGBOption"; optionButtons[item[2]]=b
end
local customButton=pickerButton("CUSTOM",6,104,488,26,rgb(60,60,70)) -- em breve
-- o painel inteiro acompanha as cores do tema em uso
stylePicker=function()
    picker.BackgroundColor3=theme.Panel
    local edge=picker:FindFirstChildWhichIsA("UIStroke")
    if edge then edge.Color=theme.Border end
    pickerTop.BackgroundColor3=theme.Section; pickerTop.TextColor3=theme.Accent
    for _,b in ipairs({customButton}) do
        b.BackgroundColor3=theme.Key; b.TextColor3=theme.KeyText
    end
end
stylePicker()
-- cada botao mostra o RGB do proprio tema
local function rainbow(shift)
    local keys={}
    for i=0,6 do table.insert(keys,ColorSequenceKeypoint.new(i/6,Color3.fromHSV((shift+i/6)%1,.8,1))) end
    return ColorSequence.new(keys)
end
do
    local list={}
    -- nome RGB com as cores do arco-iris
    local rgbButton=optionButtons.RGB
    local rgbName=Instance.new("TextLabel"); rgbName.AnchorPoint=Vector2.new(.5,.5)
    rgbName.Position=UDim2.fromScale(.5,.5); rgbName.Size=UDim2.fromOffset(34,18)
    rgbName.BackgroundTransparency=1; rgbName.Text="RGB"; rgbName.Font=Enum.Font.GothamBlack
    rgbName.TextSize=13; rgbName.TextColor3=Color3.new(1,1,1); rgbName.ZIndex=rgbButton.ZIndex
    rgbName.Parent=rgbButton
    local rgbTint=Instance.new("UIGradient"); rgbTint.Color=rainbow(0); rgbTint.Parent=rgbName
    rgbButton.TextTransparency=1
    for mode,b in pairs(optionButtons) do
        table.insert(list,{mode=mode,b=b,edge=stroke(b,rgb(255,255,255),2),
            colors=mode=="RGB" and oldPalette() or shadesOf(mode)})
    end
    track(RunService.RenderStepped:Connect(function()
        if not picker.Visible then return end
        for _,item in ipairs(list) do
            local c=sample(item.colors,os.clock()*(item.mode=="RGB" and 1.35 or .6))
            item.edge.Color=c
            item.b.BackgroundColor3=rgb(10,9,15)
            item.b.BackgroundTransparency=.12
            item.b.TextColor3=c:Lerp(Color3.new(1,1,1),.18)
        end
        rgbTint.Color=rainbow((os.clock()*.35)%1)
    end))
end
do
    local active,start,origin
    track(pickerTop.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
            active=input; start=input.Position; origin=picker.Position
        end
    end))
    track(UIS.InputChanged:Connect(function(input)
        if active and (input==active or (active.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then
            local d=input.Position-start
            picker.Position=UDim2.new(origin.X.Scale,origin.X.Offset+d.X,origin.Y.Scale,origin.Y.Offset+d.Y)
        end
    end))
    local lastTap=0
    track(UIS.InputEnded:Connect(function(input)
        if input~=active then return end
        active=nil
        if (input.Position-start).Magnitude>8 then picker:SetAttribute("Moved",true); lastTap=0; return end
        if os.clock()-lastTap<.45 then picker.Visible=false; lastTap=0 else lastTap=os.clock() end
    end))
end
local function choose(mode)
    if specialEnabled then
        stopSpecial()
    end
    startEngine(mode)
end
-- animacao propria de cada botao de tema
local function clickFx(mode,b)
    if b:GetAttribute("Busy") then return end
    b:SetAttribute("Busy",true)
    local size,pos,text=b.Size,b.Position,b.Text
    local w,h=size.X.Offset,size.Y.Offset
    local function grow(k,kh,time)
        tween(b,time,{Size=UDim2.fromOffset(w*k,h*kh),
            Position=UDim2.fromOffset(pos.X.Offset-w*(k-1)/2,pos.Y.Offset-h*(kh-1)/2)})
    end
    local function piece(x,y,pw,ph,color,round,glyph)
        local f=Instance.new(glyph and "TextLabel" or "Frame")
        f.AnchorPoint=Vector2.new(.5,.5); f.Position=UDim2.fromOffset(x,y); f.Size=UDim2.fromOffset(pw,ph)
        f.BorderSizePixel=0; f.ZIndex=b.ZIndex+3; f.Parent=b
        if glyph then
            f.BackgroundTransparency=1; f.Text=glyph; f.TextColor3=color; f.Font=Enum.Font.GothamBlack; f.TextSize=ph
        else f.BackgroundColor3=color; corner(f,round or 2) end
        task.delay(.8,function() f:Destroy() end)
        return f
    end
    local function burst(glyph,color,count,radius)
        for i=1,count do
            local a=i/count*math.pi*2
            local p=piece(w/2,h/2,16,16,color,8,glyph)
            tween(p,.7,{Position=UDim2.fromOffset(w/2+math.cos(a)*radius,h/2+math.sin(a)*radius*.6),TextTransparency=1})
        end
    end
    local white=Color3.new(1,1,1)
    -- base comum: aperto, onda de luz e anel
    local press=b:FindFirstChild("Pop") or Instance.new("UIScale")
    press.Name="Pop"; press.Parent=b; press.Scale=.82
    tween(press,.5,{Scale=1},Enum.EasingStyle.Elastic)
    local ring=piece(w/2,h/2,w,h,white,8); ring.BackgroundTransparency=1
    local edge=stroke(ring,white,3)
    tween(ring,.55,{Size=UDim2.fromOffset(w+34,h+26)}); tween(edge,.55,{Transparency=1})
    if mode=="RGB" then
        tween(b,.6,{Rotation=360})
        for i=1,12 do
            local p=piece(w/2,h/2,8,8,Color3.fromHSV(i/12,1,1),4)
            tween(p,.7,{Position=UDim2.fromOffset(w/2+math.cos(i*.524)*60,h/2+math.sin(i*.524)*34),BackgroundTransparency=1})
        end
    elseif mode=="CUTE" then
        grow(1.25,1.25,.15); task.delay(.16,function() grow(.92,.92,.1) end)
        burst("♥",rgb(255,105,170),8,56)
    elseif mode=="GOTHIC CITY" then
        for i=1,5 do
            local bat=piece(w/2,h/2,20,14,rgb(190,150,255),7,"^v^")
            tween(bat,.75,{Position=UDim2.fromOffset(w/2+(i-3)*34,-34-(i%2)*18),TextTransparency=1})
        end
    elseif mode=="VAMPIRE" then
        for i=1,7 do
            local drop=piece(i*w/8,h-4,6,6,rgb(215,10,35),3)
            task.delay(i*.04,function() tween(drop,.6,{Size=UDim2.fromOffset(6,30),Position=UDim2.fromOffset(i*w/8,h+18),BackgroundTransparency=.8}) end)
        end
    elseif mode=="MATRIX" then
        task.spawn(function()
            for _=1,10 do
                local t=""
                for _=1,#text do t=t..(math.random(0,1)==0 and "0" or "1") end
                b.Text=t; task.wait(.06)
            end
            b.Text=text
        end)
    elseif mode=="PINK NIGHT" then
        grow(.05,1,.2); task.delay(.22,function() grow(1,1,.2) end)
        burst("✦",rgb(255,130,190),6,50)
    elseif mode=="SYNTHWAVE" then
        for i=0,3 do
            local line=piece(w/2,0,w,2,i%2==0 and rgb(80,220,255) or rgb(255,60,200),1)
            task.delay(i*.1,function() tween(line,.4,{Position=UDim2.fromOffset(w/2,h),BackgroundTransparency=.7}) end)
        end
    elseif mode=="THUNDER" then
        local flash=piece(w/2,h/2,w,h,rgb(255,250,190),8); tween(flash,.4,{BackgroundTransparency=1})
        task.spawn(function()
            for i=1,8 do b.Rotation=(i%2==0 and 9 or -9); task.wait(.04) end
            b.Rotation=0
        end)
    elseif mode=="FOREST_NIGHT" then
        for i=1,12 do
            local fly=piece(math.random(0,w),h,5,5,rgb(215,255,100),3)
            tween(fly,.75,{Position=UDim2.fromOffset(math.random(-10,w+10),-math.random(8,40)),BackgroundTransparency=1})
        end
    else -- ROYAL
        local shine=piece(0,h/2,10,h,white,3); shine.BackgroundTransparency=.25
        tween(shine,.45,{Position=UDim2.fromOffset(w,h/2),BackgroundTransparency=.8})
        burst("★",rgb(255,215,90),7,52)
    end
    task.delay(.85,function()
        b.Rotation=0; b.Size=size; b.Position=pos
        b:SetAttribute("Busy",nil)
    end)
end

-- abertura em tela cheia ao escolher um tema especial
local function playIntro(mode,label)
    local old=gui:FindFirstChild("Intro")
    if old then old:Destroy() end
    local white=Color3.new(1,1,1)
    local accent=mode=="RGB" and rgb(210,220,245) or themes[mode].Accent
    local screen=Instance.new("Frame"); screen.Name="Intro"; screen.Size=UDim2.fromScale(1,1)
    screen.BackgroundColor3=Color3.new(0,0,0); screen.BackgroundTransparency=1; screen.Active=true
    screen.ZIndex=300; screen.Parent=gui
    tween(screen,.3,{BackgroundTransparency=0})
    local scene=Instance.new("Frame"); scene.Size=UDim2.fromScale(1,1); scene.BackgroundTransparency=1
    scene.ZIndex=300; scene.Visible=false; scene.Parent=screen
    local veil=Instance.new("Frame"); veil.Size=UDim2.fromScale(1,1); veil.BackgroundColor3=Color3.new(0,0,0)
    veil.BackgroundTransparency=1; veil.BorderSizePixel=0; veil.ZIndex=301; veil.Parent=screen
    task.delay(.3,function()
        if not screen.Parent then return end
        if mode=="RGB" then paintSpecialWallpaper(scene,300,0) else paintThemed(scene,300,0,mode) end
        veil.BackgroundTransparency=0; scene.Visible=true
        tween(veil,.6,{BackgroundTransparency=.28})
        if mode=="CUTE" then -- nuvens fofas grandes
            for i,p in ipairs({{.08,.2},{.88,.22},{.16,.82},{.82,.8},{.5,.95}}) do
                local cloud=Instance.new("Frame"); cloud.AnchorPoint=Vector2.new(.5,.5); cloud.Size=UDim2.fromOffset(160,90)
                cloud.Position=UDim2.fromScale(p[1]<.5 and -.25 or 1.25,p[2]); cloud.BackgroundTransparency=1
                cloud.ZIndex=303; cloud.Parent=screen
                for _,c in ipairs({{0,40,160,48},{18,18,66,66},{62,0,76,76},{108,30,48,48}}) do
                    local puff=Instance.new("Frame"); puff.Position=UDim2.fromOffset(c[1],c[2]); puff.Size=UDim2.fromOffset(c[3],c[4])
                    puff.BackgroundColor3=Color3.new(1,1,1); puff.BorderSizePixel=0; puff.ZIndex=303; puff.Parent=cloud
                    corner(puff,999)
                end
                tween(cloud,1.1+i*.1,{Position=UDim2.fromScale(p[1],p[2])},Enum.EasingStyle.Back)
            end
        end
    end)
    local function node(class,x,y,w,h,z)
        local o=Instance.new(class); o.AnchorPoint=Vector2.new(.5,.5); o.Position=UDim2.new(x,0,y,0)
        o.Size=UDim2.fromOffset(w,h); o.BackgroundTransparency=1; o.BorderSizePixel=0
        o.ZIndex=z or 302; o.Parent=screen; return o
    end
    for i=1,3 do
        task.delay(i*.18,function()
            if not screen.Parent then return end
            local ring=node("Frame",.5,.5,20,20); corner(ring,999)
            local edge=stroke(ring,i==2 and white or accent,3)
            tween(ring,1.4,{Size=UDim2.fromOffset(520,520)}); tween(edge,1.4,{Transparency=1})
        end)
    end
    local styles={RGB={"◆","burst"},CUTE={"♥","rise"},["GOTHIC CITY"]={"^v^","side"},VAMPIRE={"●","fall"},
        MATRIX={"1","fall"},["PINK NIGHT"]={"♥","burst"},SYNTHWAVE={"▬","side"},THUNDER={"⚡","fall"},
        FOREST_NIGHT={"●","rise"},ROYAL={"★","burst"}}
    local style=styles[mode]
    for i=1,44 do
        local x,y=math.random(),math.random()
        local p=node("TextLabel",x,y,40,40,302)
        p.Text=mode=="MATRIX" and tostring(math.random(0,1)) or style[1]
        p.Font=Enum.Font.GothamBlack; p.TextSize=math.random(10,28); p.TextTransparency=.15
        p.TextColor3=mode=="RGB" and Color3.fromHSV(i/44,.35,1)
            or (mode=="PINK NIGHT" and i%2==0 and white or accent:Lerp(white,math.random()*.4))
        local goal
        if style[2]=="fall" then p.Position=UDim2.new(x,0,-.1-y*.5,0); goal=UDim2.new(x,0,1.15,0)
        elseif style[2]=="rise" then p.Position=UDim2.new(x,0,1.1+y*.5,0); goal=UDim2.new(x,0,-.15,0)
        elseif style[2]=="side" then p.Position=UDim2.new(-.1-x*.6,0,y,0); goal=UDim2.new(1.15,0,y,0)
        else
            p.Position=UDim2.fromScale(.5,.5)
            local a=math.random()*math.pi*2
            goal=UDim2.new(.5+math.cos(a)*(.25+x*.4),0,.5+math.sin(a)*(.3+y*.4),0)
        end
        tween(p,1.6+math.random(),{Position=goal,Rotation=math.random(-90,90)})
    end
    local small=node("TextLabel",.5,.36,300,20)
    small.Text="S P E C I A L   E D I T I O N"; small.Font=Enum.Font.GothamBold; small.TextSize=13
    small.TextColor3=white; small.TextTransparency=1; tween(small,.6,{TextTransparency=.1})
    local name=node("TextLabel",.5,.5,620,70,304)
    name.Text=label:upper(); name.Font=Enum.Font.GothamBlack; name.TextSize=52; name.TextColor3=white
    name.TextTransparency=1
    local glow=stroke(name,accent,2.5); glow.ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual; glow.Transparency=1
    local tint=Instance.new("UIGradient"); tint.Color=ColorSequence.new(accent,white); tint.Rotation=90; tint.Parent=name
    if mode=="RGB" then
        name.Size=UDim2.fromOffset(130,70); tint.Rotation=0; tint.Color=rainbow(0)
        local paint
        paint=RunService.RenderStepped:Connect(function()
            if not name.Parent then paint:Disconnect(); return end
            local shift=(os.clock()*.5)%1
            tint.Color=rainbow(shift); glow.Color=Color3.fromHSV(shift,.8,.7)
        end)
    end
    local zoom=Instance.new("UIScale"); zoom.Scale=2.2; zoom.Parent=name
    task.delay(.3,function()
        tween(zoom,.7,{Scale=1},Enum.EasingStyle.Back)
        tween(name,.5,{TextTransparency=0}); tween(glow,.5,{Transparency=.2})
    end)
    local line=node("Frame",.5,.6,0,3); line.BackgroundTransparency=0; line.BackgroundColor3=accent
    task.delay(.5,function() tween(line,.8,{Size=UDim2.fromOffset(340,3)}) end)
    task.delay(2.5,function()
        if not screen.Parent then return end
        tween(veil,.35,{BackgroundTransparency=0})
        for _,o in ipairs(screen:GetChildren()) do
            if o:IsA("TextLabel") then
                tween(o,.35,{TextTransparency=1})
                for _,e in ipairs(o:GetChildren()) do if e:IsA("UIStroke") then tween(e,.35,{Transparency=1}) end end
            end
        end
        task.wait(.4)
        for _,o in ipairs(screen:GetChildren()) do o:Destroy() end
        tween(screen,.5,{BackgroundTransparency=1})
        task.delay(.55,function() screen:Destroy() end)
    end)
end

-- tocar no tema ja selecionado nao faz nada
for mode,b in pairs(optionButtons) do
    track(b.MouseButton1Click:Connect(function()
        if not (specialEnabled and specialMode==mode) then choose(mode); clickFx(mode,b)
            local label=mode=="RGB" and "RGB" or b.Text
            for _,item in ipairs(options) do if item[2]==mode then label=item[1] end end
            task.delay(.55,function() if specialMode==mode and specialEnabled then playIntro(mode,label) end end)
        end
    end))
end

track(wallButton.MouseButton1Click:Connect(function()
    if specialEnabled and specialMode~="RGB" then showToast(); return end
    wallsOn=not wallsOn
    wallButton.Text=wallsOn and "ANIMATION: ON" or "ANIMATION: OFF"
    opacity=wallsOn and .15 or 0
    opacityButton.Text="OPACITY: "..math.floor((1-opacity)*100+.5).."%"
    for _,o in pairs(keyObjects) do o.BackgroundTransparency=opacity end
    refreshWalls()
end))
track(special.MouseButton1Click:Connect(function()
    -- com o modo ligado, o botao fecha o menu e volta ao tema anterior
    if specialEnabled then picker.Visible=false; stopSpecial(); return end
    local cam=Workspace.CurrentCamera
    if not picker.Visible and cam then
        local y=math.min(296,cam.ViewportSize.Y-142)
        local below=y>=12+280*scale.Scale
        -- atras do menu quando ha espaco; na frente se a tela for pequena, para nao ficar escondido
        local z=below and 6 or 80
        picker.ZIndex=z
        for _,o in ipairs(picker:GetDescendants()) do
            if o:IsA("GuiObject") then o.ZIndex=inside(o,"Wallpaper") and z or z+1 end
        end
        if not picker:GetAttribute("Moved") then picker.Position=UDim2.new(.5,-250,0,y) end
    end
    picker.Visible=not picker.Visible
    if not picker.Visible then return end
    showToast("Para fechar o menu e manter a special edition, clique duas vezes em SPECIAL EDITION")
    local pop=picker:FindFirstChild("Pop") or Instance.new("UIScale")
    pop.Name="Pop"; pop.Parent=picker; pop.Scale=.55
    tween(pop,.4,{Scale=1},Enum.EasingStyle.Back)
    local n=0
    for _,b in ipairs(picker:GetChildren()) do
        if b:IsA("TextButton") then
            local grow=b:FindFirstChild("Pop") or Instance.new("UIScale")
            grow.Name="Pop"; grow.Parent=b; grow.Scale=0
            n=n+1
            task.delay(n*.04,function() tween(grow,.35,{Scale=1},Enum.EasingStyle.Back) end)
        end
    end
end))
for n,b in pairs(themeButtons) do
    track(b.MouseButton1Click:Connect(function() if not specialEnabled and not customLock then applyTheme(n) end end))
end

--==================================================
-- RANDOM: ROLETA COM AS CORES DOS 100 TEMAS NORMAIS
--==================================================
do
    local spinConnection
    local function close()
        if spinConnection then spinConnection:Disconnect(); spinConnection=nil end
        local old=gui:FindFirstChild("Roulette")
        if old then old:Destroy() end
    end
    local function open()
        close()
        local m=theme
        local box=Instance.new("Frame"); box.Name="Roulette"; box.AnchorPoint=Vector2.new(.5,.5)
        box.Position=UDim2.fromScale(.5,.5); box.Size=UDim2.fromOffset(300,340); box.Active=true
        box.BackgroundColor3=m.Panel; box.BorderSizePixel=0; box.ZIndex=150; box.Parent=gui
        corner(box,14); stroke(box,m.Accent,3)
        local fit=Instance.new("UIScale"); fit.Parent=box
        local cam=Workspace.CurrentCamera
        if cam then fit.Scale=math.min(1,(cam.ViewportSize.Y-20)/340) end

        local count=#themeNames
        local bars={}
        for i,n in ipairs(themeNames) do
            local bar=Instance.new("Frame"); bar.AnchorPoint=Vector2.new(.5,.5)
            bar.Size=UDim2.fromOffset(8,48); bar.BorderSizePixel=0; bar.ZIndex=151
            bar.BackgroundColor3=themes[n].Accent; bar.Parent=box; bars[i]=bar
        end
        local function place(angle)
            for i,bar in ipairs(bars) do
                local a=math.rad((i-1)*360/count+angle)
                bar.Position=UDim2.fromOffset(150+math.sin(a)*102,145-math.cos(a)*102)
                bar.Rotation=math.deg(a)
            end
        end
        place(0)
        local function text(class,label,x,y,w,h,size)
            local o=Instance.new(class); o.Position=UDim2.fromOffset(x,y); o.Size=UDim2.fromOffset(w,h)
            o.BackgroundColor3=m.Key; o.TextColor3=m.Text; o.Text=label; o.Font=Enum.Font.GothamBlack
            o.TextSize=size; o.BorderSizePixel=0; o.ZIndex=153; o.Parent=box; corner(o,8); return o
        end
        local pointer=text("TextLabel","▼",135,4,30,26,24); pointer.BackgroundTransparency=1
        local result=text("TextLabel","?",80,125,140,40,15); result.BackgroundTransparency=1; result.TextScaled=false
        local spin=text("TextButton","ROLL",50,296,95,34,14)
        local quit=text("TextButton","HIDE",155,296,95,34,14)
        quit.MouseButton1Click:Connect(close)
        local angle=0
        spin.MouseButton1Click:Connect(function()
            if spinConnection then return end
            local winner=math.random(1,count)
            local first=angle%360
            local goal=360*5+(360-(winner-1)*360/count)%360
            local t=0
            spinConnection=RunService.RenderStepped:Connect(function(dt)
                t=math.min(1,t+dt/5)
                angle=first+(goal-first)*(1-(1-t)^4)
                place(angle)
                local top=math.floor((-angle%360)/(360/count)+.5)%count+1
                result.Text=themeNames[top]
                result.TextColor3=themes[themeNames[top]].Accent:Lerp(Color3.new(1,1,1),.3)
                if t>=1 then
                    spinConnection:Disconnect(); spinConnection=nil
                    if specialEnabled then stopSpecial() end
                    result.Text=themeNames[winner]
                    applyTheme(themeNames[winner])
                    task.delay(1,function()
                        if not box.Parent then return end
                        close()
                        if picker then picker.Visible=false end
                        main.Visible=true; reopen.Visible=false
                    end)
                end
            end)
        end)
    end
    track(randomButton.MouseButton1Click:Connect(function()
        if specialEnabled or customLock then showToast(customLock and "Remova o tema custom para usar isso." or nil); return end
        if gui:FindFirstChild("Roulette") then close() else open() end
    end))
    track(hide.MouseButton1Click:Connect(close))

    -- M balanca como o emblema da tela de carregamento
    track(RunService.RenderStepped:Connect(function()
        if reopen.Visible then reopenLetter.Rotation=math.sin(os.clock()*math.pi/1.8)*5 end
    end))
end

--==================================================
-- PERFIL DO JOGADOR
--==================================================
do
    local Players=game:GetService("Players")
    local Market=game:GetService("MarketplaceService")
    local spin

    -- EXPLOIT: interacao instantanea (ProximityPrompt)
    local PromptService=game:GetService("ProximityPromptService")
    local instant,originals,promptConns=false,{},{}
    -- a Lucky Block confere o tempo: em vez de zerar, segura sozinho com um toque
    local function lucky(prompt)
        local parent=prompt.Parent and prompt.Parent.Name or ""
        -- o caminho completo inclui a pasta LuckyBlocksActive, então vale para todos os tipos
        return (prompt.ObjectText.." "..prompt.ActionText.." "..prompt:GetFullName().." "..parent):lower():find("lucky")~=nil
    end
    local autoHolding={}
    local function autoHold(prompt,startNow)
        if not instant or autoHolding[prompt] then return end
        autoHolding[prompt]=true
        local done=false
        local a=prompt.Triggered:Connect(function() done=true end)
        local b=prompt.PromptButtonHoldEnded:Connect(function()
            task.defer(function() if instant and not done and prompt.Parent then prompt:InputHoldBegin() end end)
        end)
        task.spawn(function()
            if startNow then prompt:InputHoldBegin() end
            local limit=os.clock()+prompt.HoldDuration*2+1
            while instant and not done and prompt.Parent and os.clock()<limit do task.wait(.1) end
            a:Disconnect(); b:Disconnect(); prompt:InputHoldEnd(); autoHolding[prompt]=nil
        end)
    end
    local function quick(prompt)
        if not prompt:IsA("ProximityPrompt") then return end
        if lucky(prompt) then return end -- o jogo confere o tempo desta
        if originals[prompt]==nil then
            originals[prompt]=prompt.HoldDuration
            -- alguns jogos devolvem o tempo de segurar: zera de novo
            table.insert(promptConns,prompt:GetPropertyChangedSignal("HoldDuration"):Connect(function()
                if instant and prompt.HoldDuration>0 then
                    originals[prompt]=prompt.HoldDuration; prompt.HoldDuration=0
                end
            end))
        end
        prompt.HoldDuration=0
    end
    local function setInstant(on)
        instant=on
        for _,c in ipairs(promptConns) do c:Disconnect() end
        promptConns={}
        local saved=originals
        originals={}
        autoHolding={}
        for prompt,value in pairs(saved) do
            if prompt.Parent then prompt.HoldDuration=value end
        end
        if on then
            for _,o in ipairs(Workspace:GetDescendants()) do quick(o) end
            table.insert(promptConns,Workspace.DescendantAdded:Connect(quick))
            table.insert(promptConns,PromptService.PromptShown:Connect(function(prompt)
                quick(prompt)
                if lucky(prompt) then autoHold(prompt,true) end
            end))
            table.insert(promptConns,PromptService.PromptButtonHoldBegan:Connect(function(prompt)
                if lucky(prompt) then autoHold(prompt)
                elseif type(fireproximityprompt)=="function" then pcall(fireproximityprompt,prompt) end
            end))
        end
    end
    gui.Destroying:Connect(function() setInstant(false) end)

    -- wallpaper do tema atual nos menus do perfil
    local function dress(target,z,radius)
        local mono=specialEnabled and specialMode~="RGB"
        if not (wallsOn or mono) then return false end
        if not specialEnabled then paintWallpaper(target,currentThemeName,z,radius)
        elseif mono then paintThemed(target,z,radius,specialMode)
        else paintSpecialWallpaper(target,z,radius) end
        return true
    end
    local function stateKey()
        local key=(specialEnabled and specialMode=="RGB") and "RGB" or currentThemeName
        return key, key.."|"..tostring(wallsOn)
    end

    local function close()
        if spin then spin:Disconnect(); spin=nil end
        local old=gui:FindFirstChild("Profile")
        if old then old:Destroy() end
    end
    local open
    function open(startTab,startExploit)
        close()
        local me=Players.LocalPlayer
        if not me then return end
        local isRGB=specialEnabled and specialMode=="RGB"
        local t=isRGB and {Panel=rgb(10,10,15),Section=rgb(17,17,24),Key=rgb(28,28,38),Accent=specialColor(0),
            Border=specialColor(0),Text=Color3.new(1,1,1)} or theme
        local shownKey,shownState=stateKey()
        local walls=wallsOn or (specialEnabled and specialMode~="RGB")
        local white,gray,soft=t.Text,t.Key,t.Section
        local dim=t.Text:Lerp(t.Panel,.3)
        local function make(class,parent,x,y,w,h,z,color)
            local o=Instance.new(class); o.Position=UDim2.fromOffset(x,y); o.Size=UDim2.fromOffset(w,h)
            o.BorderSizePixel=0; o.ZIndex=z; o.Parent=parent
            if color then o.BackgroundColor3=color else o.BackgroundTransparency=1 end
            return o
        end
        local function text(parent,value,x,y,w,h,size,color,z,font)
            local l=make("TextLabel",parent,x,y,w,h,z)
            l.Text=value; l.TextSize=size; l.TextColor3=color or white; l.Font=font or Enum.Font.GothamMedium
            l.TextXAlignment=Enum.TextXAlignment.Left; l.TextTruncate=Enum.TextTruncate.AtEnd
            return l
        end
        local function box(class,parent,x,y,w,h,z,color,r)
            local o=make(class,parent,x,y,w,h,z,color); corner(o,r or 8)
            if walls then o.BackgroundTransparency=.28 end
            local e=stroke(o,t.Border,1); e.Transparency=.35
            return o
        end
        local function clickable(parent,value,x,y,w,h,z,color)
            local b=box("TextButton",parent,x,y,w,h,z,color or gray)
            b.Text=value; b.TextColor3=white; b.Font=Enum.Font.GothamBold; b.TextSize=12
            return b
        end
        local panel=box("Frame",gui,0,0,500,378,160,t.Panel,12)
        panel.Name="Profile"; panel.AnchorPoint=Vector2.new(.5,.5); panel.Position=UDim2.fromScale(.5,.5)
        panel.Active=true; panel.BackgroundTransparency=.06
        panel:FindFirstChildWhichIsA("UIStroke").Color=t.Accent
        dress(panel,160,12)
        local cam=Workspace.CurrentCamera
        local fit=Instance.new("UIScale"); fit.Parent=panel
        local goal=cam and math.min(1,(cam.ViewportSize.Y-16)/378,(cam.ViewportSize.X-16)/500) or 1
        fit.Scale=goal*.7; tween(fit,.35,{Scale=goal},Enum.EasingStyle.Back)

        local function icon(parent,kind,x,y,z,color)
            local h=make("Frame",parent,x,y,18,18,z)
            local function bar(px,py,w,ht,r,hollow)
                local f=make("Frame",h,px,py,w,ht,z,color); corner(f,r or 1)
                if hollow then f.BackgroundTransparency=1; stroke(f,color,1.4) end
                return f
            end
            local function glyph(value,size)
                local l=make("TextLabel",h,0,0,18,18,z)
                l.Text=value; l.TextSize=size; l.TextColor3=color; l.Font=Enum.Font.GothamBlack
            end
            if kind=="calendar" then bar(2,3,14,13,3,true); bar(2,6,14,2); bar(5,1,2,4); bar(11,1,2,4)
            elseif kind=="person" then bar(6,1,6,6,3); bar(3,9,12,8,4)
            elseif kind=="people" then bar(3,3,5,5,3); bar(11,3,5,5,3); bar(1,10,8,6,3); bar(10,10,8,6,3)
            elseif kind=="server" then bar(2,2,14,6,2,true); bar(2,11,14,6,2,true); bar(5,4,2,2); bar(5,13,2,2)
            elseif kind=="robux" then glyph(utf8.char(0xE002),17)
            elseif kind=="theme" then
                -- paleta de pintor: desenhada em 36x36 e reduzida pela metade
                local art=make("Frame",h,0,0,36,36,z)
                local half=Instance.new("UIScale"); half.Scale=.5; half.Parent=art
                local function inside(x,y,cx,cy,r) return (x-cx)^2+(y-cy)^2<=r*r end
                local cuts={{33.5,17,9},{19.5,7,2.6},{10.5,11,2.6},{8,20,2.6},{14.5,27.5,2.6},{23.5,26.5,3.5}}
                local function filled(x,y)
                    if not inside(x,y,18,18,17) then return false end
                    for _,c in ipairs(cuts) do if inside(x,y,c[1],c[2],c[3]) then return false end end
                    return true
                end
                for y=0,35 do
                    local first
                    for x=0,36 do
                        local on=x<36 and filled(x+.5,y+.5)
                        if on and not first then first=x
                        elseif not on and first then
                            make("Frame",art,first,y,x-first,1,z,color); first=nil
                        end
                    end
                end
            elseif kind=="copy" then bar(3,3,9,11,2,true); bar(7,6,9,11,2,true)
            elseif kind=="at" then glyph("@",15)
            else glyph("×",19) end
        end

        local head=make("ImageLabel",panel,12,8,34,34,161,soft); corner(head,17)
        text(panel,"Perfil do jogador",56,9,300,18,14,white,161,Enum.Font.GothamBold)
        text(panel,"Você",56,27,300,14,10,dim,161)
        make("Frame",panel,0,50,500,1,161,soft)

        -- avatar
        local stage=box("Frame",panel,12,62,200,262,161,t.Section,10)
        local view=make("ViewportFrame",stage,4,4,192,214,162)
        view.Ambient=rgb(200,200,210); view.LightColor=white; view.LightDirection=Vector3.new(0,-.5,1)
        local camera=Instance.new("Camera"); camera.FieldOfView=35; camera.Parent=view; view.CurrentCamera=camera
        local status=text(stage,"",4,100,192,18,11,dim,163); status.TextXAlignment=Enum.TextXAlignment.Center
        local now=clickable(stage,"Atual",8,224,92,28,163)
        local real=clickable(stage,"Real",100,224,92,28,163)
        local models,mode={},"now"
        local realImage=make("ImageLabel",stage,4,8,192,206,162)
        realImage.Image="rbxthumb://type=Avatar&id="..me.UserId.."&w=420&h=420"
        realImage.ScaleType=Enum.ScaleType.Fit; realImage.Visible=false
        local showWorth
        local function show(which)
            mode=which
            showWorth(which)
            now.BackgroundColor3=which=="now" and t.Accent or gray; now.TextColor3=which=="now" and readableText(t.Accent) or white
            real.BackgroundColor3=which=="real" and t.Accent or gray; real.TextColor3=which=="real" and readableText(t.Accent) or white
            for _,m in pairs(models) do m.Parent=nil end
            realImage.Visible=which=="real"; view.Visible=which=="now"
            if which=="real" then status.Text=""; return end
            status.Text="Carregando..."
            task.spawn(function()
                local model=models[which]
                if not model then
                    pcall(function()
                        local char=me.Character
                        local was=char.Archivable; char.Archivable=true
                        model=char:Clone(); char.Archivable=was
                        for _,o in ipairs(model:GetDescendants()) do
                            if o:IsA("BaseScript") then o:Destroy()
                            elseif o:IsA("BasePart") then o.Anchored=true end
                        end
                        model:PivotTo(CFrame.new())
                    end)
                    models[which]=model
                end
                if not panel.Parent or mode~=which then return end
                if not model then status.Text="Avatar indisponível"; return end
                status.Text=""
                model:PivotTo(CFrame.new()); model.Parent=view
                local middle,size=model:GetBoundingBox()
                local dist=math.max(size.Y,size.X)*1.75
                camera.CFrame=CFrame.new(middle.Position+Vector3.new(0,0,-dist),middle.Position)
            end)
        end
        mode=startTab or "now"
        now.MouseButton1Click:Connect(function() show("now") end)
        real.MouseButton1Click:Connect(function() show("real") end)
        spin=RunService.RenderStepped:Connect(function()
            local m=models.now
            if mode=="now" and m and m.Parent then m:PivotTo(CFrame.Angles(0,os.clock()*1.1,0)) end
        end)

        -- nome e etiquetas
        text(panel,me.DisplayName,224,60,264,26,20,white,161,Enum.Font.GothamBlack)
        local chipX=224
        for _,v in ipairs({{"@"..me.Name,96},{"ID "..me.UserId,90}}) do
            local chip=box("TextLabel",panel,chipX,90,v[2],22,161,gray,7)
            chip.Text=v[1]; chip.TextColor3=white; chip.Font=Enum.Font.GothamMedium
            chip.TextScaled=true
            local limit=Instance.new("UITextSizeConstraint"); limit.MaxTextSize=11; limit.Parent=chip
            chipX=chipX+v[2]+5
        end
        local exploitButton=clickable(panel,"Exploit",chipX,90,66,22,161,gray)
        exploitButton.TextSize=11; exploitButton.TextColor3=t.Accent
        local function toggleExploit()
            local old=panel:FindFirstChild("ExploitShade")
            if old then old:Destroy(); return end
            -- fundo que bloqueia os cliques no perfil enquanto o menu esta aberto
            local shade=make("TextButton",panel,0,0,500,378,178,Color3.new(0,0,0))
            shade.Name="ExploitShade"; shade.Text=""; shade.AutoButtonColor=false
            shade.BackgroundTransparency=.45; corner(shade,12)
            local menu=box("Frame",shade,90,79,320,220,180,t.Panel,12)
            menu.BackgroundTransparency=.04
            menu:FindFirstChildWhichIsA("UIStroke").Color=t.Accent
            dress(menu,180,12)
            text(menu,"Exploit",14,10,240,18,15,white,181,Enum.Font.GothamBlack)
            text(menu,"O QUE VOCÊ PODE FAZER",14,38,290,14,10,white,181,Enum.Font.GothamBold)
            local quit=clickable(menu,"X",282,8,28,24,181)
            quit.MouseButton1Click:Connect(function() shade:Destroy() end)
            local option=clickable(menu,"",14,60,292,34,181)
            local function paint()
                option.Text="Instant interaction: "..(instant and "ON" or "OFF")
                option.BackgroundColor3=instant and t.Accent or gray
                option.TextColor3=instant and readableText(t.Accent) or white
            end
            paint()
            option.MouseButton1Click:Connect(function() setInstant(not instant); paint() end)
            local info=box("TextLabel",menu,14,102,292,48,181,t.Section,8)
            info.Text="Interaja com um toque, sem segurar e esperar a barrinha."
            info.TextColor3=white; info.TextSize=11; info.TextWrapped=true; info.Font=Enum.Font.GothamMedium
        end
        exploitButton.MouseButton1Click:Connect(toggleExploit)

        local names,serverNames={},{}
        local listBox
        local function showList(titleText,list)
            if listBox then listBox:Destroy(); listBox=nil; return end
            listBox=box("ScrollingFrame",panel,224,120,264,204,170,t.Section)
            listBox.ScrollBarThickness=3; listBox.CanvasSize=UDim2.fromOffset(0,28+#list*18)
            local title=clickable(listBox,titleText.."  (toque para voltar)",4,4,254,20,171)
            title.TextSize=10
            title.MouseButton1Click:Connect(function() listBox:Destroy(); listBox=nil end)
            for i,n in ipairs(list) do text(listBox,n,10,10+i*18,244,18,11,white,171) end
        end
        local function card(col,row,kind,caption,value,foot,onTap)
            local c=clickable(panel,"",224+col*135,120+row*70,129,64,161)
            c.AutoButtonColor=onTap~=nil
            icon(c,kind,8,13,162,t.Accent)
            text(c,caption,32,6,95,13,10,dim,162)
            local v=text(c,value,32,21,93,20,15,white,162,Enum.Font.GothamBlack)
            local f=text(c,foot,9,45,116,13,9,dim,162)
            if onTap then c.MouseButton1Click:Connect(onTap) end
            return v,f
        end
        local age=me.AccountAge
        card(0,0,"calendar","Idade da conta",age.." dias","Criada em "..os.date("%d/%m/%Y",os.time()-age*86400))
        local friends=card(1,0,"person","Amigos","...","Toque para ver a lista",function() showList("Amigos",names) end)
        local server=card(0,1,"server","No servidor","...","Amigos • toque para ver",function() showList("No servidor",serverNames) end)
        card(1,1,"people","Amigos em comum","-","É você")
        local worth,worthFoot=card(0,2,"robux","Valor do avatar","...","Itens que têm preço")
        local themeValue=card(1,2,"theme","Theme",(shownKey:gsub("_"," ")),"Em uso agora")
        themeValue.TextColor3=t.Accent
        themeValue.TextScaled=true
        do local limit=Instance.new("UITextSizeConstraint"); limit.MaxTextSize=15; limit.Parent=themeValue end

        worth.TextScaled=true
        do local limit=Instance.new("UITextSizeConstraint"); limit.MaxTextSize=15; limit.Parent=worth end

        -- valor da skin: "now" = a que esta no jogo, "real" = a da conta
        local prices,results={},{}
        local Http=game:GetService("HttpService")
        local bundleLists,bundlePrices={},{}
        -- pacote à venda que contém a peça (nil = não há); o 2º retorno indica falha
        local function findBundle(assetId,counted)
            local list=bundleLists[assetId]
            if not list then
                local ok,data=pcall(function()
                    return Http:JSONDecode(game:HttpGet("https://catalog.roblox.com/v1/assets/"..assetId.."/bundles?sortOrder=Asc&limit=10"))
                end)
                if not (ok and type(data)=="table" and type(data.data)=="table") then return nil,true end
                list=data.data; bundleLists[assetId]=list
            end
            -- pacote já somado: não cobra duas vezes
            for _,b in ipairs(list) do if counted[b.id] then return {id=b.id,price=0} end end
            local best,failed
            for _,b in ipairs(list) do
                local info=bundlePrices[b.id]
                if not info then
                    local got,data=pcall(function() return Market:GetProductInfo(b.id,Enum.InfoType.Bundle) end)
                    if got then info=data; bundlePrices[b.id]=data else failed=true end
                end
                if info and (info.IsForSale or info.IsPublicDomain) then
                    local price=info.IsForSale and info.PriceInRobux or 0
                    if not best or price<best.price then best={id=b.id,price=price} end
                end
            end
            return best,(not best) and failed
        end
        local function appraise(which)
            local total,offsale,missed=0,false,false
            local ok=pcall(function()
                local d
                if which=="real" then d=Players:GetHumanoidDescriptionFromUserId(me.UserId)
                else d=me.Character:FindFirstChildOfClass("Humanoid"):GetAppliedDescription() end
                local ids={d.Shirt,d.Pants,d.GraphicTShirt,d.Face,d.Head,d.Torso,d.LeftArm,d.RightArm,d.LeftLeg,d.RightLeg}
                for _,a in ipairs(d:GetAccessories(true)) do table.insert(ids,a.AssetId) end
                local seen,counted={},{}
                for _,id in ipairs(ids) do
                    if id and id>0 and not seen[id] then
                        seen[id]=true
                        local info=prices[id]
                        if not info then
                            local got,data=pcall(function() return Market:GetProductInfo(id) end)
                            if got then info=data; prices[id]=data end
                        end
                        if not info then missed=true
                        elseif info.IsForSale then total=total+(info.PriceInRobux or 0)
                        elseif not info.IsPublicDomain then
                            local bundle,failed=findBundle(id,counted)
                            if bundle then total=total+bundle.price; counted[bundle.id]=true
                            elseif failed then missed=true
                            else offsale=true end
                        end
                    end
                end
            end)
            return {ok=ok,total=total,offsale=offsale,missed=missed}
        end
        local function paintWorth(r)
            worth.Text=r.ok and (r.total.." ROBUX") or "-"
            worthFoot.Text=r.offsale and "inclui itens fora de venda"
                or (r.missed and "alguns itens não carregaram" or "Itens que têm preço")
        end
        function showWorth(which)
            local known=results[which]
            if known then paintWorth(known); return end
            worth.Text="..."; worthFoot.Text="Calculando..."
            task.spawn(function()
                local r=appraise(which)
                if r.ok and not r.missed then results[which]=r end
                if panel.Parent and mode==which then paintWorth(r) end
            end)
        end

        -- botoes
        text(panel,"AÇÕES",12,328,300,14,10,dim,161,Enum.Font.GothamBold)
        local copyId=clickable(panel,"Copiar ID",12,344,154,26,161)
        local copyName=clickable(panel,"Copiar @",173,344,154,26,161)
        local hideProfile=clickable(panel,"Hide perfil",334,344,154,26,161)
        local function copy(b,value,original)
            if type(setclipboard)=="function" and pcall(setclipboard,value) then b.Text="Copiado!"
            else b.Text="Indisponível" end
            task.delay(1.2,function() if b.Parent then b.Text=original end end)
        end
        copyId.MouseButton1Click:Connect(function() copy(copyId,tostring(me.UserId),"Copiar ID") end)
        copyName.MouseButton1Click:Connect(function() copy(copyName,me.Name,"Copiar @") end)
        hideProfile.MouseButton1Click:Connect(close)
        show(mode)
        if startExploit then toggleExploit() end
        -- acompanha a troca de tema e o RGB
        local watch
        watch=RunService.RenderStepped:Connect(function()
            if not panel.Parent then watch:Disconnect(); return end
            local key,state=stateKey()
            if state~=shownState then
                watch:Disconnect()
                open(mode,panel:FindFirstChild("ExploitShade")~=nil); return
            end
            if key=="RGB" and themeValue then
                local c=specialColor(0)
                themeValue.TextColor3=c
                panel:FindFirstChildWhichIsA("UIStroke").Color=c
            end
        end)

        -- dados que demoram
        task.spawn(function()
            pcall(function()
                head.Image=Players:GetUserThumbnailAsync(me.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
            end)
        end)
        task.spawn(function()
            local ok=pcall(function()
                local pages=Players:GetFriendsAsync(me.UserId)
                while true do
                    for _,item in ipairs(pages:GetCurrentPage()) do table.insert(names,item.Username) end
                    if pages.IsFinished then break end
                    pages:AdvanceToNextPageAsync()
                end
            end)
            if panel.Parent then friends.Text=ok and tostring(#names) or "-" end
        end)
        task.spawn(function()
            for _,other in ipairs(Players:GetPlayers()) do
                if other~=me then
                    local ok,isFriend=pcall(function() return me:IsFriendsWith(other.UserId) end)
                    if ok and isFriend then table.insert(serverNames,other.Name) end
                end
            end
            if panel.Parent then server.Text=tostring(#serverNames) end
        end)
    end
    track(reset.MouseButton1Click:Connect(function()
        if gui:FindFirstChild("Profile") then close() else open() end
    end))
    track(hide.MouseButton1Click:Connect(close))
end

--==================================================
-- ESCONDER MENU E ARRASTAR BOTAO M
--==================================================
track(hide.MouseButton1Click:Connect(function() main.Visible=false; reopen.Visible=true end))

local draggingM=false
local movedM=false
local dragStartM=nil
local buttonStartM=nil
local activeInputM=nil
local DRAG_THRESHOLD=6

track(reopen.InputBegan:Connect(function(input)
    if input.UserInputType~=Enum.UserInputType.Touch and input.UserInputType~=Enum.UserInputType.MouseButton1 then return end
    draggingM=true; movedM=false; activeInputM=input
    dragStartM=input.Position
    buttonStartM=reopen.AbsolutePosition
end))

track(UIS.InputChanged:Connect(function(input)
    if not draggingM then return end
    local mouseMove=input.UserInputType==Enum.UserInputType.MouseMovement
    local touchMove=input==activeInputM
    if not mouseMove and not touchMove then return end
    local delta=input.Position-dragStartM
    if math.abs(delta.X)>DRAG_THRESHOLD or math.abs(delta.Y)>DRAG_THRESHOLD then movedM=true end
    if movedM then
        local x=buttonStartM.X+delta.X
        local y=buttonStartM.Y+delta.Y
        local cam=Workspace.CurrentCamera
        if cam then
            local v=cam.ViewportSize
            x=math.clamp(x,0,math.max(0,v.X-reopen.AbsoluteSize.X))
            y=math.clamp(y,0,math.max(0,v.Y-reopen.AbsoluteSize.Y))
        end
        reopen.Position=UDim2.fromOffset(x,y)
    end
end))

track(UIS.InputEnded:Connect(function(input)
    if not draggingM or input~=activeInputM then return end
    draggingM=false; activeInputM=nil
    if not movedM then main.Visible=true; reopen.Visible=false end
end))

-- TECLA DO MENU (somente PC): C por padrão, pode ser trocada
do
    local menuKey=Enum.KeyCode.C
    local pressing,popup,keyButton,restoreKeyboard=nil,nil,nil,false
    local digits={"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"}
    local shortNames={LeftShift="SHIFT",RightShift="SHIFT",LeftControl="CTRL",LeftAlt="ALT",Return="ENTER",Space="ESPAÇO"}
    local labels={Space="Space",space="Space",["␣"]="Space",Tab="Tab",Enter="Return",["↵"]="Return",
        Caps="CapsLock",Shift="LeftShift",["⇧"]="LeftShift",Ctrl="LeftControl",Alt="LeftAlt",
        Del="Delete",Clr="Backspace",["⌫"]="Backspace",["↑"]="Up",["↓"]="Down",["←"]="Left",["→"]="Right",
        [","]="Comma",["."]="Period",[";"]="Semicolon",["'"]="Quote",["/"]="Slash",["\\"]="BackSlash",
        ["-"]="Minus",["="]="Equals",["["]="LeftBracket",["]"]="RightBracket",["`"]="Backquote"}
    local function keyName()
        local n=menuKey.Name
        for i,d in ipairs(digits) do if d==n then return tostring(i-1) end end
        return shortNames[n] or n:upper()
    end
    local function paintKey()
        if keyButton then keyButton.Text=captureKey and "[...]" or "["..keyName().."]" end
    end
    local function stopCapture()
        if not captureKey then return end
        captureKey=nil
        if restoreKeyboard then restoreKeyboard=false; showMobileKeyboard(false) end
        paintKey()
    end
    local function choose(code)
        menuKey=code; stopCapture()
        showToast("Tecla para abrir o menu ["..keyName().."]")
    end
    -- tecla clicada no teclado virtual
    local function fromScreen(label)
        if label=="Esc" then stopCapture(); return true end
        local name=labels[label]
        if not name then
            if label:match("^%a$") or label:match("^F%d+$") then name=label:upper()
            elseif label:match("^%d$") then name=digits[tonumber(label)+1] end
        end
        if not name then return false end
        choose(Enum.KeyCode[name])
        return true
    end
    local function closePopup()
        stopCapture()
        if popup then popup:Destroy(); popup,keyButton=nil,nil end
    end
    local function isPC() return UIS.KeyboardEnabled and UIS.MouseEnabled and not UIS.TouchEnabled end
    local function closeMenu()
        closePopup(); main.Visible=false; reopen.Visible=true
        if picker then picker.Visible=false end
    end
    local closeOnRelease=false
    local function openPopup()
        if popup then return end
        popup=Instance.new("Frame"); popup.Name="KbTool"; popup.Size=UDim2.fromOffset(310,88)
        popup.AnchorPoint=Vector2.new(.5,0); popup.Position=UDim2.new(.5,0,0,140)
        popup.BackgroundColor3=theme.Panel; popup.BorderSizePixel=0; popup.Active=true
        popup.ZIndex=190; popup.Parent=gui; corner(popup,12); stroke(popup,theme.Accent,1.5)
        local function item(class,value,x,y,w,h,color,textColor)
            local o=Instance.new(class); o.Position=UDim2.fromOffset(x,y); o.Size=UDim2.fromOffset(w,h)
            o.BackgroundColor3=color; o.Text=value; o.TextColor3=textColor; o.Font=Enum.Font.GothamBold
            o.TextSize=13; o.BorderSizePixel=0; o.ZIndex=191; o.Parent=popup; corner(o,8)
            return o
        end
        item("TextLabel","Tecla para abrir menu",14,40,180,34,theme.Section,theme.Text)
        keyButton=item("TextButton","",202,40,94,34,theme.Accent,readableText(theme.Accent))
        paintKey()
        item("TextButton","X",268,8,28,24,theme.Key,theme.KeyText).Activated:Connect(closePopup)
        keyButton.Activated:Connect(function()
            if captureKey then stopCapture()
            elseif menuKey~=Enum.KeyCode.C then choose(Enum.KeyCode.C) -- volta para a C
            else
                captureKey=fromScreen; paintKey()
                if not mobileKeyboard.Visible then restoreKeyboard=true; showMobileKeyboard(true) end
            end
        end)
    end

    track(UIS.InputBegan:Connect(function(input,processed)
        if not isPC() or input.UserInputType~=Enum.UserInputType.Keyboard then return end
        if captureKey then
            if input.KeyCode==Enum.KeyCode.Escape then stopCapture()
            elseif input.KeyCode~=Enum.KeyCode.Unknown then choose(input.KeyCode) end
            return
        end
        if input.KeyCode~=menuKey or processed or UIS:GetFocusedTextBox() then return end
        -- ignora a tecla apertada pelo próprio teclado virtual
        for k in pairs(heldInputs) do if k==menuKey.Name:upper() or k==keyName() then return end end
        closeOnRelease=main.Visible
        if reopen.Visible then
            main.Visible=true; reopen.Visible=false
            showToast("Para configurar e trocar de tecla, segure na tecla ["..keyName().."] sem soltar")
        end
        local press={}
        pressing=press
        task.delay(.8,function()
            if pressing==press and main.Visible then closeOnRelease=false; openPopup() end
        end)
    end))
    track(UIS.InputEnded:Connect(function(input)
        if input.KeyCode~=menuKey then return end
        -- toque rápido com o menu aberto fecha; segurar abre a troca de tecla
        if pressing and closeOnRelease then closeMenu() end
        pressing,closeOnRelease=nil,false
    end))

    if isPC() then
        task.spawn(function()
            while loading.Parent do task.wait(.2) end
            showToast("Tecla para abrir o menu ["..keyName().."]")
        end)
    end
end

-- TAGS CUSTOMIZADAS: IMPERATRIZ e DEUS IMPERADOR
local function setupTags()
    local Players=game:GetService("Players")
    local me=Players.LocalPlayer
    local royal=pcall(function() return Enum.Font.GrenzeGotisch end) and Enum.Font.GrenzeGotisch or Enum.Font.Antique
    local function cycle(list,t)
        t=t%#list
        local i=math.floor(t)
        return list[i+1]:Lerp(list[(i+1)%#list+1],t-i)
    end
    local function sequence(list,t)
        local points={}
        for i=0,4 do table.insert(points,ColorSequenceKeypoint.new(i/4,cycle(list,t+i))) end
        return ColorSequence.new(points)
    end
    local function text(parent,value,size,position,z,outline)
        local l=Instance.new("TextLabel"); l.BackgroundTransparency=1; l.Text=value; l.Font=royal
        l.TextScaled=true; l.TextColor3=Color3.new(1,1,1); l.Size=size; l.Position=position
        l.AnchorPoint=Vector2.new(.5,.5); l.ZIndex=z; l.Parent=parent
        -- contorno só nas letras (sem retângulo em volta)
        local s=Instance.new("UIStroke"); s.Color=outline; s.Thickness=2
        s.ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual; s.Parent=l
        return l,s
    end
    local function shape(parent,color,alpha,w,h,z)
        local f=Instance.new("Frame"); f.AnchorPoint=Vector2.new(.5,.5); f.Position=UDim2.fromScale(.5,.5)
        f.Size=UDim2.fromOffset(w,h); f.BackgroundColor3=color; f.BackgroundTransparency=alpha
        f.BorderSizePixel=0; f.ZIndex=z; f.Parent=parent
        return f
    end
    local function move(o,time,goal,style,direction)
        local t=TweenService:Create(o,TweenInfo.new(time,style or Enum.EasingStyle.Quint,direction or Enum.EasingDirection.Out),goal)
        t:Play(); return t
    end

    -- sons gerados aqui mesmo (arquivo WAV), sem depender de IDs do Roblox
    local sounds={}
    local RATE=16000
    local function wave(name,seconds,sample)
        if type(writefile)~="function" then return end
        local asset=getcustomasset or getsynasset
        if type(asset)~="function" then return end
        pcall(function()
            local function u32(n) return string.char(n%256,math.floor(n/256)%256,math.floor(n/65536)%256,math.floor(n/16777216)%256) end
            local function u16(n) return string.char(n%256,math.floor(n/256)%256) end
            local total=math.floor(RATE*seconds)
            local chunks={"RIFF",u32(36+total*2),"WAVEfmt ",u32(16),u16(1),u16(1),u32(RATE),u32(RATE*2),u16(2),u16(16),"data",u32(total*2)}
            for i=0,total-1 do
                local t=i/RATE
                local fade=math.min(1,t*8,(seconds-t)*1.6)
                local v=math.floor(math.clamp(sample(t)*fade,-1,1)*30000)
                table.insert(chunks,u16(v%65536))
                if i%4000==3999 then task.wait() end
            end
            writefile(name,table.concat(chunks))
            sounds[name]=asset(name)
        end)
    end
    local sin,exp,tau=math.sin,math.exp,math.pi*2
    local function voidSound(t)
        -- zumbido do vazio, coro grave, tambores de guerra e sino de catedral
        local v=(sin(tau*41*t)+sin(tau*41.6*t)+sin(tau*61.7*t))*.12
        local swell=math.min(1,t/1.5)
        for i,f in ipairs({110,130.8,164.8,220}) do
            v=v+sin(tau*f*t+sin(tau*(4+i*.3)*t)*1.6)*.055*swell
        end
        for _,at in ipairs({0,.9,1.8}) do
            local d=t-at
            if d>=0 then v=v+(sin(tau*(48+60*exp(-d*18))*d)*.6+(math.random()-.5)*.35*exp(-d*30))*exp(-d*4.5) end
        end
        local d=t-1.9
        if d>=0 then
            for i,f in ipairs({98,196.9,235,294,401}) do v=v+sin(tau*f*d)*exp(-d*(.8+i*.25))*.1 end
        end
        return v
    end
    local wind=0
    local function iceSound(t)
        -- vento gelado, sinos de cristal e acorde real
        wind=wind*.93+(math.random()-.5)*.07
        local v=wind*(1.2+sin(tau*.7*t))
        for i,f in ipairs({1318.5,1661,1975.5,2637,2217,3322}) do
            local d=t-(i-1)*.22
            if d>=0 then v=v+(sin(tau*f*d)+sin(tau*f*2.76*d)*.3)*exp(-d*3)*.13 end
        end
        for _,f in ipairs({329.6,415.3,493.9}) do v=v+sin(tau*f*t)*.045*math.min(1,t) end
        return v
    end
    task.spawn(function()
        wave("medal_void.wav",4,voidSound)
        wave("medal_gelo.wav",3.6,iceSound)
    end)
    local function play(name)
        if not sounds[name] then return end
        local sound=Instance.new("Sound"); sound.SoundId=sounds[name]; sound.Volume=1
        sound.Parent=game:GetService("SoundService"); sound:Play()
        sound.Ended:Connect(function() sound:Destroy() end)
    end

    local show=nil
    local function stage(duration,build)
        if show then return end
        show=Instance.new("ScreenGui"); show.Name="MedalTagShow"; show.IgnoreGuiInset=true
        show.DisplayOrder=1001; show.ResetOnSpawn=false; show.Parent=me.PlayerGui
        local current=show
        local update=build(current)
        local start=os.clock()
        local spin
        spin=RunService.RenderStepped:Connect(function()
            if show~=current then spin:Disconnect(); return end
            update(os.clock()-start)
        end)
        task.delay(duration,function()
            if show~=current then return end
            for _,o in ipairs(current:GetDescendants()) do
                if o:IsA("TextLabel") then move(o,.7,{TextTransparency=1})
                elseif o:IsA("Frame") then move(o,.7,{BackgroundTransparency=1})
                elseif o:IsA("UIStroke") then move(o,.7,{Transparency=1}) end
            end
            task.wait(.75)
            if show==current then show:Destroy(); show=nil end
        end)
    end

    -- IMPERATRIZ: reino de gelo medieval
    local blues={rgb(0,170,255),rgb(90,235,255),rgb(20,70,255),rgb(190,245,255),rgb(0,120,255)}
    local ice=rgb(200,244,255)
    local function frost(screen)
        local shade=shape(screen,rgb(3,14,44),1,0,0,1); shade.Size=UDim2.fromScale(1,1)
        move(shade,.5,{BackgroundTransparency=.28})
        -- geada avançando pelas bordas
        for _,e in ipairs({{.5,0,1,.3,90},{.5,1,1,.3,-90},{0,.5,.22,1,0},{1,.5,.22,1,180}}) do
            local f=shape(screen,ice,0,0,0,2); f.Position=UDim2.fromScale(e[1],e[2]); f.Size=UDim2.fromScale(e[3],e[4])
            local g=Instance.new("UIGradient"); g.Rotation=e[5]
            g.Transparency=NumberSequence.new(.15,1); g.Parent=f
        end
        -- estalactites caindo do topo e pontas subindo do chão
        for i=0,23 do
            for _,top in ipairs({true,false}) do
                local height=math.random(50,top and 170 or 110)
                for k=0,3 do
                    local part=shape(screen,cycle(blues,i*.3+k*.5):Lerp(ice,.45),.1+k*.1,(4-k)*8,height/4+2,4)
                    part.AnchorPoint=Vector2.new(.5,top and 0 or 1)
                    part.Position=UDim2.new((i+.5)/24,0,top and 0 or 1,top and -200 or 200)
                    task.delay(math.random()*.5,function()
                        move(part,.45,{Position=UDim2.new((i+.5)/24,0,top and 0 or 1,(top and 1 or -1)*k*height/4)},Enum.EasingStyle.Back)
                    end)
                end
            end
        end
        -- flocos de neve
        local flakes={}
        for i=1,34 do
            local size=math.random(12,30)
            local holder=shape(screen,ice,1,size,size,5)
            for a=0,2 do shape(holder,ice,.1,size,2,5).Rotation=a*60 end
            local x=math.random()
            holder.Position=UDim2.fromScale(x,-math.random()*.9)
            move(holder,math.random(30,48)/10,{Position=UDim2.fromScale(x+(math.random()-.5)*.25,1.1)},Enum.EasingStyle.Linear)
            flakes[i]=holder
        end
        -- coroa de gelo desenhada
        local crown=shape(screen,ice,1,240,120,8); crown.Position=UDim2.fromScale(.5,-.25)
        for i,h in ipairs({46,66,94,66,46}) do
            for k=0,4 do
                shape(crown,cycle(blues,i+k*.4):Lerp(ice,.5),0,(5-k)*6,h/5+2,9).Position=UDim2.fromOffset(i*44-12,92-k*h/5)
            end
            local jewel=shape(crown,cycle(blues,i),0,10,10,10); jewel.Rotation=45
            jewel.Position=UDim2.fromOffset(i*44-12,92-h-6)
        end
        shape(crown,ice,0,210,16,9).Position=UDim2.fromOffset(120,104)
        move(crown,1.1,{Position=UDim2.fromScale(.5,.3)},Enum.EasingStyle.Bounce)
        local title=text(screen,"Imperatriz",UDim2.fromScale(0,0),UDim2.fromScale(.5,.54),11,rgb(0,25,90))
        move(title,1,{Size=UDim2.fromScale(.8,.24)},Enum.EasingStyle.Back)
        local gradient=Instance.new("UIGradient"); gradient.Parent=title
        local motto=text(screen,"~ Soberana do Reino de Gelo ~",UDim2.fromScale(.6,.07),UDim2.fromScale(.5,.72),11,rgb(0,25,90))
        motto.TextTransparency=1
        task.delay(.9,function() move(motto,.6,{TextTransparency=0}) end)
        -- explosão de cristais no centro
        task.delay(.8,function()
            if not screen.Parent then return end
            for i=1,30 do
                local a=i/30*math.pi*2
                local shard=shape(screen,cycle(blues,i*.3),.1,math.random(16,34),5,7)
                shard.Rotation=math.deg(a)
                move(shard,1.2,{Position=UDim2.new(.5,math.cos(a)*600,.5,math.sin(a)*600),BackgroundTransparency=1})
            end
        end)
        return function(t)
            gradient.Color=sequence(blues,t*2.5); title.Rotation=math.sin(t*3)*1.5
            for i,f in ipairs(flakes) do f.Rotation=t*60+i*20 end
        end
    end

    -- DEUS IMPERADOR: o vazio
    local voids={rgb(70,40,120),rgb(190,180,205),rgb(30,12,55),rgb(120,80,170),rgb(45,20,80)}
    local function abyss(screen)
        local shade=shape(screen,rgb(0,0,0),1,0,0,1); shade.Size=UDim2.fromScale(1,1)
        move(shade,.9,{BackgroundTransparency=.08})
        -- anéis se fechando no centro
        for i=0,6 do
            task.delay(i*.24,function()
                if not screen.Parent then return end
                local ring=shape(screen,rgb(0,0,0),1,1700,1700,2); corner(ring,2000)
                local edge=stroke(ring,cycle(voids,i),2)
                move(ring,1.3,{Size=UDim2.fromOffset(120,120)},Enum.EasingStyle.Quart,Enum.EasingDirection.In)
                move(edge,1.3,{Thickness=7},Enum.EasingStyle.Linear)
                task.delay(1.35,function() ring:Destroy() end)
            end)
        end
        local pillar=shape(screen,rgb(190,180,205),.75,4,0,3)
        local soft=Instance.new("UIGradient"); soft.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),
            NumberSequenceKeypoint.new(.5,0),NumberSequenceKeypoint.new(1,1)}); soft.Parent=pillar
        move(pillar,.8,{Size=UDim2.new(0,70,1.2,0)})
        local hole=shape(screen,rgb(0,0,0),0,0,0,4); corner(hole,2000)
        local rim=stroke(hole,rgb(120,80,170),4)
        task.delay(1.2,function() move(hole,1,{Size=UDim2.fromOffset(330,330)},Enum.EasingStyle.Back) end)
        local runes={}
        for i,glyph in ipairs({"ᚠ","ᚦ","ᚱ","ᛉ","ᛟ","ᛞ","ᛇ","ᚺ","ᛏ","ᛒ","ᛗ","ᚹ"}) do
            local rune=text(screen,glyph,UDim2.fromOffset(34,34),UDim2.fromScale(.5,.5),6,rgb(30,12,55))
            rune.Font=Enum.Font.Arial; rune.TextColor3=rgb(160,140,190); rune.TextTransparency=1
            task.delay(1+i*.07,function() move(rune,.5,{TextTransparency=0}) end)
            runes[i]=rune
        end
        local embers={}
        for i=1,45 do
            local size=math.random(3,9)
            local ember=shape(screen,cycle(voids,i*.7),.25,size,size,5); ember.Rotation=45
            ember.Position=UDim2.fromScale(math.random(),1+math.random()*.5)
            move(ember,math.random(30,55)/10,{Position=UDim2.fromScale(math.random(),-.1),Rotation=400},Enum.EasingStyle.Sine)
            embers[i]=ember
        end
        -- eclipse atrás do trono
        local corona=shape(screen,rgb(0,0,0),0,0,0,3); corona.Position=UDim2.fromScale(.5,.4); corner(corona,2000)
        local coronaEdge=stroke(corona,rgb(140,90,210),9)
        task.delay(.5,function() move(corona,1.2,{Size=UDim2.fromOffset(250,250)}) end)
        -- estandartes negros descendo dos lados
        for _,x in ipairs({.1,.24,.76,.9}) do
            local banner=shape(screen,rgb(12,6,22),.05,62,0,5); banner.AnchorPoint=Vector2.new(.5,0)
            banner.Position=UDim2.fromScale(x,0)
            local trim=stroke(banner,rgb(110,75,170),2)
            move(banner,1,{Size=UDim2.new(0,62,(x<.2 or x>.8) and .72 or .52,0)},Enum.EasingStyle.Back)
            local sign=shape(banner,rgb(170,160,190),.2,18,18,6); sign.Position=UDim2.fromScale(.5,.6); sign.Rotation=45
        end
        -- coroa de ferro
        local crown=shape(screen,rgb(0,0,0),1,220,110,8); crown.Position=UDim2.fromScale(.5,-.3)
        for i,h in ipairs({50,72,104,72,50}) do
            for k=0,4 do
                local piece=shape(crown,rgb(8,3,14),0,(5-k)*6,h/5+2,9); piece.Position=UDim2.fromOffset(i*40-10,90-k*h/5)
                stroke(piece,rgb(120,90,175),1)
            end
        end
        shape(crown,rgb(8,3,14),0,200,18,10).Position=UDim2.fromOffset(110,100)
        task.delay(.8,function() move(crown,1,{Position=UDim2.fromScale(.5,.2)},Enum.EasingStyle.Bounce) end)
        -- espadas cravando no chão
        for i,x in ipairs({.18,.33,.67,.82}) do
            local sword=shape(screen,rgb(0,0,0),1,50,230,7); sword.Position=UDim2.fromScale(x,-.4)
            shape(sword,rgb(190,180,205),.05,10,160,7).Position=UDim2.fromOffset(25,140)
            shape(sword,rgb(40,20,70),0,48,10,8).Position=UDim2.fromOffset(25,60)
            shape(sword,rgb(15,8,28),0,9,42,8).Position=UDim2.fromOffset(25,36)
            task.delay(1+i*.14,function()
                move(sword,.35,{Position=UDim2.fromScale(x,.76)},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
            end)
        end
        local title=text(screen,"Deus Imperador",UDim2.fromScale(.8,.19),UDim2.fromScale(.5,.47),11,rgb(25,8,45))
        title.TextTransparency=1
        local gradient=Instance.new("UIGradient"); gradient.Parent=title
        task.delay(1.7,function() move(title,1,{TextTransparency=0}) end)
        -- "Medal Owner": o nome inteiro surge já aceso, com um reflexo passando
        local owner=text(screen,"MEDAL OWNER",UDim2.fromScale(0,0),UDim2.fromScale(.5,.65),12,rgb(95,45,180))
        local shine=Instance.new("UIGradient"); shine.Rotation=15; shine.Parent=owner
        shine.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,rgb(215,195,255)),ColorSequenceKeypoint.new(.42,rgb(215,195,255)),
            ColorSequenceKeypoint.new(.5,rgb(255,255,255)),ColorSequenceKeypoint.new(.58,rgb(215,195,255)),
            ColorSequenceKeypoint.new(1,rgb(215,195,255))})
        task.delay(2.1,function()
            move(owner,.5,{Size=UDim2.fromScale(.5,.1)},Enum.EasingStyle.Back)
        end)
        -- tremor da tela quando os tambores batem
        for _,at in ipairs({.05,.9,1.8}) do
            task.delay(at,function()
                if not screen.Parent then return end
                local hit=shape(screen,rgb(90,50,150),.6,0,0,2); hit.Size=UDim2.fromScale(1,1)
                move(hit,.35,{BackgroundTransparency=1})
            end)
        end
        -- céu estrelado
        local sky={}
        for i=1,70 do
            local size=math.random(2,5)
            local star=shape(screen,rgb(225,215,255),1,size,size,2); corner(star,4)
            star.Position=UDim2.fromScale(math.random(),math.random()); sky[i]=star
        end
        -- raios girando atrás do eclipse
        local beams={}
        for i=1,10 do
            local beam=shape(screen,rgb(150,105,235),1,1600,i%2==0 and 16 or 7,2); beam.Position=UDim2.fromScale(.5,.4)
            local fade=Instance.new("UIGradient"); fade.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),
                NumberSequenceKeypoint.new(.5,0),NumberSequenceKeypoint.new(1,1)}); fade.Parent=beam
            beams[i]=beam
            task.delay(.7,function() move(beam,1.2,{BackgroundTransparency=.45}) end)
        end
        -- ondas de choque nos tambores
        for _,at in ipairs({.05,.9,1.8}) do
            task.delay(at,function()
                if not screen.Parent then return end
                local wave=shape(screen,rgb(0,0,0),1,40,40,9); wave.Position=UDim2.fromScale(.5,.4); corner(wave,2000)
                local edge=stroke(wave,rgb(215,195,255),8)
                move(wave,.8,{Size=UDim2.fromOffset(1500,1500)})
                move(edge,.8,{Transparency=1,Thickness=1},Enum.EasingStyle.Linear)
            end)
        end
        return function(t)
            for i,beam in ipairs(beams) do beam.Rotation=i*18+t*22 end
            for i,star in ipairs(sky) do
                star.BackgroundTransparency=t<.5 and 1 or .15+math.abs(math.sin(t*3+i))*.75
            end
            gradient.Color=sequence({rgb(215,205,225),rgb(110,80,160),rgb(190,170,125)},t)
            rim.Color=cycle(voids,t*1.5)
            coronaEdge.Thickness=8+math.sin(t*6)*4
            coronaEdge.Color=cycle(voids,t*2)
            shine.Offset=Vector2.new((t*.8)%2-1,0)
        end
    end

    local tags={
        {id=2644412695,name="Imperatriz",colors=blues,outline=rgb(0,25,90),speed=1.8,scene=frost,sound="medal_gelo.wav"},
        {id=5515104124,name="Deus Imperador",colors={rgb(215,205,225),rgb(110,75,165),rgb(160,140,105),rgb(75,45,125)},
            outline=rgb(8,2,16),speed=.8,scene=abyss,sound="medal_void.wav"},
    }

    -- aura do vazio (partes locais em volta do personagem)
    local function buildAura(character,icy)
        local root=character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local aura={objects={},character=character,root=root}
        local function add(o,parent) o.Parent=parent; table.insert(aura.objects,o); return o end
        local function part(size,color,material,alpha,shape)
            local b=Instance.new("Part"); b.Anchored=true; b.CanCollide=false; b.CanTouch=false; b.CanQuery=false
            b.Massless=true; b.CastShadow=false; if shape then b.Shape=shape end
            b.Size=size; b.Color=color; b.Material=material; b.Transparency=alpha
            return add(b,Workspace)
        end
        local neon,metal=Enum.Material.Neon,Enum.Material.Metal
        -- espada: lâmina, ponta, fio brilhante, guarda, cabo e pomo (ponta para baixo)
        local function sword(blade,edge,guard,material)
            return {
                {part(Vector3.new(.2,1.15,.06),blade,material,icy and .15 or 0),CFrame.new(0,-.1,0)},
                {part(Vector3.new(.142,.142,.058),blade,material,icy and .15 or 0),CFrame.new(0,-.675,0)*CFrame.Angles(0,0,math.pi/4)},
                {part(Vector3.new(.045,1.05,.075),edge,neon,0),CFrame.new(0,-.08,0)},
                {part(Vector3.new(.62,.09,.13),guard,material,0),CFrame.new(0,.52,0)},
                {part(Vector3.new(.09,.34,.09),guard:Lerp(Color3.new(0,0,0),.5),metal,0),CFrame.new(0,.73,0)},
                {part(Vector3.new(.17,.17,.17),edge,neon,0,Enum.PartType.Ball),CFrame.new(0,.97,0)}}
        end
        local swords={}
        for i=1,6 do
            if icy then swords[i]=sword(rgb(165,228,255),rgb(240,253,255),rgb(70,160,255),Enum.Material.Glass)
            else swords[i]=sword(rgb(22,18,32),rgb(150,90,255),rgb(60,45,90),metal) end
        end
        local function sparkle(color,size,rate,speed)
            local e=Instance.new("ParticleEmitter"); e.Texture="rbxasset://textures/particles/sparkles_main.dds"
            e.Color=ColorSequence.new(color); e.LightEmission=1; e.Rate=rate; e.Lifetime=NumberRange.new(1,1.8)
            e.Speed=NumberRange.new(speed*.4,speed); e.EmissionDirection=Enum.NormalId.Top; e.SpreadAngle=Vector2.new(30,30)
            e.Size=NumberSequence.new(size,0); e.Transparency=NumberSequence.new(0,1); e.Rotation=NumberRange.new(0,360)
            add(e,root)
        end
        local light=Instance.new("PointLight"); light.Color=icy and rgb(90,200,255) or rgb(150,110,255)
        light.Range=12; light.Brightness=1.8; add(light,root)
        local glow=Instance.new("Highlight"); glow.Adornee=character
        glow.FillColor=rgb(90,190,255); glow.FillTransparency=icy and .8 or 1
        glow.OutlineColor=icy and rgb(190,245,255) or rgb(185,160,255)
        glow.DepthMode=Enum.HighlightDepthMode.Occluded; add(glow,character)

        local halo,rays,stars={},{},{}
        if icy then
            sparkle(rgb(220,248,255),.5,24,2.5)
            for i=1,16 do -- diadema de gelo
                halo[i]=part(Vector3.new(.1,i%2==0 and .55 or .25,.1),rgb(190,245,255),neon,.15)
            end
        else
            sparkle(rgb(190,160,255),.45,20,2); sparkle(rgb(245,240,255),.25,14,3.5)
            -- disco divino nas costas com raios, e duas órbitas de estrelas
            for i=1,32 do halo[i]=part(Vector3.new(.35,.07,.07),i%2==0 and rgb(235,228,255) or rgb(145,95,240),neon,.05) end
            for i=1,12 do rays[i]=part(Vector3.new(.06,i%2==0 and 1.1 or .6,.05),rgb(180,145,255),neon,.25) end
            for i=1,20 do
                local size=i%5==0 and .22 or .12
                stars[i]=part(Vector3.new(size,size,size),i%3==0 and rgb(255,255,255) or rgb(165,120,255),neon,.05,Enum.PartType.Ball)
            end
        end

        aura.update=function(t,head)
            local base=root.Position
            for i,pieces in ipairs(swords) do
                local angle=t*.9+i*math.pi/3
                local frame=CFrame.new(base+Vector3.new(math.cos(angle)*3,math.sin(t*2+i)*.35,math.sin(angle)*3))
                    *CFrame.Angles(0,-angle+math.pi/2,0)*CFrame.Angles(0,0,math.sin(t*1.5+i)*.08)
                for _,piece in ipairs(pieces) do piece[1].CFrame=frame*piece[2] end
            end
            if icy then
                for i,h in ipairs(halo) do
                    local angle=t*.4+i/16*math.pi*2
                    h.CFrame=CFrame.new(head.Position+Vector3.new(math.cos(angle)*1.25,1.15,math.sin(angle)*1.25))
                        *CFrame.Angles(0,-angle+math.pi/2,0)
                end
                return
            end
            local back=root.CFrame*CFrame.new(0,1,1.1)
            for i,h in ipairs(halo) do
                local angle=i/32*math.pi*2+t*.3
                h.CFrame=back*CFrame.new(math.cos(angle)*1.7,math.sin(angle)*1.7,0)*CFrame.Angles(0,0,angle+math.pi/2)
            end
            for i,r in ipairs(rays) do
                local angle=i/12*math.pi*2-t*.25
                local reach=1.85+r.Size.Y/2+math.sin(t*3+i)*.08
                r.CFrame=back*CFrame.Angles(0,0,angle)*CFrame.new(0,reach,0)
            end
            for i,star in ipairs(stars) do
                local first=i<=10
                local angle=(first and t*1.4 or -t*1.1)+i/10*math.pi*2
                local tilt=CFrame.new(base)*CFrame.Angles(math.rad(first and 24 or -28),0,math.rad(first and 12 or -10))
                star.CFrame=tilt*CFrame.new(math.cos(angle)*2.2,0,math.sin(angle)*2.2)
            end
        end
        return aura
    end
    -- aura de chamas sob os pés e pegadas que encolhem ao andar
    local trail=Instance.new("Folder"); trail.Name="MedalAura"; trail.Parent=Workspace
    local FIRE="rbxasset://textures/particles/fire_main.dds"
    local function host(size)
        local b=Instance.new("Part"); b.Anchored=true; b.CanCollide=false; b.CanTouch=false; b.CanQuery=false
        b.CastShadow=false; b.Transparency=1; b.Size=Vector3.new(size,.05,size); b.Parent=trail
        return b
    end
    local function flame(parent,color,from,to,life,rate,emission,flatten,depth)
        local e=Instance.new("ParticleEmitter"); e.Texture=FIRE; e.Color=ColorSequence.new(color)
        e.LightEmission=emission; e.LightInfluence=0; e.Brightness=2
        e.Size=NumberSequence.new(from,to); e.Lifetime=NumberRange.new(life*.75,life); e.Rate=rate
        e.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(.75,.1),
            NumberSequenceKeypoint.new(1,1)})
        e.Rotation=NumberRange.new(0,360); e.RotSpeed=NumberRange.new(-60,60); e.ZOffset=depth or 0
        e.Shape=Enum.ParticleEmitterShape.Disc; e.EmissionDirection=Enum.NormalId.Top
        if flatten then
            e.Orientation=Enum.ParticleOrientation.VelocityPerpendicular; e.Speed=NumberRange.new(.05,.08)
        else e.Speed=NumberRange.new(.4,1.2) end
        e.Parent=parent
        return e
    end
    local function palette(icy)
        if icy then return rgb(240,252,255),rgb(60,185,255),rgb(20,100,255),1 end
        return rgb(0,0,0),rgb(6,0,12),rgb(110,40,200),0
    end
    local function dropFeet(entry)
        if not entry.feet then return end
        entry.feet.pool:Destroy()
        entry.feet=nil
    end
    local function footprint(icy,position)
        local core,body,edge,emission=palette(icy)
        local mark=host(.8); mark.CFrame=CFrame.new(position)
        local list={{flame(mark,edge,1.3,0,2.2,0,.8,true,-.2),5},{flame(mark,body,1,0,2.2,0,emission,true),6},
            {flame(mark,core,.65,0,2,0,emission,true,.1),4}}
        for _,o in ipairs(list) do o[1].Enabled=false; o[1].Speed=NumberRange.new(.01,.02) end
        task.defer(function() for _,o in ipairs(list) do o[1]:Emit(o[2]) end end)
        task.delay(2.4,function() mark:Destroy() end)
    end
    local function stepFeet(entry,character,t)
        local root=character:FindFirstChild("HumanoidRootPart")
        if not root then dropFeet(entry); return end
        local ignore={trail}
        for _,player in ipairs(Players:GetPlayers()) do
            if player.Character then table.insert(ignore,player.Character) end
        end
        local params=RaycastParams.new(); params.FilterType=Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances=ignore
        local hit=Workspace:Raycast(root.Position,Vector3.new(0,-8,0),params)
        local icy=entry.scene==frost
        local feet=entry.feet
        if not feet or feet.character~=character or not feet.pool.Parent then
            dropFeet(entry)
            local core,body,edge,emission=palette(icy)
            local pool=host(2.8)
            feet={character=character,pool=pool,last=root.Position,side=1,emitters={
                flame(pool,edge,1.9,1.1,.7,55,.8,true,-.3),flame(pool,body,1.5,.8,.6,80,emission,true),
                flame(pool,core,1,.4,.5,60,emission,true,.1),flame(pool,body,.75,0,.45,35,emission,false)}}
            local light=Instance.new("PointLight"); light.Color=edge; light.Range=10; light.Brightness=2
            light.Parent=pool; feet.light=light
            entry.feet=feet
        end
        local velocity=root.AssemblyLinearVelocity
        local walking=Vector3.new(velocity.X,0,velocity.Z).Magnitude>2
        local show=hit~=nil and not walking
        for _,e in ipairs(feet.emitters) do e.Enabled=show end
        feet.light.Enabled=show
        if hit then feet.pool.CFrame=CFrame.new(hit.Position+Vector3.new(0,.08,0)) end
        if hit and walking and (root.Position-feet.last).Magnitude>1.8 then
            feet.last=root.Position; feet.side=-feet.side
            local sideways=root.CFrame.RightVector*feet.side*.55
            footprint(icy,hit.Position+Vector3.new(sideways.X,.08,sideways.Z))
        end
    end

    local function dropAura(entry)
        if not entry.auraData then return end
        for _,o in ipairs(entry.auraData.objects) do o:Destroy() end
        entry.auraData=nil
    end

    -- o script marca o próprio dono com uma animação quase invisível, que os outros scripts enxergam
    local function markerId(character)
        local humanoid=character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end
        local id=humanoid.RigType==Enum.HumanoidRigType.R15 and "507770818" or "129423131"
        return humanoid,id
    end
    local mine,lastMark=nil,0
    local function mark()
        if os.clock()-lastMark<1 then return end
        lastMark=os.clock()
        local owner=false
        for _,entry in ipairs(tags) do if entry.id==me.UserId then owner=true end end
        local humanoid,id=markerId(me.Character)
        if not owner or not humanoid or (mine and mine.IsPlaying) then return end
        local animator=humanoid:FindFirstChildOfClass("Animator")
        if not animator then return end
        pcall(function()
            local animation=Instance.new("Animation"); animation.AnimationId="rbxassetid://"..id
            mine=animator:LoadAnimation(animation); mine.Looped=true; mine.Priority=Enum.AnimationPriority.Core
            mine:Play(0,.001,.013)
        end)
    end
    local function running(player)
        if player==me then return true end
        local humanoid,id=markerId(player.Character)
        local animator=humanoid and humanoid:FindFirstChildOfClass("Animator")
        if not animator then return false end
        for _,playing in ipairs(animator:GetPlayingAnimationTracks()) do
            if playing.Animation and playing.Animation.AnimationId:match("%d+$")==id and math.abs(playing.Speed)<.1 then
                return true
            end
        end
        return false
    end

    local function build(entry,head)
        if entry.board then entry.board:Destroy() end
        local board=Instance.new("BillboardGui"); board.Name="MedalTag"; board.Adornee=head
        board.Size=UDim2.fromOffset(230,70); board.AlwaysOnTop=true; board.Active=true; board.MaxDistance=120
        board.ResetOnSpawn=false; board.Parent=me.PlayerGui
        local hit=Instance.new("TextButton"); hit.Size=UDim2.fromScale(1,1); hit.BackgroundTransparency=1
        hit.Text=""; hit.ZIndex=5; hit.Parent=board
        hit.Activated:Connect(function()
            if show then return end
            play(entry.sound); stage(entry.duration or 4.2,entry.scene)
        end)
        entry.board=board
        entry.title,entry.glow=text(board,entry.name,UDim2.fromOffset(210,44),UDim2.fromScale(.5,.6),3,entry.outline)
        entry.gradient=Instance.new("UIGradient"); entry.gradient.Parent=entry.title
        entry.gems={}
        for i=1,6 do
            local g=shape(board,entry.colors[1],.3,5,5,2); g.Rotation=45; entry.gems[i]=g
        end
    end

    track(RunService.RenderStepped:Connect(function()
        local t=os.clock()
        mark()
        for _,entry in ipairs(tags) do
            local player=Players:GetPlayerByUserId(entry.id)
            local character=player and running(player) and player.Character
            local head=character and character:FindFirstChild("Head")
            if not head then
                if entry.board then entry.board.Enabled=false end
                dropAura(entry); dropFeet(entry)
            else
                if not entry.board or not entry.board.Parent or entry.board.Adornee~=head then build(entry,head) end
                entry.board.Enabled=not medalOff.tags
                entry.board.StudsOffset=Vector3.new(0,3.8+math.sin(t*2)*.18,0)
                entry.gradient.Color=sequence(entry.colors,t*entry.speed)
                entry.gradient.Offset=Vector2.new(math.sin(t*2)*.3,0)
                entry.title.Size=UDim2.fromOffset(210+math.sin(t*3)*8,44+math.sin(t*3)*2)
                for i,g in ipairs(entry.gems) do
                    local a=t*1.4+i*math.pi/3
                    g.Position=UDim2.new(.5,math.cos(a)*108,.6,math.sin(a)*22)
                    g.BackgroundColor3=cycle(entry.colors,t*2+i)
                    g.BackgroundTransparency=.2+math.abs(math.sin(t*4+i))*.6
                end
                do
                    local a=entry.auraData
                    if a and (a.character~=character or not a.root.Parent) then dropAura(entry); a=nil end
                    if not a and not medalOff.auras then entry.auraData=buildAura(character,entry.scene==frost); a=entry.auraData end
                    if a then a.update(t,head) end
                    if entry.scene==abyss and not medalOff.auras then stepFeet(entry,character,t) end
                    if medalOff.auras then dropAura(entry); dropFeet(entry) end
                end
            end
        end
    end))
    gui.Destroying:Connect(function()
        for _,entry in ipairs(tags) do
            if entry.board then entry.board:Destroy() end
            dropAura(entry); dropFeet(entry)
        end
        trail:Destroy()
        if show then show:Destroy(); show=nil end
    end)
end
setupTags()

-- MENU CUSTOM: temas predefinidos, personalização e imagens próprias
local function setupCustom()
    local Players=game:GetService("Players")
    local me=Players.LocalPlayer
    local OWNER=2644412695
    local white,black=Color3.new(1,1,1),Color3.new(0,0,0)
    local function copyTheme(t)
        local c={}
        for k,v in pairs(t) do c[k]=v end
        return c
    end
    local state={active=nil,kb={},clear={panel=.12,buttons=.25,keyboard=.15,keys=.25},mirror=0,images={},imageClear=.45,
        decor=true,borders=true}
    local window,popup,saved=nil,nil,nil

    -- nome, painel, colunas, botões, destaque, letras, enfeite
    local presets={
        {"Coelhinho de Nuvem",rgb(250,244,245),rgb(238,229,229),rgb(255,255,255),rgb(200,160,165),rgb(140,120,115),"🐰"},
        {"Aurora Boreal",rgb(6,16,34),rgb(12,32,56),rgb(20,60,84),rgb(90,255,190),rgb(225,255,245),"🌌"},
        {"Oceano Profundo",rgb(3,18,38),rgb(6,36,66),rgb(10,62,102),rgb(70,200,255),rgb(220,245,255),"🐚"},
        {"Café da Manhã",rgb(60,38,26),rgb(92,62,42),rgb(140,98,66),rgb(255,214,150),rgb(255,244,226),"☕"},
        {"Galáxia",rgb(12,6,30),rgb(28,16,58),rgb(54,32,98),rgb(190,140,255),rgb(240,232,255),"🪐"},
        {"Folhas de Outono",rgb(48,20,10),rgb(82,38,16),rgb(130,62,24),rgb(255,160,60),rgb(255,238,215),"🍁"},
        {"Floresta na Chuva",rgb(10,26,22),rgb(20,46,38),rgb(36,74,60),rgb(130,220,170),rgb(230,250,240),"🌧️"},
        {"Pôr do Sol",rgb(66,24,58),rgb(112,40,72),rgb(176,70,76),rgb(255,186,100),rgb(255,240,225),"🌇"},
        {"Cerejeira",rgb(255,232,238),rgb(255,210,222),rgb(255,245,248),rgb(225,90,130),rgb(130,60,80),"🌸"},
        {"Confeitaria",rgb(232,250,244),rgb(206,240,230),rgb(255,255,255),rgb(80,180,160),rgb(70,100,95),"🧁"},
    }

    local function themeFrom(p)
        local accent=p[5]
        return {Panel=p[2],Section=p[3],Key=p[4],Accent=accent,SelectedKey=p[4]:Lerp(accent,.5),Active=p[4]:Lerp(accent,.65),
            Text=p[6],KeyText=p[6],Border=p[4]:Lerp(accent,.6),MenuButton=accent,MenuButtonText=readableText(accent)}
    end
    local function surfaces()
        local list={}
        local function add(o,group) if o then table.insert(list,{o,group}) end end
        add(main,"panel"); add(picker,"panel"); add(selectCol,"column"); add(controlCol,"column"); add(themeCol,"column")
        add(mobileKeyboard,"keyboard")
        for _,o in ipairs(main:GetDescendants()) do
            if o:IsA("TextButton") and o.Name~="KbTool" and o~=header then add(o,"button") end
        end
        for _,o in ipairs(mobileKeyboardButtons) do if o.Parent then add(o,"key") end end
        for _,o in pairs(keyObjects) do add(o,"float") end
        add(reopen,"menu")
        return list
    end
    local function strip(o)
        for _,name in ipairs({"MedalImage","MedalImageText","CustomMirror","CustomDecor"}) do
            local child=o:FindFirstChild(name); if child then child:Destroy() end
        end
    end
    local function decorate(o,emblem)
        local d=o:FindFirstChild("CustomDecor")
        if not state.decor then if d then d:Destroy() end; return end
        if d then return end
        d=Instance.new("Frame"); d.Name="CustomDecor"; d.BackgroundTransparency=1; d.Size=UDim2.fromScale(1,1)
        d.ZIndex=0; d.Parent=o
        for i=0,11 do
            local l=Instance.new("TextLabel"); l.BackgroundTransparency=1; l.Text=emblem; l.TextSize=i%3==0 and 26 or 16
            l.Size=UDim2.fromOffset(30,30); l.Position=UDim2.new((i%6)/6+.04,0,(i<6 and .12 or .6)+(i%2)*.16,0)
            l.TextTransparency=.65; l.ZIndex=0; l.Parent=d
        end
    end
    local function image(o,id,group)
        local img=o:FindFirstChild("MedalImage")
        if not id then
            if img then img:Destroy() end
            local t=o:FindFirstChild("MedalImageText"); if t then t:Destroy() end
            return
        end
        if not img then
            img=Instance.new("ImageLabel"); img.Name="MedalImage"; img.BackgroundTransparency=1
            img.Size=UDim2.fromScale(1,1); img.ScaleType=Enum.ScaleType.Crop; img.ZIndex=0; img.Parent=o
            corner(img,8)
        end
        img.Image="rbxthumb://type=Asset&id="..id.."&w=420&h=420"
        img.ImageTransparency=state.imageClear
        -- em botões a imagem cobre a letra: repete a letra por cima
        if o:IsA("TextButton") then
            local t=o:FindFirstChild("MedalImageText")
            if not t then
                t=Instance.new("TextLabel"); t.Name="MedalImageText"; t.BackgroundTransparency=1
                t.Size=UDim2.fromScale(1,1); t.ZIndex=o.ZIndex; t.Parent=o
            end
            t.Text=o.Text; t.TextColor3=o.TextColor3; t.Font=o.Font; t.TextSize=o.TextSize
        end
    end
    local function gloss(o)
        local g=o:FindFirstChild("CustomMirror")
        if state.mirror<=0 then if g then g:Destroy() end; return end
        if not g then g=Instance.new("UIGradient"); g.Name="CustomMirror"; g.Rotation=35; g.Parent=o end
        local m=state.mirror/100
        local function tone(v) return white:Lerp(Color3.new(v,v,v),m) end
        g.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,tone(.45)),ColorSequenceKeypoint.new(.22,tone(1)),
            ColorSequenceKeypoint.new(.38,tone(.35)),ColorSequenceKeypoint.new(.55,tone(.85)),
            ColorSequenceKeypoint.new(.68,tone(1)),ColorSequenceKeypoint.new(1,tone(.4))})
    end

    local dirty=false
    local function paint()
        if not state.active and not next(state.images) then return end
        local preset=state.active and presets[state.active.index]
        for _,entry in ipairs(surfaces()) do
            local o,group=entry[1],entry[2]
            image(o,state.images[group],group)
            if state.active then
                local alpha=(group=="panel" and state.clear.panel) or (group=="column" and state.clear.panel+.1)
                    or (group=="button" and state.clear.buttons) or (group=="keyboard" and state.clear.keyboard)
                    or (group=="menu" and .15) or state.clear.keys
                if o~=reopen or alpha then o.BackgroundTransparency=alpha end
                if group=="keyboard" then
                    if state.kb.panel then o.BackgroundColor3=state.kb.panel end
                    gloss(o)
                elseif group=="key" or group=="float" then
                    if state.kb.key then o.BackgroundColor3=state.kb.key end
                    if state.kb.text then o.TextColor3=state.kb.text end
                elseif group=="panel" then gloss(o) end
                for _,child in ipairs(o:GetChildren()) do
                    if child:IsA("UIStroke") then child.Enabled=state.borders end
                end
                if preset and (group=="panel" or group=="keyboard") then decorate(o,preset[7]) end
            end
        end
    end
    local last=0
    track(RunService.Heartbeat:Connect(function()
        if os.clock()-last>.15 then last=os.clock(); paint() end
    end))

    local function lock(on)
        customLock=on
        specialCover.Visible=on
        setAnimationLock(wallButton,on); setAnimationLock(randomButton,on)
    end
    local function remove()
        if not state.active then return end
        local old=saved
        for _,entry in ipairs(surfaces()) do
            local o=entry[1]
            local child=o:FindFirstChild("CustomMirror"); if child then child:Destroy() end
            child=o:FindFirstChild("CustomDecor"); if child then child:Destroy() end
            for _,edge in ipairs(o:GetChildren()) do if edge:IsA("UIStroke") then edge.Enabled=true end end
        end
        state.active=nil; state.kb={}
        lock(false)
        styleCover(rgb(7,8,13),rgb(115,82,190),rgb(205,185,255),rgb(225,210,255))
        for _,item in ipairs(old.transparency) do if item[1].Parent then item[1].BackgroundTransparency=item[2] end end
        wallsOn=old.walls
        themes.CUSTOM=nil
        applyTheme(old.theme)
        for _,o in ipairs(mobileKeyboardButtons) do o.BackgroundTransparency=.04 end
        for _,o in pairs(keyObjects) do o.BackgroundTransparency=opacity end
        saved=nil
    end
    customRemove=remove
    local function apply()
        themes.CUSTOM=state.active.theme
        applyTheme("CUSTOM")
        styleCover(themes.CUSTOM.Panel,themes.CUSTOM.Accent,themes.CUSTOM.Text,themes.CUSTOM.Text)
        paint()
    end
    -- liga o modo custom (index = tema pronto; nil = personalizar o tema atual)
    local function start(index)
        if specialEnabled then stopSpecial() end
        if not state.active then
            saved={theme=currentThemeName,walls=wallsOn,transparency={}}
            for _,entry in ipairs(surfaces()) do
                table.insert(saved.transparency,{entry[1],entry[1].BackgroundTransparency})
            end
            wallsOn=false
        end
        for _,entry in ipairs(surfaces()) do
            local child=entry[1]:FindFirstChild("CustomDecor"); if child then child:Destroy() end
        end
        state.active={index=index,theme=index and themeFrom(presets[index]) or copyTheme(theme)}
        if index then state.kb={} end
        lock(true)
        apply()
    end
    for _,b in pairs(optionButtons) do
        track(b.MouseButton1Click:Connect(remove))
    end

    -- peças da janela
    local function make(class,parent,x,y,w,h,z,color)
        local o=Instance.new(class); o.Position=UDim2.fromOffset(x,y); o.Size=UDim2.fromOffset(w,h)
        o.BorderSizePixel=0; o.ZIndex=z; o.Parent=parent
        if color then o.BackgroundColor3=color; corner(o,7) end
        return o
    end
    local function words(parent,value,x,y,w,h,z,size,color)
        local l=make("TextLabel",parent,x,y,w,h,z); l.BackgroundTransparency=1; l.Text=value; l.TextWrapped=true
        l.Font=Enum.Font.GothamBold; l.TextSize=size or 11; l.TextColor3=color or white
        return l
    end
    local function press(parent,value,x,y,w,h,z,color)
        color=color or rgb(60,60,70)
        local b=make("TextButton",parent,x,y,w,h,z,color); b.Name="KbTool"
        b.Text=value; b.Font=Enum.Font.GothamBold; b.TextSize=10; b.TextWrapped=true; b.TextColor3=readableText(color)
        return b
    end
    local function dialog(w,h,z,caption)
        local f=Instance.new("Frame"); f.Name="KbTool"; f.AnchorPoint=Vector2.new(.5,.5)
        f.Position=UDim2.fromScale(.5,.5); f.Size=UDim2.fromOffset(w,h); f.Active=true; f.ZIndex=z
        f.BackgroundColor3=rgb(38,38,48); f.BorderSizePixel=0; f.Parent=gui; corner(f,12); stroke(f,rgb(150,150,175),2)
        local fit=Instance.new("UIScale"); fit.Parent=f
        local view=Workspace.CurrentCamera.ViewportSize
        fit.Scale=math.clamp(math.min((view.X-16)/w,(view.Y-16)/h),.4,1)
        words(f,caption,34,4,w-68,26,z+1,13)
        return f
    end
    local function closePopup() if popup then popup:Destroy(); popup=nil end end
    local function closeButton(f,z,action)
        press(f,"X",f.Size.X.Offset-30,5,24,24,z).Activated:Connect(action)
    end

    -- créditos do primeiro tema
    local function names()
        local display,user="?","?"
        pcall(function()
            local data=game:GetService("UserService"):GetUserInfosByUserIdsAsync({OWNER})[1]
            display,user=data.DisplayName,data.Username
        end)
        return display,user
    end
    local function copy(value)
        if type(setclipboard)=="function" then setclipboard(value); showToast("Copiado.")
        else showToast("Não foi possível copiar.") end
    end
    local function openProfile(display,user)
        closePopup()
        popup=dialog(440,280,90,"Perfil da criação"); closeButton(popup,93,closePopup)
        local art=make("ImageLabel",popup,12,36,130,180,91,rgb(55,55,68))
        art.Image="rbxthumb://type=Avatar&id="..OWNER.."&w=420&h=420"; art.ScaleType=Enum.ScaleType.Fit
        local player=Players:GetPlayerByUserId(OWNER)
        local friend=me.UserId==OWNER and "É você" or "Não"
        pcall(function() if me.UserId~=OWNER and me:IsFriendsWith(OWNER) then friend="Sim" end end)
        local info=words(popup,"Nome: "..display.."\n\nUsuário: @"..user.."\n\nID: "..OWNER
            .."\n\nNo servidor: "..(player and "Sim" or "Não")
            .."\n\nIdade da conta: "..(player and player.AccountAge.." dias" or "só com o player no servidor")
            .."\n\nAmigos: "..friend.."\n\nCriação: tema Coelhinho de Nuvem",154,36,274,180,91,12)
        info.TextXAlignment=Enum.TextXAlignment.Left
        press(popup,"Copiar ID",60,236,100,30,92).Activated:Connect(function() copy(tostring(OWNER)) end)
        press(popup,"Copiar @",170,236,100,30,92).Activated:Connect(function() copy(user) end)
        press(popup,"Copiar link",280,236,100,30,92).Activated:Connect(function()
            copy("https://www.roblox.com/users/"..OWNER.."/profile")
        end)
    end
    local function showCredit()
        task.spawn(function()
            local display,user=names()
            closePopup()
            popup=dialog(320,132,85,"MEDAL • AVISO"); closeButton(popup,88,closePopup)
            words(popup,"Este tema foi criado por "..display.." (@"..user..")",14,34,292,46,86,12)
            press(popup,"More",110,90,100,30,87).Activated:Connect(function() openProfile(display,user) end)
        end)
    end

    -- roda de cores + três campos RGB
    local function openWheel(caption,current,use)
        closePopup()
        popup=dialog(380,262,95,caption); closeButton(popup,99,closePopup)
        local h,s,v=Color3.toHSV(current)
        local cells,size,radius=27,6,81
        local disc=make("TextButton",popup,14,36,162,162,96); disc.Text=""; disc.BackgroundTransparency=1
        local tiles={}
        for x=0,cells-1 do
            for y=0,cells-1 do
                local dx,dy=(x+.5)*size-radius,(y+.5)*size-radius
                local r=math.sqrt(dx*dx+dy*dy)
                if r<=radius+1 then
                    local tile=make("Frame",disc,x*size,y*size,size,size,96)
                    table.insert(tiles,{tile,(math.atan2(dy,dx)/(math.pi*2))%1,math.min(1,r/radius)})
                end
            end
        end
        local cursor=make("Frame",disc,0,0,14,14,98); cursor.AnchorPoint=Vector2.new(.5,.5)
        cursor.BackgroundTransparency=1; corner(cursor,7); stroke(cursor,white,2)
        local bar=make("TextButton",popup,14,210,162,20,96,white); bar.Text=""; bar.AutoButtonColor=false
        local shade=Instance.new("UIGradient"); shade.Parent=bar
        local knob=make("Frame",bar,0,-2,6,24,97,white); stroke(knob,black,1)
        words(popup,"Brilho",14,232,162,16,96,10)
        local preview=make("Frame",popup,194,36,170,34,96,current)
        local fields={}
        for i,name in ipairs({"R","G","B"}) do
            words(popup,name,194,44+i*38,20,30,96,13)
            local box=make("TextBox",popup,218,44+i*38,146,30,96,rgb(60,60,74))
            box.Font=Enum.Font.Code; box.TextSize=15; box.TextColor3=white; box.ClearTextOnFocus=false
            fields[i]=box
        end
        local function refreshColor()
            local color=Color3.fromHSV(h,s,v)
            preview.BackgroundColor3=color
            fields[1].Text=tostring(math.floor(color.R*255+.5)); fields[2].Text=tostring(math.floor(color.G*255+.5))
            fields[3].Text=tostring(math.floor(color.B*255+.5))
            cursor.Position=UDim2.fromOffset(radius+math.cos(h*math.pi*2)*s*radius,radius+math.sin(h*math.pi*2)*s*radius)
            knob.Position=UDim2.new(v,-3,0,-2)
            shade.Color=ColorSequence.new(black,Color3.fromHSV(h,s,1))
        end
        local function repaintDisc()
            for _,t in ipairs(tiles) do t[1].BackgroundColor3=Color3.fromHSV(t[2],t[3],math.max(v,.25)) end
        end
        for _,box in ipairs(fields) do
            box.FocusLost:Connect(function()
                local c={}
                for i=1,3 do c[i]=math.clamp(tonumber(fields[i].Text) or 0,0,255) end
                local color=rgb(c[1],c[2],c[3]); h,s,v=Color3.toHSV(color)
                repaintDisc(); refreshColor(); use(color)
            end)
        end
        local drag,mode=nil,nil
        local function move(position)
            if mode=="disc" then
                local scaleBy=disc.AbsoluteSize.X/162
                local dx=(position.X-disc.AbsolutePosition.X)/scaleBy-radius
                local dy=(position.Y-disc.AbsolutePosition.Y)/scaleBy-radius
                h=(math.atan2(dy,dx)/(math.pi*2))%1; s=math.min(1,math.sqrt(dx*dx+dy*dy)/radius)
                if v<.05 then v=1; repaintDisc() end
            else
                v=math.clamp((position.X-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)
            end
            refreshColor(); use(Color3.fromHSV(h,s,v))
        end
        for name,object in pairs({disc=disc,bar=bar}) do
            object.InputBegan:Connect(function(i)
                if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
                    drag,mode=i,name; move(i.Position)
                end
            end)
        end
        local connections={
            UIS.InputChanged:Connect(function(i)
                if drag and (i==drag or (drag.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then
                    move(i.Position)
                end
            end),
            UIS.InputEnded:Connect(function(i) if i==drag then drag=nil; repaintDisc() end end)}
        popup.Destroying:Connect(function() for _,c in ipairs(connections) do c:Disconnect() end end)
        repaintDisc(); refreshColor()
    end

    -- janela Custom Keyboard
    local function close()
        closePopup()
        if window then window:Destroy(); window=nil end
    end
    local open
    open=function(scroll)
        close()
        window=dialog(660,330,60,"Custom Keyboard")
        closeButton(window,66,function() close(); main.Visible=true; reopen.Visible=false end)
        local function column(x,caption)
            local f=make("Frame",window,x,34,210,288,61,rgb(48,48,60))
            local title=words(f,caption,0,3,210,20,62,11)
            local list=make("ScrollingFrame",f,4,26,202,258,62); list.BackgroundTransparency=1
            list.ScrollBarThickness=4; list.CanvasSize=UDim2.new(); list.AutomaticCanvasSize=Enum.AutomaticSize.Y
            return list,title
        end
        local left=column(7,"THEMES PREDEFINED")
        local middle,heading=column(225,"CUSTOMIZATION")
        local right=column(443,"MY KEYBOARD")
        local points={}
        for i,c in ipairs({rgb(255,120,190),rgb(110,120,150),rgb(200,20,50),rgb(40,255,100),rgb(255,60,160),
            rgb(140,80,255),rgb(255,220,60),rgb(60,180,100),rgb(240,190,80)}) do
            table.insert(points,ColorSequenceKeypoint.new((i-1)/8,c))
        end
        local rainbow=Instance.new("UIGradient"); rainbow.Color=ColorSequence.new(points); rainbow.Parent=heading

        for i,p in ipairs(presets) do
            local on=state.active and state.active.index==i
            local b=press(left,p[7].."  "..p[1],0,(i-1)*36,on and 162 or 196,32,63,p[4])
            b.TextColor3=p[6]; stroke(b,p[5],on and 2.5 or 1)
            b.Activated:Connect(function()
                start(i); open()
                if i==1 then showCredit() end
            end)
            if on then
                press(left,"X",166,(i-1)*36,30,32,63,rgb(150,40,55)).Activated:Connect(function() remove(); open() end)
            end
        end

        local row=0
        local function line(parent,y,text,action,color)
            local b=press(parent,text,0,y,196,27,63,color)
            b.Activated:Connect(function() action(b) end)
            return b
        end
        local function nextRow() row=row+1; return (row-1)*31 end
        local function ensure() if not state.active then start(nil) end end
        for _,item in ipairs({{"Cor do painel","Panel"},{"Cor das colunas","Section"},{"Cor dos botões (Key Selection)","Key"},
            {"Cor das letras","KeyText"},{"Cor dos títulos","Accent"},{"Cor dos textos","Text"},{"Cor das bordas","Border"},
            {"Cor da tecla selecionada","SelectedKey"},{"Cor do botão M","MenuButton"}}) do
            local now=state.active and state.active.theme[item[2]] or theme[item[2]] or theme.Accent
            line(middle,nextRow(),item[1],function()
                openWheel(item[1],now,function(color)
                    ensure(); state.active.theme[item[2]]=color; apply()
                end)
            end,now)
        end
        for _,item in ipairs({{"Fundo do teclado virtual","panel"},{"Teclas do teclado","key"},{"Letras do teclado","text"}}) do
            local now=state.kb[item[2]] or (item[2]=="panel" and theme.Panel) or (item[2]=="key" and theme.Key) or theme.KeyText
            line(middle,nextRow(),item[1],function()
                openWheel(item[1],now,function(color) ensure(); state.kb[item[2]]=color; paint() end)
            end,now)
        end
        local function percent(parent,y,text,value,change)
            words(parent,text..": "..math.floor(value*100+.5).."%",34,y,128,27,63,10)
            for _,side in ipairs({{"-",0,-.1},{"+",166,.1}}) do
                press(parent,side[1],side[2],y,30,27,63).Activated:Connect(function()
                    change(math.clamp(value+side[3],0,1)); open({left.CanvasPosition,middle.CanvasPosition,right.CanvasPosition})
                end)
            end
        end
        for _,item in ipairs({{"Transp. painel","panel"},{"Transp. botões","buttons"},{"Transp. teclado","keyboard"},{"Transp. teclas","keys"}}) do
            percent(middle,nextRow(),item[1],state.clear[item[2]],function(v) ensure(); state.clear[item[2]]=math.min(v,.9); paint() end)
        end
        percent(middle,nextRow(),"Efeito espelhado",state.mirror/100,function(v) ensure(); state.mirror=math.floor(v*100+.5); paint() end)
        local function switch(text,on,action)
            line(middle,nextRow(),text..": "..(on and "ON" or "OFF"),function()
                action(); open({left.CanvasPosition,middle.CanvasPosition,right.CanvasPosition})
            end)
        end
        switch("Enfeites do tema",state.decor,function() state.decor=not state.decor; paint() end)
        switch("Bordas",state.borders,function() ensure(); state.borders=not state.borders; paint() end)
        switch("Efeito ao tocar",not medalOff.fx,function() medalOff.fx=not medalOff.fx end)
        switch("Tags dos players",not medalOff.tags,function() medalOff.tags=not medalOff.tags end)
        switch("Auras",not medalOff.auras,function() medalOff.auras=not medalOff.auras end)
        line(middle,nextRow(),"RESTAURAR TUDO",function()
            remove(); medalOff.fx,medalOff.tags,medalOff.auras=false,false,false
            state.clear={panel=.12,buttons=.25,keyboard=.15,keys=.25}; state.mirror=0; state.decor,state.borders=true,true
            open()
        end,rgb(150,40,55))

        -- My Keyboard: imagens próprias por ID
        for i,item in ipairs({{"Painel principal","panel"},{"Colunas do painel","column"},{"Botões do painel","button"},
            {"Teclado virtual","keyboard"},{"Teclas do teclado","key"},{"Teclas soltas","float"},{"Botão M","menu"}}) do
            local y=(i-1)*62
            words(right,item[1],0,y,196,16,63,10)
            local box=make("TextBox",right,0,y+18,118,28,63,rgb(60,60,74))
            box.Font=Enum.Font.Gotham; box.TextSize=11; box.TextColor3=white; box.ClearTextOnFocus=false
            box.PlaceholderText="ID da imagem"; box.Text=state.images[item[2]] or ""
            press(right,"Usar",122,y+18,40,28,63).Activated:Connect(function()
                local id=box.Text:match("%d+")
                if not id then showToast("Digite o ID da imagem (somente números)."); return end
                state.images[item[2]]=id; paint()
            end)
            press(right,"Tirar",164,y+18,32,28,63,rgb(150,40,55)).Activated:Connect(function()
                state.images[item[2]]=nil; box.Text=""
                for _,entry in ipairs(surfaces()) do if entry[2]==item[2] then image(entry[1],nil) end end
            end)
        end
        percent(right,7*62,"Transp. imagens",state.imageClear,function(v) state.imageClear=v; paint() end)
        if scroll then
            task.defer(function()
                left.CanvasPosition,middle.CanvasPosition,right.CanvasPosition=scroll[1],scroll[2],scroll[3]
            end)
        end
    end

    track(customButton.MouseButton1Click:Connect(function()
        main.Visible=false; picker.Visible=false; reopen.Visible=true; open()
    end))
    track(main:GetPropertyChangedSignal("Visible"):Connect(function() if main.Visible then close() end end))
    gui.Destroying:Connect(close)
end
setupCustom()

-- O painel principal fica sempre acima do teclado virtual.
main.ZIndex=20
for _,obj in ipairs(main:GetDescendants()) do
    if obj:IsA("GuiObject") then obj.ZIndex=obj.ZIndex+20 end
end

--==================================================
-- INICIALIZACAO E CARREGAMENTO
--==================================================
refresh()
applyTheme("MEDAL")
local duration=3.2
TweenService:Create(bar,TweenInfo.new(duration,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.fromScale(1,1)}):Play()
local startTime=os.clock()
while os.clock()-startTime<duration do
    local progress=math.clamp((os.clock()-startTime)/duration,0,1)
    percent.Text=math.floor(progress*100).."%"
    task.wait(.04)
end
percent.Text="100%"; subtitle.Text="PRONTO"; task.wait(.45)
local fadeInfo=TweenInfo.new(.8,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for _,obj in ipairs(loading:GetDescendants()) do
    if obj:IsA("TextLabel") then TweenService:Create(obj,fadeInfo,{TextTransparency=1}):Play()
    elseif obj:IsA("Frame") then TweenService:Create(obj,fadeInfo,{BackgroundTransparency=1}):Play()
    elseif obj:IsA("UIStroke") then TweenService:Create(obj,fadeInfo,{Transparency=1}):Play() end
end
TweenService:Create(loading,fadeInfo,{BackgroundTransparency=1}):Play()
task.wait(.85)
if loading.Parent then loading:Destroy() end
main.Visible=true
board.Visible=not mobileKeyboard.Visible

gui.Destroying:Connect(function()
    releaseAll()
    if cameraConnection then cameraConnection:Disconnect() end
    if specialConnection then specialConnection:Disconnect() end
    for _,c in ipairs(connections) do pcall(function() c:Disconnect() end) end
end)

print("MEDAL KEYBOARD V30.0 LOADED | "..#themeNames.." THEMES | INPUT API: "..tostring(inputAvailable))
