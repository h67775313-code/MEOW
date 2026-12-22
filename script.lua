local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local LP = Players.LocalPlayer
local Mouse = LP:GetMouse()

if _G.BloodyHubConn then
    for _, c in ipairs(_G.BloodyHubConn) do pcall(function() c:Disconnect() end) end
end
_G.BloodyHubConn = {}

local Brands = {
    {name = "BLOODDIETY",  tag = "BD", sub = "CRIMSON KERNEL v5.0"},
    {name = "ENIGMA V3",   tag = "E3", sub = "NUCLEAR PROTOCOL"},
    {name = "CRIMSON.CC",  tag = "CC", sub = "PRIVATE SUITE"},
    {name = "HELLFIRE",    tag = "HF", sub = "KERNEL BYPASS"},
    {name = "REAPER HUB",  tag = "RH", sub = "UNIVERSAL ENGINE"}
}
local B = Brands[math.random(1, #Brands)]

local C = {
    Bg = Color3.fromRGB(14, 9, 12),
    Top = Color3.fromRGB(22, 12, 16),
    Side = Color3.fromRGB(19, 10, 14),
    Card = Color3.fromRGB(28, 15, 20),
    Stroke = Color3.fromRGB(80, 24, 38),
    Blood = Color3.fromRGB(225, 30, 55),
    Glow = Color3.fromRGB(255, 55, 80),
    SubText = Color3.fromRGB(170, 135, 145)
}

local S = {
    Fly = false, FlySpeed = 85, Noclip = false, Speed = false, WalkSpeed = 55,
    InfJump = false, BHop = false, Glitched = false, SpinBot = false, LowGrav = false,
    HighJump = false, WallClimb = false, AntiVoid = true, FreezeSelf = false,
    ClickTP = false, AntiAFK = true, KeybindsBox = true,
    Chams = true, NamesHP = true, Tracers = true, TeamCheck = false,
    Trail = true, Snow = false, Crosshair = true, FOV = false, FOVRadius = 115,
    Fullbright = false, NoFog = false, WideFOV = false,
    BloodSky = false, MeteorRain = false, Earthquake = false, BlackHole = false,
    Lightning = false, OrbitSpheres = false,
    Headless = false, Korblox = false, Fling = false,
    Freecam = false, GhostMode = false, RainbowChar = false, BigHead = false,
    Spectate = false, AttachBack = false,
    SelectedPlr = nil, SkinNick = "ZXC_QWERTY613",
    WP1 = nil, WP2 = nil, LastSafeCF = nil
}

local OrigLight = {
    Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness = Lighting.Brightness, GlobalShadows = Lighting.GlobalShadows,
    FogEnd = Lighting.FogEnd, FogColor = Lighting.FogColor, ClockTime = Lighting.ClockTime
}

local PGui = LP:WaitForChild("PlayerGui")
if PGui:FindFirstChild("BloodyHub_UI") then PGui.BloodyHub_UI:Destroy() end

local Gui = Instance.new("ScreenGui", PGui)
Gui.Name, Gui.ResetOnSpawn, Gui.IgnoreGuiInset = "BloodyHub_UI", false, true
local Store = Instance.new("Folder", Gui)

local ActiveToasts = {}
local function restackToasts()
    for i, t in ipairs(ActiveToasts) do
        if t and t.Parent then
            TweenService:Create(t, TweenInfo.new(0.2), {Position = UDim2.new(1, -275, 1, -20 - (i * 64))}):Play()
        end
    end
end

local function notify(title, msg)
    local card = Instance.new("Frame", Gui)
    card.Size, card.Position, card.BackgroundColor3, card.ZIndex = UDim2.fromOffset(260, 54), UDim2.new(1, 20, 1, -84), C.Top, 95
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
    local st = Instance.new("UIStroke", card)
    st.Color, st.Thickness = C.Blood, 1.4

    local h1 = Instance.new("TextLabel", card)
    h1.Size, h1.Position, h1.BackgroundTransparency = UDim2.new(1, -20, 0, 18), UDim2.fromOffset(12, 6), 1
    h1.Text, h1.TextColor3, h1.Font, h1.TextSize, h1.TextXAlignment, h1.ZIndex = title, C.Glow, Enum.Font.GothamBlack, 12, Enum.TextXAlignment.Left, 96

    local h2 = Instance.new("TextLabel", card)
    h2.Size, h2.Position, h2.BackgroundTransparency = UDim2.new(1, -20, 0, 20), UDim2.fromOffset(12, 26), 1
    h2.Text, h2.TextColor3, h2.Font, h2.TextSize, h2.TextXAlignment, h2.ZIndex = msg, Color3.fromRGB(240, 230, 235), Enum.Font.Gotham, 11, Enum.TextXAlignment.Left, 96

    table.insert(ActiveToasts, 1, card)
    restackToasts()

    task.delay(2.5, function()
        for idx, v in ipairs(ActiveToasts) do if v == card then table.remove(ActiveToasts, idx) break end end
        restackToasts()
        if card and card.Parent then
            TweenService:Create(card, TweenInfo.new(0.2), {Position = UDim2.new(1, 20, card.Position.Y.Scale, card.Position.Y.Offset)}):Play()
            task.wait(0.22)
            card:Destroy()
        end
    end)
end

local SplashBg = Instance.new("Frame", Gui)
SplashBg.Size, SplashBg.BackgroundColor3, SplashBg.BackgroundTransparency, SplashBg.ZIndex = UDim2.fromScale(1, 1), Color3.fromRGB(11, 5, 8), 0.05, 120

local RingOuter = Instance.new("Frame", SplashBg)
RingOuter.AnchorPoint, RingOuter.Position, RingOuter.Size, RingOuter.BackgroundColor3, RingOuter.ZIndex = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, -55), UDim2.fromOffset(78, 78), C.Blood, 121
Instance.new("UICorner", RingOuter).CornerRadius = UDim.new(1, 0)
local RingSt = Instance.new("UIStroke", RingOuter)
RingSt.Color, RingSt.Thickness = Color3.new(1, 1, 1), 2

local IconLbl = Instance.new("TextLabel", RingOuter)
IconLbl.Size, IconLbl.BackgroundTransparency, IconLbl.Text, IconLbl.TextColor3, IconLbl.Font, IconLbl.TextSize, IconLbl.ZIndex = UDim2.fromScale(1, 1), 1, B.tag, Color3.new(1, 1, 1), Enum.Font.GothamBlack, 28, 122

local BrandLbl = Instance.new("TextLabel", SplashBg)
BrandLbl.AnchorPoint, BrandLbl.Position, BrandLbl.Size, BrandLbl.BackgroundTransparency = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 8), UDim2.fromOffset(380, 34), 1
BrandLbl.Text, BrandLbl.TextColor3, BrandLbl.Font, BrandLbl.TextSize, BrandLbl.ZIndex = B.name, Color3.new(1, 1, 1), Enum.Font.GothamBlack, 26, 121

local SubLbl = Instance.new("TextLabel", SplashBg)
SubLbl.AnchorPoint, SubLbl.Position, SubLbl.Size, SubLbl.BackgroundTransparency = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 34), UDim2.fromOffset(380, 20), 1
SubLbl.Text, SubLbl.TextColor3, SubLbl.Font, SubLbl.TextSize, SubLbl.ZIndex = B.sub, C.Glow, Enum.Font.GothamBold, 12, 121

local BarTrack = Instance.new("Frame", SplashBg)
BarTrack.AnchorPoint, BarTrack.Position, BarTrack.Size, BarTrack.BackgroundColor3, BarTrack.BorderSizePixel, BarTrack.ZIndex = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 65), UDim2.fromOffset(320, 7), Color3.fromRGB(35, 16, 22), 0, 121
Instance.new("UICorner", BarTrack).CornerRadius = UDim.new(1, 0)

local BarFill = Instance.new("Frame", BarTrack)
BarFill.Size, BarFill.BackgroundColor3, BarFill.BorderSizePixel, BarFill.ZIndex = UDim2.fromScale(0, 1), C.Blood, 0, 122
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

local PctLbl = Instance.new("TextLabel", SplashBg)
PctLbl.AnchorPoint, PctLbl.Position, PctLbl.Size, PctLbl.BackgroundTransparency = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 86), UDim2.fromOffset(320, 20), 1
PctLbl.Text, PctLbl.TextColor3, PctLbl.Font, PctLbl.TextSize, PctLbl.ZIndex = "Initializing Blood Kernel... 0%", Color3.fromRGB(220, 190, 200), Enum.Font.GothamSemibold, 11, 121

