local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local placeId = game.PlaceId

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = player:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

-- OPEN BUTTON
local open = Instance.new("TextButton")
open.Parent = gui
open.Size = UDim2.new(0,50,0,50)
open.Position = UDim2.new(0,20,0.5,-25)
open.Text = "≡"
open.TextScaled = true
open.BackgroundColor3 = Color3.fromRGB(0,170,255)

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1,0)
corner.Parent = open

-- FRAME
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,220,0,160)
frame.Position = UDim2.new(0.5,-110,0.5,-80)
frame.BackgroundColor3 = Color3.fromRGB(35,35,35)
frame.Visible = false
frame.Active = true
frame.Draggable = true

local corner2 = Instance.new("UICorner")
corner2.CornerRadius = UDim.new(0,10)
corner2.Parent = frame

-- TITLE
local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,30)
title.BackgroundTransparency = 1
title.Text = "SERVER MENU"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true

-- HOP SERVER
local hop = Instance.new("TextButton")
hop.Parent = frame
hop.Size = UDim2.new(0.9,0,0,30)
hop.Position = UDim2.new(0.05,0,0.3,0)
hop.Text = "Hop Server"

-- LOW SERVER
local low = Instance.new("TextButton")
low.Parent = frame
low.Size = UDim2.new(0.9,0,0,30)
low.Position = UDim2.new(0.05,0,0.55,0)
low.Text = "Low Server"

-- REJOIN
local rejoin = Instance.new("TextButton")
rejoin.Parent = frame
rejoin.Size = UDim2.new(0.9,0,0,30)
rejoin.Position = UDim2.new(0.05,0,0.8,0)
rejoin.Text = "Rejoin"

-- OPEN MENU
open.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

-- REJOIN
rejoin.MouseButton1Click:Connect(function()
	TeleportService:Teleport(placeId,player)
end)

-- HOP SERVER
hop.MouseButton1Click:Connect(function()

	local req = HttpService:JSONDecode(
		game:HttpGet(
			"https://games.roblox.com/v1/games/"..
			placeId..
			"/servers/Public?sortOrder=Asc&limit=100"
		)
	)

	local servers = {}

	for _,v in pairs(req.data) do
		if v.playing < v.maxPlayers then
			table.insert(servers,v.id)
		end
	end

	if #servers > 0 then
		TeleportService:TeleportToPlaceInstance(placeId,servers[math.random(1,#servers)],player)
	end

end)

-- LOW SERVER
low.MouseButton1Click:Connect(function()

	local req = HttpService:JSONDecode(
		game:HttpGet(
			"https://games.roblox.com/v1/games/"..
			placeId..
			"/servers/Public?sortOrder=Asc&limit=100"
		)
	)

	for _,v in pairs(req.data) do
		if v.playing < v.maxPlayers then
			TeleportService:TeleportToPlaceInstance(placeId,v.id,player)
			break
		end
	end

end)
