-- Turbo Lag | by duyth_1 (TikTok)
local LOGO_URL = ""
local TL_LOGO = {
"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",
}
local __ok, __err = xpcall(function()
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
local avatar = ""
pcall(function()
avatar = Players:GetUserThumbnailAsync(
lp.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size420x420
)
end)
local function b64decode(str)
local A = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local M = {}
for i = 1, 64 do M[string.byte(A, i)] = i - 1 end
local pad = #string.match(str, "=*$")
local o = {}
for i = 1, #str, 4 do
local a = M[string.byte(str, i)] or 0
local b = M[string.byte(str, i + 1)] or 0
local c = M[string.byte(str, i + 2)] or 0
local d = M[string.byte(str, i + 3)] or 0
local n = a * 262144 + b * 4096 + c * 64 + d
o[#o + 1] = string.char(math.floor(n / 65536), math.floor(n / 256) % 256, n % 256)
end
local r = table.concat(o)
if pad > 0 then r = string.sub(r, 1, #r - pad) end
return r
end
local scriptLogo = avatar
if writefile and getcustomasset then
local ok, res = pcall(function()
if LOGO_URL ~= "" then
writefile("TurboLag_logo.png", game:HttpGet(LOGO_URL))
else
writefile("TurboLag_logo.png", b64decode(table.concat(TL_LOGO)))
end
return getcustomasset("TurboLag_logo.png")
end)
if ok and res and res ~= "" then scriptLogo = res end
end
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
Image = avatar,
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
return {
Set = function(v)
if state ~= v then flip() end
end,
}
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
local S = {
speedOn = false, speed = 50,
jumpOn = false, jump = 100,
infJump = false, noclip = false,
fly = false, flySpeed = 60,
fovOn = false, fov = 80,
afk = false, showStats = false,
hideOthers = false, stopAnims = false,
}
local H = {}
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
if v:IsA("ParticleEmitter") then
v.Enabled = false
if r >= 3 then
pcall(function() v.Rate = 0 end)
pcall(function() v.Lifetime = NumberRange.new(0, 0) end)
end
if r >= 7 then v:Destroy() end
return
end
if v:IsA("Trail") then
v.Enabled = false
if r >= 3 then pcall(function() v.Lifetime = 0 end) end
if r >= 7 then v:Destroy() end
return
end
if v:IsA("Beam") then
v.Enabled = false
if r >= 3 then
pcall(function()
v.Width0 = 0
v.Width1 = 0
end)
end
if r >= 7 then v:Destroy() end
return
end
if v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
v.Enabled = false
if r >= 7 then v:Destroy() end
return
end
if r >= 8 and v:IsA("Sky") then
v:Destroy()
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
local pumpBudget = 0.008
local pumpHooked = false
local function hookPump()
if pumpHooked then return end
pumpHooked = true
pcall(function()
track(RunService.Heartbeat:Connect(function()
if qh > qt then return end
local t0 = os.clock()
while qh <= qt and os.clock() - t0 < pumpBudget do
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
local function runPreset(r, label)
boost(r, label)
if r >= 8 then
pcall(function() H.cull.Set(true) end)
pcall(function() H.hide.Set(true) end)
pcall(function() H.anim.Set(true) end)
end
end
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
local cull = { on = false, radius = 600, list = {}, idx = 1, state = {} }
local cullHooked = false
local function cullAdd(v)
if v:IsA("BasePart") and not v:IsA("Terrain") then
cull.list[#cull.list + 1] = v
end
end
local function cullScan()
cull.list = {}
cull.idx = 1
for _, v in ipairs(workspace:GetDescendants()) do cullAdd(v) end
end
local function cullCompact()
local nl = {}
for _, p in ipairs(cull.list) do
if p and p.Parent then
nl[#nl + 1] = p
else
cull.state[p] = nil
end
end
cull.list = nl
end
local function cullStep()
if not cull.on then return end
local cam = workspace.CurrentCamera
if not cam then return end
local cp = cam.CFrame.Position
local char = lp.Character
local r2 = cull.radius * cull.radius
local t0 = os.clock()
local done = 0
local n = #cull.list
while n > 0 and done < n and os.clock() - t0 < 0.003 do
local i = cull.idx
if i > n then
cullCompact()
n = #cull.list
i = 1
if n == 0 then break end
end
cull.idx = i + 1
local p = cull.list[i]
if p and p.Parent then
local d = p.Position - cp
local far = (d.X * d.X + d.Y * d.Y + d.Z * d.Z) > r2
if far and char and p:IsDescendantOf(char) then far = false end
if cull.state[p] ~= far then
cull.state[p] = far
pcall(function() p.LocalTransparencyModifier = far and 1 or 0 end)
end
end
done = done + 1
end
end
local function setCull(on)
cull.on = on
if on then
cullScan()
if not cullHooked then
cullHooked = true
pcall(function()
track(workspace.DescendantAdded:Connect(function(v)
if cull.on then cullAdd(v) end
end))
end)
pcall(function()
track(RunService.Heartbeat:Connect(function() pcall(cullStep) end))
end)
end
else
for p, far in pairs(cull.state) do
if far then pcall(function() p.LocalTransparencyModifier = 0 end) end
end
cull.state = {}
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
local pTurbo = addTab("Turbo")
local pChar = addTab("Nhân vật")
local pVis = addTab("Hình ảnh")
local pMisc = addTab("Khác")
local pSet = addTab("Cài đặt")
local autoNames = { "Tắt", "Lite", "X1", "X2", "X3", "X4", "X5", "MAX", "ULTRA" }
section(pTurbo, "Turbo", function()
Header(pTurbo, "GIẢM LAG")
Action(pTurbo, "TURBO ULTRA | 99%", "Mạnh nhất: cắt vật thể xa, ẩn người khác, xoá đồ hoạ", function() runPreset(8, "TURBO ULTRA") end)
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
H.hide = Toggle(pTurbo, "Ẩn người chơi khác", "Đông người vẫn mượt", false, function(v)
S.hideOthers = v
if not v then pcall(hideOthersNow, false) end
end)
H.anim = Toggle(pTurbo, "Tắt animation người khác", "Giảm tải CPU khi đông người", false, function(v) S.stopAnims = v end)
H.cull = Toggle(pTurbo, "Cắt vật thể xa", "Ẩn mọi thứ ngoài khoảng cách bên dưới", false, setCull)
Slider(pTurbo, "Khoảng cách hiển thị", "Studs, càng nhỏ càng nhiều FPS", 100, 2000, cull.radius, function(v)
cull.radius = v
end)
Dropdown(pTurbo, "Tốc độ xử lý", "Quét map nhanh hay mượt", { "Mượt", "Vừa", "Nhanh", "Siêu nhanh" }, "Vừa", function(v)
local map = { ["Mượt"] = 0.004, ["Vừa"] = 0.008, ["Nhanh"] = 0.016, ["Siêu nhanh"] = 0.03 }
pumpBudget = map[v] or 0.008
notify("Toc do xu ly: " .. v)
end)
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
local openBtn = make("ImageButton", {
Size = UDim2.new(0, 50, 0, 50),
Position = UDim2.new(0, 14, 0.3, 0),
BackgroundColor3 = theme.bg,
Image = scriptLogo,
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
local function startup()
if cfg.autoLevel and cfg.autoLevel > 0 then
local names = { "Lite", "X1 40%", "X2 50%", "X3 60%", "X4 70%", "X5 80%", "TURBO MAX", "TURBO ULTRA" }
runPreset(cfg.autoLevel, names[cfg.autoLevel] or "Auto")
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
Image = scriptLogo,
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
