-- Miku Hub V2 - Universal Fix Edition (Clean Off Mod)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Detección segura de contenedor GUI
local ParentGui
if gethui then
	ParentGui = gethui()
elseif game:GetService("CoreGui"):FindFirstChild("RobloxGui") then
	ParentGui = game:GetService("CoreGui")
else
	ParentGui = LocalPlayer:WaitForChild("PlayerGui")
end

-- Limpieza de interfaz previa
if ParentGui:FindFirstChild("MikuHubV2") then
	ParentGui.MikuHubV2:Destroy()
end

-- Estado Global y Valores Por Defecto
local DEFAULT_SPEED = 16
local DEFAULT_JUMP = 50
local DEFAULT_GRAVITY = 196.2
local DEFAULT_FOV = 70

local speedVal, jumpVal, gravityVal = DEFAULT_SPEED, DEFAULT_JUMP, DEFAULT_GRAVITY
local fovVal = DEFAULT_FOV
local hitboxSize = 10

local speedEnabled = false
local jumpEnabled = false
local gravityEnabled = false
local fovEnabled = false

local noclipEnabled = false
local espEnabled = false
local hitboxEnabled = false
local flyEnabled = false
local infJumpEnabled = false
local clickTpEnabled = false
local fullbrightEnabled = false
local godModeEnabled = false

-- Guardar valores de iluminación por defecto
local defaultAmbient = Lighting.Ambient
local defaultBrightness = Lighting.Brightness

-- Colores
local mikuColor = Color3.fromRGB(57, 197, 187)
local bgDark = Color3.fromRGB(15, 20, 32)
local containerDark = Color3.fromRGB(20, 27, 44)

-- Reproductor de Audio
local soundObj = Instance.new("Sound")
soundObj.Name = "MikuHubMusic"
soundObj.Volume = 0.8
soundObj.Looped = true
soundObj.Parent = SoundService

-- GUI Base
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MikuHubV2"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999
ScreenGui.Parent = ParentGui

-- 1. Botón Flotante
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0.03, 0, 0.15, 0)
ToggleBtn.BackgroundColor3 = bgDark
ToggleBtn.Text = "🌸"
ToggleBtn.TextSize = 22
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = mikuColor
ToggleStroke.Thickness = 2.5
ToggleStroke.Parent = ToggleBtn

-- 2. Ventana Principal
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 540, 0, 340)
MainFrame.Position = UDim2.new(0.5, -270, 0.5, -170)
MainFrame.BackgroundColor3 = bgDark
MainFrame.BackgroundTransparency = 0.15
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 16)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = mikuColor
MainStroke.Thickness = 3
MainStroke.Parent = MainFrame

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundTransparency = 1
Header.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.6, 0, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Miku Hub <font color='#39c5bb'>V2 Ultra</font>"
Title.RichText = true
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Badge = Instance.new("TextLabel")
Badge.Size = UDim2.new(0, 65, 0, 20)
Badge.Position = UDim2.new(0, 155, 0.5, -10)
Badge.BackgroundColor3 = mikuColor
Badge.Text = "v2.0.0"
Badge.TextColor3 = bgDark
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

CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)
ToggleBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

-- Barra Lateral
local SideBar = Instance.new("Frame")
SideBar.Size = UDim2.new(0, 130, 1, -40)
SideBar.Position = UDim2.new(0, 0, 0, 40)
SideBar.BackgroundTransparency = 1
SideBar.Parent = MainFrame

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 5)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.Parent = SideBar

-- Contenedor de Contenido
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -140, 1, -50)
ContentArea.Position = UDim2.new(0, 135, 0, 45)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

local Tabs, TabButtons = {}, {}

