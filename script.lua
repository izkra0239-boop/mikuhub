-- Miku V1 - Panel Completo con Teletransporte por Nombre
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Eliminar interfaz previa si existe
if LocalPlayer.PlayerGui:FindFirstChild("MikuHubV1") then
	LocalPlayer.PlayerGui.MikuHubV1:Destroy()
end

-- Variables de Estado
local speedVal = 16
local jumpVal = 50
local noclipEnabled = false
local hitboxEnabled = false
local hitboxSize = 10
local espEnabled = false
local staminaEnabled = false
local flyEnabled = false
local godModeEnabled = false
local clickTpEnabled = false

-- Color Neón de Miku
local mikuNeonColor = Color3.fromRGB(57, 197, 187)

-- Interfaz Principal
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MikuHubV1"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- 1. BURBUJA FLOTANTE MÓVIL
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(15, 23, 42)
ToggleBtn.Text = "🌸"
ToggleBtn.TextSize = 22
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = mikuNeonColor
ToggleStroke.Thickness = 2.5
ToggleStroke.Parent = ToggleBtn

-- 2. MARCO PRINCIPAL
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 540, 0, 320)
MainFrame.Position = UDim2.new(0.5, -270, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 20, 32)
MainFrame.BackgroundTransparency = 0.15
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 16)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = mikuNeonColor
MainStroke.Thickness = 3
MainStroke.Parent = MainFrame

-- BARRA SUPERIOR
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundTransparency = 1
Header.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0.6, 0, 1, 0)
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Miku <font color='#39c5bb'>V1</font>"
TitleLabel.RichText = true
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local Badge = Instance.new("TextLabel")
Badge.Size = UDim2.new(0, 65, 0, 20)
Badge.Position = UDim2.new(0, 110, 0.5, -10)
Badge.BackgroundColor3 = mikuNeonColor
Badge.Text = "v1.0.7"
Badge.TextColor3 = Color3.fromRGB(15, 20, 32)
Badge.TextSize = 11
Badge.Font = Enum.Font.GothamBold
Badge.Parent = Header

local BadgeCorner = Instance.new("UICorner")
BadgeCorner.CornerRadius = UDim.new(0, 6)
BadgeCorner.Parent = Badge

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0.5, -15)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(148, 163, 184)
CloseBtn.TextSize = 14
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = Header

CloseBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
end)

ToggleBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

-- BARRA LATERAL
local SideBar = Instance.new("Frame")
SideBar.Size = UDim2.new(0, 130, 1, -40)
SideBar.Position = UDim2.new(0, 0, 0, 40)
SideBar.BackgroundTransparency = 1
SideBar.Parent = MainFrame

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 5)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.Parent = SideBar

-- CONTENEDOR DE CONTENIDO
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -140, 1, -50)
ContentArea.Position = UDim2.new(0, 135, 0, 45)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

-- CONTENEDORES DE PESTAÑAS
local Tabs = {}
local TabButtons = {}

local function createTab(name, iconText)
	local tabScroll = Instance.new("ScrollingFrame")
	tabScroll.Size = UDim2.new(1, 0, 1, 0)
	tabScroll.BackgroundTransparency = 1
	tabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	tabScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	tabScroll.ScrollBarThickness = 2
	tabScroll.ScrollBarImageColor3 = mikuNeonColor
	tabScroll.Visible = false
	tabScroll.Parent = ContentArea

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 8)
	layout.Parent = tabScroll

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.9, 0, 0, 32)
	btn.BackgroundColor3 = Color3.fromRGB(20, 27, 44)
	btn.BackgroundTransparency = 0.5
	btn.Text = iconText .. "  " .. name
	btn.TextColor3 = Color3.fromRGB(148, 163, 184)
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamMedium
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Parent = SideBar

	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, 10)
	padding.Parent = btn

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 8)
	btnCorner.Parent = btn

	btn.MouseButton1Click:Connect(function()
		for _, t in pairs(Tabs) do t.Visible = false end
		for _, b in pairs(TabButtons) do 
			b.BackgroundColor3 = Color3.fromRGB(20, 27, 44)
			b.TextColor3 = Color3.fromRGB(148, 163, 184)
		end
		tabScroll.Visible = true
		btn.BackgroundColor3 = mikuNeonColor
		btn.TextColor3 = Color3.fromRGB(15, 20, 32)
	end)

	Tabs[name] = tabScroll
	TabButtons[name] = btn
	return tabScroll
end

local TabInfo = createTab("Info", "ℹ️")
local TabBattle = createTab("Batalla", "⚔️")
local TabGeneral = createTab("General", "⚙️")
local TabSettings = createTab("Ajustes", "🔧")