local Main = Instance.new("Frame", Gui)
Main.Size, Main.Position, Main.BackgroundColor3 = UDim2.fromOffset(720, 470), UDim2.new(0.5, -360, 0.5, -235), C.Bg
Main.Active, Main.Draggable, Main.Visible, Main.ZIndex = true, true, false, 10
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local MainSt = Instance.new("UIStroke", Main)
MainSt.Color, MainSt.Thickness = C.Blood, 1.6

local function makeSharpHorn(xOff, rot)
    local h = Instance.new("Frame", Main)
    h.Size, h.Position, h.BackgroundColor3, h.BorderSizePixel, h.Rotation, h.ZIndex = UDim2.fromOffset(14, 34), UDim2.new(0.5, xOff, 0, -24), C.Blood, 0, rot, 9
    Instance.new("UICorner", h).CornerRadius = UDim.new(0, 4)
    local tip = Instance.new("Frame", h)
    tip.Size, tip.Position, tip.BackgroundColor3, tip.BorderSizePixel, tip.Rotation, tip.ZIndex = UDim2.fromOffset(8, 22), UDim2.fromOffset(rot < 0 and -4 or 10, -14), C.Glow, 0, rot * 1.4, 9
    Instance.new("UICorner", tip).CornerRadius = UDim.new(0, 3)
end
makeSharpHorn(-115, -22)
makeSharpHorn(101, 22)

local TopCrest = Instance.new("TextLabel", Main)
TopCrest.AnchorPoint, TopCrest.Position, TopCrest.Size = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0, -14), UDim2.fromOffset(125, 24)
TopCrest.BackgroundColor3, TopCrest.Text, TopCrest.TextColor3, TopCrest.Font, TopCrest.TextSize, TopCrest.ZIndex = C.Top, "//  DEMON CORE  //", C.Glow, Enum.Font.GothamBlack, 10, 14
Instance.new("UICorner", TopCrest).CornerRadius = UDim.new(1, 0)
local CrestSt = Instance.new("UIStroke", TopCrest)
CrestSt.Color, CrestSt.Thickness = C.Blood, 1.4

local MiniBtn = Instance.new("TextButton", Gui)
MiniBtn.Size, MiniBtn.Position, MiniBtn.BackgroundColor3 = UDim2.fromOffset(50, 50), UDim2.new(0.03, 0, 0.45, 0), C.Top
MiniBtn.Text, MiniBtn.TextColor3, MiniBtn.Font, MiniBtn.TextSize = B.tag, C.Glow, Enum.Font.GothamBlack, 18
MiniBtn.Active, MiniBtn.Draggable, MiniBtn.Visible, MiniBtn.ZIndex = true, true, false, 50
Instance.new("UICorner", MiniBtn).CornerRadius = UDim.new(1, 0)
local MiniSt = Instance.new("UIStroke", MiniBtn)
MiniSt.Color, MiniSt.Thickness = C.Blood, 1.6

local KbBox = Instance.new("Frame", Gui)
KbBox.Size, KbBox.Position, KbBox.BackgroundColor3 = UDim2.fromOffset(195, 138), UDim2.new(1, -430, 0.03, 0), C.Top
KbBox.Active, KbBox.Draggable, KbBox.Visible, KbBox.ZIndex = true, true, false, 20
Instance.new("UICorner", KbBox).CornerRadius = UDim.new(0, 8)
local KbSt = Instance.new("UIStroke", KbBox)
KbSt.Color, KbSt.Thickness = C.Stroke, 1.3

local KbTitle = Instance.new("TextLabel", KbBox)
KbTitle.Size, KbTitle.Position, KbTitle.BackgroundTransparency = UDim2.new(1, -16, 0, 26), UDim2.fromOffset(10, 2), 1
KbTitle.Text, KbTitle.TextColor3, KbTitle.Font, KbTitle.TextSize, KbTitle.TextXAlignment, KbTitle.ZIndex = "[+]  ACTIVE KEYBINDS", Color3.new(1, 1, 1), Enum.Font.GothamBold, 11, Enum.TextXAlignment.Left, 21

local function addKbRow(txt, keyTxt, y)
    local r = Instance.new("TextLabel", KbBox)
    r.Size, r.Position, r.BackgroundTransparency = UDim2.new(1, -56, 0, 20), UDim2.fromOffset(10, y), 1
    r.Text, r.TextColor3, r.Font, r.TextSize, r.TextXAlignment, r.ZIndex = txt, C.SubText, Enum.Font.Gotham, 11, Enum.TextXAlignment.Left, 21
    local badge = Instance.new("TextLabel", KbBox)
    badge.Size, badge.Position, badge.BackgroundColor3 = UDim2.fromOffset(46, 18), UDim2.new(1, -54, 0, y + 1), C.Blood
    badge.Text, badge.TextColor3, badge.Font, badge.TextSize, badge.ZIndex = keyTxt, Color3.new(1, 1, 1), Enum.Font.GothamBold, 9, 21
    Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 4)
end
addKbRow("Menu Toggle", "INSERT", 30)
addKbRow("Flight Mode", "KEY E", 55)
addKbRow("Nuclear Strike", "KEY N", 80)
addKbRow("Shockwave", "KEY G", 105)

task.spawn(function()
    for p = 0, 100, 2 do
        BarFill.Size = UDim2.fromScale(p / 100, 1)
        PctLbl.Text = string.format("Initializing Blood Kernel... %d%%", p)
        task.wait(0.08)
    end
    task.wait(0.15)
    SplashBg:Destroy()
    Main.Visible = true
    KbBox.Visible = S.KeybindsBox
    notify(B.name, "Готово! [INSERT] скрыть • [N] Взрыв • [G] Волна")
end)

local Topbar = Instance.new("Frame", Main)
Topbar.Size, Topbar.BackgroundColor3, Topbar.BorderSizePixel, Topbar.ZIndex = UDim2.new(1, 0, 0, 42), C.Top, 0, 11
Instance.new("UICorner", Topbar).CornerRadius = UDim.new(0, 12)

local TopBrand = Instance.new("TextLabel", Topbar)
TopBrand.Size, TopBrand.Position, TopBrand.BackgroundTransparency = UDim2.new(0, 260, 1, 0), UDim2.fromOffset(14, 0), 1
TopBrand.Text, TopBrand.TextColor3, TopBrand.Font, TopBrand.TextSize, TopBrand.TextXAlignment, TopBrand.ZIndex = "[" .. B.tag .. "]  " .. B.name .. "  •  BLOOD", Color3.new(1, 1, 1), Enum.Font.GothamBlack, 13, Enum.TextXAlignment.Left, 12

local VipBadge = Instance.new("TextLabel", Topbar)
VipBadge.Size, VipBadge.Position, VipBadge.BackgroundColor3 = UDim2.fromOffset(64, 22), UDim2.new(1, -136, 0.5, -11), C.Blood
VipBadge.Text, VipBadge.TextColor3, VipBadge.Font, VipBadge.TextSize, VipBadge.ZIndex = "DEMON", Color3.new(1, 1, 1), Enum.Font.GothamBlack, 10, 12
Instance.new("UICorner", VipBadge).CornerRadius = UDim.new(0, 5)

local MinBtn = Instance.new("TextButton", Topbar)
MinBtn.Size, MinBtn.Position, MinBtn.BackgroundColor3 = UDim2.fromOffset(26, 26), UDim2.new(1, -64, 0.5, -13), C.Card
MinBtn.Text, MinBtn.TextColor3, MinBtn.Font, MinBtn.TextSize, MinBtn.ZIndex = "—", Color3.new(1, 1, 1), Enum.Font.GothamBold, 14, 12
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

local CloseBtn = Instance.new("TextButton", Topbar)
CloseBtn.Size, CloseBtn.Position, CloseBtn.BackgroundColor3 = UDim2.fromOffset(26, 26), UDim2.new(1, -32, 0.5, -13), C.Blood
CloseBtn.Text, CloseBtn.TextColor3, CloseBtn.Font, CloseBtn.TextSize, CloseBtn.ZIndex = "×", Color3.new(1, 1, 1), Enum.Font.GothamBold, 16, 12
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

MinBtn.MouseButton1Click:Connect(function() Main.Visible = false MiniBtn.Visible = true end)
MiniBtn.MouseButton1Click:Connect(function() MiniBtn.Visible = false Main.Visible = true end)
CloseBtn.MouseButton1Click:Connect(function()
    for _, c in ipairs(_G.BloodyHubConn) do pcall(function() c:Disconnect() end) end
    Gui:Destroy()
end)

local Sidebar = Instance.new("Frame", Main)
Sidebar.Size, Sidebar.Position, Sidebar.BackgroundColor3, Sidebar.BorderSizePixel, Sidebar.ZIndex = UDim2.new(0, 162, 1, -50), UDim2.fromOffset(8, 46), C.Side, 0, 11
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