local function createTab(name, icon)
	local scroll = Instance.new("ScrollingFrame")
	scroll.Size = UDim2.new(1, 0, 1, 0)
	scroll.BackgroundTransparency = 1
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.ScrollBarThickness = 3
	scroll.ScrollBarImageColor3 = mikuColor
	scroll.Visible = false
	scroll.Parent = ContentArea

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 6)
	layout.Parent = scroll

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.92, 0, 0, 32)
	btn.BackgroundColor3 = containerDark
	btn.BackgroundTransparency = 0.5
	btn.Text = icon .. "  " .. name
	btn.TextColor3 = Color3.fromRGB(148, 163, 184)
	btn.TextSize = 11
	btn.Font = Enum.Font.GothamMedium
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Parent = SideBar

	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 8)
	pad.Parent = btn

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = btn

	btn.MouseButton1Click:Connect(function()
		for _, t in pairs(Tabs) do t.Visible = false end
		for _, b in pairs(TabButtons) do 
			b.BackgroundColor3 = containerDark
			b.TextColor3 = Color3.fromRGB(148, 163, 184)
		end
		scroll.Visible = true
		btn.BackgroundColor3 = mikuColor
		btn.TextColor3 = bgDark
	end)

	Tabs[name] = scroll
	TabButtons[name] = btn
	return scroll
end

local TabInfo = createTab("Info", "ℹ️")
local TabBattle = createTab("Batalla", "⚔️")
local TabGeneral = createTab("General", "🏃")
local TabUtils = createTab("Utilidades", "🛠️")
local TabSettings = createTab("Ajustes", "🔧")
local TabCredits = createTab("Créditos", "📜")

TabInfo.Visible = true
TabButtons["Info"].BackgroundColor3 = mikuColor
TabButtons["Info"].TextColor3 = bgDark

-- UI Builders
local function addToggle(parent, title, default, callback)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.96, 0, 0, 36)
	frame.BackgroundColor3 = containerDark
	frame.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.7, 0, 1, 0)
	label.Position = UDim2.new(0, 10, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = title
	label.TextColor3 = Color3.fromRGB(226, 232, 240)
	label.TextSize = 11
	label.Font = Enum.Font.Gotham
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame

	local switch = Instance.new("TextButton")
	switch.Size = UDim2.new(0, 40, 0, 20)
	switch.Position = UDim2.new(1, -48, 0.5, -10)
	switch.BackgroundColor3 = default and mikuColor or Color3.fromRGB(51, 65, 85)
	switch.Text = default and "ON" or "OFF"
	switch.TextColor3 = default and bgDark or Color3.fromRGB(255, 255, 255)
	switch.TextSize = 9
	switch.Font = Enum.Font.GothamBold
	switch.Parent = frame

	local swCorner = Instance.new("UICorner")
	swCorner.CornerRadius = UDim.new(1, 0)
	swCorner.Parent = switch

	local state = default
	switch.MouseButton1Click:Connect(function()
		state = not state
		switch.Text = state and "ON" or "OFF"
		switch.BackgroundColor3 = state and mikuColor or Color3.fromRGB(51, 65, 85)
		switch.TextColor3 = state and bgDark or Color3.fromRGB(255, 255, 255)
		callback(state)
	end)
end

local function addSlider(parent, title, min, max, default, callback)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.96, 0, 0, 42)
	frame.BackgroundColor3 = containerDark
	frame.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.6, 0, 0, 18)
	label.Position = UDim2.new(0, 10, 0, 3)
	label.BackgroundTransparency = 1
	label.Text = title
	label.TextColor3 = Color3.fromRGB(226, 232, 240)
	label.TextSize = 11
	label.Font = Enum.Font.Gotham
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame

	local valLabel = Instance.new("TextLabel")
	valLabel.Size = UDim2.new(0.3, 0, 0, 18)
	valLabel.Position = UDim2.new(0.67, 0, 0, 3)
	valLabel.BackgroundTransparency = 1
	valLabel.Text = tostring(default)
	valLabel.TextColor3 = mikuColor
	valLabel.TextSize = 11
	valLabel.Font = Enum.Font.GothamBold
	valLabel.TextXAlignment = Enum.TextXAlignment.Right
	valLabel.Parent = frame

	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(0.9, 0, 0, 5)
	bar.Position = UDim2.new(0.05, 0, 0.7, 0)
	bar.BackgroundColor3 = Color3.fromRGB(51, 65, 85)
	bar.Parent = frame

	local fill = Instance.new("Frame")
	fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
	fill.BackgroundColor3 = mikuColor
	fill.Parent = bar

	local dragging = false
	local function update(input)
		local pos = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
		local val = math.floor(min + (max - min) * pos)
		fill.Size = UDim2.new(pos, 0, 1, 0)
		valLabel.Text = tostring(val)
		callback(val)
	end

	bar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			update(input)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			update(input)
		end
	end)
