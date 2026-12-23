--[[
    ========================================================================
    IRIS ULTIMATE — ROTOM PHONE EDITION (SCARLET & VIOLET)
    Design System: Rotom Phone Metallic Chassis + Frosted Acrylic + Vector UI
    Runtime: Roblox Luau (Universal Executor & CoreGui Compatible)
    Modes: "Scarlet" (Light default, alias "Light") & "Violet" (Dark, alias "Dark")
    ========================================================================
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

------------------------------------------------------------------------
-- 1. THEME TOKENS (SCARLET LIGHT & VIOLET DARK)
------------------------------------------------------------------------
local currentThemeMode = "Scarlet"

local Themes = {
    Scarlet = {
        name = "Scarlet",
        isLight = true,
        -- Chassis
        chassisOuter = Color3.fromRGB(226, 232, 240),
        chassisOuterStroke = Color3.fromRGB(30, 41, 59),
        chassisAccent = Color3.fromRGB(255, 61, 31),
        chassisAccent2 = Color3.fromRGB(250, 204, 21),
        chassisTrim = Color3.fromRGB(250, 204, 21),
        screenBg = Color3.fromRGB(248, 250, 252),
        screenTrans = 0.08,
        -- Header / Dock
        bannerBg = Color3.fromRGB(24, 32, 56),
        bannerLine = Color3.fromRGB(250, 204, 21),
        brandText = Color3.fromRGB(250, 204, 21),
        signalColor = Color3.fromRGB(34, 211, 238),
        -- Rotom Eye
        eyeOuter = Color3.fromRGB(255, 61, 31),
        eyeRing = Color3.fromRGB(56, 189, 248),
        eyeLensA = Color3.fromRGB(224, 242, 254),
        eyeLensB = Color3.fromRGB(6, 182, 212),
        eyeLensC = Color3.fromRGB(14, 116, 144),
        eyePupil = Color3.fromRGB(8, 51, 68),
        -- Profile plate
        profileGradA = Color3.fromRGB(254, 240, 138),
        profileGradB = Color3.fromRGB(234, 179, 8),
        profileStroke = Color3.fromRGB(202, 138, 4),
        profileName = Color3.fromRGB(24, 32, 56),
        profileKey = Color3.fromRGB(21, 128, 61),
        -- Sidebar & cards
        sidebarBg = Color3.fromRGB(255, 255, 255),
        sidebarTrans = 0.26,
        sidebarStroke = Color3.fromRGB(203, 213, 225),
        cardBg = Color3.fromRGB(255, 255, 255),
        cardTrans = 0.22,
        cardHover = Color3.fromRGB(241, 245, 249),
        cardStroke = Color3.fromRGB(203, 213, 225),
        cardStrokeTrans = 0.18,
        -- Active Tab
        tabActiveA = Color3.fromRGB(255, 61, 31),
        tabActiveB = Color3.fromRGB(249, 115, 22),
        tabActiveStroke = Color3.fromRGB(250, 204, 21),
        tabActiveBar = Color3.fromRGB(250, 204, 21),
        tabInactiveText = Color3.fromRGB(30, 41, 59),
        tabInactiveIcon = Color3.fromRGB(51, 65, 85),
        -- Text
        textPrimary = Color3.fromRGB(15, 23, 42),
        textSecondary = Color3.fromRGB(71, 85, 105),
        pageTitle = Color3.fromRGB(24, 32, 56),
        -- Section Pill
        sectionPillBg = Color3.fromRGB(37, 50, 75),
        sectionPillAccent = Color3.fromRGB(250, 204, 21),
        sectionLine = Color3.fromRGB(148, 163, 184),
        -- Sliders & Toggles
        trackBg = Color3.fromRGB(226, 232, 240),
        trackStroke = Color3.fromRGB(148, 163, 184),
        tickColor = Color3.fromRGB(255, 255, 255),
        sliderFillA = Color3.fromRGB(255, 61, 31),
        sliderFillB = Color3.fromRGB(249, 115, 22),
        sliderFillC = Color3.fromRGB(250, 204, 21),
        toggleOffBg = Color3.fromRGB(203, 213, 225),
        toggleOffStroke = Color3.fromRGB(148, 163, 184),
        toggleOnBg = Color3.fromRGB(34, 211, 238),
        toggleOnStroke = Color3.fromRGB(255, 61, 31),
        -- Pokeball
        ballTop = Color3.fromRGB(255, 61, 31),
        ballDot = Color3.fromRGB(148, 163, 184),
        -- Accents
        accent = Color3.fromRGB(255, 61, 31),
        accentGlow = Color3.fromRGB(249, 115, 22),
        valueText = Color3.fromRGB(55, 48, 163),
        -- Footer
        footerBg = Color3.fromRGB(24, 32, 56),
        footerText = Color3.fromRGB(226, 232, 240),
        footerBar = Color3.fromRGB(250, 204, 21),
        -- Emblem
        emblemBody = Color3.fromRGB(255, 61, 31),
        emblemEye = Color3.fromRGB(224, 242, 254),
        -- Mode pill
        modeTrack = Color3.fromRGB(51, 65, 85),
        modeKnob = Color3.fromRGB(255, 255, 255),
        -- Status
        success = Color3.fromRGB(34, 197, 94),
        warning = Color3.fromRGB(250, 204, 21),
        danger = Color3.fromRGB(239, 68, 68),
        white = Color3.fromRGB(255, 255, 255),
        ink = Color3.fromRGB(24, 32, 56),
    },
    Violet = {
        name = "Violet",
        isLight = false,
        -- Chassis
        chassisOuter = Color3.fromRGB(24, 24, 42),
        chassisOuterStroke = Color3.fromRGB(15, 17, 30),
        chassisAccent = Color3.fromRGB(147, 51, 234),
        chassisAccent2 = Color3.fromRGB(34, 211, 238),
        chassisTrim = Color3.fromRGB(34, 211, 238),
        screenBg = Color3.fromRGB(17, 19, 38),
        screenTrans = 0.10,
        -- Header / Dock
        bannerBg = Color3.fromRGB(15, 20, 40),
        bannerLine = Color3.fromRGB(34, 211, 238),
        brandText = Color3.fromRGB(192, 132, 252),
        signalColor = Color3.fromRGB(34, 211, 238),
        -- Rotom Eye
        eyeOuter = Color3.fromRGB(250, 204, 21),
        eyeRing = Color3.fromRGB(168, 85, 247),
        eyeLensA = Color3.fromRGB(224, 242, 254),
        eyeLensB = Color3.fromRGB(139, 92, 246),
        eyeLensC = Color3.fromRGB(34, 211, 238),
        eyePupil = Color3.fromRGB(30, 27, 75),
        -- Profile plate
        profileGradA = Color3.fromRGB(49, 46, 129),
        profileGradB = Color3.fromRGB(30, 27, 75),
        profileStroke = Color3.fromRGB(168, 85, 247),
        profileName = Color3.fromRGB(248, 250, 252),
        profileKey = Color3.fromRGB(74, 222, 128),
        -- Sidebar & cards
        sidebarBg = Color3.fromRGB(24, 27, 52),
        sidebarTrans = 0.24,
        sidebarStroke = Color3.fromRGB(88, 28, 135),
        cardBg = Color3.fromRGB(28, 32, 60),
        cardTrans = 0.24,
        cardHover = Color3.fromRGB(38, 43, 78),
        cardStroke = Color3.fromRGB(99, 102, 241),
        cardStrokeTrans = 0.45,
        -- Active Tab
        tabActiveA = Color3.fromRGB(147, 51, 234),
        tabActiveB = Color3.fromRGB(99, 102, 241),
        tabActiveStroke = Color3.fromRGB(34, 211, 238),
        tabActiveBar = Color3.fromRGB(34, 211, 238),
        tabInactiveText = Color3.fromRGB(203, 213, 225),
        tabInactiveIcon = Color3.fromRGB(165, 180, 252),
        -- Text
        textPrimary = Color3.fromRGB(248, 250, 252),
        textSecondary = Color3.fromRGB(148, 163, 184),
        pageTitle = Color3.fromRGB(125, 211, 252),
        -- Section Pill
        sectionPillBg = Color3.fromRGB(46, 16, 101),
        sectionPillAccent = Color3.fromRGB(34, 211, 238),
        sectionLine = Color3.fromRGB(76, 29, 149),
        -- Sliders & Toggles
        trackBg = Color3.fromRGB(15, 17, 34),
        trackStroke = Color3.fromRGB(88, 28, 135),
        tickColor = Color3.fromRGB(226, 232, 240),
        sliderFillA = Color3.fromRGB(168, 85, 247),
        sliderFillB = Color3.fromRGB(99, 102, 241),
        sliderFillC = Color3.fromRGB(34, 211, 238),
        toggleOffBg = Color3.fromRGB(30, 41, 59),
        toggleOffStroke = Color3.fromRGB(71, 85, 105),
        toggleOnBg = Color3.fromRGB(34, 211, 238),
        toggleOnStroke = Color3.fromRGB(168, 85, 247),
        -- Pokeball (Master/Violet style)
        ballTop = Color3.fromRGB(139, 92, 246),
        ballDot = Color3.fromRGB(6, 182, 212),
        -- Accents
        accent = Color3.fromRGB(168, 85, 247),
        accentGlow = Color3.fromRGB(34, 211, 238),
        valueText = Color3.fromRGB(125, 211, 252),
        -- Footer
        footerBg = Color3.fromRGB(15, 20, 40),
        footerText = Color3.fromRGB(226, 232, 240),
        footerBar = Color3.fromRGB(34, 211, 238),
        -- Emblem
        emblemBody = Color3.fromRGB(139, 92, 246),
        emblemEye = Color3.fromRGB(103, 232, 249),
        -- Mode pill
        modeTrack = Color3.fromRGB(30, 27, 75),
        modeKnob = Color3.fromRGB(59, 43, 120),
        -- Status
        success = Color3.fromRGB(52, 211, 153),
        warning = Color3.fromRGB(250, 204, 21),
        danger = Color3.fromRGB(248, 113, 113),
        white = Color3.fromRGB(255, 255, 255),
        ink = Color3.fromRGB(24, 32, 56),
    },
}

local Theme = {}
for k, v in pairs(Themes.Scarlet) do
    Theme[k] = v
end

local ThemeRegistry = {
    cards = {},
    cardStrokes = {},
    textsPrimary = {},
    textsSecondary = {},
    pageTitles = {},
    valueLabels = {},
    darkOnlyOutlines = {},
    tracks = {},
    trackStrokes = {},
    sliderGradients = {},
    sectionPills = {},
    sectionPillStrokes = {},
    sectionAccents = {},
    sectionLines = {},
    actionButtons = {},
    scrollBars = {},
    pokeballs = {},
    pokeballImages = {},
    emblems = {},
    emblemImages = {},
    toggleRefreshers = {},
    segmentedRefreshers = {},
}

local function loadRotomAsset(filename)
    if type(getcustomasset) ~= "function" then return nil end
    local path = "iris_rotom_v3/" .. filename
    if type(isfile) == "function" then
        local ok, exists = pcall(isfile, path)
        if not ok or not exists then return nil end
    end
    local ok, id = pcall(getcustomasset, path)
    if ok and id then return id end
    return nil
end

local RotomAssets = {
    Scarlet = {
        chassis = loadRotomAsset("rotom_chassis_scarlet_nb3.png"),
        eye = loadRotomAsset("rotom_eye_scarlet.png"),
        emblem = loadRotomAsset("rotom_emblem_scarlet.png"),
        pokeball = loadRotomAsset("pokeball_scarlet.png"),
        tabActive = loadRotomAsset("tab_active_scarlet.png"),
        profilePlate = loadRotomAsset("profile_plate_scarlet.png"),
        ballClosed = loadRotomAsset("pokeball_toggle_scarlet_closed_nb1.png"),
        ballOpen = loadRotomAsset("pokeball_toggle_scarlet_open_nb1.png"),
    },
    Violet = {
        chassis = loadRotomAsset("rotom_chassis_violet_nb3.png"),
        eye = loadRotomAsset("rotom_eye_violet.png"),
        emblem = loadRotomAsset("rotom_emblem_violet.png"),
        pokeball = loadRotomAsset("pokeball_violet.png"),
        tabActive = loadRotomAsset("tab_active_violet.png"),
        profilePlate = loadRotomAsset("profile_plate_violet.png"),
        ballClosed = loadRotomAsset("pokeball_toggle_violet_closed_nb1.png"),
        ballOpen = loadRotomAsset("pokeball_toggle_violet_open_nb1.png"),
    },
    whitePokeball = loadRotomAsset("icon_pokeball_white.png"),
}
local hasSvgChassis = (RotomAssets.Scarlet.chassis ~= nil and RotomAssets.Violet.chassis ~= nil)

local customAccentOverride = nil

------------------------------------------------------------------------
-- 2. ICONS & TYPOGRAPHY
------------------------------------------------------------------------
local Icons = {
    Main = "rbxassetid://10723407389",
    Misc = "rbxassetid://10734950309",
    Setting = "rbxassetid://10734950020",
    Lock = "rbxassetid://6031082533",
    Moon = {
        Id = "rbxassetid://16898729141",
        Size = Vector2.new(256, 256),
        Offset = Vector2.new(514, 514),
    },
    Sun = {
        Id = "rbxassetid://16898787671",
        Size = Vector2.new(256, 256),
        Offset = Vector2.new(0, 0),
    },
}

local function addTextOutline(label, thickness, transparency)
    local stroke = Instance.new("UIStroke")
    stroke.Name = "TextOutline"
    stroke.Color = Color3.fromRGB(15, 23, 42)
    stroke.Thickness = thickness or 1.5
    stroke.Transparency = transparency or 0
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    stroke.Parent = label
    return stroke
end

local function setNunitoWeight(label, weightEnum)
    if weightEnum == Enum.FontWeight.ExtraBold or weightEnum == Enum.FontWeight.Heavy then
        label.Font = Enum.Font.GothamBlack
    else
        label.Font = Enum.Font.GothamBold
    end
    return label
end

------------------------------------------------------------------------
-- 3. SPRING EASING & HELPERS
------------------------------------------------------------------------
local Spring = {
    Instant = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    Snappy = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    Bounce = TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0),
    Gentle = TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
}

local function tween(obj, info, props)
    local t = TweenService:Create(obj, info, props)
    t:Play()
    return t
end

local cleanupConnections = {}
local function track(conn)
    table.insert(cleanupConnections, conn)
    return conn
end

local function make(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    if parent then
        obj.Parent = parent
    end
    return obj
end

local function addCorner(parent, radiusScale, radiusOffset)
    return make("UICorner", {
        CornerRadius = UDim.new(radiusScale or 0, radiusOffset or 0),
    }, parent)
end

local function addStroke(parent, color, transparency, thickness)
    return make("UIStroke", {
        Color = color or Theme.cardStroke,
        Transparency = transparency or 0,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
end

------------------------------------------------------------------------
-- 4. CLEANUP & SCREEN ROOT
------------------------------------------------------------------------
local environment = (type(getgenv) == "function" and getgenv()) or nil
if environment then
    if type(environment.IRISCleanup) == "function" then
        pcall(environment.IRISCleanup)
    end
    if environment.IRISGui then
        pcall(function()
            environment.IRISGui:Destroy()
        end)
    end
end

local function getSafeGuiParent()
    local ok, core = pcall(function()
        return CoreGui
    end)
    if ok and core then
        return core
    end
    return PlayerGui
end

local guiParent = getSafeGuiParent()
for _, root in ipairs({ PlayerGui, (pcall(function() return CoreGui end) and CoreGui or nil) }) do
    if root then
        pcall(function()
            for _, child in ipairs(root:GetChildren()) do
                if child:IsA("ScreenGui") and (child.Name == "IRISLiquidMenu" or child.Name == "IRISMenu" or child.Name == "IRISRotomMenu") then
                    child:Destroy()
                end
            end
        end)
    end
end

local Screen = make("ScreenGui", {
    Name = "IRISRotomMenu",
    ResetOnSpawn = false,
    IgnoreGuiInset = false,
    DisplayOrder = 99999,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, guiParent)

------------------------------------------------------------------------
-- 5. PURE LUAU VECTOR COMPONENT FACTORIES
------------------------------------------------------------------------
local function createPokeball(parent, size, props)
    local imgAsset = RotomAssets[currentThemeMode] and RotomAssets[currentThemeMode].pokeball
    if imgAsset then
        local img = make("ImageLabel", {
            Name = "PokeballVector",
            Size = UDim2.fromOffset(size, size),
            BackgroundTransparency = 1,
            Image = imgAsset,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = (props and props.ZIndex) or 10,
        }, parent)
        if props then
            for k, v in pairs(props) do
                if k ~= "ZIndex" then
                    img[k] = v
                end
            end
        end
        table.insert(ThemeRegistry.pokeballImages, img)
        return img
    end

    local holder = make("Frame", {
        Name = "PokeballVector",
        Size = UDim2.fromOffset(size, size),
        BackgroundColor3 = Theme.white,
        BorderSizePixel = 0,
        ZIndex = (props and props.ZIndex) or 10,
    }, parent)
    if props then
        for k, v in pairs(props) do
            if k ~= "ZIndex" then
                holder[k] = v
            end
        end
    end
    addCorner(holder, 0.5, 0)
    addStroke(holder, Theme.ink, 0, math.max(1.5, size * 0.08))

    -- Hard-split hemisphere gradient (ClipsDescendants ignores UICorner on Frame)
    local ballGrad = make("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.ballTop),
            ColorSequenceKeypoint.new(0.49, Theme.ballTop),
            ColorSequenceKeypoint.new(0.51, Theme.white),
            ColorSequenceKeypoint.new(1, Theme.white),
        }),
        Rotation = 90,
    }, holder)

    -- Small glossy highlight only on larger Pokeballs (avoids "two eyes" look on 18px icons)
    if size >= 22 then
        local shine = make("Frame", {
            Size = UDim2.fromOffset(math.max(3, math.floor(size * 0.22)), math.max(2, math.floor(size * 0.12))),
            Position = UDim2.new(0.24, 0, 0.16, 0),
            Rotation = -28,
            BackgroundColor3 = Theme.white,
            BackgroundTransparency = 0.45,
            BorderSizePixel = 0,
            ZIndex = holder.ZIndex + 2,
        }, holder)
        addCorner(shine, 0.5, 0)
    end

    -- Horizontal band inset inside circular border
    local bandH = (size < 22) and 2 or math.max(2, math.floor(size * 0.12))
    make("Frame", {
        Name = "Band",
        Size = UDim2.new(1, -2, 0, bandH),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 1, 0.5, 0),
        BackgroundColor3 = Theme.ink,
        BorderSizePixel = 0,
        ZIndex = holder.ZIndex + 2,
    }, holder)

    -- Center button ring
    local coreSize = (size < 22) and 6 or math.max(6, math.floor(size * 0.36))
    local core = make("Frame", {
        Name = "Core",
        Size = UDim2.fromOffset(coreSize, coreSize),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundColor3 = Theme.white,
        BorderSizePixel = 0,
        ZIndex = holder.ZIndex + 3,
    }, holder)
    addCorner(core, 0.5, 0)
    addStroke(core, Theme.ink, 0, math.max(1.2, size * 0.065))

    -- Inner dot
    local dotSize = (size < 22) and 2 or math.max(2, math.floor(coreSize * 0.48))
    local dot = make("Frame", {
        Name = "Dot",
        Size = UDim2.fromOffset(dotSize, dotSize),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundColor3 = Theme.ballDot,
        BorderSizePixel = 0,
        ZIndex = holder.ZIndex + 4,
    }, core)
    addCorner(dot, 0.5, 0)

    table.insert(ThemeRegistry.pokeballs, { grad = ballGrad, dot = dot })
    return holder
end

local function createSignalBars(parent, position, zIndex)
    local holder = make("Frame", {
        Name = "SignalBars",
        Size = UDim2.fromOffset(26, 20),
        Position = position or UDim2.fromOffset(10, 10),
        BackgroundTransparency = 1,
        ZIndex = zIndex or 8,
    }, parent)
    local heights = { 6, 10, 14, 18 }
    local bars = {}
    for i, h in ipairs(heights) do
        local bar = make("Frame", {
            Size = UDim2.fromOffset(4, h),
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, (i - 1) * 6, 1, 0),
            BackgroundColor3 = Theme.signalColor,
            BorderSizePixel = 0,
            ZIndex = (zIndex or 8) + 1,
        }, holder)
        addCorner(bar, 0, 2)
        table.insert(bars, bar)
    end
    return holder, bars
