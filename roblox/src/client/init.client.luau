--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Net = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Net"))
local remotes = ReplicatedStorage:WaitForChild(Net.Folder)
local show = remotes:WaitForChild(Net.Show) :: RemoteEvent
local answer = remotes:WaitForChild(Net.Answer) :: RemoteEvent

local gui = Instance.new("ScreenGui")
gui.Name = "MuseumUI"
gui.ResetOnSpawn = false
gui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
gui.Enabled = false

local panel = Instance.new("Frame")
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.5)
panel.Size = UDim2.fromScale(0.85, 0.8)
panel.BackgroundColor3 = Color3.fromRGB(28, 40, 76)
local limit = Instance.new("UISizeConstraint")
limit.MaxSize = Vector2.new(480, 420)
limit.Parent = panel
Instance.new("UICorner").Parent = panel
local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0.02, 0)
list.HorizontalAlignment = Enum.HorizontalAlignment.Center
list.VerticalAlignment = Enum.VerticalAlignment.Center
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = panel
panel.Parent = gui
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

local function add(class: string, text: string, height: number, order: number): any
	local item = Instance.new(class) :: any
	item.Size = UDim2.fromScale(0.9, height)
	item.LayoutOrder = order
	item.Text = text
	item.TextScaled = true
	item.TextColor3 = Color3.new(1, 1, 1)
	item.BackgroundColor3 = Color3.fromRGB(60, 80, 140)
	item.BackgroundTransparency = class == "TextLabel" and 1 or 0
	local max = Instance.new("UITextSizeConstraint")
	max.MaxTextSize = 22
	max.Parent = item
	item.Parent = panel
	return item
end

local SoundService = game:GetService("SoundService")
local RunService = game:GetService("RunService")
local PromptService = game:GetService("ProximityPromptService")

-- Isi dengan ID audio dari Creator Store (mis. angin gurun), contoh "rbxassetid://123".
local AMBIENT_ID = ""
if AMBIENT_ID ~= "" then
	local wind = Instance.new("Sound")
	wind.SoundId, wind.Looped, wind.Volume = AMBIENT_ID, true, 0.2
	wind.Parent = SoundService
	wind:Play()
end

local speeds: { [string]: number } = { page = 0.8, ok = 1.4, fail = 0.45 }
local ping = Instance.new("Sound")
ping.SoundId = "rbxasset://sounds/electronicpingshort.wav"
ping.Volume = 0.4
ping.Parent = SoundService

local shoot = remotes:WaitForChild(Net.Shoot) :: RemoteEvent
PromptService.PromptTriggered:Connect(function(prompt)
	if prompt:GetAttribute("Archery") then shoot:FireServer(workspace:GetServerTimeNow()) end
end)

local model = workspace:WaitForChild("Museum"):WaitForChild("Sasaran") :: Model
local board = model:WaitForChild("Papan") :: BasePart
local home = board.Position
RunService.RenderStepped:Connect(function()
	board.Position = home + Vector3.new(Net.targetOffset(workspace:GetServerTimeNow()), 0, 0)
end)

show.OnClientEvent:Connect(function(data: any)
	ping.PlaybackSpeed = speeds[data.sound] or 1
	ping:Play()
	for _, child in panel:GetChildren() do
		if child:IsA("GuiObject") then child:Destroy() end
	end
	add("TextLabel", data.title, 0.13, 1)
	add("TextLabel", data.text, 0.3, 2)
	for i, option in data.options or {} do
		add("TextButton", option, 0.12, 2 + i).Activated:Connect(function()
			gui.Enabled = false
			answer:FireServer(data.gateId, i)
		end)
	end
	add("TextButton", "Tutup", 0.11, 9).Activated:Connect(function()
		gui.Enabled = false
	end)
	gui.Enabled = true
end)