end

-- Funciones de Limpieza Específicas
local function clearESP()
	for _, plr in pairs(Players:GetPlayers()) do
		if plr.Character then
			local highlight = plr.Character:FindFirstChild("MikuESP")
			if highlight then highlight:Destroy() end
		end
	end
end

local function clearHitboxes()
	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.Size = Vector3.new(2, 2, 1)
				hrp.Transparency = 1
				hrp.CanCollide = false
			end
		end
	end
end

-- Contenido de Pestañas
local InfoText = Instance.new("TextLabel")
InfoText.Size = UDim2.new(0.95, 0, 0, 220)
InfoText.BackgroundTransparency = 1
InfoText.Text = "Miku Hub V2 Cargado Correctamente.\nUsa el icono 🌸 si deseas ocultar este panel."
InfoText.TextColor3 = mikuColor
InfoText.TextSize = 14
InfoText.Font = Enum.Font.GothamBold
InfoText.Parent = TabInfo

-- SECCIÓN DE CRÉDITOS
local CreditsFrame = Instance.new("Frame")
CreditsFrame.Size = UDim2.new(0.96, 0, 0, 220)
CreditsFrame.BackgroundColor3 = containerDark
CreditsFrame.Parent = TabCredits

local CreditsCorner = Instance.new("UICorner")
CreditsCorner.CornerRadius = UDim.new(0, 8)
CreditsCorner.Parent = CreditsFrame

local BigMikuTitle = Instance.new("TextLabel")
BigMikuTitle.Size = UDim2.new(1, 0, 0, 70)
BigMikuTitle.Position = UDim2.new(0, 0, 0, 15)
BigMikuTitle.BackgroundTransparency = 1
BigMikuTitle.Text = "MIKU"
BigMikuTitle.TextColor3 = mikuColor
BigMikuTitle.TextSize = 48
BigMikuTitle.Font = Enum.Font.GothamBlack
BigMikuTitle.Parent = CreditsFrame

local CreditsText = Instance.new("TextLabel")
CreditsText.Size = UDim2.new(1, -20, 0, 100)
CreditsText.Position = UDim2.new(0, 10, 0, 95)
CreditsText.BackgroundTransparency = 1
CreditsText.Text = "hecho por hackira\nsugerencis en hackiraOntk"
CreditsText.TextColor3 = Color3.fromRGB(240, 240, 255)
CreditsText.TextSize = 14
CreditsText.Font = Enum.Font.GothamBold
CreditsText.TextYAlignment = Enum.TextYAlignment.Top
CreditsText.Parent = CreditsFrame

-- BATALLA
addToggle(TabBattle, "ESP (Ver Jugadores)", false, function(s) 
	espEnabled = s 
	if not s then clearESP() end
end)

addToggle(TabBattle, "Hitbox Aumentada", false, function(s) 
	hitboxEnabled = s 
	if not s then clearHitboxes() end
end)

addSlider(TabBattle, "Tamaño Hitbox", 2, 50, 10, function(v) hitboxSize = v end)
addToggle(TabBattle, "Modo Dios", false, function(s) godModeEnabled = s end)

-- GENERAL
addToggle(TabGeneral, "Activar WalkSpeed", false, function(s)
	speedEnabled = s
	if not s and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
		LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = DEFAULT_SPEED
	end
end)
addSlider(TabGeneral, "Velocidad WalkSpeed", 16, 300, 16, function(v) speedVal = v end)

addToggle(TabGeneral, "Activar JumpPower", false, function(s)
	jumpEnabled = s
	if not s and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
		LocalPlayer.Character:FindFirstChildOfClass("Humanoid").JumpPower = DEFAULT_JUMP
	end
end)
addSlider(TabGeneral, "Fuerza de Salto", 50, 400, 50, function(v) jumpVal = v end)

addToggle(TabGeneral, "Modificar Gravedad", false, function(s)
	gravityEnabled = s
	if not s then Workspace.Gravity = DEFAULT_GRAVITY end
end)
addSlider(TabGeneral, "Gravedad", 0, 300, 196, function(v) gravityVal = v end)

addToggle(TabGeneral, "Salto Infinito", false, function(s) infJumpEnabled = s end)