end

local function createRotomEmblem(parent, size, position, zIndex)
    local imgAsset = RotomAssets[currentThemeMode] and RotomAssets[currentThemeMode].emblem
    if imgAsset then
        local img = make("ImageLabel", {
            Name = "RotomEmblem",
            Size = UDim2.fromOffset(size + 4, size + 4),
            Position = position or UDim2.fromOffset(0, 0),
            BackgroundTransparency = 1,
            Image = imgAsset,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = zIndex or 8,
        }, parent)
        table.insert(ThemeRegistry.emblemImages, img)
        return img
    end

    local holder = make("Frame", {
        Name = "RotomEmblem",
        Size = UDim2.fromOffset(size, size),
        Position = position or UDim2.fromOffset(0, 0),
        BackgroundTransparency = 1,
        ZIndex = zIndex or 8,
    }, parent)

    -- Rotated diamond face body
    local body = make("Frame", {
        Size = UDim2.fromOffset(math.floor(size * 0.72), math.floor(size * 0.72)),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 1),
        Rotation = 45,
        BackgroundColor3 = Theme.emblemBody,
        BorderSizePixel = 0,
        ZIndex = holder.ZIndex,
    }, holder)
    addCorner(body, 0, 4)
    addStroke(body, Theme.ink, 0, 1.5)

    -- Left & right bright eyes
    local eyeSize = math.max(3, math.floor(size * 0.2))
    local leftEye = make("Frame", {
        Size = UDim2.fromOffset(eyeSize, eyeSize),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.36, 0, 0.5, 1),
        BackgroundColor3 = Theme.emblemEye,
        BorderSizePixel = 0,
        ZIndex = holder.ZIndex + 2,
    }, holder)
    addCorner(leftEye, 0.5, 0)

    local rightEye = make("Frame", {
        Size = UDim2.fromOffset(eyeSize, eyeSize),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.64, 0, 0.5, 1),
        BackgroundColor3 = Theme.emblemEye,
        BorderSizePixel = 0,
        ZIndex = holder.ZIndex + 2,
    }, holder)
    addCorner(rightEye, 0.5, 0)

    table.insert(ThemeRegistry.emblems, { body = body, leftEye = leftEye, rightEye = rightEye })
    return holder
end

------------------------------------------------------------------------
-- 6. TOAST NOTIFICATION SYSTEM
------------------------------------------------------------------------
local ToastContainer = make("Frame", {
    Name = "ToastContainer",
    Size = UDim2.new(0, 340, 1, 0),
    Position = UDim2.new(0.5, -170, 0, 20),
    BackgroundTransparency = 1,
    ZIndex = 9999,
}, Screen)

make("UIListLayout", {
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    VerticalAlignment = Enum.VerticalAlignment.Top,
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, ToastContainer)

local function notify(title, message, duration, statusType)
    duration = duration or 2.8
    local statusColor = Theme.accent
    if statusType == "success" then statusColor = Theme.success
    elseif statusType == "warning" then statusColor = Theme.warning
    elseif statusType == "danger" then statusColor = Theme.danger
    end

    local toast = make("Frame", {
        Name = "Toast",
        Size = UDim2.fromOffset(320, 50),
        BackgroundColor3 = Theme.bannerBg,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 10000,
    }, ToastContainer)
    addCorner(toast, 0, 12)
    addStroke(toast, statusColor, 0.25, 1.5)

    local dot = make("Frame", {
        Size = UDim2.fromOffset(10, 10),
        Position = UDim2.fromOffset(14, 20),
        BackgroundColor3 = statusColor,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 10001,
    }, toast)
    addCorner(dot, 0.5, 0)

    local titleLbl = setNunitoWeight(make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(32, 7),
        Size = UDim2.new(1, -42, 0, 18),
        Text = string.upper(title),
        TextColor3 = Theme.white,
        TextTransparency = 1,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 10001,
    }, toast), Enum.FontWeight.Bold)

    local descLbl = setNunitoWeight(make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(32, 25),
        Size = UDim2.new(1, -42, 0, 16),
        Text = message,
        TextColor3 = Color3.fromRGB(203, 213, 225),
        TextTransparency = 1,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 10001,
    }, toast), Enum.FontWeight.Medium)

    tween(toast, Spring.Bounce, { BackgroundTransparency = 0.08 })
    tween(dot, Spring.Snappy, { BackgroundTransparency = 0 })
    tween(titleLbl, Spring.Snappy, { TextTransparency = 0 })
    tween(descLbl, Spring.Snappy, { TextTransparency = 0 })

    task.delay(duration, function()
        if toast and toast.Parent then
            local fade = tween(toast, Spring.Snappy, { BackgroundTransparency = 1, Size = UDim2.fromOffset(320, 0) })
            tween(dot, Spring.Instant, { BackgroundTransparency = 1 })
            tween(titleLbl, Spring.Instant, { TextTransparency = 1 })
            tween(descLbl, Spring.Instant, { TextTransparency = 1 })
            fade.Completed:Connect(function()
                if toast then toast:Destroy() end
            end)
        end
    end)
end

------------------------------------------------------------------------
-- 7. REOPEN PILL (DYNAMIC ISLAND)
------------------------------------------------------------------------
local pillBaseWidth = 152
local pillExpandWidth = 182
local pillHeight = 36
local pillIsHovered = false

local ReopenPill = make("TextButton", {
    Name = "IRISReopenPill",
    Size = UDim2.fromOffset(pillBaseWidth, pillHeight),
    Position = UDim2.new(0.5, 0, 0, 16),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = Theme.bannerBg,
    BackgroundTransparency = 0.08,
    AutoButtonColor = false,
    Text = "",
    Visible = false,
    ZIndex = 500,
    ClipsDescendants = true,
}, Screen)
addCorner(ReopenPill, 0.5, 0)
local pillStroke = addStroke(ReopenPill, Theme.chassisAccent, 0.15, 2)

createPokeball(ReopenPill, 18, {
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 10, 0.5, 0),
    ZIndex = 503,
})

local pillBrand = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(34, 0),
    Size = UDim2.new(0, 56, 1, 0),
    Font = Enum.Font.FredokaOne,
    Text = "IRIS",
    TextColor3 = Theme.brandText,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 503,
}, ReopenPill)

local pillFps = setNunitoWeight(make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -64, 0, 0),
    Size = UDim2.fromOffset(52, pillHeight),
    Text = "60 FPS",
    TextColor3 = Theme.success,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 503,
}, ReopenPill), Enum.FontWeight.Bold)

local pillExpandText = setNunitoWeight(make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -76, 0, 0),
    Size = UDim2.fromOffset(64, pillHeight),
    Text = "OPEN ↗",
    TextColor3 = Theme.signalColor,
    TextSize = 11,
    TextTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 504,
}, ReopenPill), Enum.FontWeight.Bold)

ReopenPill.MouseEnter:Connect(function()
    pillIsHovered = true
    tween(ReopenPill, Spring.Gentle, { Size = UDim2.fromOffset(pillExpandWidth, pillHeight) })
    tween(pillFps, Spring.Instant, { TextTransparency = 1 })
    tween(pillExpandText, Spring.Instant, { TextTransparency = 0 })
end)
ReopenPill.MouseLeave:Connect(function()
    pillIsHovered = false
    tween(ReopenPill, Spring.Gentle, { Size = UDim2.fromOffset(pillBaseWidth, pillHeight) })
    tween(pillFps, Spring.Instant, { TextTransparency = 0 })
    tween(pillExpandText, Spring.Instant, { TextTransparency = 1 })
end)

------------------------------------------------------------------------
-- 8. ROTOM PHONE CHASSIS (820 x 510)
------------------------------------------------------------------------
local ShellSize = Vector2.new(820, 510)

local MainGlow = make("Frame", {
    Name = "MainAmbientGlow",
    Size = UDim2.fromOffset(ShellSize.X + 18, ShellSize.Y + 18),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Theme.accentGlow,
    BackgroundTransparency = 0.88,
    BorderSizePixel = 0,
    Visible = not hasSvgChassis,
    ZIndex = 1,
}, Screen)
addCorner(MainGlow, 0, 30)

-- Outer Metallic Rotom Phone Bezel
local Main = make("Frame", {
    Name = "MainFrame",
    Size = UDim2.fromOffset(ShellSize.X, ShellSize.Y),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Theme.chassisOuter,
    BackgroundTransparency = hasSvgChassis and 1 or 0,
    BorderSizePixel = 0,
    ClipsDescendants = not hasSvgChassis,
    Active = true,
    ZIndex = 2,
}, Screen)
addCorner(Main, 0, 24)
local mainOuterStroke = addStroke(Main, Theme.chassisOuterStroke, hasSvgChassis and 1 or 0, 2.5)

-- Sculpted Chassis Overlay (hollow center, Active = false so clicks always reach inner UI)
local ChassisImage = nil
if hasSvgChassis then
    ChassisImage = make("ImageLabel", {
        Name = "RotomChassisSVG",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = RotomAssets.Scarlet.chassis,
        ScaleType = Enum.ScaleType.Stretch,
        Active = false,
        ZIndex = 4,
    }, Main)
end

-- Inner Colored Accent Frame (Scarlet Red / Violet Purple-Cyan Gradient)
local InnerFrame = make("Frame", {
    Name = "AccentBezel",
    Size = UDim2.new(1, -12, 1, -12),
    Position = UDim2.fromOffset(6, 6),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 3,
}, Main)
addCorner(InnerFrame, 0, 20)
-- White base so UIGradient colors are never multiplied by Scarlet red
local accentBezelStroke = addStroke(InnerFrame, Color3.fromRGB(255, 255, 255), hasSvgChassis and 1 or 0, 3)
local accentBezelGrad = make("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.chassisAccent),
        ColorSequenceKeypoint.new(0.5, Theme.chassisAccent2),
        ColorSequenceKeypoint.new(1, Theme.chassisAccent),
    }),
    Rotation = 20,
}, accentBezelStroke)

-- Top & Bottom Tech Accent Trims
local TopTrim = make("Frame", {
    Size = UDim2.new(0, 170, 0, 4),
    Position = UDim2.new(0, 240, 0, 4),
    BackgroundColor3 = Theme.chassisTrim,
    BorderSizePixel = 0,
    Visible = not hasSvgChassis,
    ZIndex = 4,
}, Main)
addCorner(TopTrim, 0, 2)

local BottomTrim = make("Frame", {
    Size = UDim2.new(0, 150, 0, 4),
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -190, 1, -4),
    BackgroundColor3 = Theme.chassisTrim,
    BorderSizePixel = 0,
    Visible = not hasSvgChassis,
    ZIndex = 4,
}, Main)
addCorner(BottomTrim, 0, 2)

-- Inner Frosted Screen
local ScreenSurface = make("Frame", {
    Name = "FrostedScreen",
    Size = hasSvgChassis and UDim2.new(1, -52, 1, -56) or UDim2.new(1, -20, 1, -20),
    Position = hasSvgChassis and UDim2.fromOffset(26, 28) or UDim2.fromOffset(10, 10),
    BackgroundColor3 = Theme.screenBg,
    BackgroundTransparency = Theme.screenTrans,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Active = true,
    ZIndex = 3,
}, Main)
addCorner(ScreenSurface, 0, hasSvgChassis and 22 or 16)
local screenStroke = addStroke(ScreenSurface, Theme.ink, hasSvgChassis and 1 or 0.72, 1)

-- Subtle translucent Poké Ball watermark on frosted glass
local ScreenWatermark = make("ImageLabel", {
    Name = "ScreenWatermark",
    Size = UDim2.fromOffset(260, 260),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.62, 0, 0.56, 0),
    BackgroundTransparency = 1,
    Image = RotomAssets.whitePokeball or RotomAssets.Scarlet.pokeball or "",
    ImageColor3 = Theme.isLight and Color3.fromRGB(148, 163, 184) or Color3.fromRGB(129, 140, 248),
    ImageTransparency = 0.93,
    ScaleType = Enum.ScaleType.Fit,
    ZIndex = 4,
}, ScreenSurface)

------------------------------------------------------------------------
-- 9. HEADER BAR (ROTOM EYE, BRAND BANNER, PROFILE DOCK, MODE PILL)
------------------------------------------------------------------------
local Header = make("Frame", {
    Name = "HeaderBar",
    Size = UDim2.new(1, 0, 0, 62),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Active = true,
    ZIndex = 5,
}, ScreenSurface)

-- Rotom Camera Eye (Interactive Minimize Button — transparent hitbox over painted 3D lens when using Nano Banana chassis)
local hasSvgEye = (not hasSvgChassis) and (RotomAssets.Scarlet.eye ~= nil and RotomAssets.Violet.eye ~= nil)
local RotomEyeBtn = make("TextButton", {
    Name = "RotomCameraEye",
    Size = hasSvgChassis and UDim2.fromOffset(52, 52) or (hasSvgEye and UDim2.fromOffset(52, 52) or UDim2.fromOffset(46, 46)),
    Position = hasSvgChassis and UDim2.fromOffset(22, 30) or (hasSvgEye and UDim2.fromOffset(20, 12) or UDim2.fromOffset(12, 8)),
    BackgroundColor3 = Theme.eyeOuter,
    BackgroundTransparency = (hasSvgChassis or hasSvgEye) and 1 or 0,
    AutoButtonColor = false,
    Text = "",
    Visible = not hasSvgChassis,
    ZIndex = 12,
}, hasSvgChassis and Main or Header)
addCorner(RotomEyeBtn, 0.5, 0)
addStroke(RotomEyeBtn, Theme.ink, (hasSvgChassis or hasSvgEye) and 1 or 0, 2)

local RotomEyeImage = nil
if hasSvgEye then
    RotomEyeImage = make("ImageLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = RotomAssets.Scarlet.eye,
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = 13,
    }, RotomEyeBtn)
end

local eyeSocket = make("Frame", {
    Size = UDim2.fromOffset(36, 36),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundColor3 = Color3.fromRGB(15, 23, 42),
    BorderSizePixel = 0,
    Visible = (not hasSvgChassis) and (not hasSvgEye),
    ZIndex = 13,
}, RotomEyeBtn)
addCorner(eyeSocket, 0.5, 0)
local eyeSocketStroke = addStroke(eyeSocket, Theme.eyeRing, 0, 2)

