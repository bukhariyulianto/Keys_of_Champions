--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Net = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Net"))
local Gates = require(script.Gates)
local World = require(script.World)
local Data = require(script.Data)

local remotes = Instance.new("Folder")
remotes.Name = Net.Folder
local show = Instance.new("RemoteEvent")
show.Name = Net.Show
show.Parent = remotes
local answer = Instance.new("RemoteEvent")
answer.Name = Net.Answer
answer.Parent = remotes
local shoot = Instance.new("RemoteEvent")
shoot.Name = Net.Shoot
shoot.Parent = remotes
remotes.Parent = ReplicatedStorage

type State = { keys: { [string]: boolean }, clues: { [string]: boolean }, last: number, coop: number, coins: number, sold: number, flawed: boolean?, arrows: number, score: number, shot: number }
local states: { [Player]: State } = {}
local doors: { [string]: BasePart } = {}

local function near(player: Player, target: BasePart): boolean
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	return root ~= nil and ((root :: BasePart).Position - target.Position).Magnitude <= 20
end

local function message(player: Player, title: string, text: string, sound: string?)
	show:FireClient(player, { title = title, text = text, sound = sound or "page" })
end

local function stat(player: Player, name: string, value: number)
	local stats = player:FindFirstChild("leaderstats")
	local v = stats and stats:FindFirstChild(name)
	if v then (v :: IntValue).Value = value end
end

-- Co-op: clue dihitung gabungan dengan teman co-op yang berdiri di gerbang.
local function hasClues(player: Player, gate: any): boolean
	local me = states[player]
	for i in gate.clues do
		local key = gate.id .. i
		local found = me.clues[key]
		if me.coop > 0 then
			for other, s in states do
				if s.coop > 0 and s.clues[key] and near(other, doors[gate.id]) then found = true end
			end
		end
		if not found then return false end
	end
	return true
end

local folder = World.build()
for _, gate in Gates do
	local door = World.gate(folder, gate.name, gate.x)
	doors[gate.id] = door
	for i, clue in gate.clues do
		local book = World.book(folder, clue.title, Vector3.new(gate.x + (i == 1 and -9 or 9), 2, -15))
		World.prompt(book, "Baca").Triggered:Connect(function(player)
			local s = states[player]
			if not s then return end
			if s.coop > 0 and s.coop ~= i then
				message(player, "Clue temanmu", "Mode co-op: buku ini dibaca pasanganmu. Minta ia menceritakannya.")
				return
			end
			s.clues[gate.id .. i] = true
			message(player, clue.title, clue.text)
		end)
	end
	World.prompt(door, "Ketuk").Triggered:Connect(function(player)
		local s = states[player]
		if not s then return end
		if s.keys[gate.id] then
			message(player, gate.name, "Kunci Ilmu gerbang ini sudah kamu miliki.")
			return
		end
		if not hasClues(player, gate) then
			message(player, gate.name, "Kedua clue belum lengkap. Mode co-op: ajak pasanganmu berdiri di gerbang.", "fail")
			return
		end
		show:FireClient(player, { title = gate.name, text = gate.question, options = gate.options, gateId = gate.id })
	end)
end

local stall = World.station(folder, "Lapak Kurma", Vector3.new(-40, 2.5, 25), Color3.fromRGB(150, 95, 50))
World.prompt(stall, "Layani pembeli").Triggered:Connect(function(player)
	local s = states[player]
	if not s then return end
	if s.flawed == nil then s.flawed = math.random() < 0.5 end
	show:FireClient(player, {
		title = "Pembeli bertanya",
		text = if s.flawed then "Kurma di keranjangmu ada yang rusak. Apa jawabmu?" else "Kurma di keranjangmu semuanya baik. Apa jawabmu?",
		options = { "Semuanya bagus", "Ada yang rusak, harganya saya kurangi" },
		gateId = "pasar",
	})
end)

local board = World.station(folder, "Papan Co-op", Vector3.new(20, 2.5, 35), Color3.fromRGB(40, 120, 110))
World.prompt(board, "Gabung/keluar").Triggered:Connect(function(player)
	local s = states[player]
	if not s then return end
	if s.coop > 0 then
		s.coop = 0
		message(player, "Co-op", "Kamu kembali bermain sendiri.")
		return
	end
	local count = { 0, 0 }
	for _, other in states do
		if other.coop > 0 then count[other.coop] += 1 end
	end
	s.coop = if count[1] <= count[2] then 1 else 2
	s.clues = {}
	message(player, "Co-op", "Kamu pemegang clue " .. s.coop .. ". Pasanganmu juga perlu bergabung di sini.", "ok")
end)