-- Карточка профиля игрока внизу сайдбара (заполняет пустое место!)
local ProfCard = Instance.new("Frame", Sidebar)
ProfCard.Size, ProfCard.Position, ProfCard.BackgroundColor3, ProfCard.ZIndex = UDim2.new(0.9, 0, 0, 56), UDim2.new(0.05, 0, 1, -64), C.Card, 12
Instance.new("UICorner", ProfCard).CornerRadius = UDim.new(0, 8)
local ProfSt = Instance.new("UIStroke", ProfCard)
ProfSt.Color, ProfSt.Thickness = C.Stroke, 1

local AvaImg = Instance.new("ImageLabel", ProfCard)
AvaImg.Size, AvaImg.Position, AvaImg.BackgroundColor3, AvaImg.ZIndex = UDim2.fromOffset(36, 36), UDim2.fromOffset(8, 10), C.Bg, 13
Instance.new("UICorner", AvaImg).CornerRadius = UDim.new(1, 0)
pcall(function()
    AvaImg.Image = Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
end)

local ProfName = Instance.new("TextLabel", ProfCard)
ProfName.Size, ProfName.Position, ProfName.BackgroundTransparency = UDim2.new(1, -52, 0, 18), UDim2.fromOffset(50, 9), 1
ProfName.Text, ProfName.TextColor3, ProfName.Font, ProfName.TextSize, ProfName.TextXAlignment, ProfName.ZIndex = LP.Name, Color3.new(1, 1, 1), Enum.Font.GothamBold, 11, Enum.TextXAlignment.Left, 13

local ProfRank = Instance.new("TextLabel", ProfCard)
ProfRank.Size, ProfRank.Position, ProfRank.BackgroundTransparency = UDim2.new(1, -52, 0, 16), UDim2.fromOffset(50, 27), 1
ProfRank.Text, ProfRank.TextColor3, ProfRank.Font, ProfRank.TextSize, ProfRank.TextXAlignment, ProfRank.ZIndex = "STATUS: ACTIVE", C.Glow, Enum.Font.GothamBold, 9, Enum.TextXAlignment.Left, 13

local Pages, TabBtns = {}, {}
local function createTwoColTab(name, tag, order)
    local btn = Instance.new("TextButton", Sidebar)
    btn.Size, btn.Position = UDim2.new(0.9, 0, 0, 34), UDim2.new(0.05, 0, 0, 8 + (order - 1) * 38)
    btn.BackgroundColor3 = (order == 1) and C.Blood or C.Card
    btn.Text, btn.TextColor3, btn.Font, btn.TextSize, btn.TextXAlignment, btn.ZIndex = "  [" .. tag .. "]  " .. name, Color3.new(1, 1, 1), Enum.Font.GothamBold, 11, Enum.TextXAlignment.Left, 12
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

    local holder = Instance.new("Frame", Main)
    holder.Size, holder.Position, holder.BackgroundTransparency, holder.Visible, holder.ZIndex = UDim2.new(1, -184, 1, -54), UDim2.fromOffset(176, 48), 1, (order == 1), 11

    local leftCol = Instance.new("ScrollingFrame", holder)
    leftCol.Size, leftCol.BackgroundTransparency, leftCol.BorderSizePixel, leftCol.ScrollBarThickness, leftCol.CanvasSize, leftCol.ZIndex = UDim2.new(0.49, 0, 1, 0), 1, 0, 2, UDim2.fromOffset(0, 440), 11

    local rightCol = Instance.new("ScrollingFrame", holder)
    rightCol.Size, rightCol.Position, rightCol.BackgroundTransparency, rightCol.BorderSizePixel, rightCol.ScrollBarThickness, rightCol.CanvasSize, rightCol.ZIndex = UDim2.new(0.49, 0, 1, 0), UDim2.new(0.51, 0, 0, 0), 1, 0, 2, UDim2.fromOffset(0, 440), 11

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do p.holder.Visible = false end
        for _, b in pairs(TabBtns) do b.BackgroundColor3 = C.Card end
        holder.Visible = true
        btn.BackgroundColor3 = C.Blood
    end)

    Pages[name], TabBtns[name] = {holder = holder, left = leftCol, right = rightCol}, btn
    return leftCol, rightCol
end

local MoveL, MoveR   = createTwoColTab("Movement",  "MV", 1)
local NucL, NucR     = createTwoColTab("Nuclear",   "NC", 2)
local PlrL, PlrR     = createTwoColTab("Players",   "PL", 3)
local TrollL, TrollR = createTwoColTab("Troll/Fun", "TR", 4)
local TpL, TpR       = createTwoColTab("Teleports", "TP", 5)
local VisL, VisR     = createTwoColTab("Visuals",   "VS", 6)
local MiscL, MiscR   = createTwoColTab("World",     "WD", 7)

local function addSection(col, title, y)
    local lbl = Instance.new("TextLabel", col)
    lbl.Size, lbl.Position, lbl.BackgroundTransparency = UDim2.new(0.96, 0, 0, 22), UDim2.new(0.02, 0, 0, y), 1
    lbl.Text, lbl.TextColor3, lbl.Font, lbl.TextSize, lbl.TextXAlignment, lbl.ZIndex = "== " .. title:upper() .. " ==", C.Glow, Enum.Font.GothamBlack, 10, Enum.TextXAlignment.Left, 12
    return lbl
end

local function addSwitch(col, title, desc, y, init, cb)
    local card = Instance.new("TextButton", col)
    card.Size, card.Position, card.BackgroundColor3, card.Text, card.ZIndex = UDim2.new(0.96, 0, 0, 44), UDim2.new(0.02, 0, 0, y), C.Card, "", 12
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 7)
    local st = Instance.new("UIStroke", card)
    st.Color, st.Thickness = C.Stroke, 1

    local t1 = Instance.new("TextLabel", card)
    t1.Size, t1.Position, t1.BackgroundTransparency = UDim2.new(1, -56, 0, 17), UDim2.fromOffset(10, 6), 1
    t1.Text, t1.TextColor3, t1.Font, t1.TextSize, t1.TextXAlignment, t1.ZIndex = title, Color3.new(1, 1, 1), Enum.Font.GothamBold, 11, Enum.TextXAlignment.Left, 13

    local t2 = Instance.new("TextLabel", card)
    t2.Size, t2.Position, t2.BackgroundTransparency = UDim2.new(1, -56, 0, 14), UDim2.fromOffset(10, 23), 1
    t2.Text, t2.TextColor3, t2.Font, t2.TextSize, t2.TextXAlignment, t2.ZIndex = desc, C.SubText, Enum.Font.Gotham, 9, Enum.TextXAlignment.Left, 13

    local track = Instance.new("Frame", card)
    track.Size, track.Position, track.BackgroundColor3, track.ZIndex = UDim2.fromOffset(36, 18), UDim2.new(1, -44, 0.5, -9), init and C.Blood or Color3.fromRGB(52, 26, 34), 13
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", track)
    knob.Size, knob.Position, knob.BackgroundColor3, knob.ZIndex = UDim2.fromOffset(12, 12), init and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3), Color3.new(1, 1, 1), 14
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function setState(val)
        TweenService:Create(track, TweenInfo.new(0.16), {BackgroundColor3 = val and C.Blood or Color3.fromRGB(52, 26, 34)}):Play()
        TweenService:Create(knob, TweenInfo.new(0.16), {Position = val and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3)}):Play()
    end

    card.MouseButton1Click:Connect(function() setState(cb()) end)
    return card, setState
end

local function addBtn(col, title, y, cb)
    local b = Instance.new("TextButton", col)
    b.Size, b.Position, b.BackgroundColor3 = UDim2.new(0.96, 0, 0, 34), UDim2.new(0.02, 0, 0, y), Color3.fromRGB(40, 18, 26)
    b.Text, b.TextColor3, b.Font, b.TextSize, b.ZIndex = title, Color3.new(1, 1, 1), Enum.Font.GothamBold, 11, 12
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    local st = Instance.new("UIStroke", b)
    st.Color, st.Thickness = C.Blood, 1
    b.MouseButton1Click:Connect(function() cb(b) end)
    return b
end

local flyGyro, flyVel
local function setFly(state)
    S.Fly = state
    if flyGyro then flyGyro:Destroy() flyGyro = nil end
    if flyVel then flyVel:Destroy() flyVel = nil end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand = false end
    if not state or not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root or not hum then return end
    hum.PlatformStand = true
    flyGyro = Instance.new("BodyGyro", root)
    flyGyro.P, flyGyro.MaxTorque, flyGyro.CFrame = 9e4, Vector3.new(9e9, 9e9, 9e9), root.CFrame
    flyVel = Instance.new("BodyVelocity", root)
    flyVel.Velocity, flyVel.MaxForce = Vector3.new(0, 0.1, 0), Vector3.new(9e9, 9e9, 9e9)
    task.spawn(function()
        local cam = Workspace.CurrentCamera
        while S.Fly and char.Parent and flyVel and flyGyro do
            local dir = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0) end
            flyVel.Velocity = (dir.Magnitude > 0) and (dir.Unit * S.FlySpeed) or Vector3.new(0, 0.1, 0)
            flyGyro.CFrame = cam.CFrame
            task.wait()
        end
    end)