Tabs["Info"].Visible = true
TabButtons["Info"].BackgroundColor3 = mikuNeonColor
TabButtons["Info"].TextColor3 = Color3.fromRGB(15, 20, 32)

-- FUNCIONES DE ELEMENTOS UI
local function addToggle(parent, titleText, default, callback)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.96, 0, 0, 36)
	frame.BackgroundColor3 = Color3.fromRGB(20, 27, 44)
	frame.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.7, 0, 1, 0)
	label.Position = UDim2.new(0, 10, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = titleText
	label.TextColor3 = Color3.fromRGB(226, 232, 240)
	label.TextSize = 12
	label.Font = Enum.Font.Gotham
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame

	local switch = Instance.new("TextButton")
	switch.Size = UDim2.new(0, 40, 0, 20)
	switch.Position = UDim2.new(1, -48, 0.5, -10)
	switch.BackgroundColor3 = default and mikuNeonColor or Color3.fromRGB(51, 65, 85)
	switch.Text = default and "ON" or "OFF"
	switch.TextColor3 = default and Color3.fromRGB(15, 20, 32) or Color3.fromRGB(255, 255, 255)
	switch.TextSize = 10
	switch.Font = Enum.Font.GothamBold
	switch.Parent = frame

	local swCorner = Instance.new("UICorner")
	swCorner.CornerRadius = UDim.new(1, 0)
	swCorner.Parent = switch

	local state = default
	switch.MouseButton1Click:Connect(function()
		state = not state
		switch.Text = state and "ON" or "OFF"
		switch.BackgroundColor3 = state and mikuNeonColor or Color3.fromRGB(51, 65, 85)
		switch.TextColor3 = state and Color3.fromRGB(15, 20, 32) or Color3.fromRGB(255, 255, 255)
		callback(state)
	end)
end

local function addSlider(parent, titleText, min, max, default, callback)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.96, 0, 0, 45)
	frame.BackgroundColor3 = Color3.fromRGB(20, 27, 44)
	frame.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.6, 0, 0, 20)
	label.Position = UDim2.new(0, 10, 0, 4)
	label.BackgroundTransparency = 1
	label.Text = titleText
	label.TextColor3 = Color3.fromRGB(226, 232, 240)
	label.TextSize = 12
	label.Font = Enum.Font.Gotham
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame

	local valLabel = Instance.new("TextLabel")
	valLabel.Size = UDim2.new(0.3, 0, 0, 20)
	valLabel.Position = UDim2.new(0.67, 0, 0, 4)
	valLabel.BackgroundTransparency = 1
	valLabel.Text = tostring(default)
	valLabel.TextColor3 = Color3.fromRGB(148, 163, 184)
	valLabel.TextSize = 11
	valLabel.Font = Enum.Font.Gotham
	valLabel.TextXAlignment = Enum.TextXAlignment.Right
	valLabel.Parent = frame

	local sliderBG = Instance.new("TextButton")
	sliderBG.Size = UDim2.new(0.94, 0, 0, 6)
	sliderBG.Position = UDim2.new(0.03, 0, 0, 30)
	sliderBG.BackgroundColor3 = Color3.fromRGB(51, 65, 85)
	sliderBG.Text = ""
	sliderBG.AutoButtonColor = false
	sliderBG.Parent = frame

	local sliderFill = Instance.new("Frame")
	sliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
	sliderFill.BackgroundColor3 = mikuNeonColor
	sliderFill.BorderSizePixel = 0
	sliderFill.Parent = sliderBG

	local isDragging = false
	local function update(input)
		local pos = math.clamp((input.Position.X - sliderBG.AbsolutePosition.X) / sliderBG.AbsoluteSize.X, 0, 1)
		local val = math.floor(min + (max - min) * pos)
		sliderFill.Size = UDim2.new(pos, 0, 1, 0)
		valLabel.Text = tostring(val)
		callback(val)
	end

	sliderBG.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			isDragging = true
			update(input)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			isDragging = false
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if isDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			update(input)
		end
	end)
end

-- PESTAÑA DE INFORMACIÓN
local InfoText = Instance.new("TextLabel")
InfoText.Size = UDim2.new(0.95, 0, 0, 220)
InfoText.BackgroundTransparency = 1
InfoText.Text = [[
.-----------------------------------.
|   01001101 01001001 01001011 01010101|
|      __  __ _____ _  CU   _   _   |
|     |  \/  |_   _| |/ /  | | | |  |
|     | |\/| | | | | ' /   | | | |  |
|     | |  | |_| |_| . \   \ \_/ /  |
|     |_|  |_|_____|_|\_\   \___/   |
|                                   |
|   [ Version: 1.0.4.1 - Build 41 ] |
|   ------------------------------- |
|       script hecho por hackira     |
'-----------------------------------'
]]
InfoText.TextColor3 = mikuNeonColor
InfoText.TextSize = 10
InfoText.Font = Enum.Font.Code
InfoText.TextXAlignment = Enum.TextXAlignment.Center
InfoText.Parent = TabInfo

