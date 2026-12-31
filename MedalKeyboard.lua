--==================================================
-- MEDAL KEYBOARD V11
-- LOADING SCREEN + CUSTOM KEYBOARD
-- DELTA EXECUTOR | MOBILE
--==================================================

local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

pcall(function()
    local old = CoreGui:FindFirstChild("MedalKeyboardV11")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "MedalKeyboardV11"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = CoreGui

local function corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r)
    c.Parent = obj
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Parent = obj
    return s
end

--==================================================
-- LOADING SCREEN
--==================================================

local loading = Instance.new("Frame")
loading.Name = "LoadingScreen"
loading.Size = UDim2.fromScale(1, 1)
loading.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
loading.BorderSizePixel = 0
loading.ZIndex = 100
loading.Parent = gui

local logo = Instance.new("TextLabel")
logo.Size = UDim2.new(1, 0, 0, 60)
logo.Position = UDim2.new(0, 0, 0.34, 0)
logo.BackgroundTransparency = 1
logo.Text = "M"
logo.TextColor3 = Color3.fromRGB(230, 45, 65)
logo.Font = Enum.Font.GothamBlack
logo.TextSize = 55
logo.ZIndex = 101
logo.Parent = loading

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.Position = UDim2.new(0, 0, 0.34, 65)
title.BackgroundTransparency = 1
title.Text = "MEDAL KEYBOARD"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.ZIndex = 101
title.Parent = loading

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 25)
subtitle.Position = UDim2.new(0, 0, 0.34, 105)
subtitle.BackgroundTransparency = 1
subtitle.Text = "INITIALIZING..."
subtitle.TextColor3 = Color3.fromRGB(155, 155, 170)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 11
subtitle.ZIndex = 101
subtitle.Parent = loading

local barBG = Instance.new("Frame")
barBG.Size = UDim2.fromOffset(250, 7)
barBG.Position = UDim2.new(0.5, -125, 0.55, 0)
barBG.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
barBG.BorderSizePixel = 0
barBG.ZIndex = 101
barBG.Parent = loading
corner(barBG, 5)

local bar = Instance.new("Frame")
bar.Size = UDim2.fromScale(0, 1)
bar.BackgroundColor3 = Color3.fromRGB(230, 45, 65)
bar.BorderSizePixel = 0
bar.ZIndex = 102
bar.Parent = barBG
corner(bar, 5)

local percentage = Instance.new("TextLabel")
percentage.Size = UDim2.new(1, 0, 0, 25)
percentage.Position = UDim2.new(0, 0, 0.55, 15)
percentage.BackgroundTransparency = 1
percentage.Text = "0%"
percentage.TextColor3 = Color3.fromRGB(230, 230, 240)
percentage.Font = Enum.Font.GothamBold
percentage.TextSize = 11
percentage.ZIndex = 101
percentage.Parent = loading

local version = Instance.new("TextLabel")
version.Size = UDim2.new(1, 0, 0, 20)
version.Position = UDim2.new(0, 0, 1, -35)
version.BackgroundTransparency = 1
version.Text = "VERSION 11"
version.TextColor3 = Color3.fromRGB(100, 100, 115)
version.Font = Enum.Font.Gotham
version.TextSize = 10
version.ZIndex = 101
version.Parent = loading

--==================================================
-- THEMES
--==================================================

