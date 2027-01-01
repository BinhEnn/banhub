-- B.an hub - Ban hoan chinh (Da Executor: Rosemary / Solara / Delta / Codex / Arceus X / Wave...)
do (function()
local getgenv = (type(getgenv) == "function") and getgenv or function() return _G end
getgenv()._BanHubLoading = true
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local CAS = game:GetService("ContextActionService")
local TweenService = game:GetService("TweenService")
while not Players.LocalPlayer do task.wait(0.2) end
local player = Players.LocalPlayer

-- Chon noi dat GUI & xoa ban cu neu chay lai (tuong thich moi executor: Rosemary / Solara / Volcano / Xeno / Delta...)
local parent = (function()
	local candidates = {}
	local okH, hui = pcall(function() return type(gethui) == "function" and gethui() or nil end)
	if okH and typeof(hui) == "Instance" then table.insert(candidates, hui) end
	local okC, cg = pcall(function() return game:GetService("CoreGui") end)
	if okC and typeof(cg) == "Instance" then table.insert(candidates, cg) end
	local pg = player:WaitForChild("PlayerGui", 15)
	if pg then table.insert(candidates, pg) end
	for _, p in ipairs(candidates) do
		pcall(function()
			local old = p:FindFirstChild("BanHub")
			if old then old:Destroy() end
			local oldFov = p:FindFirstChild("BanHubFOV")
			if oldFov then oldFov:Destroy() end
		end)
	end
	return candidates[1] or pg
end)()

local gui = Instance.new("ScreenGui")
gui.Name = "BanHub"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local okParent = pcall(function() gui.Parent = parent end)
if not okParent or not gui.Parent then
	gui.Parent = player:WaitForChild("PlayerGui")
end

-- Mau sac (Dark Cyber - sac net, de doc)
local C = {
	bg = Color3.fromRGB(16, 17, 23),
	top = Color3.fromRGB(22, 24, 34),
	side = Color3.fromRGB(19, 20, 29),
	card = Color3.fromRGB(27, 29, 41),
	accent = Color3.fromRGB(108, 92, 255),
	cyan = Color3.fromRGB(0, 225, 255),
	text = Color3.fromRGB(240, 242, 250),
	sub = Color3.fromRGB(150, 156, 178),
	btn = Color3.fromRGB(31, 34, 48),
	btnHover = Color3.fromRGB(42, 46, 65),
	border = Color3.fromRGB(50, 54, 76),
	danger = Color3.fromRGB(220, 68, 82),
}

local function corner(obj, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 8)
	c.Parent = obj
	return c
end

local function addStroke(obj, col, thickness, trans)
	local s = Instance.new("UIStroke")
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Color = col or C.border
	s.Thickness = thickness or 1
	s.Transparency = trans or 0.35
	s.Parent = obj
	return s
end

-- Vien neon (chi dung cho tieu de & diem nhan, tranh lam mo chu nho)
local NEON = Color3.fromRGB(0, 235, 255)
local neonStrokes = {}
local function neonText(obj, thickness)
	local s = Instance.new("UIStroke")
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	s.Color = NEON
	s.Thickness = thickness or 1
	s.Transparency = 0.25
	s.Parent = obj
	table.insert(neonStrokes, s)
	return s
end

-- Phong chu an toan da executor (dung Enum.Font san co de tranh loi mat chu / menu den tren Solara, Xeno, Volcano...)
local function setFont(obj, family, weight, fallback)
	if family == "Michroma" then
		obj.Font = fallback or Enum.Font.GothamBlack
	elseif weight == Enum.FontWeight.Bold or weight == Enum.FontWeight.ExtraBold then
		obj.Font = fallback or Enum.Font.GothamBold
	elseif weight == Enum.FontWeight.SemiBold or weight == Enum.FontWeight.Medium then
		obj.Font = fallback or Enum.Font.GothamMedium
	else
		obj.Font = fallback or Enum.Font.Gotham
	end
end

local WIN_W, WIN_H = 640, 430

-- Khung chinh
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(WIN_W, WIN_H)
main.Position = UDim2.new(0.5, -WIN_W / 2, 0.5, -WIN_H / 2)
main.BackgroundColor3 = C.bg
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = gui
corner(main, 10)

local stroke = addStroke(main, C.accent, 1.5, 0.3)

-- Nut noi mo lai Hub khi an (RightCtrl)
local reopenBtn = Instance.new("TextButton")
reopenBtn.Name = "ReopenHub"
reopenBtn.Size = UDim2.fromOffset(78, 30)
reopenBtn.Position = UDim2.new(0, 14, 0, 66)
reopenBtn.BackgroundColor3 = C.top
reopenBtn.Text = "B.AN HUB"
setFont(reopenBtn, "Michroma", Enum.FontWeight.Regular, Enum.Font.GothamBlack)
reopenBtn.TextSize = 11
reopenBtn.TextColor3 = C.cyan
reopenBtn.Visible = false
reopenBtn.Parent = gui
corner(reopenBtn, 8)
addStroke(reopenBtn, C.accent, 1.3, 0.2)
reopenBtn.MouseButton1Click:Connect(function()
	main.Visible = true
	reopenBtn.Visible = false
end)

-- Thanh tieu de (42px)
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 42)
top.BackgroundColor3 = C.top
top.BorderSizePixel = 0
top.Parent = main

do
	local topLine = Instance.new("Frame")
	topLine.Position = UDim2.new(0, 0, 1, -1)
	topLine.Size = UDim2.new(1, 0, 0, 1)
	topLine.BackgroundColor3 = C.border
	topLine.BorderSizePixel = 0
	topLine.Parent = top
end

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(14, 0)
title.Size = UDim2.fromOffset(150, 42)
setFont(title, "Michroma", Enum.FontWeight.Regular, Enum.Font.GothamBlack)
title.Text = "B.AN HUB"
title.TextSize = 16
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top
neonText(title, 1.4)

local seaBadge = Instance.new("TextLabel")
seaBadge.Name = "SeaBadge"
seaBadge.Position = UDim2.fromOffset(162, 10)
seaBadge.Size = UDim2.fromOffset(66, 22)
seaBadge.BackgroundColor3 = Color3.fromRGB(36, 32, 68)
seaBadge.BorderSizePixel = 0
setFont(seaBadge, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
seaBadge.Text = "SEA ?"
seaBadge.TextSize = 12
seaBadge.TextColor3 = C.cyan
seaBadge.Parent = top
corner(seaBadge, 6)
addStroke(seaBadge, C.accent, 1, 0.25)

do
	local topSub = Instance.new("TextLabel")
	topSub.BackgroundTransparency = 1
	topSub.Position = UDim2.fromOffset(238, 0)
	topSub.Size = UDim2.new(1, -320, 1, 0)
	setFont(topSub, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.Gotham)
	topSub.Text = "RightCtrl: An/Hien"
	topSub.TextSize = 13
	topSub.TextColor3 = C.sub
	topSub.TextXAlignment = Enum.TextXAlignment.Left
	topSub.Parent = top
end

local function topButton(txt, xOff, hoverCol)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(28, 26)
	b.Position = UDim2.new(1, xOff, 0.5, -13)
	b.BackgroundColor3 = C.btn
	b.Text = txt
	setFont(b, "TitilliumWeb", Enum.FontWeight.Bold)
	b.TextSize = 15
	b.TextColor3 = C.text
	b.AutoButtonColor = false
	b.Parent = top
	corner(b, 6)
	addStroke(b, C.border, 1, 0.4)
	b.MouseEnter:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.12), { BackgroundColor3 = hoverCol or C.btnHover }):Play()
	end)
	b.MouseLeave:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.12), { BackgroundColor3 = C.btn }):Play()
	end)
	return b
end

local closeBtn = topButton("X", -38, C.danger)
local minBtn = topButton("-", -72, C.btnHover)

-- Thanh trang thai ghim co dinh o day khung (luon nhin thay o moi tab)
local bottomBar = Instance.new("Frame")
bottomBar.Name = "BottomBar"
bottomBar.Position = UDim2.new(0, 0, 1, -28)
bottomBar.Size = UDim2.new(1, 0, 0, 28)
bottomBar.BackgroundColor3 = C.top
bottomBar.BorderSizePixel = 0
bottomBar.Parent = main

do
	local bottomLine = Instance.new("Frame")
	bottomLine.Size = UDim2.new(1, 0, 0, 1)
	bottomLine.BackgroundColor3 = C.border
	bottomLine.BorderSizePixel = 0
	bottomLine.Parent = bottomBar

	local statusDot = Instance.new("Frame")
	statusDot.Position = UDim2.new(0, 12, 0.5, -4)
	statusDot.Size = UDim2.fromOffset(8, 8)
	statusDot.BackgroundColor3 = C.cyan
	statusDot.BorderSizePixel = 0
	statusDot.Parent = bottomBar
	corner(statusDot, 4)
end

local pinnedStatus = Instance.new("TextLabel")
pinnedStatus.Position = UDim2.fromOffset(26, 0)
pinnedStatus.Size = UDim2.new(1, -36, 1, 0)
pinnedStatus.BackgroundTransparency = 1
setFont(pinnedStatus, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
pinnedStatus.TextSize = 13
pinnedStatus.TextColor3 = C.text
pinnedStatus.TextXAlignment = Enum.TextXAlignment.Left
pinnedStatus.TextTruncate = Enum.TextTruncate.AtEnd
pinnedStatus.Text = "Trang thai: San sang"
pinnedStatus.Parent = bottomBar

-- Thanh ben (Sidebar 148px)
local side = Instance.new("ScrollingFrame")
side.Position = UDim2.fromOffset(0, 42)
side.Size = UDim2.new(0, 148, 1, -70)
side.BackgroundColor3 = C.side
side.BorderSizePixel = 0
side.ScrollBarThickness = 2
side.ScrollBarImageColor3 = C.accent
side.AutomaticCanvasSize = Enum.AutomaticSize.Y
side.CanvasSize = UDim2.new()
side.Parent = main

do
	local sideDivider = Instance.new("Frame")
	sideDivider.Name = "SideDivider"
	sideDivider.Position = UDim2.fromOffset(148, 42)
	sideDivider.Size = UDim2.new(0, 1, 1, -70)
	sideDivider.BackgroundColor3 = C.border
	sideDivider.BorderSizePixel = 0
	sideDivider.Parent = main

	local sideList = Instance.new("UIListLayout")
	sideList.Padding = UDim.new(0, 5)
	sideList.HorizontalAlignment = Enum.HorizontalAlignment.Center
	sideList.Parent = side

	local sidePad = Instance.new("UIPadding")
	sidePad.PaddingTop = UDim.new(0, 8)
	sidePad.PaddingBottom = UDim.new(0, 8)
	sidePad.Parent = side
end

-- Vung noi dung chinh
local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(156, 48)
content.Size = UDim2.new(1, -162, 1, -80)
content.BackgroundTransparency = 1
content.Parent = main

-- He thong tab voi thanh sang ben trai
local pages, tabButtons, tabBars = {}, {}, {}
local activeTabName = nil

local function selectTab(name)
	activeTabName = name
	for n, page in pairs(pages) do
		local isAct = (n == name)
		page.Visible = isAct
		tabButtons[n].BackgroundColor3 = isAct and Color3.fromRGB(40, 38, 68) or Color3.fromRGB(24, 26, 36)
		tabButtons[n].TextColor3 = isAct and Color3.fromRGB(255, 255, 255) or C.sub
		if tabBars[n] then tabBars[n].Visible = isAct end
	end
end

local function addTab(name, icon)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -14, 0, 32)
	b.BackgroundColor3 = Color3.fromRGB(24, 26, 36)
	b.AutoButtonColor = false
	b.Text = (icon and (icon .. "  ") or "") .. name
	setFont(b, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
	b.TextSize = 14
	b.TextColor3 = C.sub
	b.TextXAlignment = Enum.TextXAlignment.Left
	b.Parent = side
	corner(b, 7)
	local bp = Instance.new("UIPadding")
	bp.PaddingLeft = UDim.new(0, 12)
	bp.Parent = b

	local bar = Instance.new("Frame")
	bar.Position = UDim2.new(0, -12, 0.5, -9)
	bar.Size = UDim2.fromOffset(3, 18)
	bar.BackgroundColor3 = C.cyan
	bar.BorderSizePixel = 0
	bar.Visible = false
	bar.Parent = b
	corner(bar, 2)

	b.MouseEnter:Connect(function()
		if activeTabName ~= name then b.BackgroundColor3 = C.btn end
	end)
	b.MouseLeave:Connect(function()
		if activeTabName ~= name then b.BackgroundColor3 = Color3.fromRGB(24, 26, 36) end
	end)

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.fromScale(1, 1)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.ScrollBarImageColor3 = C.accent
	page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	page.CanvasSize = UDim2.new()
	page.Visible = false
	page.Parent = content

	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 2)
	pad.PaddingBottom = UDim.new(0, 10)
	pad.PaddingLeft = UDim.new(0, 2)
	pad.PaddingRight = UDim.new(0, 8)
	pad.Parent = page

	local list = Instance.new("UIListLayout")
	list.Padding = UDim.new(0, 6)
	list.SortOrder = Enum.SortOrder.LayoutOrder
	list.Parent = page

	pages[name], tabButtons[name], tabBars[name] = page, b, bar
	b.MouseButton1Click:Connect(function() selectTab(name) end)
	return page
end

-- 11 tab gon gang theo phong cach Redz / Banana Hub
local homePage = addTab("Home", "⌂")
local kaitunPage = addTab("Kaitun", "♛")
local mainPage = addTab("Farm", "⚔")
local bossPage = addTab("Boss / Event", "☠")
local statsPage = addTab("Stats", "★")
local raidPage = addTab("Raid", "⚡")
local shopPage = addTab("Fruit / Shop", "❖")
local pvpPage = addTab("PvP", "◎")
local tpPage = addTab("Teleport", "➤")
local multiPage = addTab("Multi-Acc", "⊞")
local settingsPage = addTab("Settings", "⚙")

do
	local welcome = Instance.new("TextLabel")
	welcome.Size = UDim2.new(1, 0, 0, 26)
	welcome.BackgroundTransparency = 1
	setFont(welcome, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
	welcome.TextSize = 15
	welcome.TextXAlignment = Enum.TextXAlignment.Left
	welcome.TextColor3 = C.text
	welcome.Text = "Chao " .. player.Name .. " — B.an Hub (Sea 1 -> Sea 3)"
	welcome.Parent = homePage
end

local function makeSection(text, page, order)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 24)
	holder.BackgroundTransparency = 1
	if order then holder.LayoutOrder = order end
	holder.Parent = page

	local bar = Instance.new("Frame")
	bar.Position = UDim2.new(0, 0, 0.5, -6)
	bar.Size = UDim2.fromOffset(3, 12)
	bar.BackgroundColor3 = C.cyan
	bar.BorderSizePixel = 0
	bar.Parent = holder
	corner(bar, 2)

	local l = Instance.new("TextLabel")
	l.Position = UDim2.fromOffset(9, 0)
	l.Size = UDim2.new(1, -10, 1, 0)
	l.BackgroundTransparency = 1
	setFont(l, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
	l.TextSize = 13
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextColor3 = Color3.fromRGB(150, 215, 255)
	l.Text = string.upper(text)
	l.Parent = holder

	local line = Instance.new("Frame")
	line.Position = UDim2.new(0, 0, 1, -1)
	line.Size = UDim2.new(1, 0, 0, 1)
	line.BackgroundColor3 = C.border
	line.BackgroundTransparency = 0.45
	line.BorderSizePixel = 0
	line.Parent = holder
	return holder
end

-- Hang 2 cot gon gang cho cac cap nut
local function makeRow2(page, order)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 34)
	row.BackgroundTransparency = 1
	if order then row.LayoutOrder = order end
	row.Parent = page
	local gl = Instance.new("UIGridLayout")
	gl.CellSize = UDim2.new(0.5, -3, 1, 0)
	gl.CellPadding = UDim2.fromOffset(6, 0)
	gl.FillDirectionMaxCells = 2
	gl.Parent = row
	return row
end

selectTab("Home")

-- Keo tha cua so
do
	local dragging, dragStart, startPos
	top.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos = true, input.Position, main.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - dragStart
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

-- Thu nho / dong
local minimized = false
minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	side.Visible = not minimized
	local sd = main:FindFirstChild("SideDivider")
	if sd then sd.Visible = not minimized end
	content.Visible = not minimized
	bottomBar.Visible = not minimized
	TweenService:Create(main, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
		Size = minimized and UDim2.fromOffset(WIN_W, 42) or UDim2.fromOffset(WIN_W, WIN_H)
	}):Play()
end)

closeBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

-- Phim tat an/hien (RightCtrl) + nut noi reopenBtn
UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.RightControl and gui.Parent then
		main.Visible = not main.Visible
		local qh = getgenv().BanHub and getgenv().BanHub.PvP and getgenv().BanHub.PvP.quickHud
		reopenBtn.Visible = (not main.Visible) and (not qh)
	end
end)

-- Hieu ung neon nhap nhay (doi mau cyan <-> tim)
task.spawn(function()
	local t = 0
	while gui.Parent do
		t += task.wait()
		local a = (math.sin(t * 2) + 1) / 2
		local col = Color3.fromRGB(0, 255, 255):Lerp(Color3.fromRGB(170, 80, 255), a)
		for _, s in ipairs(neonStrokes) do
			s.Color = col
			s.Transparency = 0.05 + 0.25 * (1 - a)
		end
	end
end)

-- ================= AUTO FARM LEVEL (Sea 1 -> Sea 3) =================
-- Tat toan bo chuc nang cua ban hub cu (neu chay lai script)
if getgenv().BanHub then
	pcall(function()
		if getgenv().BanHub.CleanupAll then getgenv().BanHub.CleanupAll() end
		if getgenv().BanHub.Farm then getgenv().BanHub.Farm.onToggle = nil end
		if getgenv().BanHub.FarmToggle then getgenv().BanHub.FarmToggle.Set(false) end
		if getgenv().BanHub.Raid then getgenv().BanHub.Raid.on = false end
		if getgenv().BanHub.Mover then getgenv().BanHub.Mover.active = false end
		if getgenv().BanHub.PvP and getgenv().BanHub.PvP.cleanup then getgenv().BanHub.PvP.cleanup() end
	end)
end

local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local CommF = (RS:FindFirstChild("Remotes") and RS.Remotes:FindFirstChild("CommF_"))
	or (RS:WaitForChild("Remotes", 5) and RS.Remotes:WaitForChild("CommF_", 5))
local QuestData = {}
-- Nap QuestData o luong nen (KHONG goi require() tren luong chinh -> tranh treo / menu den xi tren JJSploit, Xeno, Solara!)
task.spawn(function()
	local okQ, qm = pcall(function()
		local mod = RS:FindFirstChild("Quests") or RS:WaitForChild("Quests", 5)
		return mod and require(mod) or nil
	end)
	if okQ and type(qm) == "table" then
		for k, v in pairs(qm) do QuestData[k] = v end
	end
end)

-- Tu nhan dien Sea 1 / Sea 2 / Sea 3 (kiem tra ca PlaceId lan ten Map/Locations)
local function detectSea()
	local pid = game.PlaceId
	if pid == 7449423635 or pid == 100117331123089 then return 3 end
	if pid == 4442272183 or pid == 79091703265657 then return 2 end
	if pid == 2753915549 then return 1 end
	local map = workspace:FindFirstChild("Map")
	if map then
		if map:FindFirstChild("Boat Castle") or map:FindFirstChild("Turtle") or map:FindFirstChild("FloatingTurtle") then return 3 end
		if map:FindFirstChild("Dressrosa") or map:FindFirstChild("CircleIsland") then return 2 end
	end
	local loc = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")
	if loc then
		if loc:FindFirstChild("Port Town") or loc:FindFirstChild("Floating Turtle") or loc:FindFirstChild("Castle on the Sea") then return 3 end
		if loc:FindFirstChild("Kingdom of Rose") or loc:FindFirstChild("Green Zone") or loc:FindFirstChild("Forgotten Island") then return 2 end
	end
	return 1
end

local SEA = detectSea()
local SEA_NAME = "Sea " .. tostring(SEA)
seaBadge.Text = "SEA " .. tostring(SEA)

-- Quest key -> { npc = ten NPC giao quest, sea = 1/2/3 }
local QUEST_INFO = {
	-- === SEA 1 (Lv 0 - 700) ===
	BanditQuest1 = { npc = "Bandit Quest Giver", sea = 1 },
	MarineQuest = { npc = "Marine Leader", sea = 1 },
	JungleQuest = { npc = "Adventurer", sea = 1 },
	BuggyQuest1 = { npc = "Pirate Adventurer", sea = 1 },
	DesertQuest = { npc = "Desert Adventurer", sea = 1 },
	SnowQuest = { npc = "Villager", sea = 1 },
	MarineQuest2 = { npc = "Marine", sea = 1 },
	SkyQuest = { npc = "Sky Adventurer", sea = 1 },
	PrisonerQuest = { npc = "Jail Keeper", sea = 1 },
	ImpelQuest = { npc = "Head Jailer", sea = 1 },
	ColosseumQuest = { npc = "Colosseum Quest Giver", sea = 1 },
	MagmaQuest = { npc = "The Mayor", sea = 1 },
	FishmanQuest = { npc = "King Neptune", sea = 1 },
	SkyExp1Quest = { npc = "Mole", sea = 1 },
	SkyExp2Quest = { npc = "Sky Quest Giver 2", sea = 1 },
	FountainQuest = { npc = "Freebooter", sea = 1 },
	-- === SEA 2 (Lv 700 - 1500) ===
	Area1Quest = { npc = "Area 1 Quest Giver", sea = 2 },
	Area2Quest = { npc = "Area 2 Quest Giver", sea = 2 },
	MarineQuest3 = { npc = "Marine Quest Giver", sea = 2 },
	ZombieQuest = { npc = "Graveyard Quest Giver", sea = 2 },
	SnowMountainQuest = { npc = "Snow Quest Giver", sea = 2 },
	IceSideQuest = { npc = "Ice Quest Giver", sea = 2 },
	FireSideQuest = { npc = "Fire Quest Giver", sea = 2 },
	ShipQuest1 = { npc = "Rear Crew Quest Giver", sea = 2 },
	ShipQuest2 = { npc = "Front Crew Quest Giver", sea = 2 },
	FrostQuest = { npc = "Frost Quest Giver", sea = 2 },
	ForgottenQuest = { npc = "Forgotten Quest Giver", sea = 2 },
	-- === SEA 3 (Lv 1500 - Max) ===
	PiratePortQuest = { npc = "Pirate Port Quest Giver", sea = 3 },
	DragonCrewQuest = { npc = "Dragon Crew Quest Giver", sea = 3 },
	VenomCrewQuest = { npc = "Hydra Town Quest Giver", sea = 3 },
	MarineTreeIsland = { npc = "Marine Tree Quest Giver", sea = 3 },
	DeepForestIsland3 = { npc = "Turtle Adventure Quest Giver", sea = 3 },
	DeepForestIsland = { npc = "Deep Forest Quest Giver", sea = 3 },
	DeepForestIsland2 = { npc = "Deep Forest Area 2 Quest Giver", sea = 3 },
	HauntedQuest1 = { npc = "Haunted Castle Quest Giver 1", sea = 3 },
	HauntedQuest2 = { npc = "Haunted Castle Quest Giver 2", sea = 3 },
	NutsIslandQuest = { npc = "Peanut Quest Giver", sea = 3 },
	IceCreamIslandQuest = { npc = "Ice Cream Quest Giver", sea = 3 },
	CakeQuest1 = { npc = "Cake Quest Giver 1", sea = 3 },
	CakeQuest2 = { npc = "Cake Quest Giver 2", sea = 3 },
	ChocQuest1 = { npc = "Chocolate Quest Giver 1", sea = 3 },
	ChocQuest2 = { npc = "Chocolate Quest Giver 2", sea = 3 },
	CandyQuest1 = { npc = "Candy Cane Quest Giver", sea = 3 },
	TikiQuest1 = { npc = "Tiki Quest Giver 1", sea = 3 },
	TikiQuest2 = { npc = "Tiki Quest Giver 2", sea = 3 },
	TikiQuest3 = { npc = "Tiki Quest Giver 3", sea = 3 },
	SubmergedQuest1 = { npc = "Submerged Quest Giver 1", sea = 3 },
	SubmergedQuest2 = { npc = "Submerged Quest Giver 2", sea = 3 },
	SubmergedQuest3 = { npc = "Submerged Quest Giver 3", sea = 3 },
}

local Farm = {
	on = false, retreat = true, speed = 220, height = 6, weapon = "Melee", detect = false, cur = nil,
	hitbox = true, hitboxSize = 50, hitHeight = 12,
	skills = true,
	bring = true,
	direct = true,
}
local statusLabel

local extraStatus = {}
local function setStatus(s)
	local txt = "Trang thai: " .. s
	if pinnedStatus then pinnedStatus.Text = txt end
	if statusLabel then statusLabel.Text = txt end
	for _, l in ipairs(extraStatus) do l.Text = txt end
end

local function getHRP()
	local c = player.Character
	return c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
end

-- Vi tri NPC du phong (day du Sea 1, Sea 2, Sea 3)
local NPC_POS = {
	-- Sea 1
	["Bandit Quest Giver"] = Vector3.new(1059.37, 15.45, 1550.42),
	["Marine Leader"] = Vector3.new(-2708.50, 24.52, 2104.24),
	["Adventurer"] = Vector3.new(-1598.09, 35.55, 153.38),
	["Pirate Adventurer"] = Vector3.new(-1141.07, 4.10, 3831.55),
	["Desert Adventurer"] = Vector3.new(894.49, 5.14, 4392.43),
	["Villager"] = Vector3.new(1389.74, 88.15, -1298.91),
	["Marine"] = Vector3.new(-5039.59, 27.35, 4324.68),
	["Sky Adventurer"] = Vector3.new(-4839.53, 716.37, -2619.44),
	["Jail Keeper"] = Vector3.new(5308.93, 1.66, 475.12),
	["Head Jailer"] = Vector3.new(5191.86, 2.84, 686.44),
	["Colosseum Quest Giver"] = Vector3.new(-1580.05, 6.35, -2986.48),
	["The Mayor"] = Vector3.new(-5313.37, 10.95, 8515.29),
	["King Neptune"] = Vector3.new(61122.65, 18.50, 1569.40),
	["Mole"] = Vector3.new(-7859.10, 5544.19, -381.48),
	["Sky Quest Giver 2"] = Vector3.new(-7906.82, 5634.66, -1411.99),
	["Freebooter"] = Vector3.new(5259.82, 37.35, 4050.03),
	["Military Detective"] = Vector3.new(4849.29, 5.65, 719.61),
	["Experienced Captain"] = Vector3.new(-1441.52, 7.29, -2884.12),
	-- Sea 2
	["Area 1 Quest Giver"] = Vector3.new(-429.5, 71.8, 1836.2),
	["Area 2 Quest Giver"] = Vector3.new(638.4, 71.8, 918.2),
	["Marine Quest Giver"] = Vector3.new(-2440.8, 71.7, -3216.1),
	["Graveyard Quest Giver"] = Vector3.new(-5497.1, 47.6, -795.2),
	["Snow Quest Giver"] = Vector3.new(609.9, 400.1, -5372.3),
	["Ice Quest Giver"] = Vector3.new(-6231.3, 80.9, -4851.3),
	["Fire Quest Giver"] = Vector3.new(-5403.4, 28.3, -5371.7),
	["Rear Crew Quest Giver"] = Vector3.new(1040.6, 121.4, 32909.1),
	["Front Crew Quest Giver"] = Vector3.new(974.1, 124.9, 33253.6),
	["Frost Quest Giver"] = Vector3.new(5667.7, 26.8, -6486.1),
	["Forgotten Quest Giver"] = Vector3.new(-3054.44, 235.54, -10142.82),
	["Bartilo"] = Vector3.new(-1836.9, 10.6, 1689.5),
	["King Red Head"] = Vector3.new(-1928.5, 12.2, 1738.3),
	["Mr. Captain"] = Vector3.new(-1906.1, 5.5, -2532.9),
	["Sea Captain"] = Vector3.new(109.6, 18.4, 2832.6),
	-- Sea 3
	["Pirate Port Quest Giver"] = Vector3.new(-290.08, 42.90, 5581.59),
	["Submerged Quest Giver 1"] = Vector3.new(10780.6, -2088.4, 9260.5),
	["Submerged Quest Giver 2"] = Vector3.new(10883.6, -2086.9, 10034.0),
	["Submerged Quest Giver 3"] = Vector3.new(9637.3, -1993.1, 9616.3),
	["Submarine Worker"] = Vector3.new(-16269.4, 24, 1371.7),
	["Dragon Crew Quest Giver"] = Vector3.new(6735.1, 127.0, -711.1),
	["Hydra Town Quest Giver"] = Vector3.new(5214.3, 1000.5, 759.5),
	["Marine Tree Quest Giver"] = Vector3.new(2485.7, 73.3, -6788.6),
	["Deep Forest Quest Giver"] = Vector3.new(-13234.0, 331.5, -7625.4),
	["Deep Forest Area 2 Quest Giver"] = Vector3.new(-12680.4, 390.0, -9902.0),
	["Turtle Adventure Quest Giver"] = Vector3.new(-10581.7, 330.9, -8761.2),
	["Haunted Castle Quest Giver 1"] = Vector3.new(-9479.2, 141.2, 5566.1),
	["Haunted Castle Quest Giver 2"] = Vector3.new(-9517.0, 172.0, 6078.5),
	["Peanut Quest Giver"] = Vector3.new(-2105.5, 37.3, -10195.5),
	["Ice Cream Quest Giver"] = Vector3.new(-819.4, 64.9, -10967.3),
	["Cake Quest Giver 1"] = Vector3.new(-2022.3, 36.9, -12031.0),
	["Cake Quest Giver 2"] = Vector3.new(-1928.3, 37.7, -12840.6),
	["Chocolate Quest Giver 1"] = Vector3.new(231.8, 23.9, -12200.3),
	["Chocolate Quest Giver 2"] = Vector3.new(151.2, 23.9, -12774.6),
	["Candy Cane Quest Giver"] = Vector3.new(-1164.5, 59.3, -14492.6),
	["Tiki Quest Giver 1"] = Vector3.new(-16548.8, 55.6, -172.8),
	["Tiki Quest Giver 2"] = Vector3.new(-16541.0, 54.8, 1051.5),
	["Tiki Quest Giver 3"] = Vector3.new(-16665.2, 104.6, 1579.7),
	["Elite Hunter"] = Vector3.new(-5418.9, 313.7, -2826.2),
	["Mysterious Scientist"] = (SEA == 2) and Vector3.new(-6561.4, 309.3, -4749.1) or Vector3.new(-5008.5, 313.9, -2817.1),
	["Mysterious Entity"] = (SEA == 2) and Vector3.new(244.5, 0.7, 1807.5) or Vector3.new(-11560.2, 48.4, -7600.3),
}

local function findNPC(name)
	local m = (workspace:FindFirstChild("NPCs") and workspace.NPCs:FindFirstChild(name))
		or (RS:FindFirstChild("NPCs") and RS.NPCs:FindFirstChild(name))
	if m then
		local cf = m:GetPivot()
		NPC_POS[name] = cf.Position
		return cf
	end
	if NPC_POS[name] then return CFrame.new(NPC_POS[name]) end
end

local function onSubmerged()
	local hrp = getHRP()
	return SEA == 3 and hrp ~= nil and hrp.Position.Y < -1500
end

local function inUnderwaterCity()
	local hrp = getHRP()
	return SEA == 1 and hrp ~= nil and hrp.Position.X > 50000
end

local function inUpperYard()
	local hrp = getHRP()
	return SEA == 1 and hrp ~= nil and hrp.Position.Y > 4000
end

local function inCursedShip()
	local hrp = getHRP()
	return SEA == 2 and hrp ~= nil and hrp.Position.Z > 25000
end

-- Chon quest tot nhat cho Sea hien tai (Sea 1 / Sea 2 / Sea 3)
local function pickQuest(allowSub)
	local lv = player.Data.Level.Value
	local onSub = onSubmerged()
	local isMarine = player.Team and player.Team.Name == "Marines"
	local best
	for key, list in pairs(QuestData) do
		local info = QUEST_INFO[key]
		if info and info.sea == SEA then
			-- Sea 1 Lv 0-9: Marines dung MarineQuest, Pirates dung BanditQuest1
			local skipTeam = (SEA == 1 and ((isMarine and key == "BanditQuest1") or (not isMarine and key == "MarineQuest")))
			if not skipTeam and (allowSub or onSub or not key:find("Submerged")) then
				for idx, q in pairs(list) do
					local mob, count = next(q.Task or {})
					if mob and q.LevelReq and q.LevelReq <= lv and count > 1 and count < 40 then
						if not best or q.LevelReq > best.req then
							best = { key = key, idx = idx, mob = mob, count = count, req = q.LevelReq, npc = info.npc }
						end
					end
				end
			end
		end
	end
	return best
end

-- Trang thai dung chung: farm / raid / bay teleport / che do mo rong
local Raid = { on = false, awaken = true, fruit = "Flame", useFruit = true, maxFruitValue = 1000000 }
local Mover = { active = false }
local ExtraFarm = {
	boss = false, bossName = "Tat ca Boss", bossQuest = true,
	mastery = false, masteryWeapon = "Blox Fruit", masteryHpPct = 25,
	chest = false, chestHop = false,
	bones = false, autoRandomBones = false,
	katakuri = false,
	elite = false,
	factory = false,
	pirateRaid = false,
	sea2Unlock = false,
	sea3Unlock = false,
	collectFruit = false,
	secret = false,
	secretAutoSea1 = false,
	secretEsp = false,
	secretHop = false,
	secretTarget = "Tu dong (chua xong)",
	secretState = { done = 0, total = 39, cap = 2800, todo = {}, all = {} },
	kaitun = false,
	fruitFarm = false,
	autoRandom = false,
	autoStore = false,
	candy = false,
}
local function anyExtraFarm()
	return ExtraFarm.boss or ExtraFarm.mastery or ExtraFarm.chest or ExtraFarm.bones
		or ExtraFarm.katakuri or ExtraFarm.elite or ExtraFarm.factory or ExtraFarm.pirateRaid
		or ExtraFarm.sea2Unlock or ExtraFarm.sea3Unlock or ExtraFarm.collectFruit
		or ExtraFarm.secret or ExtraFarm.kaitun or ExtraFarm.fruitFarm or ExtraFarm.candy
end
local function isBusy()
	return Farm.on or Raid.on or Mover.active or anyExtraFarm()
end

-- Noclip khi farm / raid / teleport / PvP bay theo nguoi choi
RunService.Stepped:Connect(function()
	if ExtraFarm._pauseNoclip then return end
	local pvpFly = ExtraFarm._pvpRef and ExtraFarm._pvpRef.flyFollow == true
	if not isBusy() and not pvpFly then return end
	local c = player.Character
	if c then
		for _, p in ipairs(c:GetDescendants()) do
			if p:IsA("BasePart") then p.CanCollide = false end
		end
	end
end)

local function setFloat(on)
	local hrp = getHRP()
	if not hrp then return end
	local bv = hrp:FindFirstChild("BanFloat")
	if on and not bv then
		bv = Instance.new("BodyVelocity")
		bv.Name = "BanFloat"
		bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
		bv.Velocity = Vector3.zero
		bv.Parent = hrp
	elseif not on and bv then
		bv:Destroy()
	end
end

-- Bay toi vi tri voi toc do Farm.speed
local function moveStraight(cf)
	local lastPos
	while isBusy() do
		local hrp = getHRP()
		if not hrp then return false end
		local drift = lastPos and (hrp.Position - lastPos).Magnitude or 0
		if drift > 1.5 then
			Farm.pulls = (Farm.pulls or 0) + 1
			Farm.maxPull = math.max(Farm.maxPull or 0, drift)
		end
		if lastPos and drift > 25 then
			Farm.speed = math.max(120, Farm.speed - 30)
			warn("[B.an hub] Bi keo nguoc, giam toc con " .. Farm.speed)
			if Farm.onSpeedChanged then Farm.onSpeedChanged() end
			task.wait(1)
			lastPos = nil
			continue
		end
		local d = cf.Position - hrp.Position
		local dist = d.Magnitude
		if dist < 4 then
			hrp.CFrame = cf
			return true
		end
		local dt = math.min(RunService.Heartbeat:Wait(), 1 / 30)
		local newPos = hrp.Position + d.Unit * math.min(dist, Farm.speed * dt)
		hrp.CFrame = CFrame.new(newPos)
		hrp.AssemblyLinearVelocity = Vector3.zero
		lastPos = newPos
	end
	return false
end

local CRUISE_Y = 250
local function requestEntrance(pos)
	pcall(function() CommF:InvokeServer("requestEntrance", pos) end)
	task.wait(0.6)
end

local function moveTo(cf)
	local hrp = getHRP()
	if not hrp then return false end
	local from, to = hrp.Position, cf.Position
	-- Tu dong di cong dich chuyen khi chuyen vung dac biet (Underwater City / Upper Yard / Cursed Ship)
	if SEA == 1 then
		if to.X > 50000 and from.X < 50000 then
			requestEntrance(Vector3.new(61163.85, 11.68, 1819.78))
			hrp = getHRP() if not hrp then return false end
			from = hrp.Position
		elseif to.X < 50000 and from.X > 50000 then
			requestEntrance(Vector3.new(3864.68, 6.73, -1926.21))
			hrp = getHRP() if not hrp then return false end
			from = hrp.Position
		elseif to.Y > 4000 and from.Y < 4000 then
			requestEntrance(Vector3.new(-7894.62, 5547.14, -380.29))
			hrp = getHRP() if not hrp then return false end
			from = hrp.Position
		elseif to.Y < 4000 and from.Y > 4000 then
			requestEntrance(Vector3.new(-4607.82, 872.54, -1667.56))
			hrp = getHRP() if not hrp then return false end
			from = hrp.Position
		end
	elseif SEA == 2 then
		if to.Z > 25000 and from.Z < 25000 then
			requestEntrance(Vector3.new(923.21, 126.98, 32852.83))
			hrp = getHRP() if not hrp then return false end
			from = hrp.Position
		elseif to.Z < 25000 and from.Z > 25000 then
			requestEntrance(Vector3.new(-6508.56, 89.03, -132.84))
			hrp = getHRP() if not hrp then return false end
			from = hrp.Position
		end
	end

	local flat = Vector3.new(to.X - from.X, 0, to.Z - from.Z).Magnitude
	Farm.pulls, Farm.maxPull = 0, 0
	local moveOk = true
	local insideSpecial = (from.Y < -1500 or to.Y < -1500)
		or (SEA == 2 and (from.Z > 25000 or to.Z > 25000))
		or (SEA == 1 and (from.X > 50000 or to.X > 50000))
	if flat > 300 and not insideSpecial then
		local y = math.max(CRUISE_Y, from.Y, to.Y)
		moveOk = moveStraight(CFrame.new(from.X, y, from.Z)) and moveStraight(CFrame.new(to.X, y, to.Z))
	elseif flat > 300 then
		local y = math.max(from.Y, to.Y) + 35
		moveOk = moveStraight(CFrame.new(from.X, y, from.Z)) and moveStraight(CFrame.new(to.X, y, to.Z))
	end
	moveOk = moveOk and moveStraight(cf)
	if flat > 300 then
		print(("[B.an hub] bay %.0f stud, bi keo nhe %d lan (max %.1f stud), toc %d"):format(flat, Farm.pulls, Farm.maxPull, Farm.speed))
	end
	return moveOk
end

local questWin
local function questProgress()
	if not (questWin and questWin.Parent) then
		questWin = player.PlayerGui:FindFirstChild("QuestWindow", true)
	end
	if not questWin or not questWin.Visible then return false end
	for _, d in ipairs(questWin:GetDescendants()) do
		if d:IsA("TextLabel") and d.Visible then
			local a, b = d.Text:match("%((%d+)/(%d+)%)")
			if a then return true, tonumber(a), tonumber(b), d.Text end
		end
	end
	return false
end

local function equip(weaponType, noFallback)
	local targetType = weaponType or Farm.weapon
	local c = player.Character
	local hum = c and c:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local held = c:FindFirstChildOfClass("Tool")
	if held and held.ToolTip == targetType then return held end
	for _, t in ipairs(player.Backpack:GetChildren()) do
		if t:IsA("Tool") and t.ToolTip == targetType then
			hum:EquipTool(t)
			return t
		end
	end
	if not noFallback and targetType ~= "Melee" then
		if held and held.ToolTip == "Melee" then return held end
		for _, t in ipairs(player.Backpack:GetChildren()) do
			if t:IsA("Tool") and t.ToolTip == "Melee" then
				hum:EquipTool(t)
				return t
			end
		end
	end
end

local function buso()
	local c = player.Character
	if c and not c:FindFirstChild("HasBuso") then
		pcall(function() CommF:InvokeServer("Buso") end)
	end
end

local VIM = game:GetService("VirtualInputManager")
local function clickPoint()
	local vp = workspace.CurrentCamera.ViewportSize
	local candidates = {
		Vector2.new(vp.X * 0.5, vp.Y * 0.22),
		Vector2.new(vp.X * 0.2, vp.Y * 0.5),
		Vector2.new(vp.X * 0.8, vp.Y * 0.5),
		Vector2.new(vp.X * 0.5, vp.Y * 0.8),
	}
	local mp, ms = main.AbsolutePosition, main.AbsoluteSize
	for _, pt in ipairs(candidates) do
		local onHub = main.Visible and pt.X >= mp.X and pt.X <= mp.X + ms.X and pt.Y >= mp.Y and pt.Y <= mp.Y + ms.Y
		local blocked = onHub
		if not blocked then
			for _, g in ipairs(player.PlayerGui:GetGuiObjectsAtPosition(pt.X, pt.Y)) do
				if g:IsA("GuiButton") and g.Visible then blocked = true break end
			end
		end
		if not blocked then return pt end
	end
	return candidates[1]
end

local function attackClick()
	local pt = clickPoint()
	pcall(function()
		VIM:SendMouseButtonEvent(pt.X, pt.Y, 0, true, game, 0)
		task.wait(0.03)
		VIM:SendMouseButtonEvent(pt.X, pt.Y, 0, false, game, 0)
	end)
end

local function stripMobName(s)
	if type(s) ~= "string" then return "" end
	return (s:gsub("%s*%[Lv%.%s*%d+%]%s*", ""):gsub("%s*%[Boss%]%s*", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function mobNameMatch(mobName, target)
	return mobName == target or stripMobName(mobName) == target
end

local MOB_SPAWN_CACHE = {
	-- Du phong toa do cho cac quai xa NPC co the da bi Blox Fruits go khoi EnemySpawns khi vua mo Hub
	["Gorilla"] = {
		CFrame.new(-1401.1, 26.5, -464.0),
		CFrame.new(-1387.3, 14.5, -577.8),
		CFrame.new(-1266.6, 14.5, -462.0),
		CFrame.new(-1198.4, 17.3, -689.8),
	},
	["The Gorilla King"] = {
		CFrame.new(-1193.9, 10.7, -549.8),
	},
}
local MOB_LAST_POS = {}

local function recordSpawnPart(s)
	if not s then return end
	local base = stripMobName(s.Name)
	if base == "" then return end
	local cf = s:IsA("BasePart") and s.CFrame or (s:IsA("Model") and s:GetPivot()) or nil
	if not cf then return end
	local list = MOB_SPAWN_CACHE[base]
	if not list then
		list = {}
		MOB_SPAWN_CACHE[base] = list
	end
	for _, existing in ipairs(list) do
		if (existing.Position - cf.Position).Magnitude < 12 then return end
	end
	table.insert(list, cf)
end

-- Quet & luu vinh vien toa do EnemySpawns ngay khi load (vi Blox Fruits se go part khoi EnemySpawns khi quai dang spawn!)
pcall(function()
	local wo = workspace:FindFirstChild("_WorldOrigin")
	local spawns = wo and wo:FindFirstChild("EnemySpawns")
	if spawns then
		for _, s in ipairs(spawns:GetChildren()) do recordSpawnPart(s) end
		spawns.ChildAdded:Connect(recordSpawnPart)
	end
end)

local farmSkipMobs = {}
local function getMob(name)
	local hrp = getHRP()
	if not hrp then return nil end
	local now = os.clock()
	local best, bd
	for _, m in ipairs(workspace.Enemies:GetChildren()) do
		if mobNameMatch(m.Name, name) and not (farmSkipMobs[m] and now < farmSkipMobs[m]) then
			local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 then
				MOB_LAST_POS[name] = CFrame.new(r.Position)
				local d = (r.Position - hrp.Position).Magnitude
				if not bd or d < bd then best, bd = m, d end
			end
		end
	end
	return best
end

local mobSpawnCursor = {}
local function mobSpawnCF(name)
	-- 1. Cap nhat them tu EnemySpawns neu dang co
	local wo = workspace:FindFirstChild("_WorldOrigin")
	local spawns = wo and wo:FindFirstChild("EnemySpawns")
	if spawns then
		for _, s in ipairs(spawns:GetChildren()) do
			if mobNameMatch(s.Name, name) then recordSpawnPart(s) end
		end
	end
	-- 2. Dung cache toa do spawn (xoay vong qua cac diem spawn de khong dung cho o 1 diem trong)
	local list = MOB_SPAWN_CACHE[name]
	if list and #list > 0 then
		local idx = ((mobSpawnCursor[name] or 0) % #list) + 1
		mobSpawnCursor[name] = idx
		return list[idx]
	end
	-- 3. Du phong: vi tri cuoi cung da thay quai nay
	if MOB_LAST_POS[name] then return MOB_LAST_POS[name] end
	-- 4. Du phong: tim trong ReplicatedStorage
	for _, m in ipairs(RS:GetChildren()) do
		if mobNameMatch(m.Name, name) and m:IsA("Model") then return m:GetPivot() end
	end
end

local SUB_WORKER_POS = Vector3.new(-16269.4, 24, 1371.7)
local function travelToSubmerged()
	local npc = findNPC("Submarine Worker")
	local pos = npc and npc.Position or SUB_WORKER_POS
	setStatus("Bay toi Submarine Worker")
	if not moveTo(CFrame.new(pos + Vector3.new(0, 3, 0))) then return true end
	task.wait(0.5)
	setStatus("Di tau ngam xuong Submerged Island...")
	local subOk, res = pcall(function()
		return RS.Modules.Net["RF/SubmarineWorkerSpeak"]:InvokeServer("TravelToSubmergedIsland")
	end)
	print("[B.an hub] TravelToSubmergedIsland ->", subOk, res)
	for _ = 1, 20 do
		if onSubmerged() then
			Farm.cur = { key = "travel", idx = 0, count = 0, kills = 0 }
			return true
		end
		task.wait(0.5)
	end
	return false
end

local function lowHp(hum)
	return Farm.retreat and hum.Health / hum.MaxHealth < (Farm.retreatAt or 0.4)
end

local function retreatAndHeal(q)
	local hrp, hum = getHRP()
	if not hrp then return end
	local safe
	if onSubmerged() then
		local npcCF = q and findNPC(q.npc)
		safe = npcCF and (npcCF.Position + Vector3.new(0, 40, 0)) or (hrp.Position + Vector3.new(0, 40, 0))
	else
		safe = hrp.Position + Vector3.new(0, 200, 0)
	end
	setStatus("Mau thap, bay di hoi mau...")
	moveTo(CFrame.new(safe))
	while isBusy() do
		hrp, hum = getHRP()
		if not hrp or not hum or hum.Health <= 0 then return end
		if hum.Health / hum.MaxHealth >= math.max(0.85, (Farm.retreatAt or 0.4) + 0.05) then return end
		setStatus(("Dang hoi mau %d%%"):format(hum.Health / hum.MaxHealth * 100))
		hrp.CFrame = CFrame.new(safe)
		hrp.AssemblyLinearVelocity = Vector3.zero
		task.wait(0.3)
	end
end

local function expandHitbox(mob)
	if not Farm.hitbox then return end
	local r = mob:FindFirstChild("HumanoidRootPart")
	local s = Farm.hitboxSize
	if r and r.Size.X < s then
		r.Size = Vector3.new(s, s, s)
		r.Transparency = 0.85
		r.CanCollide = false
	end
end

local function aimAtMob(mob)
	local r = mob and mob:FindFirstChild("HumanoidRootPart")
	local cam = workspace.CurrentCamera
	if not r or not cam then return nil end
	local sp, onScreen = cam:WorldToViewportPoint(r.Position)
	if not onScreen or sp.Z <= 0 then
		cam.CFrame = CFrame.lookAt(cam.CFrame.Position, r.Position)
		sp, onScreen = cam:WorldToViewportPoint(r.Position)
	end
	if onScreen then
		pcall(function() VIM:SendMouseMoveEvent(sp.X, sp.Y, game) end)
		return sp
	end
	return nil
end

local function shootMob(mob)
	if os.clock() - (Farm.lastShot or 0) < 0.25 then return end
	Farm.lastShot = os.clock()
	local sp = aimAtMob(mob)
	if not sp then return end
	local mp, ms = main.AbsolutePosition, main.AbsoluteSize
	local onHub = main.Visible and sp.X >= mp.X and sp.X <= mp.X + ms.X and sp.Y >= mp.Y and sp.Y <= mp.Y + ms.Y
	if onHub then return end
	pcall(function()
		VIM:SendMouseButtonEvent(sp.X, sp.Y, 0, true, game, 0)
		task.wait(0.03)
		VIM:SendMouseButtonEvent(sp.X, sp.Y, 0, false, game, 0)
	end)
end

local SKILL_KEYS = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C }
local GUN_SKILL_KEYS = { Enum.KeyCode.Z, Enum.KeyCode.X }
local function useSkills(mob)
	if not Farm.skills then return end
	if os.clock() - (Farm.lastSkill or 0) < 1.5 then return end
	Farm.lastSkill = os.clock()
	local keys = Farm.weapon == "Gun" and GUN_SKILL_KEYS or SKILL_KEYS
	for _, k in ipairs(keys) do
		if not aimAtMob(mob) then return end
		pcall(function()
			VIM:SendKeyEvent(true, k, false, game)
			task.wait(0.05)
			VIM:SendKeyEvent(false, k, false, game)
		end)
		task.wait(0.15)
	end
end

local NetFolder = (RS:FindFirstChild("Modules") and RS.Modules:FindFirstChild("Net"))
	or (RS:WaitForChild("Modules", 4) and RS.Modules:WaitForChild("Net", 4))
local RegAttack = NetFolder and (NetFolder:FindFirstChild("RE/RegisterAttack") or NetFolder:WaitForChild("RE/RegisterAttack", 4))
local RegHit = NetFolder and (NetFolder:FindFirstChild("RE/RegisterHit") or NetFolder:WaitForChild("RE/RegisterHit", 4))
local function hitPartOf(m)
	return m:FindFirstChild("ModelHitbox") or m:FindFirstChild("UpperTorso") or m:FindFirstChild("Head")
		or m:FindFirstChild("HumanoidRootPart")
end

local function directHit(target, center, bringName)
	if os.clock() - (Farm.lastHit or 0) < 0.25 then return end
	Farm.lastHit = os.clock()
	local first = hitPartOf(target)
	if not first then return end
	local others = {}
	for _, m in ipairs(workspace.Enemies:GetChildren()) do
		if m ~= target and (not bringName or mobNameMatch(m.Name, bringName)) then
			local h, p = m:FindFirstChildOfClass("Humanoid"), hitPartOf(m)
			if h and p and h.Health > 0 and (p.Position - center).Magnitude < 25 then
				table.insert(others, { m, p })
			end
		end
	end
	if RegAttack and RegHit then
		pcall(function()
			RegAttack:FireServer(0.4)
			RegHit:FireServer(first, others)
		end)
	else
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton1(Vector2.new())
		end)
	end
end

local function bringMobs(center, filterName, radius)
	if not Farm.bring then return end
	pcall(sethiddenproperty, player, "SimulationRadius", 1e9)
	for _, m in ipairs(workspace.Enemies:GetChildren()) do
		if not filterName or mobNameMatch(m.Name, filterName) then
			local r, h = m:FindFirstChild("HumanoidRootPart"), m:FindFirstChildOfClass("Humanoid")
			if r and h and h.Health > 0 and (r.Position - center).Magnitude < radius then
				local owned = true
				pcall(function() owned = isnetworkowner(r) end)
				if owned then
					r.CFrame = CFrame.new(center)
					r.AssemblyLinearVelocity = Vector3.zero
					r.CanCollide = false
					h.WalkSpeed = 0
					h.JumpPower = 0
				end
			end
		end
	end
end

local function fightMob(mob, label, bringName)
	local mr, mh = mob:FindFirstChild("HumanoidRootPart"), mob:FindFirstChildOfClass("Humanoid")
	if not mr or not mh then return false end
	local height = Farm.hitbox and Farm.hitHeight or Farm.height
	moveTo(CFrame.new(mr.Position + Vector3.new(0, height, 0)))
	buso()
	local tool = equip()
	local anchor
	local lastHp = mh.Health
	local lastDmgAt = os.clock()
	while isBusy() and mob.Parent and mr.Parent and mh.Health > 0 do
		local hrp, myHum = getHRP()
		if not hrp or not myHum or myHum.Health <= 0 then break end
		if lowHp(myHum) then break end
		if mh.Health < lastHp then
			lastHp = mh.Health
			lastDmgAt = os.clock()
		elseif (os.clock() - lastDmgAt) >= 18 then
			farmSkipMobs[mob] = os.clock() + 15
			break
		end
		expandHitbox(mob)
		height = Farm.hitbox and Farm.hitHeight or Farm.height
		setStatus(label and label() or ("Danh " .. mob.Name))
		if not anchor or (mr.Position - anchor).Magnitude > 2 then
			anchor = mr.Position
		end
		bringMobs(anchor, bringName, bringName and 350 or 300)
		hrp.CFrame = CFrame.new(anchor + Vector3.new(0, height, 0), anchor)
		hrp.AssemblyLinearVelocity = Vector3.zero
		if not (tool and tool.Parent == player.Character) then tool = equip() end
		if Farm.weapon == "Gun" then
			shootMob(mob)
		elseif Farm.direct then
			directHit(mob, anchor, bringName)
			if (os.clock() - lastDmgAt) >= 3.5 then attackClick() end
		else
			attackClick()
		end
		useSkills(mob)
		task.wait(0.12)
	end
	return mh.Health <= 0
end

local function farmStep()
	local hrp, hum = getHRP()
	if not hrp or not hum or hum.Health <= 0 then
		setStatus("Cho hoi sinh...")
		task.wait(1)
		return
	end
	setFloat(true)
	local allowSub = not (Farm.noSubUntil and os.clock() < Farm.noSubUntil)
	if lowHp(hum) then
		retreatAndHeal(pickQuest(allowSub))
		return
	end

	local q = pickQuest(allowSub)
	if not q then setStatus("Khong co quest phu hop (" .. SEA_NAME .. ")") task.wait(2) return end

	if SEA == 3 and q.key:find("Submerged") and not onSubmerged() then
		if not travelToSubmerged() then
			Farm.noSubUntil = os.clock() + 120
			warn("[B.an hub] Khong xuong duoc Submerged Island, tam farm mat dat 2 phut")
		end
		return
	end

	local cur = Farm.cur
	local active, prog, total = questProgress()
	if active then Farm.detect = true end
	if not cur and active then
		cur = { key = q.key, idx = q.idx, count = q.count, kills = 0, prog = prog, stall = 0 }
		Farm.cur = cur
	end
	if cur and active then
		if prog ~= cur.prog then cur.prog, cur.stall = prog, 0 end
	end
	-- Kiem tra sai quest KHONG phu thuoc ngon ngu (tieng Viet / Anh deu chuan): lech tong so quai hoac qua 3 kill khong tang tien do
	local wrongTotal = active and total and q.count and total ~= q.count
	local needQuest = not cur or cur.key ~= q.key or cur.idx ~= q.idx
		or wrongTotal
		or (Farm.detect and not active)
		or (not Farm.detect and cur.kills >= cur.count)
		or (Farm.detect and (cur.stall or 0) >= 3)

	if needQuest then
		if active then
			pcall(function() CommF:InvokeServer("AbandonQuest") end)
			task.wait(0.25)
		end
		local npcCF = findNPC(q.npc)
		if not npcCF then setStatus("Khong thay NPC " .. q.npc) task.wait(2) return end
		setStatus("Bay toi " .. q.npc)
		if not moveTo(CFrame.new(npcCF.Position + Vector3.new(0, 3, 0))) then return end
		task.wait(0.4)
		local res = CommF:InvokeServer("StartQuest", q.key, q.idx)
		print("[B.an hub] StartQuest", q.key, q.idx, "->", res)
		Farm.cur = { key = q.key, idx = q.idx, count = q.count, kills = 0, prog = 0, stall = 0 }
		task.wait(0.6)
		return
	end

	local mob = getMob(q.mob)
	if not mob then
		setStatus("Tim " .. q.mob .. "...")
		local cf = mobSpawnCF(q.mob) or findNPC(q.npc)
		if cf then moveTo(CFrame.new(cf.Position + Vector3.new(0, 30, 0))) end
		task.wait(0.6)
		return
	end

	local killed = fightMob(mob, function()
		local _, p, t = questProgress()
		return ("Danh %s (%s/%s)"):format(q.mob, tostring(p or Farm.cur.kills), tostring(t or Farm.cur.count))
	end, q.mob)
	if killed and Farm.cur then
		Farm.cur.kills += 1
		Farm.cur.stall = (Farm.cur.stall or 0) + 1
	end
end

task.spawn(function()
	while gui.Parent do
		if Farm.on and not Raid.on then
			local stepOk, err = pcall(farmStep)
			if not stepOk then
				setStatus("Loi: " .. tostring(err))
				warn("[B.an hub] " .. tostring(err))
				task.wait(1)
			end
		else
			task.wait(0.3)
		end
	end
	Farm.on = false
	setFloat(false)
end)

-- ---- Component chung: Nut bam & Cong tac sach se, sac net ----
local function makeButton(text, page, order)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 34)
	b.BackgroundColor3 = C.btn
	b.AutoButtonColor = false
	b.Text = text
	setFont(b, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
	b.TextSize = 14
	b.TextColor3 = C.text
	b.TextTruncate = Enum.TextTruncate.AtEnd
	if order then b.LayoutOrder = order end
	b.Parent = page or mainPage
	corner(b, 7)
	addStroke(b, C.border, 1, 0.35)
	b.MouseEnter:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.12), { BackgroundColor3 = C.btnHover }):Play()
	end)
	b.MouseLeave:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.12), { BackgroundColor3 = C.btn }):Play()
	end)
	return b
end

local function makeToggle(page, text, default, callback, order)
	local row = Instance.new("TextButton")
	row.Size = UDim2.new(1, 0, 0, 36)
	row.BackgroundColor3 = C.card
	row.Text = ""
	row.AutoButtonColor = false
	if order then row.LayoutOrder = order end
	row.Parent = page
	corner(row, 7)
	local rowStroke = addStroke(row, C.border, 1, 0.4)

	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(12, 0)
	label.Size = UDim2.new(1, -68, 1, 0)
	setFont(label, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
	label.TextSize = 14
	label.TextColor3 = C.text
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.Text = text
	label.Parent = row

	local track = Instance.new("Frame")
	track.AnchorPoint = Vector2.new(1, 0.5)
	track.Position = UDim2.new(1, -12, 0.5, 0)
	track.Size = UDim2.fromOffset(42, 20)
	track.BackgroundColor3 = Color3.fromRGB(52, 55, 72)
	track.BorderSizePixel = 0
	track.Parent = row
	corner(track, 10)
	local trackStroke = addStroke(track, C.border, 1, 0.3)

	local knob = Instance.new("Frame")
	knob.AnchorPoint = Vector2.new(0, 0.5)
	knob.Size = UDim2.fromOffset(16, 16)
	knob.Position = UDim2.new(0, 2, 0.5, 0)
	knob.BackgroundColor3 = Color3.fromRGB(235, 238, 248)
	knob.BorderSizePixel = 0
	knob.Parent = track
	corner(knob, 8)

	row.MouseEnter:Connect(function()
		TweenService:Create(row, TweenInfo.new(0.12), { BackgroundColor3 = C.btn }):Play()
	end)
	row.MouseLeave:Connect(function()
		TweenService:Create(row, TweenInfo.new(0.12), { BackgroundColor3 = C.card }):Play()
	end)

	local state = false
	local function set(v, silent)
		state = v
		local ti = TweenInfo.new(0.16, Enum.EasingStyle.Quad)
		TweenService:Create(knob, ti, { Position = v and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0) }):Play()
		TweenService:Create(track, ti, { BackgroundColor3 = v and C.accent or Color3.fromRGB(52, 55, 72) }):Play()
		trackStroke.Color = v and C.cyan or C.border
		rowStroke.Color = v and C.accent or C.border
		rowStroke.Transparency = v and 0.15 or 0.4
		if not silent and callback then task.spawn(callback, v) end
	end
	row.MouseButton1Click:Connect(function() set(not state) end)
	set(default and true or false, true)
	return { Set = set, Get = function() return state end, Row = row }
end

-- === TAB FARM: Sap xep thanh 4 nhom ro rang theo LayoutOrder ===
makeSection("Auto Farm Level", mainPage, 10)
local stopOtherFarms
local raidToggle -- khai bao som de stopOtherFarms (ben duoi) tat duoc Auto Raid
local farmToggle = makeToggle(mainPage, "Auto Farm Level (" .. SEA_NAME .. ")", false, function(on)
	if on and stopOtherFarms then stopOtherFarms("level") end
	Farm.on = on
	if not on then
		Farm.cur = nil
		if not isBusy() then setFloat(false) end
		setStatus("Tat")
	end
	if Farm.onToggle then Farm.onToggle() end
end, 11)

local farmRow1 = makeRow2(mainPage, 12)
local WEAPONS = { "Melee", "Sword", "Blox Fruit", "Gun" }
local weaponBtn = makeButton("Vu khi: Melee", farmRow1)
weaponBtn.MouseButton1Click:Connect(function()
	local i = table.find(WEAPONS, Farm.weapon) or 1
	Farm.weapon = WEAPONS[i % #WEAPONS + 1]
	weaponBtn.Text = "Vu khi: " .. Farm.weapon
end)

local SPEEDS = { 150, 180, 220, 260, 300 }
local speedBtn = makeButton("Toc do bay: " .. Farm.speed, farmRow1)
Farm.onSpeedChanged = function() speedBtn.Text = "Toc do bay: " .. Farm.speed end
speedBtn.MouseButton1Click:Connect(function()
	local nextS = SPEEDS[1]
	for _, s in ipairs(SPEEDS) do if s > Farm.speed then nextS = s break end end
	Farm.speed = nextS
	Farm.onSpeedChanged()
end)

setStatus("San sang (" .. SEA_NAME .. ")")

-- ================= TU HOP SERVER IT NGUOI =================
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local HUB_FILE = "banhub.lua"
-- === LOP TUONG THICH DA EXECUTOR (Rosemary / Solara / Delta / Codex / Arceus X / Wave...) ===
ExtraFarm.execName = (function()
	local okE, n = pcall(function() return type(identifyexecutor) == "function" and identifyexecutor() or nil end)
	return (okE and type(n) == "string" and n ~= "") and n or "Executor"
end)()
function ExtraFarm.httpRequest(opts)
	local reqFn = request or http_request or (http and http.request) or (syn and syn.request)
	if type(reqFn) == "function" then
		local okR, res = pcall(reqFn, opts)
		if okR and type(res) == "table" then return true, res end
	end
	if opts and (not opts.Method or opts.Method == "GET") and type(opts.Url) == "string" then
		local okG, body = pcall(function() return game:HttpGet(opts.Url) end)
		if okG and type(body) == "string" then
			return true, { StatusCode = 200, Body = body }
		end
	end
	return false, nil
end
function ExtraFarm.clearQueue()
	local clr = clearqueueonteleport or clear_teleport_queue
	if type(clr) == "function" then pcall(clr) end
end
function ExtraFarm.getReloadCode()
	local u = getgenv and getgenv().BanHubUrl
	if type(u) == "string" and u ~= "" then
		return ([[task.spawn(function()
	repeat task.wait(0.5) until game:IsLoaded()
	local Players = game:GetService("Players")
	repeat task.wait(0.3) until Players.LocalPlayer
	pcall(function() game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 30) end)
	task.wait(1.5)
	local g = (type(getgenv) == "function") and getgenv() or _G
	if g._BanHubLoading or g.BanHub then return end
	g.BanHubUrl = %q
	local ok, src = pcall(function() return game:HttpGet(%q) end)
	if ok and type(src) == "string" then local fn = loadstring(src) if fn then fn() end end
end)]]):format(u, u)
	end
	return ([[task.spawn(function()
	repeat task.wait(0.5) until game:IsLoaded()
	local Players = game:GetService("Players")
	repeat task.wait(0.3) until Players.LocalPlayer
	pcall(function() game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 30) end)
	task.wait(1.5)
	local g = (type(getgenv) == "function") and getgenv() or _G
	if g._BanHubLoading or g.BanHub then return end
	for _ = 1, 3 do
		if isfile and readfile and isfile(%q) then
			local ok, src = pcall(readfile, %q)
			if ok and type(src) == "string" and #src > 100 then
				local fn, err = loadstring(src)
				if fn then fn() return else warn("[BanHub AutoReload]", err) end
			end
		end
		task.wait(1)
	end
end)]]):format(HUB_FILE, HUB_FILE)
end
function ExtraFarm.queueReload()
	local qFn = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)
	if type(qFn) == "function" then
		pcall(qFn, ExtraFarm.getReloadCode())
	end
end
function ExtraFarm.firePrompt(inst)
	if not inst or not inst:IsA("ProximityPrompt") then return false end
	if type(fireproximityprompt) == "function" then
		return pcall(fireproximityprompt, inst)
	end
	local oldHold = inst.HoldDuration
	pcall(function() inst.HoldDuration = 0 end)
	local okV = pcall(function()
		local kc = inst.KeyboardCode or Enum.KeyCode.E
		VIM:SendKeyEvent(true, kc, false, game)
		task.wait(0.15)
		VIM:SendKeyEvent(false, kc, false, game)
	end)
	pcall(function() inst.HoldDuration = oldHold end)
	return okV
end
function ExtraFarm.fireClick(cd)
	if not cd or not cd:IsA("ClickDetector") then return false end
	if type(fireclickdetector) == "function" then
		return pcall(fireclickdetector, cd)
	end
	return false
end
function ExtraFarm.fireTouch(part)
	local hrp = getHRP()
	if not hrp or not part or not part:IsA("BasePart") then return false end
	if type(firetouchinterest) == "function" then
		return pcall(function()
			firetouchinterest(hrp, part, 0)
			task.wait(0.05)
			firetouchinterest(hrp, part, 1)
		end)
	end
	return false
end
local SETTINGS_FILE = "banhub_settings_" .. player.Name:gsub("[^%w_%-]", "_") .. ".json"

local Hop = { on = false, maxPlayers = 5, busy = false }
local AutoTeam = { on = true, team = "Pirates" }

local function saveSettings()
	pcall(function()
		writefile(SETTINGS_FILE, HttpService:JSONEncode({
			farm = Farm.on, hop = Hop.on, weapon = Farm.weapon,
			speed = Farm.speed, hopMax = Hop.maxPlayers,
			team = AutoTeam and AutoTeam.on,
			teamName = AutoTeam and AutoTeam.team,
			kaitun = ExtraFarm.kaitun,
			fruitFarm = ExtraFarm.fruitFarm,
			secret = ExtraFarm.secret,
			secretHop = ExtraFarm.secretHop,
			autoRandom = ExtraFarm.autoRandom,
			autoStore = ExtraFarm.autoStore,
			collectFruit = ExtraFarm.collectFruit,
			pvpSkipTeam = ExtraFarm._pvpRef and ExtraFarm._pvpRef.skipTeam,
			pvpSkipFriends = ExtraFarm._pvpRef and ExtraFarm._pvpRef.skipFriends,
			pvpAntiStun = ExtraFarm._pvpRef and ExtraFarm._pvpRef.antiStun,
			pvpFollowMode = ExtraFarm._pvpRef and ExtraFarm._pvpRef.followMode,
			pvpFlySpeed = ExtraFarm._pvpRef and ExtraFarm._pvpRef.flySpeed,
		}))
	end)
end

local function getOccupiedMultiJobs()
	local used = { [game.JobId] = true }
	pcall(function()
		if not (listfiles and isfile and readfile and isfolder and isfolder("banhub_multi")) then return end
		local now = os.time()
		for _, f in ipairs(listfiles("banhub_multi")) do
			if tostring(f):match("acc_[^/\\]+%.json$") and isfile(f) then
				local ok, d = pcall(function() return HttpService:JSONDecode(readfile(f)) end)
				if ok and type(d) == "table" and d.jobId and d.ts and (now - (tonumber(d.ts) or 0)) <= 45 then
					used[tostring(d.jobId)] = true
				end
			end
		end
	end)
	return used
end

local function findLowServer(anyDifferent)
	local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true"):format(game.PlaceId)
	local reqOk, res = ExtraFarm.httpRequest({ Url = url, Method = "GET" })
	if not reqOk or not res or res.StatusCode ~= 200 then return nil, "khong lay duoc danh sach server" end
	local data = HttpService:JSONDecode(res.Body).data or {}
	local usedJobs = getOccupiedMultiJobs()
	if anyDifferent then
		local pool = {}
		for _, s in ipairs(data) do
			if s.id and not usedJobs[s.id] and s.playing and s.maxPlayers and s.playing < (s.maxPlayers - 1) then
				table.insert(pool, s)
			end
		end
		if #pool > 0 then return pool[math.random(1, math.min(#pool, 25))] end
		return nil, "khong co server khac"
	end
	local best
	for _, s in ipairs(data) do
		if s.id and not usedJobs[s.id] and s.playing and s.maxPlayers and s.playing < s.maxPlayers
			and s.playing < #Players:GetPlayers() then
			if not best or s.playing < best.playing then best = s end
		end
	end
	return best
end

local function hopNow(anyDifferent)
	if Hop.busy then return end
	Hop.busy = true
	setStatus(anyDifferent and "Dang tim server khac..." or "Dang tim server it nguoi...")
	local s, err = findLowServer(anyDifferent)
	if not s then
		setStatus("Hop: " .. (err or "khong co server it nguoi hon"))
		Hop.busy = false
		return
	end
	setStatus(("Hop sang server %d/%d nguoi..."):format(s.playing, s.maxPlayers))
	print(("[B.an hub] Hop server %s (%d/%d)"):format(s.id, s.playing, s.maxPlayers))
	saveSettings()
	ExtraFarm.clearQueue()
	ExtraFarm.queueReload()
	local tpOk = pcall(function()
		RS:WaitForChild("__ServerBrowser"):InvokeServer("teleport", s.id)
	end)
	if not tpOk then
		tpOk = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, player) end)
	end
	task.wait(10)
	Hop.busy = false
	if not tpOk then setStatus("Hop loi, se thu lai") end
end

TeleportService.TeleportInitFailed:Connect(function(plr, result, msg)
	if plr == player then
		warn("[B.an hub] Teleport loi: " .. tostring(msg))
		Hop.busy = false
	end
end)

task.spawn(function()
	while gui.Parent do
		if Hop.on and not Hop.busy and #Players:GetPlayers() > Hop.maxPlayers then
			hopNow()
		end
		task.wait(15)
	end
end)

makeSection("Server & Phe", mainPage, 60)
local hopToggle = makeToggle(mainPage, "Tu hop server it nguoi", false, function(on)
	Hop.on = on
	saveSettings()
	if on and #Players:GetPlayers() > Hop.maxPlayers then task.spawn(hopNow) end
end, 63)

local HOP_LIMITS = { 2, 3, 5, 8 }
local hopMaxBtn = makeButton("Hop khi server > " .. Hop.maxPlayers .. " nguoi", mainPage, 64)
hopMaxBtn.MouseButton1Click:Connect(function()
	local i = table.find(HOP_LIMITS, Hop.maxPlayers) or 0
	Hop.maxPlayers = HOP_LIMITS[i % #HOP_LIMITS + 1]
	hopMaxBtn.Text = "Hop khi server > " .. Hop.maxPlayers .. " nguoi"
	saveSettings()
end)

-- ================= TU CHON PHE =================
local function inGame()
	local c = player.Character
	return c ~= nil and c:IsDescendantOf(workspace:FindFirstChild("Characters") or workspace)
end

task.spawn(function()
	while gui.Parent do
		if AutoTeam.on and not inGame() then
			setStatus("Dang tu chon phe " .. AutoTeam.team .. "...")
			local teamOk, err = pcall(function() CommF:InvokeServer("SetTeam2", AutoTeam.team) end)
			print("[B.an hub] Chon phe", AutoTeam.team, teamOk and "ok" or tostring(err))
			task.wait(3)
		else
			task.wait(1)
		end
	end
end)

makeToggle(mainPage, "Mau < 40% thi bay di hoi mau", true, function(on)
	Farm.retreat = on
end, 13)

local teamToggle = makeToggle(mainPage, "Tu chon phe khi vao server", true, function(on)
	AutoTeam.on = on
	saveSettings()
end, 61)

Farm.onToggle = saveSettings
weaponBtn.MouseButton1Click:Connect(saveSettings)
speedBtn.MouseButton1Click:Connect(saveSettings)

-- Nap lai cai dat da luu (uu tien file rieng tung tai khoan, sau do du phong file chung)
;(function()
	local cfgPath = (isfile and isfile(SETTINGS_FILE)) and SETTINGS_FILE or "banhub_settings.json"
	local loadOk, s = pcall(function() return HttpService:JSONDecode(readfile(cfgPath)) end)
	if loadOk and type(s) == "table" then
		if s.weapon then Farm.weapon = s.weapon weaponBtn.Text = "Vu khi: " .. s.weapon end
		if s.speed then Farm.speed = s.speed Farm.onSpeedChanged() end
		if s.hopMax then Hop.maxPlayers = s.hopMax hopMaxBtn.Text = "Hop khi server > " .. s.hopMax .. " nguoi" end
		if s.hop then hopToggle.Set(true) end
		if s.team == false then teamToggle.Set(false) end
		if s.teamName == "Pirates" or s.teamName == "Marines" then AutoTeam.team = s.teamName end
		if s.farm and not s.kaitun and not s.fruitFarm and not s.secret then
			task.spawn(function()
				if not player.Character then player.CharacterAdded:Wait() end
				task.wait(3)
				if not Farm.on and not Mover.active and not Raid.on and not ExtraFarm.kaitun and not ExtraFarm.fruitFarm and not ExtraFarm.secret then farmToggle.Set(true) end
			end)
		end
		if s.kaitun then
			ExtraFarm._autoStartKaitun = true
		elseif s.fruitFarm then
			ExtraFarm._autoStartFruitFarm = true
		elseif s.secret then
			ExtraFarm._autoStartSecret = true
			ExtraFarm._autoStartSecretHop = s.secretHop == true
		end
		if s.autoRandom then ExtraFarm._autoStartAutoRandom = true end
		if s.autoStore then ExtraFarm._autoStartAutoStore = true end
		if s.collectFruit then ExtraFarm._autoStartCollectFruit = true end
		if s.pvpSkipTeam ~= nil then ExtraFarm._savedPvpSkipTeam = s.pvpSkipTeam == true end
		if s.pvpSkipFriends ~= nil then ExtraFarm._savedPvpSkipFriends = s.pvpSkipFriends == true end
		if s.pvpAntiStun ~= nil then ExtraFarm._savedPvpAntiStun = s.pvpAntiStun == true end
		if type(s.pvpFollowMode) == "string" then ExtraFarm._savedPvpFollowMode = s.pvpFollowMode end
		if tonumber(s.pvpFlySpeed) then ExtraFarm._savedPvpFlySpeed = tonumber(s.pvpFlySpeed) end
	end
end)()

local teamBtn = makeButton("Phe tu chon: " .. AutoTeam.team, mainPage, 62)
teamBtn.MouseButton1Click:Connect(function()
	AutoTeam.team = (AutoTeam.team == "Pirates") and "Marines" or "Pirates"
	teamBtn.Text = "Phe tu chon: " .. AutoTeam.team
	saveSettings()
end)

makeSection("Tuy chon chien dau", mainPage, 20)
makeToggle(mainPage, "Danh truc tiep (khong truot)", true, function(on)
	Farm.direct = on
end, 21)

makeToggle(mainPage, "Gom quai ve 1 cho (danh trung het)", true, function(on)
	Farm.bring = on
end, 22)

makeToggle(mainPage, "Hitbox to (danh tu cao 12 stud)", true, function(on)
	Farm.hitbox = on
end, 23)

makeToggle(mainPage, "Tu dung chieu Z X C vao quai", true, function(on)
	Farm.skills = on
end, 24)

-- ================= FARM MO RONG (REDZ / BANANA: BOSS, MASTERY, CHEST, SEA UNLOCK, BONES, KATAKURI, ELITE) =================
local ALL_SKILLS = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V, Enum.KeyCode.F }
local function useAllSkillsAt(mob)
	for _, k in ipairs(ALL_SKILLS) do
		if not mob or not mob.Parent then return end
		local h = mob:FindFirstChildOfClass("Humanoid")
		if not h or h.Health <= 0 then return end
		if not aimAtMob(mob) then return end
		pcall(function()
			VIM:SendKeyEvent(true, k, false, game)
			task.wait(0.05)
			VIM:SendKeyEvent(false, k, false, game)
		end)
		task.wait(0.12)
	end
end

-- Danh 1 mob/boss voi ho tro Mastery (ha mau < masteryHpPct% roi doi vu khi ket lieu)
local function fightMobEx(mob, labelFn, bringName, opts)
	opts = opts or {}
	local mr, mh = mob:FindFirstChild("HumanoidRootPart"), mob:FindFirstChildOfClass("Humanoid")
	if not mr or not mh then return false end
	local height = Farm.hitbox and Farm.hitHeight or Farm.height
	if not moveTo(CFrame.new(mr.Position + Vector3.new(0, height, 0))) then return false end
	buso()
	local anchor
	local lastHp = mh.Health
	local lastDmgAt = os.clock()
	local noDmgLimit = opts.noDamageTimeout or 12
	while isBusy() and mob.Parent and mr.Parent and mh.Health > 0 do
		if opts.stopCheck and opts.stopCheck() then break end
		local hrp, myHum = getHRP()
		if not hrp or not myHum or myHum.Health <= 0 then break end
		if lowHp(myHum) then retreatAndHeal(nil) break end
		if mh.Health < lastHp then
			lastHp = mh.Health
			lastDmgAt = os.clock()
		elseif (os.clock() - lastDmgAt) >= noDmgLimit then
			return false, "immune"
		end
		expandHitbox(mob)
		height = Farm.hitbox and Farm.hitHeight or Farm.height
		setStatus(labelFn and labelFn() or ("Danh " .. mob.Name))
		if not anchor or (mr.Position - anchor).Magnitude > 2 then anchor = mr.Position end
		if not opts.noBring then
			bringMobs(anchor, bringName, bringName and 350 or 260)
		end
		hrp.CFrame = CFrame.new(anchor + Vector3.new(0, height, 0), anchor)
		hrp.AssemblyLinearVelocity = Vector3.zero

		local hpPct = mh.Health / math.max(1, mh.MaxHealth) * 100
		if opts.mastery and hpPct <= (ExtraFarm.masteryHpPct or 25) then
			local mw = ExtraFarm.masteryWeapon or "Blox Fruit"
			equip(mw)
			if mw == "Gun" then
				shootMob(mob)
			elseif mw == "Sword" or mw == "Melee" then
				if Farm.direct then directHit(mob, anchor, bringName) else attackClick() end
			end
			useAllSkillsAt(mob)
		else
			local w = opts.mastery and ((Farm.weapon == ExtraFarm.masteryWeapon) and "Melee" or Farm.weapon) or Farm.weapon
			equip(w)
			if w == "Gun" then
				shootMob(mob)
			elseif Farm.direct then
				directHit(mob, anchor, bringName)
				-- Du phong: neu 3.5s khong giam HP, thu click + chieu cho Boss dac biet
				if (os.clock() - lastDmgAt) >= 3.5 then
					attackClick()
				end
			else
				attackClick()
			end
			if not opts.mastery then useSkills(mob) end
		end
		task.wait(0.12)
	end
	return mh.Health <= 0
end

-- Danh sach Boss theo Sea (tu dong lay tu QuestData + Boss the gioi)
local BOSS_LIST = { "Tat ca Boss" }
local BOSS_QUEST = {} -- [bossName] = { key, idx, req, npc }
;(function()
	local seenBoss = {}
	for key, list in pairs(QuestData) do
		local info = QUEST_INFO[key]
		if info and info.sea == SEA then
			for idx, q in pairs(list) do
				local mob, count = next(q.Task or {})
				if mob and count == 1 then
					BOSS_QUEST[mob] = { key = key, idx = idx, req = q.LevelReq or 0, npc = info.npc }
					if not seenBoss[mob] then
						seenBoss[mob] = true
						table.insert(BOSS_LIST, mob)
					end
				end
			end
		end
	end
	local worldBosses = (SEA == 1) and { "Saber Expert", "Greybeard", "Saw", "Ice Admiral", "Chief Warden", "Warden", "Swan", "Chef", "Sky Warlord", "Magma General", "Lightning God" }
		or (SEA == 2) and { "Darkbeard", "Don Swan", "Order", "Cursed Captain", "Core" }
		or { "rip_indra True Form", "Dough King", "Cake Prince", "Soul Reaper", "Longma", "Stone", "Island Empress", "Beautiful Pirate", "Tyrant of the Skies" }
	for _, b in ipairs(worldBosses) do
		if not seenBoss[b] then
			seenBoss[b] = true
			table.insert(BOSS_LIST, b)
		end
	end
end)()

local function findSpawnedBoss(targetName)
	local function matches(m)
		if not m:IsA("Model") then return false end
		local h = m:FindFirstChildOfClass("Humanoid")
		if not h or h.Health <= 0 then return false end
		local cleanName = stripMobName(m.Name)
		if targetName and targetName ~= "Tat ca Boss" then
			return m.Name == targetName or cleanName == targetName or m.Name:find(targetName, 1, true) ~= nil
		end
		for i = 2, #BOSS_LIST do
			local bn = BOSS_LIST[i]
			if m.Name == bn or cleanName == bn or m.Name:find(bn, 1, true) then return true end
		end
		return false
	end
	for _, m in ipairs(workspace.Enemies:GetChildren()) do
		if matches(m) then return m, true end
	end
	for _, m in ipairs(RS:GetChildren()) do
		if matches(m) then return m, false end
	end
	return nil, false
end

stopOtherFarms = function(keepKey)
	if keepKey ~= "level" and Farm.on and farmToggle then farmToggle.Set(false) end
	if keepKey ~= "raid" and Raid.on and raidToggle then raidToggle.Set(false) end
	for k, toggle in pairs(ExtraFarm._toggles or {}) do
		if k ~= keepKey and ExtraFarm[k] then toggle.Set(false) end
	end
end
ExtraFarm._toggles = {}

-- Vong lap chung cho cac che do Farm mo rong
local BONE_MOBS = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
local CAKE_MOBS = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }
local ELITE_MOBS = { "Diablo", "Deandre", "Urban" }

local function findAnyMobByList(names)
	local hrp = getHRP()
	if not hrp then return nil end
	local best, bd
	for _, m in ipairs(workspace.Enemies:GetChildren()) do
		if table.find(names, m.Name) or table.find(names, stripMobName(m.Name)) then
			local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 then
				local d = (r.Position - hrp.Position).Magnitude
				if not bd or d < bd then best, bd = m, d end
			end
		end
	end
	return best
end

local chestSkip = {}
local function findNearestChest()
	local hrp = getHRP()
	if not hrp then return nil end
	local sub = onSubmerged()
	local now = os.clock()
	local best, bestPos, bd
	local function checkInst(inst)
		if not inst or not inst.Parent then return end
		if chestSkip[inst] and now < chestSkip[inst] then return end
		if inst:GetAttribute("IsDisabled") then return end
		local pos
		if inst:IsA("BasePart") then
			if inst.Transparency >= 1 then return end
			pos = inst.Position
		elseif inst:IsA("Model") then
			pos = inst:GetPivot().Position
		end
		if not pos then return end
		-- Khong bay xuyen mat dat/day bien sang ruong o Submerged Island neu khong o cung tang
		if SEA == 3 and ((pos.Y < -1500) ~= sub) then return end
		local d = (pos - hrp.Position).Magnitude
		if not bd or d < bd then best, bestPos, bd = inst, pos, d end
	end
	for _, c in ipairs(CollectionService:GetTagged("_ChestTagged")) do checkInst(c) end
	if not best then
		local cm = workspace:FindFirstChild("ChestModels")
		if cm then
			for _, c in ipairs(cm:GetChildren()) do checkInst(c) end
		end
	end
	return best, bestPos
end

local function findDroppedFruit()
	local hrp = getHRP()
	if not hrp then return nil end
	local best, bestPos, bd
	for _, v in ipairs(workspace:GetChildren()) do
		if (v:IsA("Tool") or (v:IsA("Model") and not v:FindFirstChildOfClass("Humanoid")))
			and not v.Name:find("PhysicalMoveset") and not v.Name:find("Moveset")
			and not v:FindFirstChild("statue") and not v:FindFirstChild("podium")
			and (v.Name:find("Fruit") or v:FindFirstChild("Fruit")) then
			local handle = v:FindFirstChild("Handle")
			local hasTouch = v:FindFirstChildWhichIsA("TouchTransmitter", true) ~= nil
			-- Trai roi that luon la Tool hoac Model co Handle / TouchInterest (tranh tuong trang tri nhu Fruit1)
			if v:IsA("Tool") or (handle and handle:IsA("BasePart") and (hasTouch or v:FindFirstChild("Fruit") ~= nil)) then
				local p = (handle and handle:IsA("BasePart")) and handle or v:FindFirstChildWhichIsA("BasePart")
				if p then
					local d = (p.Position - hrp.Position).Magnitude
					if not bd or d < bd then best, bestPos, bd = v, p.Position, d end
				end
			end
		end
	end
	return best, bestPos
end

local function extraFarmStep()
	local hrp, hum = getHRP()
	if not hrp or not hum or hum.Health <= 0 then
		setStatus("Cho hoi sinh...")
		task.wait(1)
		return
	end
	setFloat(true)

	-- 1. Auto Nhat Trai Roi (uu tien cao nhat neu dang bat)
	if ExtraFarm.collectFruit then
		local fr, fpos = findDroppedFruit()
		if fr and fpos then
			setStatus("Nhat trai roi: " .. fr.Name)
			moveTo(CFrame.new(fpos + Vector3.new(0, 2, 0)))
			task.wait(0.4)
			return
		end
		if not (ExtraFarm.boss or ExtraFarm.mastery or ExtraFarm.chest or ExtraFarm.bones or ExtraFarm.katakuri or ExtraFarm.elite or ExtraFarm.factory or ExtraFarm.pirateRaid or ExtraFarm.sea2Unlock or ExtraFarm.sea3Unlock or ExtraFarm.secret or ExtraFarm.kaitun or ExtraFarm.fruitFarm or ExtraFarm.candy) then
			setStatus("Dang cho trai roi trong server...")
			task.wait(1.5)
			return
		end
	end

	-- 1a. Auto Kaitun 1-Click (Full Sea 1 -> Sea 3 + Melee + Kiem + Lv 3000)
	if ExtraFarm.kaitun and ExtraFarm._kaitunStep then
		ExtraFarm._kaitunStep(hrp, hum)
		return
	end

	-- 1a2. Auto Farm Trai (Nhat Trai + Gacha + Cat Ruong + Hop Tranh Trung Multi-Acc)
	if ExtraFarm.fruitFarm and ExtraFarm._fruitFarmStep then
		ExtraFarm._fruitFarmStep(hrp, hum)
		return
	end

	-- 1a3. Auto Farm Candy (Su kien Giang Sinh 2026)
	if ExtraFarm.candy and ExtraFarm._candyStep then
		ExtraFarm._candyStep(hrp, hum)
		return
	end

	-- 1b. Auto Farm Nhiem Vu An Sea 1 (Island Secrets: Lv 2800 -> 3000)
	if ExtraFarm.secret and ExtraFarm._secretStep then
		ExtraFarm._secretStep(hrp, hum)
		return
	end

	-- 2. Auto Mo Khoa Sea 2 (Sea 1, Lv >= 700)
	if ExtraFarm.sea2Unlock then
		if SEA ~= 1 then
			setStatus("Ban da o " .. SEA_NAME .. "!")
			task.wait(2)
			return
		end
		if player.Data.Level.Value < 700 then
			setStatus("Can Lv 700 de mo Sea 2 (hien tai Lv." .. player.Data.Level.Value .. ")")
			task.wait(2)
			return
		end
		local prog = nil
		pcall(function() prog = CommF:InvokeServer("DressrosaQuestProgress") end)
		if type(prog) == "table" and prog.KilledIceAdmiral then
			setStatus("Da ha Ice Admiral -> sang Sea 2...")
			saveSettings()
			ExtraFarm.clearQueue()
			ExtraFarm.queueReload()
			pcall(function() CommF:InvokeServer("TravelDressrosa") end)
			task.wait(3)
			return
		end
		if type(prog) == "table" and not prog.TalkedDetective then
			setStatus("Noi chuyen voi Military Detective...")
			local cf = findNPC("Military Detective")
			if cf then moveTo(cf + Vector3.new(0, 3, 0)) end
			pcall(function() CommF:InvokeServer("DressrosaQuestProgress", "Detective") end)
			task.wait(1)
			return
		end
		if type(prog) == "table" and not prog.UsedKey then
			setStatus("Mo cua Ice Castle bang Key...")
			local key = player.Backpack:FindFirstChild("Key") or (player.Character and player.Character:FindFirstChild("Key"))
			if key and hum then hum:EquipTool(key) end
			local iceDoor = workspace.Map:FindFirstChild("Ice") and workspace.Map.Ice:FindFirstChild("Door")
			local doorCF = (iceDoor and iceDoor:IsA("BasePart")) and (iceDoor.CFrame + Vector3.new(0, 2, 0)) or CFrame.new(1288.7, 37.5, -1361.1)
			moveTo(doorCF)
			if iceDoor and iceDoor:IsA("BasePart") then ExtraFarm.fireTouch(iceDoor) end
			pcall(function() CommF:InvokeServer("DressrosaQuestProgress", "UseKey") end)
			task.wait(1)
			return
		end
		local boss, spawned = findSpawnedBoss("Ice Admiral")
		if boss and spawned then
			fightMobEx(boss, function() return "Mo Sea 2: danh Ice Admiral" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.sea2Unlock end })
		else
			setStatus("Cho Ice Admiral xuat hien (Ice Castle)...")
			local iceDoor = workspace.Map:FindFirstChild("Ice") and workspace.Map.Ice:FindFirstChild("Door")
			local doorCF = (iceDoor and iceDoor:IsA("BasePart")) and (iceDoor.CFrame + Vector3.new(0, 2, 0)) or CFrame.new(1288.7, 37.5, -1361.1)
			moveTo(doorCF)
			task.wait(1.5)
		end
		return
	end

	-- 3. Auto Mo Khoa Sea 3 (Sea 2, Lv >= 1500)
	if ExtraFarm.sea3Unlock then
		if SEA ~= 2 then
			setStatus("Ban da o " .. SEA_NAME .. "!")
			task.wait(2)
			return
		end
		if player.Data.Level.Value < 1500 then
			setStatus("Can Lv 1500 de mo Sea 3 (hien tai Lv." .. player.Data.Level.Value .. ")")
			task.wait(2)
			return
		end
		local zProg = nil
		pcall(function() zProg = CommF:InvokeServer("ZQuestProgress", "Check") end)
		if zProg == 1 then
			setStatus("Da mo Sea 3 -> dang dich chuyen sang Sea 3...")
			saveSettings()
			ExtraFarm.clearQueue()
			ExtraFarm.queueReload()
			pcall(function() CommF:InvokeServer("TravelZou") end)
			task.wait(3)
			return
		end
		-- Kiem tra Bartilo Quest
		local bProg = nil
		pcall(function() bProg = CommF:InvokeServer("BartiloQuestProgress", "Bartilo") end)
		if bProg == 0 then
			setStatus("Bartilo: nhan nhiem vu 50 Swan Pirates...")
			pcall(function() CommF:InvokeServer("StartQuest", "BartiloQuest", 1) end)
			local mob = getMob("Swan Pirate")
			if mob then
				fightMobEx(mob, function() return "Bartilo: danh Swan Pirate" end, "Swan Pirate", { stopCheck = function() return not ExtraFarm.sea3Unlock end })
			else
				moveTo(CFrame.new(932.6, 156.1, 1180.2))
				task.wait(1)
			end
			return
		elseif bProg == 1 then
			local jeremy, spawned = findSpawnedBoss("Jeremy")
			if jeremy and spawned then
				fightMobEx(jeremy, function() return "Bartilo: danh Jeremy" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.sea3Unlock end })
			else
				setStatus("Bartilo: cho Jeremy xuat hien...")
				moveTo(CFrame.new(2099.8, 448.9, 648.9))
				task.wait(1.5)
			end
			return
		elseif bProg == 2 then
			setStatus("Bartilo: giai mat ma Colosseum (Y-Z-X-C-M-N-F-B)...")
			local codeOrder = { "Plates", "Y", "Z", "X", "C", "M", "N", "F", "B" }
			local col = workspace.Map:FindFirstChild("Dressrosa") and workspace.Map.Dressrosa:FindFirstChild("Colosseum")
			if col then
				for i = 2, #codeOrder do
					local plate = col:FindFirstChild("Plate" .. codeOrder[i], true)
					if plate and plate:IsA("BasePart") then
						moveTo(plate.CFrame + Vector3.new(0, 3, 0))
						task.wait(0.4)
					end
				end
			end
			task.wait(1.5)
			return
		end
		-- Danh rip_indra (Sea 2 -> Sea 3)
		local indra, spawned = findSpawnedBoss("rip_indra")
		if indra and spawned then
			fightMobEx(indra, function() return "Mo Sea 3: danh rip_indra" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.sea3Unlock end })
		else
			setStatus("Khoi dong ZQuest / noi chuyen King Red Head...")
			saveSettings()
			ExtraFarm.clearQueue()
			ExtraFarm.queueReload()
			pcall(function() CommF:InvokeServer("ZQuestProgress", "Begin") end)
			pcall(function() CommF:InvokeServer("TravelZou") end)
			task.wait(2)
		end
		return
	end

	-- 4. Auto Farm Boss
	if ExtraFarm.boss then
		local boss, spawned = findSpawnedBoss(ExtraFarm.bossName)
		if not boss then
			if ExtraFarm.bossName ~= "Tat ca Boss" then
				local bcf = mobSpawnCF(ExtraFarm.bossName)
				if bcf and (bcf.Position - hrp.Position).Magnitude > 220 then
					setStatus("Bay toi khu vuc Boss " .. ExtraFarm.bossName .. " de kiem tra...")
					moveTo(CFrame.new(bcf.Position + Vector3.new(0, 35, 0)))
					task.wait(1)
					return
				end
			end
			setStatus("Khong thay Boss (" .. ExtraFarm.bossName .. ") trong server...")
			task.wait(2)
			return
		end
		local bq = BOSS_QUEST[boss.Name] or BOSS_QUEST[stripMobName(boss.Name)]
		if ExtraFarm.bossQuest and bq and player.Data.Level.Value >= bq.req then
			local active, _, total = questProgress()
			if not active or (total and total ~= 1) then
				if active then pcall(function() CommF:InvokeServer("AbandonQuest") end) task.wait(0.2) end
				local ncf = findNPC(bq.npc)
				if ncf then
					setStatus("Nhan quest Boss " .. boss.Name)
					moveTo(CFrame.new(ncf.Position + Vector3.new(0, 3, 0)))
					task.wait(0.3)
					pcall(function() CommF:InvokeServer("StartQuest", bq.key, bq.idx) end)
					task.wait(0.4)
				end
			end
		end
		if not spawned then
			setStatus("Bay toi khu vuc Boss " .. boss.Name .. "...")
			moveTo(CFrame.new(boss:GetPivot().Position + Vector3.new(0, 35, 0)))
			task.wait(0.6)
			return
		end
		fightMobEx(boss, function() return "Boss: " .. boss.Name end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.boss end })
		return
	end

	-- 5. Auto Farm Mastery (Blox Fruit / Gun / Sword)
	if ExtraFarm.mastery then
		local allowSub = not (Farm.noSubUntil and os.clock() < Farm.noSubUntil)
		if lowHp(hum) then retreatAndHeal(pickQuest(allowSub)) return end
		local q = pickQuest(allowSub)
		if not q then setStatus("Mastery: khong tim thay quai phu hop") task.wait(2) return end
		if SEA == 3 and q.key:find("Submerged") and not onSubmerged() then
			if not travelToSubmerged() then Farm.noSubUntil = os.clock() + 120 end
			return
		end
		local mob = getMob(q.mob)
		if not mob then
			setStatus("Mastery (" .. ExtraFarm.masteryWeapon .. "): tim " .. q.mob .. "...")
			local cf = mobSpawnCF(q.mob) or findNPC(q.npc)
			if cf then moveTo(CFrame.new(cf.Position + Vector3.new(0, 30, 0))) end
			task.wait(0.5)
			return
		end
		fightMobEx(mob, function() return ("Mastery %s: %s"):format(ExtraFarm.masteryWeapon, q.mob) end, q.mob, {
			mastery = true,
			stopCheck = function() return not ExtraFarm.mastery end,
		})
		return
	end

	-- 6. Auto Farm Chests
	if ExtraFarm.chest then
		local chest, cpos = findNearestChest()
		if chest and cpos then
			setStatus("Nhat ruong (" .. math.floor((cpos - hrp.Position).Magnitude) .. "m)")
			if moveTo(CFrame.new(cpos + Vector3.new(0, 2, 0))) then
				task.wait(0.2)
				if chest and chest.Parent and not chest:GetAttribute("IsDisabled") then
					chestSkip[chest] = os.clock() + 15
				end
			end
		else
			if ExtraFarm.chestHop then
				setStatus("Het ruong -> hop server...")
				hopNow()
			else
				setStatus("Da nhat het ruong, cho respawn...")
				task.wait(2)
			end
		end
		return
	end

	-- 7. Auto Farm Bones (Haunted Castle, Sea 3)
	if ExtraFarm.bones then
		if SEA ~= 3 then setStatus("Farm Bones chi co o Sea 3!") task.wait(2) return end
		if ExtraFarm.autoRandomBones and os.clock() - (ExtraFarm._lastBoneRoll or 0) >= 10 then
			ExtraFarm._lastBoneRoll = os.clock()
			pcall(function() CommF:InvokeServer("Bones", "Buy", 1, 1) end)
		end
		local mob = findAnyMobByList(BONE_MOBS)
		if mob then
			fightMobEx(mob, function() return "Farm Bones: " .. mob.Name end, mob.Name, { stopCheck = function() return not ExtraFarm.bones end })
		else
			setStatus("Bay ve Haunted Castle tim quai xuong...")
			moveTo(CFrame.new(-9506.2, 172.1, 6117.0))
			task.wait(1)
		end
		return
	end

	-- 8. Auto Farm Cake Prince / Katakuri (Sea 3)
	if ExtraFarm.katakuri then
		if SEA ~= 3 then setStatus("Farm Katakuri chi co o Sea 3!") task.wait(2) return end
		local boss, spawned = findSpawnedBoss("Cake Prince")
		if not boss then boss, spawned = findSpawnedBoss("Dough King") end
		if boss then
			if not spawned then
				setStatus("Bay toi cong Cake Prince / Dough King...")
				moveTo(CFrame.new(-2151.8, 149.3, -12404.9))
				task.wait(0.8)
			else
				fightMobEx(boss, function() return "Danh " .. boss.Name end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.katakuri end })
			end
			return
		end
		local mob = findAnyMobByList(CAKE_MOBS)
		if mob then
			fightMobEx(mob, function() return "Katakuri (tich 500 quai): " .. mob.Name end, mob.Name, { stopCheck = function() return not ExtraFarm.katakuri end })
		else
			setStatus("Bay toi Cake Land...")
			moveTo(CFrame.new(-2077.9, 70.0, -12120.5))
			task.wait(1)
		end
		return
	end

	-- 9. Auto Elite Hunter (Sea 3)
	if ExtraFarm.elite then
		if SEA ~= 3 then setStatus("Elite Hunter chi co o Sea 3!") task.wait(2) return end
		local mob = findAnyMobByList(ELITE_MOBS)
		if not mob then
			for _, m in ipairs(RS:GetChildren()) do
				if table.find(ELITE_MOBS, m.Name) then
					pcall(function() CommF:InvokeServer("EliteHunter") end)
					setStatus("Bay toi Elite Boss " .. m.Name .. "...")
					moveTo(CFrame.new(m:GetPivot().Position + Vector3.new(0, 35, 0)))
					task.wait(0.8)
					return
				end
			end
			setStatus("Chua co Elite Boss (Diablo/Deandre/Urban) trong server...")
			task.wait(2.5)
			return
		end
		if not questProgress() then
			pcall(function() CommF:InvokeServer("EliteHunter") end)
		end
		fightMobEx(mob, function() return "Elite Hunter: " .. mob.Name end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.elite end })
		return
	end

	-- 10. Auto Factory (Sea 2)
	if ExtraFarm.factory then
		if SEA ~= 2 then setStatus("Factory Raid chi co o Sea 2!") task.wait(2) return end
		local core = getMob("Core")
		if core then
			fightMobEx(core, function() return "Auto Factory: dang pha Core!" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.factory end })
		else
			setStatus("Dang cho Factory Raid (Core) mo...")
			task.wait(2)
		end
		return
	end

	-- 11. Auto Pirate Raid (Castle on the Sea, Sea 3)
	if ExtraFarm.pirateRaid then
		if SEA ~= 3 then setStatus("Pirate Raid chi co o Sea 3!") task.wait(2) return end
		local castlePos = Vector3.new(-5496.2, 313.8, -2841.5)
		local best, bd
		for _, m in ipairs(workspace.Enemies:GetChildren()) do
			local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 and (r.Position - castlePos).Magnitude < 900 then
				local d = (r.Position - hrp.Position).Magnitude
				if not bd or d < bd then best, bd = m, d end
			end
		end
		if best then
			fightMobEx(best, function() return "Pirate Raid: " .. best.Name end, best.Name, { stopCheck = function() return not ExtraFarm.pirateRaid end })
		else
			setStatus("Cho Pirate Raid tai Castle on the Sea...")
			task.wait(2)
		end
		return
	end
end

task.spawn(function()
	while gui.Parent do
		if anyExtraFarm() and not Farm.on and not Raid.on then
			local okEx, errEx = pcall(extraFarmStep)
			if not okEx then
				setStatus("Loi Farm mo rong: " .. tostring(errEx))
				warn("[B.an hub] extraFarm:", errEx)
				task.wait(1)
			end
		else
			task.wait(0.3)
		end
	end
end)

-- ---- GUI cho Mastery & Chest (tab Farm) + Boss / Sea Unlock / Event (tab Boss / Event) ----
;(function()
makeSection("Auto Farm Mastery & Chest", mainPage, 40)
local MASTERY_WEAPONS = { "Blox Fruit", "Gun", "Sword" }
local masteryWepBtn = makeButton("Mastery Vu khi: " .. ExtraFarm.masteryWeapon, mainPage, 41)
masteryWepBtn.MouseButton1Click:Connect(function()
	local i = table.find(MASTERY_WEAPONS, ExtraFarm.masteryWeapon) or 1
	ExtraFarm.masteryWeapon = MASTERY_WEAPONS[i % #MASTERY_WEAPONS + 1]
	masteryWepBtn.Text = "Mastery Vu khi: " .. ExtraFarm.masteryWeapon
end)
ExtraFarm._toggles.mastery = makeToggle(mainPage, "Auto Farm Mastery (< 25% HP doi vu khi)", false, function(on)
	if on then stopOtherFarms("mastery") end
	ExtraFarm.mastery = on
	if not on and not isBusy() then setFloat(false) setStatus("Tat") end
end, 42)
ExtraFarm._toggles.chest = makeToggle(mainPage, "Auto Farm Chest (Nhat ruong)", false, function(on)
	if on then stopOtherFarms("chest") end
	ExtraFarm.chest = on
	if not on and not isBusy() then setFloat(false) setStatus("Tat") end
end, 43)
makeToggle(mainPage, "Tu Hop Server khi het ruong", false, function(on)
	ExtraFarm.chestHop = on
end, 44)

-- === TAB BOSS / EVENT ===
makeSection("Mo khoa Sea (Sea 1 -> Sea 3)", bossPage, 10)
if SEA == 1 then
	ExtraFarm._toggles.sea2Unlock = makeToggle(bossPage, "Auto Mo Khoa Sea 2 (Lv 700+)", false, function(on)
		if on then stopOtherFarms("sea2Unlock") end
		ExtraFarm.sea2Unlock = on
		if not on and not isBusy() then setFloat(false) setStatus("Tat") end
	end, 11)
elseif SEA == 2 then
	ExtraFarm._toggles.sea3Unlock = makeToggle(bossPage, "Auto Mo Khoa Sea 3 (Lv 1500+)", false, function(on)
		if on then stopOtherFarms("sea3Unlock") end
		ExtraFarm.sea3Unlock = on
		if not on and not isBusy() then setFloat(false) setStatus("Tat") end
	end, 11)
else
	local maxSeaLbl = Instance.new("TextLabel")
	maxSeaLbl.Size = UDim2.new(1, 0, 0, 26)
	maxSeaLbl.BackgroundTransparency = 1
	maxSeaLbl.LayoutOrder = 11
	setFont(maxSeaLbl, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.Gotham)
	maxSeaLbl.TextSize = 13
	maxSeaLbl.TextXAlignment = Enum.TextXAlignment.Left
	maxSeaLbl.TextColor3 = C.sub
	maxSeaLbl.Text = "Ban dang o Sea 3 (Sea cao nhat)."
	maxSeaLbl.Parent = bossPage
end

makeSection("Auto Farm Boss (" .. SEA_NAME .. ")", bossPage, 20)
local bossPickBtn = makeButton("Chon Boss: " .. ExtraFarm.bossName, bossPage, 21)
bossPickBtn.MouseButton1Click:Connect(function()
	local i = table.find(BOSS_LIST, ExtraFarm.bossName) or 1
	ExtraFarm.bossName = BOSS_LIST[i % #BOSS_LIST + 1]
	bossPickBtn.Text = "Chon Boss: " .. ExtraFarm.bossName
end)
makeToggle(bossPage, "Tu nhan Quest Boss (neu du Lv)", true, function(on)
	ExtraFarm.bossQuest = on
end, 22)
ExtraFarm._toggles.boss = makeToggle(bossPage, "Auto Farm Boss", false, function(on)
	if on then stopOtherFarms("boss") end
	ExtraFarm.boss = on
	if not on and not isBusy() then setFloat(false) setStatus("Tat") end
end, 23)

makeSection("Farm Dac Biet & Event (" .. SEA_NAME .. ")", bossPage, 30)
if SEA == 1 then
	local s1Lbl = Instance.new("TextLabel")
	s1Lbl.Size = UDim2.new(1, 0, 0, 28)
	s1Lbl.BackgroundTransparency = 1
	s1Lbl.LayoutOrder = 31
	setFont(s1Lbl, "TitilliumWeb", Enum.FontWeight.Regular, Enum.Font.Gotham)
	s1Lbl.TextSize = 13
	s1Lbl.TextXAlignment = Enum.TextXAlignment.Left
	s1Lbl.TextColor3 = C.sub
	s1Lbl.Text = "Len Sea 2/3 se tu dong mo them Factory, Bones, Katakuri, Elite, Pirate Raid."
	s1Lbl.Parent = bossPage
elseif SEA == 2 then
	ExtraFarm._toggles.factory = makeToggle(bossPage, "Auto Factory Raid (Pha Core)", false, function(on)
		if on then stopOtherFarms("factory") end
		ExtraFarm.factory = on
		if not on and not isBusy() then setFloat(false) setStatus("Tat") end
	end, 31)
elseif SEA == 3 then
	ExtraFarm._toggles.bones = makeToggle(bossPage, "Auto Farm Bones (Haunted Castle)", false, function(on)
		if on then stopOtherFarms("bones") end
		ExtraFarm.bones = on
		if not on and not isBusy() then setFloat(false) setStatus("Tat") end
	end, 31)
	makeToggle(bossPage, "Auto Doi Xuong Random Surprise", false, function(on)
		ExtraFarm.autoRandomBones = on
	end, 32)
	ExtraFarm._toggles.katakuri = makeToggle(bossPage, "Auto Farm Katakuri / Cake Prince", false, function(on)
		if on then stopOtherFarms("katakuri") end
		ExtraFarm.katakuri = on
		if not on and not isBusy() then setFloat(false) setStatus("Tat") end
	end, 33)
	ExtraFarm._toggles.elite = makeToggle(bossPage, "Auto Elite Hunter (Diablo/Deandre/Urban)", false, function(on)
		if on then stopOtherFarms("elite") end
		ExtraFarm.elite = on
		if not on and not isBusy() then setFloat(false) setStatus("Tat") end
	end, 34)
	ExtraFarm._toggles.pirateRaid = makeToggle(bossPage, "Auto Pirate Raid (Castle on the Sea)", false, function(on)
		if on then stopOtherFarms("pirateRaid") end
		ExtraFarm.pirateRaid = on
		if not on and not isBusy() then setFloat(false) setStatus("Tat") end
	end, 35)
end
end)()

-- ================= AUTO RAID =================
local inRaid
do local _ok, _err = pcall(function()
local RaidList = {
	raids = { "Flame", "Ice", "Quake", "Light", "Dark", "Spider", "Rumble", "Magma", "Buddha", "Sand" },
	advancedRaids = { "Dough", "Phoenix" },
}
task.spawn(function()
	pcall(function()
		local mod = RS:FindFirstChild("Raids") or RS:WaitForChild("Raids", 5)
		local rl = mod and require(mod) or nil
		if type(rl) == "table" and type(rl.raids) == "table" then
			RaidList.raids = rl.raids
			RaidList.advancedRaids = rl.advancedRaids or RaidList.advancedRaids
		end
	end)
end)
local RAID_FRUITS = {}
for _, f in ipairs(RaidList.raids) do table.insert(RAID_FRUITS, f) end
for _, f in ipairs(RaidList.advancedRaids or {}) do table.insert(RAID_FRUITS, f) end
pcall(function()
	local cur = player.Data.DevilFruit.Value:match("^(%a+)%-")
	if cur and table.find(RAID_FRUITS, cur) then Raid.fruit = cur end
end)

local SCIENTIST_POS = (SEA == 2) and Vector3.new(-6561.4, 309.3, -4749.1) or Vector3.new(-5008.5, 313.9, -2817.1)
local ENTITY_POS = (SEA == 2) and Vector3.new(244.5, 0.7, 1807.5) or Vector3.new(-11560.2, 48.4, -7600.3)

local RAID_ENTER_DIST = 1500
local RAID_CHAIN_DIST = 2200
local RAID_MOB_DIST = 1000

local function allRaidIslands()
	local list = {}
	local loc = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")
	if loc then
		for _, p in ipairs(loc:GetChildren()) do
			local n = p.Name:match("^Island (%d+)$")
			if n then table.insert(list, { n = tonumber(n), pos = p:GetPivot().Position, inst = p }) end
		end
	end
	return list
end

local function raidIslands()
	local hrp = getHRP()
	if not hrp then Raid.myChain = nil return {} end
	local all = allRaidIslands()
	if #all == 0 then Raid.myChain = nil return {} end

	local byInst = {}
	for _, isl in ipairs(all) do byInst[isl.inst] = isl end

	local chain = {}
	if Raid.myChain then
		local nearMine = false
		for n, inst in pairs(Raid.myChain) do
			local isl = byInst[inst]
			if isl then
				chain[n] = isl
				if (isl.pos - hrp.Position).Magnitude < RAID_CHAIN_DIST then
					nearMine = true
				end
			end
		end
		if not nearMine then chain = {} end
	end

	if not next(chain) then
		local seed, bestD
		for _, isl in ipairs(all) do
			local d = (isl.pos - hrp.Position).Magnitude
			if d < RAID_ENTER_DIST and (not bestD or d < bestD) then
				seed, bestD = isl, d
			end
		end
		if not seed then Raid.myChain = nil return {} end
		chain[seed.n] = seed
	end

	local changed = true
	while changed do
		changed = false
		for n, cur in pairs(chain) do
			for _, dir in ipairs({ 1, -1 }) do
				local targetN = n + dir
				if targetN >= 1 and not chain[targetN] then
					local best, bestD
					for _, cand in ipairs(all) do
						if cand.n == targetN then
							local d = (cand.pos - cur.pos).Magnitude
							if d < RAID_CHAIN_DIST and (not bestD or d < bestD) then
								best, bestD = cand, d
							end
						end
					end
					if best then
						chain[targetN] = best
						changed = true
					end
				end
			end
		end
	end

	local saved, list = {}, {}
	for n, isl in pairs(chain) do
		saved[n] = isl.inst
		table.insert(list, isl)
	end
	Raid.myChain = saved
	table.sort(list, function(a, b) return a.n < b.n end)
	return list
end

inRaid = function()
	return #raidIslands() > 0
end

local function nearestEnemy(range, islands)
	local hrp = getHRP()
	local best, bd
	for _, m in ipairs(workspace.Enemies:GetChildren()) do
		local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
		if h and r and h.Health > 0 then
			local d = (r.Position - hrp.Position).Magnitude
			if d < range and (not bd or d < bd) then
				local onIsland = not islands
				if islands then
					for _, isl in ipairs(islands) do
						if (r.Position - isl.pos).Magnitude < RAID_MOB_DIST then onIsland = true break end
					end
				end
				if onIsland then best, bd = m, d end
			end
		end
	end
	return best
end

local function nearestRSMob(islands)
	local hrp = getHRP()
	if not hrp or not islands or #islands == 0 then return nil end
	local best, bestPos, bd
	for _, m in ipairs(RS:GetChildren()) do
		if m:IsA("Model") then
			local h = m:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 then
				local pos = m:GetPivot().Position
				if pos.Y > -5000 then
					local onMine = false
					for _, isl in ipairs(islands) do
						if (pos - isl.pos).Magnitude < RAID_MOB_DIST then onMine = true break end
					end
					if onMine then
						local d = (pos - hrp.Position).Magnitude
						if not bd or d < bd then best, bestPos, bd = m, pos, d end
					end
				end
			end
		end
	end
	return best, bestPos
end

local function hasChip()
	local function check(container)
		for _, t in ipairs(container:GetChildren()) do
			if t:IsA("Tool") and t.Name:find("Microchip") then return true end
		end
	end
	return check(player.Backpack) or (player.Character and check(player.Character))
end

local function physicalFruit()
	for _, c in ipairs({ player.Backpack, player.Character }) do
		if c then
			for _, t in ipairs(c:GetChildren()) do
				if t:IsA("Tool") and t.Name:find(" Fruit$") then return t.Name end
			end
		end
	end
end

local CHEAP_FRUITS_FALLBACK = {
	{ Name = "Rocket-Rocket", Price = 5000 },
	{ Name = "Spin-Spin", Price = 7500 },
	{ Name = "Blade-Blade", Price = 30000 },
	{ Name = "Spring-Spring", Price = 60000 },
	{ Name = "Bomb-Bomb", Price = 80000 },
	{ Name = "Smoke-Smoke", Price = 100000 },
	{ Name = "Spike-Spike", Price = 180000 },
	{ Name = "Flame-Flame", Price = 250000 },
	{ Name = "Ice-Ice", Price = 350000 },
	{ Name = "Sand-Sand", Price = 420000 },
	{ Name = "Dark-Dark", Price = 500000 },
	{ Name = "Eagle-Eagle", Price = 550000 },
	{ Name = "Diamond-Diamond", Price = 600000 },
	{ Name = "Light-Light", Price = 650000 },
	{ Name = "Rubber-Rubber", Price = 750000 },
	{ Name = "Ghost-Ghost", Price = 940000 },
	{ Name = "Magma-Magma", Price = 960000 },
}

local function loadCheapFruit()
	local maxVal = Raid.maxFruitValue or 1000000
	local list = {}
	local getOk, fruits = pcall(function() return CommF:InvokeServer("GetFruits", false) end)
	if getOk and type(fruits) == "table" then
		for _, f in ipairs(fruits) do
			if type(f) == "table" and type(f.Name) == "string" and type(f.Price) == "number" and f.Price > 0 and f.Price < maxVal then
				table.insert(list, { Name = f.Name, Price = f.Price })
			end
		end
	end
	if #list == 0 then
		for _, f in ipairs(CHEAP_FRUITS_FALLBACK) do
			if f.Price < maxVal then table.insert(list, f) end
		end
	end
	table.sort(list, function(a, b) return a.Price < b.Price end)

	for _, f in ipairs(list) do
		if not Raid.on then return nil end
		local _, loadRes = pcall(function() return CommF:InvokeServer("LoadFruit", f.Name) end)
		task.wait(0.15)
		if physicalFruit() then
			print(("[B.an hub] Da rut trai cui %s ($%d) -> %s"):format(f.Name, f.Price, tostring(loadRes)))
			return f
		end
	end
	return nil
end

local function buyChip()
	local pf = physicalFruit()
	if pf then
		setStatus("Dang cam trai vat ly (" .. pf .. "), cat vao kho truoc de khong bi doi mat")
		task.wait(5)
		return
	end
	local npc = findNPC("Mysterious Scientist")
	local pos = npc and npc.Position or SCIENTIST_POS
	setStatus("Bay toi Mysterious Scientist mua chip " .. Raid.fruit)
	if not moveTo(CFrame.new(pos + Vector3.new(0, 3, 0))) then return end
	task.wait(0.5)
	local r = CommF:InvokeServer("RaidsNpc", "Select", Raid.fruit)
	print("[B.an hub] Mua chip", Raid.fruit, "->", r)
	if r == 1 or hasChip() then
		setStatus("Da mua chip " .. Raid.fruit)
		task.wait(1)
		return
	end

	local isAdvanced = table.find(RaidList.advancedRaids, Raid.fruit) ~= nil
	if Raid.useFruit and not isAdvanced then
		setStatus("Khong mua duoc bang tien -> tim trai cui (< 1M) trong ruong...")
		local cheap = loadCheapFruit()
		if cheap then
			setStatus(("Doi %s ($%d) lay chip %s..."):format(cheap.Name, cheap.Price, Raid.fruit))
			task.wait(0.3)
			local r2 = CommF:InvokeServer("RaidsNpc", "Select", Raid.fruit)
			print("[B.an hub] Doi trai lay chip", cheap.Name, Raid.fruit, "->", r2)
			if r2 == 1 or hasChip() then
				setStatus("Da doi " .. cheap.Name .. " lay chip " .. Raid.fruit)
				task.wait(1)
				return
			end
			for _, t in ipairs(player.Backpack:GetChildren()) do
				if t:IsA("Tool") and t.Name:find(" Fruit$") then
					pcall(function() CommF:InvokeServer("StoreFruit", cheap.Name, t) end)
					break
				end
			end
		else
			setStatus("Khong mua duoc bang tien & het trai cui (< 1M) trong ruong")
			task.wait(15)
			return
		end
	end

	setStatus("Mua chip khong duoc: " .. tostring(r))
	task.wait(15)
end

local function startRaid()
	local map = workspace:FindFirstChild("Map")
	local raidArea = map and ((SEA == 2 and (map:FindFirstChild("CircleIsland") or map:FindFirstChild("Circle"))) or map:FindFirstChild("Boat Castle"))
	local summon = raidArea and raidArea:FindFirstChild("RaidSummon2", true)
	local cd = summon and summon:FindFirstChildWhichIsA("ClickDetector", true)
	if not cd then
		setStatus("Khong thay nut raid (" .. (SEA == 2 and "Hot & Cold, Sea 2" or "Castle on the Sea, Sea 3") .. ")")
		task.wait(3)
		return
	end
	setStatus("Bay toi nut raid (" .. SEA_NAME .. ")...")
	if not moveTo(CFrame.new(cd.Parent.Position + Vector3.new(0, 4, 0))) then return end
	task.wait(0.5)
	Raid.myChain = nil
	ExtraFarm.fireClick(cd)
	print("[B.an hub] Da bam nut raid (" .. SEA_NAME .. ")")
	setStatus("Da bam nut raid, cho vao raid...")
	for _ = 1, 30 do
		if inRaid() or not Raid.on then return end
		task.wait(1)
	end
end

local function doAwaken()
	for _ = 1, 6 do
		local c = CommF:InvokeServer("Awakener", "Check")
		if type(c) ~= "table" then
			setStatus("Thuc tinh: khong con chieu nao de thuc tinh")
			return
		end
		local frags = player.Data.Fragments.Value
		if frags < (c.Cost or math.huge) then
			setStatus(("Thuc tinh %s: thieu F (can %d, co %d)"):format(tostring(c.Key), c.Cost, frags))
			return
		end
		local r = CommF:InvokeServer("Awakener", "Awaken")
		print("[B.an hub] Thuc tinh", c.Key, c.Cost, "->", r)
		if r ~= 1 then return end
		setStatus("Da thuc tinh " .. tostring(c.Key))
		task.wait(1)
	end
end

local function raidStep()
	local hrp, hum = getHRP()
	if not hrp or not hum or hum.Health <= 0 then
		setStatus("Cho hoi sinh...")
		task.wait(1)
		return
	end
	setFloat(true)

	local isl = raidIslands()
	if #isl > 0 then
		if lowHp(hum) then retreatAndHeal(nil) return end
		local mob = nearestEnemy(2000, isl)
		if mob then
			fightMob(mob, function() return "Raid: danh " .. mob.Name end)
			return
		end
		local rsMob, rsPos = nearestRSMob(isl)
		if rsMob and rsPos then
			setStatus("Raid: bay toi quai " .. rsMob.Name .. "...")
			moveTo(CFrame.new(rsPos + Vector3.new(0, 25, 0)))
			task.wait(0.4)
			return
		end
		local last = isl[#isl]
		if last and (last.pos - hrp.Position).Magnitude > 150 then
			setStatus("Raid: bay toi dao " .. last.n)
			moveTo(CFrame.new(last.pos + Vector3.new(0, 60, 0)))
		else
			setStatus("Raid: cho quai / dao tiep theo...")
			task.wait(1)
		end
		return
	end

	local ent = findNPC("Mysterious Entity")
	local entPos = ent and ent.Position or ENTITY_POS
	if (entPos - hrp.Position).Magnitude < 400 then
		if Raid.awaken then doAwaken() end
		task.wait(1)
		CommF:InvokeServer("Awakener", "Teleport")
		task.wait(5)
		return
	end

	if not hasChip() then buyChip() return end
	startRaid()
end

task.spawn(function()
	while gui.Parent do
		if Raid.on then
			local rOk, err = pcall(raidStep)
			if not rOk then
				setStatus("Loi raid: " .. tostring(err))
				warn("[B.an hub] raid " .. tostring(err))
				task.wait(1)
			end
		else
			task.wait(0.3)
		end
	end
	Raid.on = false
end)

makeSection("Auto Raid & Thuc Tinh", raidPage)
local raidRow = makeRow2(raidPage)
local raidFruitBtn = makeButton("Trai raid: " .. Raid.fruit, raidRow)
local quickChipBtn = makeButton("Mua Chip (" .. Raid.fruit .. ")", raidRow)

local function updateRaidFruitText()
	raidFruitBtn.Text = Raid.on and ("Trai: " .. Raid.fruit .. " (khoa)") or ("Trai raid: " .. Raid.fruit)
	quickChipBtn.Text = "Mua Chip (" .. Raid.fruit .. ")"
end
raidFruitBtn.MouseButton1Click:Connect(function()
	if Raid.on then
		setStatus("Tat Auto Raid truoc khi doi trai raid")
		return
	end
	local i = table.find(RAID_FRUITS, Raid.fruit) or 0
	Raid.fruit = RAID_FRUITS[i % #RAID_FRUITS + 1]
	updateRaidFruitText()
end)
quickChipBtn.MouseButton1Click:Connect(function()
	local r = CommF:InvokeServer("RaidsNpc", "Select", Raid.fruit)
	setStatus("Mua chip " .. Raid.fruit .. " -> " .. tostring(r))
end)

raidToggle = makeToggle(raidPage, "Auto Raid (tu mua chip + vao raid)", false, function(on)
	if on and stopOtherFarms then stopOtherFarms("raid") end
	Raid.on = on
	updateRaidFruitText()
	if not on then Raid.myChain = nil end
	if not on and not isBusy() then setFloat(false) end
	if not on then setStatus("Tat raid") end
end)

makeToggle(raidPage, "Auto thuc tinh (du F)", true, function(on)
	Raid.awaken = on
end)

makeToggle(raidPage, "Dung trai cui trong ruong (< 1M)", true, function(on)
	Raid.useFruit = on
end)

local raidNote = Instance.new("TextLabel")
raidNote.Size = UDim2.new(1, 0, 0, 50)
raidNote.BackgroundColor3 = C.card
raidNote.BorderSizePixel = 0
setFont(raidNote, "TitilliumWeb", Enum.FontWeight.Regular, Enum.Font.Gotham)
raidNote.TextSize = 13
raidNote.TextWrapped = true
raidNote.TextXAlignment = Enum.TextXAlignment.Left
raidNote.TextColor3 = C.sub
raidNote.Text = "Ho tro ca Sea 2 (Hot & Cold) & Sea 3 (Castle on the Sea). Muon vao phong thuc tinh phai dung dung trai cua raid."
raidNote.Parent = raidPage
corner(raidNote, 7)
addStroke(raidNote, C.border, 1, 0.4)
local rnPad = Instance.new("UIPadding")
rnPad.PaddingLeft = UDim.new(0, 10)
rnPad.PaddingRight = UDim.new(0, 10)
rnPad.Parent = raidNote
end) if not _ok then warn("[B.an hub] Auto Raid:", _err) end end

-- Thanh trang thai da ghim san o day khung (bottomBar), khong can lap lai o tung tab
local function makeStatusLabel()
	return pinnedStatus
end

-- ================= TELEPORT (BAY) QUA CAC DAO =================
local SKIP = { "^Trial", "Dimension$", "^Sea$", "Sharkman", "Temple of Time", "Ancient Clock" }
local function skipLoc(name)
	for _, p in ipairs(SKIP) do if name:find(p) then return true end end
	return false
end

local function groundAt(x, z, fallbackY)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { player.Character, workspace.Enemies }
	local hit = workspace:Raycast(Vector3.new(x, 3000, z), Vector3.new(0, -4000, 0), params)
	if hit and hit.Material ~= Enum.Material.Water then return hit.Position.Y + 5 end
	return fallbackY + 50
end

local function flyToLocation(name, pos)
	if Mover.active then return end
	if Farm.on then farmToggle.Set(false) end
	if Raid.on and raidToggle then raidToggle.Set(false) end
	if stopOtherFarms then stopOtherFarms("mover") end
	task.wait(0.3)
	Mover.active = true
	task.spawn(function()
		local flyOk, err = pcall(function()
			setFloat(true)
			if SEA == 3 and pos.Y < -1500 then
				if not onSubmerged() then travelToSubmerged() end
				if onSubmerged() then moveTo(CFrame.new(pos + Vector3.new(0, 20, 0))) end
			else
				setStatus("Dang bay toi " .. name)
				local y = (pos.Z > 25000 or pos.X > 50000 or pos.Y > 4000) and (pos.Y + 5) or groundAt(pos.X, pos.Z, pos.Y)
				moveTo(CFrame.new(pos.X, y, pos.Z))
			end
		end)
		if not flyOk then warn("[B.an hub] teleport " .. tostring(err)) end
		Mover.active = false
		setFloat(false)
		setStatus(flyOk and ("Da toi " .. name) or ("Loi teleport: " .. tostring(err)))
	end)
end

local function travelSea(targetSea)
	setStatus("Dang dich chuyen sang Sea " .. targetSea .. "...")
	saveSettings()
	ExtraFarm.clearQueue()
	ExtraFarm.queueReload()
	if targetSea == 1 then
		pcall(function() CommF:InvokeServer("TravelMain") end)
	elseif targetSea == 2 then
		pcall(function() CommF:InvokeServer("TravelDressrosa") end)
	elseif targetSea == 3 then
		pcall(function() CommF:InvokeServer("TravelZou") end)
	end
end

-- ================= NHIEM VU AN SEA 1 (ISLAND SECRETS: LV 2800 -> 3000) =================
do local _ok, _err = pcall(function()
	local SEA1_ISLAND_POS = {
		["Colosseum"] = Vector3.new(-2143.4, 152.1, -3025.5),
		["Desert"] = Vector3.new(1330.7, 103.6, 4489.3),
		["Fountain"] = Vector3.new(5420.3, 431.0, 4396.4),
		["Frozen Village"] = Vector3.new(1394.5, 39.0, -1321.6),
		["Jungle"] = Vector3.new(-1340.2, 136.0, -101.4),
		["Magma Village"] = Vector3.new(-5514.0, 64.5, 8577.4),
		["Marine Fortress"] = Vector3.new(-5180.2, 281.3, 4383.0),
		["Middle Town"] = Vector3.new(-703.2, 9.6, 1575.2),
		["Pirate Village"] = Vector3.new(-807.7, 27.8, 4119.3),
		["Prison"] = Vector3.new(5270.6, 163.5, 844.7),
		["Sky"] = Vector3.new(-4808.8, 721.3, -2668.8),
		["SkyArea2"] = Vector3.new(-7950.0, 5815.7, -1968.3),
		["Underwater City"] = Vector3.new(61148.0, 20.6, 1366.1),
	}

	local SEA1_ISLAND_GIVER = {
		["Colosseum"] = "Colosseum Quest Giver",
		["Desert"] = "Desert Adventurer",
		["Fountain"] = "Freebooter",
		["Frozen Village"] = "Villager",
		["Jungle"] = "Adventurer",
		["Magma Village"] = "The Mayor",
		["Marine Fortress"] = "Marine",
		["Middle Town"] = "Secrets Master",
		["Pirate Village"] = "Pirate Adventurer",
		["Prison"] = "Jail Keeper",
		["Sky"] = "Sky Adventurer",
		["SkyArea2"] = "Sky Quest Giver 2",
		["Underwater City"] = "King Neptune",
	}

	local SECRET_DEFS = {} -- [addr] = { addr, island, key, rumor, isBoss, repeatable, pos }
	local SECRET_ORDER = {} -- sorted list of defs

	-- Tai danh sach 39 Nhiem vu an (BonusMoments) truc tiep tu Definitions.Map.Sea1
	pcall(function()
		local lib = RS:FindFirstChild("Definitions")
			and RS.Definitions:FindFirstChild("Map")
			and RS.Definitions.Map:FindFirstChild("DEFINITIONS")
			and RS.Definitions.Map.DEFINITIONS:FindFirstChild("LIBRARY")
			and RS.Definitions.Map.DEFINITIONS.LIBRARY:FindFirstChild("Sea1")
		if not lib then return end
		for _, islMod in ipairs(lib:GetChildren()) do
			local okI, data = pcall(require, islMod)
			if okI and type(data) == "table" and data.BonusMoments then
				-- Lay toa do TP chinh xac neu co
				if data.TeleportPoints then
					for _, tp in pairs(data.TeleportPoints) do
						if typeof(tp) == "Vector3" then
							SEA1_ISLAND_POS[islMod.Name] = tp
							break
						elseif typeof(tp) == "CFrame" then
							SEA1_ISLAND_POS[islMod.Name] = tp.Position
							break
						elseif type(tp) == "table" then
							for _, vv in pairs(tp) do
								if typeof(vv) == "Vector3" then SEA1_ISLAND_POS[islMod.Name] = vv break
								elseif typeof(vv) == "CFrame" then SEA1_ISLAND_POS[islMod.Name] = vv.Position break end
							end
						end
					end
				end
				for _, bm in pairs(data.BonusMoments) do
					if type(bm) == "table" and bm.Index and bm.Index.Key then
						local island = bm.Index.Island or islMod.Name
						local key = bm.Index.Key
						local addr = (bm.Index.Map or "Sea1") .. "/" .. island .. "/" .. key
						local tags = bm.Tags or {}
						local isBoss = table.find(tags, "AwakenedBossBattle") ~= nil
						local rep = table.find(tags, "Repeatable") ~= nil
						local rumor = (bm.Dialogue and bm.Dialogue.Rumor and bm.Dialogue.Rumor[1]) or ""
						local entry = {
							addr = addr, island = island, key = key,
							rumor = rumor, isBoss = isBoss, repeatable = rep,
							pos = SEA1_ISLAND_POS[island],
						}
						SECRET_DEFS[addr] = entry
						table.insert(SECRET_ORDER, entry)
					end
				end
			end
		end
		table.sort(SECRET_ORDER, function(a, b)
			if a.island ~= b.island then return a.island < b.island end
			return a.key < b.key
		end)
	end)

	local secretDoneMap = {} -- [addr] = bool
	local SECRET_HANDLERS = {} -- [key] = function(target, hrp) -> "busy" | "try" | "skip" (dien o duoi)
	local secretInfoLbl, secretPickBtn
	local skipSet = {} -- [addr] = expireClock
	local promptCooldown = {} -- [Instance] = lastClock
	local currentFocusAddr = nil
	local focusStartClock = 0
	local lastRaidHint = nil -- { state, island, boss, seconds, at }
	local lastRaidHintAt = 0
	local lastActiveIsland = nil -- Dao dang mo su kien Boss Thuc Tinh (neu co)
	local progressLoaded = false

	-- Bi mat Boss Thuc Tinh (tag AwakenedBossBattle) chua xong tren 1 dao
	local function bossItemOn(island)
		if not island then return nil end
		for _, item in ipairs(ExtraFarm.secretState.todo) do
			if item.isBoss and item.island == island then return item end
		end
		return nil
	end

	-- RF/RequestNextRaidHint tra ve bang { State = "Dormant", Island = "Frozen Village", Boss = "Yeti", Seconds = 34, Rumor = {...} }
	-- khi Boss chua ra, va tra ve nil khi Boss DANG MO (luc do xem RF/RequestMomentEventStages)
	local function getNextRaidHint(force)
		if not force and (os.clock() - lastRaidHintAt < 10) then return lastRaidHint end
		lastRaidHintAt = os.clock()
		local rf = NetFolder:FindFirstChild("RF/RequestNextRaidHint")
		if not rf then lastRaidHint = nil return nil end
		local ok, res = pcall(function() return rf:InvokeServer() end)
		if ok and type(res) == "table" and type(res.Island) == "string" then
			lastRaidHint = {
				state = tostring(res.State or ""),
				island = res.Island,
				boss = tostring(res.Boss or "?"),
				seconds = tonumber(res.Seconds) or 0,
				at = os.clock(),
			}
		else
			lastRaidHint = nil
		end
		return lastRaidHint
	end

	local function hintSecondsLeft(h)
		if not h then return math.huge end
		return math.max(0, h.seconds - (os.clock() - h.at))
	end

	local function hopOlderBossServer()
		if Hop.busy then return end
		Hop.busy = true
		local visFile = "banhub_secret_visited.json"
		local vis = {}
		pcall(function()
			if isfile and readfile and isfile(visFile) then
				local d = HttpService:JSONDecode(readfile(visFile))
				if type(d) == "table" then vis = d end
			end
		end)
		local now = os.time()
		for id, ts in pairs(vis) do
			if now - (tonumber(ts) or 0) > 900 then vis[id] = nil end
		end
		vis[game.JobId] = now
		pcall(function() if writefile then writefile(visFile, HttpService:JSONEncode(vis)) end end)

		setStatus("San Boss Bi Mat: dang tim server chay lau (6-10 nguoi)...")
		local chosen
		local cursor = ""
		for _ = 1, 3 do
			local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true%s"):format(
				game.PlaceId, cursor ~= "" and ("&cursor=" .. cursor) or ""
			)
			local okR, res = ExtraFarm.httpRequest({ Url = url, Method = "GET" })
			if not okR or not res or res.StatusCode ~= 200 then break end
			local dec = HttpService:JSONDecode(res.Body)
			local data = dec and dec.data or {}
			local pref, fallback = {}, {}
			for _, s in ipairs(data) do
				if s.id and s.id ~= game.JobId and not vis[s.id] and s.playing and s.maxPlayers and s.playing < s.maxPlayers then
					if s.playing >= 5 and s.playing <= (s.maxPlayers - 2) then
						table.insert(pref, s)
					elseif s.playing >= 2 then
						table.insert(fallback, s)
					end
				end
			end
			local pool = #pref > 0 and pref or fallback
			if #pool > 0 then
				chosen = pool[math.random(1, math.min(#pool, 15))]
				break
			end
			cursor = dec and dec.nextPageCursor or ""
			if cursor == "" then break end
		end
		if not chosen then
			Hop.busy = false
			setStatus("San Boss Bi Mat: chua tim thay server dong moi, thu lai...")
			task.wait(5)
			return
		end
		vis[chosen.id] = os.time()
		pcall(function() if writefile then writefile(visFile, HttpService:JSONEncode(vis)) end end)
		setStatus(("San Boss Bi Mat: Hop server dong (%d/%d nguoi)..."):format(chosen.playing, chosen.maxPlayers))
		saveSettings()
		ExtraFarm.clearQueue()
		ExtraFarm.queueReload()
		local okT = pcall(function() RS:WaitForChild("__ServerBrowser"):InvokeServer("teleport", chosen.id) end)
		if not okT then
			pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, chosen.id, player) end)
		end
		task.wait(10)
		Hop.busy = false
	end

	local function getSelectedSecret()
		local st = ExtraFarm.secretState
		if ExtraFarm.secretTarget ~= "Tu dong (chua xong)" then
			for _, item in ipairs(st.todo) do
				if (item.island .. " - " .. item.key) == ExtraFarm.secretTarget then
					return item
				end
			end
			-- Neu bi mat da chon vua xong -> quay ve Tu dong
			ExtraFarm.secretTarget = "Tu dong (chua xong)"
			if secretPickBtn then secretPickBtn.Text = "Bi mat: Tu dong" end
		end
		-- Tu dong: chi chon Bi mat giai do / kham pha (lam duoc o moi server).
		-- Bi mat Boss Thuc Tinh duoc xu ly rieng theo su kien (RequestMomentEventStages / RequestNextRaidHint).
		local now = os.clock()
		local firstNonBoss
		for _, item in ipairs(st.todo) do
			if not item.isBoss then
				firstNonBoss = firstNonBoss or item
				if not skipSet[item.addr] or now >= skipSet[item.addr] then
					return item
				end
			end
		end
		if firstNonBoss then
			-- Tat ca bi mat giai do deu dang bi tam bo qua -> xoa danh sach bo qua, lam lai vong moi
			table.clear(skipSet)
			return firstNonBoss
		end
		return nil
	end

	local function updateSecretCard()
		local st = ExtraFarm.secretState
		local cap = player:GetAttribute("LevelCap") or math.max(2800, player.Data.Level.Value)
		st.cap = cap
		if not secretInfoLbl then return end
		local cur = getSelectedSecret()
		local head = ("LevelCap: %d / 3000 | Bi mat Sea 1: %d / %d (Con %d)"):format(cap, st.done, st.total, #st.todo)
		local raidLine = ""
		if lastActiveIsland then
			raidLine = ("\n[BOSS DANG MO] %s%s"):format(lastActiveIsland, bossItemOn(lastActiveIsland) and " (can lam)" or " (da xong)")
		elseif lastRaidHint then
			raidLine = ("\n[Boss tiep] %s @ %s - con %ds%s"):format(
				lastRaidHint.boss, lastRaidHint.island, math.floor(hintSecondsLeft(lastRaidHint)),
				bossItemOn(lastRaidHint.island) and " (can lam)" or " (da xong)")
		end
		if #st.todo == 0 then
			secretInfoLbl.Text = head .. "\nDa hoan thanh tat ca Nhiem vu an Sea 1!"
		elseif cur then
			local tag = cur.isBoss and " [Boss Thuc Tinh]" or (cur.repeatable and " [Chien dau / Lap lai]" or " [Giai do / Kham pha]")
			local hint = cur.rumor ~= "" and ("\nGoi y: " .. cur.rumor) or ""
			secretInfoLbl.Text = head .. raidLine .. ("\nMuc tieu: %s - %s%s%s"):format(cur.island, cur.key, tag, hint)
		else
			secretInfoLbl.Text = head .. raidLine .. "\nChi con Bi mat Boss Thuc Tinh -> cho Boss ra (hoac bat Hop Server)"
		end
	end

	local function applySecretProgress(data)
		if type(data) ~= "table" then return end
		local st = ExtraFarm.secretState
		local doneCnt, totalCnt = 0, 0
		local todo = {}
		for addr, isDone in pairs(data) do
			secretDoneMap[addr] = isDone and true or false
			totalCnt += 1
			if isDone then
				doneCnt += 1
			else
				local def = SECRET_DEFS[addr]
				if not def then
					local isl, key = addr:match("^[^/]+/([^/]+)/(.+)$")
					def = {
						addr = addr,
						island = isl or "Middle Town",
						key = key or addr,
						rumor = "",
						isBoss = false,
						repeatable = false,
						pos = SEA1_ISLAND_POS[isl or "Middle Town"],
					}
					SECRET_DEFS[addr] = def
				end
				table.insert(todo, def)
			end
		end
		-- Uu tien: Bi mat thuong truc (khong phai Boss theo gio) truoc; Boss Thuc Tinh chi bay toi khi thuc su mo su kien!
		table.sort(todo, function(a, b)
			-- Bi mat co cach lam rieng (SECRET_HANDLERS) duoc lam truoc het
			local pa = a.isBoss and 3 or (SECRET_HANDLERS[a.key] and 0) or (a.repeatable and 1 or 2)
			local pb = b.isBoss and 3 or (SECRET_HANDLERS[b.key] and 0) or (b.repeatable and 1 or 2)
			if pa ~= pb then return pa < pb end
			if a.island ~= b.island then return a.island < b.island end
			return a.key < b.key
		end)
		st.done = doneCnt
		st.total = math.max(totalCnt, #SECRET_ORDER)
		st.todo = todo
		progressLoaded = true
		updateSecretCard()
	end

	local function refreshSecretProgress()
		local rf = NetFolder:FindFirstChild("RF/RequestBonusMomentReplication")
		if not rf then return false end
		local ok, res = pcall(function() return rf:InvokeServer({ Type = "GetMomentProgress" }) end)
		if ok and type(res) == "table" and type(res.Data) == "table" then
			applySecretProgress(res.Data)
			return true
		end
		return false
	end

	-- Lang nghe cap nhat real-time ngay khi vua hoan thanh 1 Bi mat (+5 Lv)
	ExtraFarm._secretConns = {}
	local bmChanged = NetFolder:FindFirstChild("RE/OnBonusMomentReplicatedChange")
	if bmChanged and bmChanged:IsA("RemoteEvent") then
		table.insert(ExtraFarm._secretConns, bmChanged.OnClientEvent:Connect(function(payload)
			if type(payload) == "table" and type(payload.Data) == "table" then
				local wasLoaded, before = progressLoaded, ExtraFarm.secretState.done
				applySecretProgress(payload.Data)
				-- Chi bao "Hoan thanh" khi so bi mat xong thuc su tang (su kien nay cung ban ra khi chi dong bo lai)
				if wasLoaded and ExtraFarm.secretState.done > before then
					currentFocusAddr = nil
					setStatus(("Hoan thanh Bi Mat! Tien do: %d/%d | Cap %d"):format(
						ExtraFarm.secretState.done, ExtraFarm.secretState.total, player:GetAttribute("LevelCap") or 2800
					))
				end
			end
		end))
	end

	-- Loc Prompt/ClickDetector khong phai cua Bi mat (bo qua Set Home, Boat Dealer, Blox Fruit Dealer...)
	local IGNORE_PROMPT_WORDS = { "boat", "fruit dealer", "set home", "home point", "luxury", "sword dealer", "ench", "gacha", "shop", "title", "barista", "travelling" }
	local function isSecretInteractable(inst)
		if not inst or not inst.Parent then return false end
		local full = inst:GetFullName():lower()
		local txt = ""
		if inst:IsA("ProximityPrompt") then
			if not inst.Enabled then return false end
			txt = ((inst.ActionText or "") .. " " .. (inst.ObjectText or "")):lower()
		end
		for _, w in ipairs(IGNORE_PROMPT_WORDS) do
			if full:find(w, 1, true) or txt:find(w, 1, true) then return false end
		end
		if full:find("bonusmoment") or full:find("secret") or full:find("event") or full:find("puzzle")
			or full:find("windmill") or full:find("tavern") or full:find("flag") or full:find("snowman")
			or full:find("zipline") or full:find("pipe") or full:find("wire") or full:find("pearl")
			or full:find("bubble") or full:find("lever") or full:find("statue") or full:find("cactus")
			or full:find("banana") or full:find("hasan") or full:find("tablet") or full:find("monkey")
			or full:find("sewer") or full:find("slime") or full:find("ore") or full:find("ice")
			or full:find("bell") or full:find("mirror") or full:find("light") or full:find("chest")
			or full:find("pot") or full:find("rope") or full:find("lookout") or full:find("grave") then
			return true
		end
		-- Neu la ProximityPrompt nam trong Map hoac BonusMoments (khong phai NPC thuong)
		if inst:IsA("ProximityPrompt") and not full:find("players%.") then
			return true
		end
		return false
	end

	-- Cache danh sach ProximityPrompt / ClickDetector (quet workspace:GetDescendants() moi buoc gay giat lag)
	local interactCache = { at = -100, list = {} }
	local function getInteractables()
		if os.clock() - interactCache.at > 5 then
			local list = {}
			for _, d in ipairs(workspace:GetDescendants()) do
				if d:IsA("ProximityPrompt") or d:IsA("ClickDetector") then table.insert(list, d) end
			end
			interactCache = { at = os.clock(), list = list }
		end
		return interactCache.list
	end

	local function getObjPos(inst)
		local p = inst.Parent
		if p and p:IsA("Attachment") then return p.WorldPosition end
		if p and p:IsA("BasePart") then return p.Position end
		if p and p:IsA("Model") then return p:GetPivot().Position end
		local bp = p and p:FindFirstChildWhichIsA("BasePart")
		return bp and bp.Position or nil
	end

	local function triggerInteractable(inst)
		if inst:IsA("ProximityPrompt") then
			ExtraFarm.firePrompt(inst)
		elseif inst:IsA("ClickDetector") then
			ExtraFarm.fireClick(inst)
		end
	end

	-- Quet quai su kien / Boss Thuc Tinh tren dao Sea 1 (tu dong bo qua 100% quai & Boss thuong tu QuestData Sea 1)
	local NORMAL_SEA1_MOBS = {
		["Bandit"] = true, ["Trainee"] = true, ["Monkey"] = true, ["Gorilla"] = true,
		["Pirate"] = true, ["Brute"] = true, ["Desert Bandit"] = true, ["Desert Officer"] = true,
		["Snow Bandit"] = true, ["Snowman"] = true, ["Chief Petty Officer"] = true,
		["Sky Bandit"] = true, ["Dark Master"] = true, ["Prisoner"] = true, ["Dangerous Prisoner"] = true,
		["Ruthless Prisoner"] = true, ["Toga Warrior"] = true, ["Gladiator"] = true,
		["Military Soldier"] = true, ["Military Spy"] = true, ["Fishman Warrior"] = true,
		["Fishman Commando"] = true, ["God's Guard"] = true, ["Shanda"] = true,
		["Royal Squad"] = true, ["Royal Soldier"] = true, ["Galley Pirate"] = true, ["Galley Captain"] = true,
		-- Boss thuong Sea 1 (bao gom ca ten moi Update 30 nhu Chef, Ruthless Prisoner...)
		["The Gorilla King"] = true, ["Bobby"] = true, ["Chef"] = true, ["Yeti"] = true, ["Ice Admiral"] = true,
		["Mob Leader"] = true, ["Vice Admiral"] = true, ["Warden"] = true, ["Chief Warden"] = true,
		["Swan"] = true, ["Magma Admiral"] = true, ["Fishman Lord"] = true, ["Wysper"] = true,
		["Thunder God"] = true, ["Cyborg"] = true, ["Saber Expert"] = true, ["The Saw"] = true,
		["Saw"] = true, ["Greybeard"] = true,
	}
	-- Tu dong nap them toan bo ten quai / boss thuong Sea 1 tu RS.Quests de khong bao gio nhan nham khi game doi ten
	for qKey, qList in pairs(QuestData) do
		local qInfo = QUEST_INFO[qKey]
		if qInfo and qInfo.sea == 1 and type(qList) == "table" then
			for _, q in pairs(qList) do
				local mobName = next(q.Task or {})
				if mobName then NORMAL_SEA1_MOBS[mobName] = true end
			end
		end
	end
	local immuneMobs = {} -- [Model] = expireClock

	local function findSecretMobNear(center, radius)
		local hrp = getHRP()
		if not hrp then return nil end
		local now = os.clock()
		local bestSpec, bdSpec, bestAny, bdAny
		for _, m in ipairs(workspace.Enemies:GetChildren()) do
			local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 and (r.Position - center).Magnitude <= radius then
				if (immuneMobs[m] or 0) <= now and not m:FindFirstChildOfClass("ForceField") then
					local d = (r.Position - hrp.Position).Magnitude
					local low = m.Name:lower()
					local isSpec = low:find("awakened") or low:find("cursed") or (not NORMAL_SEA1_MOBS[m.Name])
					if isSpec then
						if not bdSpec or d < bdSpec then bestSpec, bdSpec = m, d end
					else
						if not bdAny or d < bdAny then bestAny, bdAny = m, d end
					end
				end
			end
		end
		return bestSpec, bestAny
	end

	-- Kiem tra su kien Boss Thuc Tinh DANG MO tren Sea 1.
	-- RF/RequestMomentEventStages tra ve { Islands = { ["Frozen Village"] = true }, Roots = { ["Frozen Village"] = <HumanoidRootPart cua Boss> } }
	-- Boss su kien mang TEN GIONG Boss thuong (vd "Yeti", "Chef") nen phai lay Boss tu Roots, khong loc theo ten.
	-- Tra ve: item (bi mat can lam), isLiveEvent, eventMob (Model Boss neu co)
	local activeEventCache = { at = 0 }
	local function findActiveMomentIsland()
		if os.clock() - activeEventCache.at < 3 then
			return activeEventCache.item, activeEventCache.live, activeEventCache.mob
		end
		local item, live, mob = nil, false, nil
		lastActiveIsland = nil
		local rf = NetFolder:FindFirstChild("RF/RequestMomentEventStages")
		if rf then
			local ok, res = pcall(function() return rf:InvokeServer() end)
			if ok and type(res) == "table" and type(res.Islands) == "table" then
				local roots = type(res.Roots) == "table" and res.Roots or {}
				for island, on in pairs(res.Islands) do
					if on then
						lastActiveIsland = island
						local bi = bossItemOn(island)
						if bi then
							item, live = bi, true
							local root = roots[island]
							if typeof(root) == "Instance" and root.Parent and root.Parent:IsA("Model") then
								mob = root.Parent
							end
							break
						end
					end
				end
			end
		end
		-- Quet them workspace.Enemies: quai su kien cua Bi mat giai do (vd Evil Slime o Magma Village)
		if not item then
			local now = os.clock()
			for _, m in ipairs(workspace.Enemies:GetChildren()) do
				local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health > 0 and (immuneMobs[m] or 0) <= now and not m:FindFirstChildOfClass("ForceField") then
					local low = m.Name:lower()
					if low:find("awakened") or low:find("cursed") or (not NORMAL_SEA1_MOBS[m.Name]) then
						-- Tim bi mat (khong phai Boss) chua xong o dao gan quai su kien nay nhat
						local bestItem, bestD
						for _, it in ipairs(ExtraFarm.secretState.todo) do
							if it.pos and not it.isBoss then
								local d = (r.Position - it.pos).Magnitude
								if d <= 1200 and (not bestD or d < bestD) then
									bestItem, bestD = it, d
								end
							end
						end
						if bestItem then item, live = bestItem, true break end
					end
				end
			end
		end
		activeEventCache = { at = os.clock(), item = item, live = live, mob = mob }
		return item, live, mob
	end

	-- ESP Bi Mat Sea 1 (Prompt / ClickDetector / Boss Thuc Tinh)
	local secEspFolder = Instance.new("Folder")
	secEspFolder.Name = "BanHubSecretESP"
	secEspFolder.Parent = gui
	local secEspMap = {}
	local function clearSecretESP()
		for inst, bb in pairs(secEspMap) do
			pcall(function() bb:Destroy() end)
			secEspMap[inst] = nil
		end
	end
	ExtraFarm._clearSecretESP = clearSecretESP

	task.spawn(function()
		while gui.Parent do
			if ExtraFarm.secretEsp and SEA == 1 then
				local hrp = getHRP()
				if hrp then
					local alive = {}
					local function mark(inst, adornee, txt, col)
						alive[inst] = true
						local bb = secEspMap[inst]
						if not bb or not bb.Parent then
							bb = Instance.new("BillboardGui")
							bb.Size = UDim2.fromOffset(200, 22)
							bb.StudsOffset = Vector3.new(0, 3, 0)
							bb.AlwaysOnTop = true
							bb.MaxDistance = 4000
							bb.Parent = secEspFolder
							local l = Instance.new("TextLabel")
							l.Name = "Lbl"
							l.Size = UDim2.fromScale(1, 1)
							l.BackgroundTransparency = 1
							l.TextStrokeTransparency = 0.2
							l.TextSize = 13
							setFont(l, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
							l.Parent = bb
							secEspMap[inst] = bb
						end
						bb.Adornee = adornee
						bb.Lbl.Text = txt
						bb.Lbl.TextColor3 = col
					end

					for _, d in ipairs(getInteractables()) do
						if isSecretInteractable(d) then
							local pos = getObjPos(d)
							local ad = d.Parent and (d.Parent:IsA("BasePart") and d.Parent or d.Parent:FindFirstChildWhichIsA("BasePart"))
							if pos and ad and (pos - hrp.Position).Magnitude <= 1800 then
								local dist = math.floor((pos - hrp.Position).Magnitude)
								local label = d:IsA("ProximityPrompt") and (d.ObjectText ~= "" and d.ObjectText or d.ActionText ~= "" and d.ActionText or d.Parent.Name) or d.Parent.Name
								mark(d, ad, ("[BI MAT] %s (%dm)"):format(label, dist), Color3.fromRGB(255, 225, 80))
							end
						end
					end
					for _, m in ipairs(workspace.Enemies:GetChildren()) do
						local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
						if h and r and h.Health > 0 and not NORMAL_SEA1_MOBS[m.Name] then
							local dist = math.floor((r.Position - hrp.Position).Magnitude)
							if dist <= 2500 then
								mark(m, r, ("[EVENT MOB] %s (%dm)"):format(m.Name, dist), Color3.fromRGB(255, 90, 90))
							end
						end
					end
					for inst, bb in pairs(secEspMap) do
						if not alive[inst] then
							pcall(function() bb:Destroy() end)
							secEspMap[inst] = nil
						end
					end
				end
			elseif next(secEspMap) then
				clearSecretESP()
			end
			task.wait(0.8)
		end
	end)

	-- ===== XU LY RIENG TUNG BI MAT (da kiem chung trong game) =====
	-- Moi Bi mat noi chuyen voi server qua Remotes.BonusMomentsRemoteEvent / BonusMomentsRemoteFunction (tham so dau = ten Bi mat).
	-- Server chi nap & mo Bi mat khi nguoi choi o trong khu vuc dao (su kien "Loaded" / "SetActive").
	local bmRemotes = RS:FindFirstChild("Remotes")
	local BMEvent = bmRemotes and bmRemotes:FindFirstChild("BonusMomentsRemoteEvent")
	local BMFunction = bmRemotes and bmRemotes:FindFirstChild("BonusMomentsRemoteFunction")
	local bmState = {} -- [ten Bi mat] = { active = bool?, setup = {...} }
	if BMEvent then
		table.insert(ExtraFarm._secretConns, BMEvent.OnClientEvent:Connect(function(name, ev, ...)
			if type(name) ~= "string" then return end
			local s = bmState[name]
			if not s then s = {} bmState[name] = s end
			if ev == "SetActive" then
				s.active = (...) == true
			elseif ev == "Setup" then
				s.setup = { ... }
			elseif ev == "State" then
				s.state = { ... }
				s.stateAt = os.clock()
			elseif ev == "MapDropped" then
				local _, landed = ...
				s.dropped = landed
			elseif ev == "Completed" then
				local _, cleanup = ...
				if cleanup then s.active = nil s.setup = nil end
			end
		end))
	end
	local function bmInvoke(name, ...)
		if not BMFunction then return nil end
		local args = { ... }
		local ok, r = pcall(function() return BMFunction:InvokeServer(name, table.unpack(args)) end)
		return ok and r or nil
	end
	local function bmFire(name, ...)
		if not BMEvent then return end
		local args = { ... }
		pcall(function() BMEvent:FireServer(name, table.unpack(args)) end)
	end
	-- Ban / click vao 1 diem 3D (an tam khung Hub de click khong trung nut)
	local function clickWorldPoint(worldPos)
		local cam = workspace.CurrentCamera
		if not cam then return false end
		local sp, onScreen = cam:WorldToViewportPoint(worldPos)
		if not onScreen then return false end
		local wasVisible = main.Visible
		main.Visible = false
		pcall(function()
			VIM:SendMouseMoveEvent(sp.X, sp.Y, game)
			task.wait(0.1)
			VIM:SendMouseButtonEvent(sp.X, sp.Y, 0, true, game, 0)
			task.wait(0.05)
			VIM:SendMouseButtonEvent(sp.X, sp.Y, 0, false, game, 0)
		end)
		task.wait(0.2)
		main.Visible = wasVisible
		return true
	end

	-- Kiem tra trang thai truc tiep tu BonusMomentsController (biet chinh xac Bi mat nao dang Active hay da Completed)
	local bmCtrl
	task.spawn(function()
		pcall(function()
			local c = RS:FindFirstChild("Controllers") and RS.Controllers:FindFirstChild("BonusMomentsController")
			if c then bmCtrl = require(c) end
		end)
	end)
	local function getLoadedMoment(key)
		if not bmCtrl or type(bmCtrl.GetLoadedMoments) ~= "function" then return nil end
		local okM, map = pcall(function() return bmCtrl:GetLoadedMoments() end)
		return (okM and type(map) == "table") and map[key] or nil
	end

	-- Bay muot tren cung 1 dao (khong leo len Y=250 roi lao xuong vong vong)
	local function secretMoveTo(pos)
		local hrp = getHRP()
		if not hrp then return false end
		local dist = (pos - hrp.Position).Magnitude
		if dist <= 12 then return true end
		if dist < 950 then
			return moveStraight(CFrame.new(pos))
		end
		return moveTo(CFrame.new(pos))
	end

	-- Helper danh vat the M1HitRegistry bang RegAttack + RegHit (khong can xoay cam hay click tay)
	local function hitM1Part(part, weaponType, strikes)
		if not part or not part.Parent or not part:IsA("BasePart") then return false end
		local hrp = getHRP()
		if not hrp then return false end
		if (part.Position - hrp.Position).Magnitude > 14 then
			if not secretMoveTo(part.Position + Vector3.new(0, 4, 4)) then return false end
			hrp = getHRP()
			if not hrp then return false end
		end
		equip(weaponType or "Melee")
		for _ = 1, (strikes or 3) do
			if not part.Parent or not (ExtraFarm.secret or ExtraFarm.kaitun) then break end
			local p2 = Vector3.new(part.Position.X, hrp.Position.Y, part.Position.Z)
			if (p2 - hrp.Position).Magnitude > 0.5 then
				hrp.CFrame = CFrame.lookAt(hrp.Position, p2)
			end
			pcall(function() RegAttack:FireServer(0.4) end)
			pcall(function() RegHit:FireServer(part) end)
			ExtraFarm.fireTouch(part)
			task.wait(0.32)
		end
		return true
	end

	-- Fishman Karate (Underwater City): cau do tia sang chay hoan toan tren client.
	-- Dung tai cho cau do -> Initialize (server tra true khi o gan) -> Complete.
	SECRET_HANDLERS["Fishman Karate"] = function(_, hrp)
		local pos = Vector3.new(61730, 75, 897)
		for _, v in ipairs(CollectionService:GetTagged("FishmanKarateMoment")) do
			if v:IsDescendantOf(workspace) then
				local bp = v:FindFirstChildWhichIsA("BasePart", true)
				if bp then pos = bp.Position + Vector3.new(0, 4, 0) end
				break
			end
		end
		if (pos - hrp.Position).Magnitude > 25 then
			setStatus("Bi mat [Fishman Karate]: bay toi cau do tia sang sau cung dien...")
			moveTo(CFrame.new(pos))
			return "busy"
		end
		setStatus("Bi mat [Fishman Karate]: giai cau do tia sang...")
		if bmInvoke("Fishman Karate", "Initialize") == true then
			task.wait(1.5)
			bmInvoke("Fishman Karate", "Complete")
		end
		task.wait(2)
		refreshSecretProgress()
		return "try"
	end

	-- Zipline Repair (Jungle, chi khi dang mo): nhat Grappling Hook -> dung o SourcePosition -> nem vao TargetPosition.
	SECRET_HANDLERS["Zipline Repair"] = function(_, hrp)
		local st = bmState["Zipline Repair"]
		if st and st.active == false then
			return "skip" -- chua toi luot mo, de lan sau
		end
		local tool = player.Backpack:FindFirstChild("Grappling Hook") or (player.Character and player.Character:FindFirstChild("Grappling Hook"))
		if not tool then
			if not (st and st.setup and typeof(st.setup[1]) == "CFrame") then
				bmFire("Zipline Repair", "Initialize")
				task.wait(1.2)
				st = bmState["Zipline Repair"]
				if not (st and st.setup and typeof(st.setup[1]) == "CFrame") then
					setStatus("Bi mat [Zipline Repair]: cho server gui vi tri dung cu...")
					return "try"
				end
			end
			local pick = st.setup[1].Position + Vector3.new(0, 3, 0)
			if (pick - hrp.Position).Magnitude > 15 then
				setStatus("Bi mat [Zipline Repair]: bay toi lay Grappling Hook...")
				moveTo(CFrame.new(pick))
				return "busy"
			end
			bmFire("Zipline Repair", "PickupTool")
			task.wait(1.2)
			return "busy"
		end
		local src, tgt = tool:GetAttribute("SourcePosition"), tool:GetAttribute("TargetPosition")
		if typeof(src) ~= "Vector3" or typeof(tgt) ~= "Vector3" then return "try" end
		local stand = src + Vector3.new(0, 4, 0)
		if (stand - hrp.Position).Magnitude > 60 then
			setStatus("Bi mat [Zipline Repair]: bay toi cho nem day...")
			moveTo(CFrame.new(stand))
			return "busy"
		end
		setStatus("Bi mat [Zipline Repair]: nem Grappling Hook sang dau day ben kia...")
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:EquipTool(tool) end
		task.wait(0.4)
		local cam = workspace.CurrentCamera
		local t0 = os.clock()
		while os.clock() - t0 < 0.6 do
			hrp.CFrame = CFrame.lookAt(stand, Vector3.new(tgt.X, stand.Y, tgt.Z))
			hrp.AssemblyLinearVelocity = Vector3.zero
			cam.CFrame = CFrame.lookAt(stand + Vector3.new(0, 3, 0) - (tgt - stand).Unit * 10, tgt)
			task.wait()
		end
		clickWorldPoint(tgt)
		task.wait(3)
		refreshSecretProgress()
		return "try"
	end

	-- X Marks The Spot (Middle Town): Tree -> Pickup -> Map (7 manh) -> Dig -> Chest -> Enemies.
	-- Vat co tag M1HitRegistry: game gui RE/RegisterHit:FireServer(part) (1 tham so). Dao dau X phai danh M1 that.
	local xmStage, xmStageSince = nil, 0
	local function moveNear(pos, range)
		local hrp = getHRP()
		if not hrp then return false end
		if (hrp.Position - pos).Magnitude <= (range or 6) then return true end
		moveTo(CFrame.new(pos + Vector3.new(0, 3, 0)))
		return false
	end
	SECRET_HANDLERS["X Marks The Spot"] = function(_, hrp)
		local name = "X Marks The Spot"
		local st = bmState[name]
		if not (st and st.state) then
			bmFire(name, "Initialize")
			task.wait(1.2)
			st = bmState[name]
			if not (st and st.state) then return "try" end
		end
		local stage = st.state[1]
		if stage ~= xmStage then xmStage, xmStageSince = stage, os.clock() end
		if os.clock() - xmStageSince > 150 then
			xmStageSince = os.clock()
			return "try" -- ket o 1 buoc qua lau
		end
		setStatus(("Bi mat [X Marks The Spot]: buoc %s (manh %s/7)"):format(tostring(stage), tostring(st.state[4] or 0)))
		if stage == "Tree" then
			local treePart
			local town = workspace.Map:FindFirstChild("Town")
			local tree = town and town:FindFirstChild("Tree")
			if tree then
				for _, d in ipairs(tree:GetDescendants()) do
					if d:IsA("BasePart") and CollectionService:HasTag(d, "M1HitRegistry") then treePart = d break end
				end
			end
			if not treePart then return "try" end
			if not moveNear(treePart.Position + Vector3.new(8, 0, 0), 10) then return "busy" end
			equip("Melee")
			for _ = 1, 4 do
				hrp.CFrame = CFrame.lookAt(hrp.Position, treePart.Position)
				pcall(function() RegAttack:FireServer(0.4) end)
				pcall(function() RegHit:FireServer(treePart) end)
				task.wait(0.6)
			end
			return "busy"
		elseif stage == "Pickup" then
			local cf = (st.setup and typeof(st.setup[1]) == "CFrame" and st.setup[1]) or (typeof(st.dropped) == "CFrame" and st.dropped)
			if not cf then return "try" end
			if not moveNear(cf.Position, 6) then return "busy" end
			bmFire(name, "PickupMap")
			task.wait(1)
			return "busy"
		elseif stage == "Map" then
			local piece = st.state[5]
			if typeof(piece) ~= "CFrame" then task.wait(1) return "busy" end
			if not moveNear(piece.Position, 6) then return "busy" end
			bmFire(name, "CollectCheckpoint")
			task.wait(1)
			return "busy"
		elseif stage == "Dig" then
			local xpart
			local pp = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PersistentParts")
			if pp then
				for _, d in ipairs(pp:GetChildren()) do
					if d.Name == "X Marks The Spot" and tostring(d:GetAttribute("XMarksTheSpotOwner")) == tostring(player.UserId) then xpart = d break end
				end
			end
			if not xpart then return "try" end
			equip("Melee")
			for _ = 1, 4 do
				local from = xpart.Position + Vector3.new(2.5, 3, 0)
				hrp.CFrame = CFrame.lookAt(from, Vector3.new(xpart.Position.X, from.Y, xpart.Position.Z))
				hrp.AssemblyLinearVelocity = Vector3.zero
				workspace.CurrentCamera.CFrame = CFrame.lookAt(from + Vector3.new(6, 6, 0), xpart.Position)
				clickWorldPoint(xpart.Position)
				task.wait(0.35)
			end
			return "busy"
		elseif stage == "Chest" then
			local pp = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PersistentParts")
			local chest = pp and pp:FindFirstChild("Buried Treasure")
			local prompt = chest and chest:FindFirstChild("OpenPrompt", true)
			if not prompt then return "try" end
			local pos = getObjPos(prompt) or chest:GetPivot().Position
			if not moveNear(pos, 6) then return "busy" end
			if type(fireproximityprompt) == "function" then pcall(fireproximityprompt, prompt) end
			task.wait(1.5)
			return "busy"
		elseif stage == "Enemies" then
			local best, bd
			for _, m in ipairs(workspace.Enemies:GetChildren()) do
				local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health > 0 and m.Name:find("Skeleton") then
					local d = (r.Position - hrp.Position).Magnitude
					if d < 400 and (not bd or d < bd) then best, bd = m, d end
				end
			end
			if best then
				fightMobEx(best, function() return "Bi mat [X Marks The Spot]: danh " .. best.Name end, nil, {
					noBring = true,
					stopCheck = function() return not (ExtraFarm.secret or ExtraFarm.kaitun) end,
				})
			else
				task.wait(1)
			end
			return "busy"
		end
		task.wait(1.5)
		refreshSecretProgress()
		return "try"
	end

	-- === 10 HANDLER BO SUNG (DA XAC MINH LIVE TREN SEA 1) ===
	;(function()
		local function firstM1In(container)
			if not container then return nil end
			if container:IsA("BasePart") and CollectionService:HasTag(container, "M1HitRegistry") then return container end
			for _, d in ipairs(container:GetDescendants()) do
				if d:IsA("BasePart") and CollectionService:HasTag(d, "M1HitRegistry") then return d end
			end
			return container:FindFirstChildWhichIsA("BasePart", true)
		end

		-- 1. Legendary Creator Statues (Colosseum): danh 4 Podium bang dung loai vu khi (Melee / Sword / Gun / Blox Fruit)
		SECRET_HANDLERS["Legendary Creator Statues"] = function(_, hrp)
			local pods = CollectionService:GetTagged("Podium")
			if #pods == 0 then
				local col = workspace.Map:FindFirstChild("Colosseum")
				local pm = col and col:FindFirstChild("PodiumModels")
				if pm then pods = pm:GetChildren() end
			end
			if #pods == 0 then return "try" end
			local weaponMap = { Melee = "Melee", Sword = "Sword", Gun = "Gun", Fruit = "Blox Fruit" }
			local did = false
			for _, pod in ipairs(pods) do
				if not (ExtraFarm.secret or ExtraFarm.kaitun) then return "busy" end
				local wType = weaponMap[pod.Name] or "Melee"
				local part = pod:FindFirstChild("PodiumTouchBox") or firstM1In(pod)
				if part then
					setStatus(("Bi mat [Creator Statues]: danh buc %s bang %s..."):format(pod.Name, wType))
					hitM1Part(part, wType, 4)
					if wType == "Gun" then
						local r = part.Position
						local cam = workspace.CurrentCamera
						if cam then cam.CFrame = CFrame.lookAt(r + Vector3.new(0, 4, 10), r) end
						clickWorldPoint(r)
					end
					did = true
					task.wait(0.35)
				end
			end
			refreshSecretProgress()
			return did and "try" or "skip"
		end

		-- 2. Prickly Harvest (Desert): danh xuong rong bang KIEM (Sword), moi cay chi 1 lan (khong lap 24 manh)
		SECRET_HANDLERS["Prickly Harvest"] = function(_, hrp)
			local seenCactus = {}
			local hitAny = false
			for _, part in ipairs(CollectionService:GetTagged("M1HitRegistry")) do
				if not (ExtraFarm.secret or ExtraFarm.kaitun) then return "busy" end
				if part:IsA("BasePart") and part.Parent and part.Parent.Parent and part.Parent.Parent.Name == "PricklyHarvestCacti" then
					local cactus = part.Parent
					if not seenCactus[cactus] and part.Transparency < 0.95 then
						seenCactus[cactus] = true
						setStatus("Bi mat [Prickly Harvest]: chat xuong rong bang Kiem...")
						hitM1Part(part, "Sword", 2)
						hitAny = true
					end
				end
			end
			for _, d in ipairs(getInteractables()) do
				if d:IsA("ProximityPrompt") and d.Enabled then
					local p = getObjPos(d)
					if p and (p - SEA1_ISLAND_POS["Desert"]).Magnitude < 800 then
						if secretMoveTo(p + Vector3.new(0, 3, 0)) then
							ExtraFarm.firePrompt(d)
							task.wait(0.4)
							hitAny = true
						end
					end
				end
			end
			refreshSecretProgress()
			return hitAny and "try" or "skip"
		end

		-- 3. Archaeologist's Tablet (Desert): danh lop cat SandLayer1..3 tren Pillars/Pillar1..8
		SECRET_HANDLERS["Archaeologist's Tablet"] = function()
			local hitAny = false
			for _, part in ipairs(CollectionService:GetTagged("M1HitRegistry")) do
				if not (ExtraFarm.secret or ExtraFarm.kaitun) then return "busy" end
				if part:IsA("BasePart") and part.Name:find("SandLayer") and part.Transparency < 0.95 then
					setStatus("Bi mat [Archaeologist's Tablet]: pha " .. part.Name .. "...")
					hitM1Part(part, "Melee", 3)
					hitAny = true
				end
			end
			refreshSecretProgress()
			return hitAny and "try" or "skip"
		end

		-- 4. Breaking the Ice (Frozen Village): pha IceRock / Iceberg
		SECRET_HANDLERS["Breaking the Ice"] = function()
			local hitAny = false
			for _, part in ipairs(CollectionService:GetTagged("M1HitRegistry")) do
				if not (ExtraFarm.secret or ExtraFarm.kaitun) then return "busy" end
				if part:IsA("BasePart") and part.Name:lower():find("icerock") and part.Transparency < 0.95 then
					setStatus("Bi mat [Breaking the Ice]: pha " .. part.Name .. "...")
					hitM1Part(part, "Melee", 3)
					hitAny = true
				end
			end
			refreshSecretProgress()
			return hitAny and "try" or "skip"
		end

		-- 5. Early Access (Middle Town): doc Note + mo cac cua EarlyAccess / DeveloperDoor
		SECRET_HANDLERS["Early Access"] = function()
			local order = {
				"EarlyAccessTesterSignPrompt",
				"EarlyAccessTesterDoorPrompt",
				"EarlyAccessDeveloperDoorPrompt",
				"EarlyAccessMansionDoorPrompt",
			}
			local did = false
			local town = workspace.Map:FindFirstChild("Town")
			if town then
				for _, pName in ipairs(order) do
					local pr = town:FindFirstChild(pName, true)
					if pr and pr:IsA("ProximityPrompt") and pr.Enabled then
						local pos = getObjPos(pr)
						if pos then
							setStatus("Bi mat [Early Access]: tuong tac " .. pName .. "...")
							if secretMoveTo(pos + Vector3.new(0, 3, 0)) then
								task.wait(0.25)
								ExtraFarm.firePrompt(pr)
								task.wait(0.6)
								did = true
							end
						end
					end
				end
			end
			refreshSecretProgress()
			return did and "try" or "skip"
		end

		-- 6. The Thieving Monkey (Jungle): CHI danh dung 1 cay MonkeyThiefTree -> ha Monkey Thief -> tra Adventurer
		SECRET_HANDLERS["The Thieving Monkey"] = function(_, hrp)
			local lm = getLoadedMoment("The Thieving Monkey")
			local st = lm and lm.MiscData and lm.MiscData._thievingMonkeyState
			-- 1) Neu da co mu/kinh -> bay thang ve NPC Adventurer tra
			if st and st.ownsHat == true then
				local adv = findNPC("Adventurer")
				if adv then
					setStatus("Bi mat [The Thieving Monkey]: tra mu cho Adventurer...")
					if secretMoveTo(adv.Position + Vector3.new(0, 3, 3)) then
						local bmg = NetFolder:FindFirstChild("RF/BonusMomentsGuide")
						if bmg then pcall(function() bmg:InvokeServer("InteractQuestGiver", "Adventurer") end) end
						bmFire("The Thieving Monkey", "ReturnHat")
						task.wait(1)
					end
					refreshSecretProgress()
					return "busy"
				end
			end
			-- 2) Neu Monkey Thief dang xuat hien -> danh ha no ngay
			for _, m in ipairs(workspace.Enemies:GetChildren()) do
				local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health > 0 and m.Name:lower():find("thief") then
					fightMobEx(m, function() return "Bi mat [The Thieving Monkey]: danh " .. m.Name end, nil, {
						noDamageTimeout = 8,
						stopCheck = function() return not (ExtraFarm.secret or ExtraFarm.kaitun) end,
					})
					return "busy"
				end
			end
			-- 3) Chi rung DUNG 1 cay co tag MonkeyThiefTree (KHONG bay qua 9 cay khac gay vong vong!)
			local trees = CollectionService:GetTagged("MonkeyThiefTree")
			if #trees == 0 then return "skip" end
			local tr = trees[1]
			local trunk = tr:FindFirstChild("Part") or firstM1In(tr)
			if not trunk then return "skip" end
			setStatus("Bi mat [The Thieving Monkey]: rung cay khi an trom (M1)...")
			hitM1Part(trunk, "Melee", 4)
			task.wait(0.8)
			for _, m in ipairs(workspace.Enemies:GetChildren()) do
				local h = m:FindFirstChildOfClass("Humanoid")
				if h and h.Health > 0 and m.Name:lower():find("thief") then
					return "busy"
				end
			end
			refreshSecretProgress()
			return "try"
		end

		-- 7. Banana Tree (Jungle): khi Active -> danh cay chuoi IsBananaTree + nhat chuoi
		SECRET_HANDLERS["Banana Tree"] = function()
			local lm = getLoadedMoment("Banana Tree")
			if lm and lm.Active == false then return "skip" end
			local trees = CollectionService:GetTagged("IsBananaTree")
			if #trees == 0 then return "skip" end
			for _, tr in ipairs(trees) do
				local part = firstM1In(tr)
				if part then
					setStatus("Bi mat [Banana Tree]: danh cay chuoi...")
					hitM1Part(part, "Melee", 4)
				end
			end
			refreshSecretProgress()
			return "try"
		end

		-- 8. Windmill Maintenance (Pirate Village): CHI kiem tra coi xay gio gan Pirate Village (khong bay ve Starter Island!)
		SECRET_HANDLERS["Windmill Maintenance"] = function()
			local pvPos = SEA1_ISLAND_POS["Pirate Village"]
			local mills = CollectionService:GetTagged("Windmill")
			local did = false
			for i, wm in ipairs(mills) do
				if not (ExtraFarm.secret or ExtraFarm.kaitun) then return "busy" end
				local okP, pos = pcall(function() return wm:IsA("BasePart") and wm.Position or wm:GetPivot().Position end)
				if okP and pos and (pos - pvPos).Magnitude < 1200 then
					setStatus(("Bi mat [Windmill Maintenance]: coi xay gio %d..."):format(i))
					if secretMoveTo(pos + Vector3.new(0, 4, 4)) then
						task.wait(0.25)
						for _, d in ipairs(wm:GetDescendants()) do
							if d:IsA("ProximityPrompt") and d.Enabled then ExtraFarm.firePrompt(d) did = true
							elseif d:IsA("ClickDetector") then ExtraFarm.fireClick(d) did = true
							elseif d:IsA("BasePart") and CollectionService:HasTag(d, "M1HitRegistry") then hitM1Part(d, "Melee", 2) did = true end
						end
					end
				end
			end
			refreshSecretProgress()
			return did and "try" or "skip"
		end

		-- 9. Pearl of the Deep (Underwater City): mo cac vo so PearlClam
		SECRET_HANDLERS["Pearl of the Deep"] = function()
			local lm = getLoadedMoment("Pearl of the Deep")
			if lm and lm.Active == false then return "skip" end
			local clams = CollectionService:GetTagged("PearlClam")
			if #clams == 0 then return "try" end
			local did = false
			for _, cl in ipairs(clams) do
				if not (ExtraFarm.secret or ExtraFarm.kaitun) then return "busy" end
				local pr = cl:FindFirstChildWhichIsA("ProximityPrompt", true)
				local cd = cl:FindFirstChildWhichIsA("ClickDetector", true)
				if (pr and pr.Enabled) or cd then
					local okP, pos = pcall(function() return cl:GetPivot().Position end)
					if okP and pos and moveTo(CFrame.new(pos + Vector3.new(0, 3, 0))) then
						setStatus("Bi mat [Pearl of the Deep]: mo vo so " .. cl.Name .. "...")
						if pr then ExtraFarm.firePrompt(pr) end
						if cd then ExtraFarm.fireClick(cd) end
						did = true
						task.wait(0.35)
					end
				end
			end
			refreshSecretProgress()
			return did and "try" or "skip"
		end

		-- 10. Echoes Through the Clouds (SkyArea2): danh chuong vang Golden Bell
		SECRET_HANDLERS["Echoes Through the Clouds"] = function()
			local lm = getLoadedMoment("Echoes Through the Clouds")
			if lm and lm.Active == false then return "skip" end
			local sky2 = workspace.Map:FindFirstChild("SkyArea2")
			local gb = sky2 and sky2:FindFirstChild("Golden Bell")
			local bell = gb and (gb:FindFirstChild("Bell") or firstM1In(gb))
			if not bell then return "try" end
			setStatus("Bi mat [Echoes Through the Clouds]: danh Chuong Vang...")
			hitM1Part(bell, "Melee", 5)
			refreshSecretProgress()
			return "try"
		end

		-- 11. Sewer Gangs (Fountain): vao cong ngam SewerSystem danh bang dang
		SECRET_HANDLERS["Sewer Gangs"] = function(_, hrp)
			local sew = workspace.Map:FindFirstChild("SewerSystem")
			if not sew then return "try" end
			local okP, pos = pcall(function() return sew:GetPivot().Position end)
			if okP and pos and (pos - hrp.Position).Magnitude > 180 then
				setStatus("Bi mat [Sewer Gangs]: bay xuong cong ngam Fountain City...")
				moveTo(CFrame.new(pos + Vector3.new(0, 4, 0)))
				return "busy"
			end
			local mob = findSecretMobNear(pos or hrp.Position, 350)
			if mob then
				fightMobEx(mob, function() return "Bi mat [Sewer Gangs]: danh " .. mob.Name end, nil, {
					noDamageTimeout = 8,
					stopCheck = function() return not (ExtraFarm.secret or ExtraFarm.kaitun) end,
				})
				return "busy"
			end
			refreshSecretProgress()
			return "try"
		end
	end)()

	-- Buoc xu ly Auto Farm Nhiem Vu An (goi tu extraFarmStep)
	local lastProgressSync = 0
	local secretJoinClock = os.clock()
	local handlerTries = {} -- [addr] = so lan thu handler rieng
	local arrivedFocusAddr = nil -- danh dau da bay toi dao cua bi mat hien tai -> KHONG keo nguoc ve tam dao!
	local SecretCfg = {
		focusTimeout = 30, -- giay o 1 bi mat khong co su kien/quai -> tu chuyen bi mat khac, khong dung mai
		skipTime = 600, -- tam bo qua bi mat do trong 10 phut
		bossLead = 90, -- bay toi dao Boss truoc khi Boss ra (giay)
		hopIfWait = 300, -- chi con Bi mat Boss ma Boss can con > 5 phut -> Hop server (neu bat Hop)
	}
	ExtraFarm._secretStep = function(hrp, hum)
		if SEA ~= 1 then
			if ExtraFarm.secretAutoSea1 then
				setStatus("Nhiem vu an Lv 2800->3000 o Sea 1 -> Dang tu ve Sea 1...")
				travelSea(1)
				task.wait(4)
			else
				setStatus("Nhiem vu an (Lv 2800->3000) o Sea 1! Hay ve Sea 1 (hoac bat Tu ve Sea 1)")
				task.wait(2)
			end
			return
		end

		if os.clock() - lastProgressSync > 8 then
			lastProgressSync = os.clock()
			refreshSecretProgress()
		end

		local st = ExtraFarm.secretState
		if #st.todo == 0 or (player:GetAttribute("LevelCap") or 2800) >= 3000 then
			setStatus("Da dat toi da Nhiem Vu An Sea 1 (LevelCap 3000)!")
			task.wait(2)
			return
		end

		local autoMode = ExtraFarm.secretTarget == "Tu dong (chua xong)"
		local target, isLiveEvent, eventMob = nil, false, nil

		-- Uu tien 1: Su kien Boss Thuc Tinh DANG MO tren server (chi khi dao do con Bi mat Boss chua xong)
		local evItem, evLive, evMob = findActiveMomentIsland()
		if evItem and (autoMode or evItem == getSelectedSecret()) then
			target, isLiveEvent = evItem, evLive
			eventMob = evItem.isBoss and evMob or nil
		end

		-- Uu tien 2: Boss sap ra (Secrets Master) tren dao con Bi mat Boss chua xong -> bay toi doi truoc
		local hint = getNextRaidHint(false)
		local hintItem = hint and bossItemOn(hint.island) or nil
		local hintLeft = hintSecondsLeft(hint)
		if not target and autoMode and hintItem and hintLeft <= SecretCfg.bossLead then
			target, isLiveEvent = hintItem, true
		end

		-- Uu tien 3: Bi mat giai do / kham pha (khong phu thuoc server) hoac bi mat da chon tay
		if not target then
			target = getSelectedSecret()
		end

		-- Chi con Bi mat Boss Thuc Tinh: doi Boss tren server nay, hoac Hop server neu Boss tiep theo khong can / con qua lau
		if not target then
			if hintItem and not (ExtraFarm.secretHop and hintLeft > SecretCfg.hopIfWait) then
				target, isLiveEvent = hintItem, true
			elseif ExtraFarm.secretHop then
				local waited = math.floor(os.clock() - secretJoinClock)
				if waited >= 5 then
					hopOlderBossServer()
					task.wait(2)
				else
					setStatus(("Server nay chua co Boss Thuc Tinh can lam -> Hop server sau %ds..."):format(5 - waited))
					task.wait(1)
				end
				return
			else
				setStatus(hint
					and ("Chi con Bi mat Boss. Boss tiep: %s @ %s (con %ds) - dao nay da xong. Bat 'Hop Server' de tim Boss khac"):format(hint.boss, hint.island, math.floor(hintLeft))
					or "Chi con Bi mat Boss Thuc Tinh - dang cho Boss tiep theo...")
				task.wait(3)
				return
			end
		end
		if not target.pos then
			setStatus("Khong tim thay toa do dao Bi mat!")
			task.wait(2)
			return
		end

		if currentFocusAddr ~= target.addr then
			currentFocusAddr = target.addr
			arrivedFocusAddr = nil
			focusStartClock = 0 -- Chi bat dau tinh gio SAU khi da bay toi noi!
			updateSecretCard()
		end

		if lowHp(hum) then retreatAndHeal(nil) return end

		-- 1. Bay toi dao cua Bi mat (CHI bay 1 lan khi doi bi mat hoac o dao khac > 1600 stud -> KHONG ping-pong vong vong!)
		local distIsl = (target.pos - hrp.Position).Magnitude
		if ((arrivedFocusAddr ~= target.addr and distIsl > 700) or distIsl > 1600) and not (eventMob and eventMob.Parent) then
			setStatus(("Bi mat [%s]: dang bay toi %s..."):format(target.key, target.island))
			moveTo(CFrame.new(target.pos + Vector3.new(0, 12, 0)))
			return
		end
		arrivedFocusAddr = target.addr
		if focusStartClock == 0 then focusStartClock = os.clock() end

		-- 1a. Kiem tra truc tiep BonusMomentsController: xong thi cap nhat ngay, chua Active (cooldown/chua toi gio) thi chuyen sang bi mat khac ngay!
		local lm = getLoadedMoment(target.key)
		if lm then
			if lm.Completed == true then
				refreshSecretProgress()
				currentFocusAddr = nil
				task.wait(0.3)
				return
			elseif lm.Active == false and autoMode and not isLiveEvent then
				skipSet[target.addr] = os.clock() + 300
				currentFocusAddr = nil
				setStatus(("Bi mat [%s] dang tat/cooldown tren SV nay -> chuyen bi mat khac ngay"):format(target.key))
				updateSecretCard()
				task.wait(0.3)
				return
			end
		end

		-- 1b. Bi mat giai do qua lau chua xong -> tam bo qua, tu chuyen sang bi mat khac (truoc day dung yen mai mot cho)
		if autoMode and not isLiveEvent and not target.isBoss and (os.clock() - focusStartClock) > SecretCfg.focusTimeout then
			skipSet[target.addr] = os.clock() + SecretCfg.skipTime
			currentFocusAddr = nil
			setStatus(("Bi mat [%s] chua giai duoc sau %ds -> tam bo qua, chuyen bi mat khac"):format(target.key, SecretCfg.focusTimeout))
			updateSecretCard()
			task.wait(0.5)
			return
		end

		-- 1c. Bi mat co cach lam rieng (da kiem chung): chay handler, toi da 4 lan thu roi tam bo qua 10 phut
		local handler = not isLiveEvent and SECRET_HANDLERS[target.key]
		if handler then
			handlerTries[target.addr] = handlerTries[target.addr] or 0
			local okH, res = pcall(handler, target, hrp)
			if not okH then
				warn("[B.an hub] secret handler " .. target.key .. ": " .. tostring(res))
				res = "try"
			end
			if res == "busy" then
				focusStartClock = os.clock()
				return
			elseif res == "skip" or (res == "try" and handlerTries[target.addr] >= 1) then
				handlerTries[target.addr] = 0
				skipSet[target.addr] = os.clock() + SecretCfg.skipTime
				currentFocusAddr = nil
				arrivedFocusAddr = nil
				setStatus(("Bi mat [%s]: chua giai duoc luc nay -> bo qua, chuyen bi mat khac"):format(target.key))
				updateSecretCard()
				return
			elseif res == "try" then
				handlerTries[target.addr] += 1
				focusStartClock = os.clock()
				return
			end
		end

		-- 2. Thu noi chuyen / nhan thuong voi Quest Giver cua dao qua BonusMomentsGuide
		local giver = SEA1_ISLAND_GIVER[target.island]
		if giver and (os.clock() - (promptCooldown[giver] or 0) > 25) then
			promptCooldown[giver] = os.clock()
			local bmg = NetFolder:FindFirstChild("RF/BonusMomentsGuide")
			if bmg then
				pcall(function() bmg:InvokeServer("InteractQuestGiver", giver) end)
			end
		end

		-- 3a. Boss Thuc Tinh DANG MO: danh thang Boss lay tu Roots cua su kien
		-- (Boss su kien trung ten Boss thuong nhu "Yeti" nen findSecretMobNear se bo qua no)
		if eventMob and eventMob.Parent then
			local eh = eventMob:FindFirstChildOfClass("Humanoid")
			if eh and eh.Health > 0 and (immuneMobs[eventMob] or 0) <= os.clock() then
				focusStartClock = os.clock()
				local _, reason = fightMobEx(eventMob, function()
					return ("Bi mat [%s]: danh Boss Thuc Tinh %s (%d%%)"):format(target.key, eventMob.Name, math.floor(eh.Health / math.max(1, eh.MaxHealth) * 100))
				end, nil, {
					noBring = true,
					noDamageTimeout = 25,
					stopCheck = function() return not (ExtraFarm.secret or ExtraFarm.kaitun) end,
				})
				if reason == "immune" then
					immuneMobs[eventMob] = os.clock() + 20
					setStatus("Boss " .. eventMob.Name .. " chua nhan sat thuong -> thu tuong tac / cho 20s")
				end
				activeEventCache.at = 0
				return
			end
		end

		-- 3b. Quai su kien cua Bi mat tren dao (ten khong nam trong danh sach quai thuong Sea 1)
		local specMob = findSecretMobNear(target.pos, 950)
		if specMob then
			focusStartClock = os.clock()
			local _, reason = fightMobEx(specMob, function()
				return ("Bi mat [%s]: danh %s"):format(target.key, specMob.Name)
			end, specMob.Name, {
				noDamageTimeout = 8,
				stopCheck = function() return not (ExtraFarm.secret or ExtraFarm.kaitun) end,
			})
			if reason == "immune" then
				immuneMobs[specMob] = os.clock() + 180
				setStatus("Bo qua " .. specMob.Name .. " (khong gay sat thuong / khoa quest)")
			end
			return
		end

		-- 4. Quet & tuong tac voi ProximityPrompt / ClickDetector Bi mat gan dao
		local now = os.clock()
		local bestObj, bestObjPos, bestD
		for _, d in ipairs(getInteractables()) do
			if isSecretInteractable(d) then
				if (now - (promptCooldown[d] or 0)) > 15 then
					local p = getObjPos(d)
					if p and (p - target.pos).Magnitude <= 650 then
						local dist = (p - hrp.Position).Magnitude
						if not bestD or dist < bestD then
							bestObj, bestObjPos, bestD = d, p, dist
						end
					end
				end
			end
		end

		if bestObj and bestObjPos then
			setStatus(("Bi mat [%s]: tuong tac %s"):format(target.key, bestObj.Parent and bestObj.Parent.Name or "vat pham"))
			if secretMoveTo(bestObjPos + Vector3.new(0, 3, 0)) then
				task.wait(0.25)
				promptCooldown[bestObj] = os.clock()
				triggerInteractable(bestObj)
				task.wait(0.4)
			end
			return
		end

		-- 5. Dung yen tai dao (khong tu bay lung tung!), cho su kien Boss Thuc Tinh hoac ban giai do / bam 'Bo qua'
		local waitTxt
		if target.isBoss and hint and hint.island == target.island and not lastActiveIsland then
			waitTxt = ("Cho Boss %s ra sau %ds"):format(hint.boss, math.floor(hintLeft))
		elseif isLiveEvent then
			waitTxt = "Su kien dang mo - cho Boss / quai spawn"
		elseif target.isBoss then
			waitTxt = "Cho su kien Boss theo gio (hoac bat Hop Server san Boss)"
		else
			waitTxt = ("Da toi dao - dang do diem bi mat (%ds/%ds), bat ESP de xem"):format(
				math.floor(os.clock() - focusStartClock), SecretCfg.focusTimeout)
		end
		setStatus(("[%s - %s] %s"):format(target.island, target.key, waitTxt))
		task.wait(1.8)
	end

	-- ---- UI NHIEM VU AN SEA 1 (DAT TREN CUNG TAB BOSS / EVENT, ORDER 1..9) ----
	makeSection("Nhiem Vu An Sea 1 (Lv 2800 -> 3000)", bossPage, 1)

	secretInfoLbl = Instance.new("TextLabel")
	secretInfoLbl.Size = UDim2.new(1, 0, 0, 74)
	secretInfoLbl.BackgroundColor3 = C.card
	secretInfoLbl.BorderSizePixel = 0
	secretInfoLbl.LayoutOrder = 2
	setFont(secretInfoLbl, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
	secretInfoLbl.TextSize = 13
	secretInfoLbl.TextWrapped = true
	secretInfoLbl.TextXAlignment = Enum.TextXAlignment.Left
	secretInfoLbl.TextYAlignment = Enum.TextYAlignment.Top
	secretInfoLbl.TextColor3 = C.text
	secretInfoLbl.Text = "Dang tai tien do Bi Mat Sea 1 (Lv 2800 -> 3000)..."
	secretInfoLbl.Parent = bossPage
	corner(secretInfoLbl, 7)
	addStroke(secretInfoLbl, C.border, 1, 0.3)
	local sPad = Instance.new("UIPadding")
	sPad.PaddingLeft = UDim.new(0, 10)
	sPad.PaddingRight = UDim.new(0, 10)
	sPad.PaddingTop = UDim.new(0, 6)
	sPad.Parent = secretInfoLbl

	ExtraFarm._toggles.secret = makeToggle(bossPage, "Auto Farm Nhiem Vu An (Sea 1 -> Lv 3000)", false, function(on)
		if on then stopOtherFarms("secret") end
		ExtraFarm.secret = on
		secretJoinClock = os.clock()
		saveSettings()
		if on then task.spawn(refreshSecretProgress) end
		if not on and not isBusy() then setFloat(false) setStatus("Tat Farm Nhiem Vu An") end
	end, 3)

	makeToggle(bossPage, "Tu dong ve Sea 1 khi bat Farm Nhiem Vu An", false, function(on)
		ExtraFarm.secretAutoSea1 = on
	end, 4)

	makeToggle(bossPage, "ESP Vat Pham / Prompt / Boss Bi Mat (Sea 1)", false, function(on)
		ExtraFarm.secretEsp = on
		if not on then clearSecretESP() end
	end, 5)

	local secretHopToggle = makeToggle(bossPage, "Tu Hop Server dong (6-10 nguoi) san Boss Thuc Tinh", false, function(on)
		ExtraFarm.secretHop = on
		secretJoinClock = os.clock()
		saveSettings()
	end, 5)

	local secRow1 = makeRow2(bossPage, 6)
	secretPickBtn = makeButton("Bi mat: Tu dong", secRow1)
	secretPickBtn.MouseButton1Click:Connect(function()
		local opts = { "Tu dong (chua xong)" }
		for _, item in ipairs(ExtraFarm.secretState.todo) do
			table.insert(opts, item.island .. " - " .. item.key)
		end
		local idx = table.find(opts, ExtraFarm.secretTarget) or 1
		ExtraFarm.secretTarget = opts[idx % #opts + 1]
		secretPickBtn.Text = ExtraFarm.secretTarget == "Tu dong (chua xong)"
			and "Bi mat: Tu dong"
			or ExtraFarm.secretTarget
		currentFocusAddr = nil
		updateSecretCard()
	end)

	local secGoBtn = makeButton("Bay toi Dao Bi Mat", secRow1)
	secGoBtn.MouseButton1Click:Connect(function()
		if SEA ~= 1 then
			setStatus("Nhiem vu an o Sea 1! Hay bam 'Ve Sea 1 ngay'")
			return
		end
		local cur = getSelectedSecret()
		if not cur and lastRaidHint then cur = bossItemOn(lastRaidHint.island) end
		if cur and cur.pos then
			flyToLocation(cur.island .. " (" .. cur.key .. ")", cur.pos + Vector3.new(0, 12, 0))
		elseif #ExtraFarm.secretState.todo > 0 then
			setStatus("Chi con Bi mat Boss Thuc Tinh - chon tay bang nut 'Bi mat: ...' de bay toi")
		else
			setStatus("Khong con Bi mat nao chua xong!")
		end
	end)

	local secRow2 = makeRow2(bossPage, 7)
	local secRefreshBtn = makeButton("Lam moi tien do Bi Mat", secRow2)
	secRefreshBtn.MouseButton1Click:Connect(function()
		task.spawn(function()
			local ok = refreshSecretProgress()
			setStatus(ok and ("Tien do Bi Mat: " .. ExtraFarm.secretState.done .. "/" .. ExtraFarm.secretState.total) or "Khong lay duoc tien do Bi Mat")
		end)
	end)

	if SEA ~= 1 then
		local secSea1Btn = makeButton("Ve Sea 1 ngay", secRow2)
		secSea1Btn.MouseButton1Click:Connect(function() travelSea(1) end)
	else
		local secSkipBtn = makeButton("Bo qua -> Bi mat tiep", secRow2)
		secSkipBtn.MouseButton1Click:Connect(function()
			local cur = getSelectedSecret()
			if cur then
				skipSet[cur.addr] = os.clock() + 180
				currentFocusAddr = nil
				updateSecretCard()
				setStatus("Da bo qua tam thoi: " .. cur.key)
			end
		end)
	end

	-- Tai tien do ban dau (hoat dong o ca Sea 1, Sea 2, Sea 3) + Tu chay lai sau khi Hop Server
	task.spawn(function()
		task.wait(1)
		refreshSecretProgress()
		if ExtraFarm._autoStartSecret then
			task.spawn(function()
				if not player.Character then player.CharacterAdded:Wait() end
				task.wait(2.5)
				if ExtraFarm._autoStartSecretHop and secretHopToggle then secretHopToggle.Set(true) end
				if not ExtraFarm.secret and not Farm.on and not ExtraFarm.kaitun and ExtraFarm._toggles.secret then
					ExtraFarm._toggles.secret.Set(true)
				end
			end)
		end
		while gui.Parent do
			task.wait(12)
			updateSecretCard()
		end
	end)
end) if not _ok then warn("[B.an hub] Island Secrets:", _err) end end

do
local stopBtn = makeButton("Dung bay ngay", tpPage, -20)
stopBtn.BackgroundColor3 = Color3.fromRGB(95, 34, 44)
stopBtn.MouseButton1Click:Connect(function()
	Mover.active = false
end)

makeSection("Dich chuyen Sea", tpPage, -18)
local seaRow = makeRow2(tpPage, -17)
if SEA ~= 1 then
	local b1 = makeButton("Ve Sea 1", seaRow)
	b1.MouseButton1Click:Connect(function() travelSea(1) end)
end
if SEA ~= 2 then
	local b2 = makeButton("Sang Sea 2", seaRow)
	b2.MouseButton1Click:Connect(function() travelSea(2) end)
end
if SEA ~= 3 then
	local b3 = makeButton("Sang Sea 3", seaRow)
	b3.MouseButton1Click:Connect(function() travelSea(3) end)
end

makeSection("Bay toi Nguoi choi", tpPage, -15)
local plrRow = makeRow2(tpPage, -14)
local tpTargetPlayer = nil
local tpPlrPick = makeButton("Chon: (chua chon)", plrRow)
tpPlrPick.MouseButton1Click:Connect(function()
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then table.insert(list, p.Name) end
	end
	if #list == 0 then tpTargetPlayer = nil tpPlrPick.Text = "Chon: (trong)" return end
	local i = table.find(list, tpTargetPlayer) or 0
	tpTargetPlayer = list[i % #list + 1]
	tpPlrPick.Text = "Chon: " .. tpTargetPlayer
end)
local tpPlrGo = makeButton("Bay toi Nguoi choi", plrRow)
tpPlrGo.MouseButton1Click:Connect(function()
	local p = tpTargetPlayer and Players:FindFirstChild(tpTargetPlayer)
	local r = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
	if r then
		flyToLocation(p.Name, r.Position)
	else
		setStatus("Khong tim thay nguoi choi " .. tostring(tpTargetPlayer))
	end
end)

makeSection("Khu vuc dac biet (" .. SEA_NAME .. ")", tpPage, -12)
local SPECIAL_TP = (SEA == 1) and {
	{ "Underwater City", Vector3.new(61163.85, 11.68, 1819.78), true },
	{ "Upper Yard (Sky)", Vector3.new(-7894.62, 5547.14, -380.29), true },
} or (SEA == 2) and {
	{ "Vao Cursed Ship", Vector3.new(923.21, 126.98, 32852.83), true },
	{ "Thoat Cursed Ship", Vector3.new(-6508.56, 89.03, -132.84), true },
	{ "Swan's Room", Vector3.new(2284.91, 15.15, 905.48), true },
	{ "Hot & Cold Lab", Vector3.new(-6436.5, 345.0, -4653.6), false },
} or {
	{ "Castle on the Sea", Vector3.new(-5075.5, 314.5, -3150.0), true },
	{ "Turtle Mansion", Vector3.new(-12463.6, 374.9, -7549.5), true },
	{ "Hydra Island", Vector3.new(5749.7, 611.9, -276.2), true },
	{ "Temple of Time", Vector3.new(28286.3, 14896.5, 102.6), true },
	{ "Submerged Island", Vector3.new(10780.6, -2080.0, 9260.5), false },
}
local curSpecRow
for idx, sp in ipairs(SPECIAL_TP) do
	if idx % 2 == 1 then curSpecRow = makeRow2(tpPage, -11 + idx) end
	local sb = makeButton(sp[1], curSpecRow)
	sb.MouseButton1Click:Connect(function()
		if sp[3] then
			setStatus("Dich chuyen: " .. sp[1])
			requestEntrance(sp[2])
		else
			flyToLocation(sp[1], sp[2])
		end
	end)
end

makeSection("Cac dao (" .. SEA_NAME .. ")", tpPage, 0)
end

do
	local loc = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")
	local seen, islands = {}, {}
	if loc then
		for _, p in ipairs(loc:GetChildren()) do
			local name = p.Name
			if not seen[name] and not skipLoc(name) and not name:match("^Island %d+$") then
				seen[name] = true
				table.insert(islands, { name = name, pos = p:GetPivot().Position })
			end
		end
	end
	table.sort(islands, function(a, b) return a.name < b.name end)
	local curIslRow
	for idx, isl in ipairs(islands) do
		if idx % 2 == 1 then curIslRow = makeRow2(tpPage, 10 + idx) end
		local b = makeButton(isl.name, curIslRow)
		b.MouseButton1Click:Connect(function() flyToLocation(isl.name, isl.pos) end)
	end
end

--- ================= HO TRO PVP (SILENT AIM V3 - DE IM CAM VAN TRUNG + FULL HOOKS + MOBILE) =================
local PvP
local hookSupported, solaraAimAssistOK, solaraMouseOK = false, false, false
do local _ok, _err = pcall(function()
local CAS = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local CommE = RS:WaitForChild("Remotes"):FindFirstChild("CommE")
local unpackArgs = table.unpack or unpack
local PVP_ACTION_NAME = "BanHubPvPSilentV3"

-- Tat hook cu (neu chay de script ma chua rejoin) + xoa FOV cu
if getgenv().BanHubSilent then
	getgenv().BanHubSilent.enabled = false
end
if getgenv().BanHubSilentV2 then
	getgenv().BanHubSilentV2.enabled = false
end
local oldFov = parent:FindFirstChild("BanHubFOV")
if oldFov then oldFov:Destroy() end

local Silent = getgenv().BanHubSilentV3 or {}
getgenv().BanHubSilentV3 = Silent
Silent.enabled = false
Silent.debug = false
Silent.targetPos = nil
Silent.targetPart = nil
Silent.targetName = nil
Silent.targetSP = nil
Silent.mouse = player:GetMouse()
Silent.cam = workspace.CurrentCamera
Silent.camPos = Vector3.zero
Silent.hrpPos = Vector3.zero
Silent.guiInsetY = 36
Silent.char = player.Character
Silent.firing = false
Silent.holdingSkill = false
Silent.fireUntil = 0
Silent.faceUntil = 0
Silent.lastDbgSkill = 0

hookSupported = (type(hookmetamethod) == "function" and type(checkcaller) == "function" and type(getnamecallmethod) == "function")
solaraAimAssistOK, solaraMouseOK = false, false

PvP = {
	targetName = nil,
	silentAim = false,
	skipTeam = (ExtraFarm._savedPvpSkipTeam ~= false), -- mac dinh BAT: khong aim dong doi / lien minh / cung Crew
	skipFriends = (ExtraFarm._savedPvpSkipFriends == true), -- tuy chon: khong aim Ban be (Roblox Friends)
	antiStun = (ExtraFarm._savedPvpAntiStun ~= false), -- mac dinh BAT: chong choang, dong bang, ragdoll
	flyFollow = false, -- bay theo nguoi choi chi dinh
	flyTargetName = nil, -- ten nguoi choi chi dinh de bay theo (co the la bat ky ai trong server)
	followMode = ExtraFarm._savedPvpFollowMode or "Tren dau (+12)",
	flySpeed = ExtraFarm._savedPvpFlySpeed or 280,
	includeMobs = true, -- bat san de test ngay tren quai (uu tien Nguoi choi truoc)
	fixedCenter = true, -- mac dinh giu vong FOV co dinh giua man hinh (de im cam 1 goc)
	faceTarget = true, -- tu xoay huong nhan vat ve dich khi tung chieu (KHONG xoay cam)
	cursorFlick = false, -- se tu bat neu khong co hook hoat dong (Solara)
	fallbackSnap = false, -- tat mac dinh de KHONG bao gio giat cam
	showFov = true,
	quickHud = true, -- nut noi MENU + AIM ON goc trai giong video PvP
	fovRadius = 520, -- vong vang to dung phu rong man hinh giong video PvP
	maxDist = 1500, -- khoang cach toi da (stud)
	predict = 0.10,
	lastM1 = 0,
	esp = false,
	autoHaki = false,
	conns = {},
}

-- Bo phan Blox Fruits tinh trung don
local function pvpHitPart(m)
	return m:FindFirstChild("ModelHitbox")
		or m:FindFirstChild("UpperTorso")
		or m:FindFirstChild("Head")
		or m:FindFirstChild("HumanoidRootPart")
end

local function holdingGun()
	local c = player.Character
	local t = c and c:FindFirstChildOfClass("Tool")
	return t ~= nil and t.ToolTip == "Gun"
end

local function holdingCombatTool()
	local c = player.Character
	local t = c and c:FindFirstChildOfClass("Tool")
	if not t then return false end
	return t.ToolTip == "Melee" or t.ToolTip == "Sword" or t.ToolTip == "Blox Fruit"
end

local function safeLookAt(fromPos, toPos)
	local diff = toPos - fromPos
	if diff.Magnitude < 1e-3 then
		return CFrame.new(toPos)
	end
	return CFrame.lookAt(fromPos, toPos)
end

local function makeAimHitCF(pos, camPos)
	local diff = pos - camPos
	if diff.Magnitude < 1e-3 then
		return CFrame.new(pos)
	end
	return CFrame.lookAt(pos, pos + diff.Unit)
end

-- Thay the thong minh Vector3 / CFrame trong tham so Remote (khi dung executor co hookmetamethod)
-- Phan biet ro: Vector huong (unit vector ~1) vs Toa do the gioi, va CFrame goc nhan vat vs Mouse.Hit
local function patchVectorOrCF(v, pos, myPos, camPos)
	local t = typeof(v)
	if t == "Vector3" then
		local mag = v.Magnitude
		if mag >= 0.94 and mag <= 1.06 and myPos.Magnitude > 25 then
			local dir = pos - myPos
			if dir.Magnitude > 1e-3 then
				return dir.Unit, true
			end
		end
		return pos, true
	elseif t == "CFrame" then
		if (v.Position - myPos).Magnitude <= 18 then
			return safeLookAt(v.Position, pos), true
		end
		return makeAimHitCF(pos, camPos), true
	end
	return v, false
end

local function patchArgs(args, n, pos, part, isGunShoot)
	local changed = false
	local myPos = Silent.hrpPos or Silent.camPos
	local camPos = Silent.camPos

	if isGunShoot then
		if typeof(args[1]) == "Vector3" then
			args[1] = pos
			changed = true
		end
		if type(args[2]) == "table" and part then
			local isPartArray = true
			for k, v in pairs(args[2]) do
				if type(k) ~= "number" or typeof(v) ~= "Instance" then
					isPartArray = false
					break
				end
			end
			if isPartArray then
				args[2] = { part }
				changed = true
			end
		end
		return changed
	end

	for i = 1, n do
		local v = args[i]
		local t = typeof(v)
		if t == "Vector3" or t == "CFrame" then
			local nv, ch = patchVectorOrCF(v, pos, myPos, camPos)
			if ch then
				args[i] = nv
				changed = true
			end
		elseif t == "table" then
			local copy, subChanged
			for k, sv in pairs(v) do
				local st = typeof(sv)
				if st == "Vector3" or st == "CFrame" then
					local nv, ch = patchVectorOrCF(sv, pos, myPos, camPos)
					if ch then
						if not copy then
							copy = {}
							for ck, cv in pairs(v) do copy[ck] = cv end
						end
						copy[k] = nv
						subChanged = true
					end
				end
			end
			if subChanged then
				args[i] = copy
				changed = true
			end
		end
	end
	return changed
end

-- Cai hook tu dong kiem tra & tu hoan tac (restorefunction) de KHONG BAO GIO lam hong click / Dodge / Skyjump
local hookIdxOK, hookNcOK = false, false
if (hookSupported or type(hookfunction) == "function") and not getgenv().BanHubSilentHookV5 then
	local rawMT = type(getrawmetatable) == "function" and getrawmetatable(game) or nil
	local canRestore = type(restorefunction) == "function"
	-- Go hook cu (V3/V4) neu chay de script ma chua rejoin
	if canRestore and rawMT and (getgenv().BanHubSilentHookV3 or getgenv().BanHubSilentHookV4) then
		if rawMT.__namecall then pcall(restorefunction, rawMT.__namecall) end
		if rawMT.__index then pcall(restorefunction, rawMT.__index) end
		getgenv().BanHubSilentHookV3 = nil
		getgenv().BanHubSilentHookV4 = nil
	end
	local hasNewCC = type(newcclosure) == "function"
	local dummyRE = Instance.new("RemoteEvent")

	-- Helper: kiem tra __index co an toan khong
	local function testIndexHook()
		local ok1 = pcall(function() return player:GetMouse().Hit end)
		local ok2 = pcall(function() return workspace.CurrentCamera and workspace.CurrentCamera.CFrame end)
		local ok3 = pcall(function() return game.PlaceId end)
		return ok1 and ok2 and ok3
	end

	-- Helper: kiem tra __namecall co an toan khong (tranh loi "Unable to cast value to Object" tren Rosemary)
	local function testNamecallHook()
		local ok1 = pcall(function() return workspace:FindFirstChild("Map") end)
		local ok2 = pcall(function()
			local cam = workspace.CurrentCamera
			return cam and cam:ViewportPointToRay(50, 50)
		end)
		local ok3 = pcall(function() dummyRE:FireServer("BanHubSelfTest") end)
		local ok4 = pcall(function() return player:IsDescendantOf(game) end)
		return ok1 and ok2 and ok3 and ok4
	end

	-- 1. Thu cai hook __index cho Mouse (thu newcclosure truoc, loi thi thu ham Lua thuong, van loi thi go bo ngay)
	if hookSupported then
		local function tryInstallIndex(useCC)
			local oldIndex
			local fn = function(self, key)
				if not checkcaller() and Silent.enabled and self == Silent.mouse then
					local pos = Silent.targetPos
					if pos then
						if key == "Hit" then
							return makeAimHitCF(pos, Silent.camPos)
						elseif key == "Target" and Silent.targetPart then
							return Silent.targetPart
						elseif key == "UnitRay" then
							local diff = pos - Silent.camPos
							if diff.Magnitude > 1e-3 then
								return Ray.new(Silent.camPos, diff.Unit)
							end
						elseif key == "Origin" then
							return safeLookAt(Silent.camPos, pos)
						elseif key == "X" and Silent.targetSP then
							return Silent.targetSP.X
						elseif key == "Y" and Silent.targetSP then
							return Silent.targetSP.Y - Silent.guiInsetY
						end
					end
				end
				return oldIndex(self, key)
			end
			local okH = pcall(function()
				oldIndex = hookmetamethod(game, "__index", (useCC and hasNewCC) and newcclosure(fn) or fn)
			end)
			if not okH then return false end
			if testIndexHook() then
				return true
			end
			if canRestore and rawMT and rawMT.__index then
				pcall(restorefunction, rawMT.__index)
			end
			return false
		end

		hookIdxOK = tryInstallIndex(true)
		if not hookIdxOK then
			hookIdxOK = tryInstallIndex(false)
		end
	end

	-- 2. Thu cai hook __namecall (TUYET DOI KHONG dung goi dau ":" ben trong __namecall de khong ghi de namecall method!)
	if hookSupported then
		local setNCM = type(setnamecallmethod) == "function" and setnamecallmethod or nil
		local function isUnderChar(inst, char)
			if not char then return false end
			local p = inst.Parent
			local steps = 0
			while p and steps < 6 do
				if p == char then return true end
				p = p.Parent
				steps += 1
			end
			return false
		end
		local function tryInstallNamecall(useCC)
			local oldNamecall
			local fn = function(self, ...)
				if not checkcaller() and Silent.enabled then
					local method = getnamecallmethod()
					local pos = Silent.targetPos

					if pos and self == Silent.cam and (method == "ViewportPointToRay" or method == "ScreenPointToRay") then
						if Silent.firing or Silent.holdingSkill or os.clock() < Silent.fireUntil then
							local diff = pos - Silent.camPos
							if diff.Magnitude > 1e-3 then
								return Ray.new(Silent.camPos, diff.Unit)
							end
						end
					end

					if (method == "FireServer" or method == "InvokeServer") and typeof(self) == "Instance" then
						local cn = self.ClassName
						if cn == "RemoteEvent" or cn == "RemoteFunction" or cn == "UnreliableRemoteEvent" then
							local name = self.Name
							local isToolRemote = isUnderChar(self, Silent.char)
							local isGunShoot = (name == "RE/ShootGunEvent")
							local isNetSkill = (self.Parent == NetFolder
								and name ~= "RE/RegisterAttack"
								and name ~= "RE/RegisterHit"
								and not string.find(name, "Submarine", 1, true))

							if Silent.debug and (isToolRemote or isGunShoot or isNetSkill) then
								local nDbg = select("#", ...)
								local types = {}
								for i = 1, nDbg do types[i] = typeof(select(i, ...)) end
								print(string.format("[B.an Debug] %s:%s(%s) | Locked=%s",
									tostring(name), tostring(method), table.concat(types, ", "), tostring(pos ~= nil)
								))
							end

							if pos and (isToolRemote or isGunShoot or isNetSkill) then
								local n = select("#", ...)
								local args = { ... }
								if patchArgs(args, n, pos, Silent.targetPart, isGunShoot) then
									if setNCM then setNCM(method) end
									return oldNamecall(self, unpackArgs(args, 1, n))
								end
							end
						end
					end
					if setNCM and method then setNCM(method) end
				end
				return oldNamecall(self, ...)
			end
			local okH = pcall(function()
				oldNamecall = hookmetamethod(game, "__namecall", (useCC and hasNewCC) and newcclosure(fn) or fn)
			end)
			if not okH then return false end
			if testNamecallHook() then
				return true
			end
			if canRestore and rawMT and rawMT.__namecall then
				pcall(restorefunction, rawMT.__namecall)
			end
			return false
		end

		hookNcOK = tryInstallNamecall(true)
		if not hookNcOK then
			hookNcOK = tryInstallNamecall(false)
		end
	end

	-- 3. Du phong an toan: neu __namecall fail, dung hookfunction truc tiep len FireServer / InvokeServer / ViewportPointToRay
	if not hookNcOK and type(hookfunction) == "function" then
		local function isUnderChar2(inst, char)
			if not char then return false end
			local p = inst.Parent
			local steps = 0
			while p and steps < 6 do
				if p == char then return true end
				p = p.Parent
				steps += 1
			end
			return false
		end
		local function makeRemoteHook(origRef, methodName)
			return function(self, ...)
				if type(checkcaller) == "function" and not checkcaller() and Silent.enabled and typeof(self) == "Instance" then
					local pos = Silent.targetPos
					local name = self.Name
					local isToolRemote = isUnderChar2(self, Silent.char)
					local isGunShoot = (name == "RE/ShootGunEvent")
					local isNetSkill = (self.Parent == NetFolder
						and name ~= "RE/RegisterAttack"
						and name ~= "RE/RegisterHit"
						and not string.find(name, "Submarine", 1, true))
					if Silent.debug and (isToolRemote or isGunShoot or isNetSkill) then
						local nDbg = select("#", ...)
						local types = {}
						for i = 1, nDbg do types[i] = typeof(select(i, ...)) end
						print(string.format("[B.an Debug] %s.%s(%s) | Locked=%s",
							tostring(name), tostring(methodName), table.concat(types, ", "), tostring(pos ~= nil)
						))
					end
					if pos and (isToolRemote or isGunShoot or isNetSkill) then
						local n = select("#", ...)
						local args = { ... }
						if patchArgs(args, n, pos, Silent.targetPart, isGunShoot) then
							return origRef.fn(self, unpackArgs(args, 1, n))
						end
					end
				end
				return origRef.fn(self, ...)
			end
		end

		local function tryHookFS(useCC)
			local ref = {}
			local body = makeRemoteHook(ref, "FireServer")
			local okH = pcall(function()
				ref.fn = hookfunction(dummyRE.FireServer, (useCC and hasNewCC) and newcclosure(body) or body)
			end)
			if not okH or type(ref.fn) ~= "function" then return false end
			local ok1 = pcall(function() dummyRE:FireServer("BanHubTest") end)
			local ok2 = pcall(function() dummyRE.FireServer(dummyRE, "BanHubTest") end)
			if ok1 and ok2 then return true end
			if canRestore then pcall(restorefunction, dummyRE.FireServer) end
			return false
		end

		local okFS, fsUseCC = false, true
		if tryHookFS(true) then
			okFS, fsUseCC = true, true
		elseif tryHookFS(false) then
			okFS, fsUseCC = true, false
		end

		-- Chi hook InvokeServer neu FireServer da vuot qua self-test bang cung che do
		local okIS = false
		if okFS then
			local dummyRF = Instance.new("RemoteFunction")
			local ref = {}
			local body = makeRemoteHook(ref, "InvokeServer")
			local okH = pcall(function()
				ref.fn = hookfunction(dummyRF.InvokeServer, (fsUseCC and hasNewCC) and newcclosure(body) or body)
			end)
			okIS = okH and type(ref.fn) == "function"
			dummyRF:Destroy()
		end

		local cam = workspace.CurrentCamera
		local okRay = false
		if cam then
			for _, mName in ipairs({ "ViewportPointToRay", "ScreenPointToRay" }) do
				local function tryRay(useCC)
					local origRay
					local rayBody = function(self, ...)
						if type(checkcaller) == "function" and not checkcaller() and Silent.enabled and self == Silent.cam then
							local pos = Silent.targetPos
							if pos and (Silent.firing or Silent.holdingSkill or os.clock() < Silent.fireUntil) then
								local diff = pos - Silent.camPos
								if diff.Magnitude > 1e-3 then
									return Ray.new(Silent.camPos, diff.Unit)
								end
							end
						end
						return origRay(self, ...)
					end
					local okR = pcall(function()
						origRay = hookfunction(cam[mName], (useCC and hasNewCC) and newcclosure(rayBody) or rayBody)
					end)
					if not okR or type(origRay) ~= "function" then return false end
					local ok1 = pcall(function() return cam[mName](cam, 50, 50) end)
					local ok2 = pcall(function()
						return (mName == "ViewportPointToRay") and cam:ViewportPointToRay(50, 50) or cam:ScreenPointToRay(50, 50)
					end)
					if ok1 and ok2 then return true end
					if canRestore then pcall(restorefunction, cam[mName]) end
					return false
				end
				if tryRay(true) or tryRay(false) then
					okRay = true
				end
			end
		end
		hookNcOK = okFS or okIS or okRay
	end

	dummyRE:Destroy()
	getgenv().BanHubSilentHookV5 = (hookIdxOK or hookNcOK) and { idx = hookIdxOK, nc = hookNcOK } or false
	hookSupported = (hookIdxOK or hookNcOK)
elseif type(getgenv().BanHubSilentHookV5) == "table" then
	hookIdxOK = getgenv().BanHubSilentHookV5.idx == true
	hookNcOK = getgenv().BanHubSilentHookV5.nc == true
	hookSupported = hookIdxOK or hookNcOK
else
	hookSupported = false
end
PvP.cursorFlick = not hookSupported

-- Vong tron FOV vang giua man hinh + Cham do + Nut noi MENU / AIM ON (giong video PvP)
local fovGui = Instance.new("ScreenGui")
fovGui.Name = "BanHubFOV"
fovGui.IgnoreGuiInset = true
fovGui.ResetOnSpawn = false
fovGui.DisplayOrder = 999
fovGui.Parent = parent

local fovCircle = Instance.new("Frame")
fovCircle.Name = "FOVCircle"
fovCircle.Active = false
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Size = UDim2.fromOffset(PvP.fovRadius * 2, PvP.fovRadius * 2)
fovCircle.BackgroundTransparency = 1
fovCircle.Visible = false
fovCircle.Parent = fovGui

local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(0.5, 0)
fovCorner.Parent = fovCircle

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(255, 235, 65)
fovStroke.Thickness = 2.4
fovStroke.Transparency = 0.12
fovStroke.Parent = fovCircle

local lockDot = Instance.new("Frame")
lockDot.Name = "LockDot"
lockDot.Active = false
lockDot.AnchorPoint = Vector2.new(0.5, 0.5)
lockDot.Size = UDim2.fromOffset(10, 10)
lockDot.BackgroundColor3 = Color3.fromRGB(255, 80, 55)
lockDot.BorderSizePixel = 0
lockDot.Visible = false
lockDot.Parent = fovGui
corner(lockDot, 5)
addStroke(lockDot, Color3.fromRGB(255, 245, 160), 1.4, 0.1)

local lockTag = Instance.new("TextLabel")
lockTag.Name = "LockTag"
lockTag.Active = false
lockTag.AnchorPoint = Vector2.new(0.5, 0)
lockTag.Size = UDim2.fromOffset(180, 18)
lockTag.BackgroundColor3 = Color3.fromRGB(16, 18, 28)
lockTag.BackgroundTransparency = 0.25
lockTag.BorderSizePixel = 0
lockTag.TextColor3 = Color3.fromRGB(255, 235, 100)
lockTag.TextSize = 12
lockTag.Visible = false
setFont(lockTag, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
lockTag.Parent = fovGui
corner(lockTag, 5)

-- Nut noi MENU + AIM ON/OFF + FLY ON/OFF goc trai (bat/tat 1 cham khong can mo Hub, dung duoc ca Mobile & PC)
local quickHudFrame = Instance.new("Frame")
quickHudFrame.Name = "PvPQuickHUD"
quickHudFrame.Position = UDim2.new(0, 14, 0, 104)
quickHudFrame.Size = UDim2.fromOffset(82, 104)
quickHudFrame.BackgroundTransparency = 1
quickHudFrame.Visible = PvP.quickHud
quickHudFrame.Parent = fovGui

local quickMenuBtn = Instance.new("TextButton")
quickMenuBtn.Name = "QuickMenu"
quickMenuBtn.Position = UDim2.fromOffset(0, 0)
quickMenuBtn.Size = UDim2.fromOffset(82, 30)
quickMenuBtn.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
quickMenuBtn.BackgroundTransparency = 0.12
quickMenuBtn.Text = "MENU"
quickMenuBtn.TextSize = 13
quickMenuBtn.TextColor3 = Color3.fromRGB(130, 255, 175)
quickMenuBtn.AutoButtonColor = false
setFont(quickMenuBtn, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
quickMenuBtn.Parent = quickHudFrame
corner(quickMenuBtn, 7)
addStroke(quickMenuBtn, Color3.fromRGB(80, 235, 150), 1.5, 0.2)

local quickAimBtn = Instance.new("TextButton")
quickAimBtn.Name = "QuickAim"
quickAimBtn.Position = UDim2.fromOffset(0, 36)
quickAimBtn.Size = UDim2.fromOffset(82, 30)
quickAimBtn.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
quickAimBtn.BackgroundTransparency = 0.12
quickAimBtn.Text = "AIM OFF"
quickAimBtn.TextSize = 13
quickAimBtn.TextColor3 = Color3.fromRGB(185, 195, 220)
quickAimBtn.AutoButtonColor = false
setFont(quickAimBtn, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
quickAimBtn.Parent = quickHudFrame
corner(quickAimBtn, 7)
local quickAimStroke = addStroke(quickAimBtn, Color3.fromRGB(95, 105, 135), 1.5, 0.25)

local quickFlyBtn = Instance.new("TextButton")
quickFlyBtn.Name = "QuickFly"
quickFlyBtn.Position = UDim2.fromOffset(0, 72)
quickFlyBtn.Size = UDim2.fromOffset(82, 30)
quickFlyBtn.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
quickFlyBtn.BackgroundTransparency = 0.12
quickFlyBtn.Text = "FLY OFF"
quickFlyBtn.TextSize = 13
quickFlyBtn.TextColor3 = Color3.fromRGB(185, 195, 220)
quickFlyBtn.AutoButtonColor = false
setFont(quickFlyBtn, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
quickFlyBtn.Parent = quickHudFrame
corner(quickFlyBtn, 7)
local quickFlyStroke = addStroke(quickFlyBtn, Color3.fromRGB(95, 105, 135), 1.5, 0.25)

-- Cho phep keo tha cum nut noi MENU / AIM ON / FLY ON
do
	local dragging, dragStart, startPos, moved = false, nil, nil, false
	local function bindDrag(btn, onClick)
		btn.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				moved = false
				dragStart = inp.Position
				startPos = quickHudFrame.Position
			end
		end)
		btn.InputEnded:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				local wasMoved = moved
				dragging = false
				if not wasMoved and onClick then onClick() end
			end
		end)
	end
	table.insert(PvP.conns, UIS.InputChanged:Connect(function(inp)
		if not dragging then return end
		if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
			local d = inp.Position - dragStart
			if d.Magnitude > 6 then moved = true end
			quickHudFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end))
	bindDrag(quickMenuBtn, function()
		main.Visible = not main.Visible
		reopenBtn.Visible = (not main.Visible) and (not PvP.quickHud)
	end)
	PvP._bindQuickAim = function(fn) bindDrag(quickAimBtn, fn) end
	PvP._bindQuickFly = function(fn) bindDrag(quickFlyBtn, fn) end
end

local function refreshQuickAimStyle()
	if PvP.silentAim then
		quickAimBtn.Text = "AIM ON"
		quickAimBtn.TextColor3 = Color3.fromRGB(140, 255, 170)
		quickAimBtn.BackgroundColor3 = Color3.fromRGB(16, 42, 30)
		quickAimStroke.Color = Color3.fromRGB(80, 255, 145)
	else
		quickAimBtn.Text = "AIM OFF"
		quickAimBtn.TextColor3 = Color3.fromRGB(185, 195, 220)
		quickAimBtn.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
		quickAimStroke.Color = Color3.fromRGB(95, 105, 135)
	end
end

local function refreshQuickFlyStyle()
	if PvP.flyFollow then
		quickFlyBtn.Text = "FLY ON"
		quickFlyBtn.TextColor3 = Color3.fromRGB(120, 235, 255)
		quickFlyBtn.BackgroundColor3 = Color3.fromRGB(14, 34, 48)
		quickFlyStroke.Color = Color3.fromRGB(70, 215, 255)
	else
		quickFlyBtn.Text = "FLY OFF"
		quickFlyBtn.TextColor3 = Color3.fromRGB(185, 195, 220)
		quickFlyBtn.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
		quickFlyStroke.Color = Color3.fromRGB(95, 105, 135)
	end
end

local espFolder = Instance.new("Folder")
espFolder.Name = "BanHubESP"
espFolder.Parent = gui
local espMap = {}
ExtraFarm._pvpRef = PvP

-- He thong nhan dien Dong doi / Lien minh (Allies) / Cung Crew / Ban be (cache nen, 0 lag RenderStepped)
local cachedAllies = {} -- [Player] = true
local friendCache = {} -- [UserId] = bool

local function getNonEmptyCrewId(p)
	if not p then return nil end
	local ok, val = pcall(function()
		local data = p:FindFirstChild("Data")
		local cid = data and (data:FindFirstChild("CrewID") or data:FindFirstChild("Crew"))
		if cid and cid:IsA("ValueBase") then return cid.Value end
		return p:GetAttribute("CrewID") or p:GetAttribute("Crew")
	end)
	if not ok or val == nil then return nil end
	local s = tostring(val)
	if s == "" or s == "0" or s == "nil" or s:lower() == "none" then return nil end
	return s
end

local SHARED_ALLY_ATTRS = { "AllyGroup", "AllianceId", "Alliance", "PartyId", "Party", "SquadId", "RaidId", "PvPTeam", "TeamId" }
local function hasSharedAllyAttr(p)
	for _, attr in ipairs(SHARED_ALLY_ATTRS) do
		local a1 = player:GetAttribute(attr) or (player.Character and player.Character:GetAttribute(attr))
		if a1 ~= nil then
			local s1 = tostring(a1)
			if s1 ~= "" and s1 ~= "0" and s1:lower() ~= "none" and s1 ~= "Pirates" then
				local a2 = p:GetAttribute(attr) or (p.Character and p.Character:GetAttribute(attr))
				if a2 ~= nil and tostring(a2) == s1 then
					return true
				end
			end
		end
	end
	local myAlliesAttr = player:GetAttribute("Allies")
	if type(myAlliesAttr) == "string" and myAlliesAttr ~= "" then
		if myAlliesAttr:find(p.Name, 1, true) or myAlliesAttr:find(tostring(p.UserId), 1, true) then
			return true
		end
	end
	if p:GetAttribute("IsAlly") == true or (p.Character and p.Character:GetAttribute("IsAlly") == true) then
		return true
	end
	local myAlliesFolder = player:FindFirstChild("Allies") or RS:FindFirstChild("Allies")
	if myAlliesFolder then
		if myAlliesFolder:FindFirstChild(p.Name) or myAlliesFolder:FindFirstChild(tostring(p.UserId)) then
			return true
		end
	end
	return false
end

local function matchRowToPlayer(row, byName, byId, byDisplay)
	if byName[row.Name] then return byName[row.Name] end
	if byId[row.Name] then return byId[row.Name] end
	for _, d in ipairs(row:GetDescendants()) do
		if d:IsA("TextLabel") or d:IsA("TextButton") then
			local txt = tostring(d.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
			if txt ~= "" then
				local clean = txt:gsub("^@", "")
				if byName[clean] then return byName[clean] end
				if byDisplay[clean] then return byDisplay[clean] end
				for pname, pl in pairs(byName) do
					if txt:find(pname, 1, true) then return pl end
				end
			end
		end
	end
	return nil
end

local function isActiveAllyRow(row, containerName)
	local hasUnally, hasInvite = false, false
	for _, d in ipairs(row:GetDescendants()) do
		if d:IsA("GuiObject") and d.Visible then
			local nl = d.Name:lower()
			if nl:find("unally", 1, true) or nl:find("allied", 1, true) or nl == "leave" or nl == "remove" then
				hasUnally = true
			end
			if d:IsA("TextButton") or d:IsA("TextLabel") then
				local tl = tostring(d.Text or ""):lower()
				if tl:find("unally", 1, true) or tl:find("allied", 1, true)
					or tl:find("huy lien minh", 1, true) or tl:find("hủy liên minh", 1, true)
					or tl:find("da lien minh", 1, true) or tl:find("đã liên minh", 1, true)
					or tl:find("dong minh", 1, true) or tl:find("đồng minh", 1, true)
					or tl:find("leave ally", 1, true) or tl:find("rời liên minh", 1, true) then
					hasUnally = true
				elseif tl == "ally" or tl == "invite" or tl == "request" or tl == "lien minh" or tl == "liên minh" then
					hasInvite = true
				end
			end
		end
	end
	if hasUnally then return true end
	local cl = tostring(containerName or ""):lower()
	if not hasInvite and (cl == "allied" or cl == "myallies" or cl == "currentallies") then
		return true
	end
	return false
end

local function refreshAllyCache()
	local newAllies = {}
	local plrs = Players:GetPlayers()
	local byName, byId, byDisplay = {}, {}, {}
	for _, p in ipairs(plrs) do
		if p ~= player then
			byName[p.Name] = p
			byId[tostring(p.UserId)] = p
			if p.DisplayName and p.DisplayName ~= "" then
				byDisplay[p.DisplayName] = p
			end
			if PvP.skipFriends and friendCache[p.UserId] == nil then
				local okF, isFr = pcall(function() return player:IsFriendsWith(p.UserId) end)
				friendCache[p.UserId] = (okF and isFr == true)
			end
		end
	end

	pcall(function()
		local pg = player:FindFirstChild("PlayerGui")
		local mainGui = pg and pg:FindFirstChild("Main")
		if not mainGui then return end

		-- 1. Quet bang Allies (Lien minh Blox Fruits)
		local alliesGui = mainGui:FindFirstChild("Allies")
		if alliesGui then
			for _, sf in ipairs(alliesGui:GetDescendants()) do
				if sf:IsA("ScrollingFrame") then
					local contName = sf.Parent and sf.Parent.Name or ""
					for _, row in ipairs(sf:GetChildren()) do
						if row:IsA("Frame") or row:IsA("ImageLabel") or row:IsA("TextButton") then
							if row.Name ~= "Template" and row.Name ~= "PlayerTemplate" then
								local p = matchRowToPlayer(row, byName, byId, byDisplay)
								if p and isActiveAllyRow(row, contName) then
									newAllies[p] = true
								end
							end
						end
					end
				end
			end
		end

		-- 2. Quet bang Crew (neu minh dang o trong Crew)
		local crewGui = mainGui:FindFirstChild("Crew")
		if crewGui then
			local inCrew = getNonEmptyCrewId(player) ~= nil
			if not inCrew then
				for _, d in ipairs(crewGui:GetDescendants()) do
					if d:IsA("TextButton") and d.Visible then
						local tl = tostring(d.Text or ""):lower()
						if tl:find("leave", 1, true) or tl:find("disband", 1, true) or tl:find("rời", 1, true) then
							inCrew = true
							break
						end
					end
				end
			end
			if inCrew then
				for _, sf in ipairs(crewGui:GetDescendants()) do
					if sf:IsA("ScrollingFrame") then
						for _, row in ipairs(sf:GetChildren()) do
							if row:IsA("Frame") or row:IsA("ImageLabel") or row:IsA("TextButton") then
								if row.Name ~= "Template" then
									local p = matchRowToPlayer(row, byName, byId, byDisplay)
									if p then newAllies[p] = true end
								end
							end
						end
					end
				end
			end
		end
	end)

	cachedAllies = newAllies
end

local function isTeammatePlayer(p)
	if not p or p == player then return false end
	-- 1. Cung phe Marines hoac cung Team (khac Pirates - vi Pirates van PvP nhau tru khi lien minh/cung Crew)
	if player.Team and p.Team and player.Team == p.Team and player.Team.Name ~= "Pirates" then
		return true
	end
	if not player.Team and not p.Team and not player.Neutral and not p.Neutral and player.TeamColor == p.TeamColor then
		return true
	end
	-- 2. Cung Crew (Data.CrewID)
	local myCrew = getNonEmptyCrewId(player)
	if myCrew then
		local theirCrew = getNonEmptyCrewId(p)
		if theirCrew and theirCrew == myCrew then
			return true
		end
	end
	-- 3. Lien minh (Allies UI / Crew UI / Attributes / Folder)
	if cachedAllies[p] then return true end
	if hasSharedAllyAttr(p) then return true end
	return false
end

local function isEnemyPlayer(p)
	if not p or p == player then return false end
	if PvP.skipTeam and isTeammatePlayer(p) then return false end
	if PvP.skipFriends and friendCache[p.UserId] == true then return false end
	local c = p.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	local h = c and c:FindFirstChildOfClass("Humanoid")
	return r ~= nil and h ~= nil and h.Health > 0
end

local function getAimCenter()
	local cam = workspace.CurrentCamera
	if cam and (PvP.fixedCenter or UIS.MouseBehavior == Enum.MouseBehavior.LockCenter or UIS.TouchEnabled) then
		local vp = cam.ViewportSize
		return Vector2.new(vp.X * 0.5, vp.Y * 0.5)
	end
	return UIS:GetMouseLocation()
end

-- Tim muc tieu trong vong FOV (gioi han <= PvP.maxDist stud; uu tien Nguoi choi truoc, khong co moi lay Quai)
-- Tra ve: bestChar, bestPart, bestName, bestSP, bestPred, allInFov
local function findSilentTarget()
	local cam = workspace.CurrentCamera
	if not cam then return nil end
	local hrp = getHRP()
	local myPos = hrp and hrp.Position or cam.CFrame.Position
	local center = getAimCenter()
	local allInFov = {}

	local function checkModel(m, name)
		local hp = pvpHitPart(m)
		local root = m:FindFirstChild("HumanoidRootPart") or hp
		if not hp or not root then return nil end
		local wd = (root.Position - myPos).Magnitude
		if wd > PvP.maxDist then return nil end
		local vel = Vector3.zero
		pcall(function() vel = root.AssemblyLinearVelocity end)
		local pred = hp.Position + vel * PvP.predict
		local sp = cam:WorldToViewportPoint(pred)
		-- Dung sp.Z > 0 (phia truoc mat phang cam) de bat ca dich dang nhay sat mep vong FOV lon
		if sp.Z <= 0 then return nil end
		local pt = Vector2.new(sp.X, sp.Y)
		local d = (pt - center).Magnitude
		if d <= PvP.fovRadius then
			table.insert(allInFov, { model = m, part = hp, name = name, pred = pred, sp = pt, d = d, wd = wd })
			return hp, pt, pred, d
		end
	end

	if PvP.targetName then
		local p = Players:FindFirstChild(PvP.targetName)
		if isEnemyPlayer(p) then
			local hp, pt, pred = checkModel(p.Character, p.Name)
			if hp then return p.Character, hp, p.Name, pt, pred, allInFov end
		end
	end

	local bestChar, bestPart, bestName, bestSP, bestPred
	local bestDist = PvP.fovRadius + 1

	for _, p in ipairs(Players:GetPlayers()) do
		if isEnemyPlayer(p) then
			local hp, pt, pred, d = checkModel(p.Character, p.Name)
			if hp and d < bestDist then
				bestDist, bestChar, bestPart, bestName, bestSP, bestPred = d, p.Character, hp, p.Name, pt, pred
			end
		end
	end

	if PvP.includeMobs and workspace:FindFirstChild("Enemies") then
		local mobBestDist = PvP.fovRadius + 1
		for _, m in ipairs(workspace.Enemies:GetChildren()) do
			local h = m:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 then
				local hp, pt, pred, d = checkModel(m, m.Name)
				if hp and not bestChar and d < mobBestDist then
					mobBestDist, bestChar, bestPart, bestName, bestSP, bestPred = d, m, hp, m.Name, pt, pred
				end
			end
		end
	end

	return bestChar, bestPart, bestName, bestSP, bestPred, allInFov
end

-- === SOLARA & MOBILE NATIVE SILENT AIM HOOKS (khong can xoay cam) ===
-- Dung bien Lua thuong `pvpAlive` (KHONG doc gui.Parent trong callback bi game LocalScript identity 2 goi!)
local pvpAlive = true
-- 1. Gun M1 + AimAssist noi bo: boc CombatController.AimAssist & mo rong AimAssistSettings
local AimAssistMod, origAimAssistGet
local AimAssistSettingsMod, origAASProfiles
task.spawn(function() pcall(function()
	local cc = RS:FindFirstChild("Controllers") and RS.Controllers:FindFirstChild("CombatController")
	local m = cc and cc:FindFirstChild("AimAssist")
	if m then
		AimAssistMod = require(m)
		if type(AimAssistMod) == "table" and type(AimAssistMod.getTargetInfo) == "function" then
			origAimAssistGet = getgenv().BanHubOrigAimAssist or AimAssistMod.getTargetInfo
			getgenv().BanHubOrigAimAssist = origAimAssistGet
			AimAssistMod.getTargetInfo = function(...)
				if pvpAlive and PvP.silentAim then
					local okF, _, part, name, sp, pred = pcall(findSilentTarget)
					if okF and part and part.Parent then
						local hrp = getHRP()
						local cam = workspace.CurrentCamera
						local refPos = hrp and hrp.Position or (cam and cam.CFrame.Position) or part.Position
						local sd = sp and (sp - getAimCenter()).Magnitude or 0
						if Silent.debug then
							print(("[B.an Debug] Gun AimAssist -> %s (%dm)"):format(tostring(name), math.floor((part.Position - refPos).Magnitude)))
						end
						return {
							Part = part,
							Position = pred or part.Position,
							ScreenDistance = sd,
							WorldDistance = (part.Position - refPos).Magnitude,
							Strength = 1,
							Score = 0,
						}
					end
				end
				return origAimAssistGet(...)
			end
			solaraAimAssistOK = true
		end
	end
end) end)

task.spawn(function() pcall(function()
	local mods = RS:FindFirstChild("Modules")
	local aas = mods and mods:FindFirstChild("AimAssistSettings")
	if aas then
		AimAssistSettingsMod = require(aas)
		if type(AimAssistSettingsMod) == "table" and type(AimAssistSettingsMod.Profiles) == "table" then
			origAASProfiles = getgenv().BanHubOrigAASProfiles
			if not origAASProfiles then
				origAASProfiles = {}
				for k, prof in pairs(AimAssistSettingsMod.Profiles) do
					if type(prof) == "table" then
						origAASProfiles[k] = {
							Enabled = prof.Enabled,
							MaxDistance = prof.MaxDistance,
							AssistRadiusPixels = prof.AssistRadiusPixels,
							InnerRadiusPixels = prof.InnerRadiusPixels,
						}
					end
				end
				getgenv().BanHubOrigAASProfiles = origAASProfiles
			end
		end
	end
end) end)

local function syncAimAssistProfiles(enable)
	if not AimAssistSettingsMod or not origAASProfiles then return end
	for k, orig in pairs(origAASProfiles) do
		local prof = AimAssistSettingsMod.Profiles[k]
		if type(prof) == "table" then
			if enable then
				prof.Enabled = true
				prof.MaxDistance = math.max(orig.MaxDistance or 600, PvP.maxDist)
				prof.AssistRadiusPixels = math.max(orig.AssistRadiusPixels or 40, PvP.fovRadius)
				prof.InnerRadiusPixels = math.max(orig.InnerRadiusPixels or 5, math.floor(PvP.fovRadius * 0.5))
			else
				prof.Enabled = orig.Enabled
				prof.MaxDistance = orig.MaxDistance
				prof.AssistRadiusPixels = orig.AssistRadiusPixels
				prof.InnerRadiusPixels = orig.InnerRadiusPixels
			end
		end
	end
end

-- 2. Chieu Z/X/C/V/F: boc TOAN DIEN ReplicatedStorage.Mouse (Hit, Target, UnitRay, Origin, X, Y)
local RSMouseMod, origMouseMT
local realMouseHit, realMouseTarget, realMouseX, realMouseY
task.spawn(function() pcall(function()
	local m = RS:FindFirstChild("Mouse")
	if m then
		RSMouseMod = require(m)
		if type(RSMouseMod) == "table" then
			origMouseMT = getgenv().BanHubOrigMouseMT or getmetatable(RSMouseMod)
			getgenv().BanHubOrigMouseMT = origMouseMT
			realMouseHit = rawget(RSMouseMod, "Hit") or CFrame.new()
			realMouseTarget = rawget(RSMouseMod, "Target")
			realMouseX = rawget(RSMouseMod, "X") or 0
			realMouseY = rawget(RSMouseMod, "Y") or 0
			rawset(RSMouseMod, "Hit", nil)
			rawset(RSMouseMod, "Target", nil)
			rawset(RSMouseMod, "X", nil)
			rawset(RSMouseMod, "Y", nil)
			setmetatable(RSMouseMod, {
				__index = function(self, k)
					if pvpAlive and PvP.silentAim then
						if k == "Hit" or k == "Target" or k == "UnitRay" or k == "Origin" or k == "X" or k == "Y" then
							local okF, _, part, name, sp, pred = pcall(findSilentTarget)
							if okF and part then
								local pos = pred or part.Position
								local cam = workspace.CurrentCamera
								local camPos = cam and cam.CFrame.Position or Silent.camPos
								if k == "Hit" then
									if Silent.debug and os.clock() - Silent.lastDbgSkill > 0.3 then
										Silent.lastDbgSkill = os.clock()
										print("[B.an Debug] Skill RS.Mouse.Hit ->", name)
									end
									return makeAimHitCF(pos, camPos)
								elseif k == "Target" then
									return part
								elseif k == "UnitRay" then
									local diff = pos - camPos
									if diff.Magnitude > 1e-3 then
										return Ray.new(camPos, diff.Unit)
									end
								elseif k == "Origin" then
									return safeLookAt(camPos, pos)
								elseif k == "X" and sp then
									return sp.X
								elseif k == "Y" and sp then
									return sp.Y - Silent.guiInsetY
								end
							end
						end
					end
					if k == "Hit" then return realMouseHit or CFrame.new()
					elseif k == "Target" then return realMouseTarget
					elseif k == "X" then return realMouseX or 0
					elseif k == "Y" then return realMouseY or 0
					end
					if origMouseMT and origMouseMT.__index then
						if type(origMouseMT.__index) == "function" then
							return origMouseMT.__index(self, k)
						elseif type(origMouseMT.__index) == "table" then
							return origMouseMT.__index[k]
						end
					end
					return nil
				end,
				__newindex = function(self, k, v)
					if k == "Hit" then realMouseHit = v; return
					elseif k == "Target" then realMouseTarget = v; return
					elseif k == "X" then realMouseX = v; return
					elseif k == "Y" then realMouseY = v; return
					end
					rawset(self, k, v)
				end,
			})
			solaraMouseOK = true
		end
	end
end) end)

-- Xoay rieng huong nhan vat (HumanoidRootPart) ve muc tieu, TUYET DOI KHONG xoay Camera
local function faceTargetNow(pos)
	if not PvP.faceTarget or not pos then return end
	local hrp = getHRP()
	if not hrp then return end
	local flat = Vector3.new(pos.X, hrp.Position.Y, pos.Z)
	if (flat - hrp.Position).Magnitude > 0.5 then
		hrp.CFrame = CFrame.lookAt(hrp.Position, flat)
	end
end

-- Flick con tro chuot an tren Solara (CHI chay khi ShiftLock TAT va khong giu chuot phai -> KHONG xoay cam!)
local savedFlickPos = nil
local restoreFlickId = 0
local function canZeroCamCursorFlick()
	if hookSupported or not PvP.cursorFlick then return false end
	if UIS.TouchEnabled then return false end
	if UIS.MouseBehavior == Enum.MouseBehavior.LockCenter then return false end
	if UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return false end
	return true
end

local function flickCursorToTarget(savePrev)
	if not canZeroCamCursorFlick() then return end
	local sp = Silent.targetSP
	local cam = workspace.CurrentCamera
	if not sp or not cam then return end
	local vp = cam.ViewportSize
	if sp.X < 2 or sp.X > vp.X - 2 or sp.Y < 2 or sp.Y > vp.Y - 2 then return end
	if savePrev and not savedFlickPos then
		savedFlickPos = UIS:GetMouseLocation()
	end
	pcall(function() VIM:SendMouseMoveEvent(sp.X, sp.Y, game) end)
end

local function scheduleFlickRestore()
	if not savedFlickPos then return end
	restoreFlickId += 1
	local myId = restoreFlickId
	local ret = savedFlickPos
	task.delay(0.08, function()
		if myId ~= restoreFlickId then return end
		if Silent.firing or Silent.holdingSkill then return end
		savedFlickPos = nil
		if canZeroCamCursorFlick() and ret then
			pcall(function() VIM:SendMouseMoveEvent(ret.X, ret.Y, game) end)
		end
	end)
end

local function onAttackOrSkillStart(isSkillOrGun)
	if not pvpAlive or not PvP.silentAim then return end
	local _, part, name, sp, pred = findSilentTarget()
	if part then
		Silent.targetPos = pred or part.Position
		Silent.targetPart = part
		Silent.targetName = name
		Silent.targetSP = sp
		-- Dong bo luon tool.MousePos truoc khi game gui Remote
		local c = player.Character
		local t = c and c:FindFirstChildOfClass("Tool")
		local mp = t and t:FindFirstChild("MousePos")
		if mp and mp:IsA("Vector3Value") then
			pcall(function() mp.Value = Silent.targetPos end)
		end
	end
	Silent.firing = true
	Silent.fireUntil = os.clock() + 0.9
	Silent.faceUntil = os.clock() + 0.28
	if Silent.targetPos then
		faceTargetNow(Silent.targetPos)
		if isSkillOrGun then
			flickCursorToTarget(true)
		end
	end
end

local function onAttackOrSkillEnd(isSkillOrGun)
	Silent.firing = false
	Silent.fireUntil = os.clock() + 0.45
	if Silent.targetPos and PvP.silentAim then
		faceTargetNow(Silent.targetPos)
		if isSkillOrGun then
			flickCursorToTarget(false)
			scheduleFlickRestore()
		end
	else
		scheduleFlickRestore()
	end
end

-- 3. Click / Tap M1 can chien (Melee / Sword / Blox Fruit): ai trong vong FOV (<= 75 stud) bam la dinh ngay
table.insert(PvP.conns, UIS.InputBegan:Connect(function(input, gpe)
	if gpe or not pvpAlive or not PvP.silentAim then return end
	local isClick = (input.UserInputType == Enum.UserInputType.MouseButton1)
	local isTouch = (input.UserInputType == Enum.UserInputType.Touch)
	if not isClick and not isTouch then return end

	local pos = input.Position
	local mp, ms = main.AbsolutePosition, main.AbsoluteSize
	local onHub = main.Visible and pos.X >= mp.X and pos.X <= mp.X + ms.X and pos.Y >= mp.Y and pos.Y <= mp.Y + ms.Y
	if onHub then return end
	local qp, qs = quickHudFrame.AbsolutePosition, quickHudFrame.AbsoluteSize
	if quickHudFrame.Visible and pos.X >= qp.X and pos.X <= qp.X + qs.X and pos.Y >= qp.Y and pos.Y <= qp.Y + qs.Y then
		return
	end
	for _, g in ipairs(player.PlayerGui:GetGuiObjectsAtPosition(pos.X, pos.Y)) do
		if g:IsA("GuiButton") and g.Visible then return end
	end

	if holdingGun() then
		onAttackOrSkillStart(true)
		return
	end
	if not holdingCombatTool() then return end

	if os.clock() - PvP.lastM1 < 0.16 then return end
	local _, _, _, _, _, allInFov = findSilentTarget()
	if not allInFov or #allInFov == 0 then return end

	local first, firstName, firstPred, others = nil, nil, nil, {}
	for _, item in ipairs(allInFov) do
		if item.part and item.wd <= 75 then
			if not first then
				first, firstName, firstPred = item.part, item.name, item.pred
			else
				table.insert(others, { item.model, item.part })
			end
		end
	end
	if first then
		PvP.lastM1 = os.clock()
		Silent.faceUntil = os.clock() + 0.22
		faceTargetNow(firstPred or first.Position)
		if Silent.debug then
			print(("[B.an Debug] M1 RegHit -> %s (+%d)"):format(tostring(firstName), #others))
		end
		RegAttack:FireServer(0.4)
		RegHit:FireServer(first, others)
	end
end))

-- 4. Bat nut chieu Mobile (PlayerGui.Main.Skills.*.Mobile) de tap chieu tren LDPlayer/Mobile cung kich hoat Silent Aim
local notifyOwnSkillInput
local disconnectAntiStunHealth
local hookedSkillBtns = setmetatable({}, { __mode = "k" })
local function hookMobileSkillButton(inst)
	if not inst:IsA("GuiButton") or hookedSkillBtns[inst] then return end
	if inst.Name ~= "Mobile" and inst.Name ~= "_Mobile" then return end
	hookedSkillBtns[inst] = true
	table.insert(PvP.conns, inst.InputBegan:Connect(function()
		if notifyOwnSkillInput then pcall(notifyOwnSkillInput, true, true) end
		onAttackOrSkillStart(true)
	end))
	table.insert(PvP.conns, inst.InputEnded:Connect(function()
		if notifyOwnSkillInput then pcall(notifyOwnSkillInput, false, true) end
		onAttackOrSkillEnd(true)
	end))
end
pcall(function()
	local pgMain = player:FindFirstChild("PlayerGui") and player.PlayerGui:FindFirstChild("Main")
	local skillsUI = pgMain and pgMain:FindFirstChild("Skills")
	if skillsUI then
		for _, d in ipairs(skillsUI:GetDescendants()) do hookMobileSkillButton(d) end
		table.insert(PvP.conns, skillsUI.DescendantAdded:Connect(hookMobileSkillButton))
	end
end)

-- Du phong tuy chon: chi chay neu nguoi dung tu bat "Ho tro Snap Cam khi Click" (mac dinh TAT de giu im cam)
local function fallbackSnapNow()
	local pos = Silent.targetPos
	local cam = workspace.CurrentCamera
	if not pos or not cam then return end
	if UIS.MouseBehavior == Enum.MouseBehavior.LockCenter then
		cam.CFrame = CFrame.lookAt(cam.CFrame.Position, pos)
	else
		local sp = cam:WorldToViewportPoint(pos)
		if sp.Z > 0 then
			VIM:SendMouseMoveEvent(sp.X, sp.Y, game)
		end
	end
end

-- Bat su kien Click + Z/X/C/V/F TRUOC game de kich hoat Silent Aim + MousePos + FaceTarget
-- Boc pcall toan bo & LUON tra ve Pass de KHONG BAO GIO nuot Click / Z / X / C / V / F
pcall(function() CAS:UnbindAction(PVP_ACTION_NAME) end)
pcall(function() CAS:UnbindAction("BanHubPvPSilentV2") end)
CAS:BindActionAtPriority(
	PVP_ACTION_NAME,
	function(_, state, inputObj)
		if not pvpAlive or not PvP.silentAim then
			return Enum.ContextActionResult.Pass
		end
		pcall(function()
			if UIS:GetFocusedTextBox() then return end
			local isSkillKey = inputObj and (
				inputObj.KeyCode == Enum.KeyCode.Z or inputObj.KeyCode == Enum.KeyCode.X
				or inputObj.KeyCode == Enum.KeyCode.C or inputObj.KeyCode == Enum.KeyCode.V
				or inputObj.KeyCode == Enum.KeyCode.F
			)
			local isGunClick = inputObj and inputObj.UserInputType == Enum.UserInputType.MouseButton1 and holdingGun()
			if state == Enum.UserInputState.Begin then
				onAttackOrSkillStart(isSkillKey or isGunClick)
				if PvP.fallbackSnap and Silent.targetPos then
					fallbackSnapNow()
				end
			elseif state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel then
				onAttackOrSkillEnd(isSkillKey or isGunClick)
				if PvP.fallbackSnap and state == Enum.UserInputState.End and Silent.targetPos then
					fallbackSnapNow()
				end
			end
		end)
		return Enum.ContextActionResult.Pass
	end,
	false,
	Enum.ContextActionPriority.High.Value + 500,
	Enum.UserInputType.MouseButton1,
	Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V, Enum.KeyCode.F
)

local function clearESPFor(p)
	local e = espMap[p]
	if not e then return end
	if e.bb then pcall(function() e.bb:Destroy() end) end
	if e.hl then pcall(function() e.hl:Destroy() end) end
	espMap[p] = nil
end

local function clearAllESP()
	for p in pairs(espMap) do clearESPFor(p) end
end

PvP.cleanup = function()
	pvpAlive = false
	PvP.silentAim = false
	PvP.flyFollow = false
	PvP.esp = false
	PvP.autoHaki = false
	if not isBusy() then pcall(setFloat, false) end
	Silent.enabled = false
	Silent.debug = false
	Silent.firing = false
	Silent.holdingSkill = false
	Silent.targetPos = nil
	Silent.targetPart = nil
	Silent.targetName = nil
	Silent.targetSP = nil
	syncAimAssistProfiles(false)
	if AimAssistMod and origAimAssistGet then
		pcall(function() AimAssistMod.getTargetInfo = origAimAssistGet end)
	end
	if RSMouseMod then
		pcall(function()
			setmetatable(RSMouseMod, origMouseMT)
			if realMouseHit ~= nil then rawset(RSMouseMod, "Hit", realMouseHit) end
			if realMouseTarget ~= nil then rawset(RSMouseMod, "Target", realMouseTarget) end
			if realMouseX ~= nil then rawset(RSMouseMod, "X", realMouseX) end
			if realMouseY ~= nil then rawset(RSMouseMod, "Y", realMouseY) end
		end)
	end
	pcall(function() CAS:UnbindAction(PVP_ACTION_NAME) end)
	pcall(function() fovGui:Destroy() end)
	clearAllESP()
	pcall(function()
		local c = player.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if h then
			h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
		end
	end)
	if disconnectAntiStunHealth then pcall(disconnectAntiStunHealth) end
	table.clear(cachedAllies)
	table.clear(friendCache)
	for _, c in ipairs(PvP.conns) do pcall(function() c:Disconnect() end) end
	table.clear(PvP.conns)
end

gui.Destroying:Connect(PvP.cleanup)

local onFlyTargetLeft
table.insert(PvP.conns, Players.PlayerRemoving:Connect(function(p)
	clearESPFor(p)
	if PvP.targetName == p.Name then PvP.targetName = nil end
	if PvP.flyTargetName == p.Name then
		PvP.flyTargetName = nil
		if onFlyTargetLeft then pcall(onFlyTargetLeft, p.Name) end
	end
end))

-- Cap nhat Silent Aim & vong FOV moi frame (KHONG xoay camera)
local curTargetChar, curTargetName
table.insert(PvP.conns, RunService.RenderStepped:Connect(function()
	if not pvpAlive then return end

	local cam = workspace.CurrentCamera
	local hrp = getHRP()
	Silent.enabled = PvP.silentAim
	Silent.mouse = player:GetMouse()
	Silent.cam = cam
	Silent.camPos = cam and cam.CFrame.Position or Vector3.zero
	Silent.hrpPos = hrp and hrp.Position or Silent.camPos
	Silent.char = player.Character
	local okIns, ins = pcall(function() return GuiService:GetGuiInset() end)
	if okIns and ins then Silent.guiInsetY = ins.Y end

	local tool = Silent.char and Silent.char:FindFirstChildOfClass("Tool")
	local holdingVal = tool and tool:FindFirstChild("Holding")
	Silent.holdingSkill = (holdingVal ~= nil and holdingVal:IsA("BoolValue") and holdingVal.Value == true)

	local char, part, name, sp, pred
	if PvP.silentAim then
		char, part, name, sp, pred = findSilentTarget()
	end
	curTargetChar, curTargetName = char, name

	if part then
		local aimPos = pred or part.Position
		Silent.targetPos = aimPos
		Silent.targetPart = part
		Silent.targetName = name
		Silent.targetSP = sp

		-- Dong bo MousePos cua Tool dang cam (Godhuman / Sword / Fruit / Gun)
		local mp = tool and tool:FindFirstChild("MousePos")
		if mp and mp:IsA("Vector3Value") then
			mp.Value = aimPos
		end

		-- Giu huong nhan vat xoay theo dich trong luc giu/tung chieu (khong dong den Camera)
		if Silent.firing or Silent.holdingSkill or os.clock() < Silent.faceUntil then
			faceTargetNow(aimPos)
			if Silent.holdingSkill then
				flickCursorToTarget(false)
			end
		end
	else
		Silent.targetPos = nil
		Silent.targetPart = nil
		Silent.targetName = nil
		Silent.targetSP = nil
	end

	quickHudFrame.Visible = PvP.quickHud

	local show = PvP.silentAim and PvP.showFov
	fovCircle.Visible = show
	if show then
		local c = getAimCenter()
		local diam = PvP.fovRadius * 2
		fovCircle.Position = UDim2.fromOffset(c.X, c.Y)
		fovCircle.Size = UDim2.fromOffset(diam, diam)
		fovStroke.Color = part and Color3.fromRGB(255, 110, 55) or Color3.fromRGB(255, 235, 65)
	end

	if show and sp and cam then
		local vp = cam.ViewportSize
		local vis = sp.X >= 0 and sp.X <= vp.X and sp.Y >= 0 and sp.Y <= vp.Y
		lockDot.Visible = vis
		lockTag.Visible = vis
		if vis then
			lockDot.Position = UDim2.fromOffset(sp.X, sp.Y)
			lockTag.Position = UDim2.fromOffset(sp.X, sp.Y + 12)
			local th = char and char:FindFirstChildOfClass("Humanoid")
			local hpPct = th and math.floor(th.Health / math.max(1, th.MaxHealth) * 100) or 0
			local dist = hrp and math.floor((part.Position - hrp.Position).Magnitude) or 0
			lockTag.Text = ("%s | %d%% | %dm"):format(tostring(name or "?"), hpPct, dist)
		end
	else
		lockDot.Visible = false
		lockTag.Visible = false
	end

	if PvP.silentAim and PvP.fallbackSnap and (Silent.firing or Silent.holdingSkill) and Silent.targetPos then
		fallbackSnapNow()
	end
end))

-- Chong choang PvP (CHI kich hoat khi bi NGUOI KHAC DANH / dong bang / ragdoll; tu dung chieu Z/X/C/V/F/M1/T/Y/Q giu nguyen 100% binh thuong!)
local HARD_ENEMY_CC_NAMES = { "Frozen", "Freeze", "Knocked", "Ragdoll", "InStun" }
local SOFT_STUN_NAMES = { "Stun", "Stunned", "Rooted", "Disabled", "NoMove", "CantMove" }
local lastNormalWS, lastNormalJP = 16, 50
local antiStunHumHooked = nil
local antiStunHealthConn = nil
local lastObservedHealth = 0
local lastEnemyHitAt = 0
local lastEnemyStunAt = 0
local lastSkillStartAt = 0
local ownSkillUntil = 0
local ownSkillBusyLock = false
local ownSkillBusyLockUntil = 0
local prevToolHolding = false
local prevSoftStunNum = 0
local prevHasSoftStun = false
local antiStunHeldKeys = {}

disconnectAntiStunHealth = function()
	if antiStunHealthConn then
		pcall(function() antiStunHealthConn:Disconnect() end)
		antiStunHealthConn = nil
	end
end

local function isSkillKeyCode(kc)
	return kc == Enum.KeyCode.Z or kc == Enum.KeyCode.X or kc == Enum.KeyCode.C
		or kc == Enum.KeyCode.V or kc == Enum.KeyCode.F
		or kc == Enum.KeyCode.T or kc == Enum.KeyCode.Y or kc == Enum.KeyCode.Q
end

local function readStunFlags(char, list)
	local active = false
	local maxNum = 0
	for _, vName in ipairs(list) do
		local obj = char:FindFirstChild(vName)
		if obj then
			if (obj:IsA("IntValue") or obj:IsA("NumberValue")) and obj.Value > 0 then
				active = true
				if obj.Value > maxNum then maxNum = obj.Value end
			elseif obj:IsA("BoolValue") and obj.Value == true then
				active = true
				if 1 > maxNum then maxNum = 1 end
			end
		end
		local attrC = char:GetAttribute(vName)
		if attrC == true then
			active = true
			if 1 > maxNum then maxNum = 1 end
		elseif type(attrC) == "number" and attrC > 0 then
			active = true
			if attrC > maxNum then maxNum = attrC end
		end
		local attrP = player:GetAttribute(vName)
		if attrP == true then
			active = true
			if 1 > maxNum then maxNum = 1 end
		elseif type(attrP) == "number" and attrP > 0 then
			active = true
			if attrP > maxNum then maxNum = attrP end
		end
	end
	return active, maxNum
end

local function clearStunFlags(char, list)
	local cleared = false
	for _, vName in ipairs(list) do
		local obj = char:FindFirstChild(vName)
		if obj then
			if (obj:IsA("IntValue") or obj:IsA("NumberValue")) and obj.Value > 0 then
				obj.Value = 0
				cleared = true
			elseif obj:IsA("BoolValue") and obj.Value == true then
				obj.Value = false
				cleared = true
			end
		end
		local attrC = char:GetAttribute(vName)
		if attrC == true or (type(attrC) == "number" and attrC > 0) then
			pcall(function() char:SetAttribute(vName, type(attrC) == "number" and 0 or false) end)
			cleared = true
		end
		local attrP = player:GetAttribute(vName)
		if attrP == true or (type(attrP) == "number" and attrP > 0) then
			pcall(function() player:SetAttribute(vName, type(attrP) == "number" and 0 or false) end)
			cleared = true
		end
	end
	return cleared
end

local function isEnemyTrapMover(ch)
	if ch.Name == "BanFloat" then return false end
	if not (ch:IsA("BodyVelocity") or ch:IsA("BodyPosition") or ch:IsA("BodyGyro")
		or ch:IsA("LinearVelocity") or ch:IsA("AlignPosition")) then
		return false
	end
	local nl = ch.Name:lower()
	return (nl:find("stun", 1, true) ~= nil) or (nl:find("knock", 1, true) ~= nil)
		or (nl:find("freeze", 1, true) ~= nil) or (nl:find("grab", 1, true) ~= nil)
		or (nl:find("pull", 1, true) ~= nil) or (nl:find("immobil", 1, true) ~= nil)
		or (nl:find("trap", 1, true) ~= nil)
end

local function isCurrentlyEnemyStunned()
	local char = player.Character
	if not char then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then return false end
	local st = hum:GetState()
	if st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then
		return true
	end
	local hasHard = readStunFlags(char, HARD_ENEMY_CC_NAMES)
	if hasHard then return true end
	local hasSoft = readStunFlags(char, SOFT_STUN_NAMES)
	if hasSoft and (os.clock() - lastEnemyHitAt <= 1.2) and not ownSkillBusyLock then
		return true
	end
	return false
end

local function hasNearbyAttacker(hrp)
	local myPos = hrp.Position
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then
			local tc = p.Character
			local tr = tc and tc:FindFirstChild("HumanoidRootPart")
			local th = tc and tc:FindFirstChildOfClass("Humanoid")
			if tr and th and th.Health > 0 and (tr.Position - myPos).Magnitude <= 220 then
				return true
			end
		end
	end
	local enemies = workspace:FindFirstChild("Enemies")
	if enemies then
		for _, m in ipairs(enemies:GetChildren()) do
			local tr = m:FindFirstChild("HumanoidRootPart")
			local th = m:FindFirstChildOfClass("Humanoid")
			if tr and th and th.Health > 0 and (tr.Position - myPos).Magnitude <= 160 then
				return true
			end
		end
	end
	return false
end

notifyOwnSkillInput = function(isBegin, isHoldSkill)
	local now = os.clock()
	if isBegin then
		-- Neu dang bi dich choang san thi KHONG chan chong stun khi nguoi choi spam phim de thoat
		if isCurrentlyEnemyStunned() then return end
		lastSkillStartAt = now
		ownSkillUntil = math.max(ownSkillUntil, now + (isHoldSkill and 1.6 or 0.55))
	else
		if not isCurrentlyEnemyStunned() and lastSkillStartAt >= lastEnemyHitAt then
			lastSkillStartAt = now
			ownSkillUntil = math.max(ownSkillUntil, now + (isHoldSkill and 1.4 or 0.35))
		end
	end
end

table.insert(PvP.conns, UIS.InputBegan:Connect(function(inp, gpe)
	if gpe or not pvpAlive or not inp then return end
	if isSkillKeyCode(inp.KeyCode) then
		if isCurrentlyEnemyStunned() then return end
		local now = os.clock()
		local isDash = (inp.KeyCode == Enum.KeyCode.Q)
		antiStunHeldKeys[inp.KeyCode] = true
		lastSkillStartAt = now
		ownSkillUntil = math.max(ownSkillUntil, now + (isDash and 0.65 or 1.6))
	elseif inp.UserInputType == Enum.UserInputType.MouseButton1 and holdingCombatTool() then
		-- Chi danh dau M1 la chieu cua minh khi KHONG dang dinh combo/stun tu dich
		if isCurrentlyEnemyStunned() or (os.clock() - lastEnemyHitAt <= 0.6) then return end
		local now = os.clock()
		lastSkillStartAt = now
		ownSkillUntil = math.max(ownSkillUntil, now + 0.45)
	end
end))

table.insert(PvP.conns, UIS.InputEnded:Connect(function(inp)
	if not pvpAlive or not inp then return end
	if isSkillKeyCode(inp.KeyCode) and antiStunHeldKeys[inp.KeyCode] then
		antiStunHeldKeys[inp.KeyCode] = nil
		if not isCurrentlyEnemyStunned() then
			local now = os.clock()
			local isDash = (inp.KeyCode == Enum.KeyCode.Q)
			lastSkillStartAt = now
			ownSkillUntil = math.max(ownSkillUntil, now + (isDash and 0.4 or 1.4))
		end
	end
end))

local function setAntiStunHumanoidStates(hum, enableAnti)
	if not hum then return end
	pcall(function()
		hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, not enableAnti)
		hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, not enableAnti)
	end)
end

table.insert(PvP.conns, RunService.Heartbeat:Connect(function()
	if not pvpAlive or not PvP.antiStun then return end
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum or hum.Health <= 0 then return end

	if antiStunHumHooked ~= hum then
		antiStunHumHooked = hum
		lastObservedHealth = hum.Health
		ownSkillBusyLock = false
		prevToolHolding = false
		prevSoftStunNum = 0
		prevHasSoftStun = false
		table.clear(antiStunHeldKeys)
		setAntiStunHumanoidStates(hum, true)
		disconnectAntiStunHealth()
		antiStunHealthConn = hum.HealthChanged:Connect(function(newHp)
			if not pvpAlive then
				disconnectAntiStunHealth()
				return
			end
			if newHp > 0 and newHp < lastObservedHealth - 0.1 then
				local okSt, curSt = pcall(function() return hum:GetState() end)
				if not okSt or curSt ~= Enum.HumanoidStateType.Swimming then
					lastEnemyHitAt = os.clock()
				end
			end
			lastObservedHealth = newHp
		end)
	end

	local now = os.clock()
	if hum.Health < lastObservedHealth - 0.1 then
		if hum:GetState() ~= Enum.HumanoidStateType.Swimming then
			lastEnemyHitAt = now
		end
	end
	lastObservedHealth = hum.Health

	-- Luu toc do binh thuong khi khong bi choang / khong ngoi thuyen
	if hum.SeatPart == nil then
		if hum.WalkSpeed >= 16 and hum.WalkSpeed <= 120 then
			lastNormalWS = hum.WalkSpeed
		end
		if hum.UseJumpPower and hum.JumpPower >= 45 and hum.JumpPower <= 200 then
			lastNormalJP = hum.JumpPower
		end
	end

	local farmBusy = isBusy()
	if farmBusy then return end

	local tool = char:FindFirstChildOfClass("Tool")
	local holdingVal = tool and tool:FindFirstChild("Holding")
	local toolHolding = (holdingVal ~= nil and holdingVal:IsA("BoolValue") and holdingVal.Value == true)
	local busyVal = char:FindFirstChild("Busy")
	local isBusyFlag = (busyVal ~= nil and busyVal:IsA("BoolValue") and busyVal.Value == true)

	-- 1. CHI DOC (tuyet doi CHUA xoa) trang thai Stun / Freeze / Ragdoll / Enemy Trap
	local hasHardAttr = readStunFlags(char, HARD_ENEMY_CC_NAMES)
	local hasSoftStun, curSoftNum = readStunFlags(char, SOFT_STUN_NAMES)
	local st = hum:GetState()
	local isRagdolled = (st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown)
	local hasTrapMover = false
	for _, ch in ipairs(hrp:GetChildren()) do
		if isEnemyTrapMover(ch) then
			hasTrapMover = true
			break
		end
	end
	local hasHardEnemyCC = hasHardAttr or isRagdolled or hasTrapMover

	-- 2. Xac dinh nguoi choi co dang tu dung chieu cua minh khong
	if toolHolding and not prevToolHolding then
		lastSkillStartAt = now
		ownSkillUntil = math.max(ownSkillUntil, now + 1.4)
	end
	prevToolHolding = toolHolding

	local holdingKeyNow = (next(antiStunHeldKeys) ~= nil) or toolHolding or Silent.holdingSkill
	local skillInputWindow = holdingKeyNow or (now < ownSkillUntil)

	-- Neu dang trong luc tung chieu cua minh va game bat Busy -> giu nguyen den khi chieu xong (Busy=false, toi da 6s)
	if isBusyFlag then
		if skillInputWindow and not ownSkillBusyLock and lastSkillStartAt >= lastEnemyHitAt then
			ownSkillBusyLock = true
			ownSkillBusyLockUntil = now + 6.0
		end
		if ownSkillBusyLock and now >= ownSkillBusyLockUntil then
			ownSkillBusyLock = false
		end
	else
		if ownSkillBusyLock then
			ownSkillBusyLock = false
			ownSkillUntil = math.min(ownSkillUntil, now + 0.12)
		end
	end

	local ownCasting = holdingKeyNow or (now < ownSkillUntil) or ownSkillBusyLock
	local recentlyHitByEnemy = (now - lastEnemyHitAt) <= 1.6
	local hitAfterSkillStart = (lastEnemyHitAt > lastSkillStartAt + 0.08) and recentlyHitByEnemy
	local stunJustSpiked = (curSoftNum > prevSoftStunNum) or (hasSoftStun and not prevHasSoftStun)

	prevSoftStunNum = curSoftNum
	prevHasSoftStun = hasSoftStun

	-- 3. CHI kich hoat Anti-Stun khi thuc su bi NGUOI KHAC DANH / DONG BANG / RAGDOLL
	--    Khi tu dung chieu -> KHONG cham vao Stun, Busy, Anchored, WalkSpeed, PlatformStand, BodyMover!
	local shouldClearEnemyStun = false
	if ownCasting then
		if hasHardEnemyCC then
			shouldClearEnemyStun = true
		elseif hitAfterSkillStart and not holdingKeyNow and hasSoftStun and stunJustSpiked then
			shouldClearEnemyStun = true
		end
	else
		if hasHardEnemyCC then
			shouldClearEnemyStun = true
		elseif recentlyHitByEnemy and (hasSoftStun or isBusyFlag or hrp.Anchored or hum.PlatformStand or (hum.SeatPart == nil and hum.WalkSpeed < 16)) then
			shouldClearEnemyStun = true
		elseif hasSoftStun and hasNearbyAttacker(hrp) then
			shouldClearEnemyStun = true
		end
	end

	if shouldClearEnemyStun then
		lastEnemyStunAt = now
		ownSkillBusyLock = false
		ownSkillUntil = 0
	end

	local recentlyClearedEnemyStun = shouldClearEnemyStun or ((now - lastEnemyStunAt < 0.2) and not ownCasting and lastEnemyHitAt >= lastSkillStartAt)
	if not recentlyClearedEnemyStun then
		return
	end

	-- 4. Giai co Stun / Freeze / Root tu dich
	clearStunFlags(char, HARD_ENEMY_CC_NAMES)
	clearStunFlags(char, SOFT_STUN_NAMES)
	prevSoftStunNum = 0
	prevHasSoftStun = false

	-- 5. Go Busy / Ragdoll / PlatformStand sau khi bi dich choang
	if isBusyFlag and busyVal then
		busyVal.Value = false
	end
	if hum.PlatformStand then
		hum.PlatformStand = false
	end
	if hum.Sit and hum.SeatPart == nil then
		hum.Sit = false
	end
	if not hum.AutoRotate then
		hum.AutoRotate = true
	end
	if isRagdolled or st == Enum.HumanoidStateType.PlatformStanding then
		pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
	end

	-- 6. Khoi phuc WalkSpeed / JumpPower bi khoa ve 0 do choang cua dich
	if hum.SeatPart == nil then
		if hum.WalkSpeed < 16 then
			hum.WalkSpeed = math.max(16, lastNormalWS)
		end
		if hum.UseJumpPower then
			if hum.JumpPower < 40 then
				hum.JumpPower = math.max(50, lastNormalJP)
			end
		elseif hum.JumpHeight < 5 then
			hum.JumpHeight = 7.2
		end
	end

	-- 7. Giai neo (Anchored) khi dinh chieu dong bang / troi cua dich
	if hrp.Anchored then
		hrp.Anchored = false
	end
	for _, pName in ipairs({ "UpperTorso", "LowerTorso", "Torso", "Head" }) do
		local bp = char:FindFirstChild(pName)
		if bp and bp:IsA("BasePart") and bp.Anchored then
			bp.Anchored = false
		end
	end

	-- 8. Go BodyMover troi/day lui cua dich (bo qua BanFloat va tuyet doi khong pha hold-skill cua minh)
	for _, ch in ipairs(hrp:GetChildren()) do
		if isEnemyTrapMover(ch) then
			pcall(function() ch:Destroy() end)
		end
	end
end))

-- Bay theo NGUOI CHOI CHI DINH (chi bay dung nguoi ban chon, khong bay nham nguoi khac; ho tro ca dong doi/ban be/dich)
local flyOrbitAngle = 0
local flyLastPos = nil
local flyPauseUntil = 0
local flyPortalCooldown = 0
local flyActiveTargetName = nil
local flyStatusText = nil
local flyWasActive = false

local function getSpecifiedFlyTarget()
	if not PvP.flyTargetName or PvP.flyTargetName == "" then
		return nil, "Chua chon nguoi!"
	end
	local tp = Players:FindFirstChild(PvP.flyTargetName)
	if not tp then
		return nil, "Da roi server"
	end
	local tc = tp.Character
	local tr = tc and tc:FindFirstChild("HumanoidRootPart")
	local th = tc and tc:FindFirstChildOfClass("Humanoid")
	if not tr or not th or th.Health <= 0 then
		return nil, "Cho " .. tp.Name .. " hoi sinh..."
	end
	return tp, nil
end

table.insert(PvP.conns, RunService.Heartbeat:Connect(function(dt)
	if not pvpAlive then return end
	if not PvP.flyFollow or isBusy() then
		if flyWasActive then
			flyWasActive = false
			flyLastPos = nil
			flyActiveTargetName = nil
			flyStatusText = nil
			if not isBusy() then pcall(setFloat, false) end
		end
		return
	end

	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum or hum.Health <= 0 then
		flyLastPos = nil
		flyActiveTargetName = nil
		return
	end

	local targetPlr, waitReason = getSpecifiedFlyTarget()
	if not targetPlr or not targetPlr.Character then
		flyActiveTargetName = nil
		flyStatusText = waitReason
		flyLastPos = nil
		-- Neu nguoi chi dinh dang hoi sinh -> giu lo lung cho; neu chua chon/da roi -> tat float
		if waitReason == "Chua chon nguoi!" or waitReason == "Da roi server" then
			if flyWasActive then
				flyWasActive = false
				if not isBusy() then pcall(setFloat, false) end
			end
		else
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		return
	end

	local tRoot = targetPlr.Character:FindFirstChild("HumanoidRootPart")
	if not tRoot then return end

	flyWasActive = true
	flyActiveTargetName = targetPlr.Name
	flyStatusText = nil
	setFloat(true)

	-- Tu di cong dich chuyen khi nguoi chi dinh o khu vuc dac biet (Underwater City / Upper Yard / Cursed Ship)
	local from, tPos = hrp.Position, tRoot.Position
	if os.clock() > flyPortalCooldown then
		local portalPos = nil
		if SEA == 1 then
			if tPos.X > 50000 and from.X < 50000 then portalPos = Vector3.new(61163.85, 11.68, 1819.78)
			elseif tPos.X < 50000 and from.X > 50000 then portalPos = Vector3.new(3864.68, 6.73, -1926.21)
			elseif tPos.Y > 4000 and from.Y < 4000 then portalPos = Vector3.new(-7894.62, 5547.14, -380.29)
			elseif tPos.Y < 4000 and from.Y > 4000 then portalPos = Vector3.new(-4607.82, 872.54, -1667.56)
			end
		elseif SEA == 2 then
			if tPos.Z > 25000 and from.Z < 25000 then portalPos = Vector3.new(923.21, 126.98, 32852.83)
			elseif tPos.Z < 25000 and from.Z > 25000 then portalPos = Vector3.new(-6508.56, 89.03, -132.84)
			end
		end
		if portalPos then
			flyPortalCooldown = os.clock() + 3
			flyLastPos = nil
			task.spawn(function() pcall(function() CommF:InvokeServer("requestEntrance", portalPos) end) end)
			return
		end
	end

	-- Chong keo nguoc (rubberband): neu server giat nguoc > 32 stud, nghi 0.3s roi bay tiep
	if os.clock() < flyPauseUntil then
		flyLastPos = hrp.Position
		hrp.AssemblyLinearVelocity = Vector3.zero
		return
	end
	if flyLastPos and (hrp.Position - flyLastPos).Magnitude > 32 then
		flyPauseUntil = os.clock() + 0.3
		flyLastPos = hrp.Position
		return
	end

	local stepDt = math.min(dt or (1 / 60), 1 / 30)
	local flatDist = Vector3.new(tPos.X - hrp.Position.X, 0, tPos.Z - hrp.Position.Z).Magnitude

	local desiredPos
	if flatDist > 160 then
		-- Bay cao vuot dia hinh khi nguoi chi dinh o xa (> 160 stud)
		local cruiseY = math.max(tPos.Y + 45, 110)
		desiredPos = Vector3.new(tPos.X, cruiseY, tPos.Z)
	else
		local mode = PvP.followMode
		if mode == "Sau lung (8m)" then
			local back = -tRoot.CFrame.LookVector
			desiredPos = tPos + back * 8 + Vector3.new(0, 3, 0)
		elseif mode == "Xoay quanh (14m)" then
			flyOrbitAngle = (flyOrbitAngle + stepDt * 2.8) % (math.pi * 2)
			desiredPos = tPos + Vector3.new(math.cos(flyOrbitAngle) * 14, 6, math.sin(flyOrbitAngle) * 14)
		elseif mode == "Ap sat (+4)" then
			local back = -tRoot.CFrame.LookVector
			desiredPos = tPos + back * 3 + Vector3.new(0, 4, 0)
		else
			-- Mac dinh: Tren dau (+12)
			desiredPos = tPos + Vector3.new(0, 12, 0)
		end
	end

	local diff = desiredPos - hrp.Position
	local dist = diff.Magnitude
	local spd = math.clamp(tonumber(PvP.flySpeed) or 280, 120, 400)
	local newPos = (dist <= 1.2) and desiredPos or (hrp.Position + diff.Unit * math.min(dist, spd * stepDt))

	-- Giu huong nhan vat quay ve phia nguoi chi dinh
	local lookTarget = Vector3.new(tPos.X, newPos.Y, tPos.Z)
	if (lookTarget - newPos).Magnitude > 0.5 then
		hrp.CFrame = CFrame.lookAt(newPos, lookTarget)
	else
		hrp.CFrame = CFrame.new(newPos)
	end
	hrp.AssemblyLinearVelocity = Vector3.zero
	flyLastPos = newPos
end))

-- Khung ESP Haki Quan Sat (Ken V2)
local function makeKenESP(p)
	local bb = Instance.new("BillboardGui")
	bb.Name = "KenESP_" .. p.Name
	bb.Size = UDim2.fromOffset(190, 48)
	bb.StudsOffset = Vector3.new(0, 4.2, 0)
	bb.AlwaysOnTop = true
	bb.MaxDistance = 10000
	bb.Parent = espFolder

	local nameLbl = Instance.new("TextLabel")
	nameLbl.Size = UDim2.new(1, 0, 0, 16)
	nameLbl.BackgroundTransparency = 1
	nameLbl.TextStrokeTransparency = 0.25
	nameLbl.TextSize = 13
	setFont(nameLbl, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
	nameLbl.Parent = bb

	local hpBg = Instance.new("Frame")
	hpBg.Position = UDim2.new(0.1, 0, 0, 18)
	hpBg.Size = UDim2.new(0.8, 0, 0, 5)
	hpBg.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
	hpBg.BackgroundTransparency = 0.2
	hpBg.BorderSizePixel = 0
	hpBg.Parent = bb
	corner(hpBg, 3)

	local hpFill = Instance.new("Frame")
	hpFill.Size = UDim2.fromScale(1, 1)
	hpFill.BackgroundColor3 = Color3.fromRGB(80, 255, 140)
	hpFill.BorderSizePixel = 0
	hpFill.Parent = hpBg
	corner(hpFill, 3)

	local infoLbl = Instance.new("TextLabel")
	infoLbl.Position = UDim2.fromOffset(0, 25)
	infoLbl.Size = UDim2.new(1, 0, 0, 18)
	infoLbl.BackgroundTransparency = 1
	infoLbl.TextStrokeTransparency = 0.25
	infoLbl.TextSize = 12
	infoLbl.TextColor3 = Color3.fromRGB(220, 240, 255)
	setFont(infoLbl, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.Gotham)
	infoLbl.Parent = bb

	local hl = Instance.new("Highlight")
	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	hl.FillTransparency = 0.72
	hl.OutlineTransparency = 0.05
	hl.Parent = espFolder

	return { bb = bb, nameLbl = nameLbl, infoLbl = infoLbl, hpFill = hpFill, hl = hl }
end

-- Cap nhat ESP + Auto Haki + thong tin trang thai
local pvpInfoLabel
task.spawn(function()
	local lastHaki = 0
	local lastAllyRefresh = 0
	while pvpAlive do
		if os.clock() - lastAllyRefresh >= 0.8 then
			lastAllyRefresh = os.clock()
			refreshAllyCache()
		end
		local hrp = getHRP()
		local modeTag = hookSupported and "[Full Hook]"
			or ((solaraAimAssistOK or solaraMouseOK) and "[Fixed-Cam Native]" or "[Basic]")

		if pvpInfoLabel then
			local flyTag = PvP.flyFollow and (" | Bay: " .. (flyActiveTargetName or flyStatusText or "Chua chon nguoi!")) or ""
			if curTargetChar and curTargetChar.Parent and hrp then
				local th = curTargetChar:FindFirstChildOfClass("Humanoid")
				local tr = curTargetChar:FindFirstChild("HumanoidRootPart")
				local hpPct = th and math.floor(th.Health / math.max(1, th.MaxHealth) * 100) or 0
				local dist = tr and math.floor((tr.Position - hrp.Position).Magnitude) or 0
				pvpInfoLabel.Text = ("%s Khoa: %s | HP %d%% | %dm%s"):format(modeTag, curTargetName or "?", hpPct, dist, flyTag)
			else
				pvpInfoLabel.Text = (PvP.silentAim
					and (modeTag .. " Chua co muc tieu trong vong FOV")
					or (modeTag .. " Silent Aim: Dang tat (Bam AIM ON de bat nhanh)")) .. flyTag
			end
		end

		if PvP.esp and hrp then
			for _, p in ipairs(Players:GetPlayers()) do
				if isEnemyPlayer(p) then
					local c = p.Character
					local r = c:FindFirstChild("HumanoidRootPart")
					local h = c:FindFirstChildOfClass("Humanoid")
					local e = espMap[p] or makeKenESP(p)
					espMap[p] = e

					local isTgt = (c == curTargetChar)
					local dist = math.floor((r.Position - hrp.Position).Magnitude)
					local ratio = math.clamp(h.Health / math.max(1, h.MaxHealth), 0, 1)
					local hpPct = math.floor(ratio * 100)
					local lv, fruit, held = "", "", ""
					pcall(function()
						if p.Data:FindFirstChild("Level") then lv = " Lv." .. tostring(p.Data.Level.Value) end
						local df = p.Data:FindFirstChild("DevilFruit") and p.Data.DevilFruit.Value
						if df and df ~= "" then fruit = df:gsub("%-.*", "") end
					end)
					local tool = c:FindFirstChildOfClass("Tool")
					if tool then held = tool.Name end

					local extra = {}
					if fruit ~= "" then table.insert(extra, fruit) end
					if held ~= "" and held ~= fruit then table.insert(extra, held) end
					local tag = #extra > 0 and (" | " .. table.concat(extra, " / ")) or ""

					e.bb.Adornee = r
					e.hl.Adornee = c
					e.nameLbl.Text = p.Name .. lv
					e.infoLbl.Text = ("%d%% | %dm%s"):format(hpPct, dist, tag)
					e.hpFill.Size = UDim2.fromScale(ratio, 1)
					e.hpFill.BackgroundColor3 = ratio > 0.5 and Color3.fromRGB(80, 255, 140)
						or (ratio > 0.25 and Color3.fromRGB(255, 210, 60) or Color3.fromRGB(255, 70, 70))

					local col = isTgt and Color3.fromRGB(255, 110, 60) or Color3.fromRGB(110, 225, 255)
					e.nameLbl.TextColor3 = col
					e.hl.FillColor = col
					e.hl.OutlineColor = isTgt and Color3.fromRGB(255, 220, 120) or Color3.fromRGB(210, 245, 255)
				else
					clearESPFor(p)
				end
			end
		elseif next(espMap) then
			clearAllESP()
		end

		if PvP.autoHaki and os.clock() - lastHaki > 2.5 then
			lastHaki = os.clock()
			buso()
			if CommE then
				pcall(function() CommE:FireServer("Ken", true) end)
			end
		end

		task.wait(0.15)
	end
end)

-- ---- GUI cho tab PvP ----
pvpInfoLabel = Instance.new("TextLabel")
pvpInfoLabel.Size = UDim2.new(1, 0, 0, 36)
pvpInfoLabel.BackgroundColor3 = C.card
pvpInfoLabel.BorderSizePixel = 0
setFont(pvpInfoLabel, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
pvpInfoLabel.TextSize = 14
pvpInfoLabel.TextWrapped = true
pvpInfoLabel.TextXAlignment = Enum.TextXAlignment.Left
pvpInfoLabel.TextColor3 = C.cyan
pvpInfoLabel.Text = "Silent Aim: Dang tat"
pvpInfoLabel.Parent = pvpPage
corner(pvpInfoLabel, 7)
addStroke(pvpInfoLabel, C.border, 1, 0.3)
local pvpPad = Instance.new("UIPadding")
pvpPad.PaddingLeft = UDim.new(0, 12)
pvpPad.PaddingRight = UDim.new(0, 10)
pvpPad.Parent = pvpInfoLabel

makeSection("Silent Aim (De im Cam 1 goc van trung)", pvpPage)
local silentToggleCtrl
local function setSilentAimState(on, fromToggle)
	PvP.silentAim = on
	Silent.enabled = on
	syncAimAssistProfiles(on)
	if not on then
		Silent.targetPos = nil
		Silent.targetPart = nil
		Silent.targetName = nil
		Silent.targetSP = nil
		Silent.firing = false
	end
	refreshQuickAimStyle()
	if not fromToggle and silentToggleCtrl then
		silentToggleCtrl.Set(on, true)
	end
end

silentToggleCtrl = makeToggle(pvpPage, "Silent Aim (De im Cam - Click/Chieu tu trung)", false, function(on)
	setSilentAimState(on, true)
end)

if PvP._bindQuickAim then
	PvP._bindQuickAim(function()
		setSilentAimState(not PvP.silentAim, false)
	end)
end

makeToggle(pvpPage, "Khong aim Dong doi / Lien minh / Cung Crew", PvP.skipTeam, function(on)
	PvP.skipTeam = on
	saveSettings()
	if on then
		task.spawn(refreshAllyCache)
		if PvP.targetName then
			local tp = Players:FindFirstChild(PvP.targetName)
			if tp and isTeammatePlayer(tp) then PvP.targetName = nil end
		end
	end
end)

makeToggle(pvpPage, "Khong aim Ban be (Roblox Friends)", PvP.skipFriends, function(on)
	PvP.skipFriends = on
	saveSettings()
	if on then task.spawn(refreshAllyCache) end
end)

makeToggle(pvpPage, "Chong choang khi bi danh (Anti-Stun, dung chieu bth)", PvP.antiStun, function(on)
	PvP.antiStun = on
	saveSettings()
	local c = player.Character
	local h = c and c:FindFirstChildOfClass("Humanoid")
	if h then setAntiStunHumanoidStates(h, on) end
end)

local flyFollowToggleCtrl
local flyTargetBtn
local flyPickerFrame
local rebuildFlyPicker

local function setFlyFollowState(on, fromToggle)
	PvP.flyFollow = on
	if not on then
		flyLastPos = nil
		flyActiveTargetName = nil
		flyStatusText = nil
		if not isBusy() then pcall(setFloat, false) end
	elseif not PvP.flyTargetName and flyPickerFrame and rebuildFlyPicker then
		-- Neu chua chon nguoi nao -> tu mo danh sach de chon ngay
		rebuildFlyPicker()
		flyPickerFrame.Visible = true
	end
	refreshQuickFlyStyle()
	if not fromToggle and flyFollowToggleCtrl then
		flyFollowToggleCtrl.Set(on, true)
	end
end

onFlyTargetLeft = function()
	if flyTargetBtn then flyTargetBtn.Text = "Chon nguoi bay theo: Chua chon (bam mo danh sach)" end
	if PvP.flyFollow then setFlyFollowState(false, false) end
end

flyFollowToggleCtrl = makeToggle(pvpPage, "Bay theo nguoi chi dinh (chi bay dung nguoi da chon)", false, function(on)
	setFlyFollowState(on, true)
end)

if PvP._bindQuickFly then
	PvP._bindQuickFly(function()
		setFlyFollowState(not PvP.flyFollow, false)
	end)
end

-- Nut mo danh sach chon chinh xac 1 nguoi choi trong server (gom ca dich, ban be, dong doi)
flyTargetBtn = makeButton("Chon nguoi bay theo: Chua chon (bam mo danh sach)", pvpPage)

flyPickerFrame = Instance.new("ScrollingFrame")
flyPickerFrame.Name = "FlyPlayerPicker"
flyPickerFrame.Size = UDim2.new(1, 0, 0, 148)
flyPickerFrame.BackgroundColor3 = Color3.fromRGB(18, 20, 30)
flyPickerFrame.BorderSizePixel = 0
flyPickerFrame.ScrollBarThickness = 3
flyPickerFrame.ScrollBarImageColor3 = C.cyan
flyPickerFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
flyPickerFrame.CanvasSize = UDim2.new()
flyPickerFrame.Visible = false
flyPickerFrame.Parent = pvpPage
corner(flyPickerFrame, 7)
addStroke(flyPickerFrame, C.cyan, 1, 0.45)

local fpPad = Instance.new("UIPadding")
fpPad.PaddingTop = UDim.new(0, 6)
fpPad.PaddingBottom = UDim.new(0, 6)
fpPad.PaddingLeft = UDim.new(0, 6)
fpPad.PaddingRight = UDim.new(0, 8)
fpPad.Parent = flyPickerFrame

local fpList = Instance.new("UIListLayout")
fpList.Padding = UDim.new(0, 4)
fpList.SortOrder = Enum.SortOrder.LayoutOrder
fpList.Parent = flyPickerFrame

rebuildFlyPicker = function()
	for _, ch in ipairs(flyPickerFrame:GetChildren()) do
		if ch:IsA("TextButton") or ch:IsA("TextLabel") then ch:Destroy() end
	end
	local myHrp = getHRP()
	local entries = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then
			local pr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
			local dist = (myHrp and pr) and math.floor((pr.Position - myHrp.Position).Magnitude) or 99999
			table.insert(entries, { plr = p, dist = dist })
		end
	end
	table.sort(entries, function(a, b) return a.dist < b.dist end)

	local function addPickRow(text, order, bgCol, txtCol, onPick)
		local rb = Instance.new("TextButton")
		rb.Size = UDim2.new(1, 0, 0, 28)
		rb.BackgroundColor3 = bgCol
		rb.BorderSizePixel = 0
		rb.AutoButtonColor = false
		rb.LayoutOrder = order
		rb.Text = text
		rb.TextSize = 13
		rb.TextColor3 = txtCol
		rb.TextXAlignment = Enum.TextXAlignment.Left
		setFont(rb, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
		rb.Parent = flyPickerFrame
		corner(rb, 5)
		local p = Instance.new("UIPadding")
		p.PaddingLeft = UDim.new(0, 10)
		p.PaddingRight = UDim.new(0, 8)
		p.Parent = rb
		rb.MouseButton1Click:Connect(onPick)
	end

	addPickRow("[X] Bo chon nguoi bay theo (tat)", 0, Color3.fromRGB(48, 24, 28), Color3.fromRGB(255, 160, 160), function()
		PvP.flyTargetName = nil
		flyTargetBtn.Text = "Chon nguoi bay theo: Chua chon (bam mo danh sach)"
		flyPickerFrame.Visible = false
		if PvP.flyFollow then setFlyFollowState(false, false) end
	end)

	if #entries == 0 then
		addPickRow("Khong co nguoi choi nao khac trong server", 1, C.card, C.sub, function()
			flyPickerFrame.Visible = false
		end)
		return
	end

	for idx, item in ipairs(entries) do
		local p = item.plr
		local selected = (PvP.flyTargetName == p.Name)
		local allyTag = isTeammatePlayer(p) and " [Dong doi]" or ""
		local distTag = (item.dist < 99999) and (" | " .. item.dist .. "m") or ""
		local disp = (p.DisplayName and p.DisplayName ~= "" and p.DisplayName ~= p.Name)
			and (p.DisplayName .. " (@" .. p.Name .. ")") or p.Name
		local label = (selected and "✓ " or "") .. disp .. allyTag .. distTag
		local bgCol = selected and Color3.fromRGB(20, 56, 72) or C.btn
		local txtCol = selected and Color3.fromRGB(130, 245, 255) or C.text
		addPickRow(label, idx, bgCol, txtCol, function()
			PvP.flyTargetName = p.Name
			flyTargetBtn.Text = "Nguoi bay theo: " .. disp
			flyPickerFrame.Visible = false
		end)
	end
end

flyTargetBtn.MouseButton1Click:Connect(function()
	if flyPickerFrame.Visible then
		flyPickerFrame.Visible = false
	else
		rebuildFlyPicker()
		flyPickerFrame.Visible = true
	end
end)

local flyRow = makeRow2(pvpPage)
local FOLLOW_MODES = { "Tren dau (+12)", "Sau lung (8m)", "Xoay quanh (14m)", "Ap sat (+4)" }
local followModeBtn = makeButton("Vi tri bay: " .. PvP.followMode, flyRow)
followModeBtn.MouseButton1Click:Connect(function()
	local i = table.find(FOLLOW_MODES, PvP.followMode) or 0
	PvP.followMode = FOLLOW_MODES[i % #FOLLOW_MODES + 1]
	followModeBtn.Text = "Vi tri bay: " .. PvP.followMode
	saveSettings()
end)

local FLY_SPEEDS = { 180, 240, 280, 320, 360 }
local flySpeedBtn = makeButton("Toc do bay: " .. PvP.flySpeed, flyRow)
flySpeedBtn.MouseButton1Click:Connect(function()
	local i = table.find(FLY_SPEEDS, PvP.flySpeed) or 0
	PvP.flySpeed = FLY_SPEEDS[i % #FLY_SPEEDS + 1]
	flySpeedBtn.Text = "Toc do bay: " .. PvP.flySpeed
	saveSettings()
end)

makeToggle(pvpPage, "Co dinh vong FOV giua man hinh (De im Cam)", PvP.fixedCenter, function(on)
	PvP.fixedCenter = on
end)

makeToggle(pvpPage, "Tu xoay huong Nhan vat khi tung chieu (Khong xoay Cam)", PvP.faceTarget, function(on)
	PvP.faceTarget = on
end)

makeToggle(pvpPage, "Aim chuot an khi tung chieu (Executor khong Hook)", PvP.cursorFlick, function(on)
	PvP.cursorFlick = on
end)

makeToggle(pvpPage, "Khoa ca quai (bat san de test)", PvP.includeMobs, function(on)
	PvP.includeMobs = on
end)

makeToggle(pvpPage, "Hien vong tron FOV vang", PvP.showFov, function(on)
	PvP.showFov = on
end)

makeToggle(pvpPage, "Hien nut noi MENU + AIM ON (goc trai)", PvP.quickHud, function(on)
	PvP.quickHud = on
	quickHudFrame.Visible = on
	if not main.Visible then
		reopenBtn.Visible = not on
	end
end)

makeToggle(pvpPage, "Ho tro Snap Cam khi Click (chi bat neu can xoay cam)", PvP.fallbackSnap, function(on)
	PvP.fallbackSnap = on
end)

makeSection("Cau hinh Muc tieu & FOV", pvpPage)
local targetBtn = makeButton("Chon muc tieu: Trong FOV", pvpPage)
targetBtn.MouseButton1Click:Connect(function()
	local list = { false }
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player
			and not (PvP.skipTeam and isTeammatePlayer(p))
			and not (PvP.skipFriends and friendCache[p.UserId] == true) then
			table.insert(list, p.Name)
		end
	end
	local curIdx = 1
	if PvP.targetName then
		for i = 2, #list do if list[i] == PvP.targetName then curIdx = i break end end
	end
	local nxt = list[curIdx % #list + 1]
	PvP.targetName = nxt or nil
	targetBtn.Text = "Chon muc tieu: " .. (PvP.targetName or "Trong FOV")
end)

local pvpRow = makeRow2(pvpPage)
local FOV_SIZES = { 220, 360, 520, 700, 950, 1400 }
local fovBtn = makeButton("Ban kinh FOV: " .. PvP.fovRadius, pvpRow)
fovBtn.MouseButton1Click:Connect(function()
	local i = table.find(FOV_SIZES, PvP.fovRadius) or 0
	PvP.fovRadius = FOV_SIZES[i % #FOV_SIZES + 1]
	fovBtn.Text = "Ban kinh FOV: " .. PvP.fovRadius
	if PvP.silentAim then syncAimAssistProfiles(true) end
end)

local PREDICTS = { 0, 0.06, 0.10, 0.14, 0.20 }
local predictBtn = makeButton("Predict: " .. PvP.predict, pvpRow)
predictBtn.MouseButton1Click:Connect(function()
	local i = table.find(PREDICTS, PvP.predict) or 0
	PvP.predict = PREDICTS[i % #PREDICTS + 1]
	predictBtn.Text = "Predict: " .. PvP.predict
end)

makeSection("ESP & Haki", pvpPage)
makeToggle(pvpPage, "ESP Haki Quan Sat (xuyen tuong, HP, Trai)", false, function(on)
	PvP.esp = on
	if not on then clearAllESP() end
end)

makeToggle(pvpPage, "Auto bat Haki (Vu trang + Quan sat)", false, function(on)
	PvP.autoHaki = on
end)

makeToggle(pvpPage, "Debug F9 (in Remote khi ban/tung chieu)", false, function(on)
	Silent.debug = on
end)

makeStatusLabel(pvpPage)
end) if not _ok then warn("[B.an hub] PvP:", _err) end end

-- ================= HOME DASHBOARD + REDEEM CODES =================
do local _ok, _err = pcall(function()
local homeInfo = Instance.new("TextLabel")
homeInfo.Size = UDim2.new(1, 0, 0, 108)
homeInfo.BackgroundColor3 = C.card
homeInfo.BorderSizePixel = 0
setFont(homeInfo, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
homeInfo.TextSize = 14
homeInfo.TextWrapped = true
homeInfo.TextXAlignment = Enum.TextXAlignment.Left
homeInfo.TextYAlignment = Enum.TextYAlignment.Top
homeInfo.TextColor3 = C.text
homeInfo.Text = "Dang tai thong tin nhan vat..."
homeInfo.Parent = homePage
corner(homeInfo, 7)
addStroke(homeInfo, C.border, 1, 0.25)
local hiPad = Instance.new("UIPadding")
hiPad.PaddingLeft = UDim.new(0, 12)
hiPad.PaddingRight = UDim.new(0, 10)
hiPad.PaddingTop = UDim.new(0, 8)
hiPad.Parent = homeInfo

task.spawn(function()
	while gui.Parent do
		local lv, beli, frags, bounty, df = 0, 0, 0, 0, "Khong"
		pcall(function()
			lv = player.Data.Level.Value
			beli = player.Data.Beli.Value
			frags = player.Data.Fragments.Value
			df = player.Data.DevilFruit.Value
			if df == "" then df = "Khong" end
			local ls = player:FindFirstChild("leaderstats")
			local bh = ls and ls:FindFirstChild("Bounty/Honor")
			if bh then bounty = bh.Value end
		end)
		local cap = player:GetAttribute("LevelCap") or math.max(2800, lv)
		local ss = ExtraFarm.secretState
		homeInfo.Text = ("Sea: %s | PlaceId: %d\nLevel: %d / Cap: %d (Bi mat Sea 1: %d/%d)\nBeli: $%d | Fragments: %d\nTrai: %s | Bounty: %d | Server: %d nguoi"):format(
			SEA_NAME, game.PlaceId, lv, cap, ss.done, ss.total, beli, frags, df, bounty, #Players:GetPlayers()
		)
		task.wait(1.5)
	end
end)

makeSection("Dich chuyen Sea nhanh", homePage)
local homeSeaRow = makeRow2(homePage)
if SEA ~= 1 then
	local hb1 = makeButton("Ve Sea 1 (First Sea)", homeSeaRow)
	hb1.MouseButton1Click:Connect(function() travelSea(1) end)
end
if SEA ~= 2 then
	local hb2 = makeButton("Sang Sea 2 (Second Sea)", homeSeaRow)
	hb2.MouseButton1Click:Connect(function() travelSea(2) end)
end
if SEA ~= 3 then
	local hb3 = makeButton("Sang Sea 3 (Third Sea)", homeSeaRow)
	hb3.MouseButton1Click:Connect(function() travelSea(3) end)
end

makeSection("Doi Melee Nhanh (1-Click)", homePage)
local QUICK_MELEES = {
	{ name = "Godhuman", args = { "BuyGodhuman" } },
	{ name = "Sanguine Art", args = { "BuySanguineArt" } },
	{ name = "Sharkman Karate", args = { "BuySharkmanKarate" }, alt = { "BuySharkmanKarate", true } },
	{ name = "Electric Claw", args = { "BuyElectricClaw" } },
	{ name = "Dragon Talon", args = { "BuyDragonTalon" }, alt = { "BuyDragonTalon", true } },
	{ name = "Death Step", args = { "BuyDeathStep" } },
	{ name = "Superhuman", args = { "BuySuperhuman" } },
	{ name = "Dragon Breath", args = { "BlackbeardReward", "DragonClaw", "2" } },
	{ name = "Water Kung Fu", args = { "BuyFishmanKarate" } },
	{ name = "Electric", args = { "BuyElectro" } },
	{ name = "Dark Step", args = { "BuyBlackLeg" } },
}
ExtraFarm.QUICK_MELEES = QUICK_MELEES
function ExtraFarm.switchMelee(st)
	if type(st) == "string" then
		for _, item in ipairs(QUICK_MELEES) do
			if item.name == st then st = item break end
		end
	end
	if type(st) ~= "table" then return end
	local ch = player.Character
	local curHeld = ch and ch:FindFirstChildOfClass("Tool")
	local wasHoldingMelee = curHeld and curHeld.ToolTip == "Melee"
	if (ch and ch:FindFirstChild(st.name)) or player.Backpack:FindFirstChild(st.name) then
		equip("Melee")
		setStatus("Dang dung san Melee: " .. st.name)
		return
	end
	setStatus("Dang doi Melee sang " .. st.name .. "...")
	task.spawn(function()
		local ok1, res = pcall(function() return CommF:InvokeServer(table.unpack(st.args)) end)
		task.wait(0.2)
		local got = (player.Character and player.Character:FindFirstChild(st.name)) or player.Backpack:FindFirstChild(st.name)
		if not got and st.alt then
			local ok2, res2 = pcall(function() return CommF:InvokeServer(table.unpack(st.alt)) end)
			if ok2 and res2 ~= nil then res = res2 end
			task.wait(0.2)
			got = (player.Character and player.Character:FindFirstChild(st.name)) or player.Backpack:FindFirstChild(st.name)
		end
		if got then
			if wasHoldingMelee then equip("Melee") end
			setStatus("Da doi Melee -> " .. st.name .. "!")
		else
			setStatus("Doi " .. st.name .. " -> " .. tostring(ok1 and res or "chua mo khoa / thieu dieu kien"))
		end
	end)
end

local function buildQuickMeleeGrid(targetPage)
	for i = 1, #QUICK_MELEES, 2 do
		local r = makeRow2(targetPage)
		for j = i, math.min(i + 1, #QUICK_MELEES) do
			local st = QUICK_MELEES[j]
			local b = makeButton(st.name, r)
			b.MouseButton1Click:Connect(function()
				ExtraFarm.switchMelee(st)
			end)
		end
	end
end
ExtraFarm._buildQuickMeleeGrid = buildQuickMeleeGrid
buildQuickMeleeGrid(homePage)

makeSection("Tien ich Server & Code", homePage)
local BLOX_CODES = {
	"KITT_RESET", "Sub2CaptainMaui", "kittgaming", "Sub2Fer999", "Enyu_is_Pro",
	"Magicbus", "JCWK", "Starcodeheo", "Bluxxy", "fudd10_v2", "SUB2GAMERROBOT_EXP1",
	"Sub2NoobMaster123", "Sub2UncleKizaru", "Sub2Daigrock", "Axiore", "TantaiGaming",
	"StrawHatMaine", "Sub2OfficialNoobie", "Fudd10", "Bignews", "TheGreatAce",
	"SUB2GAMERROBOT_RESET1", "SUB2NOOBMASTER123", "ADMINHACKED", "ADMINDARES",
	"FRUITCONCEPTS", "KRAZYDARES", "TRIPLEABUSE", "SEATROLLING", "24NOADMIN",
	"REWARDFUN", "NEWTROLL", "SECRET_ADMIN", "CHANDLER", "EARN_FRUITS", "FIGHT4FRUIT",
	"NOEXPLOITER", "NOOB2ADMIN", "CODESLIDE", "ADMINFIGHT", "GIFTING_HOURS",
}
local redeemBtn = makeButton("Redeem Tat Ca Code x2 EXP / Reset", homePage)
redeemBtn.MouseButton1Click:Connect(function()
	task.spawn(function()
		local rem = RS:FindFirstChild("Remotes") and RS.Remotes:FindFirstChild("Redeem")
		if not rem then setStatus("Khong tim thay Remote Redeem!") return end
		setStatus("Dang nhap " .. #BLOX_CODES .. " code...")
		local okCnt = 0
		for _, code in ipairs(BLOX_CODES) do
			local okR, res = pcall(function() return rem:InvokeServer(code) end)
			if okR and tostring(res):lower():find("success") then okCnt += 1 end
			task.wait(0.15)
		end
		setStatus("Da thu het " .. #BLOX_CODES .. " code (thanh cong moi: " .. okCnt .. ")")
	end)
end)

local homeSrvRow = makeRow2(homePage)
local rejoinBtn = makeButton("Rejoin Server", homeSrvRow)
rejoinBtn.MouseButton1Click:Connect(function()
	saveSettings()
	ExtraFarm.clearQueue()
	ExtraFarm.queueReload()
	TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
end)

local hopBtnHome = makeButton("Hop Server it nguoi", homeSrvRow)
hopBtnHome.MouseButton1Click:Connect(function() task.spawn(hopNow) end)
makeStatusLabel(homePage)
end) if not _ok then warn("[B.an hub] Home:", _err) end end

-- ================= AUTO STATS (TAB STATS) =================
local StatsCfg = {
	Melee = false, Defense = false, Sword = false, Gun = false, ["Demon Fruit"] = false,
	pointsPerTick = 5,
}
;(function()
local statsInfoLbl = Instance.new("TextLabel")
statsInfoLbl.Size = UDim2.new(1, 0, 0, 56)
statsInfoLbl.BackgroundColor3 = C.card
statsInfoLbl.BorderSizePixel = 0
setFont(statsInfoLbl, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
statsInfoLbl.TextSize = 14
statsInfoLbl.TextWrapped = true
statsInfoLbl.TextXAlignment = Enum.TextXAlignment.Left
statsInfoLbl.TextColor3 = C.text
statsInfoLbl.Text = "Diem chua cong: ..."
statsInfoLbl.Parent = statsPage
corner(statsInfoLbl, 7)
addStroke(statsInfoLbl, C.border, 1, 0.25)
local stPad = Instance.new("UIPadding")
stPad.PaddingLeft = UDim.new(0, 12)
stPad.PaddingRight = UDim.new(0, 10)
stPad.Parent = statsInfoLbl

makeSection("Tu dong cong chi so", statsPage)
local STAT_PTS = { 1, 5, 10, 25, 100 }
local statPtBtn = makeButton("So diem cong moi lan: " .. StatsCfg.pointsPerTick, statsPage)
statPtBtn.MouseButton1Click:Connect(function()
	local i = table.find(STAT_PTS, StatsCfg.pointsPerTick) or 2
	StatsCfg.pointsPerTick = STAT_PTS[i % #STAT_PTS + 1]
	statPtBtn.Text = "So diem cong moi lan: " .. StatsCfg.pointsPerTick
end)

makeToggle(statsPage, "Auto Cong Melee", false, function(on) StatsCfg.Melee = on end)
makeToggle(statsPage, "Auto Cong Defense", false, function(on) StatsCfg.Defense = on end)
makeToggle(statsPage, "Auto Cong Sword", false, function(on) StatsCfg.Sword = on end)
makeToggle(statsPage, "Auto Cong Gun", false, function(on) StatsCfg.Gun = on end)
makeToggle(statsPage, "Auto Cong Blox Fruit", false, function(on) StatsCfg["Demon Fruit"] = on end)

task.spawn(function()
	while gui.Parent do
		local pts = 0
		pcall(function()
			pts = player.Data.Points.Value
			local st = player.Data.Stats
			statsInfoLbl.Text = ("Diem chua cong: %d\nMelee: %d | Def: %d | Sword: %d | Gun: %d | Fruit: %d"):format(
				pts,
				st.Melee.Level.Value, st.Defense.Level.Value, st.Sword.Level.Value,
				st.Gun.Level.Value, st["Demon Fruit"].Level.Value
			)
		end)
		if pts > 0 then
			local amount = math.min(pts, StatsCfg.pointsPerTick)
			for _, key in ipairs({ "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }) do
				if StatsCfg[key] then
					pcall(function() CommF:InvokeServer("AddPoint", key, amount) end)
					task.wait(0.15)
				end
			end
		end
		task.wait(0.8)
	end
end)
end)()

-- ================= FRUIT / SHOP / WORLD ESP (TAB FRUIT / SHOP) =================
local FruitCfg = {
	autoRandom = false,
	autoStore = false,
	espFruit = false,
	espChest = false,
	espBoss = false,
	espFlower = false,
	farmGacha = true,
	farmStore = true,
	farmHop = true,
	farmEvents = true,
	antiPvP = true,
	autoPrep = true,
	autoSea2 = false,
	dupMode = "Giu trai hiem / Bo trai cui",
	hopDelay = 12,
}
local clearWorldESP
do local _ok, _err = pcall(function()
local FRUIT_DIR = "banhub_fruits"
local SAFE_FUSER = player.Name:gsub("[^%w_%-]", "_")
local STOCK_FILE = FRUIT_DIR .. "/stock_" .. SAFE_FUSER .. ".json"
local VISITED_FILE = FRUIT_DIR .. "/visited.json"
local REPORT_FILE = FRUIT_DIR .. "/BAO_CAO_KHO_TRAI.txt"

local HIGH_VALUE_FRUITS = {
	["Dragon"] = true, ["Kitsune"] = true, ["Yeti"] = true, ["Gas"] = true,
	["Leopard"] = true, ["Tiger"] = true, ["T-Rex"] = true, ["Dough"] = true,
	["Mammoth"] = true, ["Spirit"] = true, ["Venom"] = true, ["Control"] = true,
	["Shadow"] = true, ["Gravity"] = true, ["Blizzard"] = true, ["Portal"] = true,
	["Buddha"] = true, ["Rumble"] = true, ["Lightning"] = true, ["Sound"] = true,
	["Pain"] = true, ["Phoenix"] = true, ["Love"] = true, ["Spider"] = true,
	["Creation"] = true, ["Eagle"] = true,
}

local function ensureFruitDir()
	pcall(function()
		if isfolder and makefolder and not isfolder(FRUIT_DIR) then makefolder(FRUIT_DIR) end
	end)
end
ensureFruitDir()

local function fReadJson(path)
	if not (isfile and readfile and isfile(path)) then return nil end
	local ok, d = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
	return (ok and type(d) == "table") and d or nil
end
local function fWriteJson(path, tbl)
	ensureFruitDir()
	pcall(function() if writefile then writefile(path, HttpService:JSONEncode(tbl)) end end)
end

local function isFruitTool(t)
	if not (t and t:IsA("Tool")) then return false end
	if t.Name:find(" Fruit$") then return true end
	local orig = t:GetAttribute("OriginalName")
	return type(orig) == "string" and orig:find("%-") ~= nil and t:FindFirstChild("Fruit") ~= nil
end

local function storeOneFruit(t)
	if not isFruitTool(t) then return false end
	local orig = t:GetAttribute("OriginalName")
	local base = t.Name:gsub(" Fruit$", "")
	local fullKey = base .. "-" .. base
	if type(orig) == "string" and orig ~= "" then
		pcall(function() CommF:InvokeServer("StoreFruit", orig, t) end)
	end
	if t.Parent then
		pcall(function() CommF:InvokeServer("StoreFruit", fullKey, t) end)
	end
	return t.Parent == nil
end

local function storeAllFruits()
	local stored = 0
	for _, container in ipairs({ player.Backpack, player.Character }) do
		if container then
			for _, t in ipairs(container:GetChildren()) do
				if isFruitTool(t) then
					if storeOneFruit(t) then stored += 1 end
					task.wait(0.25)
				end
			end
		end
	end
	return stored
end

-- Doc kho trai cua acc nay & tong hop kho trai tat ca cua so trong workspace/banhub_fruits/
local fruitStockLbl
local function refreshFruitStock()
	local myFruits, myRares, totalCnt, rareCnt = {}, {}, 0, 0
	local okI, list = pcall(function() return CommF:InvokeServer("getInventory") end)
	if okI and type(list) == "table" then
		for _, v in ipairs(list) do
			if type(v) == "table" and v.Type == "Blox Fruit" and v.Name then
				local short = v.Name:gsub("%-.*", "")
				local cnt = tonumber(v.Count) or 1
				myFruits[short] = (myFruits[short] or 0) + cnt
				totalCnt += cnt
				if HIGH_VALUE_FRUITS[short] then
					myRares[short] = (myRares[short] or 0) + cnt
					rareCnt += cnt
				end
			end
		end
	end
	local lv, beli = 0, 0
	pcall(function() lv = player.Data.Level.Value beli = player.Data.Beli.Value end)
	fWriteJson(STOCK_FILE, {
		user = player.Name, sea = SEA, level = lv, beli = beli,
		total = totalCnt, rareCount = rareCnt,
		rares = myRares, all = myFruits, ts = os.time(),
	})

	-- Tong hop tat ca acc trong thu muc banhub_fruits
	local accCnt, allTotal, allRare = 0, 0, 0
	local aggRares = {}
	local reportLines = { "=== BAO CAO KHO TRAI B.AN HUB (" .. os.date("%Y-%m-%d %H:%M") .. ") ===" }
	local okL, files = pcall(function() return listfiles and listfiles(FRUIT_DIR) or {} end)
	if okL and type(files) == "table" then
		table.sort(files)
		for _, f in ipairs(files) do
			if tostring(f):match("stock_[^/\\]+%.json$") then
				local d = fReadJson(f)
				if d and d.user then
					accCnt += 1
					allTotal += tonumber(d.total) or 0
					allRare += tonumber(d.rareCount) or 0
					local rList = {}
					for name, c in pairs(d.rares or {}) do
						aggRares[name] = (aggRares[name] or 0) + (tonumber(c) or 1)
						table.insert(rList, name .. " x" .. tostring(c))
					end
					table.sort(rList)
					table.insert(reportLines, ("- %s (S%d Lv.%d | $%d): Tong %d trai | Hiem: %s"):format(
						d.user, tonumber(d.sea) or 1, tonumber(d.level) or 0, tonumber(d.beli) or 0,
						tonumber(d.total) or 0, #rList > 0 and table.concat(rList, ", ") or "Khong"
					))
				end
			end
		end
	end
	local topRares = {}
	for name, c in pairs(aggRares) do table.insert(topRares, name .. " x" .. c) end
	table.sort(topRares)
	table.insert(reportLines, 2, ("Tong %d acc | Tong kho: %d trai | Trai Hiem/Mythical/Legendary (%d): %s"):format(
		accCnt, allTotal, allRare, #topRares > 0 and table.concat(topRares, ", ") or "Chua co"
	))
	local reportTxt = table.concat(reportLines, "\n")
	pcall(function() if writefile then writefile(REPORT_FILE, reportTxt) end end)

	if fruitStockLbl then
		local myRareList = {}
		for name, c in pairs(myRares) do table.insert(myRareList, name .. " x" .. c) end
		table.sort(myRareList)
		fruitStockLbl.Text = ("Acc nay: %d trai (%d hiem: %s)\nTong %d acc: %d trai | Hiem (%d): %s"):format(
			totalCnt, rareCnt, #myRareList > 0 and table.concat(myRareList, ", "):sub(1, 55) or "Chua co",
			accCnt, allTotal, allRare, #topRares > 0 and table.concat(topRares, ", "):sub(1, 80) or "Chua co"
		)
	end
	return reportTxt
end

-- Hop server tranh trung voi cac cua so khac (luu visited.json 15 phut)
local function markVisitedServer(jid)
	local vis = fReadJson(VISITED_FILE) or {}
	local now = os.time()
	for id, ts in pairs(vis) do
		if now - (tonumber(ts) or 0) > 900 then vis[id] = nil end
	end
	vis[jid] = now
	fWriteJson(VISITED_FILE, vis)
	return vis
end

local function hopFreshFruitServer()
	if Hop.busy then return end
	Hop.busy = true
	local vis = markVisitedServer(game.JobId)
	setStatus("Farm Trai: dang tim server moi (tranh trung acc khac)...")
	local chosen
	local cursor = ""
	for _ = 1, 3 do
		local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true%s"):format(
			game.PlaceId, cursor ~= "" and ("&cursor=" .. cursor) or ""
		)
		local reqOk, res = ExtraFarm.httpRequest({ Url = url, Method = "GET" })
		if not reqOk or not res or res.StatusCode ~= 200 then break end
		local decoded = HttpService:JSONDecode(res.Body)
		local data = decoded and decoded.data or {}
		local cands = {}
		for _, s in ipairs(data) do
			if s.id and s.id ~= game.JobId and not vis[s.id]
				and s.playing and s.maxPlayers and s.playing < (s.maxPlayers - 1) then
				table.insert(cands, s)
			end
		end
		if #cands > 0 then
			chosen = cands[math.random(1, math.min(#cands, 12))]
			break
		end
		cursor = decoded and decoded.nextPageCursor or ""
		if cursor == "" then break end
	end
	if not chosen then
		Hop.busy = false
		setStatus("Farm Trai: khong tim thay server moi, thu lai sau...")
		task.wait(8)
		return
	end
	markVisitedServer(chosen.id)
	setStatus(("Farm Trai: Hop server moi (%d/%d nguoi)..."):format(chosen.playing, chosen.maxPlayers))
	saveSettings()
	ExtraFarm.clearQueue()
	ExtraFarm.queueReload()
	local okT = pcall(function() RS:WaitForChild("__ServerBrowser"):InvokeServer("teleport", chosen.id) end)
	if not okT then
		pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, chosen.id, player) end)
	end
	task.wait(10)
	Hop.busy = false
end

-- Kiem tra cac trai dang cam trong Backpack/Character (chua cat vao ruong)
local function getHeldFruits()
	local list = {}
	for _, cont in ipairs({ player.Backpack, player.Character }) do
		if cont then
			for _, t in ipairs(cont:GetChildren()) do
				if isFruitTool(t) then
					local base = t.Name:gsub(" Fruit$", "")
					table.insert(list, { tool = t, base = base, isRare = HIGH_VALUE_FRUITS[base] == true })
				end
			end
		end
	end
	return list
end

local function nearestEnemyPlayerDist(hrp)
	local best = math.huge
	if not hrp then return best end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character then
			local r = p.Character:FindFirstChild("HumanoidRootPart")
			local h = p.Character:FindFirstChildOfClass("Humanoid")
			if r and h and h.Health > 0 then
				local d = (r.Position - hrp.Position).Magnitude
				if d < best then best = d end
			end
		end
	end
	return best
end

local function getSafeZonePos()
	if SEA == 1 then return Vector3.new(-655.0, 260.0, 1575.0) -- tren cao Middle Town
	elseif SEA == 2 then return Vector3.new(-380.0, 75.0, 298.0) -- Safe Zone Cafe
	else return Vector3.new(-12550.0, 338.0, -7480.0) -- Safe Zone Mansion
	end
end

-- Tu dong cat NGAY LAP TUC trong tich tac khi vua nhat/roll duoc trai (chong bi giet mat trai)
local function hookInstantStore(cont)
	if not cont then return end
	cont.ChildAdded:Connect(function(ch)
		if (ExtraFarm.fruitFarm or FruitCfg.autoStore or ExtraFarm.autoStore) and isFruitTool(ch) then
			task.defer(function() storeOneFruit(ch) end)
		end
	end)
end
hookInstantStore(player:FindFirstChild("Backpack"))
hookInstantStore(player.Character)
player.CharacterAdded:Connect(function(c)
	task.wait(0.5)
	hookInstantStore(c)
	hookInstantStore(player:FindFirstChild("Backpack"))
end)

-- Vong xu ly Che do Farm Trai & Gacha (dung chung cho ca Farm Trai lan Auto Random le)
local GACHA_CD_FILE = FRUIT_DIR .. "/gacha_" .. SAFE_FUSER .. ".json"
local fruitServerEntered = os.clock()
local lastFruitGacha = 0
local lastStockSync = 0
local gachaCooldownEpoch = 0
do
	local cd = fReadJson(GACHA_CD_FILE)
	if cd and tonumber(cd.untilEpoch) then gachaCooldownEpoch = tonumber(cd.untilEpoch) end
end
local function setGachaCooldown(sec)
	gachaCooldownEpoch = os.time() + sec
	fWriteJson(GACHA_CD_FILE, { untilEpoch = gachaCooldownEpoch, ts = os.time() })
end
local function isGachaOnCooldown()
	return os.time() < gachaCooldownEpoch
end
local function isCooldownText(str)
	local s = tostring(str or ""):lower()
	return s:find("wait") ~= nil or s:find("minute") ~= nil or s:find("hour") ~= nil
		or s:find("come back") ~= nil or s:find("cooldown") ~= nil
		or s:find("doi") ~= nil or s:find("đợi") ~= nil or s:find("chờ") ~= nil
		or s:find("phut") ~= nil or s:find("phút") ~= nil or s:find("gio") ~= nil or s:find("giờ") ~= nil
		or s:find("quay lai") ~= nil or s:find("quay lại") ~= nil or s:find("lai sau") ~= nil or s:find("lại sau") ~= nil
end

local function closeGachaSpinner()
	pcall(function()
		local ui = RS:FindFirstChild("Controllers") and RS.Controllers:FindFirstChild("UI")
		local spMod = ui and ui:FindFirstChild("Spinner")
		if spMod then
			local sp = require(spMod)
			if type(sp) == "table" and type(sp.Close) == "function" and (type(sp.IsOpen) ~= "function" or sp:IsOpen()) then
				sp:Close()
			end
		end
		local gwMod = ui and ui:FindFirstChild("GachaWindow")
		if gwMod then
			local gw = require(gwMod)
			if type(gw) == "table" and type(gw.Close) == "function" and (type(gw.IsOpen) ~= "function" or gw:IsOpen()) then
				gw:Close(true)
			end
		end
		local locksMod = RS:FindFirstChild("Controllers") and RS.Controllers:FindFirstChild("Locks")
		if locksMod then
			local locks = require(locksMod)
			if type(locks) == "table" then
				if locks.SpinnerLock and type(locks.SpinnerLock.Unlock) == "function" then locks.SpinnerLock:Unlock() end
				if locks.GachaWindowLock and type(locks.GachaWindowLock.Unlock) == "function" then locks.GachaWindowLock:Unlock() end
			end
		end
	end)
	pcall(function()
		local pg = player:FindFirstChild("PlayerGui")
		local sw = pg and pg:FindFirstChild("SpinnerWindow")
		if sw and sw:IsA("ScreenGui") then sw.Enabled = false end
	end)
end

local function scheduleCloseGachaSpinner()
	task.spawn(function()
		-- Cho SpinnerWindow bat len sau khi server gui RE/SpinGacha roi tu dong tat sach (mo khoa SpinnerLock + xoa mo man hinh)
		for i = 1, 16 do
			task.wait(0.5)
			local isOpen = false
			pcall(function()
				local pg = player:FindFirstChild("PlayerGui")
				local sw = pg and pg:FindFirstChild("SpinnerWindow")
				if sw and sw:IsA("ScreenGui") and sw.Enabled then isOpen = true end
			end)
			if isOpen or i == 4 then
				closeGachaSpinner()
			end
		end
	end)
end

local function tryRollGacha(shouldStore, verbose)
	local lv, beli = 1, 0
	pcall(function() lv = player.Data.Level.Value beli = player.Data.Beli.Value end)
	local gachaCost = 25000 + math.max(0, lv - 1) * 150
	if lv < 50 then
		if verbose then setStatus(("Gacha: can Lv 50 (hien tai Lv.%d)"):format(lv)) end
		return "low_lv", gachaCost
	end
	if isGachaOnCooldown() then
		return "cooldown", gachaCost
	end
	-- Cat trai dang cam truoc khi roll (neu dang bat auto store)
	if shouldStore and #getHeldFruits() > 0 then storeAllFruits() end

	-- 1. Uu tien API Blox Fruits Update 30: RF/GachaNetworkRF (BoxName = "ZiolesGacha")
	local gachaRF = NetFolder and NetFolder:FindFirstChild("RF/GachaNetworkRF")
	if gachaRF and gachaRF:IsA("RemoteFunction") then
		local okChk, chk = pcall(function()
			return gachaRF:InvokeServer({
				Context = "Check",
				BoxName = "ZiolesGacha",
				SpokeNPC = "Blox Fruit Gacha",
			})
		end)
		local hasSilverKey = false
		if okChk and type(chk) == "table" then
			if type(chk.Price) == "table" and tonumber(chk.Price.Value) then
				gachaCost = tonumber(chk.Price.Value)
			end
			if type(chk.PaidRandomItemsRestricted) == "table" and chk.PaidRandomItemsRestricted.Value == true then
				setGachaCooldown(3600)
				if verbose then setStatus("Gacha bi han che khu vuc (Region Restricted)") end
				print("[B.an hub][Gacha] Region restricted:", tostring(chk.PaidRandomItemsRestricted.ErrorMessage))
				return "restricted", gachaCost
			end
			if type(chk.Level) == "table" and chk.Level.RequirementMet == false then
				if verbose then setStatus(("Gacha: can Lv %s"):format(tostring(chk.Level.Value or 50))) end
				return "low_lv", gachaCost
			end
			if type(chk.Cooldown) == "table" and chk.Cooldown.RequirementMet == false then
				local te = tonumber(chk.Cooldown.TimeEnds) or 0
				local rem = 600
				if te > 1000000000 then
					rem = math.max(30, math.min(7200, te - os.time()))
				elseif te > 0 then
					rem = math.max(30, math.min(7200, te))
				end
				setGachaCooldown(rem)
				local msg = tostring(chk.Cooldown.ErrorMessage or ("Con " .. math.floor(rem / 60) .. " phut"))
				if verbose then setStatus("Gacha dang hoi chieu: " .. msg:sub(1, 55)) end
				print("[B.an hub][Gacha] ZiolesGacha cooldown:", msg, "rem=" .. rem .. "s")
				return "cooldown", gachaCost
			end
			if type(chk.Keys) == "table" and type(chk.Keys.Silver) == "table" and chk.Keys.Silver.RequirementMet == true then
				hasSilverKey = true
			end
			if not hasSilverKey and type(chk.Price) == "table" and chk.Price.RequirementMet == false then
				if verbose then setStatus(("Gacha: thieu Beli ($%d/$%d)"):format(beli, gachaCost)) end
				return "no_beli", gachaCost
			end
		end

		if not hasSilverKey and beli < gachaCost then
			if verbose then setStatus(("Gacha: thieu Beli ($%d/$%d)"):format(beli, gachaCost)) end
			return "no_beli", gachaCost
		end

		local beforeCnt = #getHeldFruits()
		local beliBefore = beli
		local okP, resP, errP = pcall(function()
			return gachaRF:InvokeServer({
				Context = "Purchase",
				BoxName = "ZiolesGacha",
			})
		end)
		local succeeded = okP and (resP == true or (type(resP) == "table" and not resP.ErrorMessage))
		local errMsg = (not succeeded) and (
			(type(errP) == "table" and errP.ErrorMessage)
			or (type(resP) == "table" and resP.ErrorMessage)
			or (type(errP) == "string" and errP)
			or ""
		) or ""
		print("[B.an hub][Gacha] ZiolesGacha Purchase ->", okP, tostring(resP), tostring(errMsg))

		if succeeded then
			scheduleCloseGachaSpinner()
			-- Cho toi da 2.5s de trai vao tui (hoac hookInstantStore cat luon)
			local rolledName = nil
			for _ = 1, 5 do
				task.wait(0.5)
				local afterHeld = getHeldFruits()
				if #afterHeld > beforeCnt then
					rolledName = afterHeld[#afterHeld].base
					break
				end
				local curBeli = beliBefore
				pcall(function() curBeli = player.Data.Beli.Value end)
				if curBeli < beliBefore then break end
			end
			setGachaCooldown(7200)
			if shouldStore then storeAllFruits() end
			refreshFruitStock()
			setStatus("Gacha thanh cong" .. (rolledName and (": " .. rolledName .. "!") or " (da cat/nhan trai)!"))
			return "bought", gachaCost
		end

		if isCooldownText(errMsg) then
			setGachaCooldown(600)
			if verbose then setStatus("Gacha dang hoi chieu: " .. errMsg:sub(1, 55)) end
			return "cooldown", gachaCost
		end

		if verbose then
			setStatus("Gacha chua mua duoc: " .. (errMsg ~= "" and errMsg:sub(1, 55) or tostring(resP)))
		end
		return "fail", gachaCost
	end

	-- 2. Du phong cho phien ban cu: CommF("Cousin", "Check"/"Buy")
	local okC, resC = pcall(function() return CommF:InvokeServer("Cousin", "Check") end)
	if okC then
		if type(resC) == "number" and resC > 0 then
			gachaCost = resC
		elseif type(resC) == "string" and isCooldownText(resC) then
			setGachaCooldown(600)
			if verbose then setStatus("Gacha dang hoi chieu (2h): " .. resC:sub(1, 50)) end
			print("[B.an hub][Gacha] Check -> cooldown:", resC)
			return "cooldown", gachaCost
		end
	end
	if beli < gachaCost then
		if verbose then setStatus(("Gacha: thieu Beli ($%d/$%d)"):format(beli, gachaCost)) end
		return "no_beli", gachaCost
	end

	local beforeCnt = #getHeldFruits()
	local okG, resG = pcall(function() return CommF:InvokeServer("Cousin", "Buy") end)
	print("[B.an hub][Gacha] Cousin Buy ->", okG, tostring(resG))
	if okG and isCooldownText(resG) then
		setGachaCooldown(600)
		if verbose then setStatus("Gacha dang hoi chieu: " .. tostring(resG):sub(1, 50)) end
		return "cooldown", gachaCost
	end
	task.wait(0.4)
	local afterHeld = getHeldFruits()
	if #afterHeld > beforeCnt then
		local rolledName = afterHeld[#afterHeld].base
		setGachaCooldown(7200)
		if shouldStore then storeAllFruits() end
		refreshFruitStock()
		setStatus("Gacha thanh cong: " .. rolledName .. "!")
		return "bought", gachaCost
	end
	if okG and resG == 1 then
		setGachaCooldown(7200)
		if shouldStore then storeAllFruits() end
		refreshFruitStock()
		return "bought", gachaCost
	end
	if verbose then
		setStatus("Gacha chua mua duoc -> " .. tostring(resG or resC or "khong phan hoi"))
	end
	return "fail", gachaCost
end

ExtraFarm._fruitFarmStep = function(hrp, hum)
	-- 0. CHONG CHET MAT TRAI + XU LY TRAI TRUNG KHO (FRUIT CAP DAY)
	if FruitCfg.farmStore then
		local stored = storeAllFruits()
		if stored > 0 then refreshFruitStock() end
	end
	local held = getHeldFruits()
	if #held > 0 then
		-- Con trai trong tui sau khi da thu StoreFruit => Kho da day FruitCap cho trai nay!
		local rareHeld = nil
		for _, item in ipairs(held) do
			if item.isRare then rareHeld = item break end
		end
		local mustProtect = (FruitCfg.dupMode == "Dung Hop moi trai trung")
			or (FruitCfg.dupMode == "Giu trai hiem / Bo trai cui" and rareHeld ~= nil)

		if mustProtect then
			local target = rareHeld or held[1]
			local safePos = getSafeZonePos()
			-- Phong thang len Safe Zone / troi cao, TUYET DOI KHONG HOP, KHONG DANH QUAI!
			if (safePos - hrp.Position).Magnitude > 40 then
				setStatus(("[BAO VE TRAI] Bay ve Safe Zone giu %s (Day kho)..."):format(target.base))
				moveTo(CFrame.new(safePos))
			else
				hrp.CFrame = CFrame.new(safePos)
				hrp.AssemblyLinearVelocity = Vector3.zero
			end
			setStatus(("[GIU TRAI TRUNG KHO] Dang cam %s — DA DUNG HOP! Hay Trade/Xu ly thu cong"):format(target.base))
			task.wait(1.5)
			return
		end
	end

	-- 0b. Chong PvP / Mau thap khi dang farm trai -> bay thang len troi cao hoi mau
	if FruitCfg.antiPvP then
		local hpRatio = hum.Health / math.max(1, hum.MaxHealth)
		local enemyDist = nearestEnemyPlayerDist(hrp)
		if hpRatio < 0.65 or (enemyDist < 140 and hpRatio < 0.92) then
			local skyPos = Vector3.new(hrp.Position.X, math.max(hrp.Position.Y + 350, 750), hrp.Position.Z)
			setStatus(("Chong chet PvP (HP %d%% | Dich %dm) -> bay len troi cao..."):format(math.floor(hpRatio * 100), math.floor(enemyDist)))
			moveTo(CFrame.new(skyPos))
			task.wait(1.5)
			return
		end
	end

	-- 1. Uu tien nhat toan bo Trai roi tren ban do (Lv 1 Sea 1 van nhat & cat kho duoc!)
	local fr, fpos = findDroppedFruit()
	if fr and fpos then
		setStatus("Farm Trai: bay toi nhat " .. fr.Name .. "!")
		moveTo(CFrame.new(fpos + Vector3.new(0, 2, 0)))
		task.wait(0.35)
		-- Cat kho NGAY sau khi nhat; neu khong cat duoc thi len troi cao bao ve ngay
		if FruitCfg.farmStore then storeAllFruits() end
		if #getHeldFruits() > 0 then
			moveTo(CFrame.new(hrp.Position + Vector3.new(0, 350, 0)))
			if FruitCfg.farmStore then storeAllFruits() end
		end
		refreshFruitStock()
		return
	end

	local lv, beli = 1, 0
	pcall(function() lv = player.Data.Level.Value beli = player.Data.Beli.Value end)
	local gachaCost = 25000 + math.max(0, lv - 1) * 150

	-- 2. Auto Random Gacha (yeu cau Lv >= 50 & du Beli)
	if FruitCfg.farmGacha and lv >= 50 and not isGachaOnCooldown() and (os.clock() - lastFruitGacha > 20) then
		lastFruitGacha = os.clock()
		local gState, srvCost = tryRollGacha(FruitCfg.farmStore, false)
		if srvCost then gachaCost = srvCost end
		if gState == "bought" and #getHeldFruits() > 0 then return end
	end

	-- 3. Sea 1 chua du Lv 50 / thieu Beli roll Gacha / chua len Sea 2 mo ban Trade
	if FruitCfg.autoPrep then
		if lv < 50 then
			-- Tu tang chi so Melee/Def co ban khi cay Lv 1 -> 50
			pcall(function()
				local pts = player.Data.Points.Value
				if pts > 0 then
					local st = player.Data.Stats
					local pick = (st.Defense.Level.Value < st.Melee.Level.Value) and "Defense" or "Melee"
					CommF:InvokeServer("AddPoint", pick, math.min(pts, 10))
				end
			end)
			setStatus(("Farm Trai [Sea 1]: dang cay Lv %d/50 de mo Gacha..."):format(lv))
			farmStep()
			return
		elseif FruitCfg.farmGacha and not isGachaOnCooldown() and beli < gachaCost then
			-- Du Lv 50 nhung thieu Beli roll Gacha -> nhat Ruong kiem Beli nhanh (hoac farm quai)
			local ch, cpos = findNearestChest()
			if ch and cpos then
				setStatus(("Farm Trai: nhat ruong kiem Beli Gacha ($%d/$%d)"):format(beli, gachaCost))
				if moveTo(CFrame.new(cpos + Vector3.new(0, 2, 0))) then
					task.wait(0.25)
					if ch and ch.Parent and not ch:GetAttribute("IsDisabled") then
						chestSkip[ch] = os.clock() + 15
					end
				end
				return
			else
				setStatus(("Farm Trai: farm quai kiem Beli Gacha ($%d/$%d)"):format(beli, gachaCost))
				farmStep()
				return
			end
		end
	end

	-- 3b. Tuy chon: Tu cay len Sea 2 (Lv 700) de mo ban Trade o Cafe
	if SEA == 1 and FruitCfg.autoSea2 then
		if lv < 700 then
			setStatus(("Farm Trai -> Len Sea 2 mo Trade (Lv %d/700)..."):format(lv))
			farmStep()
			return
		else
			-- Da du Lv 700 -> tu dong mo khoa Sea 2 va qua Sea 2
			local prog
			pcall(function() prog = CommF:InvokeServer("DressrosaQuestProgress") end)
			if type(prog) == "table" and prog.KilledIceAdmiral then
				setStatus("Farm Trai: Da mo Sea 2 -> chuyen sang Sea 2 (Cafe Trade)...")
				saveSettings()
				ExtraFarm.clearQueue()
				ExtraFarm.queueReload()
				pcall(function() CommF:InvokeServer("TravelDressrosa") end)
				task.wait(4)
				return
			elseif type(prog) == "table" and not prog.TalkedDetective then
				local cf = findNPC("Military Detective")
				if cf then moveTo(cf + Vector3.new(0, 3, 0)) end
				pcall(function() CommF:InvokeServer("DressrosaQuestProgress", "Detective") end)
				task.wait(1)
				return
			elseif type(prog) == "table" and not prog.UsedKey then
				local k = player.Backpack:FindFirstChild("Key") or (player.Character and player.Character:FindFirstChild("Key"))
				if k and hum then hum:EquipTool(k) end
				local iceDoor = workspace.Map:FindFirstChild("Ice") and workspace.Map.Ice:FindFirstChild("Door")
				local doorCF = (iceDoor and iceDoor:IsA("BasePart")) and (iceDoor.CFrame + Vector3.new(0, 2, 0)) or CFrame.new(1288.7, 37.5, -1361.1)
				moveTo(doorCF)
				if iceDoor and iceDoor:IsA("BasePart") then ExtraFarm.fireTouch(iceDoor) end
				pcall(function() CommF:InvokeServer("DressrosaQuestProgress", "UseKey") end)
				task.wait(1)
				return
			else
				local boss, sp = findSpawnedBoss("Ice Admiral")
				if boss and sp then
					fightMobEx(boss, function() return "Farm Trai -> Mo Sea 2: Ice Admiral" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.fruitFarm end })
				else
					setStatus("Farm Trai -> Mo Sea 2: cho Ice Admiral...")
					local iceDoor = workspace.Map:FindFirstChild("Ice") and workspace.Map.Ice:FindFirstChild("Door")
					local doorCF = (iceDoor and iceDoor:IsA("BasePart")) and (iceDoor.CFrame + Vector3.new(0, 2, 0)) or CFrame.new(1288.7, 37.5, -1361.1)
					moveTo(doorCF)
					task.wait(1.5)
				end
				return
			end
		end
	end

	-- 4. Auto san Factory (Sea 2) / Pirate Raid (Sea 3) de an Trai mien phi (CHI KHI KHONG CAM TRAI TRONG TUI!)
	if FruitCfg.farmEvents and #getHeldFruits() == 0 then
		if SEA == 2 then
			local core = getMob("Core")
			if core then
				fightMobEx(core, function() return "Farm Trai: pha Factory Core lay Trai!" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.fruitFarm end })
				task.wait(0.8)
				if FruitCfg.farmStore then storeAllFruits() end
				refreshFruitStock()
				return
			end
		elseif SEA == 3 then
			local castlePos = Vector3.new(-5496.2, 313.8, -2841.5)
			local best, bd
			for _, m in ipairs(workspace.Enemies:GetChildren()) do
				local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health > 0 and (r.Position - castlePos).Magnitude < 900 then
					local d = (r.Position - hrp.Position).Magnitude
					if not bd or d < bd then best, bd = m, d end
				end
			end
			if best then
				fightMobEx(best, function() return "Farm Trai: Pirate Raid (" .. best.Name .. ")" end, best.Name, { stopCheck = function() return not ExtraFarm.fruitFarm end })
				return
			end
		end
	end

	-- 5. Cap nhat bao cao kho trai dinh ky
	if os.clock() - lastStockSync > 15 then
		lastStockSync = os.clock()
		refreshFruitStock()
	end

	-- 6. Het trai trong server -> Auto Hop sang server moi khong trung voi acc khac
	if FruitCfg.farmHop then
		local waited = math.floor(os.clock() - fruitServerEntered)
		if waited >= FruitCfg.hopDelay then
			hopFreshFruitServer()
		else
			setStatus(("Farm Trai: quet xong map, chuan bi Hop sau %ds..."):format(FruitCfg.hopDelay - waited))
			task.wait(1)
		end
	else
		setStatus("Farm Trai: dang cho trai roi / Gacha / Factory...")
		task.wait(2)
	end
end

makeSection("Che Do Farm Trai & Kho Trai (Multi-Acc)", shopPage)
fruitStockLbl = Instance.new("TextLabel")
fruitStockLbl.Size = UDim2.new(1, 0, 0, 62)
fruitStockLbl.BackgroundColor3 = C.card
fruitStockLbl.BorderSizePixel = 0
setFont(fruitStockLbl, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
fruitStockLbl.TextSize = 13
fruitStockLbl.TextWrapped = true
fruitStockLbl.TextXAlignment = Enum.TextXAlignment.Left
fruitStockLbl.TextYAlignment = Enum.TextYAlignment.Top
fruitStockLbl.TextColor3 = C.text
fruitStockLbl.Text = "Dang quet kho trai..."
fruitStockLbl.Parent = shopPage
corner(fruitStockLbl, 7)
addStroke(fruitStockLbl, C.border, 1, 0.3)
local fsPad = Instance.new("UIPadding")
fsPad.PaddingLeft = UDim.new(0, 10)
fsPad.PaddingRight = UDim.new(0, 10)
fsPad.PaddingTop = UDim.new(0, 6)
fsPad.Parent = fruitStockLbl

ExtraFarm._toggles.fruitFarm = makeToggle(shopPage, "BAT CHE DO FARM TRAI (Nhat + Gacha + Cat + Hop)", false, function(on)
	if on then stopOtherFarms("fruitFarm") end
	ExtraFarm.fruitFarm = on
	fruitServerEntered = os.clock()
	saveSettings()
	if on then
		task.spawn(refreshFruitStock)
	elseif not isBusy() then
		setFloat(false)
		setStatus("Tat Che Do Farm Trai")
	end
end)

makeToggle(shopPage, "Chong chet mat trai (Cat tuc thi + Ne PvP len troi)", true, function(on) FruitCfg.antiPvP = on end)
makeToggle(shopPage, "Tu cay Lv 50 + Ruong Beli khi thieu dieu kien Gacha", true, function(on) FruitCfg.autoPrep = on end)
makeToggle(shopPage, "Tu cay len Sea 2 (Lv 700) de mo ban Trade (Cafe)", false, function(on) FruitCfg.autoSea2 = on end)
makeToggle(shopPage, "Tu Hop server moi (tranh trung acc khac)", true, function(on) FruitCfg.farmHop = on end)
makeToggle(shopPage, "Tu Random Gacha + Tu Cat Ruong khi Farm Trai", true, function(on)
	FruitCfg.farmGacha = on
	FruitCfg.farmStore = on
end)
makeToggle(shopPage, "Tu danh Factory (Sea 2) / Pirate Raid (Sea 3) lay Trai", true, function(on)
	FruitCfg.farmEvents = on
end)

local DUP_MODES = { "Giu trai hiem / Bo trai cui", "Dung Hop moi trai trung", "Bo qua & cu Hop" }
local dupModeBtn = makeButton("Khi kho day: " .. FruitCfg.dupMode, shopPage)
dupModeBtn.MouseButton1Click:Connect(function()
	local i = table.find(DUP_MODES, FruitCfg.dupMode) or 1
	FruitCfg.dupMode = DUP_MODES[i % #DUP_MODES + 1]
	dupModeBtn.Text = "Khi kho day: " .. FruitCfg.dupMode
end)

local fRow1 = makeRow2(shopPage)
local HOP_DELAYS = { 8, 12, 20, 35 }
local fDelayBtn = makeButton("Cho Hop: " .. FruitCfg.hopDelay .. "s", fRow1)
fDelayBtn.MouseButton1Click:Connect(function()
	local i = table.find(HOP_DELAYS, FruitCfg.hopDelay) or 2
	FruitCfg.hopDelay = HOP_DELAYS[i % #HOP_DELAYS + 1]
	fDelayBtn.Text = "Cho Hop: " .. FruitCfg.hopDelay .. "s"
end)
local fReportBtn = makeButton("Copy Bao Cao Kho Trai", fRow1)
fReportBtn.MouseButton1Click:Connect(function()
	task.spawn(function()
		local txt = refreshFruitStock()
		if type(setclipboard) == "function" then
			pcall(setclipboard, txt)
			setStatus("Da copy & luu bao cao kho trai (workspace/banhub_fruits/BAO_CAO_KHO_TRAI.txt)")
		else
			setStatus("Da luu bao cao tai workspace/banhub_fruits/BAO_CAO_KHO_TRAI.txt")
		end
	end)
end)

-- Khoi dong lai Che do Farm Trai tu dong sau khi Hop Server
task.spawn(function()
	task.wait(2)
	refreshFruitStock()
	if ExtraFarm._autoStartFruitFarm then
		if not player.Character then player.CharacterAdded:Wait() end
		task.wait(2.5)
		if not ExtraFarm.fruitFarm and not Farm.on and not ExtraFarm.kaitun and ExtraFarm._toggles.fruitFarm then
			ExtraFarm._toggles.fruitFarm.Set(true)
		end
	end
end)

makeSection("Trai Ac Quy Le (Manual / Rieng le)", shopPage)
local autoRandomToggle = makeToggle(shopPage, "Auto Random Trai (Blox Fruit Gacha)", false, function(on)
	FruitCfg.autoRandom = on
	ExtraFarm.autoRandom = on
	saveSettings()
	if on then
		-- Thu roll ngay lap tuc khi vua bat
		task.spawn(function() tryRollGacha(FruitCfg.autoStore or ExtraFarm.autoStore, true) end)
	end
end)
local autoStoreToggle = makeToggle(shopPage, "Auto Cat Trai Vao Ruong (Auto Store)", false, function(on)
	FruitCfg.autoStore = on
	ExtraFarm.autoStore = on
	saveSettings()
	if on then task.spawn(storeAllFruits) end
end)
ExtraFarm._toggles.collectFruit = makeToggle(shopPage, "Auto Nhat Trai Roi Trong Server", false, function(on)
	ExtraFarm.collectFruit = on
	saveSettings()
	if not on and not isBusy() then setFloat(false) end
end)
if ExtraFarm._autoStartAutoStore then autoStoreToggle.Set(true) end
if ExtraFarm._autoStartAutoRandom then autoRandomToggle.Set(true) end
if ExtraFarm._autoStartCollectFruit then ExtraFarm._toggles.collectFruit.Set(true) end
local storeNowBtn = makeButton("Cat toan bo Trai trong tui ngay", shopPage)
storeNowBtn.MouseButton1Click:Connect(function()
	local n = storeAllFruits()
	refreshFruitStock()
	setStatus("Da cat thanh cong " .. n .. " trai vao ruong")
end)

task.spawn(function()
	local lastGacha = 0
	while gui.Parent do
		if FruitCfg.autoRandom and not isGachaOnCooldown() and (os.clock() - lastGacha > 20) then
			lastGacha = os.clock()
			tryRollGacha(FruitCfg.autoStore or ExtraFarm.autoStore, not isBusy())
		end
		if FruitCfg.autoStore then
			local n = storeAllFruits()
			if n > 0 then refreshFruitStock() end
		end
		task.wait(2)
	end
end)

-- World ESP (Fruit / Chest / Boss / Flower)
local worldEspFolder = Instance.new("Folder")
worldEspFolder.Name = "BanHubWorldESP"
worldEspFolder.Parent = gui
local worldEspMap = {} -- [Instance] = { bb, lbl }

clearWorldESP = function()
	for inst, e in pairs(worldEspMap) do
		if e.bb then pcall(function() e.bb:Destroy() end) end
		worldEspMap[inst] = nil
	end
end

local function setWorldESP(inst, adornee, text, col)
	local e = worldEspMap[inst]
	if not e then
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.fromOffset(180, 22)
		bb.StudsOffset = Vector3.new(0, 2.5, 0)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 20000
		bb.Parent = worldEspFolder
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.fromScale(1, 1)
		lbl.BackgroundTransparency = 1
		lbl.TextStrokeTransparency = 0.2
		lbl.TextSize = 13
		setFont(lbl, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
		lbl.Parent = bb
		e = { bb = bb, lbl = lbl }
		worldEspMap[inst] = e
	end
	e.bb.Adornee = adornee
	e.lbl.Text = text
	e.lbl.TextColor3 = col
end

task.spawn(function()
	while gui.Parent do
		local anyEsp = FruitCfg.espFruit or FruitCfg.espChest or FruitCfg.espBoss or FruitCfg.espFlower
		local hrp = getHRP()
		if anyEsp and hrp then
			local alive = {}
			if FruitCfg.espFruit then
				for _, v in ipairs(workspace:GetChildren()) do
					if (v:IsA("Tool") or v:IsA("Model")) and (v.Name:find("Fruit") or v:FindFirstChild("Fruit")) then
						local h = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart")
						if h then
							alive[v] = true
							local d = math.floor((h.Position - hrp.Position).Magnitude)
							setWorldESP(v, h, ("[TRAI] %s (%dm)"):format(v.Name, d), Color3.fromRGB(255, 80, 220))
						end
					end
				end
			end
			if FruitCfg.espChest then
				for _, c in ipairs(CollectionService:GetTagged("_ChestTagged")) do
					if c and c.Parent and not c:GetAttribute("IsDisabled") then
						local part = c:IsA("BasePart") and c or c:FindFirstChildWhichIsA("BasePart")
						if part and part.Transparency < 1 then
							local d = math.floor((part.Position - hrp.Position).Magnitude)
							if d <= 2500 then
								alive[c] = true
								setWorldESP(c, part, ("[RUONG] %dm"):format(d), Color3.fromRGB(255, 220, 70))
							end
						end
					end
				end
			end
			if FruitCfg.espBoss then
				for _, m in ipairs(workspace.Enemies:GetChildren()) do
					local hum = m:FindFirstChildOfClass("Humanoid")
					local r = m:FindFirstChild("HumanoidRootPart")
					if hum and r and hum.Health > 0 and table.find(BOSS_LIST, m.Name) then
						alive[m] = true
						local d = math.floor((r.Position - hrp.Position).Magnitude)
						local pct = math.floor(hum.Health / math.max(1, hum.MaxHealth) * 100)
						setWorldESP(m, r, ("[BOSS] %s %d%% (%dm)"):format(m.Name, pct, d), Color3.fromRGB(255, 70, 70))
					end
				end
			end
			if FruitCfg.espFlower then
				for _, fn in ipairs({ "Flower1", "Flower2", "Flower3" }) do
					local fl = workspace:FindFirstChild(fn)
					if fl and fl:IsA("BasePart") and fl.Transparency < 1 then
						alive[fl] = true
						local d = math.floor((fl.Position - hrp.Position).Magnitude)
						setWorldESP(fl, fl, ("[HOA] %s (%dm)"):format(fn, d), Color3.fromRGB(100, 255, 160))
					end
				end
			end
			for inst, e in pairs(worldEspMap) do
				if not alive[inst] then
					if e.bb then pcall(function() e.bb:Destroy() end) end
					worldEspMap[inst] = nil
				end
			end
		elseif next(worldEspMap) then
			if clearWorldESP then pcall(clearWorldESP) end
		end
		task.wait(0.6)
	end
end)

makeSection("ESP The Gioi (World ESP)", shopPage)
makeToggle(shopPage, "ESP Trai Ac Quy (Fruit ESP)", false, function(on) FruitCfg.espFruit = on end)
makeToggle(shopPage, "ESP Ruong (Chest ESP <= 2500m)", false, function(on) FruitCfg.espChest = on end)
makeToggle(shopPage, "ESP Boss (Boss dang xuat hien)", false, function(on) FruitCfg.espBoss = on end)
makeToggle(shopPage, "ESP Hoa Race V2 (Flower 1/2/3)", false, function(on) FruitCfg.espFlower = on end)

makeSection("Mua Nhanh Ky Nang & Vo (Shop)", shopPage)
local SHOP_ABILITIES = {
	{ "Mua Geppo (Nhay)", { "BuyHaki", "Geppo" } },
	{ "Mua Buso (Haki)", { "BuyHaki", "Buso" } },
	{ "Mua Soru (Toc bien)", { "BuyHaki", "Soru" } },
	{ "Mua Ken (Quan sat)", { "KenTalk", "Buy" } },
}
for i = 1, #SHOP_ABILITIES, 2 do
	local r = makeRow2(shopPage)
	for j = i, math.min(i + 1, #SHOP_ABILITIES) do
		local item = SHOP_ABILITIES[j]
		local b = makeButton(item[1], r)
		b.MouseButton1Click:Connect(function()
			local okS, res = pcall(function() return CommF:InvokeServer(table.unpack(item[2])) end)
			setStatus(item[1] .. " -> " .. tostring(okS and res or "loi"))
		end)
	end
end

makeSection("Doi Melee / Vo Nhanh (1-Click)", shopPage)
if ExtraFarm._buildQuickMeleeGrid then
	ExtraFarm._buildQuickMeleeGrid(shopPage)
end

makeSection("Fragments & Legendary Sword", shopPage)
local fragRow = makeRow2(shopPage)
local refundBtn = makeButton("Reset Chi So (2.5k F)", fragRow)
refundBtn.MouseButton1Click:Connect(function()
	local okS, res = pcall(function() return CommF:InvokeServer("BlackbeardReward", "Refund", "2") end)
	setStatus("Reset chi so -> " .. tostring(okS and res or "loi"))
end)
local rerollBtn = makeButton("Doi Toc / Race (3k F)", fragRow)
rerollBtn.MouseButton1Click:Connect(function()
	local okS, res = pcall(function() return CommF:InvokeServer("BlackbeardReward", "Reroll", "2") end)
	setStatus("Doi toc -> " .. tostring(okS and res or "loi"))
end)
local swordDealerBtn = makeButton("Kiem tra Legendary Sword Dealer (Sea 2)", shopPage)
swordDealerBtn.MouseButton1Click:Connect(function()
	local okS, res = pcall(function() return CommF:InvokeServer("LegendarySwordDealer", "1") end)
	setStatus("Sword Dealer: " .. tostring(okS and res or "khong co"))
end)
makeStatusLabel(shopPage)
-- Xuat ham dung chung cho khoi Auto Candy / Roll Trai / Cat Ruong (ben duoi)
ExtraFarm._tryRollGacha = tryRollGacha
ExtraFarm._storeAllFruits = storeAllFruits
ExtraFarm._refreshFruitStock = refreshFruitStock
ExtraFarm._getHeldFruits = getHeldFruits
ExtraFarm._isGachaOnCooldown = isGachaOnCooldown
ExtraFarm._autoRandomToggle = autoRandomToggle
ExtraFarm._autoStoreToggle = autoStoreToggle
end) if not _ok then warn("[B.an hub] Fruit/Shop:", _err) end end

-- ================= AUTO FARM CANDY + ROLL TRAI + TU CAT RUONG (SU KIEN GIANG SINH 2026 — CHUAN WIKI) =================
do local _ok, _err = pcall(function()
	local _Players = game:GetService("Players")
	local CandyCfg = {
		autoRoll = false,
		autoStore = false,
		-- Cac che do Farm Giang Sinh (bat/tat doc lap)
		farmChimney = true,
		farmGift = true,
		farmElf = true,
		claimXmasPresent = true,
		strictLevel100 = true,      -- Quy tac Wiki: [Elf] thuong phai chenh <= 100 cap
		autoResetStockings = false, -- Dung 10 Christmas Stockings gap Santa de reset 8 luot ong khoi
		patrolIslands = false,      -- Tat mac dinh de KHONG bay ra bien linh tinh khi het hop
		esp = false,
		-- Trang thai giao qua ong khoi
		holdingGifts = false,
		deliveryCount = 0,
		deliveryResetAt = 0,
		boxTargetPos = nil,
		boxTargetAt = 0,
		-- Dem thong ke & tuan tra dao
		chimneysDone = 0,
		giftsBroken = 0,
		northPoleVisitedAt = -999,
		patrolIdx = 0,
	}
	ExtraFarm._candyCfg = CandyCfg

	-- ---- An toan do cao (KHONG BAO GIO bay xuong nuoc) + North Pole + Tuan tra dat lien ----
	local NP_KW = { "north pole", "northpole", "christmas", "xmas", "holiday", "santa" }

	local function safeFlyCF(pos, yOff)
		local onSub = onSubmerged and onSubmerged() or false
		local ty = pos.Y + (yOff or 0)
		if not onSub then
			ty = math.max(ty, 10) -- Mat nuoc o Y ~ 0..4; mat tuyet/Hop Qua o North Pole o Y ~ 17..24 -> giu Y >= 10!
		end
		return CFrame.new(pos.X, ty, pos.Z)
	end

	local function isAboveWater(pos)
		if not pos then return false end
		local onSub = onSubmerged and onSubmerged() or false
		if onSub then return pos.Y < -1400 end
		return pos.Y >= 6
	end

	local function setSolidCollision(solid)
		ExtraFarm._pauseNoclip = solid
		local c = player.Character
		if c then
			for _, p in ipairs(c:GetChildren()) do
				if p:IsA("BasePart") then
					p.CanCollide = solid
				end
			end
		end
	end

	local function findNorthPoleMapModel()
		local map = workspace:FindFirstChild("Map")
		if not map then return nil end
		for _, m in ipairs(map:GetChildren()) do
			local ln = m.Name:lower()
			for _, kw in ipairs(NP_KW) do
				if ln:find(kw, 1, true) then
					return m
				end
			end
		end
		return nil
	end

	local function findNorthPolePos()
		local npModel = findNorthPoleMapModel()
		if npModel then
			local ok, cf = pcall(function() return npModel:GetPivot() end)
			if ok and typeof(cf) == "CFrame" then
				return Vector3.new(cf.Position.X, math.max(cf.Position.Y, 45), cf.Position.Z), npModel.Name
			end
		end
		local wo = workspace:FindFirstChild("_WorldOrigin")
		local loc = wo and wo:FindFirstChild("Locations")
		if loc then
			for _, p in ipairs(loc:GetChildren()) do
				local ln = p.Name:lower()
				for _, kw in ipairs(NP_KW) do
					if ln:find(kw, 1, true) then
						local ok, cf = pcall(function() return p:GetPivot() end)
						local pos = (ok and typeof(cf) == "CFrame") and cf.Position or (p:IsA("BasePart") and p.Position or nil)
						if pos then
							return Vector3.new(pos.X, math.max(pos.Y, 45), pos.Z), p.Name
						end
					end
				end
			end
		end
		return nil, nil
	end

	-- Chi dung toa do dat lien NPC_POS (khong dung box bien _WorldOrigin.Locations de tranh bay xuong nuoc)
	local function getPatrolIslands()
		local list = {}
		local onSub = onSubmerged and onSubmerged() or false
		local names
		if onSub then
			names = { "Submerged Quest Giver 3", "Submerged Quest Giver 2", "Submerged Quest Giver 1" }
		elseif SEA == 3 then
			names = {
				"Tiki Quest Giver 3", "Tiki Quest Giver 1", "Candy Cane Quest Giver",
				"Chocolate Quest Giver 1", "Cake Quest Giver 1", "Ice Cream Quest Giver",
				"Peanut Quest Giver", "Haunted Castle Quest Giver 1", "Turtle Adventure Quest Giver",
				"Deep Forest Quest Giver", "Hydra Town Quest Giver", "Dragon Crew Quest Giver",
				"Marine Tree Quest Giver", "Pirate Port Quest Giver",
			}
		elseif SEA == 2 then
			names = {
				"Forgotten Quest Giver", "Frost Quest Giver", "Fire Quest Giver",
				"Ice Quest Giver", "Snow Quest Giver", "Graveyard Quest Giver",
				"Marine Quest Giver", "Area 1 Quest Giver", "Area 2 Quest Giver",
			}
		else
			names = {
				"Experienced Captain", "Military Detective", "Freebooter",
				"The Mayor", "Colosseum Quest Giver", "Head Jailer",
				"Sky Adventurer", "Marine", "Villager", "Desert Adventurer",
				"Pirate Adventurer", "Adventurer", "Bandit Quest Giver",
			}
		end
		if NPC_POS then
			for _, n in ipairs(names) do
				local p = NPC_POS[n]
				if p then
					table.insert(list, { name = n:gsub(" Quest Giver.*", ""), pos = p })
				end
			end
		end
		return list
	end

	-- ---- Tien ich chung ----
	local function getMyLevel()
		local lv = 0
		pcall(function() lv = player.Data.Level.Value end)
		return tonumber(lv) or 0
	end

	local function isPlayerCharDesc(inst)
		for _, plr in ipairs(_Players:GetPlayers()) do
			if plr.Character and inst:IsDescendantOf(plr.Character) then return true end
		end
		return false
	end

	local function firstPart(inst)
		if not inst then return nil end
		if inst:IsA("BasePart") then return inst end
		if inst:IsA("ProximityPrompt") or inst:IsA("ClickDetector") or inst:IsA("TouchTransmitter") then
			local p = inst.Parent
			if p and p:IsA("Attachment") then p = p.Parent end
			if p and p:IsA("BasePart") then return p end
			if p and p:IsA("Model") then return p.PrimaryPart or p:FindFirstChildWhichIsA("BasePart", true) end
		end
		if inst:IsA("Model") then
			return inst.PrimaryPart or inst:FindFirstChild("HumanoidRootPart") or inst:FindFirstChildWhichIsA("BasePart", true)
		end
		return inst:FindFirstChildWhichIsA("BasePart", true)
	end

	local function instPos(inst)
		if not inst then return nil end
		if inst:IsA("BasePart") then return inst.Position end
		local ok, cf = pcall(function() return inst:GetPivot() end)
		if ok and typeof(cf) == "CFrame" then return cf.Position end
		local part = firstPart(inst)
		if part then return part.Position end
	end

	local function interactInst(inst)
		if not inst or not inst.Parent then return false end
		local did = false
		local pr = inst:IsA("ProximityPrompt") and inst or inst:FindFirstChildWhichIsA("ProximityPrompt", true)
		if pr and pr.Enabled then
			ExtraFarm.firePrompt(pr)
			did = true
		end
		local cd = inst:IsA("ClickDetector") and inst or inst:FindFirstChildWhichIsA("ClickDetector", true)
		if cd then
			ExtraFarm.fireClick(cd)
			did = true
		end
		return did
	end

	local function hasAnyKeyword(str, list)
		local ln = tostring(str or ""):lower()
		for _, kw in ipairs(list) do
			if ln:find(kw, 1, true) then return true end
		end
		return false
	end

	local CHIMNEY_KW = { "chimney", "delivery", "deliver", "santagift", "fireplace", "dropgift", "xmasdrop" }
	local INTERIOR_KW = { "deliver", "present", "gift", "tree", "fireplace", "cookie", "milk", "stocking", "santa", "chimney", "drop", "place" }

	local function hasGlowOrSignal(inst)
		for _, d in ipairs(inst:GetDescendants()) do
			local c = d.ClassName
			if (c == "PointLight" or c == "SpotLight" or c == "SurfaceLight"
				or c == "ParticleEmitter" or c == "Beam" or c == "Sparkles" or c == "Fire"
				or c == "Highlight" or c == "BillboardGui" or c == "ProximityPrompt") and d.Enabled then
				return true
			end
		end
		if inst:IsA("BasePart") and inst.Material == Enum.Material.Neon then return true end
		return false
	end

	-- Quet CHUAN 100% DUONG DAN THAT BLOX FRUITS v31.0.3 (<0.1ms, 0 LAG, 0 QUET NHAM!)
	-- Nguon that: CollectionService("ChristmasChimneyMouth", "HolidayRewardSpill", "ChristmasGiftMob", "ChristmasIndoors")
	--             Workspace.ChristmasGiftBoxes, Workspace.ChristmasHandoff, Workspace.ChristmasTalkRings, Workspace.PresentPad, Workspace.NPCs["Santa Claus"]
	local Scan = { at = -100, candies = {}, boxes = {}, chimneys = {}, santa = nil, giftPile = nil, treeElf = nil, presentPad = nil }

	local function getChimneyElfPositions()
		local pts = {}
		local ce = workspace:FindFirstChild("ChimneyElves")
		if ce then
			for _, e in ipairs(ce:GetChildren()) do
				local p = instPos(e)
				if p then table.insert(pts, p) end
			end
		end
		return pts
	end

	local function scanWorld(force)
		local now = os.clock()
		if not force and (now - Scan.at) < 1.5 then return Scan end
		Scan.at = now
		local candies, boxes, chimneys = {}, {}, {}
		local santa, giftPile, treeElf, presentPad = nil, nil, nil, nil

		-- 1. NPC Santa Claus & Tree Elf (Workspace.NPCs -> ~0.02ms)
		pcall(function()
			local npcs = workspace:FindFirstChild("NPCs")
			if npcs then
				santa = npcs:FindFirstChild("Santa Claus")
				treeElf = npcs:FindFirstChild("Tree Elf")
				if not santa or not treeElf then
					for _, n in ipairs(npcs:GetChildren()) do
						local ln = n.Name:lower()
						if not santa and ln == "santa claus" then santa = n end
						if not treeElf and ln:find("tree elf", 1, true) then treeElf = n end
					end
				end
			end
		end)

		-- 2. SantasGiftPile & PresentPad (chinh xac tuyet doi)
		pcall(function()
			local ev = CollectionService:GetTagged("Christmas Event")
			for _, o in ipairs(ev) do
				if o.Name == "SantasGiftPile" and o:IsDescendantOf(workspace) then
					giftPile = o
					break
				end
			end
			if not giftPile then
				local map = workspace:FindFirstChild("Map")
				local cc = map and map:FindFirstChild("CandyCane")
				local ce = cc and cc:FindFirstChild("ChristmasEvent")
				giftPile = ce and ce:FindFirstChild("SantasGiftPile") or nil
			end
			presentPad = workspace:FindFirstChild("PresentPad")
		end)

		-- 3. Candy / Phan thuong roi (Tag HolidayRewardSpill + ChristmasGiftSacks)
		pcall(function()
			for _, o in ipairs(CollectionService:GetTagged("HolidayRewardSpill")) do
				if o and o:IsDescendantOf(workspace) then
					local p = firstPart(o)
					if p and isAboveWater(p.Position) then
						table.insert(candies, o)
					end
				end
			end
		end)

		-- 4. HOP QUA THAT: Workspace.ChristmasGiftBoxes (KHONG bao gio quet nham do trang tri Gifts1..6!)
		pcall(function()
			local folder = workspace:FindFirstChild("ChristmasGiftBoxes")
			if folder then
				for _, child in ipairs(folder:GetChildren()) do
					local target = child:FindFirstChild("GiftBox") or child
					local p = firstPart(target) or firstPart(child)
					if p and p:IsDescendantOf(workspace) and isAboveWater(p.Position) then
						local hum = child:FindFirstChildOfClass("Humanoid") or target:FindFirstChildOfClass("Humanoid")
						if not hum or hum.Health > 0 then
							table.insert(boxes, {
								inst = child,
								inner = target,
								part = p,
								hum = hum,
								hasHighlight = (child:FindFirstChildWhichIsA("Highlight", true) ~= nil),
							})
						end
					end
				end
			end
		end)

		-- 5. ONG KHOI THAT: CollectionService:GetTagged("ChristmasChimneyMouth") (17 mieng ong khoi chuan 100%!)
		pcall(function()
			local elfPts = getChimneyElfPositions()
			local mouths = CollectionService:GetTagged("ChristmasChimneyMouth")
			for _, mouth in ipairs(mouths) do
				if mouth and mouth:IsA("BasePart") and mouth:IsDescendantOf(workspace) and isAboveWater(mouth.Position) then
					local host = mouth.Parent or mouth
					local hasElfNear = false
					for _, ep in ipairs(elfPts) do
						if (Vector3.new(ep.X, 0, ep.Z) - Vector3.new(mouth.Position.X, 0, mouth.Position.Z)).Magnitude < 16 then
							hasElfNear = true
							break
						end
					end
					local pr = mouth:FindFirstChildWhichIsA("ProximityPrompt", true) or host:FindFirstChildWhichIsA("ProximityPrompt", true)
					local smoke = mouth:FindFirstChildWhichIsA("ParticleEmitter", true) or host:FindFirstChildWhichIsA("ParticleEmitter", true)
					local light = mouth:FindFirstChildWhichIsA("PointLight", true) or host:FindFirstChildWhichIsA("PointLight", true)
					local hl = mouth:FindFirstChildWhichIsA("Highlight", true) or host:FindFirstChildWhichIsA("Highlight", true)
					local glowing = hasElfNear
						or (pr ~= nil and pr.Enabled)
						or (smoke ~= nil and smoke.Enabled)
						or (light ~= nil and light.Enabled)
						or (hl ~= nil and hl.Enabled)
					table.insert(chimneys, {
						inst = host,
						part = mouth, -- chinh xac la Part Mouth!
						prompt = pr,
						glowing = glowing,
						hasElf = hasElfNear,
					})
				end
			end
		end)

		Scan.candies, Scan.boxes, Scan.chimneys = candies, boxes, chimneys
		Scan.santa, Scan.giftPile, Scan.treeElf, Scan.presentPad = santa, giftPile, treeElf, presentPad
		return Scan
	end

	local function nearestObj(list, maxDist, skip)
		local hrp = getHRP()
		if not hrp then return nil, nil end
		local now = os.clock()
		local best, bestPos, bd
		for _, inst in ipairs(list) do
			if inst and inst.Parent and not (skip and skip[inst] and now < skip[inst]) then
				local pos = instPos(inst)
				if pos then
					local d = (pos - hrp.Position).Magnitude
					if (not maxDist or d <= maxDist) and (not bd or d < bd) then
						best, bestPos, bd = inst, pos, d
					end
				end
			end
		end
		return best, bestPos
	end

	local candySkip = {}
	local boxSkip = {}
	local chimneySkip = {}

	-- ---- Quai Le Hoi: [Elf] (±100 cap chuan Wiki) + Present Goon / Runaway Elf / Thief / Snowman / Guard / Krampus ----
	local FESTIVE_PATTERNS = { "elf", "present goon", "runaway", "goon", "thief", "snowman", "grinch", "gingerbread", "krampus", "festive", "reindeer" }
	local function isFestiveMobName(n)
		local ln = tostring(n or ""):lower()
		for _, p in ipairs(FESTIVE_PATTERNS) do
			if ln:find(p, 1, true) then return true end
		end
		return false
	end

	local function isSpecialXmasMob(n)
		local ln = tostring(n or ""):lower()
		return ln:find("runaway", 1, true) ~= nil
			or ln:find("present goon", 1, true) ~= nil
			or ln:find("goon", 1, true) ~= nil
			or ln:find("thief", 1, true) ~= nil
			or ln:find("snowman", 1, true) ~= nil
			or ln:find("grinch", 1, true) ~= nil
			or ln:find("krampus", 1, true) ~= nil
			or ln:find("boss", 1, true) ~= nil
	end

	local function getMobLabelText(m, h)
		local txt = tostring(m.Name or "")
		if h and h.DisplayName and h.DisplayName ~= "" then
			txt = txt .. " " .. tostring(h.DisplayName)
		end
		local head = m:FindFirstChild("Head")
		if head then
			local bb = head:FindFirstChildWhichIsA("BillboardGui")
			if bb then
				local tl = bb:FindFirstChildWhichIsA("TextLabel", true)
				if tl and tl.Text and tl.Text ~= "" then
					txt = txt .. " " .. tl.Text
				end
			end
		end
		return txt
	end

	local function parseMobLevel(m, labelText)
		local attr = m:GetAttribute("Level")
		if type(attr) == "number" then return attr end
		local lvObj = m:FindFirstChild("Level")
		if lvObj and lvObj:IsA("ValueBase") and type(lvObj.Value) == "number" then return lvObj.Value end
		local num = tostring(labelText or m.Name):match("[Ll][Vv]%.?%s*(%d+)")
		return num and tonumber(num) or nil
	end

	local function findFestiveMob(onlySpecialOrAmbush, ignoreLevelRule)
		local hrp = getHRP()
		if not hrp then return nil end

		-- 1. Uu tien tuyet doi: Quai chui ra tu Hop Qua (CollectionService Tag "ChristmasGiftMob")
		local bestGiftMob, bdGift
		pcall(function()
			for _, m in ipairs(CollectionService:GetTagged("ChristmasGiftMob")) do
				if m and m:IsA("Model") and m:IsDescendantOf(workspace) then
					local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
					if h and r and h.Health > 0 then
						local d = (r.Position - hrp.Position).Magnitude
						if not bdGift or d < bdGift then bestGiftMob, bdGift = m, d end
					end
				end
			end
		end)
		if bestGiftMob then return bestGiftMob end

		local enemies = workspace:FindFirstChild("Enemies")
		if not enemies then return nil end

		local myLv = getMyLevel()
		local best, bd, bestSpecial
		local nearBox = CandyCfg.boxTargetPos and (os.clock() - CandyCfg.boxTargetAt < 22) and CandyCfg.boxTargetPos or nil

		for _, m in ipairs(enemies:GetChildren()) do
			local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 and m:IsA("Model") then
				local labelText = getMobLabelText(m, h)
				local stripped = stripMobName and stripMobName(m.Name) or m.Name
				local special = isSpecialXmasMob(labelText) or isSpecialXmasMob(stripped)
				local fromBox = nearBox and (r.Position - nearBox).Magnitude < 150
				local festive = special or fromBox or isFestiveMobName(labelText) or isFestiveMobName(stripped)
					or m:GetAttribute("Elf") == true or m:FindFirstChild("Elf") ~= nil

				if festive then
					local passLevel = true
					if not ignoreLevelRule and CandyCfg.strictLevel100 and not special and not fromBox and myLv > 0 then
						local mlv = parseMobLevel(m, labelText)
						if mlv and math.abs(mlv - myLv) > 100 then
							passLevel = false
						end
					end

					if passLevel and (not onlySpecialOrAmbush or special or fromBox) then
						local d = (r.Position - hrp.Position).Magnitude
						if not best or (special and not bestSpecial) or (special == bestSpecial and d < bd) then
							best, bd, bestSpecial = m, d, special
						end
					end
				end
			end
		end
		return best
	end

	-- ---- Doc kho do: Candy & Christmas Stockings ----
	local invCache = { candy = 0, stockings = 0, at = -100 }
	local function getXmasInventory(force)
		if not force and (os.clock() - invCache.at) < 10 then
			return invCache.candy, invCache.stockings
		end
		invCache.at = os.clock()
		local ok, list = pcall(function() return CommF:InvokeServer("getInventory") end)
		if not ok or type(list) ~= "table" then
			return invCache.candy, invCache.stockings
		end
		local c, s = 0, 0
		for _, v in ipairs(list) do
			if type(v) == "table" and type(v.Name) == "string" then
				local ln = v.Name:lower()
				if ln == "candy" then
					c = tonumber(v.Count) or 0
				elseif ln:find("stocking", 1, true) then
					s = tonumber(v.Count) or 0
				end
			end
		end
		invCache.candy, invCache.stockings = c, s
		return c, s
	end

	local function getCandyCount()
		local c = getXmasInventory(false)
		return c
	end

	local function hitPartUntilGone(part, strikes)
		if not part or not part.Parent or not part:IsA("BasePart") then return end
		local hrp = getHRP()
		if not hrp then return end
		if (part.Position - hrp.Position).Magnitude > 14 then
			moveTo(CFrame.new(part.Position + Vector3.new(0, 4, 4)))
			hrp = getHRP()
			if not hrp then return end
		end
		equip("Melee")
		for _ = 1, (strikes or 5) do
			if not ExtraFarm.candy or not part.Parent then break end
			local flat = Vector3.new(part.Position.X, hrp.Position.Y, part.Position.Z)
			if (flat - hrp.Position).Magnitude > 0.5 then
				hrp.CFrame = CFrame.lookAt(hrp.Position, flat)
			end
			pcall(function() RegAttack:FireServer(0.4) end)
			pcall(function() RegHit:FireServer(part) end)
			ExtraFarm.fireTouch(part)
			task.wait(0.24)
		end
	end

	-- Kiem tra xem da dang o trong nha ong khoi (ChristmasIndoors / ChristmasHandoff / ChristmasTalkRings)
	local function isCurrentlyIndoors()
		local indoors = CollectionService:GetTagged("ChristmasIndoors")
		if #indoors > 0 then return true end
		local ho = workspace:FindFirstChild("ChristmasHandoff")
		if ho and #ho:GetChildren() > 0 then return true end
		local tr = workspace:FindFirstChild("ChristmasTalkRings")
		if tr and #tr:GetChildren() > 0 then return true end
		return false
	end

	-- Tim BAT KY quai nao spawn ben trong phong ong khoi (Guard / Thief / Elf / Snowman — trong ban kinh 115 stud)
	local function findChimneyRoomEnemy(maxDist)
		local hrp = getHRP()
		if not hrp then return nil end
		local rad = maxDist or 115
		local best, bd
		local function checkMob(m)
			if not m or not m:IsA("Model") or not m:IsDescendantOf(workspace) then return end
			if m == player.Character then return end
			local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 then
				local d = (r.Position - hrp.Position).Magnitude
				if d <= rad and (not bd or d < bd) then
					best, bd = m, d
				end
			end
		end
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			for _, m in ipairs(enemies:GetChildren()) do checkMob(m) end
		end
		pcall(function()
			for _, m in ipairs(CollectionService:GetTagged("ChristmasGiftMob")) do checkMob(m) end
		end)
		return best
	end

	local function clearChimneyRoomEnemies()
		local killed = 0
		local t0 = os.clock()
		while ExtraFarm.candy and (os.clock() - t0) < 35 do
			local mob = findChimneyRoomEnemy(115)
			if not mob then break end
			setSolidCollision(false)
			setFloat(true)
			fightMobEx(mob, function() return "Auto Candy (Ong Khoi): danh " .. mob.Name end, mob.Name, {
				stopCheck = function() return not ExtraFarm.candy end,
			})
			killed += 1
			task.wait(0.25)
		end
		if killed > 0 then
			setFloat(false)
			setSolidCollision(true)
		end
		return killed
	end

	-- Tuong tac giao qua + DANH QUAI ben trong nha ong khoi (truoc & sau khi dat qua!)
	local function doInteriorChimneyTasks(radius)
		local hrp = getHRP()
		if not hrp then return 0 end
		local count = 0

		local function pressHoldE(dur)
			pcall(function()
				VIM:SendKeyEvent(true, Enum.KeyCode.E, false, game)
				task.wait(dur or 0.65)
				VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game)
			end)
		end

		local function collectRoomSpills()
			pcall(function()
				for _, sp in ipairs(CollectionService:GetTagged("HolidayRewardSpill")) do
					local spPart = firstPart(sp)
					local curH = getHRP()
					if spPart and curH and (spPart.Position - curH.Position).Magnitude < 75 then
						curH.CFrame = CFrame.new(spPart.Position + Vector3.new(0, 2, 0))
						ExtraFarm.fireTouch(spPart)
						task.wait(0.12)
					end
				end
			end)
		end

		-- Buoc 1: Neu phong ong khoi co san quai/linh canh -> DANH SACH QUAI TRUOC!
		if clearChimneyRoomEnemies() > 0 then
			collectRoomSpills()
		end

		-- Buoc 2: Di thang vao vong giao qua that: Workspace.ChristmasHandoff & Workspace.ChristmasTalkRings
		local ringFolders = {
			workspace:FindFirstChild("ChristmasHandoff"),
			workspace:FindFirstChild("ChristmasTalkRings"),
		}
		for _, folder in ipairs(ringFolders) do
			if folder then
				for _, item in ipairs(folder:GetChildren()) do
					if not ExtraFarm.candy then break end
					local p = firstPart(item)
					if p and p:IsDescendantOf(workspace) then
						local curHrp = getHRP()
						if curHrp then
							curHrp.CFrame = CFrame.new(p.Position + Vector3.new(0, 3, 0))
							curHrp.AssemblyLinearVelocity = Vector3.zero
						end
						ExtraFarm.fireTouch(p)
						interactInst(item)
						pressHoldE(0.65)
						count += 1
						task.wait(0.45)
					end
				end
			end
		end

		-- Buoc 3: Quet nhanh Prompt / Fireplace trong phong (0.05ms)
		local exitPart = nil
		pcall(function()
			local curHrp = getHRP()
			if not curHrp then return end
			local parts = workspace.GetPartBoundsInRadius and workspace:GetPartBoundsInRadius(curHrp.Position, radius or 85) or {}
			local seenPrompt = {}
			for _, p in ipairs(parts) do
				if not ExtraFarm.candy then break end
				if p:IsA("BasePart") then
					local ln = p.Name:lower()
					if not exitPart and (ln:find("fireplace", 1, true) or ln:find("exit", 1, true)) then
						exitPart = p
					end
					local pr = p:FindFirstChildWhichIsA("ProximityPrompt", true)
						or (p.Parent and p.Parent:FindFirstChildOfClass("ProximityPrompt"))
					if pr and pr.Enabled and not seenPrompt[pr] then
						seenPrompt[pr] = true
						curHrp.CFrame = CFrame.new(p.Position + Vector3.new(0, 3, 0))
						task.wait(0.15)
						ExtraFarm.firePrompt(pr)
						pressHoldE(math.max(pr.HoldDuration or 0.5, 0.5))
						count += 1
						task.wait(0.35)
					end
				end
			end
			if count == 0 then
				pressHoldE(0.65)
			end
		end)

		-- Buoc 4: SAU KHI DAT QUA -> cho 0.7s kiem tra xem linh canh / quai phuc kich co spawn ra khong -> DANH HET!
		if ExtraFarm.candy then
			task.wait(0.7)
			if clearChimneyRoomEnemies() > 0 then
				task.wait(0.35)
				-- Sau khi ha quai trong phong, thu giao qua lai 1 lan nua neu vong trang van con!
				for _, folder in ipairs(ringFolders) do
					if folder then
						for _, item in ipairs(folder:GetChildren()) do
							local p = firstPart(item)
							local curH = getHRP()
							if p and curH then
								curH.CFrame = CFrame.new(p.Position + Vector3.new(0, 3, 0))
								ExtraFarm.fireTouch(p)
								interactInst(item)
								pressHoldE(0.65)
								task.wait(0.35)
							end
						end
					end
				end
			end
			collectRoomSpills()
		end

		-- Buoc 5: Buoc vao lo suoi (fireplace) de thoat ra mai nha
		if exitPart and exitPart.Parent and ExtraFarm.candy then
			task.wait(0.4)
			local hrpNow = getHRP()
			if hrpNow then
				hrpNow.CFrame = CFrame.new(exitPart.Position + Vector3.new(0, 2.5, 0))
				ExtraFarm.fireTouch(exitPart)
				task.wait(0.6)
			end
		end
		return count
	end

	-- Giao qua ong khoi cho Santa Claus o North Pole (chuan ChristmasChimneyMouth + SantasGiftPile + ChristmasHandoff!)
	local function doGiftDelivery(hrp)
		local now = os.clock()

		-- Neu dang o trong nha ong khoi -> lam xong vong giao qua ngay!
		if isCurrentlyIndoors() then
			setStatus("Auto Candy: dang trong nha -> giao qua vong trang...")
			setFloat(false)
			setSolidCollision(true)
			doInteriorChimneyTasks(80)
			setSolidCollision(false)
			setFloat(true)
			return true
		end

		-- Het 8 luot -> kiem tra Auto Reset bang 10 Christmas Stockings
		if now < (CandyCfg.deliveryResetAt or 0) then
			if CandyCfg.autoResetStockings and Scan.santa and Scan.santa.Parent then
				local _, stockings = getXmasInventory(false)
				if stockings >= 10 then
					local spos = instPos(Scan.santa)
					if spos then
						setStatus(("Auto Candy: doi 10 Stockings (%d) reset ong khoi..."):format(stockings))
						moveTo(safeFlyCF(spos, 4))
						interactInst(Scan.santa)
						local sp = firstPart(Scan.santa)
						if sp then ExtraFarm.fireTouch(sp) end
						task.wait(1)
						CandyCfg.deliveryResetAt = 0
						CandyCfg.holdingGifts = true
						CandyCfg.deliveryCount = 0
						table.clear(chimneySkip)
						invCache.at = -100
						return true
					end
				end
			end
			return false
		end

		-- Kiem tra tui qua (Tag ChristmasGiftSack hoac tuong tac Santa Claus + SantasGiftPile)
		local sacks = CollectionService:GetTagged("ChristmasGiftSack")
		if #sacks > 0 then CandyCfg.holdingGifts = true end

		local santaTarget = Scan.giftPile or Scan.santa
		if santaTarget and santaTarget.Parent and not CandyCfg.holdingGifts then
			local spos = instPos(santaTarget)
			if spos then
				if (spos - hrp.Position).Magnitude > 14 then
					setStatus("Auto Candy: bay toi Santa Claus / SantasGiftPile...")
					moveTo(safeFlyCF(spos, 4))
					return true
				end
				setStatus("Auto Candy: nhan tui qua tu Santa Claus...")
				if Scan.santa then
					interactInst(Scan.santa)
					local sp = firstPart(Scan.santa)
					if sp then ExtraFarm.fireTouch(sp) end
				end
				if Scan.giftPile then
					interactInst(Scan.giftPile)
					local gp = firstPart(Scan.giftPile)
					if gp then ExtraFarm.fireTouch(gp) end
				end
				pcall(function()
					local rf = NetFolder and NetFolder:FindFirstChild("RF/InteractChristmasNPC")
					if rf then rf:InvokeServer("Santa Claus") end
				end)
				task.wait(0.85)
				CandyCfg.holdingGifts = true
				CandyCfg.deliveryCount = 0
				return true
			end
		end

		if (CandyCfg.deliveryCount or 0) >= 8 then
			CandyCfg.holdingGifts = false
			CandyCfg.deliveryResetAt = os.clock() + 30 * 60
			setStatus("Auto Candy: xong 8 ong khoi! Cho 30p hoac dung 10 Stockings...")
			return false
		end

		-- Chon mieng ong khoi that (ChristmasChimneyMouth): uu tien co Elf / sang -> gan nhat
		local best, bestPos, bd, bestScore
		for _, ch in ipairs(Scan.chimneys) do
			if ch.part and ch.part.Parent and isAboveWater(ch.part.Position) and not (chimneySkip[ch.part] and now < chimneySkip[ch.part]) then
				local pos = ch.part.Position
				local d = (pos - hrp.Position).Magnitude
				local score = (ch.hasElf and 2 or 0) + (ch.glowing and 1 or 0)
				if not best or score > bestScore or (score == bestScore and d < bd) then
					best, bestPos, bd, bestScore = ch, pos, d, score
				end
			end
		end
		if not best or not bestPos then return false end

		setStatus(("Auto Candy: chui mieng ong khoi (%d/8)..."):format(CandyCfg.deliveryCount + 1))
		-- 1. Bay muot den ngay tren mieng ong khoi (best.part chinh la Mouth!)
		local topPos = Vector3.new(bestPos.X, math.max(bestPos.Y + 3, 28), bestPos.Z)
		moveTo(CFrame.new(topPos + Vector3.new(0, 8, 0)))
		if not ExtraFarm.candy then return true end

		-- 2. Tat BanFloat & Noclip de roi THANG vao Mouth trigger (khong lo lung, khong xuyen xuong bien!)
		local hrp2 = getHRP()
		if hrp2 and best.part.Parent then
			hrp2.CFrame = CFrame.new(topPos)
			hrp2.AssemblyLinearVelocity = Vector3.zero
			setFloat(false)
			setSolidCollision(true)

			ExtraFarm.fireTouch(best.part)
			if best.prompt and best.prompt.Enabled then ExtraFarm.firePrompt(best.prompt) end
			interactInst(best.inst)

			-- Cho roi vao ong khoi / kich hoat ChristmasIndoors (toi da 2.4s)
			local entered = false
			for step = 1, 16 do
				if not ExtraFarm.candy then break end
				task.wait(0.15)
				local curHrp, curHum = getHRP()
				if not curHrp then break end
				if isCurrentlyIndoors() or (curHrp.Position - topPos).Magnitude > 22 then
					entered = true
					break
				end
				-- Giua chung neu chua tut xuong -> nhay nhe 1 cai + kich hoat Mouth
				if step == 6 and curHum then
					curHum.Jump = true
				end
				ExtraFarm.fireTouch(best.part)
				if not onSubmerged() and curHrp.Position.Y < 10 then
					curHrp.CFrame = CFrame.new(topPos + Vector3.new(0, 10, 0))
					curHrp.AssemblyLinearVelocity = Vector3.zero
					break
				end
			end

			if ExtraFarm.candy and entered then
				setStatus("Auto Candy: da vao trong nha -> giao qua vong trang!")
				task.wait(0.35)
				doInteriorChimneyTasks(80)
			end

			setSolidCollision(false)
			setFloat(true)
			local exitHrp = getHRP()
			if exitHrp and not onSubmerged() and exitHrp.Position.Y < 35 then
				exitHrp.CFrame = CFrame.new(exitHrp.Position.X, 50, exitHrp.Position.Z)
				exitHrp.AssemblyLinearVelocity = Vector3.zero
			end
		end

		chimneySkip[best.part] = os.clock() + 55
		CandyCfg.deliveryCount += 1
		CandyCfg.chimneysDone += 1
		return true
	end

	-- Dap Hop Qua That: Workspace.ChristmasGiftBoxes.ChristmasGiftBox (DUNG THANG NGANG MAT DAT DAM M1 MELEE!)
	local function sendM1Punch()
		pcall(function()
			local tool = player.Character and player.Character:FindFirstChildOfClass("Tool")
			if tool then tool:Activate() end
		end)
		-- Click chuot trai o mep phai man hinh (tranh click nham vao menu B.an Hub o goc trai!)
		pcall(function()
			local cam = workspace.CurrentCamera
			local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
			local cx, cy = math.floor(vp.X - 25), math.floor(vp.Y * 0.5)
			VIM:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
			task.wait(0.03)
			VIM:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
		end)
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton1(Vector2.new())
		end)
	end

	local function doGiftBox(boxEntry)
		if not boxEntry or not boxEntry.part or not boxEntry.part.Parent or not isAboveWater(boxEntry.part.Position) then return false end
		local bpos = boxEntry.part.Position
		CandyCfg.boxTargetPos = bpos
		CandyCfg.boxTargetAt = os.clock()
		setStatus("Auto Candy: bay toi Hop Qua de dam M1...")

		-- Dung thang tren mat tuyet cach hop 4 stud (KHONG bay cao hon hop 8 stud, KHONG chui dau xuong dat!)
		local standY = math.max(bpos.Y + 2.2, 11)
		local standPos = Vector3.new(bpos.X + 4.2, standY, bpos.Z)
		moveTo(CFrame.new(standPos))
		if not ExtraFarm.candy then return true end

		-- Bat Buso Haki + cam Vo (Melee)
		pcall(function()
			if CommF and player.Character and not player.Character:FindFirstChild("HasBuso") then
				CommF:InvokeServer("Buso")
			end
		end)
		equip("Melee")

		if boxEntry.hum and boxEntry.hum.Health > 0 then
			fightMobEx(boxEntry.inst, function() return "Auto Candy: dam Hop Qua " .. boxEntry.inst.Name end, nil, {
				stopCheck = function() return not ExtraFarm.candy end,
			})
		else
			local targetObj = boxEntry.inner or boxEntry.inst
			local tStart = os.clock()
			setStatus("Auto Candy: dang dam Hop Qua (M1)...")
			-- Dam lien tuc toi khi hop vo hoac toi da 6.5 giay
			while ExtraFarm.candy and boxEntry.inst.Parent and boxEntry.part.Parent and (os.clock() - tStart) < 6.5 do
				local curHrp = getHRP()
				if not curHrp then break end
				local pNow = boxEntry.part.Position
				local sy = math.max(pNow.Y + 2.2, 11)
				local sPos = Vector3.new(pNow.X + 4.0, sy, pNow.Z)
				-- Giu nhan vat DUNG THANG, mat nhin NGANG vao hop qua -> hitbox dam M1 trung 100%!
				curHrp.CFrame = CFrame.lookAt(sPos, Vector3.new(pNow.X, sy, pNow.Z))
				curHrp.AssemblyLinearVelocity = Vector3.zero

				-- 1. Dam M1 that (Tool:Activate + VirtualInputManager + VirtualUser)
				sendM1Punch()
				-- 2. Gui kem RegisterAttack / RegisterHit (phong truong hop hop nhan damage qua Net)
				if RegAttack and RegHit then
					pcall(function()
						RegAttack:FireServer(0.4)
						RegHit:FireServer(boxEntry.part, { { targetObj, boxEntry.part } })
					end)
				end
				-- 3. Touch / Prompt (neu hop mo bang cham)
				ExtraFarm.fireTouch(boxEntry.part)
				interactInst(boxEntry.inst)
				task.wait(0.18)
			end
		end

		boxSkip[boxEntry.part] = os.clock() + 15
		CandyCfg.giftsBroken += 1
		task.wait(0.35)
		scanWorld(true) -- Quet ngay HolidayRewardSpill & ChristmasGiftMob vua roi/chui ra!
		return true
	end

	-- ---- ESP 3 Mau (Do: Ong khoi | Vang: Hop Qua | Xanh: Quai [Elf]) ----
	local espMap = {}
	local function clearCandyESP()
		for _, hl in pairs(espMap) do
			if hl and hl.Parent then hl:Destroy() end
		end
		table.clear(espMap)
	end

	local function refreshCandyESP()
		clearCandyESP()
		if not CandyCfg.esp or not gui.Parent then return end
		local sc = scanWorld(false)
		for _, ch in ipairs(sc.chimneys) do
			if ch.inst and ch.inst.Parent and not espMap[ch.inst] then
				local hl = Instance.new("Highlight")
				hl.Name = "BanHubChimneyESP"
				hl.FillColor = Color3.fromRGB(244, 63, 94)
				hl.FillTransparency = 0.35
				hl.OutlineColor = Color3.fromRGB(255, 255, 255)
				hl.Parent = ch.inst
				espMap[ch.inst] = hl
			end
		end
		for _, b in ipairs(sc.boxes) do
			if b.inst and b.inst.Parent and not espMap[b.inst] then
				local hl = Instance.new("Highlight")
				hl.Name = "BanHubGiftESP"
				hl.FillColor = Color3.fromRGB(250, 204, 21)
				hl.FillTransparency = 0.35
				hl.OutlineColor = Color3.fromRGB(255, 255, 255)
				hl.Parent = b.inst
				espMap[b.inst] = hl
			end
		end
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			local myLv = getMyLevel()
			for _, m in ipairs(enemies:GetChildren()) do
				local h = m:FindFirstChildOfClass("Humanoid")
				if h and h.Health > 0 and not espMap[m] then
					local stripped = stripMobName and stripMobName(m.Name) or m.Name
					local special = isSpecialXmasMob(m.Name) or isSpecialXmasMob(stripped)
					local festive = special or isFestiveMobName(m.Name) or isFestiveMobName(stripped)
						or m:GetAttribute("Elf") == true or m:FindFirstChild("Elf") ~= nil
					if festive then
						local mlv = parseMobLevel(m)
						local okLv = (not CandyCfg.strictLevel100) or special or (myLv == 0) or (not mlv) or (math.abs(mlv - myLv) <= 100)
						if okLv then
							local hl = Instance.new("Highlight")
							hl.Name = "BanHubElfESP"
							hl.FillColor = Color3.fromRGB(34, 197, 94)
							hl.FillTransparency = 0.45
							hl.OutlineColor = Color3.fromRGB(255, 255, 255)
							hl.Parent = m
							espMap[m] = hl
						end
					end
				end
			end
		end
	end

	-- Vong lap chinh Auto Farm Candy (Su dung moveTo + setFloat + fightMobEx muot cua B.an hub)
	-- Uu tien: 1. Qua Vong XMAS -> 2. Candy roi -> 3. Present Goon/Runaway Elf -> 4. Ong Khoi -> 5. Hop Qua -> 6. Quai [Elf] (±100 cap)
	ExtraFarm._candyStep = function(hrp, hum)
		if not hrp or not hum then return end
		setSolidCollision(false)
		setFloat(true)
		if lowHp(hum) then retreatAndHeal(nil) return end

		local sc = scanWorld(false)
		local now = os.clock()

		-- 1. Tu nhat Qua Vong XMAS (Holiday Present co Highlight cau vong tai North Pole)
		if CandyCfg.claimXmasPresent then
			for _, b in ipairs(sc.boxes) do
				if b.hasHighlight and not b.hum and b.part and b.part.Parent and isAboveWater(b.part.Position) and not (boxSkip[b.part] and now < boxSkip[b.part]) then
					setStatus("Auto Candy: nhat Qua Vong XMAS (Holiday Gift)!")
					moveTo(safeFlyCF(b.part.Position, 4))
					interactInst(b.inst)
					ExtraFarm.fireTouch(b.part)
					boxSkip[b.part] = os.clock() + 12
					CandyCfg.giftsBroken += 1
					task.wait(0.35)
					return
				end
			end
		end

		-- 2. Nhat Candy roi tren mat dat
		local candy, cpos = nearestObj(sc.candies, 12000, candySkip)
		if candy and cpos and isAboveWater(cpos) then
			setStatus("Auto Candy: nhat Candy roi...")
			moveTo(safeFlyCF(cpos, 3))
			interactInst(candy)
			local cp = firstPart(candy)
			if cp then ExtraFarm.fireTouch(cp) end
			candySkip[candy] = os.clock() + 8
			task.wait(0.35)
			return
		end

		-- 3. Uu tien diet Present Goon / Runaway Elf / Krampus (chui ra tu Hop Qua hoac Boss)
		if CandyCfg.farmGift or CandyCfg.farmElf then
			local ambush = findFestiveMob(true, true)
			if ambush then
				fightMobEx(ambush, function() return "Auto Candy: diet " .. ambush.Name end, ambush.Name, {
					stopCheck = function() return not ExtraFarm.candy end,
				})
				return
			end
		end

		-- 4. Giao qua Ong Khoi o North Pole (10-70 Candy/nha, 8 nha/30p) — Tu dong bay toi North Pole neu chua tai!
		if CandyCfg.farmChimney then
			if #sc.chimneys > 0 or sc.santa then
				if doGiftDelivery(hrp) then return end
			elseif now >= (CandyCfg.deliveryResetAt or 0) and (CandyCfg.deliveryCount or 0) < 8 and (now - (CandyCfg.northPoleVisitedAt or -999)) > 45 then
				local npPos, npName = findNorthPolePos()
				if npPos then
					CandyCfg.northPoleVisitedAt = now
					setStatus("Auto Candy: bay toi " .. tostring(npName or "North Pole") .. " de giao ong khoi...")
					moveTo(safeFlyCF(npPos, 85))
					if not ExtraFarm.candy then return end
					task.wait(1.0)
					scanWorld(true)
					return
				end
			end
		end

		-- 5. Dap / Mo Hop Qua Giang Sinh (Gift Box -> 1-4 Candy + Stockings + spawn Runaway Elf)
		if CandyCfg.farmGift then
			local bestBox, bd
			for _, b in ipairs(sc.boxes) do
				if b.part and b.part.Parent and isAboveWater(b.part.Position) and not (boxSkip[b.part] and now < boxSkip[b.part]) then
					local d = (b.part.Position - hrp.Position).Magnitude
					if d <= 12000 and (not bd or d < bd) then
						bestBox, bd = b, d
					end
				end
			end
			if bestBox then
				if doGiftBox(bestBox) then return end
			end
		end

		-- 6. Farm quai [Elf] (loc chuan ±100 cap theo Wiki)
		if CandyCfg.farmElf then
			local mob = findFestiveMob(false, false)
			if mob then
				fightMobEx(mob, function() return "Auto Candy: danh " .. mob.Name end, mob.Name, {
					stopCheck = function() return not ExtraFarm.candy end,
				})
				return
			end
		end

		-- 7. Chi bay tuan tra dao khi bat tuy chon (tranh bay ra bien linh tinh!)
		if CandyCfg.patrolIslands then
			local islands = getPatrolIslands()
			if #islands > 0 then
				CandyCfg.patrolIdx = ((CandyCfg.patrolIdx or 0) % #islands) + 1
				local targetIsl = islands[CandyCfg.patrolIdx]
				if targetIsl and targetIsl.pos then
					setStatus(("Auto Candy: tuan tra dao [%s] (%d/%d)..."):format(
						targetIsl.name, CandyCfg.patrolIdx, #islands
					))
					moveTo(safeFlyCF(targetIsl.pos, 75))
					if not ExtraFarm.candy then return end
					task.wait(0.8)
					scanWorld(true)
					return
				end
			end
		end

		local cNum, sNum = getXmasInventory(false)
		setStatus(("Auto Candy (Lv.%d | %d Candy | %d Stockings | Gift:%d | OngKhoi:%d): cho spawn..."):format(
			getMyLevel(), cNum, sNum, #sc.boxes, #sc.chimneys
		))
		task.wait(1.2)
	end

	-- ---- Auto Roll Trai (Gacha thuong + Festive Gacha bang Candy) ----
	local FESTIVE_BOXES = {
		"FestiveGacha", "ChristmasGacha", "WinterGacha", "HolidayGacha",
		"CandyGacha", "Festive", "FestiveZioles", "ZiolesFestive",
		"Christmas2026Gacha", "XmasGacha", "HolidayGacha2026",
	}
	local festiveCache = { name = nil, at = -999, failed = {}, nextTry = 0 }

	local function getGachaRF()
		if not NetFolder then return nil end
		return NetFolder:FindFirstChild("RF/GachaNetworkRF")
	end

	local function checkBoxRF(rf, boxName)
		local ok, chk = pcall(function()
			return rf:InvokeServer({ Context = "Check", BoxName = boxName, SpokeNPC = "Blox Fruit Gacha" })
		end)
		if ok and type(chk) == "table" then return chk end
		return nil
	end

	local function discoverFestiveBox()
		if festiveCache.name and (os.clock() - festiveCache.at) < 300 then return festiveCache.name end
		local rf = getGachaRF()
		if not rf then return nil end
		festiveCache.at = os.clock()
		local names, order = {}, {}
		local function add(n)
			if type(n) == "string" and n ~= "" and n ~= "ZiolesGacha" and not names[n] and not festiveCache.failed[n] then
				names[n] = true
				table.insert(order, n)
			end
		end
		for _, n in ipairs(FESTIVE_BOXES) do add(n) end
		pcall(function()
			local seen = 0
			for _, d in ipairs(RS:GetDescendants()) do
				seen += 1
				if seen > 6000 then break end
				local ln = d.Name:lower()
				if ln:find("gacha") or ln:find("festive") then add(d.Name) end
			end
		end)
		for _, n in ipairs(order) do
			local chk = checkBoxRF(rf, n)
			local okBox = false
			if chk then
				local price = type(chk.Price) == "table" and tonumber(chk.Price.Value) or nil
				okBox = (price == 250) or (chk.Candy ~= nil) or (type(chk.Price) == "table" and chk.Price.Candy ~= nil)
			end
			if okBox then
				festiveCache.name = n
				return n
			end
			festiveCache.failed[n] = true
		end
		festiveCache.name = nil
		return nil
	end

	ExtraFarm._festiveRoll = function()
		if os.clock() < (festiveCache.nextTry or 0) then return false end
		local rf = getGachaRF()
		if not rf then return false end
		if getCandyCount() < 250 then
			festiveCache.nextTry = os.clock() + 15
			return false
		end
		local box = discoverFestiveBox()
		if not box then
			festiveCache.nextTry = os.clock() + 120
			return false
		end
		local chk = checkBoxRF(rf, box)
		if not chk then return false end
		if type(chk.Cooldown) == "table" and chk.Cooldown.RequirementMet == false then return false end
		if type(chk.Price) == "table" and chk.Price.RequirementMet == false then return false end
		local okP, res = pcall(function()
			return rf:InvokeServer({ Context = "Purchase", BoxName = box, SpokeNPC = "Blox Fruit Gacha" })
		end)
		local success = okP and (res == true or (type(res) == "table" and not res.ErrorMessage))
		festiveCache.nextTry = os.clock() + 15
		if success then
			setStatus("Auto Roll Trai: da roll Festive Gacha bang Candy!")
			if ExtraFarm._storeAllFruits then task.spawn(ExtraFarm._storeAllFruits) end
			return true
		end
		return false
	end

	-- ---- GUI toggles & nut nhanh (Tab Fruit / Shop — Giữ gọn, sạch, đồng bộ B.an hub) ----
	makeSection("Su Kien Giang Sinh 2026 (Candy — Ong Khoi / Gift / Elf)", shopPage, 900)
	ExtraFarm._toggles.candy = makeToggle(shopPage, "Auto Farm Candy (Tong hop Giang Sinh)", false, function(on)
		if on then stopOtherFarms("candy") end
		ExtraFarm.candy = on
		if on then
			table.clear(chimneySkip)
			table.clear(boxSkip)
			setStatus("Auto Candy: dang quet Ong khoi / Hop qua / [Elf]...")
		else
			setSolidCollision(false)
			if not isBusy() then
				setFloat(false)
				setStatus("Tat Auto Candy")
			end
		end
	end, 901)
	makeToggle(shopPage, "  + Farm Ong Khoi Bac Cuc (8 nha / 30p)", true, function(on)
		CandyCfg.farmChimney = on
	end, 902)
	makeToggle(shopPage, "  + Farm Hop Qua (Gift Box + Goon / Runaway Elf)", true, function(on)
		CandyCfg.farmGift = on
	end, 903)
	makeToggle(shopPage, "  + Farm Quai [Elf] (Chuan Wiki ±100 cap)", true, function(on)
		CandyCfg.farmElf = on
	end, 904)
	makeToggle(shopPage, "  + Tu Nhat Qua Vong XMAS (Holiday Present)", true, function(on)
		CandyCfg.claimXmasPresent = on
	end, 905)
	makeToggle(shopPage, "  + Loc [Elf] ±100 cap (Quy tac Wiki)", true, function(on)
		CandyCfg.strictLevel100 = on
		if CandyCfg.esp then refreshCandyESP() end
	end, 906)
	makeToggle(shopPage, "  + Tu Doi 10 Stockings Reset 8 Ong Khoi", false, function(on)
		CandyCfg.autoResetStockings = on
	end, 907)
	makeToggle(shopPage, "  + Tu Bay Tuan Tra Dao (khi het hop)", false, function(on)
		CandyCfg.patrolIslands = on
	end, 908)
	makeToggle(shopPage, "ESP 3 Mau (Do: Ong khoi | Vang: Gift | Xanh: Elf)", false, function(on)
		CandyCfg.esp = on
		if on then refreshCandyESP() else clearCandyESP() end
	end, 909)

	local xmasRow1 = makeRow2(shopPage, 910)
	local btnSanta = makeButton("Bay toi Santa Claus", xmasRow1)
	btnSanta.MouseButton1Click:Connect(function()
		task.spawn(function()
			local sc = scanWorld(true)
			local targetPos = (sc.santa and sc.santa.Parent) and instPos(sc.santa) or nil
			if not targetPos then
				local npPos, npName = findNorthPolePos()
				if npPos then
					setStatus("Dang bay toi " .. tostring(npName or "North Pole") .. " de tim Santa...")
					setFloat(true)
					Mover.active = true
					moveTo(CFrame.new(npPos + Vector3.new(0, 65, 0)))
					task.wait(1.0)
					sc = scanWorld(true)
					targetPos = (sc.santa and sc.santa.Parent) and instPos(sc.santa) or npPos
					moveTo(CFrame.new(targetPos + Vector3.new(0, 3, -4)))
					Mover.active = false
					if not isBusy() then setFloat(false) end
					setStatus(sc.santa and "Da toi Santa Claus!" or "Da toi North Pole!")
					return
				end
				setStatus("Khong thay North Pole / Santa! Bam icon hop qua tren la ban de qua North Pole truoc.")
				return
			end
			setStatus("Dang bay toi Santa Claus...")
			setFloat(true)
			Mover.active = true
			moveTo(CFrame.new(targetPos + Vector3.new(0, 3, -4)))
			Mover.active = false
			if not isBusy() then setFloat(false) end
			setStatus("Da toi Santa Claus!")
		end)
	end)
	local btnTree = makeButton("Bay toi Tree Elf", xmasRow1)
	btnTree.MouseButton1Click:Connect(function()
		task.spawn(function()
			local sc = scanWorld(true)
			local targetPos = (sc.treeElf and sc.treeElf.Parent) and instPos(sc.treeElf) or nil
			if not targetPos then
				local npPos = findNorthPolePos()
				if npPos then
					setStatus("Dang bay toi North Pole tim Tree Elf...")
					setFloat(true)
					Mover.active = true
					moveTo(CFrame.new(npPos + Vector3.new(0, 65, 0)))
					task.wait(1.0)
					sc = scanWorld(true)
					targetPos = (sc.treeElf and sc.treeElf.Parent) and instPos(sc.treeElf) or npPos
					moveTo(CFrame.new(targetPos + Vector3.new(0, 3, -4)))
					Mover.active = false
					if not isBusy() then setFloat(false) end
					setStatus(sc.treeElf and "Da toi Tree Elf!" or "Da toi North Pole!")
					return
				end
				setStatus("Khong thay Tree Elf trong vung tai.")
				return
			end
			setStatus("Dang bay toi Tree Elf (Cong Krampus)...")
			setFloat(true)
			Mover.active = true
			moveTo(CFrame.new(targetPos + Vector3.new(0, 3, -4)))
			Mover.active = false
			if not isBusy() then setFloat(false) end
			setStatus("Da toi Tree Elf!")
		end)
	end)

	local xmasRow2 = makeRow2(shopPage, 911)
	local btnResetCh = makeButton("Reset Dem 8 Ong Khoi", xmasRow2)
	btnResetCh.MouseButton1Click:Connect(function()
		CandyCfg.holdingGifts = false
		CandyCfg.deliveryCount = 0
		CandyCfg.deliveryResetAt = 0
		CandyCfg.northPoleVisitedAt = -999
		table.clear(chimneySkip)
		table.clear(boxSkip)
		setStatus("Da reset dem 8 ong khoi & cooldown hop qua!")
	end)
	local btnDebugXmas = makeButton("Quet & Copy Debug", xmasRow2)
	btnDebugXmas.MouseButton1Click:Connect(function()
		local sc = scanWorld(true)
		local cNum, sNum = getXmasInventory(true)
		local mobValid = findFestiveMob(false, false)
		local npPos, npName = findNorthPolePos()
		local islands = getPatrolIslands()
		local lines = {
			("Lv.%d | Candy:%d | Stockings:%d | NP:%s | Islands:%d | Chimneys:%d | Gifts:%d | Santa:%s | Elf:%s"):format(
				getMyLevel(), cNum, sNum, tostring(npName or "none"), #islands,
				#sc.chimneys, #sc.boxes,
				sc.santa and sc.santa.Name or "none",
				mobValid and mobValid.Name or "none"
			)
		}
		for i = 1, math.min(5, #sc.chimneys) do
			table.insert(lines, "CHIMNEY: " .. sc.chimneys[i].inst:GetFullName())
		end
		for i = 1, math.min(5, #sc.boxes) do
			table.insert(lines, "GIFT: " .. sc.boxes[i].inst:GetFullName())
		end
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			local cnt = 0
			for _, m in ipairs(enemies:GetChildren()) do
				cnt += 1
				if cnt <= 5 then
					local h = m:FindFirstChildOfClass("Humanoid")
					table.insert(lines, "ENEMY: " .. m.Name .. " | Disp=" .. tostring(h and h.DisplayName or ""))
				end
			end
		end
		local txt = table.concat(lines, "\n")
		if type(setclipboard) == "function" then pcall(setclipboard, txt) end
		setStatus(lines[1])
	end)

	makeToggle(shopPage, "Auto Roll Trai (Gacha thuong + Festive Candy)", false, function(on)
		CandyCfg.autoRoll = on
		if on then setStatus("Auto Roll Trai: bat dau roll Gacha...") end
	end, 912)
	makeToggle(shopPage, "Tu Cat Trai Vao Ruong (Auto Store)", false, function(on)
		CandyCfg.autoStore = on
		FruitCfg.autoStore = on
		ExtraFarm.autoStore = on
		if ExtraFarm._autoStoreToggle then
			pcall(function() ExtraFarm._autoStoreToggle.Set(on, true) end)
		end
		if on and ExtraFarm._storeAllFruits then task.spawn(ExtraFarm._storeAllFruits) end
	end, 913)

	-- Vong lap Auto Roll Trai + Tu Cat Ruong + ESP 3 mau
	task.spawn(function()
		local lastTry = 0
		local lastEsp = 0
		while gui.Parent do
			local now = os.clock()
			if CandyCfg.esp and (now - lastEsp) >= 2.5 then
				lastEsp = now
				pcall(refreshCandyESP)
			end
			if CandyCfg.autoRoll and (now - lastTry) >= 10 then
				lastTry = now
				local rolled = false
				if ExtraFarm._festiveRoll then
					local okF, resF = pcall(ExtraFarm._festiveRoll)
					rolled = okF and resF == true
				end
				if not rolled and ExtraFarm._tryRollGacha then
					local cd = ExtraFarm._isGachaOnCooldown and ExtraFarm._isGachaOnCooldown()
					if not cd then
						pcall(ExtraFarm._tryRollGacha, true, not isBusy())
					end
				end
			end
			if CandyCfg.autoStore and ExtraFarm._storeAllFruits then
				local n = ExtraFarm._storeAllFruits()
				if n and n > 0 and ExtraFarm._refreshFruitStock then
					pcall(ExtraFarm._refreshFruitStock)
				end
			end
			task.wait(1.5)
		end
		clearCandyESP()
	end)
end) if not _ok then warn("[B.an hub] Auto Candy:", _err) end end

-- ================= MISC / SETTINGS (TAB SETTINGS) =================
local Misc = {
	antiAfk = true,
	walkWater = false,
	noFog = false,
	whiteScreen = false,
	walkSpeed = 0, -- 0 = mac dinh game
	jumpPower = 0, -- 0 = mac dinh game
	conns = {},
}
local applyWalkWater
do local _ok, _err = pcall(function()
-- Anti-AFK (chong bi kick sau 20 phut treo farm)
table.insert(Misc.conns, player.Idled:Connect(function()
	if Misc.antiAfk and gui.Parent then
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
end))

-- WalkSpeed / JumpPower / Walk on Water loop
local origWaterSize
applyWalkWater = function(on)
	local map = workspace:FindFirstChild("Map")
	local wp = map and map:FindFirstChild("WaterBase-Plane")
	if wp and wp:IsA("BasePart") then
		if not origWaterSize then origWaterSize = wp.Size end
		wp.Size = on and Vector3.new(1000, 112, 1000) or (origWaterSize or Vector3.new(1000, 80, 1000))
	end
end

local origFogEnd = Lighting.FogEnd
local function applyNoFog(on)
	if on then
		Lighting.FogEnd = 100000
		for _, v in ipairs(Lighting:GetDescendants()) do
			if v:IsA("Atmosphere") then v.Density = 0 end
		end
	else
		Lighting.FogEnd = origFogEnd
	end
end

table.insert(Misc.conns, RunService.Heartbeat:Connect(function()
	if not gui.Parent then return end
	local _, hum = getHRP()
	if hum then
		if Misc.walkSpeed > 0 and hum.WalkSpeed ~= Misc.walkSpeed then
			hum.WalkSpeed = Misc.walkSpeed
		end
		if Misc.jumpPower > 0 and hum.JumpPower ~= Misc.jumpPower then
			hum.UseJumpPower = true
			hum.JumpPower = Misc.jumpPower
		end
	end
end))

makeSection("Chong Kick & Ho tro di chuyen", settingsPage)
makeToggle(settingsPage, "Anti-AFK (chong kick 20 phut)", true, function(on)
	Misc.antiAfk = on
end)
makeToggle(settingsPage, "Di tren mat nuoc (Walk on Water)", false, function(on)
	Misc.walkWater = on
	applyWalkWater(on)
end)

local moveRow = makeRow2(settingsPage)
local WS_LIST = { 0, 45, 65, 90, 120 }
local wsBtn = makeButton("WalkSpeed: Mac dinh", moveRow)
wsBtn.MouseButton1Click:Connect(function()
	local i = table.find(WS_LIST, Misc.walkSpeed) or 1
	Misc.walkSpeed = WS_LIST[i % #WS_LIST + 1]
	wsBtn.Text = "WalkSpeed: " .. (Misc.walkSpeed == 0 and "Mac dinh" or tostring(Misc.walkSpeed))
end)

local JP_LIST = { 0, 80, 120, 160 }
local jpBtn = makeButton("JumpPower: Mac dinh", moveRow)
jpBtn.MouseButton1Click:Connect(function()
	local i = table.find(JP_LIST, Misc.jumpPower) or 1
	Misc.jumpPower = JP_LIST[i % #JP_LIST + 1]
	jpBtn.Text = "JumpPower: " .. (Misc.jumpPower == 0 and "Mac dinh" or tostring(Misc.jumpPower))
end)

makeSection("Do hoa & Treo AFK", settingsPage)
makeToggle(settingsPage, "Xoa suong mu (No Fog)", false, function(on)
	Misc.noFog = on
	applyNoFog(on)
end)
makeToggle(settingsPage, "Man Hinh Trang AFK (tiet kiem CPU/GPU)", false, function(on)
	Misc.whiteScreen = on
	pcall(function() RunService:Set3dRenderingEnabled(not on) end)
end)
local fpsBtn = makeButton("Giam Lag / FPS Boost (tat bong & hieu ung)", settingsPage)
fpsBtn.MouseButton1Click:Connect(function()
	pcall(function()
		Lighting.GlobalShadows = false
		Lighting.FogEnd = 100000
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		for _, v in ipairs(workspace:GetDescendants()) do
			if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
				v.Enabled = false
			elseif v:IsA("BasePart") then
				v.CastShadow = false
			end
		end
	end)
	setStatus("Da bat FPS Boost!")
end)

makeSection("Cau hinh Hub", settingsPage)
local cfgRow = makeRow2(settingsPage)
local saveBtn = makeButton("Luu Cai Dat", cfgRow)
saveBtn.MouseButton1Click:Connect(function()
	saveSettings()
	setStatus("Da luu cai dat!")
end)
local resetCfgBtn = makeButton("Xoa Cai Dat Da Luu", cfgRow)
resetCfgBtn.MouseButton1Click:Connect(function()
	pcall(function() if isfile and delfile and isfile(SETTINGS_FILE) then delfile(SETTINGS_FILE) end end)
	setStatus("Da xoa file cai dat!")
end)
makeStatusLabel(settingsPage)
end) if not _ok then warn("[B.an hub] Settings:", _err) end end

-- ================= CHOI NHIEU CUA SO / MULTI-ACC (TAB MULTI-ACC) =================
do local _ok, _err = pcall(function()
	local GuiService = game:GetService("GuiService")
	local MULTI_DIR = "banhub_multi"
	local SAFE_USER = player.Name:gsub("[^%w_%-]", "_")
	local MY_FILE = MULTI_DIR .. "/acc_" .. SAFE_USER .. ".json"
	local MAIN_FILE = MULTI_DIR .. "/main.json"
	local CMD_FILE = MULTI_DIR .. "/cmd.json"

	local Multi = {
		autoFollow = false,
		slaveSync = true,
		lowCpu = false,
		autoRejoin = true,
		autoQueue = true,
		fpsCap = 60,
		uiScale = 1.0,
		lastCmdId = "",
		rejoining = false,
		conns = {},
	}
	ExtraFarm.Multi = Multi

	local function ensureMultiDir()
		pcall(function()
			if isfolder and makefolder and not isfolder(MULTI_DIR) then
				makefolder(MULTI_DIR)
			end
		end)
	end
	ensureMultiDir()

	local function readJson(path)
		if not (isfile and readfile and isfile(path)) then return nil end
		local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
		return (ok and type(data) == "table") and data or nil
	end

	local function writeJson(path, tbl)
		ensureMultiDir()
		pcall(function()
			if writefile then writefile(path, HttpService:JSONEncode(tbl)) end
		end)
	end

	-- Khoi tao lastCmdId de khong chay lai lenh cu khi vua mo Hub
	do
		local oldCmd = readJson(CMD_FILE)
		if oldCmd and oldCmd.id then Multi.lastCmdId = tostring(oldCmd.id) end
	end

	local lastQueueAt = 0
	local function queueHubReload()
		if os.clock() - lastQueueAt < 1.5 then return end
		lastQueueAt = os.clock()
		ExtraFarm.clearQueue()
		ExtraFarm.queueReload()
	end

	-- Chu dong nap san queue_on_teleport ngay khi mo Hub (phong truong hop chuyen SV / Reconnect dot ngot)
	if Multi.autoQueue then
		queueHubReload()
	end

	-- Tu dong queue_on_teleport khi chuyen server/Sea
	table.insert(Multi.conns, player.OnTeleport:Connect(function(state)
		if Multi.autoQueue and (state == Enum.TeleportState.Started or state == Enum.TeleportState.InProgress) then
			saveSettings()
			queueHubReload()
		end
	end))

	-- Lop phu man hinh den sieu nhe cho che do treo nhieu cua so (Low-CPU Overlay)
	local afkOverlay = Instance.new("Frame")
	afkOverlay.Name = "BanHubMultiOverlay"
	afkOverlay.Size = UDim2.fromScale(1, 1)
	afkOverlay.BackgroundColor3 = Color3.fromRGB(10, 11, 16)
	afkOverlay.BorderSizePixel = 0
	afkOverlay.ZIndex = 900
	afkOverlay.Visible = false
	afkOverlay.Parent = gui

	local afkTitle = Instance.new("TextLabel")
	afkTitle.Size = UDim2.new(1, -40, 0, 34)
	afkTitle.Position = UDim2.new(0, 20, 0.34, 0)
	afkTitle.BackgroundTransparency = 1
	setFont(afkTitle, "Michroma", Enum.FontWeight.Regular, Enum.Font.GothamBlack)
	afkTitle.TextSize = 20
	afkTitle.TextColor3 = C.cyan
	afkTitle.Text = "B.AN HUB  •  MULTI-ACC LOW CPU"
	afkTitle.ZIndex = 901
	afkTitle.Parent = afkOverlay

	local afkStats = Instance.new("TextLabel")
	afkStats.Size = UDim2.new(1, -40, 0, 90)
	afkStats.Position = UDim2.new(0, 20, 0.42, 0)
	afkStats.BackgroundTransparency = 1
	setFont(afkStats, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
	afkStats.TextSize = 18
	afkStats.TextColor3 = C.text
	afkStats.TextWrapped = true
	afkStats.Text = ""
	afkStats.ZIndex = 901
	afkStats.Parent = afkOverlay

	local afkExitBtn = Instance.new("TextButton")
	afkExitBtn.Size = UDim2.fromOffset(210, 38)
	afkExitBtn.Position = UDim2.new(0.5, -105, 0.62, 0)
	afkExitBtn.BackgroundColor3 = C.btn
	afkExitBtn.Text = "Tat Che Do Man Hinh Den"
	setFont(afkExitBtn, "TitilliumWeb", Enum.FontWeight.Bold, Enum.Font.GothamBold)
	afkExitBtn.TextSize = 15
	afkExitBtn.TextColor3 = C.text
	afkExitBtn.ZIndex = 902
	afkExitBtn.Parent = afkOverlay
	corner(afkExitBtn, 8)
	addStroke(afkExitBtn, C.cyan, 1.2, 0.25)

	local lowCpuToggle
	local function setLowCpu(on)
		Multi.lowCpu = on
		afkOverlay.Visible = on
		pcall(function() RunService:Set3dRenderingEnabled(not on) end)
		if type(setfpscap) == "function" then
			pcall(setfpscap, on and 15 or Multi.fpsCap)
		end
		if on then
			pcall(function()
				Lighting.GlobalShadows = false
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Misc.antiAfk = true
		end
	end
	afkExitBtn.MouseButton1Click:Connect(function()
		if lowCpuToggle then lowCpuToggle.Set(false) else setLowCpu(false) end
	end)

	-- Ghi trang thai heartbeat cua cua so nay moi 3s
	local function writeMyHeartbeat()
		local lv, beli, frags, df = 0, 0, 0, ""
		pcall(function()
			lv = player.Data.Level.Value
			beli = player.Data.Beli.Value
			frags = player.Data.Fragments.Value
			df = player.Data.DevilFruit.Value
		end)
		local cap = player:GetAttribute("LevelCap") or math.max(2800, lv)
		local mainInfo = readJson(MAIN_FILE)
		local isMain = mainInfo and mainInfo.user == player.Name
		local statusTxt = pinnedStatus and pinnedStatus.Text:gsub("^Trang thai:%s*", "") or "San sang"
		writeJson(MY_FILE, {
			user = player.Name,
			sea = SEA,
			placeId = game.PlaceId,
			jobId = game.JobId,
			level = lv,
			cap = cap,
			beli = beli,
			frags = frags,
			fruit = df,
			status = statusTxt,
			isMain = isMain and true or false,
			ts = os.time(),
		})
		if isMain then
			writeJson(MAIN_FILE, {
				user = player.Name,
				sea = SEA,
				placeId = game.PlaceId,
				jobId = game.JobId,
				ts = os.time(),
			})
		end
		if afkOverlay.Visible then
			afkStats.Text = ("%s  |  %s  |  Lv.%d / Cap %d\nBeli: $%d  |  Fragments: %d  |  FPS: 15\n%s"):format(
				player.Name, SEA_NAME, lv, cap, beli, frags, statusTxt
			)
		end
	end

	-- Doc danh sach tat ca cua so dang online trong workspace/banhub_multi
	local multiListLbl
	local function scanOnlineWindows(cleanStale)
		ensureMultiDir()
		local now = os.time()
		local mainInfo = readJson(MAIN_FILE)
		local mainUser = mainInfo and mainInfo.user or nil
		local rows = {}
		local okL, files = pcall(function() return listfiles and listfiles(MULTI_DIR) or {} end)
		if okL and type(files) == "table" then
			for _, f in ipairs(files) do
				if tostring(f):match("acc_[^/\\]+%.json$") then
					local d = readJson(f)
					if d and d.user and d.ts then
						local age = now - (tonumber(d.ts) or 0)
						if age <= 25 then
							table.insert(rows, d)
						elseif cleanStale and age > 60 and delfile then
							pcall(delfile, f)
						end
					end
				end
			end
		end
		table.sort(rows, function(a, b)
			local am = (a.user == mainUser) and 0 or 1
			local bm = (b.user == mainUser) and 0 or 1
			if am ~= bm then return am < bm end
			return tostring(a.user) < tostring(b.user)
		end)
		if multiListLbl then
			local lines = {
				("Cua so dang hoat dong: %d  |  Acc Chinh: %s"):format(#rows, mainUser or "(Chua dat)"),
				("File cai dat rieng: %s"):format(SETTINGS_FILE),
			}
			for i, d in ipairs(rows) do
				if i <= 6 then
					local roleTag = (d.user == mainUser) and "[CHINH]" or "[PHU]"
					local meTag = (d.user == player.Name) and " (Ban)" or ""
					local srvTag = (d.jobId == game.JobId) and "Cung SV" or ("Khac SV")
					table.insert(lines, ("%s %s%s | S%d Lv.%d | %s | %s"):format(
						roleTag, tostring(d.user), meTag, tonumber(d.sea) or 1,
						tonumber(d.level) or 0, srvTag, tostring(d.status or ""):sub(1, 26)
					))
				end
			end
			if #rows > 6 then
				table.insert(lines, ("... va %d cua so khac"):format(#rows - 6))
			end
			multiListLbl.Text = table.concat(lines, "\n")
			local h = math.clamp(38 + math.min(#rows, 7) * 18, 76, 170)
			multiListLbl.Size = UDim2.new(1, 0, 0, h)
		end
		return rows, mainInfo
	end

	-- Vao cung server voi Acc Chinh
	local function joinMainServer(silent)
		local mainInfo = readJson(MAIN_FILE)
		if not mainInfo or not mainInfo.user then
			if not silent then setStatus("Chua dat Acc Chinh! Bam 'Dat lam Acc Chinh' o cua so chinh.") end
			return
		end
		if mainInfo.user == player.Name then
			if not silent then setStatus("Cua so nay dang la Acc Chinh!") end
			return
		end
		if os.time() - (tonumber(mainInfo.ts) or 0) > 40 then
			if not silent then setStatus("Acc Chinh (" .. mainInfo.user .. ") dang offline!") end
			return
		end
		if mainInfo.jobId == game.JobId and mainInfo.placeId == game.PlaceId then
			if not silent then setStatus("Da o cung Server voi " .. mainInfo.user .. "!") end
			return
		end
		if mainInfo.placeId and mainInfo.jobId and mainInfo.jobId ~= "" then
			setStatus(("Dang theo Acc Chinh (%s - Sea %d)..."):format(mainInfo.user, tonumber(mainInfo.sea) or SEA))
			saveSettings()
			queueHubReload()
			local okT, errT = pcall(function()
				TeleportService:TeleportToPlaceInstance(mainInfo.placeId, mainInfo.jobId, player)
			end)
			if not okT and not silent then
				setStatus("Loi theo Acc Chinh: " .. tostring(errT))
			end
		end
	end

	-- Gui / Nhan lenh dong bo tat ca cua so (Broadcast)
	local function sendBroadcast(action, label)
		local id = tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999))
		Multi.lastCmdId = id
		writeJson(CMD_FILE, {
			id = id,
			sender = player.Name,
			action = action,
			ts = os.time(),
		})
		setStatus("Da gui lenh dong bo: " .. (label or action))
	end

	local function handleBroadcastAction(action, sender)
		setStatus(("Nhan lenh [%s] tu %s"):format(action, tostring(sender)))
		if action == "farm_on" then
			if farmToggle then farmToggle.Set(true) end
		elseif action == "farm_off" then
			if farmToggle then farmToggle.Set(false) end
			if stopOtherFarms then stopOtherFarms("none") end
		elseif action == "raid_on" then
			if raidToggle then raidToggle.Set(true) end
		elseif action == "secret_on" then
			if ExtraFarm._toggles and ExtraFarm._toggles.secret then ExtraFarm._toggles.secret.Set(true) end
		elseif action == "kaitun_on" then
			if ExtraFarm._toggles and ExtraFarm._toggles.kaitun then ExtraFarm._toggles.kaitun.Set(true) end
		elseif action == "fruit_on" then
			if ExtraFarm._toggles and ExtraFarm._toggles.fruitFarm then ExtraFarm._toggles.fruitFarm.Set(true) end
		elseif action == "hop_low" then
			task.spawn(hopNow)
		elseif action == "lowcpu_on" then
			if lowCpuToggle then lowCpuToggle.Set(true) end
		elseif action == "lowcpu_off" then
			if lowCpuToggle then lowCpuToggle.Set(false) end
		elseif action == "rejoin" then
			saveSettings()
			queueHubReload()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
		end
	end

	-- Tu dong Rejoin khi bi Kick / Mat ket noi
	local function triggerAutoRejoin(reason)
		if not Multi.autoRejoin or Multi.rejoining then return end
		Multi.rejoining = true
		warn("[B.an hub] Phat hien mat ket noi / kick (" .. tostring(reason) .. ") -> Tu Rejoin sau 3s...")
		saveSettings()
		lastQueueAt = 0
		queueHubReload()
		task.delay(3, function()
			local okR = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player) end)
			task.wait(4)
			if not okR or game.JobId ~= "" then
				pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
			end
			task.wait(6)
			Multi.rejoining = false
		end)
	end

	pcall(function()
		table.insert(Multi.conns, GuiService.ErrorMessageChanged:Connect(function()
			local msg = GuiService:GetErrorMessage()
			if msg and msg ~= "" then triggerAutoRejoin(msg) end
		end))
	end)
	pcall(function()
		local promptOverlay = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
			and game:GetService("CoreGui").RobloxPromptGui:FindFirstChild("promptOverlay")
		if promptOverlay then
			table.insert(Multi.conns, promptOverlay.ChildAdded:Connect(function(ch)
				if ch.Name == "ErrorPrompt" then triggerAutoRejoin("ErrorPrompt") end
			end))
		end
	end)

	-- Vong lap heartbeat + lang nghe Broadcast + Auto Follow Acc Chinh
	task.spawn(function()
		local tickCnt = 0
		while gui.Parent do
			writeMyHeartbeat()
			tickCnt += 1
			if tickCnt % 2 == 1 then
				scanOnlineWindows(tickCnt % 10 == 1)
			end
			-- Kiem tra lenh Broadcast tu cua so khac
			if Multi.slaveSync then
				local cmd = readJson(CMD_FILE)
				if cmd and cmd.id and tostring(cmd.id) ~= Multi.lastCmdId then
					Multi.lastCmdId = tostring(cmd.id)
					if cmd.sender ~= player.Name and (os.time() - (tonumber(cmd.ts) or 0)) <= 15 then
						task.spawn(handleBroadcastAction, tostring(cmd.action), cmd.sender)
					end
				end
			end
			-- Auto Follow Acc Chinh (moi 12s)
			if Multi.autoFollow and tickCnt % 4 == 0 and not Hop.busy then
				joinMainServer(true)
			end
			task.wait(3)
		end
	end)

	-- ---- UI TAB MULTI-ACC ----
	makeSection("Trang Thai Cac Cua So (Multi-Window)", multiPage, 1)

	multiListLbl = Instance.new("TextLabel")
	multiListLbl.Size = UDim2.new(1, 0, 0, 84)
	multiListLbl.BackgroundColor3 = C.card
	multiListLbl.BorderSizePixel = 0
	multiListLbl.LayoutOrder = 2
	setFont(multiListLbl, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
	multiListLbl.TextSize = 13
	multiListLbl.TextWrapped = true
	multiListLbl.TextXAlignment = Enum.TextXAlignment.Left
	multiListLbl.TextYAlignment = Enum.TextYAlignment.Top
	multiListLbl.TextColor3 = C.text
	multiListLbl.Text = "Dang quet cac cua so B.an Hub..."
	multiListLbl.Parent = multiPage
	corner(multiListLbl, 7)
	addStroke(multiListLbl, C.border, 1, 0.3)
	local mlPad = Instance.new("UIPadding")
	mlPad.PaddingLeft = UDim.new(0, 10)
	mlPad.PaddingRight = UDim.new(0, 10)
	mlPad.PaddingTop = UDim.new(0, 6)
	mlPad.Parent = multiListLbl

	local mRow1 = makeRow2(multiPage, 3)
	local setMainBtn = makeButton("Dat lam Acc Chinh (Main)", mRow1)
	setMainBtn.MouseButton1Click:Connect(function()
		writeJson(MAIN_FILE, {
			user = player.Name,
			sea = SEA,
			placeId = game.PlaceId,
			jobId = game.JobId,
			ts = os.time(),
		})
		writeMyHeartbeat()
		scanOnlineWindows(false)
		setStatus("Da dat " .. player.Name .. " lam Acc Chinh!")
	end)
	local refreshWinBtn = makeButton("Lam moi Danh sach", mRow1)
	refreshWinBtn.MouseButton1Click:Connect(function()
		writeMyHeartbeat()
		local rows = scanOnlineWindows(true)
		setStatus("Dang mo " .. #rows .. " cua so B.an Hub")
	end)

	makeSection("Mo Them Cua So & Dong Bo Server", multiPage, 10)
	local mRowLaunch = makeRow2(multiPage, 11)
	local copyLaunchBtn = makeButton("Copy Link Mo Cua So Moi", mRowLaunch)
	copyLaunchBtn.MouseButton1Click:Connect(function()
		local link = ("roblox://experiences/start?placeId=%d&gameInstanceId=%s"):format(game.PlaceId, game.JobId)
		if type(setclipboard) == "function" then
			pcall(setclipboard, link)
			setStatus("Da copy link mo cua so! Nhan Win+R -> Ctrl+V -> Enter (can Fishstrap/RAM)")
		else
			setStatus(link)
		end
	end)
	local copyAutoBtn = makeButton("Copy Code Autoexec Hub", mRowLaunch)
	copyAutoBtn.MouseButton1Click:Connect(function()
		local code = ExtraFarm.getReloadCode()
		if type(setclipboard) == "function" then
			pcall(setclipboard, code)
			setStatus("Da copy code! Dan vao thu muc autoexec cua Executor de tu mo Hub.")
		else
			setStatus(code)
		end
	end)

	local mRow2 = makeRow2(multiPage, 12)
	local joinMainBtn = makeButton("Vao cung SV Acc Chinh", mRow2)
	joinMainBtn.MouseButton1Click:Connect(function() joinMainServer(false) end)
	local copyJobBtn = makeButton("Copy JobId Server nay", mRow2)
	copyJobBtn.MouseButton1Click:Connect(function()
		if type(setclipboard) == "function" then
			pcall(setclipboard, game.JobId)
			setStatus("Da copy JobId: " .. game.JobId:sub(1, 14) .. "...")
		else
			setStatus("JobId: " .. game.JobId)
		end
	end)

	-- O nhap JobId + nut Vao Server thu cong
	local jobRow = Instance.new("Frame")
	jobRow.Size = UDim2.new(1, 0, 0, 34)
	jobRow.BackgroundTransparency = 1
	jobRow.LayoutOrder = 13
	jobRow.Parent = multiPage

	local jobBox = Instance.new("TextBox")
	jobBox.Size = UDim2.new(1, -118, 1, 0)
	jobBox.BackgroundColor3 = C.card
	jobBox.BorderSizePixel = 0
	jobBox.ClearTextOnFocus = false
	jobBox.Text = ""
	jobBox.PlaceholderText = "Dan JobId server muon vao..."
	jobBox.PlaceholderColor3 = C.sub
	jobBox.TextColor3 = C.text
	setFont(jobBox, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
	jobBox.TextSize = 13
	jobBox.TextXAlignment = Enum.TextXAlignment.Left
	jobBox.TextTruncate = Enum.TextTruncate.AtEnd
	jobBox.Parent = jobRow
	corner(jobBox, 7)
	addStroke(jobBox, C.border, 1, 0.35)
	local jbPad = Instance.new("UIPadding")
	jbPad.PaddingLeft = UDim.new(0, 10)
	jbPad.PaddingRight = UDim.new(0, 8)
	jbPad.Parent = jobBox

	local jobGoBtn = makeButton("Vao JobId", jobRow)
	jobGoBtn.Size = UDim2.new(0, 112, 1, 0)
	jobGoBtn.Position = UDim2.new(1, -112, 0, 0)
	jobGoBtn.MouseButton1Click:Connect(function()
		local jid = (jobBox.Text or ""):gsub("%s+", "")
		if #jid < 10 then
			setStatus("JobId khong hop le! Hay dan JobId day du.")
			return
		end
		setStatus("Dang vao server " .. jid:sub(1, 12) .. "...")
		saveSettings()
		queueHubReload()
		local okJ, errJ = pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, jid, player)
		end)
		if not okJ then setStatus("Loi vao JobId: " .. tostring(errJ)) end
	end)

	makeToggle(multiPage, "Tu dong vao cung Server Acc Chinh (Auto Follow)", false, function(on)
		Multi.autoFollow = on
		if on then task.spawn(joinMainServer, false) end
	end, 14)

	makeSection("Dieu Khien Dong Bo Tat Ca Cua So", multiPage, 20)
	makeToggle(multiPage, "Nhan lenh dong bo tu Acc Chinh (Slave Sync)", true, function(on)
		Multi.slaveSync = on
	end, 21)

	local bRow1 = makeRow2(multiPage, 22)
	makeButton("Bat Farm tat ca", bRow1).MouseButton1Click:Connect(function() sendBroadcast("farm_on", "Bat Farm tat ca") end)
	makeButton("Tat Farm tat ca", bRow1).MouseButton1Click:Connect(function() sendBroadcast("farm_off", "Tat Farm tat ca") end)

	local bRow2 = makeRow2(multiPage, 23)
	makeButton("Bat Kaitun tat ca", bRow2).MouseButton1Click:Connect(function() sendBroadcast("kaitun_on", "Bat Kaitun tat ca") end)
	makeButton("Bat Secret tat ca", bRow2).MouseButton1Click:Connect(function() sendBroadcast("secret_on", "Bat Secret tat ca") end)

	local bRow2b = makeRow2(multiPage, 23)
	makeButton("Bat Raid tat ca", bRow2b).MouseButton1Click:Connect(function() sendBroadcast("raid_on", "Bat Raid tat ca") end)
	makeButton("Hop It Nguoi tat ca", bRow2b).MouseButton1Click:Connect(function() sendBroadcast("hop_low", "Hop server it nguoi tat ca") end)

	local bRow3 = makeRow2(multiPage, 24)
	makeButton("Man Hinh Den tat ca", bRow3).MouseButton1Click:Connect(function() sendBroadcast("lowcpu_on", "Man hinh den tat ca") end)
	makeButton("Tat Man Hinh Den all", bRow3).MouseButton1Click:Connect(function() sendBroadcast("lowcpu_off", "Tat man hinh den tat ca") end)

	local bRow4 = makeRow2(multiPage, 25)
	makeButton("Bat Farm Trai tat ca", bRow4).MouseButton1Click:Connect(function() sendBroadcast("fruit_on", "Bat Farm Trai tat ca") end)
	makeButton("Rejoin tat ca cua so", bRow4).MouseButton1Click:Connect(function() sendBroadcast("rejoin", "Rejoin tat ca") end)

	makeSection("Toi Uu Treo Nhieu Cua So (CPU / RAM / UI)", multiPage, 30)
	local optRow = makeRow2(multiPage, 31)
	local FPS_CAPS = { 10, 15, 24, 30, 60, 0 }
	local fpsCapBtn = makeButton("Gioi han FPS: 60", optRow)
	fpsCapBtn.MouseButton1Click:Connect(function()
		local i = table.find(FPS_CAPS, Multi.fpsCap) or 5
		Multi.fpsCap = FPS_CAPS[i % #FPS_CAPS + 1]
		fpsCapBtn.Text = "Gioi han FPS: " .. (Multi.fpsCap == 0 and "Khong GH" or tostring(Multi.fpsCap))
		if type(setfpscap) == "function" and not Multi.lowCpu then
			pcall(setfpscap, Multi.fpsCap)
		end
	end)

	local mainUiScale = Instance.new("UIScale")
	local initScale = 1.0
	pcall(function()
		local cam = workspace.CurrentCamera
		if cam then
			local vp = cam.ViewportSize
			if vp.X < 720 or vp.Y < 470 then
				initScale = math.clamp(math.min((vp.X - 24) / WIN_W, (vp.Y - 24) / WIN_H), 0.58, 0.92)
			end
		end
	end)
	Multi.uiScale = initScale
	mainUiScale.Scale = initScale
	mainUiScale.Parent = main
	local UI_SCALES = { { 1.0, "100%" }, { 0.85, "85%" }, { 0.72, "72%" }, { 0.62, "62%" } }
	local scaleIdx = 1
	local scaleBtn = makeButton(("Co bang UI: %d%%"):format(math.floor(initScale * 100 + 0.5)), optRow)
	scaleBtn.MouseButton1Click:Connect(function()
		scaleIdx = scaleIdx % #UI_SCALES + 1
		Multi.uiScale = UI_SCALES[scaleIdx][1]
		mainUiScale.Scale = Multi.uiScale
		scaleBtn.Text = "Co bang UI: " .. UI_SCALES[scaleIdx][2]
	end)

	lowCpuToggle = makeToggle(multiPage, "Che do Treo Nhieu Acc (FPS 15 + Tat 3D + HUD)", false, function(on)
		setLowCpu(on)
	end, 32)

	makeToggle(multiPage, "Tu dong Rejoin khi bi Kick / Mat ket noi", true, function(on)
		Multi.autoRejoin = on
	end, 33)

	makeToggle(multiPage, "Tu dong chay lai Hub khi chuyen Server/Sea", true, function(on)
		Multi.autoQueue = on
	end, 34)

	local multiTip = Instance.new("TextLabel")
	multiTip.Size = UDim2.new(1, 0, 0, 56)
	multiTip.BackgroundColor3 = C.card
	multiTip.BorderSizePixel = 0
	multiTip.LayoutOrder = 35
	setFont(multiTip, "TitilliumWeb", Enum.FontWeight.Regular, Enum.Font.Gotham)
	multiTip.TextSize = 12
	multiTip.TextWrapped = true
	multiTip.TextXAlignment = Enum.TextXAlignment.Left
	multiTip.TextColor3 = C.sub
	multiTip.Text = "Meo: Mo nhieu cua so bang LDPlayer / RAM / Fishstrap, chay Hub tren tung cua so (Rosemary / Solara / Delta...). Moi acc tu luu file cai dat rieng va dong bo qua workspace/banhub_multi/."
	multiTip.Parent = multiPage
	corner(multiTip, 7)
	addStroke(multiTip, C.border, 1, 0.4)
	local mtPad = Instance.new("UIPadding")
	mtPad.PaddingLeft = UDim.new(0, 10)
	mtPad.PaddingRight = UDim.new(0, 10)
	mtPad.Parent = multiTip

	ExtraFarm._cleanupMulti = function()
		if Multi.lowCpu then pcall(setLowCpu, false) end
		if type(setfpscap) == "function" then pcall(setfpscap, 60) end
		for _, c in ipairs(Multi.conns) do pcall(function() c:Disconnect() end) end
		table.clear(Multi.conns)
		pcall(function() if isfile and delfile and isfile(MY_FILE) then delfile(MY_FILE) end end)
	end
end) if not _ok then warn("[B.an hub] Multi-Acc:", _err) end end

-- ================= KAITUN 1-CLICK (FULL SEA 1 -> SEA 3 + FULL MELEE & KIEM + LV 3000) =================
do local _ok, _err = pcall(function()
	local KAITUN_FILE = "banhub_kaitun_" .. player.Name:gsub("[^%w_%-]", "_") .. ".json"
	local Kaitun = {
		autoStats = true,
		autoHaki = true,
		autoMelee = true,
		autoSwords = true,
		autoSea = true,
		autoLv3000 = true,
		autoCodes = true,
		status = "San sang (1 click de treo tu Sea 1 -> Sea 3)",
		curMelee = "?",
		curMeleeMas = 0,
		nextMelee = "?",
		ownedSwordCount = 0,
	}
	ExtraFarm.Kaitun = Kaitun

	local savedKaitun = { mastered = {}, codesDone = false, boughtAbilities = {} }
	pcall(function()
		if isfile and readfile and isfile(KAITUN_FILE) then
			local d = HttpService:JSONDecode(readfile(KAITUN_FILE))
			if type(d) == "table" then
				savedKaitun.mastered = type(d.mastered) == "table" and d.mastered or {}
				savedKaitun.codesDone = d.codesDone == true
				savedKaitun.boughtAbilities = type(d.boughtAbilities) == "table" and d.boughtAbilities or {}
			end
		end
	end)
	local function saveKaitunData()
		pcall(function()
			if writefile then writefile(KAITUN_FILE, HttpService:JSONEncode(savedKaitun)) end
		end)
	end

	-- Chuoi Vo (Fighting Styles) tu Sea 1 -> Godhuman / Sanguine Art
	local MELEE_CHAIN = {
		{ name = "Dark Step", sea = 1, beli = 150000, frags = 0, targetMas = 300, targetMasHigh = 400, args = { "BuyBlackLeg" }, npc = "Dark Step Teacher" },
		{ name = "Electric", sea = 1, beli = 500000, frags = 0, targetMas = 300, targetMasHigh = 400, args = { "BuyElectro" }, npc = "Mad Scientist" },
		{ name = "Water Kung Fu", sea = 1, beli = 750000, frags = 0, targetMas = 300, targetMasHigh = 400, args = { "BuyFishmanKarate" }, npc = "Water Kung-fu Teacher" },
		{ name = "Dragon Breath", sea = 2, beli = 0, frags = 1500, targetMas = 300, targetMasHigh = 400, args = { "BlackbeardReward", "DragonClaw", "2" } },
		{ name = "Superhuman", sea = 2, beli = 3000000, frags = 0, targetMas = 400, targetMasHigh = 400, args = { "BuySuperhuman" } },
		{ name = "Death Step", sea = 2, beli = 2500000, frags = 5000, targetMas = 400, targetMasHigh = 400, args = { "BuyDeathStep" } },
		{ name = "Sharkman Karate", sea = 2, beli = 2500000, frags = 5000, targetMas = 400, targetMasHigh = 400, args = { "BuySharkmanKarate" } },
		{ name = "Electric Claw", sea = 3, beli = 3000000, frags = 5000, targetMas = 400, targetMasHigh = 400, args = { "BuyElectricClaw" } },
		{ name = "Dragon Talon", sea = 3, beli = 3000000, frags = 5000, targetMas = 400, targetMasHigh = 400, args = { "BuyDragonTalon" } },
		{ name = "Godhuman", sea = 3, beli = 5000000, frags = 5000, targetMas = 400, targetMasHigh = 400, args = { "BuyGodhuman" } },
		{ name = "Sanguine Art", sea = 3, beli = 5000000, frags = 5000, targetMas = 400, targetMasHigh = 400, args = { "BuySanguineArt" } },
	}

	-- Kiem mua truc tiep trong Shop (mua khi du tien du phong)
	local SHOP_SWORDS = {
		{ name = "Katana", sea = 1, beli = 1000, minLv = 30 },
		{ name = "Cutlass", sea = 1, beli = 1000, minLv = 30 },
		{ name = "Dual Katana", sea = 1, beli = 12000, minLv = 100 },
		{ name = "Iron Mace", sea = 1, beli = 25000, minLv = 150 },
		{ name = "Triple Katana", sea = 1, beli = 60000, minLv = 250 },
		{ name = "Pipe", sea = 1, beli = 100000, minLv = 350 },
		{ name = "Dual-Headed Blade", sea = 1, beli = 400000, minLv = 500 },
		{ name = "Soul Cane", sea = 1, beli = 750000, minLv = 600 },
		{ name = "Bisento", sea = 1, beli = 1000000, minLv = 650 },
	}

	-- Boss rot Kiem / Chia khoa theo tung Sea (tu dong san khi xuat hien & chua so huu)
	local SWORD_BOSSES = {
		-- Sea 1 (ho tro ca ten cu lan ten moi Update 30)
		{ sea = 1, boss = "Saber Expert", item = "Saber", minLv = 200 },
		{ sea = 1, boss = "The Saw", item = "Shark Saw", minLv = 100 },
		{ sea = 1, boss = "Saw", item = "Shark Saw", minLv = 100 },
		{ sea = 1, boss = "Warden", item = "Warden's Sword", minLv = 220 },
		{ sea = 1, boss = "Chief Warden", item = "Warden's Sword", minLv = 220 },
		{ sea = 1, boss = "Lightning God", item = "Pole (1st Form)", minLv = 550 },
		{ sea = 1, boss = "Thunder God", item = "Pole (1st Form)", minLv = 550 },
		{ sea = 1, boss = "Sky Warlord", item = "Bazooka", minLv = 475 },
		{ sea = 1, boss = "Wysper", item = "Bazooka", minLv = 475 },
		-- Sea 2
		{ sea = 2, boss = "Awakened Ice Admiral", item = "Rengoku", minLv = 1350, alsoFor = "Death Step" },
		{ sea = 2, boss = "Tide Keeper", item = "Dragon Trident", minLv = 1450, alsoFor = "Sharkman Karate" },
		{ sea = 2, boss = "Fajita", item = "Gravity Cane", minLv = 850 },
		{ sea = 2, boss = "Smoke Admiral", item = "Jitte", minLv = 1150 },
		{ sea = 2, boss = "Order", item = "Koko", minLv = 1250 },
		-- Sea 3
		{ sea = 3, boss = "Longma", item = "Tushita", minLv = 2000 },
		{ sea = 3, boss = "Cake Queen", item = "Buddy Sword", minLv = 2150 },
		{ sea = 3, boss = "Beautiful Pirate", item = "Canvander", minLv = 1950 },
		{ sea = 3, boss = "Captain Elephant", item = "Twin Hooks", minLv = 1850 },
		{ sea = 3, boss = "Cake Prince", item = "Spikey Trident", minLv = 2200 },
		{ sea = 3, boss = "Dough King", item = "Spikey Trident", minLv = 2200 },
		{ sea = 3, boss = "Soul Reaper", item = "Hallow Scythe", minLv = 2000 },
		{ sea = 3, boss = "rip_indra True Form", item = "Dark Dagger", minLv = 2000 },
	}

	local invCache = { swords = {}, items = {}, mats = {}, ts = 0 }
	local function refreshInventory(force)
		if not force and (os.clock() - invCache.ts < 12) then return invCache end
		invCache.ts = os.clock()
		local swords, items, mats = {}, {}, {}
		local okI, list = pcall(function() return CommF:InvokeServer("getInventory") end)
		if okI and type(list) == "table" then
			for _, v in ipairs(list) do
				if type(v) == "table" and v.Name then
					items[v.Name] = v
					if v.Type == "Sword" then swords[v.Name] = v.Mastery or 0 end
					if v.Type == "Material" then mats[v.Name] = v.Count or 1 end
				end
			end
		end
		for _, cont in ipairs({ player.Backpack, player.Character }) do
			if cont then
				for _, t in ipairs(cont:GetChildren()) do
					if t:IsA("Tool") then
						items[t.Name] = items[t.Name] or { Name = t.Name, Type = t.ToolTip }
						if t.ToolTip == "Sword" then
							local lvObj = t:FindFirstChild("Level")
							swords[t.Name] = lvObj and lvObj.Value or (swords[t.Name] or 0)
						end
					end
				end
			end
		end
		invCache.swords, invCache.items, invCache.mats = swords, items, mats
		local cnt = 0
		for _ in pairs(swords) do cnt += 1 end
		Kaitun.ownedSwordCount = cnt
		return invCache
	end

	local function getCurrentMelee()
		for _, cont in ipairs({ player.Character, player.Backpack }) do
			if cont then
				for _, t in ipairs(cont:GetChildren()) do
					if t:IsA("Tool") and t.ToolTip == "Melee" then
						local lvObj = t:FindFirstChild("Level")
						local mas = lvObj and lvObj.Value or 0
						Kaitun.curMelee = t.Name
						Kaitun.curMeleeMas = mas
						return t.Name, mas
					end
				end
			end
		end
		return Kaitun.curMelee, Kaitun.curMeleeMas
	end

	local function hasToolNamed(name)
		return (player.Backpack and player.Backpack:FindFirstChild(name))
			or (player.Character and player.Character:FindFirstChild(name))
	end

	-- Tu dong tang chi so thong minh (Melee + Defense can bang, sau do qua Sword)
	local function kaitunAutoStats()
		if not Kaitun.autoStats then return end
		pcall(function()
			local pts = player.Data.Points.Value
			if pts <= 0 then return end
			local st = player.Data.Stats
			local lvCap = math.max(2550, player:GetAttribute("LevelCap") or 2800)
			local mLv = st.Melee.Level.Value
			local dLv = st.Defense.Level.Value
			local sLv = st.Sword.Level.Value
			local pick = "Melee"
			if mLv >= lvCap and dLv >= lvCap then
				pick = (sLv < lvCap) and "Sword" or "Demon Fruit"
			elseif dLv < mLv then
				pick = "Defense"
			else
				pick = "Melee"
			end
			CommF:InvokeServer("AddPoint", pick, math.min(pts, 25))
		end)
	end

	-- Tu dong mua ky nang co ban (Geppo / Buso / Soru / Ken)
	local lastGearCheck = 0
	local meleeFailUntil = {} -- chong spam khi 1 mon vo can dieu kien / NPC
	local meleeNpcTried = {}
	local pendingMeleeNpc = nil
	local function kaitunAutoHakiAndGear(force)
		if not force and (os.clock() - lastGearCheck < 18) then return end
		lastGearCheck = os.clock()
		local lv, beli, frags = 1, 0, 0
		pcall(function()
			lv = player.Data.Level.Value
			beli = player.Data.Beli.Value
			frags = player.Data.Fragments.Value
		end)

		if Kaitun.autoHaki then
			local abils = {
				{ key = "Geppo", minBeli = 10000, minLv = 10, args = { "BuyHaki", "Geppo" }, isHaki = true },
				{ key = "Buso", minBeli = 25000, minLv = 15, args = { "BuyHaki", "Buso" }, isHaki = true },
				{ key = "Soru", minBeli = 100000, minLv = 50, args = { "BuyHaki", "Soru" }, isHaki = true },
				{ key = "Ken", minBeli = 750000, minLv = 300, args = { "KenTalk", "Buy" }, isKen = true },
			}
			for _, a in ipairs(abils) do
				if not savedKaitun.boughtAbilities[a.key] and lv >= a.minLv and beli >= a.minBeli then
					if a.isKen then
						local okS, resS = pcall(function() return CommF:InvokeServer("KenTalk", "Start") end)
						if okS and resS == 0 then
							savedKaitun.boughtAbilities[a.key] = true
							saveKaitunData()
						else
							local okA, resA = pcall(function() return CommF:InvokeServer("KenTalk", "Buy") end)
							if okA and (resA == 0 or resA == true) then
								savedKaitun.boughtAbilities[a.key] = true
								saveKaitunData()
							end
						end
					else
						local okA, resA = pcall(function() return CommF:InvokeServer(table.unpack(a.args)) end)
						local sA = tostring(resA or ""):lower()
						-- BuyHaki: 1 = vua hoc, 2 = da hoc san
						if okA and (resA == 1 or resA == 2 or resA == true or sA:find("already") or sA:find("bought")) then
							savedKaitun.boughtAbilities[a.key] = true
							saveKaitunData()
						end
					end
					task.wait(0.2)
				end
			end
		end

		-- Tu dong cay Mastery & mua chuoi Vo (Dark Step -> Godhuman -> Sanguine Art)
		if Kaitun.autoMelee then
			local curName, curMas = getCurrentMelee()
			local reqMas = (SEA >= 2) and 400 or 300
			if curName and curName ~= "Combat" and curMas >= reqMas and not savedKaitun.mastered[curName] then
				savedKaitun.mastered[curName] = curMas
				saveKaitunData()
			elseif curName and curName ~= "Combat" and curMas > (savedKaitun.mastered[curName] or 0) and curMas >= 300 then
				savedKaitun.mastered[curName] = curMas
				saveKaitunData()
			end

			-- Tim mon vo ke tiep chua dat Mastery muc tieu va co the mua o Sea hien tai
			local curEntry
			for _, st in ipairs(MELEE_CHAIN) do
				if st.name == curName then curEntry = st break end
			end
			local curDone = (curName == "Combat")
				or (curEntry and curMas >= ((SEA >= 2) and curEntry.targetMasHigh or curEntry.targetMas))

			local nextTarget
			local now = os.clock()
			for _, st in ipairs(MELEE_CHAIN) do
				local needMas = (SEA >= 2) and st.targetMasHigh or st.targetMas
				local mDone = (savedKaitun.mastered[st.name] or 0) >= needMas
				if st.sea <= SEA and not mDone and now >= (meleeFailUntil[st.name] or 0) then
					nextTarget = st
					break
				end
			end
			if not nextTarget then
				for _, st in ipairs(MELEE_CHAIN) do
					local needMas = (SEA >= 2) and st.targetMasHigh or st.targetMas
					local mDone = (savedKaitun.mastered[st.name] or 0) >= needMas
					if st.sea <= SEA and not mDone then
						nextTarget = st
						break
					end
				end
			end
			Kaitun.nextMelee = nextTarget and (nextTarget.name .. " (" .. ((SEA >= 2) and nextTarget.targetMasHigh or nextTarget.targetMas) .. " Mas)") or "Full Vo Sea " .. SEA

			if curDone and nextTarget and nextTarget.name ~= curName and now >= (meleeFailUntil[nextTarget.name] or 0) then
				if beli >= nextTarget.beli and frags >= nextTarget.frags then
					local okM, resM = pcall(function() return CommF:InvokeServer(table.unpack(nextTarget.args)) end)
					if okM then
						print("[B.an hub][Kaitun] Mua/Doi vo:", nextTarget.name, "->", tostring(resM))
						task.wait(0.4)
						local afterName = getCurrentMelee()
						if afterName == nextTarget.name or resM == 1 then
							meleeFailUntil[nextTarget.name] = nil
						else
							-- Neu mua tu xa tra ve 0 (Update 30 co the yeu cau dung gan NPC / lam quest)
							if pendingMeleeNpc and pendingMeleeNpc.name == nextTarget.name then
								-- Dang cho _kaitunStep bay toi NPC, khong dat cooldown som
							elseif nextTarget.npc and not meleeNpcTried[nextTarget.name] then
								meleeNpcTried[nextTarget.name] = true
								pendingMeleeNpc = nextTarget
							else
								meleeFailUntil[nextTarget.name] = os.clock() + 600
								print("[B.an hub][Kaitun] Tam bo qua mua", nextTarget.name, "10p (can dieu kien/NPC rieng, res=" .. tostring(resM) .. ")")
							end
						end
					end
				end
			end
		end

		-- Tu dong mua Kiem Shop, Legendary Sword Dealer (TTK), Midnight Blade
		if Kaitun.autoSwords then
			local inv = refreshInventory(force)
			-- 1. Shop Swords (dung Sea hien tai, giu lai 250k du phong cho Vo/Haki)
			for _, sw in ipairs(SHOP_SWORDS) do
				if sw.sea == SEA and not inv.swords[sw.name] and lv >= sw.minLv and beli >= (sw.beli + 250000) then
					pcall(function() CommF:InvokeServer("BuyItem", sw.name) end)
					beli -= sw.beli
					task.wait(0.25)
				end
			end
			-- 2. Sea 2: Legendary Sword Dealer (Shisui / Saddi / Wando) + TTK + Midnight Blade
			if SEA == 2 then
				if beli >= 2000000 then
					local okD, dealerSword = pcall(function() return CommF:InvokeServer("LegendarySwordDealer", "1") end)
					if okD and type(dealerSword) == "string" and (dealerSword == "Shisui" or dealerSword == "Saddi" or dealerSword == "Wando") then
						if not inv.swords[dealerSword] then
							pcall(function() CommF:InvokeServer("LegendarySwordDealer", "2") end)
							setStatus("Kaitun: Da mua kiem huyen thoai " .. dealerSword .. "!")
						end
					end
					if not inv.swords["True Triple Katana"]
						and (inv.swords["Shisui"] or 0) >= 300
						and (inv.swords["Saddi"] or 0) >= 300
						and (inv.swords["Wando"] or 0) >= 300 then
						pcall(function() CommF:InvokeServer("MysteriousMan", "2") end)
					end
				end
				if not inv.swords["Midnight Blade"] and (inv.mats["Ectoplasm"] or 0) >= 100 then
					pcall(function() CommF:InvokeServer("Ectoplasm", "Buy", 3) end)
				end
			end
		end
	end

	-- Auto Redeem Code x2 EXP (1 lan duy nhat moi acc khi bat Kaitun)
	local KAITUN_CODES = {
		"SUB2GAMERROBOT_EXP1", "Sub2CaptainMaui", "kittgaming", "Sub2Fer999", "Enyu_is_Pro",
		"Magicbus", "JCWK", "Starcodeheo", "Bluxxy", "Sub2NoobMaster123", "Sub2UncleKizaru",
		"Sub2Daigrock", "Axiore", "TantaiGaming", "StrawHatMaine", "Sub2OfficialNoobie",
		"TheGreatAce", "ADMINHACKED", "ADMINDARES", "TRIPLEABUSE", "SEATROLLING", "24NOADMIN",
		"REWARDFUN", "NEWTROLL", "SECRET_ADMIN", "EARN_FRUITS", "FIGHT4FRUIT", "NOEXPLOITER",
		"NOOB2ADMIN", "CODESLIDE", "ADMINFIGHT", "GIFTING_HOURS",
	}
	local function redeemCodesOnce()
		if not Kaitun.autoCodes or savedKaitun.codesDone then return end
		savedKaitun.codesDone = true
		saveKaitunData()
		task.spawn(function()
			local rem = RS:FindFirstChild("Remotes") and RS.Remotes:FindFirstChild("Redeem")
			if not rem then return end
			for _, code in ipairs(KAITUN_CODES) do
				pcall(function() rem:InvokeServer(code) end)
				task.wait(0.15)
			end
		end)
	end

	-- Sea 1: Tu dong giai nhiem vu Saber (Lv >= 200) - toa do dong Update 30 + chong ket
	local saberSkipUntil = 0
	local saberStateKey = ""
	local saberStateSince = 0
	local function touchWithTool(tool, part)
		if not (part and part:IsA("BasePart")) then return end
		ExtraFarm.fireTouch(part)
		local handle = tool and tool:FindFirstChild("Handle")
		if handle and handle:IsA("BasePart") and type(firetouchinterest) == "function" then
			pcall(function()
				firetouchinterest(handle, part, 0)
				task.wait(0.08)
				firetouchinterest(handle, part, 1)
			end)
		end
	end
	local function doSaberQuestStep(hum)
		if os.clock() < saberSkipUntil then return false end
		local prog
		pcall(function() prog = CommF:InvokeServer("ProQuestProgress") end)
		if type(prog) ~= "table" then return false end

		-- Dem so nut Jungle Plates chua giam
		local plates = workspace.Map:FindFirstChild("Jungle") and workspace.Map.Jungle:FindFirstChild("QuestPlates")
		local unpressedBtn, unpressedName = nil, nil
		local platesLeft = 0
		if plates then
			for _, pl in ipairs(plates:GetChildren()) do
				local btn = pl:FindFirstChild("Button")
				if btn and btn:IsA("BasePart") and btn.BrickColor ~= BrickColor.new("Camo") then
					platesLeft += 1
					if not unpressedBtn then
						unpressedBtn = btn
						unpressedName = pl.Name
					end
				end
			end
		end

		-- Anti-freeze guard: neu o cung 1 buoc Saber > 65s (du thoi gian bay xuyen dao) khong tien trien -> tam bo qua 5 phut de farm Level!
		local stateKey = table.concat({
			tostring(platesLeft),
			tostring(prog.UsedTorch == true),
			tostring(hasToolNamed("Torch") ~= nil),
			tostring(prog.UsedCup == true),
			tostring(hasToolNamed("Cup") ~= nil),
			tostring(prog.TalkedSon == true),
			tostring(prog.KilledMob == true),
			tostring(prog.UsedRelic == true),
			tostring(hasToolNamed("Relic") ~= nil),
		}, "|")
		if stateKey ~= saberStateKey then
			saberStateKey = stateKey
			saberStateSince = os.clock()
		elseif (os.clock() - saberStateSince) > 65 then
			saberSkipUntil = os.clock() + 300
			saberStateKey = ""
			print("[B.an hub][Kaitun] Saber bi ket qua 65s o trang thai:", stateKey, "-> tam bo qua 5p de farm Level!")
			setStatus("Kaitun: Tam bo qua Saber (5p), quay lai farm Level...")
			return false
		end

		-- Buoc 1: Giam 5 nut Jungle Plates
		if unpressedBtn then
			Kaitun.status = "Saber: giam nut Jungle (" .. tostring(unpressedName) .. ")"
			setStatus(Kaitun.status)
			moveTo(unpressedBtn.CFrame + Vector3.new(0, 2, 0))
			ExtraFarm.fireTouch(unpressedBtn)
			task.wait(0.4)
			return true
		end

		-- Buoc 2: Lay Torch (Jungle.Torch) -> Dot cua nha Desert (Desert.Burn.Fire)
		if not prog.UsedTorch then
			Kaitun.status = "Saber: lay Torch & dot cua Desert"
			setStatus(Kaitun.status)
			if not hasToolNamed("Torch") then
				local jungle = workspace.Map:FindFirstChild("Jungle")
				local torchPart = jungle and jungle:FindFirstChild("Torch")
				local torchCF = (torchPart and torchPart:IsA("BasePart")) and (torchPart.CFrame + Vector3.new(0, 1.5, 0))
					or CFrame.new(-1679.3, 21.5, 170.8)
				moveTo(torchCF)
				if torchPart and torchPart:IsA("BasePart") then ExtraFarm.fireTouch(torchPart) end
				task.wait(0.8)
				return true
			end
			local t = hasToolNamed("Torch")
			if t and hum then hum:EquipTool(t) end
			-- Bay den nha bi mat Desert de stream Desert map va dot cua
			local desert = workspace.Map:FindFirstChild("Desert")
			local burn = desert and desert:FindFirstChild("Burn")
			local burnPart = (burn and (burn:FindFirstChild("Fire") or burn:FindFirstChildWhichIsA("BasePart")))
				or (desert and desert:FindFirstChild("DesertHouseSaber") and desert.DesertHouseSaber:FindFirstChild("Door"))
			local burnCF = (burnPart and burnPart:IsA("BasePart")) and (burnPart.CFrame + Vector3.new(0, 1.5, 0))
				or CFrame.new(1120.5, 2.5, 4388.7)
			moveTo(burnCF)
			if t and hum then hum:EquipTool(t) end
			desert = workspace.Map:FindFirstChild("Desert")
			burn = desert and desert:FindFirstChild("Burn")
			local firePart = burn and (burn:FindFirstChild("Fire") or burn:FindFirstChildWhichIsA("BasePart"))
			local doorPart = desert and desert:FindFirstChild("DesertHouseSaber") and desert.DesertHouseSaber:FindFirstChild("Door")
			touchWithTool(t, firePart)
			touchWithTool(t, doorPart)
			task.wait(1.5)
			return true
		end

		-- Buoc 3: Lay Cup (Desert.Cup) -> Hung nuoc hang tuyet (Ice.ParticleDrop.Water) -> Cho Sick Man
		if not prog.UsedCup then
			Kaitun.status = "Saber: lay Cup & cuu Sick Man"
			setStatus(Kaitun.status)
			if not hasToolNamed("Cup") then
				local desert = workspace.Map:FindFirstChild("Desert")
				local cupPart = desert and desert:FindFirstChild("Cup")
				local cupCF = (cupPart and cupPart:IsA("BasePart")) and (cupPart.CFrame + Vector3.new(0, 2, 0))
					or CFrame.new(1109.5, 4.0, 4402.9)
				moveTo(cupCF)
				desert = workspace.Map:FindFirstChild("Desert")
				cupPart = desert and desert:FindFirstChild("Cup")
				if cupPart and cupPart:IsA("BasePart") then ExtraFarm.fireTouch(cupPart) end
				task.wait(0.8)
				return true
			end
			local cup = hasToolNamed("Cup")
			if cup and hum then hum:EquipTool(cup) end
			-- Hung nuoc duoi giot nuoc hang tuyet (Ice.ParticleDrop.Water)
			local ice = workspace.Map:FindFirstChild("Ice")
			local pDrop = ice and ice:FindFirstChild("ParticleDrop")
			local waterPart = pDrop and (pDrop:FindFirstChild("Water") or pDrop:FindFirstChildWhichIsA("BasePart"))
			local waterCF = (waterPart and waterPart:IsA("BasePart")) and (waterPart.CFrame + Vector3.new(0, 1.5, 0))
				or CFrame.new(1330.1, 46.5, -1290.6)
			moveTo(waterCF)
			if cup and hum then hum:EquipTool(cup) end
			touchWithTool(cup, waterPart)
			task.wait(1.5)
			-- Noi chuyen Sick Man (thu tu xa truoc, chua duoc thi bay toi NPC Sick Man)
			local okS, resS = pcall(function() return CommF:InvokeServer("ProQuestProgress", "SickMan") end)
			if not (okS and resS == 0) then
				local sickCF = findNPC("Sick Man") or CFrame.new(1503.4, 79.0, -1297.6)
				moveTo(sickCF + Vector3.new(0, 2, 0))
				if cup and hum then hum:EquipTool(cup) end
				pcall(function() CommF:InvokeServer("ProQuestProgress", "SickMan") end)
			end
			task.wait(0.6)
			return true
		end

		-- Buoc 4: Noi chuyen Rich Man -> Danh Mob Leader -> Nhan Relic
		if not prog.TalkedSon then
			Kaitun.status = "Saber: noi chuyen Rich Man"
			setStatus(Kaitun.status)
			local okR, resR = pcall(function() return CommF:InvokeServer("ProQuestProgress", "RichSon") end)
			if not (okR and resR == 0) then
				local richCF = findNPC("Rich Man") or CFrame.new(-939.3, 28.0, 4114.8)
				moveTo(richCF + Vector3.new(0, 2, 0))
				pcall(function() CommF:InvokeServer("ProQuestProgress", "RichSon") end)
			end
			task.wait(0.6)
			return true
		end
		if not prog.KilledMob then
			Kaitun.status = "Saber: danh Mob Leader"
			setStatus(Kaitun.status)
			local ml = getMob("Mob Leader")
			if ml then
				saberStateSince = os.clock() -- dang danh Mob Leader -> khong tinh la bi ket
				fightMobEx(ml, function() return "Kaitun Saber: danh Mob Leader" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.kaitun end })
			else
				local rsMl = RS:FindFirstChild("Mob Leader")
				local mlPart = rsMl and (rsMl:FindFirstChild("HumanoidRootPart") or rsMl:FindFirstChildWhichIsA("BasePart"))
				local mlCF = mlPart and (mlPart.CFrame + Vector3.new(0, 10, 0)) or CFrame.new(-2880.7, 15.0, 5430.9)
				moveTo(mlCF)
				task.wait(1.2)
			end
			return true
		end
		if not prog.UsedRelic then
			Kaitun.status = "Saber: lay Relic & mo phong Saber Expert"
			setStatus(Kaitun.status)
			if not hasToolNamed("Relic") then
				pcall(function() CommF:InvokeServer("ProQuestProgress", "RichSon") end)
				task.wait(0.5)
				if not hasToolNamed("Relic") then
					local richCF = findNPC("Rich Man") or CFrame.new(-939.3, 28.0, 4114.8)
					moveTo(richCF + Vector3.new(0, 2, 0))
					pcall(function() CommF:InvokeServer("ProQuestProgress", "RichSon") end)
					task.wait(0.5)
				end
			end
			local rel = hasToolNamed("Relic")
			if rel and hum then hum:EquipTool(rel) end
			local jungle = workspace.Map:FindFirstChild("Jungle")
			local fin = jungle and jungle:FindFirstChild("Final")
			local holePart = fin and (fin:FindFirstChild("Handle") or fin:FindFirstChild("Part") or fin:FindFirstChildWhichIsA("BasePart"))
			local holeCF = (holePart and holePart:IsA("BasePart")) and (holePart.CFrame + Vector3.new(0, 1.5, 0))
				or CFrame.new(-1462.3, 45.5, 45.2)
			moveTo(holeCF)
			if rel and hum then hum:EquipTool(rel) end
			touchWithTool(rel, holePart)
			task.wait(1)
			return true
		end
		return false
	end

	-- Buoc xu ly chinh cua Kaitun 1-Click
	ExtraFarm._kaitunStep = function(hrp, hum)
		local lv = player.Data.Level.Value
		local cap = player:GetAttribute("LevelCap") or math.max(2800, lv)

		-- Luon giu vu khi chinh la Melee de cay Mastery chuoi Vo
		if Kaitun.autoMelee and Farm.weapon ~= "Melee" then
			Farm.weapon = "Melee"
		end

		redeemCodesOnce()
		kaitunAutoStats()
		kaitunAutoHakiAndGear(false)

		-- 0. Neu mua Vo tu xa that bai, thu bay toi NPC Thay Vo 1 lan duy nhat (co cooldown 10p neu van khong mua duoc)
		if pendingMeleeNpc and Kaitun.autoMelee then
			local st = pendingMeleeNpc
			pendingMeleeNpc = nil
			local npcCF = st.npc and findNPC(st.npc)
			if npcCF then
				Kaitun.status = "Kaitun: bay toi " .. st.npc .. " mua " .. st.name
				setStatus(Kaitun.status)
				moveTo(npcCF + Vector3.new(0, 3, 0))
				task.wait(0.4)
				local okN, resN = pcall(function() return CommF:InvokeServer(table.unpack(st.args)) end)
				print("[B.an hub][Kaitun] Mua vo tai NPC", st.npc, "->", tostring(okN), tostring(resN))
				task.wait(0.4)
				local afterName = getCurrentMelee()
				if afterName ~= st.name and resN ~= 1 then
					meleeFailUntil[st.name] = os.clock() + 600
					print("[B.an hub][Kaitun] Chua mua duoc", st.name, "tai NPC (res=" .. tostring(resN) .. ") -> tam bo qua 10p")
				end
				return
			else
				meleeFailUntil[st.name] = os.clock() + 600
			end
		end

		local inv = refreshInventory(false)

		-- 1. Xu ly cac Chia khoa dac biet dang cam trong tui (Sea 2: Hidden Key / Library Key / Water Key)
		if SEA == 2 and Kaitun.autoSwords then
			local hk = hasToolNamed("Hidden Key")
			if hk and not inv.swords["Rengoku"] then
				Kaitun.status = "Mo ruong an lay kiem Rengoku!"
				setStatus(Kaitun.status)
				if hum then hum:EquipTool(hk) end
				moveTo(CFrame.new(6571.1, 299.2, -6967.8))
				task.wait(1)
				refreshInventory(true)
				return
			end
			local lk = hasToolNamed("Library Key")
			if lk then
				Kaitun.status = "Mo cua Library (Death Step)!"
				setStatus(Kaitun.status)
				if hum then hum:EquipTool(lk) end
				moveTo(CFrame.new(6371.2, 296.6, -6841.3))
				task.wait(1)
				return
			end
			local wk = hasToolNamed("Water Key")
			if wk then
				Kaitun.status = "Nop Water Key cho Daigrock (Sharkman)!"
				setStatus(Kaitun.status)
				pcall(function() CommF:InvokeServer("BuySharkmanKarate", true) end)
				task.wait(1)
				return
			end
		end

		-- 2. Sea 1 -> Mo khoa & sang Sea 2 ngay khi dat Lv 700 (tru khi dang ve Sea 1 farm Secret Lv 2800->3000)
		if SEA == 1 and Kaitun.autoSea and lv >= 700 and lv < 2800 then
			Kaitun.status = "Mo khoa & chuyen sang Sea 2 (Lv." .. lv .. ")"
			local prog
			pcall(function() prog = CommF:InvokeServer("DressrosaQuestProgress") end)
			if type(prog) == "table" and prog.KilledIceAdmiral then
				setStatus("Kaitun: Da xong Ice Admiral -> chuyen sang Sea 2...")
				saveSettings()
				ExtraFarm.clearQueue()
				ExtraFarm.queueReload()
				pcall(function() CommF:InvokeServer("TravelDressrosa") end)
				task.wait(4)
				return
			end
			if type(prog) == "table" and not prog.TalkedDetective then
				setStatus("Kaitun Sea 2: noi chuyen Military Detective...")
				local cf = findNPC("Military Detective")
				if cf then moveTo(cf + Vector3.new(0, 3, 0)) end
				pcall(function() CommF:InvokeServer("DressrosaQuestProgress", "Detective") end)
				task.wait(1)
				return
			end
			if type(prog) == "table" and not prog.UsedKey then
				setStatus("Kaitun Sea 2: mo cua Ice Castle...")
				local k = hasToolNamed("Key")
				if k and hum then hum:EquipTool(k) end
				local iceDoor = workspace.Map:FindFirstChild("Ice") and workspace.Map.Ice:FindFirstChild("Door")
				local doorCF = (iceDoor and iceDoor:IsA("BasePart")) and (iceDoor.CFrame + Vector3.new(0, 2, 0)) or CFrame.new(1288.7, 37.5, -1361.1)
				moveTo(doorCF)
				if iceDoor and iceDoor:IsA("BasePart") then ExtraFarm.fireTouch(iceDoor) end
				pcall(function() CommF:InvokeServer("DressrosaQuestProgress", "UseKey") end)
				task.wait(1)
				return
			end
			local boss, sp = findSpawnedBoss("Ice Admiral")
			if boss and sp then
				fightMobEx(boss, function() return "Kaitun Sea 2: danh Ice Admiral" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.kaitun end })
			else
				setStatus("Kaitun Sea 2: cho Ice Admiral...")
				local iceDoor = workspace.Map:FindFirstChild("Ice") and workspace.Map.Ice:FindFirstChild("Door")
				local doorCF = (iceDoor and iceDoor:IsA("BasePart")) and (iceDoor.CFrame + Vector3.new(0, 2, 0)) or CFrame.new(1288.7, 37.5, -1361.1)
				moveTo(doorCF)
				task.wait(1.5)
			end
			return
		end

		-- 3. Sea 2 -> Mo khoa & sang Sea 3 ngay khi dat Lv 1500
		if SEA == 2 and Kaitun.autoSea and lv >= 1500 and lv < 2800 then
			Kaitun.status = "Mo khoa & chuyen sang Sea 3 (Lv." .. lv .. ")"
			local zProg
			pcall(function() zProg = CommF:InvokeServer("ZQuestProgress", "Check") end)
			if zProg == 1 then
				setStatus("Kaitun: Da xong rip_indra -> chuyen sang Sea 3...")
				saveSettings()
				ExtraFarm.clearQueue()
				ExtraFarm.queueReload()
				pcall(function() CommF:InvokeServer("TravelZou") end)
				task.wait(4)
				return
			end
			local bProg
			pcall(function() bProg = CommF:InvokeServer("BartiloQuestProgress", "Bartilo") end)
			if bProg == 0 then
				pcall(function() CommF:InvokeServer("StartQuest", "BartiloQuest", 1) end)
				local mob = getMob("Swan Pirate")
				if mob then
					fightMobEx(mob, function() return "Kaitun Sea 3: Bartilo Swan Pirate" end, "Swan Pirate", { stopCheck = function() return not ExtraFarm.kaitun end })
				else
					moveTo(CFrame.new(932.6, 156.1, 1180.2))
					task.wait(1)
				end
				return
			elseif bProg == 1 then
				local jeremy, sp = findSpawnedBoss("Jeremy")
				if jeremy and sp then
					fightMobEx(jeremy, function() return "Kaitun Sea 3: Bartilo Jeremy" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.kaitun end })
				else
					setStatus("Kaitun Sea 3: cho Jeremy...")
					moveTo(CFrame.new(2099.8, 448.9, 648.9))
					task.wait(1.5)
				end
				return
			elseif bProg == 2 then
				local col = workspace.Map:FindFirstChild("Dressrosa") and workspace.Map.Dressrosa:FindFirstChild("Colosseum")
				if col then
					for _, ch in ipairs({ "Y", "Z", "X", "C", "M", "N", "F", "B" }) do
						local plate = col:FindFirstChild("Plate" .. ch, true)
						if plate and plate:IsA("BasePart") then
							moveTo(plate.CFrame + Vector3.new(0, 3, 0))
							task.wait(0.4)
						end
					end
				end
				task.wait(1)
				return
			end
			local indra, sp = findSpawnedBoss("rip_indra")
			if indra and sp then
				fightMobEx(indra, function() return "Kaitun Sea 3: danh rip_indra" end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.kaitun end })
			else
				setStatus("Kaitun Sea 3: kich hoat ZQuest (King Red Head)...")
				pcall(function() CommF:InvokeServer("ZQuestProgress", "Begin") end)
				task.wait(2)
			end
			return
		end

		-- 4. Sea 1: Tu dong lam nhiem vu Saber (Lv >= 200, chua co Saber)
		if SEA == 1 and Kaitun.autoSwords and lv >= 200 and not inv.swords["Saber"] then
			if doSaberQuestStep(hum) then return end
		end

		-- 5. Sea 3: San Elite Hunter (lay Yama sau 30 Elite) & rut kiem Yama
		if SEA == 3 and Kaitun.autoSwords and not inv.swords["Yama"] and lv >= 1700 then
			local eProg = 0
			pcall(function() eProg = tonumber(CommF:InvokeServer("EliteHunter", "Progress")) or 0 end)
			if eProg >= 30 then
				Kaitun.status = "Rut kiem Yama (Hydra Waterfall)!"
				setStatus(Kaitun.status)
				moveTo(CFrame.new(5218.5, 6.5, 1110.5))
				local wf = workspace.Map:FindFirstChild("Waterfall")
				local cd = wf and wf:FindFirstChild("SealedKatanaHitbox", true)
				if cd then
					local det = cd:FindFirstChildOfClass("ClickDetector")
					if det and type(fireclickdetector) == "function" then
						for _ = 1, 5 do pcall(fireclickdetector, det) task.wait(0.25) end
					end
				end
				refreshInventory(true)
				task.wait(1)
				return
			else
				local em = findAnyMobByList({ "Diablo", "Deandre", "Urban" })
				if em then
					Kaitun.status = ("San Elite lay Yama (%d/30): %s"):format(eProg, em.Name)
					if not questProgress() then pcall(function() CommF:InvokeServer("EliteHunter") end) end
					fightMobEx(em, function() return Kaitun.status end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.kaitun end })
					return
				end
			end
		end

		-- 6. San Boss rot Kiem / Chia khoa neu dang xuat hien trong Sea hien tai
		if Kaitun.autoSwords then
			for _, sb in ipairs(SWORD_BOSSES) do
				local needItem = not inv.swords[sb.item]
				local needStyle = sb.alsoFor and ((savedKaitun.mastered[sb.alsoFor] or 0) < 400)
				if sb.sea == SEA and lv >= sb.minLv and (needItem or needStyle) then
					local boss, sp = findSpawnedBoss(sb.boss)
					if boss and sp then
						Kaitun.status = ("San Boss lay %s: %s"):format(sb.item, boss.Name)
						fightMobEx(boss, function() return "Kaitun: " .. Kaitun.status end, nil, { noBring = true, stopCheck = function() return not ExtraFarm.kaitun end })
						refreshInventory(true)
						return
					end
				end
			end
		end

		-- 7. Dat Lv 2800 -> Tu ve Sea 1 farm Nhiem Vu An len Lv 3000!
		if Kaitun.autoLv3000 and lv >= 2800 and cap < 3000 then
			if SEA ~= 1 then
				Kaitun.status = "Dat Lv 2800 -> Tu ve Sea 1 farm Bi Mat len Lv 3000!"
				setStatus(Kaitun.status)
				saveSettings()
				travelSea(1)
				task.wait(4)
				return
			elseif ExtraFarm._secretStep then
				Kaitun.status = "Farm Nhiem Vu An Sea 1 (Lv " .. lv .. " -> 3000)"
				ExtraFarm._secretStep(hrp, hum)
				return
			end
		end

		-- 7b. Lv 2800+ ma khong con can Nhiem Vu An (Cap da 3000 / tat tuy chon) -> quay lai Sea 3 farm EXP
		-- (truoc day o lai Sea 1 / Sea 2 farm quai cap thap mai mai)
		if Kaitun.autoSea and SEA ~= 3 and lv >= 2800 and (cap >= 3000 or not Kaitun.autoLv3000) then
			Kaitun.status = "Lv " .. lv .. " (Cap " .. cap .. ") -> quay lai Sea 3 farm EXP"
			setStatus(Kaitun.status)
			saveSettings()
			travelSea(3)
			task.wait(4)
			return
		end

		-- 8. Mac dinh: Auto Farm Level lien tuc (Sea 1 -> Sea 2 -> Sea 3 -> Submerged Island)
		Kaitun.status = ("Farm Level (%s | Lv.%d)"):format(SEA_NAME, lv)
		farmStep()
	end

	-- ---- UI TAB KAITUN 1-CLICK ----
	makeSection("Kaitun 1-Click (Sea 1 -> Sea 3 + Full Melee & Kiem)", kaitunPage, 1)

	local kaitunInfoLbl = Instance.new("TextLabel")
	kaitunInfoLbl.Size = UDim2.new(1, 0, 0, 74)
	kaitunInfoLbl.BackgroundColor3 = C.card
	kaitunInfoLbl.BorderSizePixel = 0
	kaitunInfoLbl.LayoutOrder = 2
	setFont(kaitunInfoLbl, "TitilliumWeb", Enum.FontWeight.SemiBold, Enum.Font.GothamMedium)
	kaitunInfoLbl.TextSize = 13
	kaitunInfoLbl.TextWrapped = true
	kaitunInfoLbl.TextXAlignment = Enum.TextXAlignment.Left
	kaitunInfoLbl.TextYAlignment = Enum.TextYAlignment.Top
	kaitunInfoLbl.TextColor3 = C.text
	kaitunInfoLbl.Text = "Dang tai thong tin Kaitun..."
	kaitunInfoLbl.Parent = kaitunPage
	corner(kaitunInfoLbl, 7)
	addStroke(kaitunInfoLbl, C.border, 1, 0.3)
	local kPad = Instance.new("UIPadding")
	kPad.PaddingLeft = UDim.new(0, 10)
	kPad.PaddingRight = UDim.new(0, 10)
	kPad.PaddingTop = UDim.new(0, 6)
	kPad.Parent = kaitunInfoLbl

	ExtraFarm._toggles.kaitun = makeToggle(kaitunPage, "BAT KAITUN 1-CLICK (Treo Full Sea 1 -> 3 + Lv 3000)", false, function(on)
		if on then stopOtherFarms("kaitun") end
		ExtraFarm.kaitun = on
		saveSettings()
		if on then
			Kaitun.status = "Dang khoi dong Kaitun 1-Click..."
			task.spawn(function() refreshInventory(true) kaitunAutoHakiAndGear(true) end)
		else
			Kaitun.status = "Da tat Kaitun"
			if not isBusy() then setFloat(false) setStatus("Tat Kaitun") end
		end
	end, 3)

	makeSection("Tuy chon tu dong trong Kaitun (Mac dinh bat het)", kaitunPage, 10)
	makeToggle(kaitunPage, "Tu dong cong chi so (Melee / Defense -> Sword)", true, function(on) Kaitun.autoStats = on end, 11)
	makeToggle(kaitunPage, "Tu dong mua Geppo / Buso / Soru / Ken Haki", true, function(on) Kaitun.autoHaki = on end, 12)
	makeToggle(kaitunPage, "Tu dong cay Mastery & mua Full Vo (Dark Step -> Godhuman)", true, function(on) Kaitun.autoMelee = on end, 13)
	makeToggle(kaitunPage, "Tu dong lam Saber + San Boss Kiem + Mua Kiem Shop / TTK", true, function(on) Kaitun.autoSwords = on end, 14)
	makeToggle(kaitunPage, "Tu dong mo khoa & chuyen Sea 1 -> Sea 2 -> Sea 3", true, function(on) Kaitun.autoSea = on end, 15)
	makeToggle(kaitunPage, "Tu dong ve Sea 1 farm Nhiem Vu An len Lv 3000 (Lv 2800+)", true, function(on) Kaitun.autoLv3000 = on end, 16)
	makeToggle(kaitunPage, "Tu dong nhap tat ca Code x2 EXP khi bat dau", true, function(on) Kaitun.autoCodes = on end, 17)

	makeSection("Thao tac nhanh Kaitun", kaitunPage, 20)
	local kRow = makeRow2(kaitunPage, 21)
	makeButton("Quet Kiem & Vo hien co", kRow).MouseButton1Click:Connect(function()
		task.spawn(function()
			refreshInventory(true)
			local m, mas = getCurrentMelee()
			setStatus(("Kiem: %d | Vo: %s (Mas.%d)"):format(Kaitun.ownedSwordCount, tostring(m), tonumber(mas) or 0))
		end)
	end)
	makeButton("Mua ngay Vo / Kiem du DK", kRow).MouseButton1Click:Connect(function()
		task.spawn(function()
			kaitunAutoHakiAndGear(true)
			setStatus("Da kiem tra & mua Haki / Vo / Kiem du dieu kien!")
		end)
	end)

	-- Cap nhat the thong tin Kaitun moi 2s + Tu khoi dong lai sau khi chuyen Sea/Server
	task.spawn(function()
		task.wait(1.5)
		refreshInventory(true)
		getCurrentMelee()
		if ExtraFarm._autoStartKaitun then
			task.spawn(function()
				if not player.Character then player.CharacterAdded:Wait() end
				task.wait(3)
				if not ExtraFarm.kaitun and not Farm.on and not Raid.on and ExtraFarm._toggles.kaitun then
					ExtraFarm._toggles.kaitun.Set(true)
				end
			end)
		end
		while gui.Parent do
			local lv, beli, frags = 0, 0, 0
			pcall(function()
				lv = player.Data.Level.Value
				beli = player.Data.Beli.Value
				frags = player.Data.Fragments.Value
			end)
			local cap = player:GetAttribute("LevelCap") or math.max(2800, lv)
			local curM, curMas = getCurrentMelee()
			kaitunInfoLbl.Text = ("%s | Lv.%d / Cap %d | $%d | %d F\nVo: %s (Mas.%d) -> Tiep: %s\nKiem so huu: %d | %s"):format(
				SEA_NAME, lv, cap, beli, frags,
				tostring(curM), tonumber(curMas) or 0, tostring(Kaitun.nextMelee),
				Kaitun.ownedSwordCount, tostring(Kaitun.status)
			)
			task.wait(2)
		end
	end)
end) if not _ok then warn("[B.an hub] Kaitun:", _err) end end

-- Don dep toan bo khi dong hoac chay lai Hub
local function cleanupAll()
	Farm.on = false
	Raid.on = false
	Mover.active = false
	for k in pairs(ExtraFarm) do
		if type(ExtraFarm[k]) == "boolean" then ExtraFarm[k] = false end
	end
	Misc.antiAfk = false
	ExtraFarm._pauseNoclip = false
	pcall(setFloat, false) -- go BodyVelocity "BanFloat" de nhan vat khong bi treo lo lung sau khi dong Hub
	if Misc.walkWater then pcall(applyWalkWater, false) end
	if Misc.whiteScreen then pcall(function() RunService:Set3dRenderingEnabled(true) end) end
	if clearWorldESP then pcall(clearWorldESP) end
	if ExtraFarm._clearSecretESP then pcall(ExtraFarm._clearSecretESP) end
	if ExtraFarm._cleanupMulti then pcall(ExtraFarm._cleanupMulti) end
	for _, c in ipairs(ExtraFarm._secretConns or {}) do pcall(function() c:Disconnect() end) end
	for _, c in ipairs(Misc.conns) do pcall(function() c:Disconnect() end) end
	table.clear(Misc.conns)
	if PvP and PvP.cleanup then pcall(PvP.cleanup) end
end
gui.Destroying:Connect(cleanupAll)

-- Debug / truy cap tu script khac
getgenv()._BanHubLoading = nil
getgenv().BanHub = {
	Sea = SEA,
	Farm = Farm, FarmToggle = farmToggle, ExtraFarm = ExtraFarm,
	Hop = Hop, HopToggle = hopToggle, HopNow = hopNow,
	Raid = Raid, RaidToggle = raidToggle, Mover = Mover, FlyTo = flyToLocation, InRaid = inRaid,
	Stats = StatsCfg, Fruit = FruitCfg, Misc = Misc,
	PvP = PvP, CleanupAll = cleanupAll,
}

print("[B.an hub] Loaded (" .. SEA_NAME .. ") | Executor:", ExtraFarm.execName, "| Hook:", hookSupported, "| AimAssist:", solaraAimAssistOK, "| Mouse:", solaraMouseOK)
end)() end