local eyeLens = make("Frame", {
    Size = UDim2.fromOffset(26, 26),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
    ZIndex = 14,
}, eyeSocket)
addCorner(eyeLens, 0.5, 0)
local eyeLensGrad = make("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.eyeLensA),
        ColorSequenceKeypoint.new(0.45, Theme.eyeLensB),
        ColorSequenceKeypoint.new(1, Theme.eyeLensC),
    }),
    Rotation = 135,
}, eyeLens)

local eyePupil = make("Frame", {
    Size = UDim2.fromOffset(10, 10),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundColor3 = Theme.eyePupil,
    BorderSizePixel = 0,
    ZIndex = 15,
}, eyeLens)
addCorner(eyePupil, 0.5, 0)

local eyeSpec1 = make("Frame", {
    Size = UDim2.fromOffset(6, 6),
    Position = UDim2.fromOffset(4, 3),
    BackgroundColor3 = Theme.white,
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    ZIndex = 16,
}, eyeLens)
addCorner(eyeSpec1, 0.5, 0)

local eyeSpec2 = make("Frame", {
    Size = UDim2.fromOffset(3, 3),
    Position = UDim2.fromOffset(18, 17),
    BackgroundColor3 = Color3.fromRGB(186, 230, 253),
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    ZIndex = 16,
}, eyeLens)
addCorner(eyeSpec2, 0.5, 0)

RotomEyeBtn.MouseEnter:Connect(function()
    if hasSvgChassis then
        tween(RotomEyeBtn, Spring.Instant, { Size = UDim2.fromOffset(52, 52), Position = UDim2.fromOffset(22, 30) })
    elseif hasSvgEye then
        tween(RotomEyeBtn, Spring.Instant, { Size = UDim2.fromOffset(54, 54), Position = UDim2.fromOffset(19, 11) })
    else
        tween(RotomEyeBtn, Spring.Instant, { Size = UDim2.fromOffset(48, 48), Position = UDim2.fromOffset(11, 7) })
    end
end)
RotomEyeBtn.MouseLeave:Connect(function()
    if hasSvgChassis then
        tween(RotomEyeBtn, Spring.Instant, { Size = UDim2.fromOffset(52, 52), Position = UDim2.fromOffset(22, 30) })
    elseif hasSvgEye then
        tween(RotomEyeBtn, Spring.Instant, { Size = UDim2.fromOffset(52, 52), Position = UDim2.fromOffset(20, 12) })
    else
        tween(RotomEyeBtn, Spring.Instant, { Size = UDim2.fromOffset(46, 46), Position = UDim2.fromOffset(12, 8) })
    end
end)

-- Top Frame Drag Area (reparented onto Main so top bezel & corners always drag smoothly)
local DragArea = make("TextButton", {
    Name = "WindowDragSurface",
    Size = UDim2.new(1, -250, 0, 72),
    Position = UDim2.fromOffset(0, 0),
    BackgroundTransparency = 1,
    AutoButtonColor = false,
    Active = true,
    Text = "",
    ZIndex = 6,
}, Main)

-- Right Status Dock (Profile Plate + Dual Moon/Sun Mode Toggle)
local RightDock = make("Frame", {
    Name = "RightStatusDock",
    Size = hasSvgChassis and UDim2.fromOffset(230, 38) or UDim2.fromOffset(304, 46),
    AnchorPoint = Vector2.new(1, 0),
    Position = hasSvgChassis and UDim2.new(1, -24, 0, 18) or UDim2.new(1, -12, 0, 8),
    BackgroundColor3 = Theme.bannerBg,
    BackgroundTransparency = hasSvgChassis and 1 or 0,
    BorderSizePixel = 0,
    ZIndex = 7,
}, hasSvgChassis and Main or Header)
addCorner(RightDock, 0, 12)
local dockStroke = addStroke(RightDock, Theme.bannerLine, hasSvgChassis and 1 or 0.35, 1.5)

-- Profile Plate (Clickable for Privacy Mode)
local hasSvgProfilePlate = (RotomAssets.Scarlet.profilePlate ~= nil and RotomAssets.Violet.profilePlate ~= nil)
local UserPill = make("TextButton", {
    Name = "UserProfilePlate",
    Size = hasSvgChassis and UDim2.fromOffset(162, 34) or UDim2.fromOffset(220, 34),
    Position = hasSvgChassis and UDim2.fromOffset(4, 4) or UDim2.fromOffset(4, 5),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = hasSvgProfilePlate and 1 or 0,
    AutoButtonColor = false,
    Text = "",
    ClipsDescendants = true,
    ZIndex = 8,
}, RightDock)
addCorner(UserPill, 0, 9)
local userPillGrad = make("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.profileGradA),
        ColorSequenceKeypoint.new(1, Theme.profileGradB),
    }),
    Rotation = 0,
    Enabled = not hasSvgProfilePlate,
}, UserPill)
local userPillStroke = addStroke(UserPill, Theme.profileStroke, hasSvgProfilePlate and 1 or 0.1, 1.5)
local ProfilePlateImg = nil
if hasSvgProfilePlate then
    ProfilePlateImg = make("ImageLabel", {
        Name = "ProfilePlateSVG",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = RotomAssets.Scarlet.profilePlate,
        ScaleType = Enum.ScaleType.Stretch,
        ZIndex = 8,
    }, UserPill)
end

local UserAvatar = make("ImageLabel", {
    Name = "UserAvatar",
    Size = UDim2.fromOffset(26, 26),
    Position = UDim2.fromOffset(5, 4),
    BackgroundColor3 = Theme.bannerBg,
    Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150",
    ZIndex = 9,
}, UserPill)
addCorner(UserAvatar, 0.5, 0)
addStroke(UserAvatar, Theme.ink, 0.25, 1.2)

local UserName = setNunitoWeight(make("TextLabel", {
    Name = "UserName",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(37, 2),
    Size = hasSvgChassis and UDim2.fromOffset(106, 16) or UDim2.fromOffset(152, 16),
    Text = LocalPlayer.DisplayName or LocalPlayer.Name,
    TextColor3 = Theme.profileName,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 9,
}, UserPill), Enum.FontWeight.Bold)

local UserStatus = setNunitoWeight(make("TextLabel", {
    Name = "KeyStatusLabel",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(37, 17),
    Size = hasSvgChassis and UDim2.fromOffset(106, 14) or UDim2.fromOffset(152, 14),
    Text = "Key: " .. (_G.IRIS_KeyDuration or "Lifetime"),
    TextColor3 = Theme.profileKey,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9,
}, UserPill), Enum.FontWeight.Bold)

createPokeball(UserPill, 18, {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -6, 0.5, 0),
    ZIndex = 10,
})

local PrivacyBadge = make("Frame", {
    Name = "PrivacyBadge",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(0, 22),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 11,
}, UserPill)

make("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, PrivacyBadge)

local LockIcon = make("ImageLabel", {
    Size = UDim2.fromOffset(14, 14),
    BackgroundTransparency = 1,
    Image = Icons.Lock,
    ImageColor3 = Theme.profileKey,
    ScaleType = Enum.ScaleType.Fit,
    LayoutOrder = 1,
    ZIndex = 11,
}, PrivacyBadge)

local PrivacyKeyLabel = setNunitoWeight(make("TextLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.fromOffset(0, 20),
    AutomaticSize = Enum.AutomaticSize.X,
    Text = "Key: " .. (_G.IRIS_KeyDuration or "Lifetime"),
    TextColor3 = Theme.profileKey,
    TextSize = 12,
    LayoutOrder = 2,
    ZIndex = 11,
}, PrivacyBadge), Enum.FontWeight.Bold)

local isUserHidden = false
local function setIdentityPrivacy(hidden)
    isUserHidden = hidden
    local durationText = "Key: " .. (_G.IRIS_KeyDuration or "Lifetime")
    PrivacyKeyLabel.Text = durationText
    UserStatus.Text = durationText
    if isUserHidden then
        UserAvatar.Visible = false
        UserName.Visible = false
        UserStatus.Visible = false
        PrivacyBadge.Visible = true
    else
        PrivacyBadge.Visible = false
        UserAvatar.Visible = true
        UserName.Visible = true
        UserStatus.Visible = true
    end
end

_G.IRIS_ToggleIdentityPrivacy = function()
    setIdentityPrivacy(not isUserHidden)
    return isUserHidden
end

_G.IRIS_SetKeyDuration = function(duration)
    _G.IRIS_KeyDuration = duration
    local t = "Key: " .. tostring(duration)
    if UserStatus and UserStatus.Parent then UserStatus.Text = t end
    if PrivacyKeyLabel and PrivacyKeyLabel.Parent then PrivacyKeyLabel.Text = t end
end

UserPill.MouseButton1Click:Connect(function()
    setIdentityPrivacy(not isUserHidden)
    notify("Privacy Mode", isUserHidden and "Player identity hidden" or "Player identity visible", 1.8, "info")
end)

-- Dual Moon/Sun Toggle Pill (Violet <-> Scarlet)
local ModeToggleBtn = make("TextButton", {
    Name = "ModeTogglePill",
    Size = hasSvgChassis and UDim2.fromOffset(60, 28) or UDim2.fromOffset(62, 28),
    AnchorPoint = Vector2.new(1, 0.5),
    Position = hasSvgChassis and UDim2.new(1, -4, 0.5, 0) or UDim2.new(1, -8, 0.5, 0),
    BackgroundColor3 = Theme.modeTrack,
    AutoButtonColor = false,
    Text = "",
    ZIndex = 8,
}, RightDock)
addCorner(ModeToggleBtn, 0.5, 0)
addStroke(ModeToggleBtn, Color3.fromRGB(100, 116, 139), 0.3, 1.2)

local MoonIcon = make("ImageLabel", {
    Size = UDim2.fromOffset(15, 15),
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 8, 0.5, 0),
    BackgroundTransparency = 1,
    Image = Icons.Moon.Id,
    ImageRectSize = Icons.Moon.Size,
    ImageRectOffset = Icons.Moon.Offset,
    ImageColor3 = Color3.fromRGB(226, 232, 240),
    ScaleType = Enum.ScaleType.Fit,
    ZIndex = 12,
}, ModeToggleBtn)

local SunIcon = make("ImageLabel", {
    Size = UDim2.fromOffset(15, 15),
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -8, 0.5, 0),
    BackgroundTransparency = 1,
    Image = Icons.Sun.Id,
    ImageRectSize = Icons.Sun.Size,
    ImageRectOffset = Icons.Sun.Offset,
    ImageColor3 = Color3.fromRGB(217, 119, 6),
    ScaleType = Enum.ScaleType.Fit,
    ZIndex = 12,
}, ModeToggleBtn)

local ModeKnob = make("Frame", {
    Name = "ModeKnob",
    Size = UDim2.fromOffset(22, 22),
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(1, -25, 0.5, 0), -- Right = Scarlet (Sun)
    BackgroundColor3 = Theme.modeKnob,
    BorderSizePixel = 0,
    ZIndex = 10,
}, ModeToggleBtn)
addCorner(ModeKnob, 0.5, 0)
addStroke(ModeKnob, Theme.ink, 0.65, 1)

------------------------------------------------------------------------
-- 10. SIDEBAR, CONTENT CONTAINER & BOTTOM-RIGHT FOOTER NOTCH
------------------------------------------------------------------------
local Sidebar = make("Frame", {
    Name = "Sidebar",
    Size = hasSvgChassis and UDim2.fromOffset(176, 392) or UDim2.fromOffset(178, 404),
    Position = hasSvgChassis and UDim2.fromOffset(10, 58) or UDim2.fromOffset(14, 70),
    BackgroundColor3 = Theme.sidebarBg,
    BackgroundTransparency = Theme.sidebarTrans,
    BorderSizePixel = 0,
    ZIndex = 5,
}, ScreenSurface)
addCorner(Sidebar, 0, 14)
local sidebarStroke = addStroke(Sidebar, Theme.sidebarStroke, 0.25, 1.5)

local SidebarScroll = make("ScrollingFrame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 0,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ZIndex = 6,
}, Sidebar)

make("UIListLayout", {
    FillDirection = Enum.FillDirection.Vertical,
    Padding = UDim.new(0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, SidebarScroll)

make("UIPadding", {
    PaddingTop = UDim.new(0, 14),
    PaddingBottom = UDim.new(0, 14),
    PaddingLeft = UDim.new(0, 12),
    PaddingRight = UDim.new(0, 12),
}, SidebarScroll)

local Content = make("Frame", {
    Name = "ContentContainer",
    Size = hasSvgChassis and UDim2.new(1, -210, 1, -86) or UDim2.new(1, -218, 1, -108),
    Position = hasSvgChassis and UDim2.fromOffset(198, 56) or UDim2.fromOffset(204, 70),
    BackgroundTransparency = 1,
    ZIndex = 5,
}, ScreenSurface)

-- Bottom-Right Tech Footer Notch
local FooterNotch = make("Frame", {
    Name = "FooterNotch",
    Size = hasSvgChassis and UDim2.fromOffset(136, 22) or UDim2.fromOffset(196, 28),
    AnchorPoint = Vector2.new(1, 1),
    Position = hasSvgChassis and UDim2.new(1, -58, 1, -22) or UDim2.new(1, -12, 1, -6),
    BackgroundColor3 = Theme.footerBg,
    BackgroundTransparency = hasSvgChassis and 1 or 0,
    BorderSizePixel = 0,
    ZIndex = 7,
}, hasSvgChassis and Main or ScreenSurface)
addCorner(FooterNotch, 0, 8)
local footerStroke = addStroke(FooterNotch, Theme.footerBar, hasSvgChassis and 1 or 0.35, 1.2)

local footerTopBar = make("Frame", {
    Size = UDim2.new(1, -16, 0, 2),
    Position = UDim2.fromOffset(8, 0),
    BackgroundColor3 = Theme.footerBar,
    BorderSizePixel = 0,
    Visible = not hasSvgChassis,
    ZIndex = 8,
}, FooterNotch)

local FooterStats = setNunitoWeight(make("TextLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, -12, 1, 0),
    Position = UDim2.fromOffset(6, 0),
    Text = "FPS: --  •  PING: --",
    TextColor3 = Theme.white,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Center,
    RichText = true,
    ZIndex = 9,
}, FooterNotch), Enum.FontWeight.ExtraBold)
addTextOutline(FooterStats, 1.4, 0)

------------------------------------------------------------------------
-- 11. PAGE MANAGEMENT & LIVE THEME ORCHESTRATION
------------------------------------------------------------------------
local Pages = {}
local NavButtons = {}
local activePageName = nil
local syncBrightnessPicker = nil

local function selectTab(tabName, forceRefresh)
    if activePageName == tabName and not forceRefresh then
        return
    end
    activePageName = tabName

    for name, page in pairs(Pages) do
        if name == tabName then
            page.Visible = true
            if not forceRefresh then
                page.Position = UDim2.fromOffset(14, 0)
                tween(page, Spring.Snappy, { Position = UDim2.fromOffset(0, 0) })
            end
        else
            page.Visible = false
        end
    end

    for name, item in pairs(NavButtons) do
        local isSelected = (name == tabName)
        local activeTabAsset = RotomAssets[currentThemeMode] and RotomAssets[currentThemeMode].tabActive
        if isSelected then
            if activeTabAsset and item.tabBgImg then
                item.tabBgImg.Image = activeTabAsset
                item.tabBgImg.Visible = true
                item.gradient.Enabled = false
                tween(item.btn, Spring.Instant, { BackgroundTransparency = 1 })
                item.topStrip.Visible = false
                item.bottomStrip.Visible = false
                tween(item.stroke, Spring.Snappy, { Transparency = 1 })
            else
                if item.tabBgImg then item.tabBgImg.Visible = false end
                item.gradient.Enabled = true
                item.gradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Theme.tabActiveA),
                    ColorSequenceKeypoint.new(1, Theme.tabActiveB),
                })
                tween(item.btn, Spring.Instant, { BackgroundColor3 = Theme.white, BackgroundTransparency = 0 })
                item.topStrip.Visible = true
                item.topStrip.BackgroundColor3 = Theme.tabActiveBar
                item.bottomStrip.Visible = true
                item.bottomStrip.BackgroundColor3 = Theme.tabActiveBar
                tween(item.stroke, Spring.Snappy, { Color = Theme.tabActiveStroke, Transparency = 0.05 })
            end
            tween(item.label, Spring.Snappy, { TextColor3 = Theme.white })
            if item.labelOutline then tween(item.labelOutline, Spring.Instant, { Transparency = 0 }) end
            if item.isPokeball and item.icon and RotomAssets.whitePokeball then
                item.icon.Image = RotomAssets.whitePokeball
            elseif item.icon then
                tween(item.icon, Spring.Snappy, { ImageColor3 = Theme.white })
            end
        else
            if item.tabBgImg then item.tabBgImg.Visible = false end
            item.gradient.Enabled = false
            item.topStrip.Visible = false
            item.bottomStrip.Visible = false
            tween(item.btn, Spring.Snappy, { BackgroundColor3 = Theme.cardBg, BackgroundTransparency = 1 })
            tween(item.label, Spring.Snappy, { TextColor3 = Theme.tabInactiveText })
            if item.labelOutline then tween(item.labelOutline, Spring.Instant, { Transparency = 1 }) end
            if item.isPokeball and item.icon and RotomAssets[currentThemeMode].pokeball then
                item.icon.Image = RotomAssets[currentThemeMode].pokeball
            elseif item.icon then
                tween(item.icon, Spring.Snappy, { ImageColor3 = Theme.tabInactiveIcon })
            end
            tween(item.stroke, Spring.Snappy, { Color = Theme.cardStroke, Transparency = 1 })
        end
    end
