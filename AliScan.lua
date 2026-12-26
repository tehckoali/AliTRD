-- Luau | AliScan.lua | client-side script | Roblox

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local RECORD_SECONDS = 25
local RECORD_INTERVAL = 0.4
local MAX_REPORT_LENGTH = 60000
local MAX_WATCHED = 15000
local MAX_CHANGES = 250
local MAX_CHANGES_PER_OBJECT = 4
local SCAN_FILE = "AliScan.txt"
local NAME_HINTS = { "memory", "card", "pair", "match", "tile", "flip", "puzzle", "picture" }

---------------------------------------------------------------- report

local lines: { string } = {}
local report_length = 0

local function write(text: string): boolean
	if report_length + #text + 1 > MAX_REPORT_LENGTH then
		return false
	end
	table.insert(lines, text)
	report_length += #text + 1
	return true
end

local function shorten(value: any, limit: number?): string
	local text = tostring(value):gsub("%s+", " ")
	local max_length = limit or 80
	return if #text > max_length then text:sub(1, max_length) .. "..." else text
end

local function get_path(instance: Instance): string
	local names = {}
	local node: Instance? = instance
	while node and node ~= game do
		table.insert(names, 1, node.Name)
		node = node.Parent
	end
	return table.concat(names, ".")
end

local function is_player_owned(instance: Instance): boolean
	for _, player in Players:GetPlayers() do
		local character = player.Character
		if character and (instance == character or instance:IsDescendantOf(character)) then
			return true
		end
	end
	return false
end

local function is_on_screen(instance: Instance): boolean
	local node: Instance? = instance
	while node and node ~= PlayerGui do
		if (node:IsA("GuiObject") and not (node :: any).Visible) or (node:IsA("LayerCollector") and not (node :: any).Enabled) then
			return false
		end
		node = node.Parent
	end
	return true
end

---------------------------------------------------------------- reading objects

local WATCHED_PROPERTIES = {
	{ class = "BasePart", names = { "Color", "Transparency", "Orientation" } },
	{ class = "MeshPart", names = { "MeshId", "TextureID" } },
	{ class = "SpecialMesh", names = { "MeshId", "TextureId" } },
	{ class = "Decal", names = { "Texture", "Transparency" } },
	{ class = "GuiObject", names = { "Visible" } },
	{ class = "ImageLabel", names = { "Image" } },
	{ class = "ImageButton", names = { "Image" } },
	{ class = "TextLabel", names = { "Text" } },
	{ class = "TextButton", names = { "Text" } },
	{ class = "ValueBase", names = { "Value" } },
	{ class = "LayerCollector", names = { "Enabled" } },
	{ class = "ClickDetector", names = { "MaxActivationDistance" } },
	{ class = "ProximityPrompt", names = { "ActionText", "ObjectText", "Enabled" } },
}

local function read_properties(instance: Instance): { [string]: string }
	local values: { [string]: string } = {}
	for _, entry in WATCHED_PROPERTIES do
		if instance:IsA(entry.class) then
			for _, name in entry.names do
				local ok, value = pcall(function()
					return (instance :: any)[name]
				end)
				if ok then
					values[name] = shorten(if type(value) == "number" then math.round(value * 100) / 100 else value)
				end
			end
		end
	end
	for name, value in instance:GetAttributes() do
		values["@" .. name] = shorten(value)
	end
	return values
end

local function describe(values: { [string]: string }): string
	local parts = {}
	for name, value in values do
		table.insert(parts, name .. "=" .. value)
	end
	table.sort(parts)
	return table.concat(parts, " | ")
end