end

local function giveHammer(isBanHammer)
    local bp = LP:FindFirstChildOfClass("Backpack")
    local char = LP.Character
    if not bp or not char then return end
    local name = isBanHammer and "BanHammer [DEMON]" or "Blood WarHammer"
    if bp:FindFirstChild(name) then bp[name]:Destroy() end
    if char:FindFirstChild(name) then char[name]:Destroy() end

    local tool = Instance.new("Tool")
    tool.Name, tool.GripPos = name, Vector3.new(0, -1.4, 0)

    local handle = Instance.new("Part", tool)
    handle.Name, handle.Size, handle.Material, handle.Color, handle.CanCollide = "Handle", Vector3.new(0.45, 4.4, 0.45), Enum.Material.SmoothPlastic, Color3.fromRGB(25, 20, 25), false

    local head = Instance.new("Part", tool)
    head.Name = "HammerHead"
    head.Size = isBanHammer and Vector3.new(2.2, 2.2, 4.2) or Vector3.new(1.5, 1.5, 3.0)
    head.Material, head.Color, head.CanCollide = Enum.Material.Neon, isBanHammer and Color3.fromRGB(235, 30, 55) or Color3.fromRGB(190, 40, 60), false
    head.CFrame = handle.CFrame * CFrame.new(0, 2.1, 0)

    local weld = Instance.new("WeldConstraint", handle)
    weld.Part0, weld.Part1 = handle, head

    tool.Activated:Connect(function()
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local hitPos = root.Position + root.CFrame.LookVector * 6 - Vector3.new(0, 2.5, 0)
        local wave = Instance.new("Part", Workspace)
        wave.Shape, wave.Material, wave.Color = Enum.PartType.Cylinder, Enum.Material.Neon, head.Color
        wave.Anchored, wave.CanCollide, wave.Position, wave.Size, wave.Orientation = true, false, hitPos, Vector3.new(0.6, 4, 4), Vector3.new(0, 0, 90)
        TweenService:Create(wave, TweenInfo.new(0.45), {Size = Vector3.new(0.6, isBanHammer and 34 or 22, isBanHammer and 34 or 22), Transparency = 1}):Play()
        task.delay(0.5, function() if wave then wave:Destroy() end end)

        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local tr = p.Character.HumanoidRootPart
                if (tr.Position - hitPos).Magnitude <= (isBanHammer and 18 or 12) then
                    tr.AssemblyLinearVelocity = (tr.Position - root.Position).Unit * (isBanHammer and 160 or 95) + Vector3.new(0, 65, 0)
                end
            end
        end
    end)

    tool.Parent = bp
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then hum:EquipTool(tool) end
    notify("WEAPON", name .. " выдан! Жми ЛКМ для удара")
end

-- Отталкивающая ударная волна (Клавиша G)
local function triggerShockwave()
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local wave = Instance.new("Part", Workspace)
    wave.Shape, wave.Material, wave.Color = Enum.PartType.Cylinder, Enum.Material.Neon, C.Blood
    wave.Anchored, wave.CanCollide, wave.Position, wave.Size, wave.Orientation = true, false, root.Position - Vector3.new(0, 2.5, 0), Vector3.new(0.5, 6, 6), Vector3.new(0, 0, 90)
    TweenService:Create(wave, TweenInfo.new(0.5), {Size = Vector3.new(0.5, 55, 55), Transparency = 1}):Play()
    task.delay(0.55, function() if wave then wave:Destroy() end end)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local tr = p.Character.HumanoidRootPart
            if (tr.Position - root.Position).Magnitude <= 28 then
                tr.AssemblyLinearVelocity = (tr.Position - root.Position).Unit * 140 + Vector3.new(0, 55, 0)
            end
        end
    end
    notify("SHOCKWAVE", "Ударная волна выпущена!")
end

-- Красная молния
local function spawnRedLightning(centerPos)
    local p1 = centerPos + Vector3.new(math.random(-45, 45), 75, math.random(-45, 45))
    local p2 = Vector3.new(p1.X, centerPos.Y - 2, p1.Z)
    local bolt = Instance.new("Part", Workspace)
    bolt.Material, bolt.Color, bolt.Anchored, bolt.CanCollide = Enum.Material.Neon, C.Glow, true, false
    bolt.Size = Vector3.new(1.2, (p1 - p2).Magnitude, 1.2)
    bolt.CFrame = CFrame.new((p1 + p2) * 0.5)
    TweenService:Create(bolt, TweenInfo.new(0.35), {Transparency = 1, Size = Vector3.new(0.1, bolt.Size.Y, 0.1)}):Play()
    task.delay(0.38, function() if bolt then bolt:Destroy() end end)
end

local bhFolder, bhCore, bhDisk
local function setBlackHole(state)
    S.BlackHole = state
    if bhFolder then bhFolder:Destroy() bhFolder, bhCore, bhDisk = nil, nil, nil end
    if not state then return end
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local spawnPos = root.Position + root.CFrame.LookVector * 22 + Vector3.new(0, 6, 0)
    bhFolder = Instance.new("Folder", Workspace)
    bhCore = Instance.new("Part", bhFolder)
    bhCore.Shape, bhCore.Material, bhCore.Color, bhCore.Anchored, bhCore.CanCollide, bhCore.Position, bhCore.Size = Enum.PartType.Ball, Enum.Material.SmoothPlastic, Color3.new(0, 0, 0), true, false, spawnPos, Vector3.new(11, 11, 11)
    bhDisk = Instance.new("Part", bhFolder)
    bhDisk.Shape, bhDisk.Material, bhDisk.Color, bhDisk.Anchored, bhDisk.CanCollide, bhDisk.Position, bhDisk.Size, bhDisk.Orientation = Enum.PartType.Cylinder, Enum.Material.Neon, C.Blood, true, false, spawnPos, Vector3.new(0.5, 28, 28), Vector3.new(15, 0, 90)
    notify("BLACK HOLE", "3D Чёрная дыра создана перед тобой!")
end

local function triggerNuclearStrike(pos)
    notify("NUCLEAR STRIKE", "Детонация ядерной боеголовки!")
    local flash = Instance.new("Frame", Gui)
    flash.Size, flash.BackgroundColor3, flash.BackgroundTransparency, flash.ZIndex = UDim2.fromScale(1, 1), Color3.fromRGB(255, 60, 80), 0.25, 80
    TweenService:Create(flash, TweenInfo.new(1.1), {BackgroundTransparency = 1}):Play()
    task.delay(1.15, function() if flash then flash:Destroy() end end)

    local folder = Instance.new("Folder", Workspace)
    local core = Instance.new("Part", folder)
    core.Shape, core.Material, core.Color, core.Anchored, core.CanCollide, core.Position, core.Size = Enum.PartType.Ball, Enum.Material.Neon, Color3.fromRGB(255, 40, 60), true, false, pos, Vector3.new(4, 4, 4)
    local ring = Instance.new("Part", folder)
    ring.Shape, ring.Material, ring.Color, ring.Anchored, ring.CanCollide, ring.Position, ring.Size, ring.Orientation = Enum.PartType.Cylinder, Enum.Material.Neon, Color3.fromRGB(255, 110, 40), true, false, pos, Vector3.new(1, 8, 8), Vector3.new(0, 0, 90)
    local cap = Instance.new("Part", folder)
    cap.Shape, cap.Material, cap.Color, cap.Anchored, cap.CanCollide, cap.Position, cap.Size = Enum.PartType.Ball, Enum.Material.Neon, Color3.fromRGB(255, 75, 45), true, false, pos + Vector3.new(0, 38, 0), Vector3.new(34, 16, 34)

    TweenService:Create(core, TweenInfo.new(1.4), {Size = Vector3.new(85, 85, 85), Transparency = 1}):Play()
    TweenService:Create(ring, TweenInfo.new(1.6), {Size = Vector3.new(1, 140, 140), Transparency = 1}):Play()
    TweenService:Create(cap, TweenInfo.new(2.1), {Size = Vector3.new(55, 24, 55), Transparency = 1}):Play()
    task.delay(2.3, function() if folder then folder:Destroy() end end)
end