local themes = {
    RED = {
        Panel=Color3.fromRGB(24,10,14),
        Section=Color3.fromRGB(39,17,23),
        Key=Color3.fromRGB(65,23,32),
        Accent=Color3.fromRGB(235,45,70),
        Text=Color3.fromRGB(255,245,245),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(190,35,55)
    },

    BLUE = {
        Panel=Color3.fromRGB(10,17,30),
        Section=Color3.fromRGB(19,31,52),
        Key=Color3.fromRGB(29,48,78),
        Accent=Color3.fromRGB(55,135,255),
        Text=Color3.fromRGB(240,247,255),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(40,105,210)
    },

    PURPLE = {
        Panel=Color3.fromRGB(20,11,31),
        Section=Color3.fromRGB(37,21,55),
        Key=Color3.fromRGB(59,32,83),
        Accent=Color3.fromRGB(177,100,255),
        Text=Color3.fromRGB(250,242,255),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(125,65,190)
    },

    GREEN = {
        Panel=Color3.fromRGB(10,25,18),
        Section=Color3.fromRGB(19,43,30),
        Key=Color3.fromRGB(29,64,44),
        Accent=Color3.fromRGB(65,210,130),
        Text=Color3.fromRGB(240,255,245),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(40,145,85)
    },

    WHITE = {
        Panel=Color3.fromRGB(218,222,232),
        Section=Color3.fromRGB(245,247,251),
        Key=Color3.fromRGB(39,51,72),
        Accent=Color3.fromRGB(55,83,130),
        Text=Color3.fromRGB(27,35,51),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(145,158,183)
    },

    ORANGE = {
        Panel=Color3.fromRGB(31,17,9),
        Section=Color3.fromRGB(52,29,15),
        Key=Color3.fromRGB(79,43,20),
        Accent=Color3.fromRGB(255,145,55),
        Text=Color3.fromRGB(255,247,235),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(190,95,30)
    },

    BLACK = {
        Panel=Color3.fromRGB(8,8,10),
        Section=Color3.fromRGB(19,19,22),
        Key=Color3.fromRGB(34,34,39),
        Accent=Color3.fromRGB(220,220,230),
        Text=Color3.fromRGB(245,245,250),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(100,100,115)
    },

    CYAN = {
        Panel=Color3.fromRGB(8,25,29),
        Section=Color3.fromRGB(15,43,48),
        Key=Color3.fromRGB(24,65,70),
        Accent=Color3.fromRGB(50,220,225),
        Text=Color3.fromRGB(235,255,255),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(35,155,165)
    },

    PINK = {
        Panel=Color3.fromRGB(35,12,26),
        Section=Color3.fromRGB(58,20,43),
        Key=Color3.fromRGB(85,30,62),
        Accent=Color3.fromRGB(255,105,180),
        Text=Color3.fromRGB(255,240,248),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(190,65,130)
    },

    GOLD = {
        Panel=Color3.fromRGB(31,24,10),
        Section=Color3.fromRGB(54,42,17),
        Key=Color3.fromRGB(82,62,23),
        Accent=Color3.fromRGB(235,190,65),
        Text=Color3.fromRGB(255,250,225),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(175,135,40)
    },

    ICE = {
        Panel=Color3.fromRGB(12,27,40),
        Section=Color3.fromRGB(23,48,67),
        Key=Color3.fromRGB(36,68,91),
        Accent=Color3.fromRGB(145,220,255),
        Text=Color3.fromRGB(235,248,255),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(85,165,205)
    },

    LIME = {
        Panel=Color3.fromRGB(19,28,10),
        Section=Color3.fromRGB(35,49,17),
        Key=Color3.fromRGB(52,72,23),
        Accent=Color3.fromRGB(170,220,65),
        Text=Color3.fromRGB(245,255,225),
        KeyText=Color3.fromRGB(255,255,255),
        Border=Color3.fromRGB(120,165,40)
    }
}

local themeNames = {
    "RED","BLUE","PURPLE","GREEN",
    "WHITE","ORANGE","BLACK","CYAN",
    "PINK","GOLD","ICE","LIME"
}

local theme = themes.RED

--==================================================
-- KEY CONFIGURATION
--==================================================

local keys = {
    "W","A","S","D","Q","E","R","F",
    "SHIFT","CTRL","SPACE","ALT",
    "1","2","3","4","5","6","7","8","9"
}

local keyCodes = {
    W=0x57,A=0x41,S=0x53,D=0x44,
    Q=0x51,E=0x45,R=0x52,F=0x46,
    SHIFT=0x10,CTRL=0x11,SPACE=0x20,ALT=0x12,
    ["1"]=0x31,["2"]=0x32,["3"]=0x33,
    ["4"]=0x34,["5"]=0x35,["6"]=0x36,
    ["7"]=0x37,["8"]=0x38,["9"]=0x39
}