-- Prints a tree where long runs of similar objects are shortened to the first two.
local function write_tree(root: Instance, depth: number, max_depth: number, skip: (Instance) -> boolean)
	local counts: { [string]: number } = {}
	for _, child in root:GetChildren() do
		if skip(child) then
			continue
		end
		local kind = child.ClassName .. ":" .. child.Name:gsub("%d+", "#")
		counts[kind] = (counts[kind] or 0) + 1
		if counts[kind] > 2 then
			continue
		end
		if not write(string.rep(" ", depth) .. child.Name .. " [" .. child.ClassName .. "] " .. describe(read_properties(child))) then
			return
		end
		if depth < max_depth then
			write_tree(child, depth + 1, max_depth, skip)
		end
	end
	for kind, count in counts do
		if count > 2 then
			write(string.rep(" ", depth) .. "(" .. count .. " in total like " .. kind .. ")")
		end
	end
end

---------------------------------------------------------------- pressable objects

local function is_pressable(instance: Instance): boolean
	return instance:IsA("ClickDetector") or instance:IsA("ProximityPrompt")
		or instance:IsA("TouchTransmitter") or instance:IsA("GuiButton")
end

local function flatten(root: Instance): { [string]: string }
	local values: { [string]: string } = { name = root.Name }
	local function visit(instance: Instance, path: string)
		for name, value in read_properties(instance) do
			values[path .. name] = value
		end
		for index, child in instance:GetChildren() do
			if index <= 12 then
				visit(child, path .. child.Name .. "/")
			end
		end
	end
	visit(root, "")
	return values
end

