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
parte("Chao", Vector3.new(100, 1, 100), Vector3.new(0, -0.45, 0), Color3.fromRGB(120, 200, 110))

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

trechoCerca(-42, -38, -7, -38) -- frente, esquerda da entrada
trechoCerca(7, -38, 42, -38) -- frente, direita da entrada
trechoCerca(-42, -38, -42, 34) -- lateral esquerda
trechoCerca(42, -38, 42, 34) -- lateral direita
trechoCerca(-42, 34, 42, 34) -- fundo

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

arvore(-31, 22, 1.1)
arvore(31, 22, 1)
arvore(-33, -16, 0.9)
arvore(33, -16, 1.05)
arvore(-20, 26, 0.85)
arvore(20, 26, 0.9)

-- Lagoa da Pati num canto
local lagoa = parte("Lagoa", Vector3.new(0.4, 15, 15), Vector3.new(27, 0.25, -27), Color3.fromRGB(90, 180, 240))
lagoa.Shape = Enum.PartType.Cylinder
lagoa.CFrame = CFrame.new(27, 0.25, -27) * CFrame.Angles(0, 0, math.rad(90))
lagoa.CanCollide = false
lagoa.Material = Enum.Material.Glass
lagoa.Transparency = 0.25

-- Caminho de pedrinhas do spawn ate o semicirculo
for i = 0, 7 do
	local pedra = parte(
		"Pedrinha",
		Vector3.new(0.35, 2.6, 2.6),
		Vector3.new((i % 2 == 0) and -1.4 or 1.4, 0.2, -19 + i * 1.9),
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
	{ -34, -30 }, { -28, -33 }, { -14, -35 }, { 14, -35 }, { 18, -31 },
	{ -35, -4 }, { -35, 8 }, { -34, 16 }, { 35, -4 }, { 35, 8 }, { 34, 16 },
	{ -26, 27 }, { -10, 28 }, { 0, 28 }, { 10, 28 }, { 26, 27 },
	{ -30, -24 }, { -24, -28 }, { 33, 26 }, { -33, 26 },
}
for i, pos in ipairs(posicoesFlores) do
	parte("FlorCaule", Vector3.new(0.18, 0.9, 0.18), Vector3.new(pos[1], 0.45, pos[2]), Color3.fromRGB(60, 150, 70)).CanCollide = false
	local flor = parte("Flor", Vector3.new(0.85, 0.85, 0.85), Vector3.new(pos[1], 1.1, pos[2]), coresFlores[(i - 1) % #coresFlores + 1])
	flor.Shape = Enum.PartType.Ball
	flor.CanCollide = false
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

for indice, estacao in ipairs(ESTACOES) do
	-- Semicirculo em frente a entrada, bem visivel de quem nasce
	local angulo = math.rad(-75 + (indice - 1) * 30)
	local centro = Vector3.new(math.sin(angulo) * 32, 0, -8 + math.cos(angulo) * 21)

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

	-- Tapetes ficam do lado da entrada de cada banquinho, mas sem apontar
	-- todos para o spawn: isso fazia os conjuntos convergirem e se
	-- sobreporem no centro. A direcao e quase reta para a entrada (-Z),
	-- com leve inclinacao para o centro, mantendo os conjuntos afastados.
	local direcao = Vector3.new(-math.sin(angulo) * 0.35, 0, -1).Unit
	local lateral = Vector3.new(-direcao.Z, 0, direcao.X)
	local yawTapete = math.atan2(direcao.X, direcao.Z)
	local coresTapetes = {
		Color3.fromRGB(255, 205, 120),
		Color3.fromRGB(160, 220, 255),
		Color3.fromRGB(255, 175, 200),
	}

	local ultimoToque = {} -- [jogador] = instante do ultimo toque nesta estacao

	for posicao, opcao in ipairs(opcoes) do
		local centroTapete = centro + direcao * 6.5 + lateral * ((posicao - 2) * 4.8)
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
	Vector3.new(-24, 0, -18), Vector3.new(24, 0, -14), Vector3.new(0, 0, 18),
	Vector3.new(-26, 0, 10), Vector3.new(26, 0, 12), Vector3.new(0, 0, -16),
	Vector3.new(-14, 0, 24), Vector3.new(14, 0, 24),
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
	local raio = 25
	local y = boss.altura + math.sin(t * 2.2 - s * 0.7) * 1.6
	return Vector3.new(math.cos(a) * raio, y, -2 + math.sin(a) * raio * 0.72), a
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
		math.clamp(centro.X + math.random(-7, 7), -36, 36),
		0,
		math.clamp(centro.Z + math.random(-7, 7), -32, 28)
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
	boss.altura = 23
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

-- Animacao dos discos
RunService.Heartbeat:Connect(function()
	local t = os.clock()
	for _, item in ipairs(girando) do
		local y = item.base.Y + math.sin(t * 2 + item.fase) * 0.5
		item.parte.CFrame = CFrame.new(item.base.X, y, item.base.Z)
			* CFrame.Angles(0, t * 1.5 + item.fase, math.rad(90))
	end
end)

print("[Museu das Pegadas] v8 pronto: " .. #girando .. " estacoes criadas + boss dragao apos as " .. TOTAL .. " pegadas!")