local function spawnMeteor(centerPos)
    local f = Instance.new("Folder", Workspace)
    local startPos = centerPos + Vector3.new(math.random(-65, 65), 95, math.random(-65, 65))
    local endPos = Vector3.new(startPos.X + math.random(-15, 15), centerPos.Y - 2, startPos.Z + math.random(-15, 15))
    local m = Instance.new("Part", f)
    m.Shape, m.Material, m.Color, m.Size, m.Anchored, m.CanCollide, m.Position = Enum.PartType.Ball, Enum.Material.Neon, Color3.fromRGB(255, 45, 65), Vector3.new(5, 5, 5), true, false, startPos
    local tw = TweenService:Create(m, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = endPos})
    tw:Play()
    tw.Completed:Connect(function()
        m.Size = Vector3.new(20, 20, 20)
        TweenService:Create(m, TweenInfo.new(0.35), {Transparency = 1, Size = Vector3.new(28, 28, 28)}):Play()
        task.delay(0.4, function() if f then f:Destroy() end end)
    end)
end

local function applyBodyMods(char)
    if not char then return end
    local head = char:FindFirstChild("Head")
    if head and head:IsA("BasePart") then
        head.Transparency = S.Headless and 1 or 0
        for _, d in ipairs(head:GetDescendants()) do
            if d:IsA("Decal") or d:IsA("Texture") then d.Transparency = S.Headless and 1 or 0 end
        end
    end
    for _, name in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg"}) do
        local p = char:FindFirstChild(name)
        if p and p:IsA("BasePart") then
            if S.Korblox then
                p.Transparency = (name == "RightUpperLeg" or name == "Right Leg") and 0 or 1
                if name == "RightUpperLeg" or name == "Right Leg" then
                    p.Color, p.Material = Color3.fromRGB(35, 45, 70), Enum.Material.Slate
                    local sp = p:FindFirstChild("KorbloxSpike") or Instance.new("SpecialMesh", p)
                    sp.Name, sp.MeshType, sp.MeshId, sp.TextureId = "KorbloxSpike", Enum.MeshType.FileMesh, "rbxassetid://902942093", "rbxassetid://902843398"
                end
            else
                p.Transparency = 0
                if p:FindFirstChild("KorbloxSpike") then p.KorbloxSpike:Destroy() end
            end
        end
    end
end

local function applySkinByUsername(nick)
    local char = LP.Character
    if not char then return end
    local clean = nick:gsub("@", ""):gsub("%s+", "")
    if clean == "" then return end
    notify("SKIN CHANGER", "Поиск @" .. clean .. "...")
    local okId, uid = pcall(function() return Players:GetUserIdFromNameAsync(clean) end)
    if not okId or not uid then notify("ОШИБКА", "Игрок @" .. clean .. " не найден") return end
    local okApp, app = pcall(function() return Players:GetCharacterAppearanceAsync(uid) end)
    if not okApp or not app then notify("ОШИБКА", "Не удалось загрузить скин") return end

    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("BodyColors") then obj:Destroy() end
    end
    for _, obj in ipairs(app:GetChildren()) do
        if obj:IsA("Accessory") then
            local acc = obj:Clone()
            local h = acc:FindFirstChild("Handle")
            local att = h and h:FindFirstChildOfClass("Attachment")
            acc.Parent = char
            if h and att then
                for _, p in ipairs(char:GetChildren()) do
                    local cAtt = p:IsA("BasePart") and p:FindFirstChild(att.Name)
                    if cAtt then
                        h.CFrame = cAtt.WorldCFrame * att.CFrame:Inverse()
                        local w = Instance.new("WeldConstraint", h)
                        w.Part0, w.Part1 = p, h
                        break
                    end
                end
            end
        elseif obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("BodyColors") then
            obj:Clone().Parent = char
        elseif obj:IsA("Decal") and obj.Name == "face" then
            local head = char:FindFirstChild("Head")
            if head and head:FindFirstChild("face") then head.face.Texture = obj.Texture end
        end
    end
    app:Destroy()
    applyBodyMods(char)
    notify("SKIN CHANGER", "Скин @" .. clean .. " надет!")
end
local CrossFolder = Instance.new("Folder", Gui)
local CrossDot = Instance.new("Frame", CrossFolder)
CrossDot.AnchorPoint, CrossDot.Position, CrossDot.Size, CrossDot.BorderSizePixel, CrossDot.ZIndex = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(3, 3), 0, 6
Instance.new("UICorner", CrossDot).CornerRadius = UDim.new(1, 0)

local function makeCross(ax, ay, px, py, sx, sy)
    local f = Instance.new("Frame", CrossFolder)
    f.AnchorPoint, f.Position, f.Size, f.BorderSizePixel, f.ZIndex = Vector2.new(ax, ay), UDim2.new(0.5, px, 0.5, py), UDim2.fromOffset(sx, sy), 0, 5
    return f
end
local CrossTop, CrossBot = makeCross(0.5, 1, 0, -5, 2, 7), makeCross(0.5, 0, 0, 5, 2, 7)
local CrossLeft, CrossRight = makeCross(1, 0.5, -5, 0, 7, 2), makeCross(0, 0.5, 5, 0, 7, 2)

local FovFrame = Instance.new("Frame", CrossFolder)
FovFrame.AnchorPoint, FovFrame.Position, FovFrame.Size, FovFrame.BackgroundTransparency, FovFrame.ZIndex = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(S.FOVRadius * 2, S.FOVRadius * 2), 1, 4
Instance.new("UICorner", FovFrame).CornerRadius = UDim.new(1, 0)
local FovStroke = Instance.new("UIStroke", FovFrame)
FovStroke.Thickness, FovStroke.Transparency = 1.5, 0.25

local function updateCenter()
    for _, p in ipairs({CrossDot, CrossTop, CrossBot, CrossLeft, CrossRight}) do p.Visible, p.BackgroundColor3 = S.Crosshair, C.Blood end
    FovFrame.Visible, FovFrame.Size, FovStroke.Color = S.FOV, UDim2.fromOffset(S.FOVRadius * 2, S.FOVRadius * 2), C.Blood
end
updateCenter()

local SnowFolder = Instance.new("Folder", Gui)
local Snowflakes, SnowChars = {}, {"+", "•", "▪", "*"}
for i = 1, 28 do
    local f = Instance.new("TextLabel", SnowFolder)
    f.BackgroundTransparency, f.Text, f.TextColor3 = 1, SnowChars[(i % #SnowChars) + 1], Color3.fromRGB(255, 150, 170)
    f.TextTransparency, f.Font, f.TextSize, f.Size, f.ZIndex = math.random(25, 55) / 100, Enum.Font.GothamBold, math.random(10, 15), UDim2.fromOffset(20, 20), 1
    table.insert(Snowflakes, {lbl = f, x = math.random(), y = math.random(), speed = math.random(8, 20) / 100, drift = math.random(10, 25) / 1000, phase = math.random() * 6.28})
end

local function updateTrail()
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local ex = root:FindFirstChild("BloodTrailObj")
    if not S.Trail then if ex then ex:Destroy() end return end
    if not ex then
        local a0 = Instance.new("Attachment", root) a0.Position = Vector3.new(0, 1.5, 0)
        local a1 = Instance.new("Attachment", root) a1.Position = Vector3.new(0, -1.5, 0)
        local tr = Instance.new("Trail", root)
        tr.Name, tr.Attachment0, tr.Attachment1, tr.Lifetime, tr.LightEmission, tr.FaceCamera = "BloodTrailObj", a0, a1, 0.55, 1, true
        tr.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1)})
        tr.Color = ColorSequence.new(C.Blood)
    end
end

local PlayerVisuals = {}
local function clearPlrV(plr)
    local v = PlayerVisuals[plr]
    if v then
        if v.hl then v.hl:Destroy() end
        if v.bb then v.bb:Destroy() end
        if v.line then v.line:Destroy() end
        PlayerVisuals[plr] = nil
    end
end

local function refreshPlayers()
    for _, plr in ipairs(Players:GetPlayers()) do
        local char = plr.Character
        local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head"))
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local enemy = (plr ~= LP) and (not S.TeamCheck or not plr.Team or not LP.Team or plr.Team ~= LP.Team)
        if char and root and enemy and (S.Chams or S.NamesHP or S.Tracers) then
            local v = PlayerVisuals[plr]
            if not v or v.char ~= char then
                clearPlrV(plr)
                local hl = Instance.new("Highlight", Store)
                hl.Adornee, hl.DepthMode = char, Enum.HighlightDepthMode.AlwaysOnTop
                hl.FillColor, hl.OutlineColor, hl.FillTransparency, hl.OutlineTransparency = C.Blood, Color3.new(1, 1, 1), 0.62, 0.1
                local bb = Instance.new("BillboardGui", Store)
                bb.Adornee, bb.Size, bb.StudsOffset, bb.AlwaysOnTop, bb.MaxDistance = root, UDim2.fromOffset(170, 32), Vector3.new(0, 3.2, 0), true, 2500
                local lbl = Instance.new("TextLabel", bb)
                lbl.Size, lbl.BackgroundTransparency, lbl.TextColor3, lbl.TextStrokeTransparency, lbl.Font, lbl.TextSize = UDim2.fromScale(1, 1), 1, Color3.new(1, 1, 1), 0.25, Enum.Font.GothamBold, 12
                local line = Instance.new("Frame", Gui)
                line.AnchorPoint, line.BackgroundColor3, line.BorderSizePixel, line.ZIndex, line.Visible = Vector2.new(0.5, 0.5), C.Blood, 0, 2, false
                PlayerVisuals[plr] = {char = char, root = root, hum = hum, hl = hl, bb = bb, lbl = lbl, line = line}
            else
                v.hl.Enabled, v.bb.Enabled = S.Chams, S.NamesHP
            end
        else
            clearPlrV(plr)
        end
    end
    for plr in pairs(PlayerVisuals) do if not plr.Parent then clearPlrV(plr) end end