local inputAvailable =
    type(keypress) == "function"
    and type(keyrelease) == "function"

local selected = {}
local positions = {}
local keyObjects = {}
local selectionButtons = {}
local heldInputs = {}
local dragData = {}

local editing = false
local keySize = 48
local opacity = 0.15

for i, key in ipairs(keys) do
    positions[key] = UDim2.fromOffset(
        ((i-1)%5)*55,
        math.floor((i-1)/5)*55
    )
end

--==================================================
-- MAIN PANEL
--==================================================

local main = Instance.new("Frame")
main.Name = "MainPanel"
main.Size = UDim2.fromOffset(650,280)
main.Position = UDim2.new(0.5,-325,0,12)
main.BackgroundColor3 = theme.Panel
main.BorderSizePixel = 0
main.Visible = false
main.Parent = gui
corner(main,11)

local mainStroke = stroke(main,theme.Border,2)

local scale = Instance.new("UIScale")
scale.Parent = main

local function fitPanel()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local v = camera.ViewportSize

    scale.Scale = math.min(
        1,
        (v.X-16)/650,
        (v.Y-16)/280
    )

    local w = 650*scale.Scale
    local h = 280*scale.Scale

    main.Position = UDim2.new(
        0.5,-w/2,
        0,math.clamp(
            main.Position.Y.Offset,
            5,
            math.max(5,v.Y-h-5)
        )
    )
end

fitPanel()

local cameraConnection

local function connectCamera()
    if cameraConnection then
        cameraConnection:Disconnect()
    end

    local camera = workspace.CurrentCamera

    if camera then
        cameraConnection =
            camera:GetPropertyChangedSignal("ViewportSize"):Connect(fitPanel)
    end

    fitPanel()
end

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(connectCamera)

--==================================================
-- HEADER
--==================================================

local header = Instance.new("TextButton")
header.Size = UDim2.new(1,-12,0,34)
header.Position = UDim2.fromOffset(6,5)
header.BackgroundColor3 = theme.Section
header.Text = "MEDAL KEYBOARD V11"
header.TextColor3 = theme.Accent
header.Font = Enum.Font.GothamBold
header.TextSize = 12
header.Parent = main
corner(header,6)

-- PANEL DRAG

do
    local dragging = false
    local start, origin, activeInput

    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            activeInput = input
            start = input.Position
            origin = main.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if not dragging then return end

        if input == activeInput
        or input.UserInputType == Enum.UserInputType.MouseMovement then
            local d = input.Position-start

            main.Position = UDim2.new(
                origin.X.Scale,origin.X.Offset+d.X,
                origin.Y.Scale,origin.Y.Offset+d.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input == activeInput then
            dragging = false
            activeInput = nil
        end
    end)
end

--==================================================
-- COLUMNS
--==================================================

local function column(x,w,titleText)
    local f = Instance.new("Frame")
    f.Position = UDim2.fromOffset(x,44)
    f.Size = UDim2.fromOffset(w,228)
    f.BackgroundColor3 = theme.Section
    f.BorderSizePixel = 0
    f.Parent = main
    corner(f,7)

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1,0,0,23)
    t.Position = UDim2.fromOffset(0,2)
    t.BackgroundTransparency = 1
    t.Text = titleText
    t.TextColor3 = theme.Accent
    t.Font = Enum.Font.GothamBold
    t.TextSize = 10
    t.Parent = f

    return f
end

local selectCol = column(7,205,"KEY SELECTION")
local controlCol = column(219,205,"CONTROLS")
local themeCol = column(431,212,"THEME CUSTOMIZATION")

local function button(parent,txt,w,h)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(w,h)
    b.BackgroundColor3 = theme.Key
    b.Text = txt
    b.TextColor3 = theme.Text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.BorderSizePixel = 0
    b.Parent = parent
    corner(b,6)
    return b
end

local function label(parent,txt)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,0,0,23)
    l.BackgroundTransparency = 1
    l.Text = txt
    l.TextColor3 = theme.Accent
    l.Font = Enum.Font.GothamBold
    l.TextSize = 10
    l.Parent = parent
    return l