addToggle(TabGeneral, "Noclip (Atravesar)", false, function(s) 
	noclipEnabled = s 
	if not s and LocalPlayer.Character then
		for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = true end
		end
	end
end)

addToggle(TabGeneral, "Modo Vuelo (Fly)", false, function(s) flyEnabled = s end)

-- UTILIDADES
addToggle(TabUtils, "Teleport por Tap", false, function(s) clickTpEnabled = s end)

addToggle(TabUtils, "Fullbright", false, function(s) 
	fullbrightEnabled = s 
	if not s then
		Lighting.Ambient = defaultAmbient
		Lighting.Brightness = defaultBrightness
	end
end)

addToggle(TabUtils, "Modificar FOV", false, function(s)
	fovEnabled = s
	if not s then Camera.FieldOfView = DEFAULT_FOV end
end)
addSlider(TabUtils, "Campo de Visión (FOV)", 40, 120, 70, function(v) fovVal = v end)

-- AJUSTES
addSlider(TabSettings, "Transparencia Panel", 0, 100, 15, function(v) MainFrame.BackgroundTransparency = v / 100 end)

-- Teleport por Tap / Click
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed or not clickTpEnabled then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		local unitRay = Camera:ScreenPointToRay(input.Position.X, input.Position.Y)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		if LocalPlayer.Character then
			raycastParams.FilterDescendantsInstances = {LocalPlayer.Character}
		end
		
		local result = Workspace:Raycast(unitRay.Origin, unitRay.Direction * 1000, raycastParams)
		if result and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
			LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(result.Position + Vector3.new(0, 3, 0))
		end
	end
end)

-- Salto Infinito
UserInputService.JumpRequest:Connect(function()
	if infJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
		LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

local bodyVelocity, bodyGyro

-- Bucle Principal
RunService.RenderStepped:Connect(function()
	-- Gravedad
	if gravityEnabled then
		Workspace.Gravity = gravityVal
	end

	-- FOV
	if fovEnabled then
		Camera.FieldOfView = fovVal
	end

	-- Fullbright
	if fullbrightEnabled then
		Lighting.Ambient = Color3.fromRGB(255, 255, 255)
		Lighting.Brightness = 2
	end

	-- ESP
	if espEnabled then
		for _, plr in pairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
				if not plr.Character:FindFirstChild("MikuESP") then
					local highlight = Instance.new("Highlight")
					highlight.Name = "MikuESP"
					highlight.FillColor = mikuColor
					highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
					highlight.FillTransparency = 0.5
					highlight.Parent = plr.Character
				end
			end
		end
	end

	-- Hitbox Aumentada
	if hitboxEnabled then
		for _, plr in pairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and plr.Character then
				local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					hrp.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
					hrp.Transparency = 0.7
					hrp.BrickColor = BrickColor.new("Cyan")
					hrp.Material = Enum.Material.Neon
					hrp.CanCollide = false
				end
			end
		end
	end

	local char = LocalPlayer.Character
	if not char then return end

	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")

	-- WalkSpeed, JumpPower y GodMode
	if hum then
		if speedEnabled then hum.WalkSpeed = speedVal end
		if jumpEnabled then 
			hum.UseJumpPower = true
			hum.JumpPower = jumpVal 
		end
		if godModeEnabled then hum.Health = hum.MaxHealth end
	end

	-- Noclip
	if noclipEnabled then
		for _, part in pairs(char:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end

	-- Fly Mode
	if flyEnabled and hrp then
		if not bodyVelocity then
			bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
			bodyVelocity.Parent = hrp

			bodyGyro = Instance.new("BodyGyro")
			bodyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
			bodyGyro.CFrame = hrp.CFrame
			bodyGyro.Parent = hrp
		end

		local camCFrame = Camera.CFrame
		local direction = Vector3.new()

		if UserInputService:IsKeyDown(Enum.KeyCode.W) then direction = direction + camCFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then direction = direction - camCFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then direction = direction - camCFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then direction = direction + camCFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then direction = direction + Vector3.new(0, 1, 0) end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then direction = direction - Vector3.new(0, 1, 0) end

		bodyVelocity.Velocity = direction * (speedEnabled and speedVal or 50)
		bodyGyro.CFrame = camCFrame
	else
		if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
		if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
	end
end)
