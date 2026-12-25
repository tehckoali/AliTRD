-- Luau | AliTRD.lua | client-side script (needs loadstring and HttpGet for Rayfield) | Roblox

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local Teams = game:GetService("Teams")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

-- Running the script again replaces the old copy instead of stacking on it.
if _G.AliTRDCleanup then
	pcall(_G.AliTRDCleanup)
end

local LocalPlayer = Players.LocalPlayer

-- The ID shown at the top of dash.platoboost.app.
local PLATOBOOST_SERVICE_ID = 41141

-- Roblox usernames (not display names) that skip the key screen.
local KEYLESS_USERNAMES = { "eleshik", "Dudushka850" }

-- "name" is what gets searched, both in the world and in the menu icons.
local TARGETS = {
	{ label = "Statue", name = "Statue", icon = "🗿" },
	{ label = "Bag", name = "Bag", icon = "🎒" },
	{ label = "Obby Finish", obby = true, icon = "🏆" },
}

---------------------------------------------------------------- finding

type Shape = { tokens: { [string]: boolean }, total: number, path: string }
type Match = { cframe: CFrame, size: Vector3, path: string, reason: string, score: number, inside: boolean? }

local MIN_SIMILARITY = 0.6
local learned_shapes: { [string]: Shape } = {}

-- Splits "MoneyBag_2" into money, bag, 2, so "Bag" never matches "Cabbage".
local function has_word(instance_name: string, wanted: string): boolean
	local spaced = instance_name:gsub("(%l)(%u)", "%1 %2")
	for word in spaced:gmatch("%a+") do
		if word:lower() == wanted then
			return true
		end
	end
	return false
end

local function is_object(instance: Instance): boolean
	return instance:IsA("Model") or instance:IsA("BasePart")
end

local function get_holder(instance: Instance): string?
	for _, player in Players:GetPlayers() do
		local character = player.Character
		if character and (instance == character or instance:IsDescendantOf(character)) then
			return player.DisplayName
		end
	end
	return nil
end

local function get_bounds(instance: Instance): (CFrame?, Vector3?)
	if instance:IsA("BasePart") then
		return instance.CFrame, instance.Size
	end
	if instance:IsA("Model") and instance:FindFirstChildWhichIsA("BasePart", true) then
		return instance:GetBoundingBox()
	end
	return nil, nil
end

local function is_interactive(instance: Instance): boolean
	return instance:FindFirstChildWhichIsA("ProximityPrompt", true) ~= nil
		or instance:FindFirstChildWhichIsA("ClickDetector", true) ~= nil
		or instance:FindFirstChild("Hit", true) ~= nil
end

-- One comparable string per piece: its mesh id, or its sorted size when it has no mesh.
local function get_token(instance: Instance): string?
	if instance:IsA("MeshPart") or instance:IsA("SpecialMesh") then
		local id = instance.MeshId:match("%d+")
		if id then
			return "mesh:" .. id
		end
	end
	if instance:IsA("BasePart") then
		local dimensions = { instance.Size.X, instance.Size.Y, instance.Size.Z }
		table.sort(dimensions)
		return string.format("size:%.1f:%.1f:%.1f", dimensions[1], dimensions[2], dimensions[3])
	end
	return nil
end

local function get_tokens(root: Instance): ({ [string]: boolean }, number, number)
	local tokens: { [string]: boolean } = {}
	local total, mesh_total = 0, 0
	local function add(instance: Instance)
		local token = get_token(instance)
		if token and not tokens[token] then
			tokens[token] = true
			total += 1
			if token:sub(1, 5) == "mesh:" then
				mesh_total += 1
			end
		end
	end
	add(root)
	for _, descendant in root:GetDescendants() do
		add(descendant)
	end
	return tokens, total, mesh_total
end

-- The menu shows a 3D copy of each item, which reveals what the real one is made of.
local function learn_shape(target_name: string): Shape?
	if learned_shapes[target_name] then
		return learned_shapes[target_name]
	end
	local wanted = target_name:lower()
	local best: Shape? = nil
	for _, container in { LocalPlayer:FindFirstChild("PlayerGui"), StarterGui } do
		for _, instance in container:GetDescendants() do
			if instance.Name:lower() ~= wanted or not is_object(instance) then
				continue
			end
			if not instance:FindFirstAncestorWhichIsA("ViewportFrame") then
				continue
			end
			local tokens, total, mesh_total = get_tokens(instance)
			-- One or two plain blocks would match half the map.
			local distinctive = mesh_total > 0 or total >= 3
			if distinctive and (not best or total > best.total) then
				best = { tokens = tokens, total = total, path = instance:GetFullName() }
			end
		end
	end
	if best then
		learned_shapes[target_name] = best
	end
	return best