end

--==================================================
-- KEYBOARD DISPLAY
--==================================================

local board = Instance.new("Frame")
board.Name = "KeyboardDisplay"
board.Size = UDim2.fromOffset(600,450)
board.Position = UDim2.new(0.5,-300,0.5,-150)
board.BackgroundTransparency = 1
board.Visible = false
board.Parent = gui

local function release(key)
    if not heldInputs[key] then return end

    heldInputs[key] = nil

    if inputAvailable then
        pcall(keyrelease,keyCodes[key])
    end
end

local function releaseAll()
    local copy = {}

    for key in pairs(heldInputs) do
        table.insert(copy,key)
    end

    for _,key in ipairs(copy) do
        release(key)
    end
end

local function createKey(key)
    local b = Instance.new("TextButton")
    b.Name = "Key_"..key
    b.Size = UDim2.fromOffset(keySize,keySize)
    b.Position = positions[key]
    b.BackgroundColor3 = theme.Key
    b.BackgroundTransparency = opacity
    b.Text = key
    b.TextColor3 = theme.KeyText
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.BorderSizePixel = 0
    b.Parent = board

    corner(b,7)
    stroke(b,theme.Border,1.5)

    b.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.Touch
        and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
            return
        end

        if editing then
            dragData[key] = {
                input=input,
                start=input.Position,
                origin=positions[key]
            }
            return
        end

        if heldInputs[key] then return end

        heldInputs[key] = input

        if inputAvailable then
            pcall(keypress,keyCodes[key])
        end
    end)

    keyObjects[key] = b
end

local function refresh()
    releaseAll()

    for _,obj in pairs(keyObjects) do
        obj:Destroy()
    end

    keyObjects = {}

    for _,key in ipairs(keys) do
        if selected[key] then
            createKey(key)
        end
    end
end

UIS.InputChanged:Connect(function(input)
    for key,data in pairs(dragData) do
        if input == data.input
        or input.UserInputType == Enum.UserInputType.MouseMovement then
            if editing and keyObjects[key] then
                local d = input.Position-data.start

                positions[key] = UDim2.new(
                    data.origin.X.Scale,
                    data.origin.X.Offset+d.X,
                    data.origin.Y.Scale,
                    data.origin.Y.Offset+d.Y
                )

                keyObjects[key].Position = positions[key]
            end
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    for key,data in pairs(dragData) do
        if input == data.input then
            dragData[key] = nil
        end
    end

    local copy = {}

    for key,activeInput in pairs(heldInputs) do
        if input == activeInput then
            table.insert(copy,key)
        end
    end

    for _,key in ipairs(copy) do
        release(key)
    end
end)

--==================================================
-- KEY SELECTION
--==================================================

local selector = Instance.new("ScrollingFrame")
selector.Position = UDim2.fromOffset(7,29)
selector.Size = UDim2.fromOffset(191,143)
selector.BackgroundTransparency = 1
selector.BorderSizePixel = 0
selector.ScrollBarThickness = 3
selector.Parent = selectCol

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.fromOffset(55,29)
grid.CellPadding = UDim2.fromOffset(5,5)
grid.Parent = selector

grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    selector.CanvasSize = UDim2.fromOffset(
        0,grid.AbsoluteContentSize.Y+5
    )
end)

for _,key in ipairs(keys) do
    local b = button(selector,key,55,29)
    selectionButtons[key] = b

    b.MouseButton1Click:Connect(function()
        selected[key] = not selected[key] or nil
        refresh()

        b.BackgroundColor3 = selected[key]
            and theme.Accent
            or theme.Key
    end)
end

local all = button(selectCol,"SELECT ALL",91,29)
all.Position = UDim2.fromOffset(7,181)

local none = button(selectCol,"SELECT NONE",91,29)
none.Position = UDim2.fromOffset(107,181)

all.MouseButton1Click:Connect(function()
    for _,key in ipairs(keys) do
        selected[key] = true
    end
    refresh()
end)

none.MouseButton1Click:Connect(function()
    selected = {}
    refresh()
end)

