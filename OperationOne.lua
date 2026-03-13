local link = "https://work.ink/23kL/operation-one-script"
local correctKey = "6352-7462-6583-74626"

setclipboard(link)

local player = game.Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = player:WaitForChild("PlayerGui")

-- KEY GUI
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0,420,0,180)
Frame.Position = UDim2.new(0.5,-210,0.5,-90)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,40)
Title.Text = "Key System"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.TextSize = 20
Title.Parent = Frame

local KeyBox = Instance.new("TextBox")
KeyBox.Position = UDim2.new(0.05,0,0.4,0)
KeyBox.Size = UDim2.new(0.6,0,0,35)
KeyBox.Text = ""
KeyBox.PlaceholderText = "Enter Key"
KeyBox.BackgroundColor3 = Color3.fromRGB(35,35,35)
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.Parent = Frame

local CopyButton = Instance.new("TextButton")
CopyButton.Position = UDim2.new(0.68,0,0.4,0)
CopyButton.Size = UDim2.new(0.27,0,0,35)
CopyButton.Text = "Copy Link"
CopyButton.BackgroundColor3 = Color3.fromRGB(45,45,45)
CopyButton.TextColor3 = Color3.new(1,1,1)
CopyButton.Parent = Frame

local Submit = Instance.new("TextButton")
Submit.Position = UDim2.new(0.25,0,0.65,0)
Submit.Size = UDim2.new(0.5,0,0,35)
Submit.Text = "Submit Key"
Submit.BackgroundColor3 = Color3.fromRGB(50,50,50)
Submit.TextColor3 = Color3.new(1,1,1)
Submit.Parent = Frame

CopyButton.MouseButton1Click:Connect(function()
	setclipboard(link)
end)

-- ESP GUI
local ESPFrame = Instance.new("Frame")
ESPFrame.Size = UDim2.new(0,200,0,120)
ESPFrame.Position = UDim2.new(0.5,-100,0.5,-60)
ESPFrame.BackgroundColor3 = Color3.fromRGB(35,35,35)
ESPFrame.Visible = false
ESPFrame.Active = true
ESPFrame.Draggable = true
ESPFrame.Parent = ScreenGui

local ESPButton = Instance.new("TextButton")
ESPButton.Size = UDim2.new(0.8,0,0,40)
ESPButton.Position = UDim2.new(0.1,0,0.3,0)
ESPButton.Text = "Toggle ESP"
ESPButton.BackgroundColor3 = Color3.fromRGB(60,60,60)
ESPButton.TextColor3 = Color3.new(1,1,1)
ESPButton.Parent = ESPFrame

local espEnabled = false

local function addESP(p)
	if p ~= player then
		p.CharacterAdded:Connect(function(char)
			if espEnabled then
				local highlight = Instance.new("Highlight")
				highlight.FillColor = Color3.fromRGB(255,0,0)
				highlight.OutlineColor = Color3.fromRGB(255,255,255)
				highlight.Parent = char
			end
		end)

		if p.Character and espEnabled then
			local highlight = Instance.new("Highlight")
			highlight.FillColor = Color3.fromRGB(255,0,0)
			highlight.OutlineColor = Color3.fromRGB(255,255,255)
			highlight.Parent = p.Character
		end
	end
end

ESPButton.MouseButton1Click:Connect(function()
	espEnabled = not espEnabled
	
	for _,p in pairs(game.Players:GetPlayers()) do
		if p ~= player and p.Character then
			local existing = p.Character:FindFirstChildOfClass("Highlight")
			
			if espEnabled then
				if not existing then
					local highlight = Instance.new("Highlight")
					highlight.FillColor = Color3.fromRGB(255,0,0)
					highlight.OutlineColor = Color3.fromRGB(255,255,255)
					highlight.Parent = p.Character
				end
			else
				if existing then
					existing:Destroy()
				end
			end
		end
	end
end)

for _,p in pairs(game.Players:GetPlayers()) do
	addESP(p)
end

game.Players.PlayerAdded:Connect(addESP)

Submit.MouseButton1Click:Connect(function()
	if KeyBox.Text == correctKey then
		Frame.Visible = false
		ESPFrame.Visible = true
	end
end)
