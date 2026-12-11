--[[
    DUYTH HUB v2  |  by duyth_1 (TikTok)
    - Bam logo avatar de mo/dong menu (PC: RightShift)
    - LOGO_URL: (tuy chon) link anh .png raw tren GitHub de dung logo rieng.
      De trong thi dung avatar Roblox cua tai khoan dang choi.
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

------------------------------------------------------------
-- ScreenGui
------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "DuythHub"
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
        if c.Name == "DuythHub" and c ~= gui then c:Destroy() end
    end
end)

------------------------------------------------------------
-- Theme / tien ich
------------------------------------------------------------
local theme = {
    accent = Color3.fromRGB(255, 60, 90),
    bg = Color3.fromRGB(22, 22, 26),
    text = Color3.fromRGB(240, 240, 245),
    sub = Color3.fromRGB(150, 150, 162),
    glass = 0.1,
}
local WHITE = Color3.new(1, 1, 1)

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

------------------------------------------------------------
-- Thong bao nho
------------------------------------------------------------
local toast = make("TextLabel", {
    Size = UDim2.new(0, 240, 0, 28),
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 12),
    BackgroundColor3 = theme.bg,
    BackgroundTransparency = 0.1,
    TextColor3 = theme.text,
    Font = Enum.Font.GothamMedium,
    TextSize = 12,
    Text = "",
    Visible = false,
    ZIndex = 50,
    Parent = gui,
}, { corner(8) })
local toastStroke = make("UIStroke", { Thickness = 1.2, Parent = toast })
acc(toastStroke, "Color")

local toastId = 0
local function notify(msg)
    toastId = toastId + 1
    local id = toastId
    toast.Text = tostring(msg)
    toast.Visible = true
    task.delay(2.2, function()
        if id == toastId then toast.Visible = false end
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
        writefile("DuythHub_logo.png", game:HttpGet(LOGO_URL))
        return getcustomasset("DuythHub_logo.png")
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
-- Cua so chinh (kinh mo)
------------------------------------------------------------
local dims = { 440, 285 }
local main = make("Frame", {
    Name = "Main",
    Size = UDim2.new(0, dims[1], 0, dims[2]),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundColor3 = theme.bg,
    BackgroundTransparency = theme.glass,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Parent = gui,
}, { corner(10) })
local mainStroke = make("UIStroke", { Thickness = 1.2, Transparency = 0.35, Parent = main })
acc(mainStroke, "Color")

-- Thanh tieu de
local topbar = make("Frame", {
    Size = UDim2.new(1, 0, 0, 34),
    BackgroundTransparency = 1,
    Parent = main,
})
makeDraggable(topbar, main)

make("TextLabel", {
    Size = UDim2.new(0, 80, 1, 0),
    Position = UDim2.new(0, 14, 0, 0),
    BackgroundTransparency = 1,
    Text = "Duyth Hub",
    TextColor3 = theme.text,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = topbar,
})
make("TextLabel", {
    Size = UDim2.new(1, -220, 1, 0),
    Position = UDim2.new(0, 92, 0, 0),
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
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Parent = topbar,
    })
end
local btnMin = winBtn(-96)
local btnMax = winBtn(-66)
local btnClose = winBtn(-36)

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

-- Than cua so
local body = make("Frame", {
    Size = UDim2.new(1, 0, 1, -34),
    Position = UDim2.new(0, 0, 0, 34),
    BackgroundTransparency = 1,
    Parent = main,
})

------------------------------------------------------------
-- Thanh ben: avatar + tab
------------------------------------------------------------
local sidebar = make("Frame", {
    Size = UDim2.new(0, 120, 1, -10),
    Position = UDim2.new(0, 8, 0, 2),
    BackgroundTransparency = 1,
    Parent = body,
})

local profile = make("Frame", {
    Size = UDim2.new(1, 0, 0, 44),
    BackgroundColor3 = WHITE,
    BackgroundTransparency = 0.94,
    BorderSizePixel = 0,
    Parent = sidebar,
}, { corner(8) })
local avImg = make("ImageLabel", {
    Size = UDim2.new(0, 32, 0, 32),
    Position = UDim2.new(0, 6, 0.5, -16),
    BackgroundColor3 = Color3.fromRGB(40, 40, 48),
    Image = logo,
    ScaleType = Enum.ScaleType.Crop,
    BorderSizePixel = 0,
    Parent = profile,
}, { corner(8) })
local avStroke = make("UIStroke", { Thickness = 1.5, Parent = avImg })
acc(avStroke, "Color")
make("TextLabel", {
    Size = UDim2.new(1, -46, 0, 16),
    Position = UDim2.new(0, 44, 0, 7),
    BackgroundTransparency = 1,
    Text = lp.DisplayName,
    TextColor3 = theme.text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = profile,
})
make("TextLabel", {
    Size = UDim2.new(1, -46, 0, 14),
    Position = UDim2.new(0, 44, 0, 23),
    BackgroundTransparency = 1,
    Text = "VIP",
    TextColor3 = theme.sub,
    Font = Enum.Font.GothamMedium,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = profile,
})

local tabsList = make("Frame", {
    Size = UDim2.new(1, 0, 0, 160),
    Position = UDim2.new(0, 0, 0, 52),
    BackgroundTransparency = 1,
    Parent = sidebar,
}, { make("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }) })

make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 28),
    Position = UDim2.new(0, 0, 1, -30),
    BackgroundTransparency = 1,
    Text = "by duyth_1\n(TikTok)",
    TextColor3 = theme.sub,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    Parent = sidebar,
})

------------------------------------------------------------
-- Noi dung
------------------------------------------------------------
local content = make("Frame", {
    Size = UDim2.new(1, -146, 1, -10),
    Position = UDim2.new(0, 138, 0, 2),
    BackgroundTransparency = 1,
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

local currentTab = "Fix Lag"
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

    local btn = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Parent = tabsList,
    }, { corner(7) })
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
        currentTab = name
        refreshAll()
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
    }, { corner(8) })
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

