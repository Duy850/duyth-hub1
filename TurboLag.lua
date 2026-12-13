--[[
    TURBO LAG  |  by duyth_1 (TikTok)
    Menu giam lag sieu manh (toi uu cho Blox Fruits) + tien ich.
    - Bam logo avatar de mo/dong menu (PC: RightShift)
    - LOGO_URL: (tuy chon) link anh .png raw tren GitHub de dung logo rieng.
]]

local LOGO_URL = ""

local __ok, __err = xpcall(function()

------------------------------------------------------------
-- Dich vu
------------------------------------------------------------
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Stats, VirtualUser
pcall(function() Stats = game:GetService("Stats") end)
pcall(function() VirtualUser = game:GetService("VirtualUser") end)

local lp = Players.LocalPlayer
local alive = true

------------------------------------------------------------
-- Cau hinh luu (neu executor ho tro writefile)
------------------------------------------------------------
local cfgFile = "TurboLag.json"
local cfg = { accent = 1, autoLevel = 0, fpsCap = 120, scale = 100, anim = true }
pcall(function()
    if isfile and readfile and isfile(cfgFile) then
        local d = HttpService:JSONDecode(readfile(cfgFile))
        for k, v in pairs(d) do
            if cfg[k] ~= nil then cfg[k] = v end
        end
    end
end)
local saveToken = 0
local function saveSoon()
    saveToken = saveToken + 1
    local id = saveToken
    task.delay(1, function()
        if id ~= saveToken then return end
        pcall(function()
            if writefile then writefile(cfgFile, HttpService:JSONEncode(cfg)) end
        end)
    end)
end

------------------------------------------------------------
-- ScreenGui
------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "TurboLag"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() gui.DisplayOrder = 999 end)

local okParent = pcall(function()
    gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
end)
if not okParent or not gui.Parent then
    gui.Parent = lp:WaitForChild("PlayerGui")
end
pcall(function()
    for _, c in ipairs(gui.Parent:GetChildren()) do
        if c.Name == "TurboLag" and c ~= gui then c:Destroy() end
    end
end)

------------------------------------------------------------
-- Theme / tien ich
------------------------------------------------------------
local palette = {
    Color3.fromRGB(255, 60, 90), Color3.fromRGB(60, 140, 255),
    Color3.fromRGB(60, 220, 120), Color3.fromRGB(160, 90, 255),
    Color3.fromRGB(255, 150, 50), Color3.fromRGB(50, 220, 230),
    Color3.fromRGB(255, 215, 60), Color3.fromRGB(255, 110, 200),
}
local theme = {
    accent = palette[cfg.accent] or palette[1],
    bg = Color3.fromRGB(20, 20, 25),
    text = Color3.fromRGB(240, 240, 245),
    sub = Color3.fromRGB(150, 150, 162),
    glass = 0.08,
}
local WHITE = Color3.new(1, 1, 1)
local OFFCOL = Color3.fromRGB(85, 85, 95)

local conns = {}
local function track(c)
    if c then conns[#conns + 1] = c end
    return c
end

local refreshers = {}
local function refreshAll()
    for _, r in ipairs(refreshers) do pcall(r) end
end
local function acc(obj, prop)
    obj[prop] = theme.accent
    table.insert(refreshers, function() obj[prop] = theme.accent end)
end

local function make(class, props, kids)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    for _, c in ipairs(kids or {}) do c.Parent = o end
    return o
end
local function corner(r)
    return make("UICorner", { CornerRadius = UDim.new(0, r) })
end
local function round()
    return make("UICorner", { CornerRadius = UDim.new(1, 0) })
end

-- Tween an toan (tat animation -> dat thang gia tri)
local function tw(obj, dur, props, style, dir)
    if not cfg.anim or dur <= 0 then
        for k, v in pairs(props) do pcall(function() obj[k] = v end) end
        return nil
    end
    local ok, t = pcall(function()
        local t = TweenService:Create(obj, TweenInfo.new(dur,
            style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
        t:Play()
        return t
    end)
    return ok and t or nil
end

-- Gradient mau chu dao (co the quay)
local spinTweens = {}
local function accentSeq()
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, theme.accent),
        ColorSequenceKeypoint.new(0.5, WHITE),
        ColorSequenceKeypoint.new(1, theme.accent),
    })
end
local function addGradient(parent, spin)
    local g = make("UIGradient", { Color = accentSeq(), Parent = parent })
    table.insert(refreshers, function() g.Color = accentSeq() end)
    if spin then
        pcall(function()
            local t = TweenService:Create(g, TweenInfo.new(3, Enum.EasingStyle.Linear,
                Enum.EasingDirection.Out, -1), { Rotation = 360 })
            t:Play()
            spinTweens[#spinTweens + 1] = t
        end)
    end
    return g
end

------------------------------------------------------------
-- Thong bao (truot tu tren xuong)
------------------------------------------------------------
local toast = make("TextLabel", {
    Size = UDim2.new(0, 260, 0, 30),
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, -40),
    BackgroundColor3 = theme.bg,
    BackgroundTransparency = 0.05,
    TextColor3 = theme.text,
    Font = Enum.Font.GothamMedium,
    TextSize = 12,
    Text = "",
    ZIndex = 60,
    Parent = gui,
}, { corner(9) })
local toastStroke = make("UIStroke", { Thickness = 1.3, Color = WHITE, Parent = toast })
addGradient(toastStroke, false)

local toastId = 0
local function notify(msg)
    toastId = toastId + 1
    local id = toastId
    toast.Text = tostring(msg)
    tw(toast, 0.25, { Position = UDim2.new(0.5, 0, 0, 12) }, Enum.EasingStyle.Back)
    task.delay(2.4, function()
        if id == toastId then
            tw(toast, 0.2, { Position = UDim2.new(0.5, 0, 0, -40) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        end
    end)
end

------------------------------------------------------------
-- Logo / avatar
------------------------------------------------------------
local avatar = ""
pcall(function()
    avatar = Players:GetUserThumbnailAsync(
        lp.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size420x420
    )
end)
local logo = avatar
if LOGO_URL ~= "" and writefile and getcustomasset then
    local ok, res = pcall(function()
        writefile("TurboLag_logo.png", game:HttpGet(LOGO_URL))
        return getcustomasset("TurboLag_logo.png")
    end)
    if ok and res and res ~= "" then logo = res end
end

------------------------------------------------------------
-- Keo tha
------------------------------------------------------------
local function makeDraggable(handle, target)
    local info = { moved = false }
    local dragging, dragStart, startPos = false, nil, nil

    track(handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            info.moved = false
            dragStart = i.Position
            startPos = target.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end))
    track(UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
            or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - dragStart
            if d.Magnitude > 6 then info.moved = true end
            target.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y
            )
        end
    end))
    return info
