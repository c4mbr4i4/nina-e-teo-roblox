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
parte("Chao", Vector3.new(140, 1, 140), Vector3.new(0, -0.45, 0), Color3.fromRGB(120, 200, 110))

-- Placa de entrada
local placa = parte("Placa", Vector3.new(22, 6, 1), Vector3.new(0, 7, -50), Color3.fromRGB(150, 105, 65))
parte("PosteEsq", Vector3.new(1, 8, 1), Vector3.new(-9, 4, -50), Color3.fromRGB(110, 75, 45))
parte("PosteDir", Vector3.new(1, 8, 1), Vector3.new(9, 4, -50), Color3.fromRGB(110, 75, 45))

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
spawn.Position = Vector3.new(0, 0.5, -42)
spawn.Anchored = true
spawn.Neutral = true
spawn.Color = Color3.fromRGB(240, 225, 180)
spawn.Material = Enum.Material.SmoothPlastic
spawn.Parent = mundo

-- Cenario do quintal: cerca, arvores, flores, caminho e lagoa ---------

local corMadeira = Color3.fromRGB(140, 95, 55)
local corMadeiraEscura = Color3.fromRGB(110, 75, 45)

-- Cerca de madeira em volta (abertura na entrada, lado do spawn)
local function trechoCerca(x1, z1, x2, z2)
	local dx, dz = x2 - x1, z2 - z1
	local comprimento = math.sqrt(dx * dx + dz * dz)
	local meio = Vector3.new((x1 + x2) / 2, 0, (z1 + z2) / 2)
	local yaw = math.atan2(dx, dz)
	for _, altura in ipairs({ 1.2, 2.4 }) do
		local travessa = parte("CercaTravessa", Vector3.new(0.35, 0.5, comprimento), meio + Vector3.new(0, altura, 0), corMadeira)
		travessa.CFrame = CFrame.new(meio + Vector3.new(0, altura, 0)) * CFrame.Angles(0, yaw, 0)
	end
	local postes = math.max(2, math.floor(comprimento / 6) + 1)
	for i = 0, postes - 1 do
		local t = i / (postes - 1)
		parte("CercaPoste", Vector3.new(0.6, 3.2, 0.6), Vector3.new(x1 + dx * t, 1.6, z1 + dz * t), corMadeiraEscura)
	end
end

trechoCerca(-58, -54, -7, -54) -- frente, esquerda da entrada
trechoCerca(7, -54, 58, -54) -- frente, direita da entrada
trechoCerca(-58, -54, -58, 52) -- lateral esquerda
trechoCerca(58, -54, 58, 52) -- lateral direita
trechoCerca(-58, 52, 58, 52) -- fundo

-- Arvores nos cantos (tronco + copa)
local function arvore(x, z, escala)
	local tronco = parte("ArvoreTronco", Vector3.new(7 * escala, 1.6 * escala, 1.6 * escala), Vector3.new(x, 3.5 * escala, z), corMadeiraEscura)
	tronco.Shape = Enum.PartType.Cylinder
	tronco.CFrame = CFrame.new(x, 3.5 * escala, z) * CFrame.Angles(0, 0, math.rad(90))
	local copa = parte("ArvoreCopa", Vector3.new(9 * escala, 9 * escala, 9 * escala), Vector3.new(x, 10 * escala, z), Color3.fromRGB(70, 160, 80))
	copa.Shape = Enum.PartType.Ball
	copa.CanCollide = false
	local copa2 = parte("ArvoreCopa", Vector3.new(6 * escala, 6 * escala, 6 * escala), Vector3.new(x + 3 * escala, 8 * escala, z + 1), Color3.fromRGB(90, 180, 95))
	copa2.Shape = Enum.PartType.Ball
	copa2.CanCollide = false
end

arvore(-48, 40, 1.2)
arvore(48, 42, 1.1)
arvore(-50, -34, 1)
arvore(50, 8, 1.15)
arvore(-48, 6, 0.95)
arvore(8, 44, 1)
arvore(-16, 44, 0.9)

-- Lagoa da Pati num canto
local lagoa = parte("Lagoa", Vector3.new(0.4, 19, 19), Vector3.new(45, 0.25, -40), Color3.fromRGB(90, 180, 240))
lagoa.Shape = Enum.PartType.Cylinder
lagoa.CFrame = CFrame.new(45, 0.25, -40) * CFrame.Angles(0, 0, math.rad(90))
lagoa.CanCollide = false
lagoa.Material = Enum.Material.Glass
lagoa.Transparency = 0.25

-- Caminho de pedrinhas do spawn ate o semicirculo
for i = 0, 16 do
	local pedra = parte(
		"Pedrinha",
		Vector3.new(0.35, 2.8, 2.8),
		Vector3.new(math.sin(i * 0.7) * 3.2, 0.2, -37 + i * 2.6),
		Color3.fromRGB(205, 195, 175)
	)
	pedra.Shape = Enum.PartType.Cylinder
	pedra.CFrame = CFrame.new(pedra.Position) * CFrame.Angles(0, 0, math.rad(90))
	pedra.CanCollide = false