end

local function normalizeMode(mode)
    if mode == "Light" or mode == "Scarlet" then return "Scarlet" end
    if mode == "Dark" or mode == "Violet" then return "Violet" end
    return nil
end

local updatePokeballToggleVisual = nil

local function applyThemeMode(mode)
    local key = normalizeMode(mode)
    if not key then return end
    currentThemeMode = key
    local palette = Themes[key]
    for k, v in pairs(palette) do
        Theme[k] = v
    end
    if customAccentOverride then
        Theme.accent = customAccentOverride.accent
        Theme.accentGlow = customAccentOverride.glow
    end

    -- Chassis & chrome
    if ChassisImage and RotomAssets[key].chassis then
        ChassisImage.Image = RotomAssets[key].chassis
    end
    if updatePokeballToggleVisual then
        updatePokeballToggleVisual(Main.Visible, false)
    end
    if not hasSvgChassis then
        tween(Main, Spring.Snappy, { BackgroundColor3 = Theme.chassisOuter })
        tween(mainOuterStroke, Spring.Snappy, { Color = Theme.chassisOuterStroke })
        accentBezelGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.chassisAccent),
            ColorSequenceKeypoint.new(0.5, Theme.chassisAccent2),
            ColorSequenceKeypoint.new(1, Theme.chassisAccent),
        })
        tween(TopTrim, Spring.Snappy, { BackgroundColor3 = Theme.chassisTrim })
        tween(BottomTrim, Spring.Snappy, { BackgroundColor3 = Theme.chassisTrim })
        tween(screenStroke, Spring.Snappy, { Color = Theme.isLight and Theme.ink or Theme.chassisAccent2, Transparency = Theme.isLight and 0.72 or 0.55 })
    end
    tween(MainGlow, Spring.Snappy, { BackgroundColor3 = Theme.accentGlow })
    tween(ScreenSurface, Spring.Snappy, { BackgroundColor3 = Theme.screenBg, BackgroundTransparency = Theme.screenTrans })
    tween(ScreenWatermark, Spring.Snappy, {
        ImageColor3 = Theme.isLight and Color3.fromRGB(148, 163, 184) or Color3.fromRGB(129, 140, 248),
    })

    -- Header / Eye / Banner / Dock
    if RotomEyeImage and RotomAssets[key].eye then
        RotomEyeImage.Image = RotomAssets[key].eye
    else
        tween(RotomEyeBtn, Spring.Snappy, { BackgroundColor3 = Theme.eyeOuter })
        tween(eyeSocketStroke, Spring.Snappy, { Color = Theme.eyeRing })
        eyeLensGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.eyeLensA),
            ColorSequenceKeypoint.new(0.45, Theme.eyeLensB),
            ColorSequenceKeypoint.new(1, Theme.eyeLensC),
        })
        tween(eyePupil, Spring.Snappy, { BackgroundColor3 = Theme.eyePupil })
    end
    if not hasSvgChassis then
        tween(RightDock, Spring.Snappy, { BackgroundColor3 = Theme.bannerBg })
        tween(dockStroke, Spring.Snappy, { Color = Theme.bannerLine })
    end
    if ProfilePlateImg and RotomAssets[key].profilePlate then
        ProfilePlateImg.Image = RotomAssets[key].profilePlate
    else
        userPillGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.profileGradA),
            ColorSequenceKeypoint.new(1, Theme.profileGradB),
        })
        tween(userPillStroke, Spring.Snappy, { Color = Theme.profileStroke })
    end
    tween(UserName, Spring.Snappy, { TextColor3 = Theme.profileName })
    tween(UserStatus, Spring.Snappy, { TextColor3 = Theme.profileKey })
    tween(PrivacyKeyLabel, Spring.Snappy, { TextColor3 = Theme.profileKey })
    tween(LockIcon, Spring.Snappy, { ImageColor3 = Theme.profileKey })

    -- Mode pill knob slide & icon contrast
    tween(ModeToggleBtn, Spring.Snappy, { BackgroundColor3 = Theme.modeTrack })
    local knobTarget = Theme.isLight and UDim2.new(1, -25, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
    tween(ModeKnob, Spring.Bounce, { Position = knobTarget, BackgroundColor3 = Theme.modeKnob })
    tween(SunIcon, Spring.Snappy, { ImageColor3 = Theme.isLight and Color3.fromRGB(217, 119, 6) or Color3.fromRGB(250, 204, 21) })
    tween(MoonIcon, Spring.Snappy, { ImageColor3 = Theme.isLight and Color3.fromRGB(226, 232, 240) or Color3.fromRGB(224, 242, 254) })

    -- Reopen pill
    tween(ReopenPill, Spring.Snappy, { BackgroundColor3 = Theme.bannerBg })
    tween(pillStroke, Spring.Snappy, { Color = Theme.chassisAccent })
    tween(pillBrand, Spring.Snappy, { TextColor3 = Theme.brandText })

    -- Sidebar & footer
    tween(Sidebar, Spring.Snappy, { BackgroundColor3 = Theme.sidebarBg, BackgroundTransparency = Theme.sidebarTrans })
    tween(sidebarStroke, Spring.Snappy, { Color = Theme.sidebarStroke })
    if not hasSvgChassis then
        tween(FooterNotch, Spring.Snappy, { BackgroundColor3 = Theme.footerBg })
        tween(footerStroke, Spring.Snappy, { Color = Theme.footerBar })
        tween(footerTopBar, Spring.Snappy, { BackgroundColor3 = Theme.footerBar })
    end
    tween(FooterStats, Spring.Snappy, { TextColor3 = Theme.white })

    -- Registered components
    for _, c in ipairs(ThemeRegistry.cards) do
        if c and c.Parent then
            tween(c, Spring.Snappy, { BackgroundColor3 = Theme.cardBg, BackgroundTransparency = Theme.cardTrans })
        end
    end
    for _, s in ipairs(ThemeRegistry.cardStrokes) do
        if s and s.Parent then
            tween(s, Spring.Snappy, { Color = Theme.cardStroke, Transparency = Theme.cardStrokeTrans })
        end
    end
    for _, t in ipairs(ThemeRegistry.textsPrimary) do
        if t and t.Parent then tween(t, Spring.Snappy, { TextColor3 = Theme.textPrimary }) end
    end
    for _, t in ipairs(ThemeRegistry.textsSecondary) do
        if t and t.Parent then tween(t, Spring.Snappy, { TextColor3 = Theme.textSecondary }) end
    end
    for _, o in ipairs(ThemeRegistry.darkOnlyOutlines) do
        if o and o.Parent then tween(o, Spring.Instant, { Transparency = Theme.isLight and 1 or 0.25 }) end
    end
    for _, pt in ipairs(ThemeRegistry.pageTitles) do
        if pt and pt.Parent then tween(pt, Spring.Snappy, { TextColor3 = Theme.pageTitle }) end
    end
    for _, v in ipairs(ThemeRegistry.valueLabels) do
        if v and v.Parent then tween(v, Spring.Snappy, { TextColor3 = Theme.valueText }) end
    end
    for _, tr in ipairs(ThemeRegistry.tracks) do
        if tr and tr.Parent then tween(tr, Spring.Snappy, { BackgroundColor3 = Theme.trackBg }) end
    end
    for _, ts in ipairs(ThemeRegistry.trackStrokes) do
        if ts and ts.Parent then tween(ts, Spring.Snappy, { Color = Theme.trackStroke }) end
    end
    for _, g in ipairs(ThemeRegistry.sliderGradients) do
        if g and g.Parent then
            g.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Theme.sliderFillA),
                ColorSequenceKeypoint.new(0.55, Theme.sliderFillB),
                ColorSequenceKeypoint.new(1, Theme.sliderFillC),
            })
        end
    end
    for _, sp in ipairs(ThemeRegistry.sectionPills) do
        if sp and sp.Parent then tween(sp, Spring.Snappy, { BackgroundColor3 = Theme.sectionPillBg }) end
    end
    for _, sps in ipairs(ThemeRegistry.sectionPillStrokes) do
        if sps and sps.Parent then tween(sps, Spring.Snappy, { Color = Theme.sectionPillAccent }) end
    end
    for _, sa in ipairs(ThemeRegistry.sectionAccents) do
        if sa and sa.Parent then tween(sa, Spring.Snappy, { BackgroundColor3 = Theme.isLight and Theme.chassisAccent or Theme.sectionPillAccent }) end
    end
    for _, ab in ipairs(ThemeRegistry.actionButtons) do
        if ab and ab.Parent then tween(ab, Spring.Snappy, { BackgroundColor3 = Theme.tabActiveA }) end
    end
    for _, sb in ipairs(ThemeRegistry.scrollBars) do
        if sb and sb.Parent then tween(sb, Spring.Snappy, { ScrollBarImageColor3 = Theme.accent }) end
    end
    for _, sl in ipairs(ThemeRegistry.sectionLines) do
        if sl and sl.Parent then tween(sl, Spring.Snappy, { BackgroundColor3 = Theme.sectionLine }) end
    end
    for _, pb in ipairs(ThemeRegistry.pokeballs) do
        if pb.grad and pb.grad.Parent then
            pb.grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Theme.ballTop),
                ColorSequenceKeypoint.new(0.49, Theme.ballTop),
                ColorSequenceKeypoint.new(0.51, Theme.white),
                ColorSequenceKeypoint.new(1, Theme.white),
            })
        end
        if pb.dot and pb.dot.Parent then tween(pb.dot, Spring.Snappy, { BackgroundColor3 = Theme.ballDot }) end
    end
    for _, pbImg in ipairs(ThemeRegistry.pokeballImages) do
        if pbImg and pbImg.Parent and RotomAssets[key].pokeball then
            pbImg.Image = RotomAssets[key].pokeball
        end
    end
    for _, em in ipairs(ThemeRegistry.emblems) do
        if em.body and em.body.Parent then tween(em.body, Spring.Snappy, { BackgroundColor3 = Theme.emblemBody }) end
        if em.leftEye and em.leftEye.Parent then tween(em.leftEye, Spring.Snappy, { BackgroundColor3 = Theme.emblemEye }) end
        if em.rightEye and em.rightEye.Parent then tween(em.rightEye, Spring.Snappy, { BackgroundColor3 = Theme.emblemEye }) end
    end
    for _, emImg in ipairs(ThemeRegistry.emblemImages) do
        if emImg and emImg.Parent and RotomAssets[key].emblem then
            emImg.Image = RotomAssets[key].emblem
        end
    end
    for _, fn in ipairs(ThemeRegistry.toggleRefreshers) do
        pcall(fn)
    end
    for _, fn in ipairs(ThemeRegistry.segmentedRefreshers) do
        pcall(fn)
    end

    if syncBrightnessPicker then
        syncBrightnessPicker(Theme.isLight and 1 or 2)
    end
    if activePageName then
        selectTab(activePageName, true)
    end
end

ModeToggleBtn.MouseButton1Click:Connect(function()
    local nextMode = (currentThemeMode == "Scarlet") and "Violet" or "Scarlet"
    customAccentOverride = nil
    applyThemeMode(nextMode)
    notify("Rotom Theme", "Switched to " .. nextMode .. " Mode", 1.8, "info")
end)

------------------------------------------------------------------------
-- 12. PAGE & COMPONENT BUILDERS
------------------------------------------------------------------------
local function createPage(title, canvasHeight)
    local page = make("Frame", {
        Name = title .. "_Page",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 5,
    }, Content)

    local pageHeader = make("Frame", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundTransparency = 1,
        ZIndex = 6,
    }, page)

    createRotomEmblem(pageHeader, 22, UDim2.fromOffset(0, 5), 7)

    local headerTitle = make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(30, 0),
        Size = UDim2.new(1, -30, 0, 30),
        Font = Enum.Font.FredokaOne,
        Text = string.upper(title),
        TextColor3 = Theme.pageTitle,
        TextSize = 28,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 7,
    }, pageHeader)
    table.insert(ThemeRegistry.darkOnlyOutlines, addTextOutline(headerTitle, 1.2, Theme.isLight and 1 or 0.25))
    table.insert(ThemeRegistry.pageTitles, headerTitle)

    local scroll = make("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 36),
        Size = UDim2.new(1, 0, 1, -38),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.accent,
        CanvasSize = UDim2.fromOffset(0, canvasHeight or 420),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ZIndex = 6,
    }, page)
    table.insert(ThemeRegistry.scrollBars, scroll)

    make("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, scroll)

    make("UIPadding", {
        PaddingLeft = UDim.new(0, 3),
        PaddingRight = UDim.new(0, 8),
        PaddingTop = UDim.new(0, 2),
        PaddingBottom = UDim.new(0, 14),
    }, scroll)

    Pages[title] = page
    return page, scroll
end

local function addSidebarItem(title, iconAsset)
    local btn = make("TextButton", {
        Name = title .. "_NavBtn",
        Size = UDim2.new(1, 0, 0, 44),
        BackgroundColor3 = Theme.cardBg,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        ClipsDescendants = true,
        ZIndex = 7,
    }, SidebarScroll)
    addCorner(btn, 0, 11)
    local stroke = addStroke(btn, Theme.cardStroke, 1, 1.5)

    local gradient = make("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.tabActiveA),
            ColorSequenceKeypoint.new(1, Theme.tabActiveB),
        }),
        Rotation = 0,
        Enabled = false,
    }, btn)

    local topStrip = make("Frame", {
        Size = UDim2.fromOffset(34, 3),
        Position = UDim2.new(1, -44, 0, 2),
        BackgroundColor3 = Theme.tabActiveBar,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 9,
    }, btn)
    addCorner(topStrip, 0, 2)

    local bottomStrip = make("Frame", {
        Size = UDim2.fromOffset(22, 3),
        Position = UDim2.new(1, -32, 1, -5),
        BackgroundColor3 = Theme.tabActiveBar,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 9,
    }, btn)
    addCorner(bottomStrip, 0, 2)

    local tabBgImg = make("ImageLabel", {
        Name = "ActiveTabSVG",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = "",
        ScaleType = Enum.ScaleType.Stretch,
        Visible = false,
        ZIndex = 7,
    }, btn)

    local icon
    local isPokeball = (iconAsset == "POKEBALL")
    if isPokeball then
        icon = createPokeball(btn, 18, {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 17, 0.5, 0),
            ZIndex = 10,
        })
    else
        icon = make("ImageLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 16, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.fromOffset(20, 20),
            Image = iconAsset or Icons.Main,
            ImageColor3 = Theme.tabInactiveIcon,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = 9,
        }, btn)
    end

    local label = make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 46, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(1, -54, 1, 0),
        Font = Enum.Font.FredokaOne,
        Text = title,
        TextColor3 = Theme.tabInactiveText,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 9,
    }, btn)
    local labelOutline = addTextOutline(label, 1.6, 1)

    btn.MouseEnter:Connect(function()
        if activePageName ~= title then
            tween(btn, Spring.Instant, { BackgroundColor3 = Theme.cardHover, BackgroundTransparency = 0.25 })
        end
    end)
    btn.MouseLeave:Connect(function()
        if activePageName ~= title then
            tween(btn, Spring.Instant, { BackgroundTransparency = 1 })
        end
    end)
    btn.MouseButton1Click:Connect(function()
        selectTab(title)
    end)

    NavButtons[title] = { btn = btn, label = label, labelOutline = labelOutline, stroke = stroke, gradient = gradient, tabBgImg = tabBgImg, topStrip = topStrip, bottomStrip = bottomStrip, icon = icon, isPokeball = isPokeball }
end

local function createSectionTitle(parent, text)
    local holder = make("Frame", {
        Size = UDim2.new(1, 0, 0, 22),
        BackgroundTransparency = 1,
        ZIndex = 6,
    }, parent)

    -- Clean typographic heading row (no dark box, no stroke, no dot)
    local row = make("Frame", {
        Size = UDim2.new(1, -6, 1, -2),
        Position = UDim2.fromOffset(2, 0),
        BackgroundTransparency = 1,
        ZIndex = 7,
    }, holder)
    make("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, row)

    local bar = make("Frame", {
        Name = "SectionAccentBar",
        Size = UDim2.fromOffset(3, 12),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        ZIndex = 7,
    }, row)
    addCorner(bar, 0, 2)
    table.insert(ThemeRegistry.sectionAccents, bar)

    local heading = setNunitoWeight(make("TextLabel", {
        Name = "SectionHeading",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(0, 18),
        AutomaticSize = Enum.AutomaticSize.X,
        Text = string.upper(text),
        TextColor3 = Theme.textSecondary,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = 2,
        ZIndex = 7,
    }, row), Enum.FontWeight.ExtraBold)
    table.insert(ThemeRegistry.textsSecondary, heading)

    -- Whisper-thin bottom hairline fading cleanly before scrollbar
    local line = make("Frame", {
        Size = UDim2.new(1, -8, 0, 1),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 2, 1, 0),
        BackgroundColor3 = Theme.sectionLine,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 6,
    }, holder)
    make("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.72),
            NumberSequenceKeypoint.new(0.65, 0.86),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, line)
    table.insert(ThemeRegistry.sectionLines, line)

    return holder