end

-- 1 means identical pieces; a whole map containing the item scores close to 0.
local function get_similarity(instance: Instance, shape: Shape): number
	local tokens, total = get_tokens(instance)
	if total == 0 then
		return 0
	end
	local shared = 0
	for token in tokens do
		if shape.tokens[token] then
			shared += 1
		end
	end
	return 2 * shared / (total + shape.total)
end

local function find_target(target_name: string, origin: Vector3): Match?
	local wanted = target_name:lower()
	local shape = learn_shape(target_name)
	local candidates: { [Instance]: boolean } = {}

	for _, instance in Workspace:GetDescendants() do
		if is_object(instance) and has_word(instance.Name, wanted) then
			candidates[instance] = true
		end
		local token = shape and get_token(instance)
		if shape and token and shape.tokens[token] then
			local node: Instance? = instance
			while node and node ~= Workspace do
				if is_object(node) then
					candidates[node] = true
				end
				node = node.Parent
			end
		end
	end

	local best: Match? = nil
	local best_distance = math.huge
	for instance in candidates do
		if get_holder(instance) or instance:FindFirstAncestorWhichIsA("Accessory") then
			continue
		end
		local exact = instance.Name:lower() == wanted
		local named = exact or has_word(instance.Name, wanted)
		local similarity = shape and get_similarity(instance, shape) or 0
		local similar = similarity >= MIN_SIMILARITY
		if not named and not similar then
			continue
		end
		local cframe, size = get_bounds(instance)
		if not cframe or not size or cframe.Position.Y <= Workspace.FallenPartsDestroyHeight then
			continue
		end

		local score = (exact and 100 or named and 50 or 0)
			+ (similar and 120 * similarity or 0)
			+ (is_interactive(instance) and 25 or 0)
			+ (instance:IsA("Model") and 5 or 0)
		local distance = (cframe.Position - origin).Magnitude
		if not best or score > best.score or (score == best.score and distance < best_distance) then
			local reasons = {}
			if named then
				table.insert(reasons, "name")
			end
			if similar then
				table.insert(reasons, string.format("shape %d%%", math.floor(similarity * 100 + 0.5)))
			end
			best_distance = distance
			best = {
				cframe = cframe,
				size = size,
				path = instance:GetFullName(),
				reason = table.concat(reasons, " + "),
				score = score,
			}
		end
	end
	return best
end

-- Explains a miss: carried by someone, waiting in storage, or only a menu icon.
local function explain_missing(target_name: string): string
	local wanted = target_name:lower()
	for _, player in Players:GetPlayers() do
		for _, container in { player.Character or false, player:FindFirstChildOfClass("Backpack") or false } do
			if not container then
				continue
			end
			for _, instance in (container :: Instance):GetDescendants() do
				if is_object(instance) and has_word(instance.Name, wanted)
					and not instance:FindFirstAncestorWhichIsA("Accessory") and not instance:IsA("Accessory") then
					return "Carried by " .. player.DisplayName
				end
			end
		end
	end
	for _, instance in ReplicatedStorage:GetDescendants() do
		if is_object(instance) and has_word(instance.Name, wanted) then
			return "Not spawned: " .. instance:GetFullName()
		end
	end
	if learned_shapes[target_name] then
		return "Only the menu icon exists right now"
	end
	return "Nothing with that name or shape is loaded"
end

---------------------------------------------------------------- obby finish

local OBBY_WORDS = { "obby", "obstacle", "parkour" }
local FINISH_WORDS = { "finish", "winner", "victory", "win", "end", "goal", "trophy" }
local AVOID_WORDS = { "kill", "lava", "death", "spawn", "checkpoint", "coin", "gem", "start" }
local MIN_FINISH_SCORE = 75
local RETRY_WINDOW = 30

local tried_finishes: { [Instance]: boolean } = {}
local last_finish_time = 0

