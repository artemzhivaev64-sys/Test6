-- LocalScript в StarterPlayerScripts

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- === 1. ШИРОКОЭКРАННОЕ РАЗРЕШЕНИЕ 4:3 (Сжатое) ===
-- Создаем черные полосы по бокам, чтобы симулировать соотношение сторон 4:3
local function Apply43AspectRatio()
	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
	
	-- Удаляем старое GUI, если оно уже существовало
	if PlayerGui:FindFirstChild("Screen43") then 
		PlayerGui.Screen43:Destroy() 
	end
	
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "Screen43"
	ScreenGui.IgnoreGuiInset = true -- Чтобы полосы закрывали весь экран, включая верхнюю панель Roblox
	ScreenGui.Parent = PlayerGui
	
	-- Левая черная полоса (занимает 12.5% ширины экрана)
	local LeftBar = Instance.new("Frame")
	LeftBar.Size = UDim2.new(0.125, 0, 1, 0)
	LeftBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	LeftBar.BorderSizePixel = 0
	LeftBar.Parent = ScreenGui
	
	-- Правая черная полоса (занимает 12.5% ширины экрана справа)
	local RightBar = Instance.new("Frame")
	RightBar.Size = UDim2.new(0.125, 0, 1, 0)
	RightBar.Position = UDim2.new(0.875, 0, 0, 0) -- Сдвигаем к правому краю
	RightBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	RightBar.BorderSizePixel = 0
	RightBar.Parent = ScreenGui
end

-- === 2. ПОДСВЕТКА ИГРОКОВ (ESP) ===
local function ApplyESP(player)
	-- Нам не нужно подсвечивать самих себя
	if player == LocalPlayer then return end
	
	local function HighlightCharacter(character)
		if not character then return end
		
		-- Используем встроенный объект Highlight для создания силуэта
		local highlight = character:FindFirstChildOfClass("Highlight") or Instance.new("Highlight")
		highlight.FillColor = Color3.fromRGB(255, 0, 0)      -- Красный цвет заливки тела
		highlight.OutlineColor = Color3.fromRGB(255, 255, 255) -- Белая обводка вокруг персонажа
		highlight.FillTransparency = 0.5                     -- Прозрачность заливки (0 — полностью закрашен, 1 — прозрачный)
		highlight.OutlineTransparency = 0                  -- Прозрачность обводки (0 — четкая линия)
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop -- Показывает силуэт даже СКВОЗЬ СТЕНЫ
		highlight.Adornee = character
		highlight.Parent = character
	end
	
	-- Подсвечиваем персонажа при его возрождении
	player.CharacterAdded:Connect(HighlightCharacter)
	
	-- Если персонаж уже загрузился в игре, подсвечиваем сразу
	if player.Character then 
		HighlightCharacter(player.Character) 
	end
end

-- Включаем подсветку для тех, кто уже на сервере
for _, p in ipairs(Players:GetPlayers()) do 
	ApplyESP(p) 
end

-- Включаем подсветку для всех новых игроков, которые будут заходить
Players.PlayerAdded:Connect(ApplyESP)

-- Запуск симуляции разрешения 4:3 при загрузке скрипта
Apply43AspectRatio()