-- PESTAÑA BATALLA
addToggle(TabBattle, "No Clip", false, function(s) 
	noclipEnabled = s 
	if not s then
		local char = LocalPlayer.Character
		if char then
			for _, part in pairs(char:GetDescendants()) do
				if part:IsA("BasePart") then part.CanCollide = true end
			end
		end
	end
end)

addSlider(TabBattle, "Velocidad Ajustable", 16, 250, 16, function(v) speedVal = v end)
addSlider(TabBattle, "Salto Ajustable", 50, 300, 50, function(v) jumpVal = v end)

addToggle(TabBattle, "Hitbox Expandible", false, function(s) 
	hitboxEnabled = s 
	if not s then
		for _, targetPlayer in pairs(Players:GetPlayers()) do
			if targetPlayer ~= LocalPlayer and targetPlayer.Character then
				local tRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
				if tRoot then
					tRoot.Size = Vector3.new(2, 2, 1)
					tRoot.Transparency = 1
					tRoot.CanCollide = true
				end
			end
		end
	end
end)

addSlider(TabBattle, "Tamaño Hitbox", 2, 50, 10, function(v) hitboxSize = v end)

addToggle(TabBattle, "ESP de Caja", false, function(s) 
	espEnabled = s 
	if not s then
		for _, targetPlayer in pairs(Players:GetPlayers()) do
			if targetPlayer.Character then
				local existingBox = targetPlayer.Character:FindFirstChild("MikuESPBox")
				if existingBox then existingBox:Destroy() end
			end
		end
	end
end)

-- PESTAÑA GENERAL
addToggle(TabGeneral, "Vuelo (Fly)", false, function(s) flyEnabled = s end)
addToggle(TabGeneral, "Modo Dios (God Mode)", false, function(s) godModeEnabled = s end)
addToggle(TabGeneral, "Energía Infinita", false, function(s) staminaEnabled = s end)
addToggle(TabGeneral, "Teletransporte por Tap / Click", false, function(s) clickTpEnabled = s end)

-- CAJA DE TEXTO: TELETRANSPORTE A JUGADOR POR NOMBRE
local tpPlayerFrame = Instance.new("Frame")
tpPlayerFrame.Size = UDim2.new(0.96, 0, 0, 42)
tpPlayerFrame.BackgroundColor3 = Color3.fromRGB(20, 27, 44)
tpPlayerFrame.Parent = TabGeneral

local tpCorner = Instance.new("UICorner")
tpCorner.CornerRadius = UDim.new(0, 8)
tpCorner.Parent = tpPlayerFrame

local nameInput = Instance.new("TextBox")
nameInput.Size = UDim2.new(0.68, 0, 0, 28)
nameInput.Position = UDim2.new(0, 8, 0.5, -14)
nameInput.BackgroundColor3 = Color3.fromRGB(15, 20, 32)
nameInput.Text = ""
nameInput.PlaceholderText = "Nombre del jugador..."
nameInput.TextColor3 = Color3.fromRGB(255, 255, 255)
nameInput.PlaceholderColor3 = Color3.fromRGB(100, 116, 139)
nameInput.TextSize = 11
nameInput.Font = Enum.Font.Gotham
nameInput.Parent = tpPlayerFrame

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 6)
inputCorner.Parent = nameInput

local tpBtn = Instance.new("TextButton")
tpBtn.Size = UDim2.new(0.24, 0, 0, 28)
tpBtn.Position = UDim2.new(0.73, 0, 0.5, -14)
tpBtn.BackgroundColor3 = mikuNeonColor
tpBtn.Text = "Ir a TP"
tpBtn.TextColor3 = Color3.fromRGB(15, 20, 32)
tpBtn.TextSize = 11
tpBtn.Font = Enum.Font.GothamBold
tpBtn.Parent = tpPlayerFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 6)
btnCorner.Parent = tpBtn

tpBtn.MouseButton1Click:Connect(function()
	local searchText = nameInput.Text:lower()
	if searchText == "" then return end

	for _, target in pairs(Players:GetPlayers()) do
		if target ~= LocalPlayer and (target.Name:lower():find(searchText) or target.DisplayName:lower():find(searchText)) then
			if target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
				local myChar = LocalPlayer.Character
				if myChar and myChar:FindFirstChild("HumanoidRootPart") then
					myChar.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
				end
			end
			break
		end
	end
end)