World.target(folder)
local range = World.station(folder, "Garis Panah", Vector3.new(40, 1, 35), Color3.fromRGB(90, 70, 50))
local bow = World.prompt(range, "Lepas panah")
bow:SetAttribute("Archery", true)

shoot.OnServerEvent:Connect(function(player: Player, t: unknown)
	local s = states[player]
	if not s or type(t) ~= "number" or t ~= t then return end
	if math.abs(workspace:GetServerTimeNow() - t) > 0.6 or os.clock() - s.shot < 1 or not near(player, range) then return end
	s.shot = os.clock()
	s.arrows += 1
	local hit = math.abs(Net.targetOffset(t)) <= 2.5
	if hit then s.score += 1 end
	local text = (if hit then "Kena! " else "Meleset. ") .. s.score .. "/" .. s.arrows
	if s.arrows >= 5 then
		local stats = player:FindFirstChild("leaderstats")
		local best = stats and stats:FindFirstChild("Panahan")
		if best then (best :: IntValue).Value = math.max((best :: IntValue).Value, s.score) end
		text ..= " - ronde selesai"
		s.arrows, s.score = 0, 0
	end
	message(player, "Memanah", text, if hit then "ok" else "fail")
end)

answer.OnServerEvent:Connect(function(player: Player, gateId: unknown, choice: unknown)
	local s = states[player]
	if not s or type(gateId) ~= "string" or type(choice) ~= "number" then return end
	if os.clock() - s.last < 2 then return end
	s.last = os.clock()
	if gateId == "pasar" then
		if s.flawed == nil or (choice ~= 1 and choice ~= 2) or not near(player, stall) then return end
		local honest = choice == (if s.flawed then 2 else 1)
		s.flawed = nil
		if not honest then
			message(player, "Transaksi batal", "Jawabanmu tidak sesuai keadaan barang. Pedagang tidak boleh menipu (Muslim 102).", "fail")
			return
		end
		s.sold += 1
		s.coins += 4
		if s.sold == 5 then s.coins += 10 end
		stat(player, "Koin", s.coins)
		message(player, "Terjual", if s.sold == 5 then "Quest 5 keranjang jujur selesai! Bonus 10 koin." else "Keranjang jujur: " .. s.sold, "ok")
		return
	end
	for _, gate in Gates do
		if gate.id ~= gateId then continue end
		if s.keys[gate.id] or not near(player, doors[gate.id]) then return end
		if not hasClues(player, gate) then return end
		if choice ~= gate.correct then
			message(player, "Belum tepat", gate.hint, "fail")
			return
		end
		s.keys[gate.id] = true
		local stats = player:FindFirstChild("leaderstats")
		local value = stats and stats:FindFirstChild("Kunci")
		if value then (value :: IntValue).Value += 1 end
		message(player, "Kunci Ilmu didapat!", gate.fact, "ok")
		task.spawn(Data.save, player.UserId, s.keys)
	end
end)

local function added(player: Player)
	local keys = Data.load(player.UserId)
	if not player.Parent then return end
	states[player] = { keys = keys, clues = {}, last = 0, coop = 0, coins = 0, sold = 0, flawed = nil, arrows = 0, score = 0, shot = 0 }
	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"
	local value = Instance.new("IntValue")
	value.Name = "Kunci"
	for _ in keys do value.Value += 1 end
	value.Parent = stats
	for _, name in { "Koin", "Panahan" } do
		local v = Instance.new("IntValue")
		v.Name = name
		v.Parent = stats
	end
	stats.Parent = player
end

Players.PlayerAdded:Connect(added)
for _, p in Players:GetPlayers() do task.spawn(added, p) end

Players.PlayerRemoving:Connect(function(player)
	local s = states[player]
	states[player] = nil
	if s then Data.save(player.UserId, s.keys) end
end)

game:BindToClose(function()
	for player, s in states do Data.save(player.UserId, s.keys) end
end)