end

------------------------------------------------------------
-- Cua so chinh (kinh mo, CanvasGroup de mo dan)
------------------------------------------------------------
local dims = { 460, 310 }
local winOk, main = pcall(Instance.new, "CanvasGroup")
if not winOk or not main then main = Instance.new("Frame") end
local isCG = (main.ClassName == "CanvasGroup")
main.Name = "Main"
main.Size = UDim2.new(0, dims[1], 0, dims[2])
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.BackgroundColor3 = theme.bg
main.BackgroundTransparency = theme.glass
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Visible = false
main.Parent = gui
corner(12).Parent = main
local mainScale = make("UIScale", { Scale = 1, Parent = main })
local mainStroke = make("UIStroke", { Thickness = 1.6, Color = WHITE, Transparency = 0.15, Parent = main })
addGradient(mainStroke, true)

-- Thanh tieu de
local topbar = make("Frame", {
    Size = UDim2.new(1, 0, 0, 34),
    BackgroundTransparency = 1,
    Parent = main,
})
makeDraggable(topbar, main)

local titleLbl = make("TextLabel", {
    Size = UDim2.new(0, 100, 1, 0),
    Position = UDim2.new(0, 14, 0, 0),
    BackgroundTransparency = 1,
    Text = "TURBO LAG",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBlack,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = topbar,
})
addGradient(titleLbl, true)
make("TextLabel", {
    Size = UDim2.new(1, -240, 1, 0),
    Position = UDim2.new(0, 114, 0, 0),
    BackgroundTransparency = 1,
    Text = "by duyth_1 (TikTok)",
    TextColor3 = theme.sub,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = topbar,
})

local function winBtn(xOff)
    return make("TextButton", {
        Size = UDim2.new(0, 28, 0, 24),
        Position = UDim2.new(1, xOff, 0, 5),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Parent = topbar,
    }, { corner(6) })
end
local btnMin = winBtn(-96)
local btnMax = winBtn(-66)
local btnClose = winBtn(-36)
for _, b in ipairs({ btnMin, btnMax, btnClose }) do
    b.MouseEnter:Connect(function() tw(b, 0.12, { BackgroundTransparency = 0.88 }) end)
    b.MouseLeave:Connect(function() tw(b, 0.12, { BackgroundTransparency = 1 }) end)
end
make("Frame", {
    Size = UDim2.new(0, 10, 0, 2),
    Position = UDim2.new(0.5, -5, 0.5, 0),
    BackgroundColor3 = theme.sub,
    BorderSizePixel = 0,
    Parent = btnMin,
})
make("Frame", {
    Size = UDim2.new(0, 10, 0, 10),
    Position = UDim2.new(0.5, -5, 0.5, -5),
    BackgroundTransparency = 1,
    Parent = btnMax,
}, { make("UIStroke", { Color = theme.sub, Thickness = 1.3 }) })
make("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "X",
    TextColor3 = theme.sub,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    Parent = btnClose,
})

local body = make("Frame", {
    Size = UDim2.new(1, 0, 1, -34),
    Position = UDim2.new(0, 0, 0, 34),
    BackgroundTransparency = 1,
    Parent = main,
})

------------------------------------------------------------
-- Thanh ben
------------------------------------------------------------
local sidebar = make("Frame", {
    Size = UDim2.new(0, 122, 1, -10),
    Position = UDim2.new(0, 8, 0, 2),
    BackgroundTransparency = 1,
    Parent = body,
})
local profile = make("Frame", {
    Size = UDim2.new(1, 0, 0, 46),
    BackgroundColor3 = WHITE,
    BackgroundTransparency = 0.94,
    BorderSizePixel = 0,
    Parent = sidebar,
}, { corner(9) })
local avImg = make("ImageLabel", {
    Size = UDim2.new(0, 34, 0, 34),
    Position = UDim2.new(0, 6, 0.5, -17),
    BackgroundColor3 = Color3.fromRGB(40, 40, 48),
    Image = logo,
    ScaleType = Enum.ScaleType.Crop,
    BorderSizePixel = 0,
    Parent = profile,
}, { corner(9) })
local avStroke = make("UIStroke", { Thickness = 1.6, Color = WHITE, Parent = avImg })
addGradient(avStroke, true)
make("TextLabel", {
    Size = UDim2.new(1, -48, 0, 16),
    Position = UDim2.new(0, 46, 0, 8),
    BackgroundTransparency = 1,
    Text = lp.DisplayName,
    TextColor3 = theme.text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = profile,
})
local vip = make("TextLabel", {
    Size = UDim2.new(1, -48, 0, 14),
    Position = UDim2.new(0, 46, 0, 24),
    BackgroundTransparency = 1,
    Text = "VIP",
    Font = Enum.Font.GothamBlack,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = profile,
})
acc(vip, "TextColor3")

local tabsList = make("Frame", {
    Size = UDim2.new(1, 0, 0, 170),
    Position = UDim2.new(0, 0, 0, 54),
    BackgroundTransparency = 1,
    Parent = sidebar,
}, { make("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }) })

make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 28),
    Position = UDim2.new(0, 0, 1, -30),
    BackgroundTransparency = 1,
    Text = "Turbo Lag\nby duyth_1 (TikTok)",
    TextColor3 = theme.sub,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    Parent = sidebar,
})