end

-- Flores coloridas espalhadas pelas bordas
local coresFlores = {
	Color3.fromRGB(255, 110, 160),
	Color3.fromRGB(255, 210, 80),
	Color3.fromRGB(170, 130, 255),
	Color3.fromRGB(255, 140, 90),
	Color3.new(1, 1, 1),
}
local posicoesFlores = {
	{ -52, -48 }, { -40, -50 }, { -18, -50 }, { 16, -50 }, { 30, -48 },
	{ -53, -20 }, { -53, 18 }, { -52, 44 }, { 53, -16 }, { 53, 24 }, { 52, 46 },
	{ -36, 47 }, { -4, 48 }, { 22, 47 }, { 40, 47 },
	{ -44, -44 }, { -24, -34 }, { 12, -34 }, { -6, 22 }, { 44, 18 },
}
for i, pos in ipairs(posicoesFlores) do
	parte("FlorCaule", Vector3.new(0.18, 0.9, 0.18), Vector3.new(pos[1], 0.45, pos[2]), Color3.fromRGB(60, 150, 70)).CanCollide = false
	local flor = parte("Flor", Vector3.new(0.85, 0.85, 0.85), Vector3.new(pos[1], 1.1, pos[2]), coresFlores[(i - 1) % #coresFlores + 1])
	flor.Shape = Enum.PartType.Ball
	flor.CanCollide = false
end


-- Nina e Teo na entrada (NPCs de pecas, acenando) ------------------------

local acenando = {} -- { parte, pivo, deslocamento, fase }

local function billboardBoasVindas(alvo, texto, altura)
	local bb = Instance.new("BillboardGui")
	bb.Size = UDim2.new(0, 300, 0, 52)
	bb.StudsOffset = Vector3.new(0, altura, 0)
	bb.AlwaysOnTop = true
	bb.Parent = alvo
	local rotulo = Instance.new("TextLabel")
	rotulo.Size = UDim2.fromScale(1, 1)
	rotulo.BackgroundTransparency = 1
	rotulo.Font = Enum.Font.FredokaOne
	rotulo.TextScaled = true
	rotulo.TextColor3 = Color3.new(1, 1, 1)
	rotulo.TextStrokeTransparency = 0.35
	rotulo.Text = texto
	rotulo.Parent = bb
end

local function pecaNpc(nome, tamanho, posicao, cor, forma)
	local p = parte(nome, tamanho, posicao, cor)
	if forma then
		p.Shape = forma
	end
	p.CanCollide = false
	return p
end

-- Nina, a capivara (a esquerda de quem entra, olhando para o spawn)
do
	local base = Vector3.new(-7.5, 0, -36)
	local marrom = Color3.fromRGB(150, 105, 70)
	local marromClaro = Color3.fromRGB(190, 145, 100)
	local corpo = pecaNpc("NinaCorpo", Vector3.new(3.4, 2.6, 4.2), base + Vector3.new(0, 1.7, 0), marrom, Enum.PartType.Ball)
	pecaNpc("NinaCabeca", Vector3.new(2.4, 2.1, 2.2), base + Vector3.new(0, 3.3, -1.4), marrom, Enum.PartType.Ball)
	pecaNpc("NinaFocinho", Vector3.new(1.7, 1.2, 1.4), base + Vector3.new(0, 2.9, -2.7), marromClaro, Enum.PartType.Ball)
	pecaNpc("NinaNariz", Vector3.new(0.55, 0.4, 0.4), base + Vector3.new(0, 3.15, -3.4), Color3.fromRGB(90, 55, 40), Enum.PartType.Ball)
	for _, lado in ipairs({ -1, 1 }) do
		pecaNpc("NinaOrelha", Vector3.new(0.7, 0.7, 0.35), base + Vector3.new(lado * 0.95, 4.35, -1.2), marromClaro, Enum.PartType.Ball)
		pecaNpc("NinaOlho", Vector3.new(0.42, 0.42, 0.42), base + Vector3.new(lado * 0.75, 3.7, -2.35), Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
		pecaNpc("NinaPata", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, -1.3), marromClaro)
		pecaNpc("NinaPataTras", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, 1.4), marromClaro)
	end
	-- Patinha acenando (gira em volta do ombro)
	local pivo = base + Vector3.new(-1.8, 2.6, -0.8)
	local patinha = pecaNpc("NinaPatinhaAcenando", Vector3.new(0.65, 1.7, 0.65), pivo + Vector3.new(-0.5, 0.8, 0), marromClaro)
	table.insert(acenando, { parte = patinha, pivo = pivo, deslocamento = Vector3.new(-0.5, 0.8, 0), fase = 0 })
	billboardBoasVindas(corpo, "Oi! Eu sou a Nina 🦫", 4.6)
end

-- Teo, o sapo (a direita de quem entra)
do
	local base = Vector3.new(7.5, 0, -36)
	local verde = Color3.fromRGB(85, 190, 95)
	local verdeClaro = Color3.fromRGB(215, 245, 190)
	local corpo = pecaNpc("TeoCorpo", Vector3.new(3, 2.7, 2.8), base + Vector3.new(0, 1.6, 0), verde, Enum.PartType.Ball)
	pecaNpc("TeoBarriga", Vector3.new(2, 2, 1.2), base + Vector3.new(0, 1.35, -1.15), verdeClaro, Enum.PartType.Ball)
	for _, lado in ipairs({ -1, 1 }) do
		pecaNpc("TeoOlhoBase", Vector3.new(0.95, 0.95, 0.95), base + Vector3.new(lado * 0.8, 3.15, -0.7), verde, Enum.PartType.Ball)
		pecaNpc("TeoOlho", Vector3.new(0.72, 0.72, 0.72), base + Vector3.new(lado * 0.8, 3.3, -1.05), Color3.new(1, 1, 1), Enum.PartType.Ball)
		pecaNpc("TeoPupila", Vector3.new(0.36, 0.36, 0.36), base + Vector3.new(lado * 0.8, 3.35, -1.42), Color3.fromRGB(30, 30, 40), Enum.PartType.Ball)
		pecaNpc("TeoBochecha", Vector3.new(0.6, 0.45, 0.3), base + Vector3.new(lado * 1.25, 2.15, -1.25), Color3.fromRGB(255, 170, 180), Enum.PartType.Ball)
		pecaNpc("TeoPerna", Vector3.new(1.5, 0.8, 2.2), base + Vector3.new(lado * 1.7, 0.4, 0.5), verde, Enum.PartType.Ball)
		pecaNpc("TeoPe", Vector3.new(1.3, 0.45, 1.1), base + Vector3.new(lado * 1.8, 0.25, -1.2), verdeClaro, Enum.PartType.Ball)
	end
	local pivo = base + Vector3.new(1.6, 2.3, -0.5)
	local bracinho = pecaNpc("TeoBracinhoAcenando", Vector3.new(0.55, 1.6, 0.55), pivo + Vector3.new(0.5, 0.75, 0), verde)
	table.insert(acenando, { parte = bracinho, pivo = pivo, deslocamento = Vector3.new(0.5, 0.75, 0), fase = 1.6 })
	billboardBoasVindas(corpo, "Eu sou o Téo 🐸", 3.9)
end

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
local iniciarBoss -- definido mais abaixo, chamado ao completar as 6 pegadas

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

-- Posicoes organicas pelo quintal (jardim de verdade, nao semicirculo):
-- distancia minima entre estacoes ~28 studs; tapetes vizinhos a >=17 studs
local POSICOES_ESTACOES = {
	Vector3.new(-36, 0, -14), -- Pati
	Vector3.new(30, 0, -24), -- Bento
	Vector3.new(-14, 0, 8), -- Mimi
	Vector3.new(18, 0, 2), -- Lili
	Vector3.new(-34, 0, 30), -- Formiga
	Vector3.new(34, 0, 32), -- Nina e Teo
}
local PONTO_ENTRADA = Vector3.new(0, 0, -42)

for indice, estacao in ipairs(ESTACOES) do
	local centro = POSICOES_ESTACOES[indice]
	-- Tapetes e pegada voltados para a entrada/caminho
	local direcao = (PONTO_ENTRADA - centro)
	direcao = Vector3.new(direcao.X, 0, direcao.Z).Unit
	local lateral = Vector3.new(-direcao.Z, 0, direcao.X)
	local yawEstacao = math.atan2(direcao.X, direcao.Z)

	-- Banquinho do museu: tampo + 4 pernas
	parte("Banquinho" .. indice, Vector3.new(6, 0.6, 6), centro + Vector3.new(0, 2.2, 0), Color3.fromRGB(170, 125, 80))
	for _, dx in ipairs({ -2.4, 2.4 }) do
		for _, dz in ipairs({ -2.4, 2.4 }) do
			parte("Perna" .. indice, Vector3.new(0.7, 2.2, 0.7), centro + Vector3.new(dx, 1.1, dz), Color3.fromRGB(120, 85, 50))
		end
	end

	-- Pegada desenhada sobre o tampo do banquinho (referencia ao livro)
	local corPegada = Color3.fromRGB(95, 65, 40)
	local function pontoPegada(dx, dz, altura)
		return centro + lateral * dx + direcao * dz + Vector3.new(0, altura or 2.62, 0)
	end
	local function pecaPegada(tamanho, dx, dz, cor, forma, giroExtra)
		local p = parte("PegadaDesenho" .. indice, tamanho, pontoPegada(dx, dz), cor or corPegada)
		if forma then
			p.Shape = forma
		end
		p.CFrame = CFrame.new(pontoPegada(dx, dz)) * CFrame.Angles(0, yawEstacao + (giroExtra or 0), 0)
		p.CanCollide = false
		return p
	end
	if indice == 1 then
		-- Pati: leque de 3 dedos de pata
		for _, giro in ipairs({ -0.55, 0, 0.55 }) do
			pecaPegada(Vector3.new(0.85, 0.22, 3.1), math.sin(giro) * 1.5, math.cos(giro) * 0.6, nil, nil, giro)
		end
		pecaPegada(Vector3.new(1.7, 0.22, 1.2), 0, -1.5, nil, Enum.PartType.Ball)
	elseif indice == 2 then
		-- Bento: duas marcas ovais paralelas + pontinhos
		pecaPegada(Vector3.new(1.15, 0.22, 2.9), -1.05, 0.5, nil, Enum.PartType.Ball)
		pecaPegada(Vector3.new(1.15, 0.22, 2.9), 1.05, 0.5, nil, Enum.PartType.Ball)
		pecaPegada(Vector3.new(0.62, 0.22, 0.62), -0.7, -1.9, nil, Enum.PartType.Ball)
		pecaPegada(Vector3.new(0.62, 0.22, 0.62), 0.7, -1.9, nil, Enum.PartType.Ball)
	elseif indice == 3 then
		-- Mimi: rastro brilhante sinuoso prateado
		for i = 0, 6 do
			local rastro = pecaPegada(
				Vector3.new(0.95, 0.16, 1.15),
				math.sin(i * 1.1) * 1.15,
				-2.3 + i * 0.78,
				Color3.fromRGB(225, 232, 240),
				Enum.PartType.Ball
			)
			rastro.Material = Enum.Material.Neon
			rastro.Transparency = 0.25
		end
	elseif indice == 4 then
		-- Lili: fileira de pontinhos redondos
		for i = 0, 5 do
			pecaPegada(Vector3.new(0.78, 0.22, 0.78), math.sin(i * 0.9) * 0.55, -2.2 + i * 0.9, nil, Enum.PartType.Ball)
		end
	elseif indice == 5 then
		-- Formiga: pontinhos miudinhos em zigue-zague
		for i = 0, 7 do
			pecaPegada(Vector3.new(0.42, 0.2, 0.42), (i % 2 == 0) and -0.65 or 0.65, -2.4 + i * 0.68, nil, Enum.PartType.Ball)
		end
	else
		-- Nina e Teo: pegada redonda grande + pezinho de sapo de 3 dedos
		pecaPegada(Vector3.new(2.5, 0.22, 2.5), -1.15, 0.2, nil, Enum.PartType.Ball)
		for _, giro in ipairs({ -0.6, 0, 0.6 }) do
			pecaPegada(Vector3.new(0.5, 0.2, 1.7), 1.7 + math.sin(giro) * 0.75, 0.55 + math.cos(giro) * 0.3, Color3.fromRGB(70, 150, 80), nil, giro)
		end
		pecaPegada(Vector3.new(1.05, 0.2, 1.05), 1.7, -0.9, Color3.fromRGB(70, 150, 80), Enum.PartType.Ball)
	end

	-- Placa de barro com a pegada (disco achatado que gira e flutua)
	local disco = parte("Pegada" .. indice, Vector3.new(0.6, 4.5, 4.5), centro + Vector3.new(0, 4.2, 0), estacao.cor)
	disco.Shape = Enum.PartType.Cylinder
	disco.CFrame = CFrame.new(disco.Position) * CFrame.Angles(0, 0, math.rad(90))
	disco.CanCollide = false
	table.insert(girando, { parte = disco, base = disco.Position, fase = indice })

	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 340, 0, 56)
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
	nome.Text = "? De quem é essa pegada?"
	nome.Parent = billboard

	-- Tapetes de resposta em frente ao banquinho (lado da entrada):
	-- a resposta certa + 2 erradas sorteadas, posicoes embaralhadas
	local opcoes = { indice }
	local candidatos = {}
	for outro = 1, TOTAL do
		if outro ~= indice then
			table.insert(candidatos, outro)
		end
	end
	for _ = 1, 2 do
		local sorteado = table.remove(candidatos, math.random(1, #candidatos))
		table.insert(opcoes, sorteado)
	end
	for i = #opcoes, 2, -1 do
		local j = math.random(1, i)
		opcoes[i], opcoes[j] = opcoes[j], opcoes[i]
	end

	-- Tapetes do lado da entrada de cada banquinho (direcao/lateral ja
	-- calculadas no inicio da estacao); com as estacoes bem espacadas,
	-- os conjuntos ficam longe uns dos outros
	local yawTapete = yawEstacao
	local coresTapetes = {
		Color3.fromRGB(255, 205, 120),
		Color3.fromRGB(160, 220, 255),
		Color3.fromRGB(255, 175, 200),
	}

	local ultimoToque = {} -- [jogador] = instante do ultimo toque nesta estacao

	for posicao, opcao in ipairs(opcoes) do
		local centroTapete = centro + direcao * 7 + lateral * ((posicao - 2) * 5)
		local tapete = parte(
			"Tapete" .. indice .. "_" .. posicao,
			Vector3.new(4.4, 0.3, 3.2),
			centroTapete + Vector3.new(0, 0.22, 0),
			coresTapetes[posicao]
		)
		tapete.CFrame = CFrame.new(centroTapete + Vector3.new(0, 0.22, 0)) * CFrame.Angles(0, yawTapete, 0)
		tapete.CanCollide = false

		local guiTapete = Instance.new("SurfaceGui")
		guiTapete.Face = Enum.NormalId.Top
		guiTapete.Parent = tapete
		local textoTapete = Instance.new("TextLabel")
		textoTapete.Size = UDim2.fromScale(1, 1)
		textoTapete.BackgroundTransparency = 1
		textoTapete.Font = Enum.Font.FredokaOne
		textoTapete.TextScaled = true
		textoTapete.TextColor3 = Color3.fromRGB(70, 45, 25)
		textoTapete.Text = ESTACOES[opcao].nome
		textoTapete.Parent = guiTapete

		local ehCerta = (opcao == indice)
		tapete.Touched:Connect(function(toque)
			local personagem = toque.Parent
			local jogador = personagem and Players:GetPlayerFromCharacter(personagem)
			if not jogador then
				return
			end
			local agora = os.clock()
			if ultimoToque[jogador] and agora - ultimoToque[jogador] < 1 then
				return
			end
			ultimoToque[jogador] = agora

			local dados = garantirProgresso(jogador)
			if dados.encontradas[indice] then
				return
			end

			if not ehCerta then
				dados.rotulo.Text = "Ops! Tenta de novo 🐾"
				dados.feedback = (dados.feedback or 0) + 1
				local meuFeedback = dados.feedback
				task.delay(1.6, function()
					if progresso[jogador] == dados and dados.feedback == meuFeedback then
						dados.rotulo.Text = "Pegadas encontradas: " .. dados.total .. "/" .. TOTAL
					end
				end)
				return
			end

			dados.encontradas[indice] = true
			dados.total += 1
			dados.stats.Value = dados.total
			dados.feedback = (dados.feedback or 0) + 1

			if dados.total >= TOTAL then
				dados.rotulo.Text = "Você completou o Museu das Pegadas! 🐉 Algo acordou..."
				comemorar(personagem)
				-- Fase do boss dragao; o reset completo vem apos a vitoria
				task.delay(2.5, function()
					if progresso[jogador] and iniciarBoss then
						iniciarBoss(jogador)
					end
				end)
			else
				dados.rotulo.Text = "Isso! Era " .. estacao.nome .. " 🎉 (" .. dados.total .. "/" .. TOTAL .. ")"
			end
		end)
	end
end

-- Fase do boss: o Dragao do Museu --------------------------------------
-- Dragao oriental generico (inspirado, sem copiar personagem protegido).
-- Apos as 6 pegadas ele acorda e sobrevoa o quintal; a crianca desvia
-- dos circulos de fogo e pisa nas pegadas brilhantes para acalma-lo.

local Debris = game:GetService("Debris")
local vitoriaBoss -- definido abaixo

local boss = {
	ativo = false,
	amigo = false,
	coracoes = 3,
	angulo = 0,
	velocidade = 0.35,
	altura = 23,
	pasta = nil,
	segmentos = {}, -- { parte, s } corpo ondulante
	cabeca = {}, -- { parte, deslocamento (CFrame local) }
	participantes = {}, -- [jogador] = true
	pegadaBrilhante = nil,
	geracao = 0, -- invalida loops antigos ao resetar
}

local PONTOS_PEGADA = {
	Vector3.new(-40, 0, -28), Vector3.new(38, 0, -20), Vector3.new(0, 0, 30),
	Vector3.new(-42, 0, 14), Vector3.new(42, 0, 16), Vector3.new(0, 0, -26),
	Vector3.new(-22, 0, 40), Vector3.new(22, 0, 40), Vector3.new(0, 0, 6),
}

local function rotuloBoss(jogador)
	local dados = progresso[jogador]
	if not dados then
		return
	end
	local coragem = dados.coragem or 3
	dados.rotulo.Text = "🐉 Acalme o dragão! "
		.. string.rep("❤️", math.max(boss.coracoes, 0))
		.. "  Coragem: " .. string.rep("💛", math.max(coragem, 0))
end

local function atualizarRotulosBoss()
	for jogador in pairs(boss.participantes) do
		rotuloBoss(jogador)
	end
end

local function corDragao()
	if boss.amigo then
		return Color3.fromRGB(130, 220, 140)
	elseif boss.coracoes == 3 then
		return Color3.fromRGB(40, 140, 160) -- azul-esverdeado
	elseif boss.coracoes == 2 then
		return Color3.fromRGB(60, 170, 150)
	else
		return Color3.fromRGB(100, 200, 140)
	end
end

local function pintarDragao()
	local cor = corDragao()
	for _, seg in ipairs(boss.segmentos) do
		seg.parte.Color = cor
	end
	for _, item in ipairs(boss.cabeca) do
		if item.pintavel then
			item.parte.Color = cor
		end
	end
end

local function construirDragao()
	local pasta = Instance.new("Folder")
	pasta.Name = "DragaoBoss"
	pasta.Parent = mundo
	boss.pasta = pasta
	boss.segmentos = {}
	boss.cabeca = {}

	-- Corpo longo segmentado (esferas que afinam ate a cauda)
	for s = 0, 15 do
		local escala = 5.2 - s * 0.24
		local seg = parte("DragaoCorpo" .. s, Vector3.new(escala, escala, escala), Vector3.new(0, boss.altura, 0), corDragao(), pasta)
		seg.Shape = Enum.PartType.Ball
		seg.CanCollide = false
		table.insert(boss.segmentos, { parte = seg, s = s })
		-- Escama dorsal (pequena esfera mais clara no topo)
		if s > 0 and s % 2 == 0 then
			local escama = parte("DragaoEscama" .. s, Vector3.new(1.4, 1.4, 1.4), Vector3.new(0, boss.altura, 0), Color3.fromRGB(170, 230, 210), pasta)
			escama.Shape = Enum.PartType.Ball
			escama.CanCollide = false
			table.insert(boss.segmentos, { parte = escama, s = s, topo = escala / 2 })
		end
	end

	-- Cabeca: focinho, chifres, bigodes longos, olhos (deslocamentos locais;
	-- a cabeca olha na direcao do voo, -Z local e a frente)
	local function pecaCabeca(nome, tamanho, deslocamento, cor, pintavel, forma)
		local p = parte(nome, tamanho, Vector3.new(0, boss.altura, 0), cor, pasta)
		if forma then
			p.Shape = forma
		end
		p.CanCollide = false
		table.insert(boss.cabeca, { parte = p, deslocamento = deslocamento, pintavel = pintavel })
		return p
	end

	pecaCabeca("DragaoFocinho", Vector3.new(3.6, 2.6, 4.2), CFrame.new(0, -0.4, -3.4), corDragao(), true)
	pecaCabeca("DragaoNariz", Vector3.new(1.6, 1.2, 1.2), CFrame.new(0, 0.7, -5.2), Color3.fromRGB(255, 170, 170), false, Enum.PartType.Ball)
	for _, lado in ipairs({ -1, 1 }) do
		-- Olho branco + pupila
		pecaCabeca("DragaoOlho", Vector3.new(1.5, 1.5, 1.5), CFrame.new(lado * 1.9, 1.3, -2.2), Color3.new(1, 1, 1), false, Enum.PartType.Ball)
		pecaCabeca("DragaoPupila", Vector3.new(0.7, 0.7, 0.7), CFrame.new(lado * 2.2, 1.3, -2.9), Color3.fromRGB(30, 30, 40), false, Enum.PartType.Ball)
		-- Chifre (cilindro inclinado para tras)
		pecaCabeca("DragaoChifre", Vector3.new(4.6, 0.8, 0.8), CFrame.new(lado * 1.7, 3.1, 0.6) * CFrame.Angles(0, 0, math.rad(90)) * CFrame.Angles(math.rad(35), 0, 0), Color3.fromRGB(240, 225, 190), false, Enum.PartType.Cylinder)
		-- Bigode longo (cilindro fino para o lado)
		pecaCabeca("DragaoBigode", Vector3.new(7, 0.28, 0.28), CFrame.new(lado * 5.2, -0.6, -4.6) * CFrame.Angles(0, math.rad(lado * -18), 0), Color3.new(1, 1, 1), false, Enum.PartType.Cylinder)
		-- Orelha/barbatana
		pecaCabeca("DragaoOrelha", Vector3.new(0.4, 2.2, 1.8), CFrame.new(lado * 2.9, 1.6, 0.4), Color3.fromRGB(255, 190, 120), false)
	end
end

local function posicaoSegmento(s, t)
	local a = boss.angulo - s * 0.17
	local raio = 38
	local y = boss.altura + math.sin(t * 2.2 - s * 0.7) * 1.6
	return Vector3.new(math.cos(a) * raio, y, math.sin(a) * raio * 0.78), a
end

-- Pegada brilhante: pisar nela acalma o dragao
local function novaPegadaBrilhante()
	if boss.pegadaBrilhante then
		boss.pegadaBrilhante:Destroy()
		boss.pegadaBrilhante = nil
	end
	if not boss.ativo or boss.amigo then
		return
	end
	local ponto = PONTOS_PEGADA[math.random(1, #PONTOS_PEGADA)]
	local pegada = parte("PegadaBrilhante", Vector3.new(0.5, 5.5, 5.5), ponto + Vector3.new(0, 0.35, 0), Color3.fromRGB(255, 215, 60))
	pegada.Shape = Enum.PartType.Cylinder
	pegada.CFrame = CFrame.new(ponto + Vector3.new(0, 0.35, 0)) * CFrame.Angles(0, 0, math.rad(90))
	pegada.CanCollide = false
	pegada.Material = Enum.Material.Neon
	boss.pegadaBrilhante = pegada

	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 90, 0, 90)
	billboard.StudsOffset = Vector3.new(0, 3.4, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = pegada
	local estrela = Instance.new("TextLabel")
	estrela.Size = UDim2.fromScale(1, 1)
	estrela.BackgroundTransparency = 1
	estrela.Font = Enum.Font.FredokaOne
	estrela.TextScaled = true
	estrela.Text = "⭐"
	estrela.Parent = billboard

	local usada = false
	pegada.Touched:Connect(function(toque)
		if usada or not boss.ativo or boss.amigo then
			return
		end
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if not jogador or not boss.participantes[jogador] then
			return
		end
		usada = true
		boss.coracoes -= 1
		boss.velocidade = math.max(0.16, boss.velocidade - 0.09)
		pintarDragao()
		comemorar(toque.Parent)
		if boss.coracoes <= 0 then
			vitoriaBoss()
		else
			atualizarRotulosBoss()
			novaPegadaBrilhante()
		end
	end)
end

local function encerrarBossEResetar()
	boss.geracao += 1
	boss.ativo = false
	boss.amigo = false
	if boss.pegadaBrilhante then
		boss.pegadaBrilhante:Destroy()
		boss.pegadaBrilhante = nil
	end
	if boss.pasta then
		boss.pasta:Destroy()
		boss.pasta = nil
	end
	for jogador in pairs(boss.participantes) do
		local dados = progresso[jogador]
		if dados then
			dados.encontradas = {}
			dados.total = 0
			dados.coragem = 3
			dados.stats.Value = 0
			dados.rotulo.Text = "Pegadas encontradas: 0/" .. TOTAL
		end
	end
	boss.participantes = {}
end

vitoriaBoss = function()
	boss.amigo = true
	pintarDragao()
	if boss.pegadaBrilhante then
		boss.pegadaBrilhante:Destroy()
		boss.pegadaBrilhante = nil
	end
	for jogador in pairs(boss.participantes) do
		local dados = progresso[jogador]
		if dados then
			dados.rotulo.Text = "🎉 O dragão virou amigo do Museu! Você venceu!"
		end
		if jogador.Character then
			comemorar(jogador.Character)
		end
	end
	task.delay(9, function()
		if boss.amigo then
			encerrarBossEResetar()
		end
	end)
end

local function reiniciarFaseBoss()
	boss.coracoes = 3
	boss.velocidade = 0.35
	pintarDragao()
	for jogador in pairs(boss.participantes) do
		local dados = progresso[jogador]
		if dados then
			dados.coragem = 3
			dados.rotulo.Text = "💛 A coragem voltou! Tente de novo!"
		end
	end
	task.delay(1.8, function()
		if boss.ativo and not boss.amigo then
			atualizarRotulosBoss()
		end
	end)
	novaPegadaBrilhante()
end

-- Circulo de fogo telegrafado: avisa, pisca e "explode" empurrando de leve
local function circuloDeFogo(geracao)
	local alvos = {}
	for jogador in pairs(boss.participantes) do
		local raiz = jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart")
		if raiz then
			table.insert(alvos, raiz.Position)
		end
	end
	if #alvos == 0 then
		return
	end
	local centro = alvos[math.random(1, #alvos)]
	centro = Vector3.new(
		math.clamp(centro.X + math.random(-7, 7), -50, 50),
		0,
		math.clamp(centro.Z + math.random(-7, 7), -46, 44)
	)

	local aviso = parte("AvisoFogo", Vector3.new(0.3, 11, 11), centro + Vector3.new(0, 0.3, 0), Color3.fromRGB(255, 120, 40))
	aviso.Shape = Enum.PartType.Cylinder
	aviso.CFrame = CFrame.new(centro + Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, 0, math.rad(90))
	aviso.CanCollide = false
	aviso.Transparency = 0.45
	aviso.Material = Enum.Material.Neon

	for i = 1, 5 do
		task.wait(0.3)
		if geracao ~= boss.geracao or not boss.ativo or boss.amigo then
			aviso:Destroy()
			return
		end
		aviso.Transparency = (i % 2 == 0) and 0.45 or 0.15
	end
	aviso:Destroy()

	-- Explosao de confete de fogo (sem dano de verdade)
	for _ = 1, 26 do
		local chama = parte(
			"Chama",
			Vector3.new(0.7, 0.7, 0.7),
			centro + Vector3.new(math.random(-4, 4), math.random(1, 3), math.random(-4, 4)),
			Color3.fromRGB(255, math.random(110, 190), 40)
		)
		chama.Shape = Enum.PartType.Ball
		chama.CanCollide = false
		chama.Anchored = false
		chama.AssemblyLinearVelocity = Vector3.new(math.random(-6, 6), math.random(12, 20), math.random(-6, 6))
		Debris:AddItem(chama, 1.6)
	end

	for jogador in pairs(boss.participantes) do
		local raiz = jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart")
		local dados = progresso[jogador]
		if raiz and dados then
			local dx, dz = raiz.Position.X - centro.X, raiz.Position.Z - centro.Z
			if math.sqrt(dx * dx + dz * dz) <= 6 then
				-- Empurrao leve para longe do centro + perde 1 coracao de coragem
				local direcao = Vector3.new(dx, 0, dz)
				direcao = (direcao.Magnitude > 0.1) and direcao.Unit or Vector3.new(0, 0, 1)
				raiz.AssemblyLinearVelocity = direcao * 34 + Vector3.new(0, 26, 0)
				dados.coragem = (dados.coragem or 3) - 1
				if dados.coragem <= 0 then
					reiniciarFaseBoss()
					return
				end
				rotuloBoss(jogador)
			end
		end
	end
end

iniciarBoss = function(jogador)
	local dados = garantirProgresso(jogador)
	dados.coragem = 3
	boss.participantes[jogador] = true
	if boss.ativo then
		rotuloBoss(jogador)
		return
	end
	boss.ativo = true
	boss.amigo = false
	boss.coracoes = 3
	boss.velocidade = 0.35
	boss.altura = 27
	boss.geracao += 1
	local geracao = boss.geracao
	construirDragao()
	atualizarRotulosBoss()
	novaPegadaBrilhante()

	task.spawn(function()
		while boss.ativo and not boss.amigo and geracao == boss.geracao do
			task.wait(2.4)
			if boss.ativo and not boss.amigo and geracao == boss.geracao then
				circuloDeFogo(geracao)
			end
		end
	end)
end

-- Movimento do dragao: voo circular ondulante; amigo desce devagar
RunService.Heartbeat:Connect(function(dt)
	if not boss.ativo or not boss.pasta then
		return
	end
	local t = os.clock()
	if boss.amigo then
		boss.velocidade = math.max(0.08, boss.velocidade - dt * 0.05)
		boss.altura = math.max(9, boss.altura - dt * 2.2)
	end
	boss.angulo += boss.velocidade * dt

	local posCabeca, aCabeca = posicaoSegmento(0, t)
	-- Direcao do voo (tangente do circulo)
	local tangente = Vector3.new(-math.sin(aCabeca), 0, math.cos(aCabeca) * 0.72).Unit
	local cframeCabeca = CFrame.lookAt(posCabeca, posCabeca + tangente)

	for _, seg in ipairs(boss.segmentos) do
		local pos = posicaoSegmento(seg.s, t)
		seg.parte.Position = pos + Vector3.new(0, seg.topo or 0, 0)
	end
	for _, item in ipairs(boss.cabeca) do
		item.parte.CFrame = cframeCabeca * item.deslocamento
	end
end)

-- Nina e Teo acenando
RunService.Heartbeat:Connect(function()
	local t = os.clock()
	for _, item in ipairs(acenando) do
		local balanco = math.sin(t * 3.2 + item.fase) * 0.55
		item.parte.CFrame = CFrame.new(item.pivo) * CFrame.Angles(0, 0, balanco) * CFrame.new(item.deslocamento)
	end
end)

-- Animacao dos discos
RunService.Heartbeat:Connect(function()
	local t = os.clock()
	for _, item in ipairs(girando) do
		local y = item.base.Y + math.sin(t * 2 + item.fase) * 0.5
		item.parte.CFrame = CFrame.new(item.base.X, y, item.base.Z)
			* CFrame.Angles(0, t * 1.5 + item.fase, math.rad(90))
	end
end)

print("[Museu das Pegadas] v9 pronto: Nina e Teo na entrada, " .. #girando .. " estacoes organicas com pegadas desenhadas + boss dragao!")