end

local function createGlassCard(parent, height, hoverable)
    local card = make("Frame", {
        Size = UDim2.new(1, 0, 0, height or 52),
        BackgroundColor3 = Theme.cardBg,
        BackgroundTransparency = Theme.cardTrans,
        BorderSizePixel = 0,
        ZIndex = 6,
    }, parent)
    addCorner(card, 0, 12)
    local stroke = addStroke(card, Theme.cardStroke, Theme.cardStrokeTrans, 1.2)
    table.insert(ThemeRegistry.cards, card)
    table.insert(ThemeRegistry.cardStrokes, stroke)

    if hoverable then
        card.MouseEnter:Connect(function()
            tween(card, Spring.Instant, { BackgroundColor3 = Theme.cardHover, BackgroundTransparency = 0.08 })
        end)
        card.MouseLeave:Connect(function()
            tween(card, Spring.Instant, { BackgroundColor3 = Theme.cardBg, BackgroundTransparency = Theme.cardTrans })
        end)
    end
    return card
end

local function addSlider(parent, title, min, max, defaultVal, suffix, callback)
    local card = createGlassCard(parent, 66)

    local tLbl = setNunitoWeight(make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(16, 8),
        Size = UDim2.new(0.6, 0, 0, 22),
        Text = title,
        TextColor3 = Theme.textPrimary,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 7,
    }, card), Enum.FontWeight.SemiBold)
    table.insert(ThemeRegistry.textsPrimary, tLbl)

    local valLbl = setNunitoWeight(make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -130, 0, 8),
        Size = UDim2.fromOffset(114, 22),
        Text = tostring(defaultVal) .. (suffix or ""),
        TextColor3 = Theme.valueText,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 7,
    }, card), Enum.FontWeight.ExtraBold)
    table.insert(ThemeRegistry.darkOnlyOutlines, addTextOutline(valLbl, 1.2, Theme.isLight and 1 or 0.25))
    table.insert(ThemeRegistry.valueLabels, valLbl)

    local trackFrame = make("Frame", {
        Size = UDim2.new(1, -32, 0, 14),
        Position = UDim2.fromOffset(16, 39),
        BackgroundColor3 = Theme.trackBg,
        BorderSizePixel = 0,
        ZIndex = 7,
    }, card)
    addCorner(trackFrame, 0.5, 0)
    local trStroke = addStroke(trackFrame, Theme.trackStroke, 0.35, 1)
    table.insert(ThemeRegistry.tracks, trackFrame)
    table.insert(ThemeRegistry.trackStrokes, trStroke)

    local initialFrac = math.clamp((defaultVal - min) / (max - min), 0, 1)
    local clampedInit = math.clamp(initialFrac, 0.025, 0.975)
    local fill = make("Frame", {
        Size = UDim2.new(initialFrac, 0, 1, 0),
        BackgroundColor3 = Theme.white,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 8,
    }, trackFrame)
    addCorner(fill, 0.5, 0)
    local fillGrad = make("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.sliderFillA),
            ColorSequenceKeypoint.new(0.55, Theme.sliderFillB),
            ColorSequenceKeypoint.new(1, Theme.sliderFillC),
        }),
        Rotation = 0,
    }, fill)
    table.insert(ThemeRegistry.sliderGradients, fillGrad)

    -- Subtle inner top highlight on slider fill
    make("Frame", {
        Size = UDim2.new(1, -6, 0, 1),
        Position = UDim2.fromOffset(3, 2),
        BackgroundColor3 = Theme.white,
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        ZIndex = 9,
    }, fill)

    -- 8 subtle vertical segment ticks
    for i = 1, 8 do
        make("Frame", {
            Size = UDim2.new(0, 1, 0.65, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(i / 9, 0, 0.5, 0),
            BackgroundColor3 = Theme.tickColor,
            BackgroundTransparency = 0.55,
            BorderSizePixel = 0,
            ZIndex = 9,
        }, trackFrame)
    end

    -- Pokeball / Master Ball thumb (clamped inside track bounds)
    local knob = createPokeball(trackFrame, 26, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(clampedInit, 0, 0.5, 0),
        ZIndex = 11,
    })

    local val = defaultVal
    local dragging = false

    local function updateFromPos(xPos)
        local absPos = trackFrame.AbsolutePosition.X
        local absSize = math.max(1, trackFrame.AbsoluteSize.X)
        local frac = math.clamp((xPos - absPos) / absSize, 0, 1)
        val = math.floor((min + (max - min) * frac) * 10 + 0.5) / 10
        valLbl.Text = tostring(val) .. (suffix or "")
        fill.Size = UDim2.new(frac, 0, 1, 0)
        knob.Position = UDim2.new(math.clamp(frac, 0.025, 0.975), 0, 0.5, 0)
        if callback then pcall(callback, val) end
    end

    local clickDetector = make("TextButton", {
        Size = UDim2.new(1, 16, 0, 28),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 16,
    }, trackFrame)

    clickDetector.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateFromPos(input.Position.X)
        end
    end)

    track(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromPos(input.Position.X)
        end
    end))

    track(UserInputService.InputEnded:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
        end
    end))

    return {
        set = function(newVal)
            val = math.clamp(newVal, min, max)
            local frac = (val - min) / (max - min)
            fill.Size = UDim2.new(frac, 0, 1, 0)
            knob.Position = UDim2.new(frac, 0, 0.5, 0)
            valLbl.Text = tostring(val) .. (suffix or "")
        end,
        get = function() return val end,
    }
end

local function addToggle(parent, title, _desc, defaultVal, callback)
    local card = createGlassCard(parent, 52, true)

    local tLbl = setNunitoWeight(make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(1, -92, 1, 0),
        Text = title,
        TextColor3 = Theme.textPrimary,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 7,
    }, card), Enum.FontWeight.SemiBold)
    table.insert(ThemeRegistry.textsPrimary, tLbl)

    local state = defaultVal and true or false

    local switch = make("TextButton", {
        Size = UDim2.fromOffset(54, 28),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        BackgroundColor3 = state and Theme.toggleOnBg or Theme.toggleOffBg,
        AutoButtonColor = false,
        Text = "",
        ZIndex = 8,
    }, card)
    addCorner(switch, 0.5, 0)
    local swStroke = addStroke(switch, state and Theme.toggleOnStroke or Theme.toggleOffStroke, 0.15, 1.5)
    local swGrad = make("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 211, 238)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(56, 189, 248)),
        }),
        Rotation = 0,
        Enabled = state,
    }, switch)

    -- OFF plain white circle thumb
    local offThumb = make("Frame", {
        Size = UDim2.fromOffset(22, 22),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 3, 0.5, 0),
        BackgroundColor3 = Theme.white,
        BorderSizePixel = 0,
        Visible = not state,
        ZIndex = 9,
    }, switch)
    addCorner(offThumb, 0.5, 0)
    addStroke(offThumb, Color3.fromRGB(148, 163, 184), 0.3, 1)

    -- ON Pokeball thumb
    local onBall = createPokeball(switch, 24, {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -2, 0.5, 0),
        Visible = state,
        ZIndex = 10,
    })

    local function paint()
        if state then
            swGrad.Enabled = true
            tween(switch, Spring.Snappy, { BackgroundColor3 = Theme.white })
            tween(swStroke, Spring.Snappy, { Color = Theme.toggleOnStroke, Transparency = 0.05 })
            offThumb.Visible = false
            onBall.Visible = true
        else
            swGrad.Enabled = false
            tween(switch, Spring.Snappy, { BackgroundColor3 = Theme.toggleOffBg })
            tween(swStroke, Spring.Snappy, { Color = Theme.toggleOffStroke, Transparency = 0.2 })
            onBall.Visible = false
            offThumb.Visible = true
        end
    end

    table.insert(ThemeRegistry.toggleRefreshers, paint)

    local function setToggle(val)
        state = val and true or false
        paint()
        if callback then pcall(callback, state) end
    end

    switch.MouseButton1Click:Connect(function()
        setToggle(not state)
    end)

    return { set = setToggle, get = function() return state end }
end

local function addSegmentedPicker(parent, title, options, defaultIndex, callback)
    local card = createGlassCard(parent, 76)

    local tLbl = setNunitoWeight(make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(16, 8),
        Size = UDim2.new(1, -32, 0, 20),
        Text = title,
        TextColor3 = Theme.textPrimary,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 7,
    }, card), Enum.FontWeight.SemiBold)
    table.insert(ThemeRegistry.textsPrimary, tLbl)

    local container = make("Frame", {
        Size = UDim2.new(1, -32, 0, 34),
        Position = UDim2.fromOffset(16, 34),
        BackgroundColor3 = Theme.trackBg,
        BorderSizePixel = 0,
        ZIndex = 7,
    }, card)
    addCorner(container, 0, 9)
    local cStroke = addStroke(container, Theme.trackStroke, 0.35, 1)
    table.insert(ThemeRegistry.tracks, container)
    table.insert(ThemeRegistry.trackStrokes, cStroke)

    local count = #options
    local optWidth = 1 / count
    local selectedIdx = defaultIndex or 1
    local buttons = {}

    local function paint()
        for j, b in ipairs(buttons) do
            if j == selectedIdx then
                tween(b, Spring.Snappy, { BackgroundColor3 = Theme.tabActiveA, BackgroundTransparency = 0, TextColor3 = Theme.white })
            else
                tween(b, Spring.Snappy, { BackgroundColor3 = Theme.cardBg, BackgroundTransparency = 1, TextColor3 = Theme.isLight and Color3.fromRGB(51, 65, 85) or Theme.textSecondary })
            end
        end
    end

    local function setIndex(idx, triggerCallback)
        selectedIdx = idx
        paint()
        if triggerCallback and callback then
            pcall(callback, options[selectedIdx], selectedIdx)
        end
    end

    for i, opt in ipairs(options) do
        local btn = setNunitoWeight(make("TextButton", {
            Size = UDim2.new(optWidth, -4, 1, -6),
            Position = UDim2.new((i - 1) * optWidth, 2, 0, 3),
            BackgroundColor3 = (i == selectedIdx) and Theme.tabActiveA or Theme.cardBg,
            BackgroundTransparency = (i == selectedIdx) and 0 or 1,
            AutoButtonColor = false,
            Text = opt,
            TextColor3 = (i == selectedIdx) and Theme.white or (Theme.isLight and Color3.fromRGB(51, 65, 85) or Theme.textSecondary),
            TextSize = 14,
            ZIndex = 8,
        }, container), Enum.FontWeight.Bold)
        addCorner(btn, 0, 7)
        btn.MouseButton1Click:Connect(function()
            setIndex(i, true)
        end)
        table.insert(buttons, btn)
    end

    table.insert(ThemeRegistry.segmentedRefreshers, paint)
    return { setIndex = function(idx) setIndex(idx, false) end, getIndex = function() return selectedIdx end }
end

local function addKeybindButton(parent, title, defaultKey, callback)
    local card = createGlassCard(parent, 52)

    local tLbl = setNunitoWeight(make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(0.6, 0, 1, 0),
        Text = title,
        TextColor3 = Theme.textPrimary,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 7,
    }, card), Enum.FontWeight.SemiBold)
    table.insert(ThemeRegistry.textsPrimary, tLbl)

    local keyBtn = setNunitoWeight(make("TextButton", {
        Size = UDim2.fromOffset(104, 30),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        BackgroundColor3 = Theme.trackBg,
        AutoButtonColor = false,
        Text = "[" .. defaultKey.Name .. "]",
        TextColor3 = Theme.textPrimary,
        TextSize = 14,
        ZIndex = 8,
    }, card), Enum.FontWeight.Bold)
    addCorner(keyBtn, 0, 8)
    local kStroke = addStroke(keyBtn, Theme.accent, 0.25, 1.4)
    table.insert(ThemeRegistry.tracks, keyBtn)
    table.insert(ThemeRegistry.textsPrimary, keyBtn)
    table.insert(ThemeRegistry.cardStrokes, kStroke)

    local currentKey = defaultKey
    local listening = false

    keyBtn.MouseButton1Click:Connect(function()
        if listening then return end
        listening = true
        keyBtn.Text = "..."
        local conn
        conn = track(UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                currentKey = input.KeyCode
                keyBtn.Text = "[" .. currentKey.Name .. "]"
                listening = false
                conn:Disconnect()
                if callback then pcall(callback, currentKey) end
            end
        end))
    end)
end

local function addActionRow(parent, title, _desc, btnText, callback)
    local card = createGlassCard(parent, 52)

    local tLbl = setNunitoWeight(make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(1, -140, 1, 0),
        Text = title,
        TextColor3 = Theme.textPrimary,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 7,
    }, card), Enum.FontWeight.SemiBold)
    table.insert(ThemeRegistry.textsPrimary, tLbl)

    local actBtn = make("TextButton", {
        Size = UDim2.fromOffset(112, 30),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        BackgroundColor3 = Theme.tabActiveA,
        AutoButtonColor = false,
        Font = Enum.Font.FredokaOne,
        Text = btnText or "EXECUTE",
        TextColor3 = Theme.white,
        TextSize = 15,
        ZIndex = 8,
    }, card)
    addTextOutline(actBtn, 1.6, 0)
    addCorner(actBtn, 0, 8)
    addStroke(actBtn, Theme.tabActiveStroke, 0.25, 1.2)

    actBtn.MouseButton1Click:Connect(function()
        tween(actBtn, Spring.Instant, { Size = UDim2.fromOffset(106, 28) })
        task.wait(0.08)
        tween(actBtn, Spring.Bounce, { Size = UDim2.fromOffset(112, 30) })
        if callback then pcall(callback) end
    end)
    table.insert(ThemeRegistry.actionButtons, actBtn)
end

------------------------------------------------------------------------
-- 13. PAGES & MODULES (ALL ORIGINAL FEATURES PRESERVED)
------------------------------------------------------------------------
local MenuToggleKey = Enum.KeyCode.RightShift

-- MAIN — AUTO FARM (ELEONS REAL API INTEGRATION)
local _, mainScroll = createPage("Main", 460)
createSectionTitle(mainScroll, "AUTO FARM")

local AutoFarm = {
    enabled = false,
    smartSkill = true,
    stopOnShiny = true,
    radius = 120,
    lockedCenter = nil,
    state = "IDLE",
    target = "--",
    lastSkill = "--",
    wins = 0,
    destroyed = false,
    lastBattleId = nil,
    lastSubmittedWindow = nil,
    lastRetryWindow = nil,
    countedEndedBattleId = nil,
    wasInBattle = false,
    lastMoveTarget = nil,
    waypoints = nil,
    wpIndex = 1,
    badTargets = {},
    stuckAnchorPos = nil,
    stuckSince = 0,
    lastVictoryClick = 0,
}
local PathfindingService = game:GetService("PathfindingService")

local function safeRequire(inst)
    if not inst then return nil end
    local ok, mod = pcall(require, inst)
    return ok and mod or nil
end

local GameModules = {}
local function resolveGameModules()
    if GameModules.resolved then return GameModules end
    local rs = game:GetService("ReplicatedStorage")
    local shared = rs:FindFirstChild("Shared")
    local client = rs:FindFirstChild("Client")
    GameModules.GameData = safeRequire(shared and shared:FindFirstChild("GameData"))
    GameModules.BattleSkills = safeRequire(shared and shared:FindFirstChild("Modules") and shared.Modules:FindFirstChild("Battle") and shared.Modules.Battle:FindFirstChild("BattleSkills"))
    GameModules.LegalChoiceOptions = safeRequire(shared and shared:FindFirstChild("Modules") and shared.Modules:FindFirstChild("Battle") and shared.Modules.Battle:FindFirstChild("Contracts") and shared.Modules.Battle.Contracts:FindFirstChild("LegalChoiceOptions"))
    GameModules.EleonContainerUtil = safeRequire(shared and shared:FindFirstChild("Modules") and shared.Modules:FindFirstChild("Eleons") and shared.Modules.Eleons:FindFirstChild("EleonContainerUtil"))
    GameModules.ClientBattleSession = safeRequire(client and client:FindFirstChild("Systems") and client.Systems:FindFirstChild("Battle") and client.Systems.Battle:FindFirstChild("Session") and client.Systems.Battle.Session:FindFirstChild("ClientBattleSession"))
    GameModules.BattleOverworldHooks = safeRequire(client and client:FindFirstChild("Systems") and client.Systems:FindFirstChild("Battle") and client.Systems.Battle:FindFirstChild("Session") and client.Systems.Battle.Session:FindFirstChild("BattleOverworldHooks"))
    GameModules.ViewQuery = safeRequire(client and client:FindFirstChild("Systems") and client.Systems:FindFirstChild("Battle") and client.Systems.Battle:FindFirstChild("Session") and client.Systems.Battle.Session:FindFirstChild("ViewQuery"))
    GameModules.GameplayControls = safeRequire(client and client:FindFirstChild("UI") and client.UI:FindFirstChild("GameplayControls"))
    GameModules.Presenter = safeRequire(client and client:FindFirstChild("Systems") and client.Systems:FindFirstChild("Battle") and client.Systems.Battle:FindFirstChild("Presenter"))
    local cdMod = safeRequire(client and client:FindFirstChild("Modules") and client.Modules:FindFirstChild("ClientData"))
    if cdMod and cdMod.WaitFor then
        local okCD, data = pcall(cdMod.WaitFor)
        if okCD then GameModules.ClientData = data end
    end
    if GameModules.GameData and GameModules.GameData.getEleonTypesData then
        local okT, chart = pcall(GameModules.GameData.getEleonTypesData)
        if okT and type(chart) == "table" then
            GameModules.typeChart = chart
        end
    end
    GameModules.resolved = (GameModules.ClientBattleSession ~= nil and GameModules.GameData ~= nil)
    return GameModules