end

addSection(MoveL, "Flight & Physics", 2)
local _, setFlyState = addSwitch(MoveL, "Flight Mode (Fly)", "Клавиша [E] • WASD + Space/Ctrl", 26, S.Fly, function() setFly(not S.Fly) return S.Fly end)
addBtn(MoveL, "Fly Speed: " .. S.FlySpeed, 74, function(b) S.FlySpeed = (S.FlySpeed >= 160) and 40 or (S.FlySpeed + 30) b.Text = "Fly Speed: " .. S.FlySpeed end)
addSwitch(MoveL, "Noclip", "Проход сквозь любые стены", 112, S.Noclip, function() S.Noclip = not S.Noclip return S.Noclip end)
addSwitch(MoveL, "Low Gravity", "Лунная гравитация для прыжков", 160, S.LowGrav, function() S.LowGrav = not S.LowGrav Workspace.Gravity = S.LowGrav and 45 or 196.2 return S.LowGrav end)
addSwitch(MoveL, "Anti-Void Protection", "Спасает при падении в бездну", 208, S.AntiVoid, function() S.AntiVoid = not S.AntiVoid return S.AntiVoid end)
addSwitch(MoveL, "Freeze in Air", "Фиксирует персонажа в воздухе", 256, S.FreezeSelf, function()
    S.FreezeSelf = not S.FreezeSelf
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if r then r.Anchored = S.FreezeSelf end
    return S.FreezeSelf
end)

