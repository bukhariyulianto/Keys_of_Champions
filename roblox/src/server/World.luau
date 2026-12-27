--!strict
local World = {}

local function part(name: string, size: Vector3, pos: Vector3, color: Color3, parent: Instance): Part
	local p = Instance.new("Part")
	p.Name, p.Size, p.Position, p.Color = name, size, pos, color
	p.Anchored = true
	p.Material = Enum.Material.SmoothPlastic
	p.Parent = parent
	return p
end

local function label(target: BasePart, text: string)
	local gui = Instance.new("BillboardGui")
	gui.Size = UDim2.fromScale(10, 2)
	gui.StudsOffsetWorldSpace = Vector3.new(0, target.Size.Y / 2 + 2, 0)
	gui.MaxDistance = 80
	local t = Instance.new("TextLabel")
	t.Size = UDim2.fromScale(1, 1)
	t.BackgroundTransparency = 1
	t.TextScaled = true
	t.TextColor3 = Color3.fromRGB(255, 224, 140)
	t.TextStrokeTransparency = 0.3
	t.Text = text
	t.Parent = gui
	gui.Parent = target
end

function World.prompt(target: BasePart, action: string): ProximityPrompt
	local p = Instance.new("ProximityPrompt")
	p.ActionText = action
	p.ObjectText = target.Name
	p.MaxActivationDistance = 10
	p.RequiresLineOfSight = false
	p.Parent = target
	return p
end

function World.build(): Folder
	local folder = Instance.new("Folder")
	folder.Name = "Museum"
	folder.Parent = workspace
	part("Lantai", Vector3.new(120, 1, 120), Vector3.new(0, 0, 0), Color3.fromRGB(196, 164, 112), folder)
	local spawn = Instance.new("SpawnLocation")
	spawn.Size, spawn.Position, spawn.Anchored = Vector3.new(8, 1, 8), Vector3.new(0, 1, 40), true
	spawn.Color = Color3.fromRGB(28, 40, 76)
	spawn.Parent = folder
	-- Jalur cahaya menuju gerbang
	for z = 30, -20, -10 do
		local l = part("Jalur", Vector3.new(3, 0.2, 5), Vector3.new(0, 0.6, z), Color3.fromRGB(255, 208, 90), folder)
		l.Material = Enum.Material.Neon
		l.CanCollide = false
	end
	return folder
end

function World.gate(folder: Folder, name: string, x: number): BasePart
	local night = Color3.fromRGB(28, 40, 76)
	for _, dx in { -7, 7 } do
		part("Tiang", Vector3.new(3, 14, 3), Vector3.new(x + dx, 7, -30), night, folder)
	end
	part("Ambang", Vector3.new(17, 3, 3), Vector3.new(x, 15.5, -30), night, folder)
	local door = part(name, Vector3.new(11, 12, 1), Vector3.new(x, 6.5, -30), Color3.fromRGB(230, 180, 60), folder)
	door.Material = Enum.Material.Neon
	door.Transparency = 0.3
	label(door, name)
	return door
end

function World.book(folder: Folder, title: string, pos: Vector3): BasePart
	local b = part(title, Vector3.new(4, 3, 3), pos, Color3.fromRGB(122, 78, 42), folder)
	label(b, title)
	return b
end

function World.station(folder: Folder, name: string, pos: Vector3, color: Color3): BasePart
	local p = part(name, Vector3.new(8, 4, 4), pos, color, folder)
	label(p, name)
	return p
end

function World.target(folder: Folder)
	local model = Instance.new("Model")
	model.Name = "Sasaran"
	model.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	local p = part("Papan", Vector3.new(5, 5, 1), Vector3.new(40, 5, 15), Color3.fromRGB(200, 60, 50), model)
	p.CanCollide = false
	part("Tengah", Vector3.new(1, 8, 0.2), Vector3.new(40, 5, 14), Color3.new(1, 1, 1), model).CanCollide = false
	model.PrimaryPart = p
	model.Parent = folder
end

return World