end

-- Pure type-chart & skill scoring functions
local function getTypesOfInfo(info)
    local out = {}
    if not info then return out end
    if type(info.typeName1) == "string" and info.typeName1 ~= "" then table.insert(out, info.typeName1) end
    if type(info.typeName2) == "string" and info.typeName2 ~= "" and info.typeName2 ~= info.typeName1 then
        table.insert(out, info.typeName2)
    end
    if #out == 0 and type(info.types) == "table" then
        for _, t in ipairs(info.types) do
            if type(t) == "string" and t ~= "" then table.insert(out, t) end
        end
    end
    return out
end

local function hasType(types, targetType)
    if not targetType or not types then return false end
    for _, t in ipairs(types) do
        if t == targetType then return true end
    end
    return false
end

local function getEffectiveness(skillType, foeTypes, typeChart)
    if not skillType or not foeTypes or #foeTypes == 0 or type(typeChart) ~= "table" then
        return 1
    end
    local row = typeChart[skillType]
    if type(row) ~= "table" then return 1 end
    local mult = 1
    for _, defType in ipairs(foeTypes) do
        local m = row[defType]
        if type(m) == "number" then
            mult = mult * m
        end
    end
    return mult
end

local function scoreSkillInfo(sk, attackerTypes, attackerInfo, foeTypes, foeInfo, typeChart)
    if not sk then return -1000, 1 end
    local power = tonumber(sk.Power) or 0
    if sk.Category == "Status" or power <= 0 then
        return -100, 1
    end
    local eff = getEffectiveness(sk.Type, foeTypes, typeChart)
    if eff <= 0 then
        return -1, 0
    end
    local stab = hasType(attackerTypes, sk.Type) and 1.5 or 1.0
    local minH = tonumber(sk.MinHits) or 1
    local maxH = tonumber(sk.MaxHits) or minH
    local avgHits = (minH + maxH) * 0.5
    local rawAcc = tonumber(sk.Accuracy)
    local acc = (rawAcc and rawAcc > 0 and rawAcc <= 100) and (rawAcc / 100) or 1.0
    local statRatio = 1.0
    if attackerInfo and foeInfo then
        if sk.Category == "Physical" then
            local a = tonumber(attackerInfo.baseATK) or 50
            local d = math.max(10, tonumber(foeInfo.baseDEF) or 50)
            statRatio = a / d
        elseif sk.Category == "Special" then
            local a = tonumber(attackerInfo.baseMATK) or 50
            local d = math.max(10, tonumber(foeInfo.baseMDEF) or 50)
            statRatio = a / d
        end
    end
    local prio = tonumber(sk.Priority) or 0
    local effectivePower = power * avgHits * eff * stab * acc * statRatio
    local superBonus = (eff >= 2) and 1000 or 0
    return effectivePower + superBonus + (prio * 5), eff
end

local function getEleonInfo(speciesName)
    local m = resolveGameModules()
    if not speciesName or not m.GameData or not m.GameData.findEleon then return nil end
    local ok, info = pcall(m.GameData.findEleon, speciesName)
    return ok and info or nil
end

local function speciesOfBattleEleon(eleonData)
    if not eleonData then return nil end
    if eleonData.Own and eleonData.Own.Name then return eleonData.Own.Name end
    if eleonData.Seen and eleonData.Seen.Species then return eleonData.Seen.Species end
    if eleonData.Species then return eleonData.Species end
    return nil
end

local function hasUsableParty()
    local m = resolveGameModules()
    local cd = m.ClientData
    local ecu = m.EleonContainerUtil
    if not (cd and cd.EleonInventory and ecu) then return true end
    local slots = ecu.PARTY_SLOTS or 6
    for i = 1, slots do
        local ok, data = pcall(function() return cd.EleonInventory:GetPartySlotEleonData(i) end)
        if ok and data and not data.Fainted then
            return true
        end
    end
    return false
end

-- Status Card on Main Tab
local statusCard = createGlassCard(mainScroll, 78, false)
statusCard.Name = "AutoFarmStatusCard"

local afStateLbl = setNunitoWeight(make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(14, 8),
    Size = UDim2.new(0.55, -14, 0, 18),
    Text = "STATE: IDLE",
    TextColor3 = Theme.valueText,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 7,
}, statusCard), Enum.FontWeight.ExtraBold)
table.insert(ThemeRegistry.valueLabels, afStateLbl)

local afWinsLbl = setNunitoWeight(make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0.55, 0, 0, 8),
    Size = UDim2.new(0.45, -14, 0, 18),
    Text = "Wins: 0",
    TextColor3 = Theme.textPrimary,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 7,
}, statusCard), Enum.FontWeight.ExtraBold)
table.insert(ThemeRegistry.textsPrimary, afWinsLbl)

local afTargetLbl = setNunitoWeight(make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(14, 30),
    Size = UDim2.new(1, -28, 0, 18),
    Text = "Target: --",
    TextColor3 = Theme.textPrimary,
    TextSize = 13,
    TextTruncate = Enum.TextTruncate.AtEnd,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 7,
}, statusCard), Enum.FontWeight.Bold)
table.insert(ThemeRegistry.textsPrimary, afTargetLbl)

local afSkillLbl = setNunitoWeight(make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(14, 50),
    Size = UDim2.new(1, -28, 0, 18),
    Text = "Last Skill: --",
    TextColor3 = Theme.textSecondary,
    TextSize = 13,
    TextTruncate = Enum.TextTruncate.AtEnd,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 7,
}, statusCard), Enum.FontWeight.Bold)
table.insert(ThemeRegistry.textsSecondary, afSkillLbl)

local function refreshAutoFarmUI()
    if afStateLbl and afStateLbl.Parent then afStateLbl.Text = "STATE: " .. tostring(AutoFarm.state) end
    if afWinsLbl and afWinsLbl.Parent then afWinsLbl.Text = "Wins: " .. tostring(AutoFarm.wins) end
    if afTargetLbl and afTargetLbl.Parent then afTargetLbl.Text = "Target: " .. tostring(AutoFarm.target) end
    if afSkillLbl and afSkillLbl.Parent then afSkillLbl.Text = "Last Skill: " .. tostring(AutoFarm.lastSkill) end
end

local function setAutoFarmState(newState, targetText, skillText)
    AutoFarm.state = newState
    if targetText ~= nil then AutoFarm.target = targetText end
    if skillText ~= nil then AutoFarm.lastSkill = skillText end
    refreshAutoFarmUI()
end

local function setAutoFarmMoveTarget(hrp, pos)
    if not (hrp and pos) then
        AutoFarm.moveDir = nil
        return
    end
    local flat = Vector3.new(pos.X - hrp.Position.X, 0, pos.Z - hrp.Position.Z)
    if flat.Magnitude > 0.25 then
        AutoFarm.moveDir = flat.Unit
    end
end

local function stopCharacterMovement()
    AutoFarm.moveDir = nil
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hum and hrp then
        pcall(function() hum:Move(Vector3.zero, false) end)
        pcall(function() hum:MoveTo(hrp.Position) end)
    end
    AutoFarm.lastMoveTarget = nil
    AutoFarm.waypoints = nil
    AutoFarm.wpIndex = 1
    AutoFarm.stuckAnchorPos = nil
    AutoFarm.shakePassDir = nil
end

-- Override AFTER PlayerModule.ControlModule (RenderPriority.Input = 100)
-- because LocalWildEncounterHandler requires Humanoid.MoveDirection.Magnitude > 0 every 0.1s
-- and Humanoid:MoveTo() leaves MoveDirection at Vector3.zero.
pcall(function() RunService:UnbindFromRenderStep("IRIS_AutoFarmMove") end)
RunService:BindToRenderStep("IRIS_AutoFarmMove", Enum.RenderPriority.Input.Value + 5, function()
    if not (AutoFarm.enabled and AutoFarm.moveDir) or AutoFarm.destroyed then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not (hum and hrp and hum.Health > 0) or hrp.Anchored or hum.WalkSpeed <= 0 then
        return
    end
    hum:Move(AutoFarm.moveDir, false)
end)

local function pauseAutoFarm(reason)
    AutoFarm.enabled = false
    stopCharacterMovement()
    setAutoFarmState("PAUSED", reason)
    notify("Auto Farm", reason, 3.5, "warning")
end

addToggle(mainScroll, "Auto Farm", nil, false, function(val)
    AutoFarm.enabled = val
    if val then
        resolveGameModules()
        AutoFarm.lastSubmittedWindow = nil
        AutoFarm.lastRetryWindow = nil
        AutoFarm.stuckSince = os.clock()
        setAutoFarmState("HUNTING", "Scanning grass...", "--")
        notify("Auto Farm", "Auto Farm started", 2.0, "success")
    else
        stopCharacterMovement()
        setAutoFarmState("IDLE", "--")
        notify("Auto Farm", "Auto Farm stopped", 1.8, "info")
    end
end)

addToggle(mainScroll, "Smart Skill (Khắc hệ + Dame to)", nil, true, function(val)
    AutoFarm.smartSkill = val
end)

addToggle(mainScroll, "Dừng khi gặp Shiny", nil, true, function(val)
    AutoFarm.stopOnShiny = val
end)

addSlider(mainScroll, "Bán kính tìm cỏ", 40, 250, 120, " studs", function(val)
    AutoFarm.radius = val
end)

addActionRow(mainScroll, "Khóa vùng cỏ hiện tại", nil, "LOCK / CLEAR", function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if AutoFarm.lockedCenter then
        AutoFarm.lockedCenter = nil
        notify("Auto Farm", "Đã mở khóa vùng cỏ", 1.8, "info")
    elseif hrp then
        AutoFarm.lockedCenter = hrp.Position
        notify("Auto Farm", string.format("Đã khóa tại %.0f, %.0f", hrp.Position.X, hrp.Position.Z), 2.2, "success")
    end
end)

-- Find nearest active ShakingGrass spot OR random tuft in nearest WildEncounter patch
local CollectionService = game:GetService("CollectionService")
local function getAdorneeWorldPos(adornee)
    if not adornee then return nil end
    if adornee:IsA("BasePart") then
        return adornee.Position
    elseif adornee:IsA("Attachment") then
        return adornee.WorldPosition
    elseif adornee:IsA("Model") then
        local ok, cf = pcall(function() return adornee:GetBoundingBox() end)
        if ok and cf then return cf.Position end
    end
    return nil
end