-- Long words also match inside lowercase names; short ones must stand alone ("Window" is not "win").
local function has_any_word(instance_name: string, words: { string }): boolean
	local lowered = instance_name:lower():gsub("lobby", "")
	for _, word in words do
		if has_word(instance_name, word) or (#word >= 4 and lowered:find(word, 1, true)) then
			return true
		end
	end
	return false
end

local function is_yellow(color: Color3): boolean
	local hue, saturation, value = color:ToHSV()
	return hue >= 0.1 and hue <= 0.19 and saturation >= 0.45 and value >= 0.5
end

local function score_finish(part: BasePart): (number, string)
	if has_any_word(part.Name, AVOID_WORDS) then
		return 0, ""
	end
	local score = 0
	local reasons = {}
	local function add(points: number, reason: string)
		score += points
		table.insert(reasons, reason)
	end

	local in_obby = has_any_word(part.Name, OBBY_WORDS)
	local in_finish = false
	local node = part.Parent
	while node and node ~= Workspace do
		in_obby = in_obby or has_any_word(node.Name, OBBY_WORDS)
		in_finish = in_finish or has_any_word(node.Name, FINISH_WORDS)
		node = node.Parent
	end

	if has_any_word(part.Name, FINISH_WORDS) then
		add(60, "finish name")
	elseif in_finish then
		add(30, "finish model")
	end
	if is_yellow(part.Color) then
		add(40, "yellow")
	end
	if in_obby then
		add(40, "in obby")
	end
	if part:FindFirstChildWhichIsA("TouchTransmitter") then
		add(35, "touch trigger")
	end
	return score, table.concat(reasons, " + ")
end

-- Pieces of one small model count as a single finish, so a retry moves to a different object.
local function get_finish_group(part: BasePart): Instance
	local parent = part.Parent
	if parent and parent ~= Workspace and parent:IsA("Model") and #parent:GetDescendants() <= 30 then
		return parent
	end
	return part
end

-- Tapping again within RETRY_WINDOW seconds tries the next best finish.
local function find_obby_finish(origin: Vector3): Match?
	if os.clock() - last_finish_time > RETRY_WINDOW then
		table.clear(tried_finishes)
	end

	local function search(): (Match?, Instance?)
		local best: Match? = nil
		local best_group: Instance? = nil
		local best_distance = math.huge
		for _, part in Workspace:GetDescendants() do
			if not part:IsA("BasePart") or part.Position.Y <= Workspace.FallenPartsDestroyHeight then
				continue
			end
			local score, reason = score_finish(part)
			if score < MIN_FINISH_SCORE or get_holder(part) then
				continue
			end
			local group = get_finish_group(part)
			if tried_finishes[group] then
				continue
			end
			local distance = (part.Position - origin).Magnitude
			if not best or score > best.score or (score == best.score and distance < best_distance) then
				best_group, best_distance = group, distance
				best = {
					cframe = part.CFrame,
					size = part.Size,
					path = part:GetFullName(),
					reason = reason,
					score = score,
					inside = not part.CanCollide,
				}
			end
		end
		return best, best_group
	end

	local match, group = search()
	if not match and next(tried_finishes) then
		table.clear(tried_finishes)
		match, group = search()
	end
	if match and group then
		tried_finishes[group] = true
		last_finish_time = os.clock()
	end
	return match
end

---------------------------------------------------------------- teleport

local function teleport_to(target: any): (boolean, string, string)
	local character = LocalPlayer.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if not character or not humanoid or not root or humanoid.Health <= 0 then
		return false, "Character not ready", "Wait until you respawn"
	end

	local match = if target.obby then find_obby_finish(root.Position) else find_target(target.name, root.Position)
	if not match then
		local explanation = if target.obby
			then "No yellow or finish object is loaded"
			else explain_missing(target.name)
		return false, target.label .. " not found", explanation
	end
	local cframe, size = match.cframe, match.size

	if humanoid.Sit then
		humanoid.Sit = false
		task.wait(0.1)
	end

	-- Rotated objects need their world-space height, not the local Y size.
	local half_height = (
		math.abs(cframe.RightVector.Y) * size.X
		+ math.abs(cframe.UpVector.Y) * size.Y
		+ math.abs(cframe.LookVector.Y) * size.Z
	) / 2
	-- Triggers you can walk through only fire from inside; solid ones fire when you land on them.
	local lift = if match.inside then 0 else half_height + 3.5
	local destination = cframe.Position + Vector3.new(0, lift, 0)
	character:PivotTo(CFrame.new(destination) * root.CFrame.Rotation)
	root.AssemblyLinearVelocity = Vector3.zero
	return true, "Teleported to " .. target.label, match.path .. "  [" .. match.reason .. "]"
end

---------------------------------------------------------------- votes

local UNKNOWN_CHARACTER = "Unknown"

-- Cast of the show, used to recognize character names in the game's data.
local CAST = {
	"Beth", "Bridgette", "Cody", "Courtney", "DJ", "Duncan", "Eva", "Ezekiel", "Geoff", "Gwen", "Harold",
	"Heather", "Izzy", "Justin", "Katie", "Sadie", "Leshawna", "Lindsay", "Noah", "Owen", "Trent", "Tyler",
	"Alejandro", "Sierra", "Blaineley", "Anne Maria", "B", "Brick", "Cameron", "Dakota", "Dawn", "Jo",
	"Lightning", "Mike", "Sam", "Scott", "Staci", "Zoey", "Amy", "Beardo", "Dave", "Ella", "Jasmine",
	"Leonard", "Max", "Rodney", "Samey", "Scarlett", "Shawn", "Sky", "Sugar", "Topher", "Axel", "Bowie",
	"Caleb", "Chase", "Damien", "Emma", "Julia", "MK", "Millie", "Nichelle", "Priya", "Raj", "Ripper",
	"Scary Girl", "Wayne", "Zee",
}

local function normalize(name: string): string
	return (name:lower():gsub("[^%w]", ""))
end

local cast_lookup: { [string]: string } = {}
for _, name in CAST do
	cast_lookup[normalize(name)] = name
end

local function get_cast_name(value: any): string?
	return if type(value) == "string" then cast_lookup[normalize(value)] else nil
end

local function is_vote_name(name: string): boolean
	local lowered = name:lower():gsub("pivot", "")
	return lowered:find("vote", 1, true) ~= nil
		or lowered:find("voting", 1, true) ~= nil
		or lowered:find("ballot", 1, true) ~= nil
end

-- "VotedBy" and "Voter" hold the person voting, not the person voted for.
local function is_reversed_vote(name: string): boolean
	local lowered = normalize(name)
	return lowered:find("votedby", 1, true) ~= nil or lowered:find("voteby", 1, true) ~= nil
		or lowered:find("voter", 1, true) ~= nil
end

-- "DataStore" folders hold saved progress, not the current round.
local function is_saved_data(instance: Instance): boolean
	local node: Instance? = instance
	while node and node ~= game do
		if node.Name == "DataStore" then
			return true
		end
		node = node.Parent
	end
	return false
end

local function is_in_vote_group(instance: Instance): boolean
	local node = instance.Parent
	while node and node ~= game do
		if is_vote_name(node.Name) then
			return true
		end
		node = node.Parent
	end
	return false
end

local function match_player(value: any): Player?
	if typeof(value) == "Instance" then
		for _, player in Players:GetPlayers() do
			if value == player or value == player.Character then
				return player
			end
		end
		return match_player(value.Name)
	end
	for _, player in Players:GetPlayers() do
		if value == player.Name or value == player.UserId or value == tostring(player.UserId) then
			return player
		end
	end
	for _, player in Players:GetPlayers() do
		if value == player.DisplayName then
			return player
		end
	end
	return nil
end

local function find_own_character_name(player: Player): string?
	for _, root in { player :: any, player.Character or false } do
		if not root then
			continue
		end
		local instances = root:GetDescendants()
		table.insert(instances, root)
		for _, instance in instances do
			if is_saved_data(instance) or is_vote_name(instance.Name) or is_in_vote_group(instance) then
				continue
			end
			if instance:IsA("ValueBase") then
				local name = get_cast_name((instance :: any).Value)
				if name then
					return name
				end
			end
			for key, value in instance:GetAttributes() do
				local name = not is_vote_name(key) and get_cast_name(value)
				if name then
					return name
				end
			end
		end
	end

	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid and get_cast_name(humanoid.DisplayName) then
		return get_cast_name(humanoid.DisplayName)
	end
	return character and get_cast_name(character.Name) or get_cast_name(player.DisplayName)
end

-- Links each player to their character through their own data, shared lists and the on-screen player list.
local function build_character_names(): { [Player]: string }
	local names: { [Player]: string } = {}
	for _, player in Players:GetPlayers() do
		names[player] = find_own_character_name(player)
	end

	local function link(player: Player?, name: string?)
		if player and name and not names[player] then
			names[player] = name
		end
	end

	for _, container in { ReplicatedStorage, Workspace, Teams, LocalPlayer:FindFirstChild("PlayerGui") } do
		for _, instance in container:GetDescendants() do
			if is_vote_name(instance.Name) or is_in_vote_group(instance) or is_saved_data(instance) then
				continue
			end
			if instance:IsA("ValueBase") then
				local value = (instance :: any).Value
				link(match_player(instance.Name), get_cast_name(value))
				local name = get_cast_name(instance.Name)
				if name and value ~= nil and value ~= "" then
					link(match_player(value), name)
				end
			elseif instance:IsA("TextLabel") and get_cast_name(instance.Text) then
				local row: Instance? = instance
				for _ = 1, 4 do
					if not row or row == container then
						break
					end
					link(match_player(row.Name), get_cast_name(instance.Text))
					row = row.Parent
				end
			end
			for key, value in instance:GetAttributes() do
				link(match_player(key), get_cast_name(value))
			end
		end
	end
	return names
end

local function collect_votes(): { string }
	local names = build_character_names()
	local lines: { string } = {}
	local seen: { [string]: boolean } = {}

	-- Always a character name or "Unknown", never a username.
	local function resolve(value: any): string?
		if value == nil or value == "" or type(value) == "boolean" then
			return nil
		end
		local name = get_cast_name(if typeof(value) == "Instance" then value.Name else value)
		if name then
			return name
		end
		local player = match_player(value)
		return player and (names[player] or UNKNOWN_CHARACTER) or nil
	end

	local function resolve_owner(instance: Instance): string?
		local node: Instance? = instance
		while node and node ~= game do
			local name = resolve(node)
			if name then
				return name
			end
			node = node.Parent
		end
		return nil
	end

	local function add(voter: string?, voted: string?)
		if not voter or not voted or voter == voted then
			return
		end
		local line = voter .. " voted for " .. voted
		if not seen[line] then
			seen[line] = true
			table.insert(lines, line)
		end
	end

	local function record(owner: string?, key: string, value: any)
		if is_reversed_vote(key) then
			add(resolve(value), owner)
		else
			add(owner, resolve(value))
		end
	end

	for _, container in { Workspace, ReplicatedStorage, Players, Teams } do
		for _, instance in container:GetDescendants() do
			local vote_named = is_vote_name(instance.Name)
			local grouped = is_in_vote_group(instance)
			if is_saved_data(instance) then
				continue
			end

			if instance:IsA("ValueBase") and (vote_named or grouped) then
				record(resolve_owner(instance), instance.Name, (instance :: any).Value)
			end

			for key, value in instance:GetAttributes() do
				if is_vote_name(key) then
					record(resolve_owner(instance), key, value)
				elseif vote_named or grouped then
					record(resolve(key) or resolve_owner(instance), key, value)
				end
			end

			-- Votes/<voted>/<voter> layout: each voter is listed under the person they chose.
			if grouped and instance.Parent and (instance:IsA("ValueBase") or instance:IsA("Folder")) then
				add(resolve(instance.Name), resolve(instance.Parent.Name))
			end
		end
	end

	-- Results the game writes on screen, such as "Katie voted for Dawn".
	for _, container in { Workspace, LocalPlayer:FindFirstChild("PlayerGui") } do
		for _, instance in container:GetDescendants() do
			if instance:IsA("TextLabel") then
				local text = instance.Text:gsub("<[^>]->", "")
				local voter, voted = text:match("^%s*(.-) voted for (.-)[%.!%s]*$")
				if voter then
					add(resolve(voter), resolve(voted))
				end
			end
		end
	end

	table.sort(lines)
	return lines
end

---------------------------------------------------------------- key system

local PLATOBOOST_HOSTS = { "https://api.platoboost.app", "https://api.platoboost.me" }
local KEY_FILE = "AliTRD_key.txt"
local KEY_RECHECK_INTERVAL = 10 * 60

local function is_keyless(username: string): boolean
	for _, keyless_username in KEYLESS_USERNAMES do
		if username:lower() == keyless_username:lower() then
			return true
		end
	end
	return false
end

-- SHA-256 as lowercase hex, the format Platoboost's own library uses for device ids.
local function sha256(message: string): string
	local constants, state = {}, {}
	local candidate = 2
	while #constants < 64 do
		local is_prime = true
		for divisor = 2, math.floor(math.sqrt(candidate)) do
			if candidate % divisor == 0 then
				is_prime = false
				break
			end
		end
		if is_prime then
			if #state < 8 then
				table.insert(state, math.floor(candidate ^ 0.5 % 1 * 2 ^ 32))
			end
			table.insert(constants, math.floor(candidate ^ (1 / 3) % 1 * 2 ^ 32))
		end
		candidate += 1
	end

	local padded = message .. "\128" .. string.rep("\0", (55 - #message) % 64) .. string.pack(">I8", #message * 8)
	for block = 1, #padded, 64 do
		local words = { string.unpack(">" .. string.rep("I4", 16), padded, block) }
		for index = 17, 64 do
			local w15, w2 = words[index - 15], words[index - 2]
			local s0 = bit32.bxor(bit32.rrotate(w15, 7), bit32.rrotate(w15, 18), bit32.rshift(w15, 3))
			local s1 = bit32.bxor(bit32.rrotate(w2, 17), bit32.rrotate(w2, 19), bit32.rshift(w2, 10))
			words[index] = (words[index - 16] + s0 + words[index - 7] + s1) % 2 ^ 32
		end
		local a, b, c, d, e, f, g, h = table.unpack(state)
		for index = 1, 64 do
			local s1 = bit32.bxor(bit32.rrotate(e, 6), bit32.rrotate(e, 11), bit32.rrotate(e, 25))
			local choice = bit32.bxor(bit32.band(e, f), bit32.band(bit32.bnot(e), g))
			local t1 = (h + s1 + choice + constants[index] + words[index]) % 2 ^ 32
			local s0 = bit32.bxor(bit32.rrotate(a, 2), bit32.rrotate(a, 13), bit32.rrotate(a, 22))
			local majority = bit32.bxor(bit32.band(a, b), bit32.band(a, c), bit32.band(b, c))
			h, g, f, e, d, c, b, a = g, f, e, (d + t1) % 2 ^ 32, c, b, a, (t1 + s0 + majority) % 2 ^ 32
		end
		for index, value in { a, b, c, d, e, f, g, h } do
			state[index] = (state[index] + value) % 2 ^ 32
		end
	end
	return (string.rep("%08x", 8):format(table.unpack(state)))
end

local device_id: string? = nil
local function get_device_id(): string
	if not device_id then
		local ok, id = pcall(function()
			return if gethwid then gethwid() else game:GetService("RbxAnalyticsService"):GetClientId()
		end)
		device_id = sha256(if ok and type(id) == "string" and id ~= "" then id else tostring(LocalPlayer.UserId))
	end
	return device_id :: string
end

-- Returns the service's "data" table, or nil and the reason there is none.
local function call_key_service(method: string, path: string, body: any?): (any, string?)
	local send = request or http_request
	if not send then
		return nil, "Your executor does not support web requests"
	end
	for _, host in PLATOBOOST_HOSTS do
		local ok, response = pcall(send, {
			Url = host .. path,
			Method = method,
			Body = if body then HttpService:JSONEncode(body) else nil,
			Headers = { ["Content-Type"] = "application/json" },
		})
		if ok and type(response) == "table" then
			if response.StatusCode == 429 then
				return nil, "Too many tries, wait 20 seconds"
			end
			local decoded_ok, decoded = pcall(function()
				return HttpService:JSONDecode(response.Body)
			end)
			if decoded_ok and type(decoded) == "table" then
				if decoded.success == true and type(decoded.data) == "table" then
					return decoded.data, nil
				end
				if type(decoded.message) == "string" then
					return nil, decoded.message
				end
			end
		end
	end
	return nil, "Could not reach the key service, try again"
end

-- true or false when the service answered, nil when it could not be asked.
local function is_key_valid(key: string): (boolean?, string?)
	local path = string.format(
		"/public/whitelist/%d?identifier=%s&key=%s",
		PLATOBOOST_SERVICE_ID, get_device_id(), HttpService:UrlEncode(key)
	)
	local data, problem = call_key_service("GET", path)
	if not data then
		return nil, problem
	end
	return data.valid == true, nil
end

local function load_key(): string?
	if not (isfile and readfile) then
		return nil
	end
	local ok, key = pcall(function()
		return if isfile(KEY_FILE) then readfile(KEY_FILE) else nil
	end)
	return if ok and type(key) == "string" and key ~= "" then key else nil
end

local active_key: string? = nil

local function check_key(raw_key: string): (boolean, string)
	local key = raw_key:gsub("%s", "")
	if key == "" then
		return false, "Paste your key first"
	end
	local valid, problem = is_key_valid(key)
	-- Keys you hand out yourself start with KEY_ and must be tied to a device on first use.
	if valid == false and key:sub(1, 4) == "KEY_" then
		local data, redeem_problem = call_key_service(
			"POST", "/public/redeem/" .. PLATOBOOST_SERVICE_ID, { identifier = get_device_id(), key = key }
		)
		valid, problem = data ~= nil and data.valid == true, redeem_problem
	end
	if not valid then
		return false, problem or "Key is wrong or expired"
	end
	active_key = key
	if writefile then
		pcall(writefile, KEY_FILE, key)
	end
	return true, "Key accepted"
end

local function get_key_link(): (string?, string?)
	local data, problem = call_key_service(
		"POST", "/public/start", { service = PLATOBOOST_SERVICE_ID, identifier = get_device_id() }
	)
	if data and type(data.url) == "string" then
		return data.url, nil
	end
	return nil, problem or "Could not get a link, try again"
end

---------------------------------------------------------------- movement

local FAST_WALK_SPEED = 60

local movement = { noclip = false, fast_walk = false, infinite_jump = false }
local disabled_parts: { [BasePart]: boolean } = {}
local original_speeds: { [Humanoid]: number } = {}
local connections: { RBXScriptConnection } = {}

local function get_humanoid(): Humanoid?
	local character = LocalPlayer.Character
	return character and character:FindFirstChildOfClass("Humanoid")
end

local function set_noclip(enabled: boolean)
	movement.noclip = enabled
	if not enabled then
		for part in disabled_parts do
			part.CanCollide = true
		end
		table.clear(disabled_parts)
	end
end

local function set_fast_walk(enabled: boolean)
	movement.fast_walk = enabled
	if not enabled then
		for humanoid, speed in original_speeds do
			humanoid.WalkSpeed = speed
		end
		table.clear(original_speeds)
	end
end

-- Runs before physics every frame, because the game resets collisions and speed by itself.
table.insert(connections, RunService.Stepped:Connect(function()
	local character = LocalPlayer.Character
	if movement.noclip and character then
		for _, part in character:GetDescendants() do
			if part:IsA("BasePart") and part.CanCollide then
				disabled_parts[part] = true
				part.CanCollide = false
			end
		end
	end
	local humanoid = get_humanoid()
	if movement.fast_walk and humanoid and humanoid.WalkSpeed ~= FAST_WALK_SPEED then
		original_speeds[humanoid] = original_speeds[humanoid] or humanoid.WalkSpeed
		humanoid.WalkSpeed = FAST_WALK_SPEED
	end
end))

table.insert(connections, LocalPlayer.CharacterAdded:Connect(function()
	table.clear(disabled_parts)
	table.clear(original_speeds)
end))

table.insert(connections, UserInputService.JumpRequest:Connect(function()
	local humanoid = get_humanoid()
	if movement.infinite_jump and humanoid and humanoid.Health > 0 then
		humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end))

---------------------------------------------------------------- UI

local loaded, Rayfield = pcall(function()
	return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
end)
if not loaded or not Rayfield then
	for _, connection in connections do
		connection:Disconnect()
	end
	warn("[Ali TRD] Rayfield did not load: " .. tostring(Rayfield))
	return
end

_G.AliTRDCleanup = function()
	_G.AliTRDCleanup = nil
	for _, connection in connections do
		connection:Disconnect()
	end
	set_noclip(false)
	set_fast_walk(false)
	Rayfield:Destroy()
end

local Window = Rayfield:CreateWindow({
	Name = "Ali TRD",
	LoadingTitle = "Ali TRD",
	LoadingSubtitle = "Made by Ali Abdulov",
	ShowText = "Ali TRD",
	Theme = "Amethyst",
	ToggleUIKeybind = "K",
	ConfigurationSaving = { Enabled = false },
	KeySystem = false,
})

local function notify(title: string, content: string)
	Rayfield:Notify({ Title = title, Content = content, Duration = 5 })
end

---------------------------------------------------------------- key tab

-- Waits until a key is accepted; returns false if this copy of the script was replaced meanwhile.
local function wait_for_key(): boolean
	local cleanup = _G.AliTRDCleanup
	local KeyTab = Window:CreateTab("Key")
	KeyTab:CreateSection("Key System")

	local key_text = ""
	local unlocked = false
	local working = false
	local status

	local function set_status(title: string, content: string)
		status:Set({ Title = title, Content = content })
	end

	-- Ignores extra taps while a request is running and never leaves the buttons stuck.
	local function run(action: () -> ())
		if working or unlocked then
			return
		end
		working = true
		if not pcall(action) then
			set_status("Something went wrong", "Please try again")
		end
		working = false
	end

	status = KeyTab:CreateParagraph({
		Title = "How to get a key",
		Content = "1. Tap Get Key and open the link in your browser\n2. Finish the tasks and copy your key\n3. Paste it below and tap Check Key",
	})

	KeyTab:CreateButton({
		Name = "Get Key",
		Callback = function()
			run(function()
				set_status("Getting your link...", "Please wait")
				local link, problem = get_key_link()
				if not link then
					set_status("No link", problem or "Please try again")
				elseif setclipboard and pcall(setclipboard, link) then
					set_status("Link copied!", "Open it in your browser, finish the tasks and copy your key")
					notify("Link copied!", "Open it in your browser")
				else
					set_status("Open this link in your browser", link)
				end
			end)
		end,
	})
	KeyTab:CreateInput({
		Name = "Your Key",
		CurrentValue = "",
		PlaceholderText = "Paste key here",
		RemoveTextAfterFocusLost = false,
		Callback = function(text: string)
			key_text = text
		end,
	})
	KeyTab:CreateButton({
		Name = "Check Key",
		Callback = function()
			run(function()
				-- The input only reports its text once it loses focus, which this same tap causes.
				task.wait(0.15)
				set_status("Checking your key...", "Please wait")
				local accepted, message = check_key(key_text)
				if accepted then
					set_status(message, "All tabs are unlocked")
					notify(message, "All tabs are unlocked")
					unlocked = true
				else
					set_status("Key not accepted", message)
					notify("Key not accepted", message)
				end
			end)
		end,
	})

	while not unlocked do
		if _G.AliTRDCleanup ~= cleanup then
			return false
		end
		task.wait(0.1)
	end
	return true
end

if not is_keyless(LocalPlayer.Name) then
	local saved_key = load_key()
	if not (saved_key and check_key(saved_key)) and not wait_for_key() then
		return
	end
end

---------------------------------------------------------------- tabs

local busy = false
local function run_once_at_a_time(title: string, action: () -> ())
	if busy then
		return
	end
	busy = true
	local ok, message = pcall(action)
	busy = false
	if not ok then
		notify(title .. " failed", tostring(message))
	end
end

local VotesTab = Window:CreateTab("Votes")
VotesTab:CreateSection("Voting Arena")

local votes_paragraph
VotesTab:CreateButton({
	Name = "Reveal Votes",
	Callback = function()
		run_once_at_a_time("Reveal Votes", function()
			local lines = collect_votes()
			if #lines == 0 then
				votes_paragraph:Set({ Title = "Votes", Content = "No votes found" })
			else
				votes_paragraph:Set({ Title = "Votes", Content = table.concat(lines, "\n") })
			end
		end)
	end,
})
votes_paragraph = VotesTab:CreateParagraph({ Title = "Votes", Content = "Press Reveal Votes during or right after voting." })

local TeleportTab = Window:CreateTab("Teleport")
TeleportTab:CreateSection("Teleports")

local teleport_paragraph
for _, target in TARGETS do
	TeleportTab:CreateButton({
		Name = target.icon .. " Teleport to " .. target.label,
		Callback = function()
			run_once_at_a_time("Teleport", function()
				local _, message, detail = teleport_to(target)
				teleport_paragraph:Set({ Title = message, Content = detail })
				notify(message, detail)
			end)
		end,
	})
end
teleport_paragraph = TeleportTab:CreateParagraph({ Title = "Last result", Content = "Nothing searched yet." })

local MovementTab = Window:CreateTab("Movement")
MovementTab:CreateSection("Movement")

MovementTab:CreateToggle({
	Name = "Noclip",
	CurrentValue = false,
	Callback = set_noclip,
})
MovementTab:CreateToggle({
	Name = "WalkSpeed 60",
	CurrentValue = false,
	Callback = set_fast_walk,
})
MovementTab:CreateToggle({
	Name = "Infinite Jump",
	CurrentValue = false,
	Callback = function(enabled: boolean)
		movement.infinite_jump = enabled
	end,
})

-- Closes the menu once the key runs out; a failed connection does not count as expired.
if active_key then
	local cleanup = _G.AliTRDCleanup
	task.spawn(function()
		while cleanup and _G.AliTRDCleanup == cleanup do
			task.wait(KEY_RECHECK_INTERVAL)
			if _G.AliTRDCleanup == cleanup and is_key_valid(active_key :: string) == false then
				notify("Key expired", "Run the script again to get a new key")
				task.wait(5)
				cleanup()
				return
			end
		end
	end)
end