--==================================================
-- CONTROLS
--==================================================

local edit = button(controlCol,"EDIT MODE: OFF",191,30)
edit.Position = UDim2.fromOffset(7,30)

edit.MouseButton1Click:Connect(function()
    editing = not editing
    releaseAll()

    edit.Text = editing and "EDIT MODE: ON" or "EDIT MODE: OFF"
    edit.BackgroundColor3 = editing and theme.Accent or theme.Key
end)

local sizeLabel = label(controlCol,"KEY SIZE: "..keySize)
sizeLabel.Position = UDim2.fromOffset(7,64)

local minus = button(controlCol,"SIZE -",91,29)
minus.Position = UDim2.fromOffset(7,90)

local plus = button(controlCol,"SIZE +",91,29)
plus.Position = UDim2.fromOffset(107,90)

local function changeSize(n)
    keySize = math.clamp(keySize+n,25,100)
    sizeLabel.Text = "KEY SIZE: "..keySize

    for _,obj in pairs(keyObjects) do
        obj.Size = UDim2.fromOffset(keySize,keySize)
    end
end

minus.MouseButton1Click:Connect(function()
    changeSize(-5)
end)

plus.MouseButton1Click:Connect(function()
    changeSize(5)
end)

local opacityButton = button(controlCol,"OPACITY: 85%",191,29)
opacityButton.Position = UDim2.fromOffset(7,128)

opacityButton.MouseButton1Click:Connect(function()
    opacity = opacity+0.10

    if opacity > 0.80 then
        opacity = 0
    end

    opacityButton.Text = "OPACITY: "..math.floor((1-opacity)*100).."%"

    for _,obj in pairs(keyObjects) do
        obj.BackgroundTransparency = opacity
    end
end)

local reset = button(controlCol,"RESET POSITIONS",191,29)
reset.Position = UDim2.fromOffset(7,166)

reset.MouseButton1Click:Connect(function()
    for i,key in ipairs(keys) do
        positions[key] = UDim2.fromOffset(
            ((i-1)%5)*55,
            math.floor((i-1)/5)*55
        )
    end

    refresh()
end)

--==================================================
-- THEME CUSTOMIZATION
--==================================================

local themeScroll = Instance.new("ScrollingFrame")
themeScroll.Name = "ThemeList"
themeScroll.Position = UDim2.fromOffset(7,29)
themeScroll.Size = UDim2.fromOffset(198,151)
themeScroll.BackgroundTransparency = 1
themeScroll.BorderSizePixel = 0
themeScroll.ScrollBarThickness = 4
themeScroll.ScrollBarImageColor3 = theme.Accent
themeScroll.Parent = themeCol

local themeGrid = Instance.new("UIGridLayout")
themeGrid.CellSize = UDim2.fromOffset(91,25)
themeGrid.CellPadding = UDim2.fromOffset(6,5)
themeGrid.SortOrder = Enum.SortOrder.LayoutOrder
themeGrid.Parent = themeScroll

themeGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    themeScroll.CanvasSize = UDim2.fromOffset(
        0,themeGrid.AbsoluteContentSize.Y+8
    )
end)

local themeButtons = {}

for i,name in ipairs(themeNames) do
    local b = button(themeScroll,name,91,25)
    b.Name = name
    b.LayoutOrder = i
    b.BackgroundColor3 = themes[name].Accent

    if name == "WHITE" then
        b.TextColor3 = Color3.fromRGB(25,35,55)
    else
        b.TextColor3 = Color3.fromRGB(255,255,255)
    end

    themeButtons[name] = b
end

--==================================================
-- HIDE MENU + M BUTTON
--==================================================

local hide = button(themeCol,"HIDE MENU",198,27)
hide.Position = UDim2.fromOffset(7,190)

local reopen = button(gui,"M",45,45)
reopen.Name = "MedalButton"
reopen.Position = UDim2.new(0,10,0.5,-22)
reopen.TextSize = 17
reopen.Visible = false
corner(reopen,22)

--==================================================
-- APPLY THEME
--==================================================

