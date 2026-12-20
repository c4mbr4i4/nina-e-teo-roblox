-- Nina e Téo e o Museu das Pegadas - prototipo jogavel (v1)
-- Como usar: no Roblox Studio, crie um Script em ServerScriptService,
-- apague o conteudo dele, cole este arquivo inteiro e aperte Play.
-- Nao precisa montar nada no mapa: o cenario nasce deste script.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local TOTAL = 6

local ESTACOES = {
	{ nome = "Pati, a pata", cor = Color3.fromRGB(255, 190, 60) },
	{ nome = "Bento, o coelho", cor = Color3.fromRGB(170, 220, 255) },
	{ nome = "Mimi, a caracol", cor = Color3.fromRGB(255, 150, 190) },
	{ nome = "Lili, a lagarta", cor = Color3.fromRGB(140, 230, 140) },
	{ nome = "A formiga", cor = Color3.fromRGB(255, 120, 90) },
	{ nome = "Nina e Téo", cor = Color3.fromRGB(190, 160, 255) },
}

-- Cenario ---------------------------------------------------------------

local antigo = workspace:FindFirstChild("MuseuDasPegadas")
if antigo then
	antigo:Destroy()
end

local mundo = Instance.new("Folder")
mundo.Name = "MuseuDasPegadas"
mundo.Parent = workspace

local function parte(nome, tamanho, posicao, cor, pai)
	local p = Instance.new("Part")
	p.Name = nome
	p.Size = tamanho
	p.Position = posicao
	p.Anchored = true
	p.Color = cor
	p.Material = Enum.Material.SmoothPlastic
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = pai or mundo
	return p
end

-- Chao do quintal-museu
parte("Chao", Vector3.new(90, 1, 90), Vector3.new(0, -0.45, 0), Color3.fromRGB(120, 200, 110))

-- Placa de entrada
local placa = parte("Placa", Vector3.new(22, 6, 1), Vector3.new(0, 7, -34), Color3.fromRGB(150, 105, 65))
parte("PosteEsq", Vector3.new(1, 8, 1), Vector3.new(-9, 4, -34), Color3.fromRGB(110, 75, 45))
parte("PosteDir", Vector3.new(1, 8, 1), Vector3.new(9, 4, -34), Color3.fromRGB(110, 75, 45))

local guiPlaca = Instance.new("SurfaceGui")
guiPlaca.Face = Enum.NormalId.Front
guiPlaca.Parent = placa
local textoPlaca = Instance.new("TextLabel")
textoPlaca.Size = UDim2.fromScale(1, 1)
textoPlaca.BackgroundTransparency = 1
textoPlaca.Text = "MUSEU DAS PEGADAS"
textoPlaca.Font = Enum.Font.FredokaOne
textoPlaca.TextScaled = true
textoPlaca.TextColor3 = Color3.fromRGB(255, 248, 220)
textoPlaca.Parent = guiPlaca

-- Nascimento do jogador
local spawn = Instance.new("SpawnLocation")
spawn.Name = "Entrada"
spawn.Size = Vector3.new(8, 1, 8)
spawn.Position = Vector3.new(0, 0.5, -24)
spawn.Anchored = true
spawn.Neutral = true
spawn.Color = Color3.fromRGB(240, 225, 180)
spawn.Material = Enum.Material.SmoothPlastic
spawn.Parent = mundo

-- HUD + placar ----------------------------------------------------------

local function criarHud(jogador)
	local gui = Instance.new("ScreenGui")
	gui.Name = "HudPegadas"
	gui.ResetOnSpawn = false

	local rotulo = Instance.new("TextLabel")
	rotulo.Name = "Contador"
	rotulo.AnchorPoint = Vector2.new(0.5, 0)
	rotulo.Position = UDim2.new(0.5, 0, 0, 16)
	rotulo.Size = UDim2.new(0, 420, 0, 56)
	rotulo.BackgroundColor3 = Color3.fromRGB(60, 45, 30)
	rotulo.BackgroundTransparency = 0.25
	rotulo.Font = Enum.Font.FredokaOne
	rotulo.TextScaled = true
	rotulo.TextColor3 = Color3.new(1, 1, 1)
	rotulo.Text = "Pegadas encontradas: 0/" .. TOTAL
	rotulo.Parent = gui

	local canto = Instance.new("UICorner")
	canto.CornerRadius = UDim.new(0, 16)
	canto.Parent = rotulo

	gui.Parent = jogador:WaitForChild("PlayerGui")
	return rotulo
end

local progresso = {} -- [jogador] = { encontradas = {[indice]=true}, total = n, rotulo = TextLabel }

local function garantirProgresso(jogador)
	if progresso[jogador] then
		return progresso[jogador]
	end
	local stats = jogador:FindFirstChild("leaderstats")
	if not stats then
		stats = Instance.new("Folder")
		stats.Name = "leaderstats"
		stats.Parent = jogador
	end
	local pegadas = stats:FindFirstChild("Pegadas")
	if not pegadas then
		pegadas = Instance.new("IntValue")
		pegadas.Name = "Pegadas"
		pegadas.Value = 0
		pegadas.Parent = stats
	end
	progresso[jogador] = { encontradas = {}, total = 0, rotulo = criarHud(jogador), stats = pegadas }
	return progresso[jogador]