------------------------------------------------------------
-- Noi dung + tab
------------------------------------------------------------
local content = make("Frame", {
    Size = UDim2.new(1, -148, 1, -10),
    Position = UDim2.new(0, 140, 0, 2),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    Parent = body,
})
local header = make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = theme.text,
    Font = Enum.Font.GothamBold,
    TextSize = 20,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = content,
})

local currentTab = "Turbo"
local tabPages = {}
local function staggerIn(page)
    local n = 0
    for _, c in ipairs(page:GetChildren()) do
        if c:IsA("Frame") then
            n = n + 1
            if n > 14 then break end
            local target = c.BackgroundTransparency
            c.BackgroundTransparency = 1
            task.delay(n * 0.025, function()
                if c and c.Parent then tw(c, 0.25, { BackgroundTransparency = target }) end
            end)
        end
    end
end

local function addTab(name)
    local page = make("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, -34),
        Position = UDim2.new(0, 0, 0, 34),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
        Parent = content,
    }, {
        make("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
        make("UIPadding", { PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 8) }),
    })
    tabPages[name] = page

    local btn = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Parent = tabsList,
    }, { corner(8) })
    local ind = make("Frame", {
        Size = UDim2.new(0, 3, 0, 14),
        Position = UDim2.new(0, 4, 0.5, -7),
        BorderSizePixel = 0,
        Visible = false,
        Parent = btn,
    }, { corner(2) })
    acc(ind, "BackgroundColor3")
    local lbl = make("TextLabel", {
        Size = UDim2.new(1, -18, 1, 0),
        Position = UDim2.new(0, 16, 0, 0),
        BackgroundTransparency = 1,
        Text = name,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = btn,
    })

    local function render()
        local active = (currentTab == name)
        btn.BackgroundTransparency = active and 0.92 or 1
        ind.Visible = active
        lbl.TextColor3 = active and theme.text or theme.sub
        page.Visible = active
        if active then header.Text = name end
    end
    table.insert(refreshers, render)

    btn.MouseButton1Click:Connect(function()
        if currentTab == name then return end
        currentTab = name
        refreshAll()
        page.Position = UDim2.new(0, 20, 0, 34)
        tw(page, 0.28, { Position = UDim2.new(0, 0, 0, 34) }, Enum.EasingStyle.Quint)
        header.TextTransparency = 1
        tw(header, 0.25, { TextTransparency = 0 })
        staggerIn(page)
    end)
    return page
end

------------------------------------------------------------
-- Thanh phan UI
------------------------------------------------------------
local function card(page, h)
    return make("Frame", {
        Size = UDim2.new(1, 0, 0, h),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 0.94,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Parent = page,
    }, { corner(9) })
end

local function labels(parent, title, sub, rightPad)
    make("TextLabel", {
        Size = UDim2.new(1, -rightPad, 0, 16),
        Position = UDim2.new(0, 12, 0, 8),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = theme.text,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = parent,
    })
    if sub and sub ~= "" then
        make("TextLabel", {
            Size = UDim2.new(1, -rightPad, 0, 14),
            Position = UDim2.new(0, 12, 0, 25),
            BackgroundTransparency = 1,
            Text = sub,
            TextColor3 = theme.sub,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = parent,
        })
    end
end

local function Header(page, text)
    local l = make("TextLabel", {
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = page,
    })
    acc(l, "TextColor3")
end

local function Toggle(page, title, sub, default, cb)
    local state = default or false
    local c = card(page, 46)
    labels(c, title, sub, 64)
    local hit = make("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Parent = c,
    })
    local sw = make("TextButton", {
        Size = UDim2.new(0, 38, 0, 20),
        Position = UDim2.new(1, -50, 0.5, -10),
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        Parent = c,
    }, { round() })
    local knob = make("Frame", {
        Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(0, 3, 0.5, -7),
        BackgroundColor3 = WHITE,
        BorderSizePixel = 0,
        Parent = sw,
    }, { round() })
    local function render(animate)
        local col = state and theme.accent or OFFCOL
        local pos = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
        if animate then
            tw(sw, 0.15, { BackgroundColor3 = col })
            tw(knob, 0.2, { Position = pos }, Enum.EasingStyle.Back)
        else
            sw.BackgroundColor3 = col
            knob.Position = pos
        end
    end
    table.insert(refreshers, function() render(false) end)
    local function flip()
        state = not state
        render(true)
        task.spawn(cb, state)
    end
    hit.MouseButton1Click:Connect(flip)
    sw.MouseButton1Click:Connect(flip)
    render(false)
end

local function Slider(page, title, sub, min, max, default, cb)
    local c = card(page, 62)
    labels(c, title, sub, 80)
    local val = make("TextLabel", {
        Size = UDim2.new(0, 60, 0, 16),
        Position = UDim2.new(1, -72, 0, 8),
        BackgroundTransparency = 1,
        Text = tostring(default),
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = c,
    })
    acc(val, "TextColor3")
    local hit = make("TextButton", {
        Size = UDim2.new(1, -24, 0, 22),
        Position = UDim2.new(0, 12, 0, 38),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Parent = c,
    })
    local bar = make("Frame", {
        Size = UDim2.new(1, 0, 0, 5),
        Position = UDim2.new(0, 0, 0.5, -2),
        BackgroundColor3 = OFFCOL,
        BorderSizePixel = 0,
        Parent = hit,
    }, { round() })
    local a0 = (default - min) / (max - min)
    local fill = make("Frame", {
        Size = UDim2.new(a0, 0, 1, 0),
        BorderSizePixel = 0,
        Parent = bar,
    }, { round() })
    acc(fill, "BackgroundColor3")
    local dot = make("Frame", {
        Size = UDim2.new(0, 12, 0, 12),
        Position = UDim2.new(1, -6, 0.5, -6),
        BackgroundColor3 = WHITE,
        BorderSizePixel = 0,
        Parent = fill,
    }, { round() })

    local dragging = false
    local function setFromX(x)
        local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        local v = math.floor(min + (max - min) * a + 0.5)
        fill.Size = UDim2.new(a, 0, 1, 0)
        val.Text = tostring(v)
        task.spawn(cb, v)
    end
    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            page.ScrollingEnabled = false
            tw(dot, 0.12, { Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(1, -8, 0.5, -8) })
            setFromX(i.Position.X)
        end
    end)
    track(UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
            or i.UserInputType == Enum.UserInputType.Touch) then
            setFromX(i.Position.X)
        end
    end))
    track(UIS.InputEnded:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            page.ScrollingEnabled = true
            tw(dot, 0.12, { Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new(1, -6, 0.5, -6) })
        end
    end))