local function applyTheme(name)
    if not themes[name] then return end

    theme = themes[name]

    main.BackgroundColor3 = theme.Panel
    mainStroke.Color = theme.Border

    header.BackgroundColor3 = theme.Section
    header.TextColor3 = theme.Accent

    selectCol.BackgroundColor3 = theme.Section
    controlCol.BackgroundColor3 = theme.Section
    themeCol.BackgroundColor3 = theme.Section

    for _,col in ipairs({selectCol,controlCol,themeCol}) do
        for _,obj in ipairs(col:GetChildren()) do
            if obj:IsA("TextLabel") then
                obj.TextColor3 = theme.Accent
            end
        end
    end

    for key,b in pairs(selectionButtons) do
        b.BackgroundColor3 = selected[key] and theme.Accent or theme.Key
        b.TextColor3 = theme.KeyText
    end

    for _,b in ipairs({
        all,none,edit,minus,plus,
        opacityButton,reset,hide
    }) do
        b.BackgroundColor3 = theme.Key
        b.TextColor3 = theme.Text
    end

    edit.BackgroundColor3 = editing and theme.Accent or theme.Key
    sizeLabel.TextColor3 = theme.Accent

    for _,obj in pairs(keyObjects) do
        obj.BackgroundColor3 = theme.Key
        obj.TextColor3 = theme.KeyText

        for _,child in ipairs(obj:GetChildren()) do
            if child:IsA("UIStroke") then
                child.Color = theme.Border
            end
        end
    end

    themeScroll.ScrollBarImageColor3 = theme.Accent

    for themeName,b in pairs(themeButtons) do
        b.BackgroundColor3 = themes[themeName].Accent

        if themeName == "WHITE" then
            b.TextColor3 = Color3.fromRGB(25,35,55)
        else
            b.TextColor3 = Color3.fromRGB(255,255,255)
        end

        if themeName == name then
            b.BackgroundColor3 = theme.Key
            b.TextColor3 = theme.Accent
        end
    end

    reopen.BackgroundColor3 = theme.Accent
    reopen.TextColor3 = theme.KeyText
end

for name,b in pairs(themeButtons) do
    b.MouseButton1Click:Connect(function()
        applyTheme(name)
    end)
end

--==================================================
-- MENU VISIBILITY
--==================================================

hide.MouseButton1Click:Connect(function()
    main.Visible = false
    reopen.Visible = true
end)

reopen.MouseButton1Click:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

--==================================================
-- INITIALIZATION
--==================================================

refresh()
applyTheme("RED")

-- LOADING ANIMATION

local steps = {
    "LOADING INTERFACE...",
    "INITIALIZING KEYBOARD...",
    "LOADING CUSTOMIZATION...",
    "PREPARING CONTROLS...",
    "ALMOST READY..."
}

for i = 1,100 do
    local progress = i/100

    bar.Size = UDim2.fromScale(progress,1)
    percentage.Text = i.."%"

    local index = math.clamp(
        math.ceil(i/20),1,#steps
    )

    subtitle.Text = steps[index]

    task.wait(0.025)
end

subtitle.Text = "READY!"
percentage.Text = "100%"

task.wait(0.35)

-- FADE OUT

local fadeInfo = TweenInfo.new(
    0.5,
    Enum.EasingStyle.Quad,
    Enum.EasingDirection.Out
)

for _,obj in ipairs(loading:GetDescendants()) do
    if obj:IsA("TextLabel") then
        TweenService:Create(
            obj,fadeInfo,{TextTransparency=1}
        ):Play()

    elseif obj:IsA("Frame") then
        TweenService:Create(
            obj,fadeInfo,{BackgroundTransparency=1}
        ):Play()
    end
end

TweenService:Create(
    loading,fadeInfo,
    {BackgroundTransparency=1}
):Play()

task.wait(0.55)

loading:Destroy()

-- OPEN PANEL

main.Visible = true
board.Visible = true

gui.Destroying:Connect(function()
    releaseAll()

    if cameraConnection then
        cameraConnection:Disconnect()
    end
end)

print("MEDAL KEYBOARD V11 LOADED")