end

Players.PlayerAdded:Connect(garantirProgresso)
for _, jogador in ipairs(Players:GetPlayers()) do
	task.spawn(garantirProgresso, jogador)
end

Players.PlayerRemoving:Connect(function(jogador)
	progresso[jogador] = nil
end)

-- Comemoracao simples: pecinhas coloridas caindo sobre o jogador
local function comemorar(personagem)
	local raiz = personagem and personagem:FindFirstChild("HumanoidRootPart")
	if not raiz then
		return
	end
	for _ = 1, 60 do
		local confete = parte(
			"Confete",
			Vector3.new(0.4, 0.4, 0.4),
			raiz.Position + Vector3.new(math.random(-8, 8), math.random(10, 18), math.random(-8, 8)),
			Color3.fromHSV(math.random(), 0.8, 1)
		)
		confete.Anchored = false
		confete.CanCollide = false
		game:GetService("Debris"):AddItem(confete, 4)
	end
end

-- Estacoes de pegadas ---------------------------------------------------

local girando = {}

for indice, estacao in ipairs(ESTACOES) do
	-- Semicirculo em frente a entrada, bem visivel de quem nasce
	local angulo = math.rad(-75 + (indice - 1) * 30)
	local centro = Vector3.new(math.sin(angulo) * 20, 0, -6 + math.cos(angulo) * 14)

	-- Banquinho do museu: tampo + 4 pernas
	parte("Banquinho" .. indice, Vector3.new(6, 0.6, 6), centro + Vector3.new(0, 2.2, 0), Color3.fromRGB(170, 125, 80))
	for _, dx in ipairs({ -2.4, 2.4 }) do
		for _, dz in ipairs({ -2.4, 2.4 }) do
			parte("Perna" .. indice, Vector3.new(0.7, 2.2, 0.7), centro + Vector3.new(dx, 1.1, dz), Color3.fromRGB(120, 85, 50))
		end
	end

	-- Placa de barro com a pegada (disco achatado que gira e flutua)
	local disco = parte("Pegada" .. indice, Vector3.new(0.6, 4.5, 4.5), centro + Vector3.new(0, 4.2, 0), estacao.cor)
	disco.Shape = Enum.PartType.Cylinder
	disco.CFrame = CFrame.new(disco.Position) * CFrame.Angles(0, 0, math.rad(90))
	disco.CanCollide = false
	table.insert(girando, { parte = disco, base = disco.Position, fase = indice })

	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 220, 0, 50)
	billboard.StudsOffset = Vector3.new(0, 3.2, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = disco
	local nome = Instance.new("TextLabel")
	nome.Size = UDim2.fromScale(1, 1)
	nome.BackgroundTransparency = 1
	nome.Font = Enum.Font.FredokaOne
	nome.TextScaled = true
	nome.TextColor3 = Color3.new(1, 1, 1)
	nome.TextStrokeTransparency = 0.4
	nome.Text = estacao.nome
	nome.Parent = billboard

	-- Zona invisivel de coleta: basta chegar perto do banquinho
	local zona = parte("ZonaColeta" .. indice, Vector3.new(10, 7, 10), centro + Vector3.new(0, 3, 0), estacao.cor)
	zona.Transparency = 1
	zona.CanCollide = false
	zona.CanQuery = false

	local coletando = false
	zona.Touched:Connect(function(toque)
		if coletando then
			return
		end
		local personagem = toque.Parent
		local jogador = personagem and Players:GetPlayerFromCharacter(personagem)
		if not jogador then
			return
		end
		local dados = garantirProgresso(jogador)
		if dados.encontradas[indice] then
			return
		end

		coletando = true
		dados.encontradas[indice] = true
		dados.total += 1
		dados.stats.Value = dados.total

		if dados.total >= TOTAL then
			dados.rotulo.Text = "Você completou o Museu das Pegadas!"
			comemorar(personagem)
			-- Recomeca a brincadeira depois de alguns segundos
			task.delay(6, function()
				if progresso[jogador] then
					dados.encontradas = {}
					dados.total = 0
					dados.stats.Value = 0
					dados.rotulo.Text = "Pegadas encontradas: 0/" .. TOTAL
				end
			end)
		else
			dados.rotulo.Text = "Pegadas encontradas: " .. dados.total .. "/" .. TOTAL
		end

		task.wait(0.5)
		coletando = false
	end)
end

-- Animacao dos discos
RunService.Heartbeat:Connect(function()
	local t = os.clock()
	for _, item in ipairs(girando) do
		local y = item.base.Y + math.sin(t * 2 + item.fase) * 0.5
		item.parte.CFrame = CFrame.new(item.base.X, y, item.base.Z)
			* CFrame.Angles(0, t * 1.5 + item.fase, math.rad(90))
	end
end)

print("[Museu das Pegadas] v5 pronto: " .. #girando .. " estacoes criadas, encontre as " .. TOTAL .. " pegadas!")