local function Toggle(page, title, sub, default, cb)
    local state = default or false
    local c = card(page, 46)
    labels(c, title, sub, 64)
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
    local function render()
        sw.BackgroundColor3 = state and theme.accent or Color3.fromRGB(85, 85, 95)
        TweenService:Create(knob, TweenInfo.new(0.12), {
            Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7),
        }):Play()
    end
    table.insert(refreshers, render)
    sw.MouseButton1Click:Connect(function()
        state = not state
        render()
        task.spawn(cb, state)
    end)
    render()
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
        BackgroundColor3 = Color3.fromRGB(85, 85, 95),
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
        c.BackgroundTransparency = 0.86
        task.delay(0.12, function() c.BackgroundTransparency = 0.94 end)
        task.spawn(cb)
    end)
end

local function Dropdown(page, title, sub, options, default, cb)
    local c = card(page, 46)
    labels(c, title, sub, 112)
    local cur = default
    local head = make("TextButton", {
        Size = UDim2.new(0, 84, 0, 26),
        Position = UDim2.new(1, -96, 0, 10),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 0.88,
        Text = tostring(cur) .. "  v",
        TextColor3 = theme.text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        AutoButtonColor = false,
        Parent = c,
    }, { corner(6) })
    local list = make("Frame", {
        Size = UDim2.new(1, -24, 0, #options * 26),
        Position = UDim2.new(0, 12, 0, 52),
        BackgroundTransparency = 1,
        Parent = c,
    }, { make("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }) })

    local open = false
    local function resize()
        TweenService:Create(c, TweenInfo.new(0.15), {
            Size = UDim2.new(1, 0, 0, open and (46 + #options * 26 + 10) or 46),
        }):Play()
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
        warn("[DuythHub] " .. name .. ": " .. tostring(e))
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
-- Trang thai tinh nang
------------------------------------------------------------
local S = {
    speedOn = false, speed = 50,
    jumpOn = false, jump = 100,
    infJump = false, noclip = false,
    fly = false, flySpeed = 60,
    fovOn = false, fov = 80,
    afk = false, showStats = false,
}

------------------------------------------------------------
-- Fix lag (Booster)
------------------------------------------------------------
local boostRank = 0
local boostHooked = false

local function applyLighting(r)
    Lighting.GlobalShadows = false
    if r >= 2 then
        Lighting.FogEnd = 9e9
        for _, c in ipairs(Lighting:GetChildren()) do
            if c:IsA("PostEffect") then
                c.Enabled = false
            elseif c:IsA("Atmosphere") then
                c:Destroy()
            end
        end
        local t = workspace:FindFirstChildOfClass("Terrain")
        if t then
            t.WaterWaveSize = 0
            t.WaterWaveSpeed = 0
            t.WaterReflectance = 0
            t.WaterTransparency = 1
            pcall(function() t.Decoration = false end)
        end
    end
    pcall(function()
        local q = settings().Rendering
        if r >= 7 then
            q.QualityLevel = Enum.QualityLevel.Level01
        elseif r >= 5 then
            q.QualityLevel = Enum.QualityLevel.Level03
        elseif r >= 2 then
            q.QualityLevel = Enum.QualityLevel.Level05
        end
    end)
end

local function applyInst(v, r)
    if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke")
        or v:IsA("Fire") or v:IsA("Sparkles") then
        v.Enabled = false
        return
    end
    if v:IsA("Beam") then
        if r >= 6 then v.Enabled = false end
        return
    end
    if v:IsA("Terrain") then return end
    if v:IsA("BasePart") then
        v.CastShadow = false
        if r >= 2 then v.Reflectance = 0 end
        if r >= 3 then v.Material = Enum.Material.SmoothPlastic end
        if r >= 4 and v:IsA("MeshPart") then
            v.RenderFidelity = Enum.RenderFidelity.Performance
        end
        return
    end
    if r >= 4 and (v:IsA("Decal") or v:IsA("Texture")) then
        v.Transparency = 1
        return
    end
    if r >= 5 and v:IsA("Light") then
        v.Enabled = false
        return
    end
    if r >= 6 and v:IsA("SurfaceAppearance") then
        v:Destroy()
    end
end

local function boost(r, label)
    if r > boostRank then boostRank = r end
    notify("Dang xu ly: " .. label)
    pcall(applyLighting, r)
    if not boostHooked then
        boostHooked = true
        pcall(function()
            track(workspace.DescendantAdded:Connect(function(v)
                pcall(applyInst, v, boostRank)
            end))
        end)
    end
    task.spawn(function()
        local n = 0
        for _, v in ipairs(workspace:GetDescendants()) do
            pcall(applyInst, v, r)
            n = n + 1
            if n % 300 == 0 then task.wait() end
        end
        notify("Xong: " .. label)
    end)
end

------------------------------------------------------------
-- Fullbright, bay, vong lap
------------------------------------------------------------
local orig = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows,
    Ambient = Lighting.Ambient,
    OutsideAmbient = Lighting.OutsideAmbient,
}
local function fullbright(on)
    if on then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 1e5
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.fromRGB(178, 178, 178)
        Lighting.OutsideAmbient = Color3.fromRGB(178, 178, 178)
    else
        for k, v in pairs(orig) do Lighting[k] = v end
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

-- Hien FPS / Ping
local statLabel = make("TextLabel", {
    Size = UDim2.new(0, 160, 0, 24),
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 50),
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
        statLabel.Text = string.format("FPS: %d | Ping: %dms", math.floor(fpsSmooth), ping)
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
local pFix = addTab("Fix Lag")
local pChar = addTab("Nhân vật")
local pVis = addTab("Hình ảnh")
local pMisc = addTab("Khác")
local pSet = addTab("Cài đặt")

section(pFix, "FixLag", function()
    Dropdown(pFix, "Set Booster FPS", "Tăng FPS tối đa", { 30, 60, 90, 120, 144, 240, 999 }, 120, function(v)
        if setfpscap then
            setfpscap(v)
            notify("FPS cap: " .. v)
        else
            notify("Executor khong ho tro setfpscap")
        end
    end)
    Toggle(pFix, "Show FPS", "Hiển Thị FPS và Ping", false, function(v)
        S.showStats = v
        statLabel.Visible = v
    end)
    Action(pFix, "Fix Lag Lite | Booster (New)", "Giữ map đẹp, tắt hiệu ứng nặng", function() boost(1, "Lite") end)
    Action(pFix, "Fix Lag X1 | Booster", "Xoá 40% Đồ Hoạ", function() boost(2, "X1 40%") end)
    Action(pFix, "Fix Lag X2 | Booster", "Xoá 50% Đồ Hoạ", function() boost(3, "X2 50%") end)
    Action(pFix, "Fix Lag X3 | Booster", "Xoá 60% Đồ Hoạ", function() boost(4, "X3 60%") end)
    Action(pFix, "Fix Lag X4 | Booster", "Xoá 70% Đồ Hoạ", function() boost(5, "X4 70%") end)
    Action(pFix, "Fix Lag X5 | Booster", "Xoá 80% Đồ Hoạ", function() boost(6, "X5 80%") end)
    Action(pFix, "Fix Lag X6 | Booster", "Xoá 90% Đồ Hoạ", function() boost(7, "X6 90%") end)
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
    local cc = card(pSet, 74)
    labels(cc, "Màu chủ đạo", "Chọn màu cho menu", 20)
    local sw = make("Frame", {
        Size = UDim2.new(1, -24, 0, 26),
        Position = UDim2.new(0, 12, 0, 42),
        BackgroundTransparency = 1,
        Parent = cc,
    }, {
        make("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
    local presets = {
        Color3.fromRGB(255, 60, 90), Color3.fromRGB(60, 140, 255),
        Color3.fromRGB(60, 220, 120), Color3.fromRGB(160, 90, 255),
        Color3.fromRGB(255, 150, 50), Color3.fromRGB(50, 220, 230),
    }
    for _, col in ipairs(presets) do
        local b = make("TextButton", {
            Size = UDim2.new(0, 26, 0, 26),
            BackgroundColor3 = col,
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            Parent = sw,
        }, { round() })
        b.MouseButton1Click:Connect(function()
            theme.accent = col
            refreshAll()
        end)
    end

    Slider(pSet, "Độ trong suốt", "Kính mờ của menu", 0, 60, 10, function(v)
        theme.glass = v / 100
        main.BackgroundTransparency = theme.glass
    end)
    Action(pSet, "Phím tắt", "RightShift (PC) hoặc bấm logo avatar", function()
        notify("Bam logo avatar de mo/dong menu")
    end)
    Action(pSet, "Tắt hẳn menu", "Gỡ menu và các tính năng đang bật", function()
        S.fly = false
        S.noclip = false
        pcall(stopFly)
        for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
        gui:Destroy()
    end)
    make("TextLabel", {
        Size = UDim2.new(1, 0, 0, 22),
        BackgroundTransparency = 1,
        Text = "Duyth Hub v2 - by duyth_1 (TikTok)",
        TextColor3 = theme.sub,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        Parent = pSet,
    })
end)

------------------------------------------------------------
-- Nut thu nho / phong to / dong
------------------------------------------------------------
local minimized, maximized = false, false
local function applySize()
    body.Visible = not minimized
    TweenService:Create(main, TweenInfo.new(0.15), {
        Size = UDim2.new(0, dims[1], 0, minimized and 34 or dims[2]),
    }):Play()
end
btnMin.MouseButton1Click:Connect(function()
    minimized = not minimized
    applySize()
end)
btnMax.MouseButton1Click:Connect(function()
    maximized = not maximized
    minimized = false
    if maximized then dims = { 560, 340 } else dims = { 440, 285 } end
    applySize()
end)
btnClose.MouseButton1Click:Connect(function()
    main.Visible = false
end)

------------------------------------------------------------
-- Logo avatar mo/dong menu
------------------------------------------------------------
local openBtn = make("ImageButton", {
    Size = UDim2.new(0, 50, 0, 50),
    Position = UDim2.new(0, 14, 0.3, 0),
    BackgroundColor3 = theme.bg,
    Image = logo,
    ScaleType = Enum.ScaleType.Crop,
    BorderSizePixel = 0,
    Parent = gui,
}, { corner(12) })
local obStroke = make("UIStroke", { Thickness = 2, Parent = openBtn })
acc(obStroke, "Color")

local dragInfo = makeDraggable(openBtn, openBtn)
openBtn.MouseButton1Click:Connect(function()
    if dragInfo.moved then return end
    main.Visible = not main.Visible
end)
track(UIS.InputBegan:Connect(function(i, gp)
    if not gp and i.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end))

refreshAll()
notify("Duyth Hub - by duyth_1 (TikTok)")

end, function(m) return debug.traceback(tostring(m), 2) end)

if not __ok then
    warn("[DuythHub] LOI: " .. tostring(__err))
    pcall(function()
        local g = Instance.new("ScreenGui")
        g.Name = "DuythHubError"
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
        l.Text = "DUYTH HUB LOI: " .. tostring(__err)
        l.Parent = g
    end)
end