end

local function Action(page, title, sub, cb)
    local c = card(page, 46)
    labels(c, title, sub, 44)
    make("TextLabel", {
        Size = UDim2.new(0, 20, 1, 0),
        Position = UDim2.new(1, -28, 0, 0),
        BackgroundTransparency = 1,
        Text = ">",
        TextColor3 = theme.sub,
        Font = Enum.Font.GothamBold,
        TextSize = 16,
        Parent = c,
    })
    local b = make("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Parent = c,
    })
    b.MouseButton1Click:Connect(function()
        tw(c, 0.08, { BackgroundTransparency = 0.82 })
        task.delay(0.1, function() tw(c, 0.2, { BackgroundTransparency = 0.94 }) end)
        task.spawn(cb)
    end)
end

local function Dropdown(page, title, sub, options, default, cb)
    local c = card(page, 46)
    labels(c, title, sub, 124)
    local cur = default
    local head = make("TextButton", {
        Size = UDim2.new(0, 96, 0, 26),
        Position = UDim2.new(1, -108, 0, 10),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 0.88,
        Text = tostring(cur) .. "  v",
        TextColor3 = theme.text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        AutoButtonColor = false,
        Parent = c,
    }, { corner(7) })
    local list = make("Frame", {
        Size = UDim2.new(1, -24, 0, #options * 26),
        Position = UDim2.new(0, 12, 0, 52),
        BackgroundTransparency = 1,
        Parent = c,
    }, { make("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }) })

    local open = false
    local function resize()
        tw(c, 0.22, { Size = UDim2.new(1, 0, 0, open and (46 + #options * 26 + 10) or 46) }, Enum.EasingStyle.Quint)
    end
    for _, o in ipairs(options) do
        local b = make("TextButton", {
            Size = UDim2.new(1, 0, 0, 26),
            BackgroundTransparency = 1,
            Text = tostring(o),
            TextColor3 = theme.sub,
            Font = Enum.Font.GothamMedium,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutoButtonColor = false,
            Parent = list,
        })
        b.MouseEnter:Connect(function() b.TextColor3 = theme.text end)
        b.MouseLeave:Connect(function() b.TextColor3 = theme.sub end)
        b.MouseButton1Click:Connect(function()
            cur = o
            head.Text = tostring(o) .. "  v"
            open = false
            resize()
            task.spawn(cb, o)
        end)
    end
    head.MouseButton1Click:Connect(function()
        open = not open
        resize()
    end)
end

local function section(page, name, fn)
    local ok, e = xpcall(fn, function(m) return debug.traceback(tostring(m), 2) end)
    if not ok then
        warn("[TurboLag] " .. name .. ": " .. tostring(e))
        make("TextLabel", {
            Size = UDim2.new(1, 0, 0, 44),
            BackgroundTransparency = 1,
            Text = "Loi muc " .. name .. ": " .. string.sub(tostring(e), 1, 110),
            TextColor3 = Color3.fromRGB(255, 120, 120),
            TextWrapped = true,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            Parent = page,
        })
    end
end

------------------------------------------------------------
-- Trang thai
------------------------------------------------------------
local S = {
    speedOn = false, speed = 50,
    jumpOn = false, jump = 100,
    infJump = false, noclip = false,
    fly = false, flySpeed = 60,
    fovOn = false, fov = 80,
    afk = false, showStats = false,
    hideOthers = false, stopAnims = false,
}

------------------------------------------------------------
-- ENGINE GIAM LAG (hang doi xu ly, khong gay giat)
------------------------------------------------------------
local boostRank = 0
local boostLabel = "Tat"
local boostHooked = false
local queue, qh, qt = {}, 1, 0
local doneAt = nil
local doneLabel = ""

local function push(v)
    qt = qt + 1
    queue[qt] = v
end

local function isOther(v)
    local m = v:FindFirstAncestorOfClass("Model")
    local pl = m and Players:GetPlayerFromCharacter(m)
    return pl and pl ~= lp
end

local function applyInst(v, r)
    if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke")
        or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("Beam") then
        if r >= 7 then v:Destroy() else v.Enabled = false end
        return
    end
    if v:IsA("Explosion") then
        v.Visible = false
        return
    end
    if v:IsA("ForceField") then
        v.Visible = false
        return
    end
    if v:IsA("PostEffect") then
        if r >= 7 then v:Destroy() else v.Enabled = false end
        return
    end
    if v:IsA("Atmosphere") or v:IsA("Clouds") then
        v:Destroy()
        return
    end
    if v:IsA("Highlight") then
        if r >= 4 then v.Enabled = false end
        return
    end
    if v:IsA("Terrain") then return end

    if v:IsA("BasePart") then
        v.CastShadow = false
        if r >= 2 then
            v.Reflectance = 0
            if v:IsA("MeshPart") then
                v.RenderFidelity = Enum.RenderFidelity.Performance
            end
        end
        if r >= 3 then v.Material = Enum.Material.SmoothPlastic end
        if r >= 6 and v:IsA("MeshPart") then v.TextureID = "" end
        return
    end

    if r >= 2 and v:IsA("Light") then
        v.Enabled = false
        return
    end
    if r >= 2 and v:IsA("SurfaceAppearance") then
        v:Destroy()
        return
    end
    if r >= 4 and (v:IsA("Decal") or v:IsA("Texture")) then
        v.Transparency = 1
        return
    end
    if r >= 6 and v:IsA("SpecialMesh") then
        v.TextureId = ""
        return
    end
    if r >= 5 then
        if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants")
            or v:IsA("ShirtGraphic") then
            if isOther(v) then v:Destroy() end
        elseif v:IsA("Humanoid") then
            if isOther(v) then
                v.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            end
        end
    end
end

local function applyLighting(r)
    pcall(function() Lighting.GlobalShadows = false end)
    if r >= 2 then
        for _, kv in ipairs({
            { "FogEnd", 9e9 }, { "FogStart", 9e9 }, { "ShadowSoftness", 0 },
            { "EnvironmentDiffuseScale", 0 }, { "EnvironmentSpecularScale", 0 },
        }) do
            pcall(function() Lighting[kv[1]] = kv[2] end)
        end
        local t = workspace:FindFirstChildOfClass("Terrain")
        if t then
            pcall(function()
                t.WaterWaveSize = 0
                t.WaterWaveSpeed = 0
                t.WaterReflectance = 0
                t.WaterTransparency = 1
            end)
            pcall(function() t.Decoration = false end)
        end
    end
    if r >= 3 then
        pcall(function()
            if sethiddenproperty then
                sethiddenproperty(Lighting, "Technology", Enum.Technology.Compatibility)
            end
        end)
        pcall(function() game:GetService("MaterialService").Use2022Materials = false end)
    end
    if r >= 4 then
        pcall(function() settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level04 end)
        pcall(function()
            UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualityLevel.QualityLevel1
        end)
    end
    pcall(function()
        local q = settings().Rendering
        if r >= 6 then
            q.QualityLevel = Enum.QualityLevel.Level01
        elseif r >= 4 then
            q.QualityLevel = Enum.QualityLevel.Level03
        elseif r >= 2 then
            q.QualityLevel = Enum.QualityLevel.Level05
        end
    end)
    for _, c in ipairs(Lighting:GetChildren()) do push(c) end
end

local pumpHooked = false
local function hookPump()
    if pumpHooked then return end
    pumpHooked = true
    pcall(function()
        track(RunService.Heartbeat:Connect(function()
            if qh > qt then return end
            local t0 = os.clock()
            while qh <= qt and os.clock() - t0 < 0.006 do
                local v = queue[qh]
                queue[qh] = nil
                qh = qh + 1
                if v and v.Parent then pcall(applyInst, v, boostRank) end
            end
            if doneAt and qh > doneAt then
                doneAt = nil
                notify("Xong: " .. doneLabel)
            end
        end))
    end)
end

local function boost(r, label)
    if r > boostRank then
        boostRank = r
        boostLabel = label
    end
    notify("Dang xu ly: " .. label)
    pcall(applyLighting, r)
    hookPump()
    if not boostHooked then
        boostHooked = true
        pcall(function()
            track(workspace.DescendantAdded:Connect(function(v) push(v) end))
        end)
        pcall(function()
            track(Lighting.ChildAdded:Connect(function(v) push(v) end))
        end)
        pcall(function()
            track(workspace.CurrentCamera.ChildAdded:Connect(function(v) push(v) end))
        end)
    end
    for _, v in ipairs(workspace:GetDescendants()) do push(v) end
    pcall(function()
        for _, v in ipairs(workspace.CurrentCamera:GetChildren()) do push(v) end
    end)
    doneAt = qt
    doneLabel = label
end

-- An / dung animation nguoi choi khac
local function hideOthersNow(on)
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= lp and pl.Character then
            for _, d in ipairs(pl.Character:GetDescendants()) do
                pcall(function()
                    if d:IsA("BasePart") then
                        d.LocalTransparencyModifier = on and 1 or 0
                    elseif d:IsA("Decal") then
                        d.Transparency = on and 1 or 0
                    elseif d:IsA("BillboardGui") then
                        d.Enabled = not on
                    end
                end)
            end
        end
    end
end

local function stopOthersAnims()
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= lp and pl.Character then
            local h = pl.Character:FindFirstChildOfClass("Humanoid")
            local a = h and h:FindFirstChildOfClass("Animator")
            if a then
                for _, t in ipairs(a:GetPlayingAnimationTracks()) do
                    pcall(function() t:Stop(0) end)
                end
            end
        end
    end
end

task.spawn(function()
    while alive do
        task.wait(1)
        if S.hideOthers then pcall(hideOthersNow, true) end
        if S.stopAnims then pcall(stopOthersAnims) end
    end
end)

local function cleanMem()
    local function mb()
        local v = 0
        pcall(function() v = math.floor(Stats:GetTotalMemoryUsageMb()) end)
        return v
    end
    local before = mb()
    pcall(function() collectgarbage("collect") end)
    task.wait(0.4)
    notify(string.format("Don bo nho: %d MB -> %d MB", before, mb()))
end

------------------------------------------------------------
-- Fullbright, bay, vong lap nhan vat
------------------------------------------------------------
local LIGHT_PROPS = { "Brightness", "ClockTime", "FogEnd", "GlobalShadows", "Ambient", "OutdoorAmbient" }
local orig = {}
for _, n in ipairs(LIGHT_PROPS) do
    pcall(function() orig[n] = Lighting[n] end)
end
local function setLight(n, v)
    pcall(function() Lighting[n] = v end)
end
local function fullbright(on)
    if on then
        setLight("Brightness", 2)
        setLight("ClockTime", 14)
        setLight("FogEnd", 1e5)
        setLight("GlobalShadows", false)
        setLight("Ambient", Color3.fromRGB(178, 178, 178))
        setLight("OutdoorAmbient", Color3.fromRGB(178, 178, 178))
    else
        for k, v in pairs(orig) do setLight(k, v) end
    end
end

local bv
local function stopFly()
    if bv then bv:Destroy() bv = nil end
    local c = lp.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if h then h.PlatformStand = false end
end

local function step()
    local char = lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local cam = workspace.CurrentCamera
    if not hum then return end
    if S.speedOn then hum.WalkSpeed = S.speed end
    if S.jumpOn then
        hum.UseJumpPower = true
        hum.JumpPower = S.jump
    end
    if S.fovOn and cam then cam.FieldOfView = S.fov end
    if S.fly and root and cam then
        if not bv or bv.Parent ~= root then
            if bv then bv:Destroy() end
            bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.Parent = root
            hum.PlatformStand = true
        end
        local md = hum.MoveDirection
        local look = cam.CFrame.LookVector
        local right = cam.CFrame.RightVector
        local lf = Vector3.new(look.X, 0, look.Z)
        local rf = Vector3.new(right.X, 0, right.Z)
        local fwd = lf.Magnitude > 0 and md:Dot(lf.Unit) or 0
        local rgt = rf.Magnitude > 0 and md:Dot(rf.Unit) or 0
        bv.Velocity = (look * fwd + right * rgt) * S.flySpeed
    elseif bv then
        stopFly()
    end
end

pcall(function()
    track(RunService.Heartbeat:Connect(function() pcall(step) end))
end)
pcall(function()
    track(RunService.Stepped:Connect(function()
        if S.noclip and lp.Character then
            for _, p in ipairs(lp.Character:GetChildren()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end))
end)
pcall(function()
    track(UIS.JumpRequest:Connect(function()
        if S.infJump then
            local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
            if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
        end
    end))
end)
pcall(function()
    track(lp.Idled:Connect(function()
        if S.afk and VirtualUser then
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end
    end))
end)

-- FPS / Ping
local statLabel = make("TextLabel", {
    Size = UDim2.new(0, 230, 0, 24),
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 52),
    BackgroundColor3 = theme.bg,
    BackgroundTransparency = 0.25,
    TextColor3 = theme.text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    Text = "FPS: -- | Ping: --",
    Visible = false,
    Parent = gui,
}, { corner(8) })
local fpsSmooth = 60
pcall(function()
    track(RunService.RenderStepped:Connect(function(dt)
        if not S.showStats then return end
        fpsSmooth = fpsSmooth * 0.9 + (1 / math.max(dt, 0.0001)) * 0.1
        local ping = 0
        pcall(function()
            ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
        end)
        statLabel.Text = string.format("FPS: %d | Ping: %dms | %s", math.floor(fpsSmooth), ping, boostLabel)
    end))
end)

local function serverHop()
    notify("Dang tim server...")
    local ok, res = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(
            "https://games.roblox.com/v1/games/" .. game.PlaceId
            .. "/servers/Public?sortOrder=Asc&limit=100"))
    end)
    if ok and res and res.data then
        for _, s in ipairs(res.data) do
            if s.playing < s.maxPlayers and s.id ~= game.JobId then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, lp)
                return
            end
        end
    end
    notify("Khong tim thay server")
end

------------------------------------------------------------
-- Cac trang
------------------------------------------------------------
local pTurbo = addTab("Turbo")
local pChar = addTab("Nhân vật")
local pVis = addTab("Hình ảnh")
local pMisc = addTab("Khác")
local pSet = addTab("Cài đặt")

local autoNames = { "Tắt", "Lite", "X1", "X2", "X3", "X4", "X5", "MAX" }

section(pTurbo, "Turbo", function()
    Header(pTurbo, "GIẢM LAG")
    Action(pTurbo, "TURBO MAX | Blox Fruits", "Xoá 95% đồ hoạ, FPS cao nhất", function() boost(7, "TURBO MAX") end)
    Action(pTurbo, "Turbo X5", "Xoá 80% đồ hoạ, bỏ texture mesh", function() boost(6, "X5 80%") end)
    Action(pTurbo, "Turbo X4", "Xoá 70% đồ hoạ, bỏ phụ kiện người khác", function() boost(5, "X4 70%") end)
    Action(pTurbo, "Turbo X3", "Xoá 60% đồ hoạ, ẩn decal và texture", function() boost(4, "X3 60%") end)
    Action(pTurbo, "Turbo X2", "Xoá 50% đồ hoạ, vật liệu phẳng", function() boost(3, "X2 50%") end)
    Action(pTurbo, "Turbo X1", "Xoá 40% đồ hoạ, tắt đèn", function() boost(2, "X1 40%") end)
    Action(pTurbo, "Turbo Lite", "Giữ map đẹp, tắt hiệu ứng nặng", function() boost(1, "Lite") end)

    Header(pTurbo, "TỐI ƯU THÊM")
    Dropdown(pTurbo, "Giới hạn FPS", "Mở khóa FPS tối đa", { 30, 60, 90, 120, 144, 240, 999 }, cfg.fpsCap, function(v)
        cfg.fpsCap = v
        saveSoon()
        if setfpscap then
            setfpscap(v)
            notify("FPS cap: " .. v)
        else
            notify("Executor khong ho tro setfpscap")
        end
    end)
    Toggle(pTurbo, "Hiện FPS / Ping", "Kèm mức Turbo đang dùng", false, function(v)
        S.showStats = v
        statLabel.Visible = v
    end)
    Toggle(pTurbo, "Ẩn người chơi khác", "Đông người vẫn mượt", false, function(v)
        S.hideOthers = v
        if not v then pcall(hideOthersNow, false) end
    end)
    Toggle(pTurbo, "Tắt animation người khác", "Giảm tải CPU khi đông người", false, function(v) S.stopAnims = v end)
    Toggle(pTurbo, "Tắt render 3D", "Màn hình đen, tiết kiệm pin khi AFK", false, function(v)
        pcall(function() RunService:Set3dRenderingEnabled(not v) end)
    end)
    Action(pTurbo, "Dọn bộ nhớ", "Giải phóng RAM", cleanMem)
    Dropdown(pTurbo, "Tự bật Turbo", "Mỗi lần chạy script", autoNames, autoNames[(cfg.autoLevel or 0) + 1] or "Tắt", function(v)
        for i, n in ipairs(autoNames) do
            if n == v then cfg.autoLevel = i - 1 end
        end
        saveSoon()
        notify("Tu bat: " .. v)
    end)
end)

section(pChar, "NhanVat", function()
    Toggle(pChar, "Tốc độ chạy", "Bật để dùng tốc độ bên dưới", false, function(v)
        S.speedOn = v
        if not v then
            local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
            if h then h.WalkSpeed = 16 end
        end
    end)
    Slider(pChar, "Giá trị tốc độ", "WalkSpeed", 16, 200, S.speed, function(v) S.speed = v end)
    Toggle(pChar, "Sức nhảy", "Bật để dùng sức nhảy bên dưới", false, function(v)
        S.jumpOn = v
        if not v then
            local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
            if h then h.JumpPower = 50 end
        end
    end)
    Slider(pChar, "Giá trị sức nhảy", "JumpPower", 50, 300, S.jump, function(v) S.jump = v end)
    Toggle(pChar, "Nhảy vô hạn", "Nhảy liên tục trên không", false, function(v) S.infJump = v end)
    Toggle(pChar, "Xuyên tường", "Noclip", false, function(v) S.noclip = v end)
    Toggle(pChar, "Bay", "Nhìn đâu bay đó, dùng joystick", false, function(v) S.fly = v end)
    Slider(pChar, "Tốc độ bay", "Fly speed", 20, 200, S.flySpeed, function(v) S.flySpeed = v end)
    Action(pChar, "Hồi sinh nhân vật", "Reset nhân vật", function()
        local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
        if h then h.Health = 0 end
    end)
end)

section(pVis, "HinhAnh", function()
    Toggle(pVis, "Fullbright", "Map sáng, không sương mù", false, fullbright)
    Toggle(pVis, "Tùy chỉnh FOV", "Bật để dùng FOV bên dưới", false, function(v)
        S.fovOn = v
        if not v and workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = 70 end
    end)
    Slider(pVis, "FOV", "Góc nhìn camera", 40, 120, S.fov, function(v) S.fov = v end)
    Slider(pVis, "Giờ trong game", "ClockTime", 0, 24, 14, function(v) Lighting.ClockTime = v end)
    Slider(pVis, "Độ sáng", "Brightness", 0, 5, 2, function(v) Lighting.Brightness = v end)
end)

section(pMisc, "Khac", function()
    Toggle(pMisc, "Chống AFK", "Không bị đá khi đứng yên", false, function(v) S.afk = v end)
    Action(pMisc, "Vào lại server", "Rejoin", function()
        TeleportService:Teleport(game.PlaceId, lp)
    end)
    Action(pMisc, "Đổi server", "Server Hop", serverHop)
    Action(pMisc, "Copy Game ID", "Sao chép PlaceId", function()
        if setclipboard then
            setclipboard(tostring(game.PlaceId))
            notify("Da copy: " .. game.PlaceId)
        else
            notify("Executor khong ho tro copy")
        end
    end)
end)

section(pSet, "CaiDat", function()
    local cc = card(pSet, 78)
    labels(cc, "Màu chủ đạo", "Chọn màu cho menu", 20)
    local sw = make("Frame", {
        Size = UDim2.new(1, -24, 0, 26),
        Position = UDim2.new(0, 12, 0, 46),
        BackgroundTransparency = 1,
        Parent = cc,
    }, {
        make("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
    for idx, col in ipairs(palette) do
        local b = make("TextButton", {
            Size = UDim2.new(0, 24, 0, 24),
            BackgroundColor3 = col,
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            Parent = sw,
        }, { round() })
        b.MouseButton1Click:Connect(function()
            theme.accent = col
            cfg.accent = idx
            saveSoon()
            refreshAll()
            tw(b, 0.1, { Size = UDim2.new(0, 18, 0, 18) })
            task.delay(0.1, function() tw(b, 0.2, { Size = UDim2.new(0, 24, 0, 24) }, Enum.EasingStyle.Back) end)
        end)
    end

    Slider(pSet, "Độ trong suốt", "Kính mờ của menu", 0, 60, 8, function(v)
        theme.glass = v / 100
        main.BackgroundTransparency = theme.glass
    end)
    Slider(pSet, "Kích thước menu", "Phóng to hoặc thu nhỏ (%)", 70, 130, cfg.scale, function(v)
        cfg.scale = v
        mainScale.Scale = v / 100
        saveSoon()
    end)
    Toggle(pSet, "Hiệu ứng động", "Tắt để menu nhẹ hơn", cfg.anim, function(v)
        cfg.anim = v
        saveSoon()
        for _, t in ipairs(spinTweens) do
            pcall(function() if v then t:Play() else t:Pause() end end)
        end
    end)
    Action(pSet, "Phím tắt", "RightShift (PC) hoặc bấm logo avatar", function()
        notify("Bam logo avatar de mo/dong menu")
    end)
    Action(pSet, "Tắt hẳn menu", "Gỡ menu và các tính năng đang bật", function()
        alive = false
        S.fly = false
        S.noclip = false
        pcall(stopFly)
        pcall(function() RunService:Set3dRenderingEnabled(true) end)
        for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
        for _, t in ipairs(spinTweens) do pcall(function() t:Cancel() end) end
        gui:Destroy()
    end)
    make("TextLabel", {
        Size = UDim2.new(1, 0, 0, 22),
        BackgroundTransparency = 1,
        Text = "Turbo Lag - by duyth_1 (TikTok)",
        TextColor3 = theme.sub,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        Parent = pSet,
    })
end)

------------------------------------------------------------
-- Mo / dong / thu nho / phong to
------------------------------------------------------------
local menuOpen = false
local function openMenu()
    if menuOpen then return end
    menuOpen = true
    main.Visible = true
    local us = cfg.scale / 100
    mainScale.Scale = us * 0.85
    if isCG then main.GroupTransparency = 1 end
    tw(mainScale, 0.3, { Scale = us }, Enum.EasingStyle.Back)
    if isCG then tw(main, 0.22, { GroupTransparency = 0 }) end
end
local function closeMenu()
    if not menuOpen then return end
    menuOpen = false
    local us = cfg.scale / 100
    tw(mainScale, 0.18, { Scale = us * 0.9 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    if isCG then tw(main, 0.18, { GroupTransparency = 1 }) end
    task.delay(cfg.anim and 0.2 or 0, function()
        if not menuOpen then main.Visible = false end
    end)
end
local function toggleMenu()
    if menuOpen then closeMenu() else openMenu() end
end

local minimized, maximized = false, false
local function applySize()
    body.Visible = not minimized
    tw(main, 0.22, {
        Size = UDim2.new(0, dims[1], 0, minimized and 34 or dims[2]),
    }, Enum.EasingStyle.Quint)
end
btnMin.MouseButton1Click:Connect(function()
    minimized = not minimized
    applySize()
end)
btnMax.MouseButton1Click:Connect(function()
    maximized = not maximized
    minimized = false
    if maximized then dims = { 580, 350 } else dims = { 460, 310 } end
    applySize()
    body.Visible = true
end)
btnClose.MouseButton1Click:Connect(closeMenu)

------------------------------------------------------------
-- Logo avatar mo/dong menu (nhip tho)
------------------------------------------------------------
local openBtn = make("ImageButton", {
    Size = UDim2.new(0, 50, 0, 50),
    Position = UDim2.new(0, 14, 0.3, 0),
    BackgroundColor3 = theme.bg,
    Image = logo,
    ScaleType = Enum.ScaleType.Crop,
    BorderSizePixel = 0,
    Parent = gui,
}, { corner(13) })
local obScale = make("UIScale", { Scale = 1, Parent = openBtn })
local obStroke = make("UIStroke", { Thickness = 2.2, Color = WHITE, Parent = openBtn })
addGradient(obStroke, true)
pcall(function()
    local t = TweenService:Create(obStroke, TweenInfo.new(1.3, Enum.EasingStyle.Sine,
        Enum.EasingDirection.InOut, -1, true), { Transparency = 0.7 })
    t:Play()
    spinTweens[#spinTweens + 1] = t
end)

local dragInfo = makeDraggable(openBtn, openBtn)
openBtn.MouseButton1Click:Connect(function()
    if dragInfo.moved then return end
    tw(obScale, 0.08, { Scale = 0.88 })
    task.delay(0.08, function() tw(obScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Back) end)
    toggleMenu()
end)
track(UIS.InputBegan:Connect(function(i, gp)
    if not gp and i.KeyCode == Enum.KeyCode.RightShift then toggleMenu() end
end))

refreshAll()

------------------------------------------------------------
-- Man hinh khoi dong (intro)
------------------------------------------------------------
local function startup()
    if cfg.autoLevel and cfg.autoLevel > 0 then
        local names = { "Lite", "X1 40%", "X2 50%", "X3 60%", "X4 70%", "X5 80%", "TURBO MAX" }
        boost(cfg.autoLevel, names[cfg.autoLevel] or "Auto")
    else
        notify("Turbo Lag - by duyth_1 (TikTok)")
    end
    openMenu()
end

local okSplash = pcall(function()
    local f = make("Frame", {
        Size = UDim2.new(0, 290, 0, 132),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundColor3 = theme.bg,
        BackgroundTransparency = 0.04,
        BorderSizePixel = 0,
        ZIndex = 100,
        Parent = gui,
    }, { corner(16) })
    local us = make("UIScale", { Scale = 0.6, Parent = f })
    local st = make("UIStroke", { Thickness = 2, Color = WHITE, Parent = f })
    addGradient(st, true)
    make("ImageLabel", {
        Size = UDim2.new(0, 62, 0, 62),
        Position = UDim2.new(0, 16, 0, 16),
        BackgroundColor3 = Color3.fromRGB(40, 40, 48),
        Image = logo,
        ScaleType = Enum.ScaleType.Crop,
        BorderSizePixel = 0,
        ZIndex = 101,
        Parent = f,
    }, { corner(14) })
    local t1 = make("TextLabel", {
        Size = UDim2.new(1, -100, 0, 30),
        Position = UDim2.new(0, 90, 0, 20),
        BackgroundTransparency = 1,
        Text = "TURBO LAG",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBlack,
        TextSize = 24,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 101,
        Parent = f,
    })
    addGradient(t1, true)
    make("TextLabel", {
        Size = UDim2.new(1, -100, 0, 16),
        Position = UDim2.new(0, 90, 0, 52),
        BackgroundTransparency = 1,
        Text = "by duyth_1 (TikTok)",
        TextColor3 = theme.sub,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 101,
        Parent = f,
    })
    local status = make("TextLabel", {
        Size = UDim2.new(1, -32, 0, 14),
        Position = UDim2.new(0, 16, 1, -42),
        BackgroundTransparency = 1,
        Text = "Dang khoi dong...",
        TextColor3 = theme.sub,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 101,
        Parent = f,
    })
    local bar = make("Frame", {
        Size = UDim2.new(1, -32, 0, 6),
        Position = UDim2.new(0, 16, 1, -22),
        BackgroundColor3 = OFFCOL,
        BorderSizePixel = 0,
        ZIndex = 101,
        Parent = f,
    }, { round() })
    local fill = make("Frame", {
        Size = UDim2.new(0, 0, 1, 0),
        BorderSizePixel = 0,
        ZIndex = 102,
        Parent = bar,
    }, { round() })
    acc(fill, "BackgroundColor3")

    tw(us, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
    tw(fill, 1.1, { Size = UDim2.new(1, 0, 1, 0) }, Enum.EasingStyle.Quad)
    task.delay(0.6, function() status.Text = "Dang nap engine giam lag..." end)
    task.delay(1.2, function() status.Text = "San sang!" end)
    task.delay(1.5, function()
        tw(us, 0.2, { Scale = 0.8 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.delay(cfg.anim and 0.2 or 0, function()
            f:Destroy()
            startup()
        end)
    end)
end)
if not okSplash then startup() end

end, function(m) return debug.traceback(tostring(m), 2) end)

if not __ok then
    warn("[TurboLag] LOI: " .. tostring(__err))
    pcall(function()
        local g = Instance.new("ScreenGui")
        g.Name = "TurboLagError"
        g.ResetOnSpawn = false
        g.Parent = (gethui and gethui()) or game:GetService("CoreGui")
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(0.9, 0, 0, 120)
        l.Position = UDim2.new(0.05, 0, 0, 10)
        l.BackgroundColor3 = Color3.fromRGB(40, 10, 10)
        l.TextColor3 = Color3.new(1, 1, 1)
        l.TextWrapped = true
        l.TextSize = 12
        l.Font = Enum.Font.Code
        l.Text = "TURBO LAG LOI: " .. tostring(__err)
        l.Parent = g
    end)
end