-- PESTAÑA AJUSTES
addSlider(TabSettings, "Opacidad del Panel (%)", 10, 100, 15, function(v)
	MainFrame.BackgroundTransparency = v / 100
end)

addSlider(TabSettings, "Ancho del Panel", 400, 700, 540, function(v)
	MainFrame.Size = UDim2.new(0, v, MainFrame.Size.Y.Scale, MainFrame.Size.Y.Offset)
end)

addSlider(TabSettings, "Alto del Panel", 250, 500, 320, function(v)
	MainFrame.Size = UDim2.new(MainFrame.Size.X.Scale, MainFrame.Size.X.Offset, 0, v)
end)

-- TELETRANSPORTE POR TAP EN PANTALLA
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and clickTpEnabled then
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			local tapPos = input.Position
			local unitRay = Camera:ViewportPointToRay(tapPos.X, tapPos.Y)
			local raycastParams = RaycastParams.new()
			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			raycastParams.FilterDescendantsInstances = {LocalPlayer.Character}
			
			local raycastResult = Workspace:Raycast(unitRay.Origin, unitRay.Direction * 1000, raycastParams)
			if raycastResult then
				local char = LocalPlayer.Character
				if char and char:FindFirstChild("HumanoidRootPart") then
					char.HumanoidRootPart.CFrame = CFrame.new(raycastResult.Position + Vector3.new(0, 3, 0))
				end
			end
		end
	end
end)

-- BUCLE PRINCIPAL
local bodyVelocity, bodyGyro

UserInputService.JumpRequest:Connect(function()
	local char = LocalPlayer.Character
	if char and char:FindFirstChildOfClass("Humanoid") then
		local root = char:FindFirstChild("HumanoidRootPart")
		if root and jumpVal > 50 then
			root.Velocity = Vector3.new(root.Velocity.X, jumpVal, root.Velocity.Z)
		end
	end
end)

RunService.RenderStepped:Connect(function()
	local char = LocalPlayer.Character
	if not char then return end
	local humanoid = char:FindFirstChildOfClass("Humanoid")
	local rootPart = char:FindFirstChild("HumanoidRootPart")

	if humanoid then
		humanoid.WalkSpeed = speedVal
		humanoid.UseJumpPower = true
		humanoid.JumpPower = jumpVal

		if godModeEnabled then humanoid.Health = humanoid.MaxHealth end
	end

	if noclipEnabled then
		for _, part in pairs(char:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end

	if flyEnabled and rootPart then
		if not bodyVelocity then
			bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
			bodyVelocity.Parent = rootPart

			bodyGyro = Instance.new("BodyGyro")
			bodyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
			bodyGyro.CFrame = rootPart.CFrame
			bodyGyro.Parent = rootPart
		end

		local camCFrame = Camera.CFrame
		local direction = Vector3.new()

		if UserInputService:IsKeyDown(Enum.KeyCode.W) then direction = direction + camCFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then direction = direction - camCFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then direction = direction - camCFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then direction = direction + camCFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then direction = direction + Vector3.new(0, 1, 0) end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then direction = direction - Vector3.new(0, 1, 0) end

		bodyVelocity.Velocity = direction * speedVal
		bodyGyro.CFrame = camCFrame
	else
		if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
		if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
	end

	for _, targetPlayer in pairs(Players:GetPlayers()) do
		if targetPlayer ~= LocalPlayer and targetPlayer.Character then
			local tChar = targetPlayer.Character
			local tRoot = tChar:FindFirstChild("HumanoidRootPart")

			if tRoot then
				if hitboxEnabled then
					tRoot.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
					tRoot.Transparency = 0.7
					tRoot.BrickColor = BrickColor.new("Cyan")
					tRoot.Material = Enum.Material.Neon
					tRoot.CanCollide = false
				end

				local existingBox = tChar:FindFirstChild("MikuESPBox")
				if espEnabled then
					if not existingBox then
						local boxHighlight = Instance.new("Highlight")
						boxHighlight.Name = "MikuESPBox"
						boxHighlight.Adornee = tChar
						boxHighlight.FillColor = mikuNeonColor
						boxHighlight.FillTransparency = 0.5
						boxHighlight.OutlineColor = Color3.fromRGB(255, 255, 255)
						boxHighlight.OutlineTransparency = 0
						boxHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						boxHighlight.Parent = tChar
					end
				end
			end
		end
	end
end)