local function findNextGrassDestination(myPos)
    local origin = AutoFarm.lockedCenter or myPos
    local maxDist = AutoFarm.radius

    -- 1. Priority: active ShakingGrass billboard adornee (BasePart static OR Attachment RoamingGrass)
    local bestShakePos, bestShakeDist = nil, maxDist
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("BillboardGui") and d.Name == "ShakingGrass" and d.Adornee then
            local pos = getAdorneeWorldPos(d.Adornee)
            if pos then
                local distFromOrigin = (pos - origin).Magnitude
                local distFromMe = (pos - myPos).Magnitude
                if distFromOrigin <= maxDist and distFromMe < bestShakeDist then
                    bestShakeDist = distFromMe
                    bestShakePos = pos
                end
            end
        end
    end
    if bestShakePos then
        return bestShakePos, "ShakingGrass"
    end

    -- 2. Fallback: random clear grass tuft inside nearest WildEncounter patch (prefers 8..36 studs away)
    local bestPatch, bestPatchDist = nil, maxDist + 160
    for _, model in ipairs(CollectionService:GetTagged("WildEncounter")) do
        if model:IsA("Model") then
            local ok, cf = pcall(function() return model:GetBoundingBox() end)
            if ok and cf then
                local d = (cf.Position - origin).Magnitude
                if d < bestPatchDist then
                    bestPatchDist = d
                    bestPatch = model
                end
            end
        end
    end
    if not bestPatch then return nil, nil end
    local hb = bestPatch:FindFirstChild("Hitbox")
    if hb then
        local now = os.clock()
        local nearTufts, anyTufts = {}, {}
        for _, d in ipairs(hb:GetDescendants()) do
            if d:IsA("BasePart") and d.Transparency ~= 1 then
                local key = string.format("%.0f,%.0f", d.Position.X, d.Position.Z)
                local exp = AutoFarm.badTargets[key]
                if not exp or exp <= now then
                    table.insert(anyTufts, d)
                    local dist = (d.Position - myPos).Magnitude
                    if dist >= 8 and dist <= 36 then
                        table.insert(nearTufts, d)
                    end
                end
            end
        end
        local pool = (#nearTufts > 0) and nearTufts or anyTufts
        if #pool > 0 then
            -- Filter up to 6 candidates for unobstructed horizontal line-of-sight first
            local rc = RaycastParams.new()
            rc.FilterType = Enum.RaycastFilterType.Exclude
            rc.FilterDescendantsInstances = LocalPlayer.Character and { LocalPlayer.Character } or {}
            rc.RespectCanCollide = true
            local best = pool[math.random(1, #pool)]
            for _ = 1, math.min(6, #pool) do
                local cand = pool[math.random(1, #pool)]
                local delta = cand.Position - myPos
                local hit = workspace:Raycast(myPos + Vector3.new(0, 1.5, 0), Vector3.new(delta.X, 0, delta.Z), rc)
                if not hit then
                    best = cand
                    break
                end
            end
            return best.Position, bestPatch.Name
        end
    end
    local ok, cf = pcall(function() return bestPatch:GetBoundingBox() end)
    if ok and cf then return cf.Position, bestPatch.Name end
    return nil, nil
end

local function isPathClear(fromPos, toPos)
    local rc = RaycastParams.new()
    rc.FilterType = Enum.RaycastFilterType.Exclude
    rc.FilterDescendantsInstances = LocalPlayer.Character and { LocalPlayer.Character } or {}
    rc.RespectCanCollide = true
    local delta = toPos - fromPos
    local hit = workspace:Raycast(fromPos + Vector3.new(0, 1.5, 0), Vector3.new(delta.X, 0, delta.Z), rc)
    return hit == nil
end

local function buildWaypoints(fromPos, toPos)
    if isPathClear(fromPos, toPos) then
        return { toPos }
    end
    local path = PathfindingService:CreatePath({
        AgentRadius = 2.5,
        AgentHeight = 5,
        AgentCanJump = true,
        WaypointSpacing = 6,
    })
    local ok = pcall(function() path:ComputeAsync(fromPos, toPos) end)
    if ok and path.Status == Enum.PathStatus.Success then
        local raw = path:GetWaypoints()
        local list = {}
        for i = 2, #raw do
            table.insert(list, raw[i])
        end
        if #list > 0 then return list end
    end
    return nil
end

local function fireGuiButton(btn)
    if not btn then return false end
    local fired = false
    if type(firesignal) == "function" then
        if pcall(firesignal, btn.Activated) then fired = true end
        pcall(firesignal, btn.MouseButton1Click)
    end
    if type(getconnections) == "function" then
        local okA, connsA = pcall(getconnections, btn.Activated)
        if okA and connsA then
            for _, conn in ipairs(connsA) do
                if pcall(conn.Fire, conn) then fired = true end
            end
        end
        if not fired then
            local okC, connsC = pcall(getconnections, btn.MouseButton1Click)
            if okC and connsC then
                for _, conn in ipairs(connsC) do
                    if pcall(conn.Fire, conn) then fired = true end
                end
            end
        end
    end
    return fired
end

local function findVictoryGui()
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not pg then return nil end
    local br = pg:FindFirstChild("BattleResults")
    if br and br:IsA("ScreenGui") and br.Enabled then return br end
    local vs = pg:FindFirstChild("VictoryScreen")
    if vs and vs:IsA("ScreenGui") and vs.Enabled then return vs end
    return nil
end

local function tryDismissVictoryUI()
    local now = os.clock()
    if now - AutoFarm.lastVictoryClick < 0.35 then return false end
    local vs = findVictoryGui()
    if not vs then return false end
    AutoFarm.lastVictoryClick = now
    local cont = vs:FindFirstChild("ContinueButton", true)
    if cont then
        local btn = cont:IsA("GuiButton") and cont or cont:FindFirstChildWhichIsA("GuiButton", true)
        if btn then return fireGuiButton(btn) end
    end
    for _, d in ipairs(vs:GetDescendants()) do
        if d:IsA("TextLabel") and string.lower(d.Text or "") == "continue" then
            local btn = d:FindFirstAncestorWhichIsA("GuiButton")
            if btn then return fireGuiButton(btn) end
        elseif d:IsA("TextButton") and string.lower(d.Text or "") == "continue" then
            return fireGuiButton(d)
        end
    end
    return false
end

local function tryClickSkillLearnLaterUI()
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not pg then return false end
    for _, d in ipairs(pg:GetDescendants()) do
        if d:IsA("TextLabel") and string.lower(d.Text or "") == "later" then
            local gui = d:FindFirstAncestorOfClass("ScreenGui")
            if gui and gui.Enabled and gui.Name ~= "IRISRotomMenu" then
                local btn = d:FindFirstAncestorWhichIsA("GuiButton")
                if btn then return fireGuiButton(btn) end
            end
        elseif d:IsA("TextButton") and string.lower(d.Text or "") == "later" then
            local gui = d:FindFirstAncestorOfClass("ScreenGui")
            if gui and gui.Enabled and gui.Name ~= "IRISRotomMenu" then
                return fireGuiButton(d)
            end
        end
    end
    return false
end

local function chooseBestBattlePayload(session, choices, view)
    local m = resolveGameModules()
    local LCO = m.LegalChoiceOptions
    local VQ = m.ViewQuery
    local BS = m.BattleSkills
    if not (LCO and VQ and view) then return nil, nil end

    -- Auto-defer skillLearn ("Later") so rare moves are saved in Skill UI with zero stall
    if choices.Stop == "skillLearn" then
        return {
            Kind = "SkillLearn",
            Forget = nil,
            Seat = choices.Seat,
            Window = choices.Window,
            Learner = choices.Learner,
            Learn = choices.Learn,
        }, "Later (" .. tostring(choices.Learn or "skill") .. ")"
    end

    -- Check Shiny foe protection before attacking
    local foes = {}
    for _, eid in ipairs(VQ.fieldEleons(view, nil)) do
        if VQ.isFoe(view, session.Seat, nil, eid) and VQ.isStanding(view, eid) then
            local eData = view.Eleons[eid]
            local isShiny = (eData and eData.Seen and eData.Seen.Shiny == true) or (eData and eData.Own and eData.Own.Shiny == true)
            if AutoFarm.stopOnShiny and isShiny then
                local sp = speciesOfBattleEleon(eData) or "Unknown"
                pauseAutoFarm("SHINY FOUND: " .. tostring(sp))
                return nil, nil
            end
            table.insert(foes, { id = eid, data = eData, species = speciesOfBattleEleon(eData) })
        end
    end
    local primaryFoe = foes[1]
    local foeInfo = primaryFoe and getEleonInfo(primaryFoe.species) or nil
    local foeTypes = getTypesOfInfo(foeInfo)

    if choices.Stop == "replacement" then
        local payload = LCO.fillReplacement(choices, function(options)
            local bestOpt, bestScore = options[1], -1e9
            for _, optId in ipairs(options) do
                local eData = view.Eleons and view.Eleons[optId]
                local sp = speciesOfBattleEleon(eData)
                local aInfo = getEleonInfo(sp)
                local aTypes = getTypesOfInfo(aInfo)
                local sc = 0
                for _, t in ipairs(aTypes) do
                    sc = math.max(sc, getEffectiveness(t, foeTypes, m.typeChart))
                end
                if sc > bestScore then
                    bestScore = sc
                    bestOpt = optId
                end
            end
            return bestOpt
        end)
        return payload, "Swap -> Replacement"
    end

    if choices.Stop == "selection" then
        local chosenSummary = "--"
        local payload = LCO.chooseSelection(choices, function(options)
            if not AutoFarm.smartSkill then
                for _, opt in ipairs(options) do
                    if opt.Kind == "Skill" then
                        chosenSummary = tostring(opt.Skill)
                        return opt
                    end
                end
                for _, opt in ipairs(options) do
                    if opt.Kind ~= "Item" and opt.Kind ~= "Capture" then
                        return opt
                    end
                end
                return options[1]
            end

            local bestSkillOpt, bestSkillScore, bestEff = nil, -1e9, 1
            local bestSwapOpt, bestSwapScore = nil, -1e9
            local fallbackOpt = nil

            for _, opt in ipairs(options) do
                if opt.Kind == "Skill" then
                    if not fallbackOpt then fallbackOpt = opt end
                    local sk = BS and BS.find and BS.find(opt.Skill) or nil
                    local fieldSlotObj = opt.FieldSlot and view.FieldSlots and view.FieldSlots[opt.FieldSlot]
                    local attId = fieldSlotObj and fieldSlotObj.Occupant
                    local attData = attId and view.Eleons and view.Eleons[attId]
                    local attInfo = getEleonInfo(speciesOfBattleEleon(attData))
                    local attTypes = getTypesOfInfo(attInfo)

                    local tgtData = opt.Target and view.Eleons and view.Eleons[opt.Target] or (primaryFoe and primaryFoe.data)
                    local tgtInfo = getEleonInfo(speciesOfBattleEleon(tgtData))
                    local tgtTypes = getTypesOfInfo(tgtInfo)

                    local sc, eff = scoreSkillInfo(sk, attTypes, attInfo, tgtTypes, tgtInfo, m.typeChart)
                    if sc > bestSkillScore then
                        bestSkillScore = sc
                        bestSkillOpt = opt
                        bestEff = eff
                    end
                elseif opt.Kind == "Swap" then
                    local incData = view.Eleons and view.Eleons[opt.Incoming]
                    local incInfo = getEleonInfo(speciesOfBattleEleon(incData))
                    local incTypes = getTypesOfInfo(incInfo)
                    local sc = 0
                    for _, t in ipairs(incTypes) do
                        sc = math.max(sc, getEffectiveness(t, foeTypes, m.typeChart))
                    end
                    if sc > bestSwapScore then
                        bestSwapScore = sc
                        bestSwapOpt = opt
                    end
                elseif not fallbackOpt and opt.Kind ~= "Item" and opt.Kind ~= "Capture" and opt.Kind ~= "Run" then
                    fallbackOpt = opt
                end
            end

            if bestSkillOpt and bestSkillScore > 0 then
                local sk = BS and BS.find and BS.find(bestSkillOpt.Skill) or nil
                local disp = (sk and (sk.DisplayName or sk.Name)) or tostring(bestSkillOpt.Skill)
                chosenSummary = string.format("%s (%.1fx)", disp, bestEff)
                return bestSkillOpt
            end
            if bestSwapOpt and bestSwapScore >= 2 then
                chosenSummary = "Swap (type adv)"
                return bestSwapOpt
            end
            if fallbackOpt then
                chosenSummary = tostring(fallbackOpt.Skill or fallbackOpt.Kind)
                return fallbackOpt
            end
            return options[1]
        end)
        return payload, chosenSummary, (primaryFoe and primaryFoe.species or "Wild")
    end

    return nil, nil
end

-- Main Auto Farm Loop
task.spawn(function()
    while Screen.Parent and not AutoFarm.destroyed do
        if not AutoFarm.enabled then
            task.wait(0.25)
        else
            local m = resolveGameModules()
            local okStep, errStep = pcall(function()
                local cbs = m.ClientBattleSession
                local hooks = m.BattleOverworldHooks
                local gc = m.GameplayControls
                local session = cbs and cbs.current and cbs.current() or nil

                -- Fast-skip BattleResults / VictoryScreen immediately whenever open
                if tryDismissVictoryUI() then
                    AutoFarm.moveDir = nil
                    setAutoFarmState("POST-BATTLE", "Skipped BattleResults")
                    return
                end

                -- IN BATTLE
                if session ~= nil then
                    AutoFarm.moveDir = nil
                    AutoFarm.wasInBattle = true
                    -- Instant bypass for "+XP" bar animation & "Click to advance" Level Up screen
                    local pres = m.Presenter and m.Presenter.current and m.Presenter.current() or nil
                    if pres and pres.Hud and pres.Hud.TransientHud and pres.Hud.TransientHud.DismissLevelUps then
                        pcall(function() pres.Hud.TransientHud:DismissLevelUps() end)
                    end
                    if AutoFarm.lastBattleId ~= session.BattleId then
                        AutoFarm.lastBattleId = session.BattleId
                        AutoFarm.lastSubmittedWindow = nil
                        AutoFarm.lastRetryWindow = nil
                        stopCharacterMovement()
                        if session.SetSpeed then pcall(session.SetSpeed, session, 10) end
                        if session.Follow then pcall(session.Follow, session) end
                    end
                    local view = session.LatestView and session:LatestView() or nil
                    if view and view.Phase == "skillLearn" then
                        local ch = session.Choices and session.Choices.Get and session.Choices:Get() or nil
                        if ch and ch.Stop == "skillLearn" and ch.Window ~= AutoFarm.lastSubmittedWindow then
                            local okS = session:SubmitAsync({
                                Kind = "SkillLearn",
                                Forget = nil,
                                Seat = ch.Seat,
                                Window = ch.Window,
                                Learner = ch.Learner,
                                Learn = ch.Learn,
                            })
                            if okS then
                                AutoFarm.lastSubmittedWindow = ch.Window
                                setAutoFarmState("IN BATTLE", "Auto-deferred skill", "Later (" .. tostring(ch.Learn or "?") .. ")")
                            end
                        else
                            tryClickSkillLearnLaterUI()
                        end
                        return
                    end
                    if view and view.Phase == "ended" then
                        if AutoFarm.countedEndedBattleId ~= session.BattleId then
                            AutoFarm.countedEndedBattleId = session.BattleId
                            AutoFarm.wins = AutoFarm.wins + 1
                        end
                        if tryDismissVictoryUI() then
                            setAutoFarmState("POST-BATTLE", "Clicked Continue")
                        else
                            setAutoFarmState("POST-BATTLE", "Battle ended")
                        end
                        return
                    end
                    local choices = session.Choices and session.Choices.Get and session.Choices:Get() or nil
                    if choices and choices.Window ~= nil and choices.Window ~= AutoFarm.lastSubmittedWindow then
                        local payload, summary, foeName = chooseBestBattlePayload(session, choices, view)
                        if not AutoFarm.enabled then return end
                        if payload then
                            setAutoFarmState("IN BATTLE", foeName or AutoFarm.target, summary or "--")
                            local accepted, refusal = session:SubmitAsync(payload)
                            if accepted then
                                AutoFarm.lastSubmittedWindow = choices.Window
                                AutoFarm.lastRetryWindow = nil
                            elseif refusal == "NoReply" and AutoFarm.lastRetryWindow ~= choices.Window then
                                AutoFarm.lastRetryWindow = choices.Window
                            else
                                AutoFarm.lastSubmittedWindow = choices.Window
                            end
                        end
                    elseif AutoFarm.state ~= "IN BATTLE" then
                        setAutoFarmState("IN BATTLE")
                    end
                    return
                end

                -- Transition out of battle
                if AutoFarm.wasInBattle then
                    AutoFarm.wasInBattle = false
                    AutoFarm.lastBattleId = nil
                    AutoFarm.lastSubmittedWindow = nil
                    AutoFarm.lastRetryWindow = nil
                end

                -- Post-battle BattleResults / VictoryScreen check
                local vsOpen = (findVictoryGui() ~= nil)
                local victoryHeld = (gc and gc.isHeldFor and gc.VICTORY and gc.isHeldFor(gc.VICTORY)) == true
                if vsOpen or victoryHeld then
                    AutoFarm.moveDir = nil
                    setAutoFarmState("POST-BATTLE", "Victory -> Continue")
                    tryDismissVictoryUI()
                    return
                end

                -- Exit cover / world pause guard
                if hooks and ((hooks.isExitCoverHeld and hooks.isExitCoverHeld()) or (hooks.isInBattle and hooks.isInBattle())) then
                    AutoFarm.moveDir = nil
                    setAutoFarmState("POST-BATTLE", "Waiting transition...")
                    return
                end

                -- Party fainted safety stop
                if not hasUsableParty() then
                    pauseAutoFarm("Cả đội đã ngất — dừng để hồi máu!")
                    return
                end

                -- HUNTING (walk to ShakingGrass / patrol nearest WildEncounter patch)
                local char = LocalPlayer.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not (hum and hrp and hum.Health > 0) then
                    AutoFarm.moveDir = nil
                    setAutoFarmState("HUNTING", "Waiting character...")
                    return
                end

                -- Never fight WildEncounterFreeze ('!' trigger / transition) or zero WalkSpeed
                if hrp.Anchored or hum.WalkSpeed <= 0 then
                    AutoFarm.moveDir = nil
                    AutoFarm.stuckAnchorPos = hrp.Position
                    AutoFarm.stuckSince = os.clock()
                    return
                end

                local now = os.clock()

                -- Priority override: follow active ShakingGrass (static Part OR moving Attachment RoamingGrass)
                -- LocalWildEncounterHandler checks every 0.1s: MoveDirection.Magnitude > 0 and HRP inside Tuft mesh
                local liveShakePos, liveShakeDist, liveIsMoving = nil, AutoFarm.radius, false
                for _, d in ipairs(workspace:GetDescendants()) do
                    if d:IsA("BillboardGui") and d.Name == "ShakingGrass" and d.Adornee then
                        local pos = getAdorneeWorldPos(d.Adornee)
                        if pos then
                            local dist = (pos - hrp.Position).Magnitude
                            local isMoving = d.Adornee:IsA("Attachment")
                            if (d.Enabled or isMoving) and dist < liveShakeDist then
                                liveShakeDist = dist
                                liveShakePos = pos
                                liveIsMoving = isMoving
                            end
                        end
                    end
                end
                if liveShakePos then
                    local targetPos = liveShakePos
                    if not liveIsMoving and liveShakeDist <= 6.5 then
                        local rel = Vector3.new(hrp.Position.X - liveShakePos.X, 0, hrp.Position.Z - liveShakePos.Z)
                        if not AutoFarm.shakePassDir then
                            AutoFarm.shakePassDir = (rel.Magnitude > 0.5) and (-rel.Unit) or Vector3.new(1, 0, 0)
                        elseif rel:Dot(AutoFarm.shakePassDir) > 4.5 then
                            AutoFarm.shakePassDir = -AutoFarm.shakePassDir
                        end
                        targetPos = liveShakePos + AutoFarm.shakePassDir * 6.5
                    elseif liveIsMoving and liveShakeDist <= 4.0 then
                        -- Keep MoveDirection > 0 while overlapping the roaming grass anchor
                        local rel = Vector3.new(hrp.Position.X - liveShakePos.X, 0, hrp.Position.Z - liveShakePos.Z)
                        local dir = (rel.Magnitude > 0.3) and (-rel.Unit) or (AutoFarm.shakePassDir or Vector3.new(1, 0, 0))
                        AutoFarm.shakePassDir = dir
                        targetPos = liveShakePos + dir * 4.5
                    else
                        AutoFarm.shakePassDir = nil
                    end
                    AutoFarm.lastMoveTarget = targetPos
                    AutoFarm.waypoints = nil
                    setAutoFarmState("HUNTING", string.format("%s (%.1fm)", liveIsMoving and "RoamingGrass" or "ShakingGrass", liveShakeDist))
                    setAutoFarmMoveTarget(hrp, targetPos)
                    return
                end
                AutoFarm.shakePassDir = nil

                local needNewTarget = (AutoFarm.lastMoveTarget == nil)
                    or (AutoFarm.waypoints == nil)
                    or (AutoFarm.wpIndex > #AutoFarm.waypoints)

                -- Fast anti-stuck (1.2s with < 1.8 studs progress -> blacklist spot 10s, repath)
                if AutoFarm.stuckAnchorPos == nil or (hrp.Position - AutoFarm.stuckAnchorPos).Magnitude >= 1.8 then
                    AutoFarm.stuckAnchorPos = hrp.Position
                    AutoFarm.stuckSince = now
                elseif now - AutoFarm.stuckSince >= 1.2 then
                    if AutoFarm.lastMoveTarget then
                        local key = string.format("%.0f,%.0f", AutoFarm.lastMoveTarget.X, AutoFarm.lastMoveTarget.Z)
                        AutoFarm.badTargets[key] = now + 10
                    end
                    needNewTarget = true
                    AutoFarm.stuckAnchorPos = hrp.Position
                    AutoFarm.stuckSince = now
                end

                if needNewTarget then
                    local dest, label = findNextGrassDestination(hrp.Position)
                    if not dest then
                        setAutoFarmState("HUNTING", "No grass in radius")
                        return
                    end
                    local wps = buildWaypoints(hrp.Position, dest)
                    if not wps then
                        -- Unreachable behind wall/cliff -> blacklist and skip immediately
                        local key = string.format("%.0f,%.0f", dest.X, dest.Z)
                        AutoFarm.badTargets[key] = now + 12
                        AutoFarm.lastMoveTarget = nil
                        AutoFarm.waypoints = nil
                        return
                    end
                    AutoFarm.lastMoveTarget = dest
                    AutoFarm.waypoints = wps
                    AutoFarm.wpIndex = 1
                    setAutoFarmState("HUNTING", tostring(label or "Grass"))
                end

                local curWp = AutoFarm.waypoints[AutoFarm.wpIndex]
                if curWp then
                    local wpPos = typeof(curWp) == "Vector3" and curWp or curWp.Position
                    if typeof(curWp) ~= "Vector3" and curWp.Action == Enum.PathWaypointAction.Jump then
                        hum.Jump = true
                    end
                    if (hrp.Position - wpPos).Magnitude < 3.2 then
                        AutoFarm.wpIndex = AutoFarm.wpIndex + 1
                        curWp = AutoFarm.waypoints[AutoFarm.wpIndex]
                        if not curWp then
                            AutoFarm.lastMoveTarget = nil
                            return
                        end
                        wpPos = typeof(curWp) == "Vector3" and curWp or curWp.Position
                    end
                    setAutoFarmMoveTarget(hrp, wpPos)
                end
            end)
            if not okStep then
                warn("[IRIS AutoFarm]", errStep)
            end
            task.wait(0.2)
        end
    end
end)

_G.IRIS_AutoFarm = {
    getState = function()
        return {
            enabled = AutoFarm.enabled,
            state = AutoFarm.state,
            target = AutoFarm.target,
            lastSkill = AutoFarm.lastSkill,
            wins = AutoFarm.wins,
            radius = AutoFarm.radius,
            smartSkill = AutoFarm.smartSkill,
            stopOnShiny = AutoFarm.stopOnShiny,
        }
    end,
    scoreTest = function(skillName, attSpecies, foeSpecies)
        local m = resolveGameModules()
        local sk = m.BattleSkills and m.BattleSkills.find and m.BattleSkills.find(skillName) or nil
        local aInfo = getEleonInfo(attSpecies)
        local fInfo = getEleonInfo(foeSpecies)
        local sc, eff = scoreSkillInfo(sk, getTypesOfInfo(aInfo), aInfo, getTypesOfInfo(fInfo), fInfo, m.typeChart)
        return { skill = skillName, score = sc, effectiveness = eff, typeChartLoaded = (m.typeChart ~= nil) }
    end,
    setEnabled = function(flag)
        AutoFarm.enabled = flag and true or false
        if not AutoFarm.enabled then
            stopCharacterMovement()
            setAutoFarmState("IDLE", "--")
        else
            setAutoFarmState("HUNTING", "Scanning grass...", "--")
        end
    end,
}

-- MISC
local _, miscScroll = createPage("Misc", 560)

createSectionTitle(miscScroll, "LOCOMOTIVE MODIFIERS")
addSlider(miscScroll, "Walk Speed", 16, 250, 16, " studs/s", function(val)
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char:FindFirstChildOfClass("Humanoid").WalkSpeed = val
    end
end)

addSlider(miscScroll, "Jump Power", 50, 300, 50, " power", function(val)
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char:FindFirstChildOfClass("Humanoid").JumpPower = val
    end
end)

addToggle(miscScroll, "Infinite Jump", nil, false, function(state)
    _G.IRIS_InfJump = state
end)
track(UserInputService.JumpRequest:Connect(function()
    if _G.IRIS_InfJump then
        local char = LocalPlayer.Character
        if char and char:FindFirstChildOfClass("Humanoid") then
            char:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end))

addToggle(miscScroll, "Geometry Noclip", nil, false, function(state)
    _G.IRIS_Noclip = state
end)
track(RunService.Stepped:Connect(function()
    if _G.IRIS_Noclip then
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide then
                    part.CanCollide = false
                end
            end
        end
    end
end))

createSectionTitle(miscScroll, "WORLD & ENVIRONMENT")
addToggle(miscScroll, "Fullbright Horizon", nil, false, function(state)
    if state then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
    else
        Lighting.Brightness = 1
        Lighting.GlobalShadows = true
    end
end)

addSlider(miscScroll, "Clock Time", 0, 24, 14, "h", function(val)
    Lighting.ClockTime = val
end)

createSectionTitle(miscScroll, "GRAPHICS OPTIMIZATION")
addActionRow(miscScroll, "FPS Boost Mode", nil, "OPTIMIZE", function()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") then
            obj.Enabled = false
        end
    end
    notify("Graphics Engine", "Particles and trails disabled", 2.4, "success")
end)

-- SETTING
local _, settingScroll = createPage("Setting", 460)

createSectionTitle(settingScroll, "APPEARANCE MODE")
local brightnessPicker = addSegmentedPicker(settingScroll, "Rotom Shell Mode", { "Scarlet", "Violet" }, 1, function(opt)
    customAccentOverride = nil
    applyThemeMode(opt)
end)
syncBrightnessPicker = function(idx)
    brightnessPicker.setIndex(idx)
end

createSectionTitle(settingScroll, "ACCENT COLORWAY")
addSegmentedPicker(settingScroll, "Energy Glow Preset", { "Default", "Cyan", "Emerald", "Rosé" }, 1, function(opt)
    if opt == "Default" then
        customAccentOverride = nil
    elseif opt == "Cyan" then
        customAccentOverride = { accent = Color3.fromRGB(6, 182, 212), glow = Color3.fromRGB(34, 211, 238) }
    elseif opt == "Emerald" then
        customAccentOverride = { accent = Color3.fromRGB(16, 185, 129), glow = Color3.fromRGB(52, 211, 153) }
    elseif opt == "Rosé" then
        customAccentOverride = { accent = Color3.fromRGB(244, 63, 94), glow = Color3.fromRGB(251, 113, 133) }
    end
    if customAccentOverride then
        Theme.accent = customAccentOverride.accent
        Theme.accentGlow = customAccentOverride.glow
        tween(MainGlow, Spring.Snappy, { BackgroundColor3 = Theme.accentGlow })
        tween(pillStroke, Spring.Snappy, { Color = Theme.accent })
    else
        applyThemeMode(currentThemeMode)
    end
    notify("Accent Updated", "Glow preset: " .. opt, 1.8, "info")
end)

createSectionTitle(settingScroll, "WINDOW CONTROLS")
addKeybindButton(settingScroll, "Menu Toggle Hotkey", Enum.KeyCode.RightShift, function(newKey)
    MenuToggleKey = newKey
end)

addActionRow(settingScroll, "Unload & Terminate", nil, "UNLOAD", function()
    notify("Unloading", "Clearing IRIS Rotom Phone...", 1.2, "danger")
    task.wait(0.4)
    if environment and type(environment.IRISCleanup) == "function" then
        environment.IRISCleanup()
    else
        Screen:Destroy()
    end
end)

-- SIDEBAR ITEMS & DEFAULT TAB
addSidebarItem("Main", Icons.Main)
addSidebarItem("Misc", "POKEBALL")
addSidebarItem("Setting", Icons.Setting)
_G.IRIS_SelectTab = selectTab
_G.IRIS_SetTheme = applyThemeMode
selectTab("Main")

------------------------------------------------------------------------
-- 14. WINDOW MORPH ANIMATION & DRAGGING
------------------------------------------------------------------------
local defaultWindowPos = UDim2.new(0.5, 0, 0.5, 0)
local savedWindowPos = defaultWindowPos
local isWindowAnimating = false

local function isValidWindowPos(pos)
    if not pos then return false end
    if pos.Y.Scale <= 0.1 and pos.Y.Offset < 200 then return false end
    return true
end

local function getIslandCenter()
    return UDim2.new(
        ReopenPill.Position.X.Scale,
        ReopenPill.Position.X.Offset,
        ReopenPill.Position.Y.Scale,
        ReopenPill.Position.Y.Offset + (ReopenPill.Size.Y.Offset / 2)
    )
end

local hasToggleBall = (RotomAssets.Scarlet.ballClosed ~= nil and RotomAssets.Scarlet.ballOpen ~= nil
    and RotomAssets.Violet.ballClosed ~= nil and RotomAssets.Violet.ballOpen ~= nil)

local PokeballToggleBtn = make("TextButton", {
    Name = "IRISPokeballToggle",
    Size = UDim2.fromOffset(68, 68),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0, 56, 0.5, 0),
    BackgroundTransparency = 1,
    AutoButtonColor = false,
    Text = "",
    Visible = hasToggleBall,
    Active = true,
    ZIndex = 30,
}, Screen)

local PokeballToggleImg = make("ImageLabel", {
    Name = "PokeballToggleSprite",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Image = (RotomAssets[currentThemeMode] and RotomAssets[currentThemeMode].ballOpen) or "",
    ScaleType = Enum.ScaleType.Fit,
    Active = false,
    ZIndex = 31,
}, PokeballToggleBtn)

local ballBaseSize = UDim2.fromOffset(68, 68)
local ballHoverSize = UDim2.fromOffset(74, 74)
local ballIsHovered = false

updatePokeballToggleVisual = function(isOpen, animate)
    if not hasToggleBall then return end
    local set = RotomAssets[currentThemeMode] or RotomAssets.Scarlet
    local targetImg = isOpen and set.ballOpen or set.ballClosed
    if targetImg then
        PokeballToggleImg.Image = targetImg
    end
    if animate then
        local burst = isOpen and UDim2.fromOffset(76, 76) or UDim2.fromOffset(60, 60)
        local settle = ballIsHovered and ballHoverSize or ballBaseSize
        local t1 = tween(PokeballToggleBtn, Spring.Instant, { Size = burst })
        t1.Completed:Connect(function()
            tween(PokeballToggleBtn, Spring.Bounce, { Size = settle })
        end)
    end
end

PokeballToggleBtn.MouseEnter:Connect(function()
    ballIsHovered = true
    tween(PokeballToggleBtn, Spring.Snappy, { Size = ballHoverSize, Rotation = 6 })
end)
PokeballToggleBtn.MouseLeave:Connect(function()
    ballIsHovered = false
    tween(PokeballToggleBtn, Spring.Snappy, { Size = ballBaseSize, Rotation = 0 })
end)

local function setWindowVisible(visible)
    if isWindowAnimating then return end
    isWindowAnimating = true

    local originCenter = hasToggleBall and PokeballToggleBtn.Position or getIslandCenter()
    local originSize = hasToggleBall and UDim2.fromOffset(68, 68) or UDim2.fromOffset(pillBaseWidth, pillHeight)
    local targetPos = (isValidWindowPos(savedWindowPos) and savedWindowPos) or defaultWindowPos
    local targetSize = UDim2.fromOffset(ShellSize.X, ShellSize.Y)

    if hasToggleBall then
        ReopenPill.Visible = false
        updatePokeballToggleVisual(visible, true)
    end

    if visible then
        if not hasToggleBall then ReopenPill.Visible = false end
        Main.Visible = true
        MainGlow.Visible = not hasSvgChassis

        Main.Position = originCenter
        Main.Size = originSize
        MainGlow.Position = originCenter
        MainGlow.Size = originSize
        MainGlow.BackgroundTransparency = 1

        local expandTween = tween(Main, Spring.Bounce, { Position = targetPos, Size = targetSize })
        tween(MainGlow, Spring.Bounce, {
            Position = targetPos,
            Size = UDim2.fromOffset(ShellSize.X + 18, ShellSize.Y + 18),
            BackgroundTransparency = 0.88,
        })
        expandTween.Completed:Connect(function()
            isWindowAnimating = false
        end)
    else
        if isValidWindowPos(Main.Position) then
            savedWindowPos = Main.Position
        end
        local collapseTween = tween(Main, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Position = originCenter,
            Size = originSize,
        })
        tween(MainGlow, Spring.Instant, { BackgroundTransparency = 1 })
        collapseTween.Completed:Connect(function()
            Main.Visible = false
            MainGlow.Visible = false
            if not hasToggleBall then
                ReopenPill.Visible = true
                ReopenPill.Size = UDim2.fromOffset(136, 32)
                tween(ReopenPill, Spring.Bounce, { Size = originSize })
            end
            isWindowAnimating = false
        end)
    end
end

local ballDragging, ballHasMoved, ballDragStart, ballStartPos = false, false, nil, nil
PokeballToggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        ballDragging = true
        ballHasMoved = false
        ballDragStart = input.Position
        ballStartPos = PokeballToggleBtn.Position
    end
end)

track(UserInputService.InputChanged:Connect(function(input)
    if ballDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - ballDragStart
        if delta.Magnitude >= 6 then
            ballHasMoved = true
            local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
            local nx = math.clamp(ballStartPos.X.Offset + delta.X, 42, vp.X - 42)
            local ny = math.clamp(ballStartPos.Y.Scale * vp.Y + ballStartPos.Y.Offset + delta.Y, 42, vp.Y - 42)
            PokeballToggleBtn.Position = UDim2.fromOffset(nx, ny)
        end
    end
end))

track(UserInputService.InputEnded:Connect(function(input)
    if ballDragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        ballDragging = false
        if not ballHasMoved then
            setWindowVisible(not Main.Visible)
        end
    end
end))

RotomEyeBtn.MouseButton1Click:Connect(function()
    setWindowVisible(false)
end)

-- ReopenPill drag or click
local pillDragging, pillHasMoved, pillDragStart, pillStartPos = false, false, nil, nil
local pillMoveConn, pillEndConn

ReopenPill.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        pillDragging = true
        pillHasMoved = false
        pillDragStart = input.Position
        pillStartPos = ReopenPill.Position

        if pillMoveConn then pillMoveConn:Disconnect() end
        if pillEndConn then pillEndConn:Disconnect() end

        pillMoveConn = UserInputService.InputChanged:Connect(function(change)
            if not pillDragging then return end
            if change.UserInputType == Enum.UserInputType.MouseMovement or change.UserInputType == Enum.UserInputType.Touch then
                local delta = change.Position - pillDragStart
                if delta.Magnitude > 5 then pillHasMoved = true end
                ReopenPill.Position = UDim2.new(pillStartPos.X.Scale, pillStartPos.X.Offset + delta.X, pillStartPos.Y.Scale, pillStartPos.Y.Offset + delta.Y)
            end
        end)

        pillEndConn = UserInputService.InputEnded:Connect(function(endInput)
            if endInput.UserInputType == Enum.UserInputType.MouseButton1 or endInput.UserInputType == Enum.UserInputType.Touch then
                pillDragging = false
                if pillMoveConn then pillMoveConn:Disconnect(); pillMoveConn = nil end
                if pillEndConn then pillEndConn:Disconnect(); pillEndConn = nil end
                if not pillHasMoved then setWindowVisible(true) end
            end
        end)
    end
end)

-- Window drag (supports top bezel, corners, frame edges, and empty frosted screen)
local isDragging, dragStartPos, frameStartPos = false, nil, nil
local function beginWindowDrag(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDragging = true
        dragStartPos = input.Position
        frameStartPos = Main.Position
    end
end
DragArea.InputBegan:Connect(beginWindowDrag)
Main.InputBegan:Connect(beginWindowDrag)
ScreenSurface.InputBegan:Connect(beginWindowDrag)

track(UserInputService.InputEnded:Connect(function(input)
    if isDragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        isDragging = false
        if isValidWindowPos(Main.Position) then
            savedWindowPos = Main.Position
        end
    end
end))

track(UserInputService.InputChanged:Connect(function(input)
    if isDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStartPos
        Main.Position = UDim2.new(frameStartPos.X.Scale, frameStartPos.X.Offset + delta.X, frameStartPos.Y.Scale, frameStartPos.Y.Offset + delta.Y)
        MainGlow.Position = Main.Position
    end
end))

track(UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == MenuToggleKey then
        setWindowVisible(not Main.Visible)
    end
end))

------------------------------------------------------------------------
-- 15. TELEMETRY (LIVE FPS & PING)
------------------------------------------------------------------------
local frameCount = 0
local lastClock = os.clock()
local liveFps = 60

track(RunService.RenderStepped:Connect(function()
    frameCount = frameCount + 1
    local now = os.clock()
    if now - lastClock >= 0.4 then
        liveFps = math.floor(frameCount / (now - lastClock) + 0.5)
        frameCount = 0
        lastClock = now
    end
end))

local StatsService = pcall(function() return game:GetService("Stats") end) and game:GetService("Stats") or nil
local serverStats = StatsService and StatsService:FindFirstChild("Network") and StatsService.Network:FindFirstChild("ServerStatsItem") or nil

local function getPing()
    if serverStats then
        local item = serverStats:FindFirstChild("Data Ping")
        if item then
            local ok, val = pcall(function() return item:GetValue() end)
            if ok and val then return math.floor(val + 0.5) end
        end
    end
    return 35
end

local function colorForFps(fps)
    if fps >= 50 then return "#34D399"
    elseif fps >= 30 then return "#FACC15"
    else return "#F87171" end
end

local function colorForPing(p)
    if p <= 100 then return "#34D399"
    elseif p <= 200 then return "#FACC15"
    else return "#F87171" end
end

local sessionStart = os.clock()
task.spawn(function()
    while Screen.Parent do
        local ping = getPing()
        FooterStats.Text = string.format(
            "FPS: <font color=\"%s\">%d</font>  •  PING: <font color=\"%s\">%dms</font>",
            colorForFps(liveFps), liveFps, colorForPing(ping), ping
        )
        if pillFps and pillFps.Parent then
            pillFps.Text = string.format("%d FPS", liveFps)
            pillFps.TextColor3 = (liveFps >= 50 and Theme.success) or (liveFps >= 30 and Theme.warning) or Theme.danger
        end

        task.wait(0.5)
    end
end)

------------------------------------------------------------------------
-- 16. CLEANUP HOOK & INITIALIZATION
------------------------------------------------------------------------
if environment then
    environment.IRISGui = Screen
    environment.IRISCleanup = function()
        AutoFarm.enabled = false
        AutoFarm.destroyed = true
        AutoFarm.moveDir = nil
        pcall(function() RunService:UnbindFromRenderStep("IRIS_AutoFarmMove") end)
        pcall(stopCharacterMovement)
        for _, conn in ipairs(cleanupConnections) do
            pcall(function() conn:Disconnect() end)
        end
        cleanupConnections = {}
        if pillMoveConn then pcall(function() pillMoveConn:Disconnect() end); pillMoveConn = nil end
        if pillEndConn then pcall(function() pillEndConn:Disconnect() end); pillEndConn = nil end
        if Screen and Screen.Parent then
            Screen:Destroy()
        end
        if environment.IRISGui == Screen then
            environment.IRISGui = nil
        end
        environment.IRISCleanup = nil
    end
end

notify("IRIS Rotom Phone", "Scarlet Mode loaded. Click Moon/Sun to switch Violet.", 2.8, "success")