-- Only prints what differs between the members of a group, which is where a hidden picture would show.
local function write_group(group: Instance, objects: { Instance })
	write("")
	write("GROUP " .. get_path(group) .. " [" .. group.ClassName .. "] members: " .. #objects)
	local all_values = {}
	local differing: { [string]: boolean } = {}
	for index, object in objects do
		if index <= 40 then
			all_values[index] = flatten(object)
		end
	end
	for _, values in all_values do
		for key, value in values do
			if all_values[1][key] ~= value then
				differing[key] = true
			end
		end
		for key in all_values[1] do
			if values[key] == nil then
				differing[key] = true
			end
		end
	end
	write("  first member: " .. shorten(describe(all_values[1]), 1200))
	for index, values in all_values do
		local shown: { [string]: string } = {}
		for key in differing do
			shown[key] = values[key] or "none"
		end
		write("  " .. index .. ": " .. shorten(describe(shown), 500))
	end
end

local function write_pressables()
	local inputs: { Instance } = {}
	local input_counts: { [Instance]: number } = {}
	for _, container in { Workspace, PlayerGui } do
		for _, instance in container:GetDescendants() do
			if is_pressable(instance) and not is_player_owned(instance) and (container == Workspace or is_on_screen(instance)) then
				table.insert(inputs, instance)
				local node = instance.Parent
				while node and node ~= container do
					input_counts[node] = (input_counts[node] or 0) + 1
					node = node.Parent
				end
			end
		end
	end

	local groups: { [Instance]: { Instance } } = {}
	local kinds: { [Instance]: string } = {}
	for _, input in inputs do
		local object = if input:IsA("GuiButton") then input else input.Parent :: Instance
		while object.Parent and input_counts[object.Parent] == 1 do
			object = object.Parent
		end
		local group = object.Parent
		if group then
			groups[group] = groups[group] or {}
			kinds[group] = input.ClassName
			table.insert(groups[group], object)
		end
	end

	local ordered = {}
	for group, objects in groups do
		table.insert(ordered, { group = group, objects = objects })
	end
	table.sort(ordered, function(a, b)
		return #a.objects > #b.objects
	end)
	write("== PRESSABLE OBJECTS: " .. #inputs .. " in " .. #ordered .. " groups")
	for index, entry in ordered do
		if index <= 60 then
			write(#entry.objects .. "x " .. kinds[entry.group] .. " in " .. get_path(entry.group))
		end
	end
	local detailed = 0
	for _, entry in ordered do
		if #entry.objects >= 4 and detailed < 10 then
			detailed += 1
			write_group(entry.group, entry.objects)
		end
	end
end

local function write_name_matches()
	write("")
	write("== NAMES THAT LOOK LIKE A MEMORY GAME")
	local found = 0
	for _, container in { Workspace, ReplicatedStorage, PlayerGui } do
		for _, instance in container:GetDescendants() do
			local lowered = instance.Name:lower()
			for _, hint in NAME_HINTS do
				if found < 80 and lowered:find(hint, 1, true) and not is_player_owned(instance) then
					found += 1
					write(get_path(instance) .. " [" .. instance.ClassName .. "] " .. describe(read_properties(instance)))
					break
				end
			end
		end
	end
end

---------------------------------------------------------------- recording

local function record_changes(on_tick: (number) -> ())
	local known: { [Instance]: { [string]: string } } = {}
	local changes_per_object: { [Instance]: number } = {}
	local changes = 0
	local started = os.clock()

	local function poll(is_first: boolean)
		local watched = 0
		local present: { [Instance]: boolean } = {}
		for _, container in { Workspace, PlayerGui } do
			for _, instance in container:GetDescendants() do
				if watched >= MAX_WATCHED then
					break
				end
				if (instance:IsA("BasePart") or instance:IsA("Decal") or instance:IsA("GuiObject") or instance:IsA("ValueBase")
					or instance:IsA("SpecialMesh") or instance:IsA("ClickDetector") or instance:IsA("ProximityPrompt"))
					and not is_player_owned(instance) then
					watched += 1
					present[instance] = true
					local values = read_properties(instance)
					local previous = known[instance]
					known[instance] = values
					local notes = {}
					if previous then
						for name, value in values do
							if previous[name] ~= value then
								table.insert(notes, name .. ": " .. (previous[name] or "none") .. " -> " .. value)
							end
						end
					elseif not is_first then
						table.insert(notes, "ADDED " .. describe(values))
					end
					if #notes > 0 and changes < MAX_CHANGES and (changes_per_object[instance] or 0) < MAX_CHANGES_PER_OBJECT then
						changes += 1
						changes_per_object[instance] = (changes_per_object[instance] or 0) + 1
						write(string.format("%.1fs %s [%s] %s", os.clock() - started, get_path(instance), instance.ClassName, table.concat(notes, "; ")))
					end
				end
			end
		end
		if watched < MAX_WATCHED then
			for instance in known do
				if not present[instance] then
					known[instance] = nil
					if changes < MAX_CHANGES then
						changes += 1
						write(string.format("%.1fs REMOVED %s [%s]", os.clock() - started, instance.Name, instance.ClassName))
					end
				end
			end
		end
	end

	write("")
	write("== CHANGES WHILE PLAYING")
	poll(true)
	while os.clock() - started < RECORD_SECONDS do
		on_tick(math.ceil(RECORD_SECONDS - (os.clock() - started)))
		task.wait(RECORD_INTERVAL)
		poll(false)
	end
	write("changes: " .. changes)
end

---------------------------------------------------------------- full scan

-- Other people's names are not needed to read the game.
local function hide_player_names(text: string): string
	for index, player in Players:GetPlayers() do
		for _, name in { player.Name, player.DisplayName } do
			if #name >= 4 then
				local pattern = name:gsub("%p", "%%%0")
				text = text:gsub(pattern, "PLAYER" .. index)
			end
		end
	end
	return text
end

local function scan(on_status: (string) -> ()): string
	table.clear(lines)
	report_length = 0
	write("ALI SCAN place " .. tostring(game.PlaceId))
	write(string.format(
		"executor: click=%s prompt=%s touch=%s signal=%s",
		tostring(fireclickdetector ~= nil), tostring(fireproximityprompt ~= nil),
		tostring(firetouchinterest ~= nil), tostring(firesignal ~= nil)
	))
	on_status("Reading the explorer...")
	task.wait(0.1)
	write_pressables()
	write_name_matches()
	record_changes(function(seconds_left)
		on_status("Flip 2 or more cards now! " .. seconds_left .. "s")
	end)

	on_status("Finishing...")
	task.wait(0.1)
	write("")
	write("== REMOTES")
	local remotes = 0
	for _, instance in ReplicatedStorage:GetDescendants() do
		if (instance:IsA("RemoteEvent") or instance:IsA("RemoteFunction")) and remotes < 80 then
			remotes += 1
			write(get_path(instance))
		end
	end
	write("")
	write("== ON SCREEN")
	write_tree(PlayerGui, 0, 7, function(instance)
		return instance.Name == "AliScan" or instance:IsA("LuaSourceContainer") or not is_on_screen(instance)
	end)
	write("")
	write("== WORKSPACE")
	write_tree(Workspace, 0, 6, function(instance)
		return instance:IsA("Terrain") or instance:IsA("Camera") or instance:IsA("LuaSourceContainer") or is_player_owned(instance)
	end)
	return hide_player_names(table.concat(lines, "\n"))
end

---------------------------------------------------------------- UI

local function create(class_name: string, properties: { [string]: any }, parent: Instance?): any
	local instance = Instance.new(class_name)
	for property, value in properties do
		(instance :: any)[property] = value
	end
	instance.Parent = parent
	return instance
end

local previous_gui = PlayerGui:FindFirstChild("AliScan")
if previous_gui then
	previous_gui:Destroy()
end

local gui = create("ScreenGui", { Name = "AliScan", ResetOnSpawn = false, DisplayOrder = 999 }, PlayerGui)
local panel = create("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 12),
	Size = UDim2.fromOffset(330, 134),
	BackgroundColor3 = Color3.fromRGB(24, 21, 36),
	BorderSizePixel = 0,
	Active = true,
}, gui)
create("UICorner", { CornerRadius = UDim.new(0, 14) }, panel)
create("UIStroke", { Thickness = 2, Color = Color3.fromRGB(124, 92, 255) }, panel)

local status = create("TextLabel", {
	Position = UDim2.fromOffset(14, 8),
	Size = UDim2.new(1, -60, 0, 56),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamMedium,
	Text = "Tap Scan when you can see the memory cards.",
	TextColor3 = Color3.fromRGB(240, 240, 250),
	TextSize = 15,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
}, panel)

local function create_button(text: string, position: UDim2, size: UDim2, color: Color3): TextButton
	local button = create("TextButton", {
		Position = position,
		Size = size,
		BackgroundColor3 = color,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 16,
	}, panel)
	create("UICorner", { CornerRadius = UDim.new(0, 10) }, button)
	return button
end

local purple = Color3.fromRGB(109, 61, 245)
local dark = Color3.fromRGB(48, 43, 70)
local scan_button = create_button("Scan", UDim2.fromOffset(14, 74), UDim2.new(0.5, -20, 0, 46), purple)
local copy_button = create_button("Copy", UDim2.new(0.5, 6, 0, 74), UDim2.new(0.5, -20, 0, 46), dark)
local close_button = create_button("X", UDim2.new(1, -42, 0, 10), UDim2.fromOffset(30, 30), dark)

local result = ""
local scanning = false

scan_button.Activated:Connect(function()
	if scanning then
		return
	end
	scanning = true
	local ok, text = pcall(scan, function(message)
		status.Text = message
	end)
	if ok then
		result = text
		if writefile then
			pcall(writefile, SCAN_FILE, result)
		end
		status.Text = "Done! Tap Copy and paste it in the chat."
		copy_button.BackgroundColor3 = purple
	else
		-- Whatever was read before the error is still useful.
		result = hide_player_names(table.concat(lines, "\n")) .. "\nERROR " .. tostring(text)
		status.Text = "Stopped early. Tap Copy anyway and paste it."
		copy_button.BackgroundColor3 = purple
	end
	scanning = false
end)

copy_button.Activated:Connect(function()
	if result == "" then
		status.Text = "Tap Scan first."
	elseif setclipboard and pcall(setclipboard, result) then
		status.Text = "Copied! Paste it in the chat. (" .. #result .. " letters)"
	elseif writefile then
		status.Text = "Can't copy here. It is saved as " .. SCAN_FILE .. " in your executor's workspace folder."
	else
		status.Text = "Your executor can't copy text."
	end
end)

close_button.Activated:Connect(function()
	gui:Destroy()
end)
