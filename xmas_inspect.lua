-- B.an Hub Christmas Inspector (Blox Fruits v31.0.3) - Zero lag, captures exact tags/objects/remotes
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local CS = game:GetService("CollectionService")
local plr = Players.LocalPlayer
local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
local myPos = hrp and hrp.Position or Vector3.zero

local KW = {
	"candy", "gift", "present", "chimney", "santa", "xmas", "christmas",
	"holiday", "winter", "elf", "deliver", "stocking", "ornament",
	"festive", "krampus", "north", "sleigh", "fireplace", "ring", "goon", "runaway"
}
local function hitKW(s)
	local l = tostring(s or ""):lower()
	for _, k in ipairs(KW) do
		if l:find(k, 1, true) then return true end
	end
	return false
end
local function fmtPos(v)
	if not v then return "?" end
	return string.format("(%.0f,%.0f,%.0f)", v.X, v.Y, v.Z)
end
local function posOf(inst)
	if inst:IsA("BasePart") then return inst.Position end
	local ok, cf = pcall(function() return inst:GetPivot() end)
	if ok and typeof(cf) == "CFrame" then return cf.Position end
	local p = inst:FindFirstChildWhichIsA("BasePart", true)
	return p and p.Position or nil
end

local out = {}
local function add(s) table.insert(out, tostring(s)) end

add("=== BLOX FRUITS XMAS INSPECT ===")
add("PlaceId=" .. tostring(game.PlaceId) .. " | Pos=" .. fmtPos(myPos))
pcall(function() add("Level=" .. tostring(plr.Data.Level.Value)) end)

-- 1. CollectionService Tags
add("\n--- 1. COLLECTIONSERVICE TAGS ---")
local okTags, tags = pcall(function() return CS:GetAllTags() end)
if okTags and type(tags) == "table" then
	for _, t in ipairs(tags) do
		if hitKW(t) or t:lower():find("chest") or t:lower():find("box") or t:lower():find("prompt") then
			local tagged = CS:GetTagged(t)
			add(string.format("TAG [%s] count=%d", t, #tagged))
			for i = 1, math.min(4, #tagged) do
				local o = tagged[i]
				add("  -> " .. o:GetFullName() .. " [" .. o.ClassName .. "] " .. fmtPos(posOf(o)))
			end
		end
	end
else
	add("GetAllTags unavailable")
end

-- 2. _WorldOrigin.Locations (Xmas/North Pole) & workspace.Map children
add("\n--- 2. LOCATIONS & MAP ---")
local wo = workspace:FindFirstChild("_WorldOrigin")
if wo then
	local loc = wo:FindFirstChild("Locations")
	if loc then
		for _, c in ipairs(loc:GetChildren()) do
			if hitKW(c.Name) then
				add("LOC: " .. c.Name .. " " .. fmtPos(posOf(c)))
			end
		end
	end
	for _, c in ipairs(wo:GetChildren()) do
		if hitKW(c.Name) then
			add("WO: " .. c.Name .. " [" .. c.ClassName .. "] " .. fmtPos(posOf(c)))
		end
	end
end
local map = workspace:FindFirstChild("Map")
if map then
	for _, c in ipairs(map:GetChildren()) do
		if hitKW(c.Name) then
			add("MAP: " .. c.Name .. " [" .. c.ClassName .. "] " .. fmtPos(posOf(c)))
		end
	end
end

-- 3. NPCs & Enemies
add("\n--- 3. NPCS (matching KW) ---")
local npcs = workspace:FindFirstChild("NPCs")
if npcs then
	for _, n in ipairs(npcs:GetChildren()) do
		if hitKW(n.Name) then
			add("NPC: " .. n.Name .. " " .. fmtPos(posOf(n)))
		end
	end
end

add("\n--- 4. ENEMIES (first 15) ---")
local enemies = workspace:FindFirstChild("Enemies")
if enemies then
	local list = enemies:GetChildren()
	add("Total Enemies=" .. #list)
	for i = 1, math.min(15, #list) do
		local m = list[i]
		local h = m:FindFirstChildOfClass("Humanoid")
		local attrs = {}
		pcall(function()
			for k, v in pairs(m:GetAttributes()) do
				table.insert(attrs, k .. "=" .. tostring(v))
			end
		end)
		add(string.format("MOB: %s | Disp=%s | %s | Attrs={%s}",
			m.Name, tostring(h and h.DisplayName or ""), fmtPos(posOf(m)), table.concat(attrs, ",")))
	end
end

-- 5. Nearby parts & prompts within 450 studs (spatial hash -> fast!)
add("\n--- 5. NEARBY PROMPTS / XMAS OBJECTS (450 studs) ---")
if workspace.GetPartBoundsInRadius then
	local parts = workspace:GetPartBoundsInRadius(myPos, 450)
	add("Parts in 450 studs=" .. #parts)
	local shown, seen = 0, {}
	for _, p in ipairs(parts) do
		local host = (p.Parent and p.Parent:IsA("Model") and p.Parent ~= workspace) and p.Parent or p
		local pr = p:FindFirstChildWhichIsA("ProximityPrompt", true) or (host ~= p and host:FindFirstChildOfClass("ProximityPrompt"))
		local tc = p:FindFirstChildOfClass("TouchTransmitter")
		local hl = host:FindFirstChildWhichIsA("Highlight", true)
		if (pr or hitKW(p.Name) or hitKW(host.Name) or hl) and not seen[host] then
			seen[host] = true
			shown += 1
			if shown <= 40 then
				local extra = ""
				if pr then extra = extra .. " [Prompt:" .. tostring(pr.ActionText) .. "/" .. tostring(pr.ObjectText) .. " en=" .. tostring(pr.Enabled) .. "]" end
				if tc then extra = extra .. " [Touch]" end
				if hl then extra = extra .. " [HL]" end
				add("  NEAR: " .. host:GetFullName() .. " [" .. host.ClassName .. "] " .. fmtPos(p.Position) .. extra)
			end
		end
	end
end

-- 6. ReplicatedStorage Remotes / Modules matching KW
add("\n--- 6. REPLICATEDSTORAGE XMAS REMOTES/MODULES ---")
local rsCount = 0
local steps = 0
for _, d in ipairs(RS:GetDescendants()) do
	steps += 1
	if steps % 600 == 0 then task.wait() end
	if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction") or d:IsA("UnreliableRemoteEvent") or d:IsA("ModuleScript")) and hitKW(d.Name) then
		rsCount += 1
		if rsCount <= 45 then
			add("RS: " .. d:GetFullName() .. " [" .. d.ClassName .. "]")
		end
	end
end

-- 7. Workspace direct children matching KW
add("\n--- 7. WORKSPACE CHILDREN ---")
for _, c in ipairs(workspace:GetChildren()) do
	if hitKW(c.Name) or c.Name:lower():find("box") or c.Name:lower():find("chest") then
		add("WS: " .. c.Name .. " [" .. c.ClassName .. "] " .. fmtPos(posOf(c)))
	end
end

local report = table.concat(out, "\n")
if type(writefile) == "function" then pcall(writefile, "xmas_dump.txt", report) end
if type(setclipboard) == "function" then pcall(setclipboard, report) end
print("[XmasInspect] Done! Saved xmas_dump.txt & copied to clipboard (" .. #report .. " chars)")