addSection(MoveR, "Speed & Exploits", 2)
addSwitch(MoveR, "SpeedHack", "Ускоренный бег (" .. S.WalkSpeed .. ")", 26, S.Speed, function() S.Speed = not S.Speed local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") if h and not S.Speed then h.WalkSpeed = 16 end return S.Speed end)
addSwitch(MoveR, "High Jump (Супер-прыжок)", "Высота прыжка увеличена в 2.5 раза", 74, S.HighJump, function() S.HighJump = not S.HighJump local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") if h then h.UseJumpPower = true h.JumpPower = S.HighJump and 125 or 50 end return S.HighJump end)
addSwitch(MoveR, "Infinite Jump", "Бесконечные прыжки в воздухе", 122, S.InfJump, function() S.InfJump = not S.InfJump return S.InfJump end)
addSwitch(MoveR, "Auto BunnyHop", "Автопрыжки при зажатом пробеле", 170, S.BHop, function() S.BHop = not S.BHop return S.BHop end)
addSwitch(MoveR, "Wall Climb (Spider)", "Позволяет взбираться по стенам", 218, S.WallClimb, function() S.WallClimb = not S.WallClimb return S.WallClimb end)
addSwitch(MoveR, "Glitched Move", "Рывки с кровавыми призраками", 266, S.Glitched, function() S.Glitched = not S.Glitched return S.Glitched end)
addSwitch(MoveR, "SpinBot (Крутилка)", "Быстрое вращение персонажа", 314, S.SpinBot, function() S.SpinBot = not S.SpinBot return S.SpinBot end)

addSection(NucL, "Nuclear & Weapons", 2)
addBtn(NucL, "Launch Nuclear Strike [N]", 26, function() local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if r then triggerNuclearStrike(r.Position + r.CFrame.LookVector * 35) end end)
addBtn(NucL, "Shockwave Push [G]", 64, function() triggerShockwave() end)
addBtn(NucL, "Equip BanHammer (ЛКМ удар)", 102, function() giveHammer(true) end)
addBtn(NucL, "Equip WarHammer (Молоток)", 140, function() giveHammer(false) end)
addSwitch(NucL, "Meteor Rain (Метеориты)", "Кровавый метеоритный дождь", 178, S.MeteorRain, function() S.MeteorRain = not S.MeteorRain return S.MeteorRain end)
addSwitch(NucL, "Red Lightning Storm", "Удары красных молний вокруг", 226, S.Lightning, function() S.Lightning = not S.Lightning return S.Lightning end)
addSwitch(NucL, "Earthquake (Землетрясение)", "Сильная тряска камеры вокруг", 274, S.Earthquake, function() S.Earthquake = not S.Earthquake return S.Earthquake end)

addSection(NucR, "Apocalypse & Chaos", 2)
addSwitch(NucR, "3D Black Hole (Чёрная дыра)", "Видимая дыра с аккреционным диском", 26, S.BlackHole, function() setBlackHole(not S.BlackHole) return S.BlackHole end)
addSwitch(NucR, "Blood Sky & Fog", "Кровавое небо и багровый туман", 74, S.BloodSky, function() S.BloodSky = not S.BloodSky if not S.BloodSky then Lighting.FogColor, Lighting.FogEnd, Lighting.ClockTime = OrigLight.FogColor, OrigLight.FogEnd, OrigLight.ClockTime end return S.BloodSky end)
addSwitch(NucR, "Fling Aura (Раскрутка)", "Отбрасывает объекты при касании", 122, S.Fling, function() S.Fling = not S.Fling return S.Fling end)
addSwitch(NucR, "Orbiting Blood Spheres", "Вокруг тебя летают кровавые сферы", 170, S.OrbitSpheres, function() S.OrbitSpheres = not S.OrbitSpheres return S.OrbitSpheres end)
-- Вкладка 3: PLAYERS
addSection(PlrL, "Target Actions", 2)
addBtn(PlrL, "Target: Нажми для выбора", 26, function(b)
    local list = {}
    for _, p in ipairs(Players:GetPlayers()) do if p ~= LP then table.insert(list, p) end end
    if #list == 0 then b.Text = "Target: Нет игроков" S.SelectedPlr = nil return end
    local idx = 1
    for i, p in ipairs(list) do if p == S.SelectedPlr then idx = (i % #list) + 1 break end end
    S.SelectedPlr = list[idx]
    b.Text = "Target: " .. S.SelectedPlr.Name
end)
addBtn(PlrL, "Teleport to Target", 64, function()
    local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    local tRoot = S.SelectedPlr and S.SelectedPlr.Character and S.SelectedPlr.Character:FindFirstChild("HumanoidRootPart")
    if myRoot and tRoot then myRoot.CFrame = tRoot.CFrame * CFrame.new(0, 0, 3) notify("TELEPORT", "Телепорт к " .. S.SelectedPlr.Name) end
end)
addBtn(PlrL, "Target Fling (Выбить цель)", 102, function()
    local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    local tRoot = S.SelectedPlr and S.SelectedPlr.Character and S.SelectedPlr.Character:FindFirstChild("HumanoidRootPart")
    if not myRoot or not tRoot then notify("TARGET", "Сначала выбери игрока в Target") return end
    local oldPos = myRoot.CFrame
    notify("TARGET FLING", "Попытка выбить " .. S.SelectedPlr.Name)
    task.spawn(function()
        for i = 1, 25 do
            if myRoot and tRoot then myRoot.CFrame = tRoot.CFrame myRoot.AssemblyAngularVelocity = Vector3.new(0, 1500, 0) end
            task.wait(0.04)
        end
        if myRoot then myRoot.AssemblyAngularVelocity = Vector3.zero myRoot.CFrame = oldPos end
    end)
end)
addBtn(PlrL, "Copy Target Username", 140, function()
    if S.SelectedPlr and setclipboard then setclipboard(S.SelectedPlr.Name) notify("COPIED", "Ник скопирован: " .. S.SelectedPlr.Name) end
end)
addSwitch(PlrL, "Spectate Target", "Следить камерой за игроком", 178, S.Spectate, function()
    S.Spectate = not S.Spectate
    local cam = Workspace.CurrentCamera
    if not S.Spectate and cam and LP.Character then cam.CameraSubject = LP.Character:FindFirstChildOfClass("Humanoid") end
    return S.Spectate
end)
addSwitch(PlrL, "Attach Behind (Orbit)", "Прилипнуть за спину цели", 226, S.AttachBack, function() S.AttachBack = not S.AttachBack return S.AttachBack end)

addSection(PlrR, "Avatar & Mods", 2)
local nickBox = Instance.new("TextBox", PlrR)
nickBox.Size, nickBox.Position, nickBox.BackgroundColor3 = UDim2.new(0.96, 0, 0, 34), UDim2.new(0.02, 0, 0, 26), C.Card
nickBox.Text, nickBox.PlaceholderText, nickBox.TextColor3, nickBox.Font, nickBox.TextSize, nickBox.ZIndex = S.SkinNick, "@Username игрока...", Color3.new(1, 1, 1), Enum.Font.Gotham, 12, 12
Instance.new("UICorner", nickBox).CornerRadius = UDim.new(0, 7)

addBtn(PlrR, "Apply Skin (@Username)", 64, function() S.SkinNick = nickBox.Text applySkinByUsername(S.SkinNick) end)
addSwitch(PlrR, "Headless (Без головы)", "Делает голову невидимой", 104, S.Headless, function() S.Headless = not S.Headless applyBodyMods(LP.Character) return S.Headless end)
addSwitch(PlrR, "Korblox Leg", "Заменяет правую ногу на Korblox", 152, S.Korblox, function() S.Korblox = not S.Korblox applyBodyMods(LP.Character) return S.Korblox end)

-- Вкладка 4: TROLL / FUN
addSection(TrollL, "Character Fun", 2)
addSwitch(TrollL, "Ghost Mode (Полуневидимость)", "Делает персонажа призрачным", 26, S.GhostMode, function()
    S.GhostMode = not S.GhostMode
    if LP.Character then
        for _, p in ipairs(LP.Character:GetDescendants()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then p.Transparency = S.GhostMode and 0.65 or 0 end
        end
    end
    return S.GhostMode
end)
addSwitch(TrollL, "Rainbow Neon Body", "Переливающийся неоновый персонаж", 74, S.RainbowChar, function() S.RainbowChar = not S.RainbowChar return S.RainbowChar end)
addSwitch(TrollL, "Big Head (Огромная голова)", "Увеличивает размер головы (R15)", 122, S.BigHead, function()
    S.BigHead = not S.BigHead
    local head = LP.Character and LP.Character:FindFirstChild("Head")
    if head and head:FindFirstChild("HeadScale") then head.HeadScale.Value = S.BigHead and 2.5 or 1 end
    return S.BigHead
end)

addSection(TrollR, "Poses & Camera", 2)
addBtn(TrollR, "Sit / Air Sit (Сесть в воздухе)", 26, function()
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.Sit = not hum.Sit end
end)
addBtn(TrollR, "Ragdoll / Trip (Упасть)", 64, function()
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum:ChangeState(Enum.HumanoidStateType.FallingDown) end
end)
addBtn(TrollR, "Reset Character (Респавн)", 102, function()
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.Health = 0 end
end)

-- Вкладка 5: TELEPORTS
addSection(TpL, "Waypoints (Точки ТП)", 2)
addBtn(TpL, "Save Waypoint #1", 26, function()
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if r then S.WP1 = r.CFrame notify("WAYPOINT", "Точка #1 сохранена!") end
end)
addBtn(TpL, "Load Waypoint #1 (ТП)", 64, function()
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if r and S.WP1 then r.CFrame = S.WP1 notify("WAYPOINT", "Телепорт на Точку #1") end
end)
addBtn(TpL, "Save Waypoint #2", 102, function()
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if r then S.WP2 = r.CFrame notify("WAYPOINT", "Точка #2 сохранена!") end
end)
addBtn(TpL, "Load Waypoint #2 (ТП)", 140, function()
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if r and S.WP2 then r.CFrame = S.WP2 notify("WAYPOINT", "Телепорт на Точку #2") end
end)

addSection(TpR, "Quick Teleports", 2)
addBtn(TpR, "TP Up (+100 метров вверх)", 26, function()
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if r then r.CFrame = r.CFrame + Vector3.new(0, 100, 0) end
end)
addBtn(TpR, "TP Forward (+25м сквозь стену)", 64, function()
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if r then r.CFrame = r.CFrame + r.CFrame.LookVector * 25 end
end)
addBtn(TpR, "TP to Highest Point (На крышу)", 102, function()
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not r then return end
    local bestY, bestPos = -9999, nil
    for _, p in ipairs(Workspace:GetDescendants()) do
        if p:IsA("BasePart") and p.CanCollide and p.Position.Y > bestY and p.Position.Y < 2000 then
            bestY = p.Position.Y
            bestPos = p.Position + Vector3.new(0, p.Size.Y * 0.5 + 4, 0)
        end
    end
    if bestPos then r.CFrame = CFrame.new(bestPos) notify("TELEPORT", "Телепорт на самую высокую точку!") end
end)

-- Вкладка 6: VISUALS
addSection(VisL, "Player ESP", 2)
addSwitch(VisL, "Chams (Wallhack)", "Кровавая подсветка сквозь стены", 26, S.Chams, function() S.Chams = not S.Chams refreshPlayers() return S.Chams end)
addSwitch(VisL, "Names + HP + Dist", "Ник, здоровье и метры над головой", 74, S.NamesHP, function() S.NamesHP = not S.NamesHP refreshPlayers() return S.NamesHP end)
addSwitch(VisL, "Tracers (Линии)", "Линии от центра экрана к игрокам", 122, S.Tracers, function() S.Tracers = not S.Tracers return S.Tracers end)
addSwitch(VisL, "Team Check", "Игнорировать союзников", 170, S.TeamCheck, function() S.TeamCheck = not S.TeamCheck refreshPlayers() return S.TeamCheck end)

addSection(VisR, "Screen & Character", 2)
addSwitch(VisR, "Blood Trail", "Кровавый шлейф за персонажем", 26, S.Trail, function() S.Trail = not S.Trail updateTrail() return S.Trail end)
addSwitch(VisR, "Crosshair + FOV", "Прицел и круг в центре экрана", 74, S.Crosshair, function() S.Crosshair = not S.Crosshair S.FOV = S.Crosshair updateCenter() return S.Crosshair end)
addSwitch(VisR, "Blood Particles", "Падающие частицы поверх экрана", 122, S.Snow, function() S.Snow = not S.Snow return S.Snow end)
addSwitch(VisR, "Keybinds Widget", "Окно активных клавиш на экране", 170, S.KeybindsBox, function() S.KeybindsBox = not S.KeybindsBox KbBox.Visible = S.KeybindsBox return S.KeybindsBox end)

-- Вкладка 7: WORLD
addSection(MiscL, "Environment", 2)
addSwitch(MiscL, "Fullbright", "Яркий мир без темноты", 26, S.Fullbright, function()
    S.Fullbright = not S.Fullbright
    if not S.Fullbright then Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.Brightness, Lighting.GlobalShadows = OrigLight.Ambient, OrigLight.OutdoorAmbient, OrigLight.Brightness, OrigLight.GlobalShadows end
    return S.Fullbright
end)
addSwitch(MiscL, "No Fog (Без тумана)", "Убирает туман на карте", 74, S.NoFog, function() S.NoFog = not S.NoFog if not S.NoFog then Lighting.FogEnd = OrigLight.FogEnd end return S.NoFog end)
addSwitch(MiscL, "Wide Camera FOV", "Широкий угол обзора (105)", 122, S.WideFOV, function() S.WideFOV = not S.WideFOV local c = Workspace.CurrentCamera if c and not S.WideFOV then c.FieldOfView = 70 end return S.WideFOV end)

addSection(MiscR, "Utilities", 2)
addSwitch(MiscR, "Click TP (Ctrl + LMB)", "Телепорт по клику с зажатым Ctrl", 26, S.ClickTP, function() S.ClickTP = not S.ClickTP return S.ClickTP end)
addSwitch(MiscR, "Anti-AFK Protection", "Защита от кика за АФК", 74, S.AntiAFK, function() S.AntiAFK = not S.AntiAFK return S.AntiAFK end)
addBtn(MiscR, "Rejoin Current Server", 126, function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
table.insert(_G.BloodyHubConn, RunService.Stepped:Connect(function()
    if not S.Noclip then return end
    local char = LP.Character
    if char then for _, p in ipairs(char:GetDescendants()) do if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end end end
end))

table.insert(_G.BloodyHubConn, UIS.JumpRequest:Connect(function()
    if S.InfJump and not S.Fly then
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end))

local lastGlitch = 0
local function spawnGhost(char)
    local f = Instance.new("Folder", Workspace)
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.Transparency < 1 then
            local c = Instance.new("Part", f)
            c.Size, c.CFrame = part.Size, part.CFrame * CFrame.new(math.random(-5, 5) / 10, 0, math.random(-5, 5) / 10)
            c.Anchored, c.CanCollide, c.CanQuery, c.CanTouch, c.Material, c.Color, c.Transparency = true, false, false, false, Enum.Material.Neon, C.Blood, 0.45
            TweenService:Create(c, TweenInfo.new(0.25), {Transparency = 1}):Play()
        end
    end
    task.delay(0.28, function() if f then f:Destroy() end end)
end

table.insert(_G.BloodyHubConn, Mouse.Button1Down:Connect(function()
    if S.ClickTP and UIS:IsKeyDown(Enum.KeyCode.LeftControl) and Mouse.Hit then
        local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if root then root.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0)) end
    end
end))

table.insert(_G.BloodyHubConn, LP.Idled:Connect(function()
    if S.AntiAFK then local vu = game:GetService("VirtualUser") vu:CaptureController() vu:ClickButton2(Vector2.new()) end
end))

table.insert(_G.BloodyHubConn, UIS.InputBegan:Connect(function(i, gp)
    if gp then return end
    if i.KeyCode == Enum.KeyCode.Insert or i.KeyCode == Enum.KeyCode.RightShift then
        if Main.Visible then Main.Visible = false MiniBtn.Visible = true else MiniBtn.Visible = false Main.Visible = true end
    elseif i.KeyCode == Enum.KeyCode.E then
        setFly(not S.Fly) setFlyState(S.Fly) notify("FLIGHT", S.Fly and "Полёт включён" or "Полёт выключен")
    elseif i.KeyCode == Enum.KeyCode.N then
        local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if root then triggerNuclearStrike(root.Position + root.CFrame.LookVector * 35) end
    elseif i.KeyCode == Enum.KeyCode.G then
        triggerShockwave()
    end
end))

local lastMeteor, lastBolt, bhPartsCache, lastBhScan, orbitParts = 0, 0, {}, 0, {}
table.insert(_G.BloodyHubConn, RunService.RenderStepped:Connect(function(dt)
    local cam = Workspace.CurrentCamera
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")

    if S.Speed and hum and not S.Fly then hum.WalkSpeed = S.WalkSpeed end
    if S.WideFOV and cam then cam.FieldOfView = 105 end
    if S.BHop and hum and not S.Fly and UIS:IsKeyDown(Enum.KeyCode.Space) and hum.FloorMaterial ~= Enum.Material.Air then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
    if S.WallClimb and root and hum and UIS:IsKeyDown(Enum.KeyCode.W) then
        local ray = Workspace:Raycast(root.Position, root.CFrame.LookVector * 2.5)
        if ray then root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 32, root.AssemblyLinearVelocity.Z) end
    end
    if S.AntiVoid and root then
        if root.Position.Y > -40 then S.LastSafeCF = root.CFrame
        elseif root.Position.Y < -120 and S.LastSafeCF then root.CFrame = S.LastSafeCF + Vector3.new(0, 10, 0) notify("ANTI-VOID", "Спасён от падения в бездну!") end
    end
    if S.RainbowChar and char then
        local hue = (tick() * 0.4) % 1
        for _, p in ipairs(char:GetChildren()) do if p:IsA("BasePart") then p.Color = Color3.fromHSV(hue, 0.85, 1) end end
    end
    if (S.SpinBot or S.Fling) and root and not S.Fly then
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(S.Fling and 55 or 28), 0)
        if S.Fling then root.AssemblyAngularVelocity = Vector3.new(0, 950, 0) end
    end
    if S.Glitched and hum and root and hum.MoveDirection.Magnitude > 0 and (tick() - lastGlitch >= 0.085) then
        lastGlitch = tick()
        root.CFrame = root.CFrame + (hum.MoveDirection.Unit * 1.4) + (root.CFrame.RightVector * (math.random(-8, 8) / 10))
        spawnGhost(char)
    end
    if S.MeteorRain and root and (tick() - lastMeteor >= 0.25) then lastMeteor = tick() spawnMeteor(root.Position) end
    if S.Lightning and root and (tick() - lastBolt >= 0.45) then lastBolt = tick() spawnRedLightning(root.Position) end
    if S.Earthquake and hum then
        hum.CameraOffset = Vector3.new(math.random(-8, 8) / 10, math.random(-8, 8) / 10, math.random(-8, 8) / 10)
    elseif hum and hum.CameraOffset ~= Vector3.zero then
        hum.CameraOffset = Vector3.zero
    end

    if S.OrbitSpheres and root then
        if #orbitParts == 0 then
            for i = 1, 4 do
                local p = Instance.new("Part", Workspace)
                p.Shape, p.Material, p.Color, p.Size, p.Anchored, p.CanCollide = Enum.PartType.Ball, Enum.Material.Neon, C.Blood, Vector3.new(1.2, 1.2, 1.2), true, false
                table.insert(orbitParts, p)
            end
        end
        for idx, p in ipairs(orbitParts) do
            local ang = tick() * 3 + (idx * math.pi * 0.5)
            p.Position = root.Position + Vector3.new(math.cos(ang) * 5, 1.5, math.sin(ang) * 5)
        end
    elseif #orbitParts > 0 then
        for _, p in ipairs(orbitParts) do p:Destroy() end
        orbitParts = {}
    end

    if S.BlackHole and bhCore and bhDisk then
        bhDisk.CFrame = bhDisk.CFrame * CFrame.Angles(0.08, 0, 0)
        if tick() - lastBhScan >= 1.0 then
            lastBhScan = tick()
            bhPartsCache = {}
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("BasePart") and not obj.Anchored and (not char or not obj:IsDescendantOf(char)) and (obj.Position - bhCore.Position).Magnitude < 65 then
                    table.insert(bhPartsCache, obj)
                    if #bhPartsCache >= 40 then break end
                end
            end
        end
        for _, obj in ipairs(bhPartsCache) do
            if obj and obj.Parent and not obj.Anchored then
                local diff = bhCore.Position - obj.Position
                if diff.Magnitude > 3 then obj.AssemblyLinearVelocity = diff.Unit * 55 + Vector3.new(-diff.Z, 0, diff.X).Unit * 25 end
            end
        end
    end

    if S.BloodSky then Lighting.FogColor, Lighting.FogEnd, Lighting.ClockTime = Color3.fromRGB(120, 12, 24), 220, 0 end
    if S.Spectate and cam and S.SelectedPlr and S.SelectedPlr.Character then
        local tHum = S.SelectedPlr.Character:FindFirstChildOfClass("Humanoid")
        if tHum then cam.CameraSubject = tHum end
    end
    if S.AttachBack and root and S.SelectedPlr and S.SelectedPlr.Character then
        local tRoot = S.SelectedPlr.Character:FindFirstChild("HumanoidRootPart")
        if tRoot then root.CFrame = tRoot.CFrame * CFrame.new(0, 0, 2.5) end
    end
    if S.Fullbright then Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.Brightness, Lighting.GlobalShadows = Color3.fromRGB(190, 200, 215), Color3.fromRGB(190, 200, 215), 2, false end
    if S.NoFog and not S.BloodSky then Lighting.FogEnd = 100000 end

    if cam then
        local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
        for _, v in pairs(PlayerVisuals) do
            if v.root and v.root.Parent then
                if S.NamesHP and v.lbl then
                    local dist = math.floor((v.root.Position - cam.CFrame.Position).Magnitude * 0.28)
                    local hp = v.hum and math.floor(v.hum.Health) or 100
                    v.lbl.Text = string.format("%s [%d HP] • %dм", v.char.Name, hp, dist)
                end
                if S.Tracers and v.line then
                    local pos2D = cam:WorldToViewportPoint(v.root.Position)
                    if pos2D.Z > 0 then
                        local target = Vector2.new(pos2D.X, pos2D.Y)
                        local diff, mid = target - center, (center + target) * 0.5
                        v.line.Visible, v.line.Position, v.line.Size, v.line.Rotation = true, UDim2.fromOffset(mid.X, mid.Y), UDim2.fromOffset(diff.Magnitude, 1.5), math.deg(math.atan2(diff.Y, diff.X))
                    else
                        v.line.Visible = false
                    end
                elseif v.line then
                    v.line.Visible = false
                end
            end
        end
    end

    local t = tick()
    for _, sf in ipairs(Snowflakes) do
        sf.lbl.Visible = S.Snow
        if S.Snow then
            sf.y += sf.speed * dt
            if sf.y > 1.03 then sf.y = -0.03 sf.x = math.random() end
            sf.lbl.Position = UDim2.fromScale(sf.x + math.sin(t * 1.5 + sf.phase) * sf.drift, sf.y)
        end
    end
end))

task.spawn(function()
    while Gui.Parent do
        refreshPlayers()
        updateTrail()
        task.wait(0.6)
    end
end)

refreshPlayers()
updateTrail()
