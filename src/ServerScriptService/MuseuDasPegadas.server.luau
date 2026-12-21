-- Mundo da Nina e do Teo (v68 bilingue PT/EN): hub central com 6 portais
-- para as aventuras de cada livro. Tudo num lugar so: hub na origem,
-- Museu x=1200, Nuvem x=-1200, Chaleira z=1200, Semente z=-1200,
-- Biblioteca (1200,1200), Baile (-1200,1200) (bem longe
-- umas das outras para nenhuma area/legenda vazar na tela da vizinha).
-- Como usar: Rojo sincroniza este script; aperte Play no Studio.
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

-- Textos bilingues -------------------------------------------------------
-- Idioma por jogador (padrao PT), escolhido na placa com bandeiras no hub.
-- HUD/feedback: idioma do jogador. Placas/portais/baloes/tapetes:
-- SOMENTE o idioma da ultima selecao feita no servidor (idiomaMundo).
local TEXTOS = {
	pt = {
		boasVindas = "Bem-vindo ao Mundo da Nina e do Téo! Escolha um portal ✨",
		placaHub = "MUNDO DA NINA E DO TÉO\nEscolha uma aventura!",
		placarTitulo = "🏆 PLACAR DE AVENTURAS",
		trofeuHud = "🏆 Você completou todas as aventuras! Parabéns! 🎉",
		nuvem = "☁️ A Nuvem que Espirrava",
		museu = "🐾 O Museu das Pegadas",
		chaleira = "🐉 O Dragão da Chaleira",
		semente = "🌱 A Semente Viajante",
		biblioteca = "📚 A Biblioteca Sobre Rodas",
		baile = "🌙 O Baile das Sombras",
		voltar = "🏠 Voltar ao quintal",
		nuvemEmBreve = "☁️ A Nuvem que Espirrava — Em breve!",
		chaleiraEmBreve = "🐉 O Dragão da Chaleira — Em breve!",
		nuvemEmBreveHud = "☁️ A Nuvem que Espirrava — em breve! Volte pelo portal ✨",
		sementeMissao = "🌱 Pise no botão para começar a viagem da semente! ✨",
		sementeVento = "💨 Um vento forte virou a cestinha! A semente caiu no riacho! 🌊",
		sementeFolha = "🍃 A semente vai boiando numa folha! Siga pela margem! 🏃",
		sementePonte = "🌉 A folha ficou presa num galho! Pise na ponte para esticar a pata!",
		sementeFaltou = "🐾 Faltou um pouquinho! O Téo teve uma ideia... 🐸",
		sementeGravetoMissao = "🧺 Pegue o graveto bem comprido! (0/1)",
		sementePuxar = "🍃 Pise na margem para puxar a folha devagarinho com o graveto!",
		sementeResgatada = "🎉 Semente resgatada! Leve apertadinha até a colina ensolarada! ☀️",
		sementeCavar = "⛏️ Cave! Passe ou pule no botão marrom 3 vezes! (0/3)",
		sementeCavando = "⛏️ Isso! O buraco está ficando mais fundo... (%d/3)",
		profundidade = "PROFUNDIDADE ⛏️",
		manhas = "MANHÃS 💧",
		sementePlantar = "🌱 Profundidade certa! Pise no botão verde para plantar a semente!",
		sementeConchaMissao = "🧺 Pegue a concha com água do riacho! (0/1)",
		sementeRegar = "💧 Regue na 1ª manhã! Pise no botão azul! (0/3)",
		sementeRegarManha = "💧 Regue na %dª manhã! Pise no botão azul de novo! (%d/3)",
		sementeCrescendo = "🌅 1ª manhã... olha o brotinho! 🌱 (1/3)",
		sementeCrescendo2 = "🌅 2ª manhã... a planta está mais alta que a Nina! 🌿 (2/3)",
		sementeVitoria = "🎉 Um girassol enorme! E um jardim inteiro! Você conseguiu! ⭐",
		sementeFinal = "🌻 Agora os amigos têm um jardim de girassóis!",
		bibliotecaMissao = "📚 Vá até o galpão e pise no botão para preparar o carrinho! ✨",
		bibIntro = "🐰 Dudu, o coelho, mora longe... E se os livros fossem passear? 📚",
		bibLimparMissao = "🧹 Pise no botão para a Nina limpar o carrinho empoeirado!",
		bibLimpando = "🧹 Nina passa o pano... uma nuvem de poeira sobe!",
		bibAtchim = "🤧 Atchim! Poeira que faz cócegas! Carrinho limpinho! ✨",
		bibPlacaMissao = "🎨 Pise no botão para o Téo pregar a placa com o livro aberto!",
		bibPlacaPronta = "📖 Que placa bonita! Agora todo mundo sabe: é uma biblioteca!",
		bibLivroMissao = "🧺 Pegue %s na estante e arrume no carrinho! (%d/3)",
		bibSinetaMissao = "🔔 Pise no botão para amarrar a sineta na alça!",
		bibSinetaPronta = "🔔 Trim, trim! A sineta está pronta para chamar os amigos!",
		bibPuxarDescidaMissao = "🛒 Pise no botão para puxar o carrinho pela descida!",
		bibViagemComecou = "🛒 Lá vai a Biblioteca Sobre Rodas! Trim, trim! 🔔",
		bibLivrosCairam = "😮 Na descida, os livros escorregaram e caíram no capim!",
		bibRecolherMissao = "🧺 Recolha %s do capim! (%d/3)",
		bibFitaMissao = "🎀 Pise no botão para passar a fita larga nas capas!",
		bibFitaPronta = "🎀 Fita passada na frente das capas coloridas!",
		bibLivrosFirmes = "💪 Nina balançou o carrinho e os livros ficaram firmes!",
		bibPuxarBambuMissao = "🛒 Pise no botão para puxar o carrinho até o bambuzal!",
		bibViagemContinua = "🛒 A viagem continua! Trim, trim! 🔔",
		bibQuatisChegaram = "🦝 Trim, trim! A sineta chamou três filhotes de quati!",
		bibLerQuatisMissao = "📖 Pise no botão para ler com os quatis!",
		bibQuatisLendo = "🦝 Os quatis se apertaram juntinhos para enxergar o livro! 💛",
		bibPuxarEscadaMissao = "🛒 Pise no botão para puxar o carrinho até a casa do Dudu!",
		bibEscadaPedras = "🪨 Uma escada feita de pedras! O carrinho não sobe degraus...",
		bibFolhasMissao = "🍃 Pise no botão para afastar as folhas bem grandes!",
		bibRampinhaAchada = "🍃 Olha só! Uma rampinha escondida atrás das folhas!",
		bibSubirMissao = "🛒 Pise no botão para subir a rampinha!",
		bibSubindoRampa = "🐾 Nina puxa pela alça e Téo empurra atrás! Força!",
		bibDuduOuviu = "🐰 No alto, Dudu ouviu \"trim, trim!\" e correu até eles!",
		bibEntregarMissao = "🐋 Pise no botão para entregar o livro da baleia ao Dudu!",
		bibDuduEscolheu = "🐋 Dudu escolheu a baleia! A irmã chegou com duas almofadas!",
		bibLerJuntosMissao = "📖 Pise no botão para ler juntos!",
		bibPalavraComprida = "🐰 Dudu ainda lia devagar e parou numa palavra bem comprida...",
		bibMergulhou = "🦫 Nina leu: \"mergulhou!\"",
		bibTchibum = "🐸 Téo fez um grande \"tchibum!\" 💦 Todos riram!",
		bibDesenharMissao = "🎨 Pise no botão para o Dudu desenhar a baleia!",
		bibDesenhando = "🎨 Dudu desenha a baleia dando um salto...",
		bibDesenhoPronto = "🖼️ O desenho foi preso na lateral do carrinho!",
		bibVitoria = "🎉 A Biblioteca Sobre Rodas chegou! Você conseguiu! ⭐",
		bibFinal = "🌅 Amanhã, Nina e Téo levam histórias para outra rua! 📚",
		baileMissao = "🌙 Vá até a margem da lagoa e pise no botão para preparar o baile! ✨",
		baileIntro = "🦫 Nina ensaia seus passos para o baile da lagoa, com uma pata levantada!",
		baileTeoChegou = "🐸 Téo chegou pulando com seu tambor de lata! 🥁",
		baileBandeirinhasMissao = "🎏 Pise no botão para pendurar as bandeirinhas entre o salgueiro e a figueira!",
		baileBandeirinhasPendurando = "🎏 Nina estica o cordão e Téo amarra a ponta num galho baixo...",
		baileBandeirinhasProntas = "🎏 Bandeirinhas penduradas! A clareira já tem cara de baile! ✨",
		baileLanternaMissao = "🦉 Pise no botão para a Bia pendurar a lanterna no galho baixo!",
		baileBiaChegou = "🦉 Bia, a coruja, trouxe uma lanterna grande para iluminar a dança!",
		baileEscureceu = "🌙 Escureceu... a lanterna acendeu e a lua crescente apareceu! ✨",
		baileLamaMissao = "💦 Pise no botão para a Nina dar uma voltinha perto da lama!",
		baileChofChof = "💦 Nina girou, mas a lama fez \"chof, chof!\"",
		baileTeoAtolou = "🐸 Téo tentou um salto e aterrissou com as patas atoladas na lama!",
		baileResgateMissao = "🐾 Pise no botão para a Nina puxar o Téo para fora da lama!",
		baileResgatando = "🦫 Nina, em terra firme, segura as patas do Téo e puxa...",
		baileTeoSaiu = "🎉 Ploft! Téo saiu da lama, com lama pingando das patas!",
		baileTamborDevagarMissao = "🥁 Pise no botão para o Téo bater no tambor bem devagar!",
		baileTamborDevagar = "🐸 Sentado numa pedra seca, Téo bate no tambor bem devagar... 🎵",
		baileFolhasDancando = "🍃 Ao som do tambor, Nina viu folhas dançando na pedra lisa!",
		baileSombraNinaMissao = "🦫 Pise no botão para a Nina passar diante da lanterna!",
		baileSombraNina = "🌑 A sombra da Nina cobriu as folhas: uma capivara gigante na pedra!",
		baileOrelhasMissao = "👂 Pise no botão para a Nina mexer as orelhas!",
		baileOrelhasMexendo = "👂 Nina mexeu as orelhas, e a sombra mexeu as suas juntinho!",
		baileTeoGiganteMissao = "🐸 Pise no botão para o Téo pular diante da luz!",
		baileTeoGigante = "🌑 Téo pulou diante da luz e virou um sapo gigante na pedra!",
		baileIdeiaMissao = "💡 Pise no botão: a Nina teve uma ideia!",
		baileIdeia = "🦫 \"Já sei! Vamos fazer um baile de sombras!\", disse a Nina. 🌙",
		baileBiaAjusta = "🦉 Bia ajustou a lanterna para iluminar a parte lisa da pedra!",
		baileMarcandoPalco = "🪵 Com um galho, Nina marca o palco num cantinho seco...",
		bailePalcoPronto = "✨ Palco marcado! Um semicírculo entre a lanterna e a pedra!",
		baileLilaChegou = "🐢 Lila, a tartaruga, chegou carregando uma folha furada pelo caminho!",
		baileFolhaMissao = "🍃 Pise no botão para a Lila levantar a folha furada!",
		baileFolhaLevantou = "🐢 Lila levantou a folha diante da lanterna...",
		baileBolinhas = "✨ Três bolinhas de luz brilharam na pedra, uma para cada furo!",
		baileBaterMissao = "🥁 Pise ou pule no tapete do tambor: 3 batidas, uma para cada bolinha! (%d/3)",
		baileBatida = "🥁 Tum! Uma batida para a bolinha de luz! (%d/3)",
		baileTresBatidas = "🥁 Tum, tum, tum! Três batidas, uma para cada bolinha! ✨",
		bailePatinhosMissao = "🦆 Pise no botão: quem ouviu o tambor lá da lagoa?",
		bailePatinhosVindo = "🦆 Ao ouvir o tambor, dois patinhos vieram assistir ao baile!",
		bailePatinhosChegaram = "🦆 Os patinhos subiram pelo barranco seco, deixando pegadinhas!",
		bailePassoDanca = "💃 Nina abriu os braços e Téo saltou por baixo: um passo de dança na pedra!",
		baileRodaMissao = "%s Dance em roda! Pise no tapete que acende! (%d/4)",
		bailePassoRoda = "🎵 Isso! Todo mundo dançando, caudas balançando no ritmo! (%d/4)",
		baileRodaPronta = "🎉 Os patinhos entraram na roda! Que baile bonito! ✨",
		baileAsasMissao = "🦉 Pise no botão para a Bia abrir as asas diante da lanterna!",
		baileAsas = "🌑 Bia abriu as asas, e sua sombra abraçou a pedra inteira!",
		bailePoseMissao = "📸 Pise no botão para a última batida do tambor!",
		baileVitoria = "🎉 Na última batida, todos pararam, com uma pata no ar! Você conseguiu! ⭐",
		baileFinal = "🌙 A lagoa ficou quietinha, e Nina e Téo voltaram dançando sob a lua. 💛",
		baileComecarBtn = "COMEÇAR O BAILE 🌙", baileBandeirinhasBtn = "PENDURAR BANDEIRINHAS 🎏",
		baileLanternaBtn = "LANTERNA DA BIA 🦉", baileLamaBtn = "VOLTINHA NA LAMA 💦",
		bailePuxarTeoBtn = "PUXAR O TÉO 🐾", baileTamborDevagarBtn = "TAMBOR DEVAGAR 🥁",
		baileSombraNinaBtn = "SOMBRA DA NINA 🦫", baileOrelhasBtn = "MEXER AS ORELHAS 👂",
		baileTeoGiganteBtn = "TÉO GIGANTE 🐸", baileIdeiaBtn = "BAILE DE SOMBRAS 🌙",
		baileFolhaBtn = "LEVANTAR A FOLHA 🍃", baileBaterBtn = "BATER O TAMBOR 🥁",
		bailePatinhosBtn = "CHAMAR OS PATINHOS 🦆", baileAsasBtn = "ABRIR AS ASAS 🦉",
		bailePoseBtn = "POSE FINAL 📸", baileTapeteBtn = "DANCE AQUI! 💃",
		nomeBandeirinhas = "🎏 Bandeirinhas",
		biaOi = "Oi! Eu sou a Bia 🦉", lilaOi = "Oi! Eu sou a Lila 🐢",
		patinhosOi = "Somos os patinhos! 🦆",
		bibComecarBtn = "COMEÇAR 📚", bibLimparBtn = "LIMPAR 🧹", bibPlacaBtn = "PREGAR A PLACA 🎨",
		bibSinetaBtn = "AMARRAR A SINETA 🔔", bibPuxarBtn = "PUXAR O CARRINHO 🛒",
		bibFitaBtn = "PASSAR A FITA 🎀", bibLerQuatisBtn = "LER COM OS QUATIS 📖",
		bibFolhasBtn = "AFASTAR AS FOLHAS 🍃", bibSubirBtn = "SUBIR A RAMPINHA 🛒",
		bibEntregarBtn = "ENTREGAR O LIVRO 🐋", bibLerJuntosBtn = "LER JUNTOS 📖",
		bibDesenharBtn = "DESENHAR A BALEIA 🎨",
		itemLivroBaleia = "o livro da baleia", itemLivroCaracol = "o livro do caracol de chapéu",
		itemLivroPipa = "o livro da pipa",
		nomeLivroBaleia = "🐋 Livro da baleia", nomeLivroCaracol = "🐌 Livro do caracol",
		nomeLivroPipa = "🪁 Livro da pipa",
		duduOi = "Oi! Eu sou o Dudu 🐰", quatisOi = "Somos os quatis! 🦝",
		comecarViagem = "COMEÇAR A VIAGEM 🌱",
		esticarPata = "ESTICAR A PATA 🐾",
		puxarFolha = "PUXAR A FOLHA 🍃",
		cavar = "CAVAR ⛏️",
		plantar = "PLANTAR 🌱",
		regar = "REGAR 💧",
		itemGraveto = "o graveto comprido", itemConcha = "a concha com água",
		nomeGraveto = "🪵 Graveto comprido", nomeConcha = "🐚 Concha com água",
		chaleiraEmBreveHud = "🐉 O Dragão da Chaleira — em breve! Volte pelo portal ✨",
		museuPlaca = "MUSEU DAS PEGADAS",
		ninaOi = "Oi! Eu sou a Nina 🦫",
		teoOi = "Eu sou o Téo 🐸",
		contador = "Pegadas encontradas: %d/" .. TOTAL,
		museuMissao = "🐾 De quem é cada pegada? Pise no botão da placa certa! (qualquer ordem)",
		ops = "Ops! Tenta de novo 🐾",
		issoEra = "Isso! Era %s 🎉 (%d/" .. TOTAL .. ")",
		completou = "Você completou o Museu das Pegadas! 🐉 Algo acordou...",
		deQuem = "? De quem é essa pegada?",
		quemPassou = "👀 Quem passou por aqui?",
		museuPegadaHud = "🐾 Pegada %d de 6: de quem é essa pegada?",
		dicasMuseu = {
			"🐸 Téo: É alguém que adora nadar na lagoa! 🦆",
			"🐸 Téo: Tem orelhas compridas e pula bem alto! 🐰",
			"🐸 Téo: Anda devagarinho e deixa um rastro brilhante! 🐌",
			"🐸 Téo: É pequenininha e vai virar borboleta! 🐛",
			"🐸 Téo: É bem miudinha, mas carrega folha grande! 🐜",
			"🐸 Téo: Somos nós dois, a capivara e o sapo! 🦫🐸",
		},
		acalme = "🐉 Acalme o dragão! ",
		coragem = "  Coragem: ",
		vitoria = "🎉 O dragão virou amigo do Museu! Você venceu!",
		coragemVoltou = "💛 A coragem voltou! Tente de novo!",
		idiomaSelecionado = "Idioma: Português 🇧🇷",
		chaleiraMissao = "🐉 Pise no botão para acordar o Brasa! ✨",
		brasaOi = "Sou Brasa! É meu primeiro dia de dragão padeiro! 🐉",
		soproMissao = "🔥 Sopre de mansinho! Pise em SOPRAR na zona verde (%d/3)",
		soproCerto = "Isso! Chama pequena e redonda! 🔥 (%d/3)",
		soproForte = "Toc! Sopro forte demais, o pãozinho ficou duro 😅 Tenta de novo!",
		teoDica = "🐸 Téo: Como você sopra quando a sopa está quente?",
		solOi = "Tem pão por aí? 🐰",
		coletaMissao = "🧺 Pegue %s! (%d/4)",
		itemPegouProximo = "Pegou %s! 🧺 Agora pegue %s (%d/4)",
		entregarRotulo = "ENTREGAR 🧺",
		itemPegou = "Pegou %s! 🧺 (%d/4)",
		entregarMissao = "🧺 Leve tudo para a mesa! 🍞",
		chaleiraVitoria = "🎉 Pão em forma de dragão! Você conseguiu! ⭐",
		brasaFinal = "Amanhã a gente faz pão em forma de sapo? 🐸🍞",
		soprar = "SOPRAR 💨",
		acordar = "ACORDAR O BRASA 🐉",
		nuvemMissao = "☁️ Pise no botão para chamar o Pompom! ✨",
		pompomOi = "Atchim! Desculpa... meu nariz está coçando! ☁️",
		cheirosMissao = "🌸 O que faz o Pompom espirrar? Cheire os 3 lugares! (%d/3)",
		cheiroPolen = "ATCHIM! Espirro gigante de pólen! 🌼💨",
		cheiroFolhas = "Atchim! Espirro médio de folhas secas! 🍂",
		cheiroMorango = "Hmm, cheiro bom! Sem espirro 🍓",
		teoDescoberta = "🐸 Téo: É o pólen das flores amarelas!",
		nuvemColetaMissao = "🧺 Pegue %s para cuidar do Pompom! (%d/4)",
		nuvemEntregarMissao = "🧺 Leve tudo para o Pompom! ☁️",
		nuvemVitoria = "🎉 Arco-íris no jardim! Você conseguiu! ⭐",
		pompomFinal = "Atchim... de alegria! 🌈",
		chamarPompom = "CHAMAR O POMPOM ☁️",
		nomePolen = "🌼 Flores de pólen", nomeFolhas = "🍂 Folhas secas", nomeMorango = "🍓 Morangos",
		itemLenco = "o lenço gigante", itemOculos = "os óculos de sol", itemGuardaChuva = "o guarda-chuva", itemMel = "o pote de mel",
		nomeLenco = "🤧 Lenço gigante", nomeOculos = "🕶️ Óculos de sol", nomeGuardaChuva = "☂️ Guarda-chuva", nomeMel = "🍯 Pote de mel",
		itemFarinha = "a farinha", itemGeleia = "a geleia", itemPratos = "os pratos", itemTravesseiro = "o travesseiro",
		nomeFarinha = "🌾 Farinha", nomeGeleia = "🍓 Geleia", nomePratos = "🍽️ Pratos", nomeTravesseiro = "🛏️ Travesseiro",
		animais = { "Pati, a pata", "Bento, o coelho", "Mimi, a caracol", "Lili, a lagarta", "A formiga", "Nina e Téo" },
	},
	en = {
		boasVindas = "Welcome to Nina and Téo's World! Choose a portal ✨",
		placaHub = "NINA AND TÉO'S WORLD\nChoose an adventure!",
		placarTitulo = "🏆 ADVENTURE BOARD",
		trofeuHud = "🏆 You completed every adventure! Congratulations! 🎉",
		nuvem = "☁️ The Sneezing Cloud",
		museu = "🐾 The Footprint Museum",
		chaleira = "🐉 The Teapot Dragon",
		semente = "🌱 The Traveling Seed",
		biblioteca = "📚 The Library on Wheels",
		baile = "🌙 The Shadow Ball",
		voltar = "🏠 Back to the yard",
		nuvemEmBreve = "☁️ The Sneezing Cloud — Coming soon!",
		chaleiraEmBreve = "🐉 The Teapot Dragon — Coming soon!",
		nuvemEmBreveHud = "☁️ The Sneezing Cloud — coming soon! Go back through the portal ✨",
		sementeMissao = "🌱 Step on the button to start the seed's journey! ✨",
		sementeVento = "💨 A strong wind flipped the basket! The seed fell in the stream! 🌊",
		sementeFolha = "🍃 The seed is floating on a leaf! Follow along the bank! 🏃",
		sementePonte = "🌉 The leaf got stuck on a branch! Step on the bridge to reach out!",
		sementeFaltou = "🐾 Just a little short! Téo has an idea... 🐸",
		sementeGravetoMissao = "🧺 Get the very long stick! (0/1)",
		sementePuxar = "🍃 Step on the bank to pull the leaf slowly with the stick!",
		sementeResgatada = "🎉 Seed rescued! Carry it tight to the sunny hill! ☀️",
		sementeCavar = "⛏️ Dig! Walk or jump on the brown button 3 times! (0/3)",
		sementeCavando = "⛏️ That's it! The hole is getting deeper... (%d/3)",
		profundidade = "DEPTH ⛏️",
		manhas = "MORNINGS 💧",
		sementePlantar = "🌱 Perfect depth! Step on the green button to plant the seed!",
		sementeConchaMissao = "🧺 Get the shell with stream water! (0/1)",
		sementeRegar = "💧 Water on the 1st morning! Step on the blue button! (0/3)",
		sementeRegarManha = "💧 Water on morning %d! Step on the blue button again! (%d/3)",
		sementeCrescendo = "🌅 1st morning... look at the sprout! 🌱 (1/3)",
		sementeCrescendo2 = "🌅 2nd morning... the plant is taller than Nina! 🌿 (2/3)",
		sementeVitoria = "🎉 A giant sunflower! And a whole garden! You did it! ⭐",
		sementeFinal = "🌻 Now the friends have a sunflower garden!",
		bibliotecaMissao = "📚 Go to the shed and step on the button to get the cart ready! ✨",
		bibIntro = "🐰 Dudu the rabbit lives far away... What if the books went for a ride? 📚",
		bibLimparMissao = "🧹 Step on the button so Nina can clean the dusty cart!",
		bibLimpando = "🧹 Nina wipes the wood... a cloud of dust rises up!",
		bibAtchim = "🤧 Achoo! Tickly dust! The cart is all clean! ✨",
		bibPlacaMissao = "🎨 Step on the button so Téo can hang the open-book sign!",
		bibPlacaPronta = "📖 What a pretty sign! Now everyone knows: it's a library!",
		bibLivroMissao = "🧺 Get %s from the shelf and put it in the cart! (%d/3)",
		bibSinetaMissao = "🔔 Step on the button to tie the little bell to the handle!",
		bibSinetaPronta = "🔔 Ding, ding! The bell is ready to call the friends!",
		bibPuxarDescidaMissao = "🛒 Step on the button to pull the cart down the hill!",
		bibViagemComecou = "🛒 Here goes the Library on Wheels! Ding, ding! 🔔",
		bibLivrosCairam = "😮 On the way down, the books slid and fell in the grass!",
		bibRecolherMissao = "🧺 Pick up %s from the grass! (%d/3)",
		bibFitaMissao = "🎀 Step on the button to stretch the wide ribbon over the covers!",
		bibFitaPronta = "🎀 Ribbon stretched across the colorful covers!",
		bibLivrosFirmes = "💪 Nina shook the cart and every book stayed put!",
		bibPuxarBambuMissao = "🛒 Step on the button to pull the cart to the bamboo grove!",
		bibViagemContinua = "🛒 The journey goes on! Ding, ding! 🔔",
		bibQuatisChegaram = "🦝 Ding, ding! The bell called three baby coatis!",
		bibLerQuatisMissao = "📖 Step on the button to read with the coatis!",
		bibQuatisLendo = "🦝 The coatis squeezed together to see the book! 💛",
		bibPuxarEscadaMissao = "🛒 Step on the button to pull the cart toward Dudu's house!",
		bibEscadaPedras = "🪨 A staircase made of stones! The cart can't climb steps...",
		bibFolhasMissao = "🍃 Step on the button to push the big leaves aside!",
		bibRampinhaAchada = "🍃 Look! A little ramp hidden behind the leaves!",
		bibSubirMissao = "🛒 Step on the button to go up the little ramp!",
		bibSubindoRampa = "🐾 Nina pulls the handle and Téo pushes behind! Heave-ho!",
		bibDuduOuviu = "🐰 Up top, Dudu heard \"ding, ding!\" and ran to them!",
		bibEntregarMissao = "🐋 Step on the button to give Dudu the whale book!",
		bibDuduEscolheu = "🐋 Dudu chose the whale! His sister brought two cushions!",
		bibLerJuntosMissao = "📖 Step on the button to read together!",
		bibPalavraComprida = "🐰 Dudu still read slowly and stopped at a very long word...",
		bibMergulhou = "🦫 Nina read: \"dived!\"",
		bibTchibum = "🐸 Téo made a big \"splash!\" 💦 Everyone laughed!",
		bibDesenharMissao = "🎨 Step on the button so Dudu can draw the whale!",
		bibDesenhando = "🎨 Dudu draws the whale leaping...",
		bibDesenhoPronto = "🖼️ The drawing is pinned to the side of the cart!",
		bibVitoria = "🎉 The Library on Wheels made it! You did it! ⭐",
		bibFinal = "🌅 Tomorrow, Nina and Téo take stories to another street! 📚",
		baileMissao = "🌙 Go to the pond shore and step on the button to get the ball ready! ✨",
		baileIntro = "🦫 Nina is practicing her steps for the pond ball, one paw up!",
		baileTeoChegou = "🐸 Téo came hopping in with his tin drum! 🥁",
		baileBandeirinhasMissao = "🎏 Step on the button to hang the bunting between the willow and the fig tree!",
		baileBandeirinhasPendurando = "🎏 Nina stretches the string and Téo ties the end to a low branch...",
		baileBandeirinhasProntas = "🎏 Bunting is up! The clearing already looks like a ball! ✨",
		baileLanternaMissao = "🦉 Step on the button so Bia can hang the lantern on the low branch!",
		baileBiaChegou = "🦉 Bia the owl brought a big lantern to light the dance!",
		baileEscureceu = "🌙 It got dark... the lantern lit up and the crescent moon appeared! ✨",
		baileLamaMissao = "💦 Step on the button so Nina can twirl near the mud!",
		baileChofChof = "💦 Nina twirled, but the mud went \"chof, chof!\"",
		baileTeoAtolou = "🐸 Téo tried a leap and landed with his feet stuck in the mud!",
		baileResgateMissao = "🐾 Step on the button so Nina can pull Téo out of the mud!",
		baileResgatando = "🦫 Nina, on dry ground, holds Téo's front feet and pulls...",
		baileTeoSaiu = "🎉 Plop! Téo is out of the mud, with mud dripping from his feet!",
		baileTamborDevagarMissao = "🥁 Step on the button so Téo can beat the drum very slowly!",
		baileTamborDevagar = "🐸 Sitting on a dry stone, Téo beats the drum very slowly... 🎵",
		baileFolhasDancando = "🍃 To the sound of the drum, Nina saw leaves dancing on the smooth stone!",
		baileSombraNinaMissao = "🦫 Step on the button so Nina can walk in front of the lantern!",
		baileSombraNina = "🌑 Nina's shadow covered the leaves: a giant capybara on the stone!",
		baileOrelhasMissao = "👂 Step on the button so Nina can wiggle her ears!",
		baileOrelhasMexendo = "👂 Nina wiggled her ears, and her shadow wiggled its ears too!",
		baileTeoGiganteMissao = "🐸 Step on the button so Téo can jump in front of the light!",
		baileTeoGigante = "🌑 Téo jumped in front of the light and became a giant frog on the stone!",
		baileIdeiaMissao = "💡 Step on the button: Nina has an idea!",
		baileIdeia = "🦫 \"I know! Let's have a shadow ball!\", said Nina. 🌙",
		baileBiaAjusta = "🦉 Bia aimed the lantern at the smooth part of the stone!",
		baileMarcandoPalco = "🪵 With a stick, Nina marks the stage on a dry little corner...",
		bailePalcoPronto = "✨ Stage marked! A semicircle between the lantern and the stone!",
		baileLilaChegou = "🐢 Lila the turtle arrived carrying a leaf with holes along the path!",
		baileFolhaMissao = "🍃 Step on the button so Lila can lift the leaf with holes!",
		baileFolhaLevantou = "🐢 Lila lifted the leaf in front of the lantern...",
		baileBolinhas = "✨ Three little balls of light shone on the stone, one for each hole!",
		baileBaterMissao = "🥁 Step or jump on the drum mat: 3 beats, one for each light ball! (%d/3)",
		baileBatida = "🥁 Boom! One beat for the little ball of light! (%d/3)",
		baileTresBatidas = "🥁 Boom, boom, boom! Three beats, one for each light ball! ✨",
		bailePatinhosMissao = "🦆 Step on the button: who heard the drum from the pond?",
		bailePatinhosVindo = "🦆 Hearing the drum, two ducklings came to watch the ball!",
		bailePatinhosChegaram = "🦆 The ducklings climbed the dry bank, leaving little footprints!",
		bailePassoDanca = "💃 Nina opened her arms and Téo leaped under them: a dance step on the stone!",
		baileRodaMissao = "%s Dance in a circle! Step on the mat that lights up! (%d/4)",
		bailePassoRoda = "🎵 That's it! Everyone dancing, tails wagging to the rhythm! (%d/4)",
		baileRodaPronta = "🎉 The ducklings joined the circle! What a lovely ball! ✨",
		baileAsasMissao = "🦉 Step on the button so Bia can open her wings in front of the lantern!",
		baileAsas = "🌑 Bia opened her wings, and her shadow hugged the whole stone!",
		bailePoseMissao = "📸 Step on the button for the drum's last beat!",
		baileVitoria = "🎉 On the last beat, everyone stopped with one paw in the air! You did it! ⭐",
		baileFinal = "🌙 The pond went quiet, and Nina and Téo danced home under the moon. 💛",
		baileComecarBtn = "START THE BALL 🌙", baileBandeirinhasBtn = "HANG THE BUNTING 🎏",
		baileLanternaBtn = "BIA'S LANTERN 🦉", baileLamaBtn = "TWIRL IN THE MUD 💦",
		bailePuxarTeoBtn = "PULL TÉO OUT 🐾", baileTamborDevagarBtn = "SLOW DRUM 🥁",
		baileSombraNinaBtn = "NINA'S SHADOW 🦫", baileOrelhasBtn = "WIGGLE THE EARS 👂",
		baileTeoGiganteBtn = "GIANT TÉO 🐸", baileIdeiaBtn = "SHADOW BALL 🌙",
		baileFolhaBtn = "LIFT THE LEAF 🍃", baileBaterBtn = "BEAT THE DRUM 🥁",
		bailePatinhosBtn = "CALL THE DUCKLINGS 🦆", baileAsasBtn = "OPEN THE WINGS 🦉",
		bailePoseBtn = "FINAL POSE 📸", baileTapeteBtn = "DANCE HERE! 💃",
		nomeBandeirinhas = "🎏 Bunting",
		biaOi = "Hi! I'm Bia 🦉", lilaOi = "Hi! I'm Lila 🐢",
		patinhosOi = "We're the ducklings! 🦆",
		bibComecarBtn = "START 📚", bibLimparBtn = "CLEAN 🧹", bibPlacaBtn = "HANG THE SIGN 🎨",
		bibSinetaBtn = "TIE THE BELL 🔔", bibPuxarBtn = "PULL THE CART 🛒",
		bibFitaBtn = "STRETCH THE RIBBON 🎀", bibLerQuatisBtn = "READ WITH THE COATIS 📖",
		bibFolhasBtn = "PUSH THE LEAVES 🍃", bibSubirBtn = "UP THE RAMP 🛒",
		bibEntregarBtn = "GIVE THE BOOK 🐋", bibLerJuntosBtn = "READ TOGETHER 📖",
		bibDesenharBtn = "DRAW THE WHALE 🎨",
		itemLivroBaleia = "the whale book", itemLivroCaracol = "the snail-with-a-hat book",
		itemLivroPipa = "the kite book",
		nomeLivroBaleia = "🐋 Whale book", nomeLivroCaracol = "🐌 Snail book",
		nomeLivroPipa = "🪁 Kite book",
		duduOi = "Hi! I'm Dudu 🐰", quatisOi = "We're the coatis! 🦝",
		comecarViagem = "START THE JOURNEY 🌱",
		esticarPata = "REACH OUT 🐾",
		puxarFolha = "PULL THE LEAF 🍃",
		cavar = "DIG ⛏️",
		plantar = "PLANT 🌱",
		regar = "WATER 💧",
		itemGraveto = "the long stick", itemConcha = "the shell with water",
		nomeGraveto = "🪵 Long stick", nomeConcha = "🐚 Shell with water",
		chaleiraEmBreveHud = "🐉 The Teapot Dragon — coming soon! Go back through the portal ✨",
		museuPlaca = "THE FOOTPRINT MUSEUM",
		ninaOi = "Hi! I'm Nina 🦫",
		teoOi = "I'm Téo 🐸",
		contador = "Footprints found: %d/" .. TOTAL,
		museuMissao = "🐾 Whose footprint is each one? Step on the right sign's button! (any order)",
		ops = "Oops! Try again 🐾",
		issoEra = "That's it! It was %s 🎉 (%d/" .. TOTAL .. ")",
		completou = "You completed the Footprint Museum! 🐉 Something woke up...",
		deQuem = "? Whose footprint is this?",
		quemPassou = "👀 Who walked by here?",
		museuPegadaHud = "🐾 Footprint %d of 6: whose footprint is this?",
		dicasMuseu = {
			"🐸 Téo: It's someone who loves swimming in the pond! 🦆",
			"🐸 Téo: It has long ears and hops really high! 🐰",
			"🐸 Téo: It walks very slowly and leaves a shiny trail! 🐌",
			"🐸 Téo: It's tiny and will turn into a butterfly! 🐛",
			"🐸 Téo: It's really small, but carries a big leaf! 🐜",
			"🐸 Téo: It's the two of us, the capybara and the frog! 🦫🐸",
		},
		acalme = "🐉 Calm the dragon! ",
		coragem = "  Courage: ",
		vitoria = "🎉 The dragon became the Museum's friend! You won!",
		coragemVoltou = "💛 Your courage is back! Try again!",
		idiomaSelecionado = "Language: English 🇺🇸",
		chaleiraMissao = "🐉 Step on the button to wake Ember! ✨",
		brasaOi = "I'm Ember! It's my first day as a baker dragon! 🐉",
		soproMissao = "🔥 Blow gently! Step on BLOW in the green zone (%d/3)",
		soproCerto = "That's it! A small, round flame! 🔥 (%d/3)",
		soproForte = "Toc! Too strong, the little bread got hard 😅 Try again!",
		teoDica = "🐸 Téo: How do you blow when the soup is hot?",
		solOi = "Is there bread? 🐰",
		coletaMissao = "🧺 Get %s! (%d/4)",
		itemPegouProximo = "Got %s! 🧺 Now get %s (%d/4)",
		entregarRotulo = "DELIVER 🧺",
		itemPegou = "Got %s! 🧺 (%d/4)",
		entregarMissao = "🧺 Take everything to the table! 🍞",
		chaleiraVitoria = "🎉 Dragon-shaped bread! You did it! ⭐",
		brasaFinal = "Tomorrow, can we make frog-shaped bread? 🐸🍞",
		soprar = "BLOW 💨",
		acordar = "WAKE EMBER 🐉",
		nuvemMissao = "☁️ Step on the button to call Pompom! ✨",
		pompomOi = "Achoo! Sorry... my nose is itchy! ☁️",
		cheirosMissao = "🌸 What makes Pompom sneeze? Smell the 3 places! (%d/3)",
		cheiroPolen = "ACHOO! A giant pollen sneeze! 🌼💨",
		cheiroFolhas = "Achoo! A medium dry-leaf sneeze! 🍂",
		cheiroMorango = "Mmm, that smells good! No sneeze 🍓",
		teoDescoberta = "🐸 Téo: It's the yellow flower pollen!",
		nuvemColetaMissao = "🧺 Get %s to take care of Pompom! (%d/4)",
		nuvemEntregarMissao = "🧺 Take everything to Pompom! ☁️",
		nuvemVitoria = "🎉 A rainbow over the garden! You did it! ⭐",
		pompomFinal = "Achoo... of joy! 🌈",
		chamarPompom = "CALL POMPOM ☁️",
		nomePolen = "🌼 Pollen flowers", nomeFolhas = "🍂 Dry leaves", nomeMorango = "🍓 Strawberries",
		itemLenco = "the giant hanky", itemOculos = "the sunglasses", itemGuardaChuva = "the umbrella", itemMel = "the honey jar",
		nomeLenco = "🤧 Giant hanky", nomeOculos = "🕶️ Sunglasses", nomeGuardaChuva = "☂️ Umbrella", nomeMel = "🍯 Honey jar",
		itemFarinha = "the flour", itemGeleia = "the jam", itemPratos = "the plates", itemTravesseiro = "the pillow",
		nomeFarinha = "🌾 Flour", nomeGeleia = "🍓 Jam", nomePratos = "🍽️ Plates", nomeTravesseiro = "🛏️ Pillow",
		animais = { "Pati the duck", "Bento the rabbit", "Mimi the snail", "Lili the caterpillar", "The ant", "Nina and Téo" },
	},
}

local idiomaJogador = {} -- [jogador] = "pt" | "en"
local idiomaMundo = "pt" -- ultima selecao (textos compartilhados dinamicos)
local textosDinamicos = {} -- { rotulo, chave } ou { rotulo, animal = indice }

local function idiomaDe(jogador)
	return idiomaJogador[jogador] or "pt"
end

local function T(jogador, chave)
	return TEXTOS[idiomaDe(jogador)][chave]
end

-- Registra um rotulo compartilhado para exibir so o idioma selecionado
-- (idiomaMundo) e ser atualizado a cada troca de idioma.
local function registrarTexto(rotulo, chave)
	rotulo.Text = TEXTOS[idiomaMundo][chave]
	table.insert(textosDinamicos, { rotulo = rotulo, chave = chave })
end

local atualizarPlacarAventuras -- definido na secao do hub (placar + trofeu)

local function atualizarTextosDinamicos()
	for _, item in ipairs(textosDinamicos) do
		if item.animal then
			item.rotulo.Text = TEXTOS[idiomaMundo].animais[item.animal]
		else
			item.rotulo.Text = TEXTOS[idiomaMundo][item.chave]
		end
	end
	if atualizarPlacarAventuras then
		atualizarPlacarAventuras()
	end
end

-- Aventuras concluidas POR JOGADOR; a placa do hub (e o trofeu) refletem
-- o ultimo jogador ativo: quem selecionou o idioma ou concluiu algo.
local aventurasConcluidas = {} -- [jogador] = { museu=bool, chaleira=bool, nuvem=bool }
local trofeuCelebrado = {} -- [jogador] = true (confetes/HUD uma vez por jogador)
local jogadorDoPlacar -- jogador cujo progresso a placa esta mostrando
-- Aventuras que ja da para concluir (trofeu exige todas estas).
local AVENTURAS_CONCLUIVEIS = { "museu", "chaleira", "nuvem", "semente", "biblioteca", "baile" }
local marcarAventuraConcluida -- definido na secao do hub

-- Botoes de acao acionaveis por PULO: pular e pousar em cima de um
-- botao/tapete dispara a mesma acao do Touched (antes, quem ja estava
-- em cima precisava sair e voltar). Cada area registra seus botoes
-- com registrarBotaoPulo(parte, raio, acao), onde acao recebe um
-- "toque" (tabela com Parent = personagem), igual ao handler Touched.
-- Parado em cima nao repete: so o pouso (Landed) dispara, e as acoes
-- ja tem suas guardas/debounces contra disparo duplo com o Touched.
local botoesPulo = {} -- { parte, raio, acao }
local function registrarBotaoPulo(parteBotao, raio, acao)
	table.insert(botoesPulo, { parte = parteBotao, raio = raio, acao = acao })
end
local function vigiarPouso(jogador, personagem)
	local humanoide = personagem:WaitForChild("Humanoid", 10)
	if not humanoide then
		return
	end
	humanoide.StateChanged:Connect(function(_, novoEstado)
		if novoEstado ~= Enum.HumanoidStateType.Landed then
			return
		end
		local raiz = personagem:FindFirstChild("HumanoidRootPart")
		if not raiz then
			return
		end
		-- Botao mais proximo sob os pes de quem pousou
		local melhor, melhorDist = nil, math.huge
		for _, botao in ipairs(botoesPulo) do
			if botao.parte.Parent then
				local dx = raiz.Position.X - botao.parte.Position.X
				local dz = raiz.Position.Z - botao.parte.Position.Z
				local dy = raiz.Position.Y - botao.parte.Position.Y
				local dist2 = dx * dx + dz * dz
				if dist2 <= botao.raio * botao.raio and dy > -3 and dy < 9
					and dist2 < melhorDist then
					melhor, melhorDist = botao, dist2
				end
			end
		end
		if melhor then
			melhor.acao({ Parent = personagem })
		end
	end)
end
local function vigiarJogadorPulo(jogador)
	jogador.CharacterAdded:Connect(function(personagem)
		vigiarPouso(jogador, personagem)
	end)
	if jogador.Character then
		vigiarPouso(jogador, jogador.Character)
	end
end
Players.PlayerAdded:Connect(vigiarJogadorPulo)
for _, jogador in ipairs(Players:GetPlayers()) do
	vigiarJogadorPulo(jogador)
end

-- Cenario ---------------------------------------------------------------

local antigo = workspace:FindFirstChild("MuseuDasPegadas")
if antigo then
	antigo:Destroy()
end

-- Remove QUALQUER SpawnLocation pre-existente (ex.: o padrao da
-- baseplate, no meio do mapa): o unico spawn do jogo e o do hub,
-- criado abaixo. Sem isso o Roblox pode nascer o jogador no meio.
for _, descendente in ipairs(workspace:GetDescendants()) do
	if descendente:IsA("SpawnLocation") then
		descendente:Destroy()
	end
end

local mundo = Instance.new("Folder")
mundo.Name = "MuseuDasPegadas"
mundo.Parent = workspace

-- Areas do mundo: cada aventura vive longe das outras no mesmo mapa.
-- deslocamentoAtual e somado em parte() durante a construcao de cada
-- area (em tempo de jogo volta a zero, entao confetes/fogo usam
-- posicoes reais do jogador).
local OFFSET_MUSEU = Vector3.new(1200, 0, 0)
local OFFSET_NUVEM = Vector3.new(-1200, 0, 0)
local OFFSET_CHALEIRA = Vector3.new(0, 0, 1200)
local OFFSET_SEMENTE = Vector3.new(0, 0, -1200)
local OFFSET_BIBLIOTECA = Vector3.new(1200, 0, 1200)
local OFFSET_BAILE = Vector3.new(-1200, 0, 1200)
local deslocamentoAtual = Vector3.zero
local garantirProgresso -- definido na secao do HUD, usado pelos portais
local progresso -- idem (usado pela placa de idiomas)

local function parte(nome, tamanho, posicao, cor, pai)
	local p = Instance.new("Part")
	p.Name = nome
	p.Size = tamanho
	p.Position = posicao + deslocamentoAtual
	p.Anchored = true
	p.Color = cor
	p.Material = Enum.Material.SmoothPlastic
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	-- 5o argumento pode ser a forma (Enum.PartType) ou o pai (Instance);
	-- confundir os dois quebrava o script com erro de Parent (v18)
	if typeof(pai) == "EnumItem" then
		p.Shape = pai
		p.Parent = mundo
	else
		p.Parent = pai or mundo
	end
	return p
end


-- Placas e portais -------------------------------------------------------

local function placaComTexto(posicao, tamanho, chave, corFundo, corTexto)
	local placa = parte("Placa", tamanho, posicao, corFundo)
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.Parent = placa
	local rotulo = Instance.new("TextLabel")
	rotulo.Size = UDim2.fromScale(0.94, 0.9)
	rotulo.Position = UDim2.fromScale(0.03, 0.05)
	rotulo.BackgroundTransparency = 1
	registrarTexto(rotulo, chave)
	rotulo.Font = Enum.Font.FredokaOne
	rotulo.TextScaled = true
	rotulo.TextWrapped = true
	rotulo.LineHeight = 1.15
	rotulo.TextColor3 = corTexto
	rotulo.TextStrokeTransparency = 0.55
	rotulo.Parent = gui
	return placa
end

local ultimoTeleporte = {} -- [jogador] = instante (debounce anti-ricochete)

-- Portal: arco colorido com painel neon brilhante; tocar teleporta.
-- posicao/destino em coordenadas do mundo (deslocamento deve ser zero).
local function criarPortal(posicao, cor, chavePlaca, destino, olharPara, chaveRotulo, rotacaoGraus)
	-- rotacaoGraus (opcional): gira o arco em Y; 90 deixa o portal de
	-- frente para quem olha ao longo do eixo X (ex.: junto a cerca lateral)
	local rot = math.rad(rotacaoGraus or 0)
	local cosR, sinR = math.cos(rot), math.sin(rot)
	local function girar(v)
		return Vector3.new(v.X * cosR + v.Z * sinR, v.Y, -v.X * sinR + v.Z * cosR)
	end
	local grupo = {}
	for _, lado in ipairs({ -1, 1 }) do
		local pilar = parte("PortalPilar", Vector3.new(1.2, 9, 1.2), posicao + girar(Vector3.new(lado * 3.4, 4.5, 0)), cor)
		table.insert(grupo, pilar)
		local bola = parte("PortalBola", Vector3.new(1.8, 1.8, 1.8), posicao + girar(Vector3.new(lado * 3.4, 9.4, 0)), cor)
		bola.Shape = Enum.PartType.Ball
		bola.CanCollide = false
	end
	local viga = parte("PortalViga", Vector3.new(8.6, 1.2, 1.2), posicao + Vector3.new(0, 8.8, 0), cor)
	viga.CFrame = CFrame.new(viga.Position) * CFrame.Angles(0, rot, 0)
	local painel = parte("PortalPainel", Vector3.new(5.8, 8.2, 0.4), posicao + Vector3.new(0, 4.1, 0), cor)
	painel.CFrame = CFrame.new(painel.Position) * CFrame.Angles(0, rot, 0)
	painel.Material = Enum.Material.Neon
	painel.Transparency = 0.45
	painel.CanCollide = false
	local brilho = Instance.new("ParticleEmitter")
	brilho.Rate = 14
	brilho.Lifetime = NumberRange.new(0.8, 1.6)
	brilho.Speed = NumberRange.new(1, 2.5)
	brilho.Size = NumberSequence.new(0.35)
	brilho.Color = ColorSequence.new(cor)
	brilho.Parent = painel
	local bb = Instance.new("BillboardGui")
	bb.Size = UDim2.new(0, 210, 0, 36)
	-- Bem acima do arco (topo ~10.3): painel em y=4.1 + 8.4 = 12.5
	bb.StudsOffset = Vector3.new(0, 8.4, 0)
	bb.AlwaysOnTop = true
	bb.MaxDistance = 120
	bb.Parent = painel
	local nomePortal = Instance.new("TextLabel")
	nomePortal.Size = UDim2.fromScale(1, 1)
	nomePortal.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
	nomePortal.BackgroundTransparency = 0.25
	nomePortal.Font = Enum.Font.FredokaOne
	nomePortal.TextScaled = true
	nomePortal.TextColor3 = Color3.new(1, 1, 1)
	nomePortal.TextStrokeTransparency = 0
	registrarTexto(nomePortal, chavePlaca)
	nomePortal.Parent = bb

	painel.Touched:Connect(function(toque)
		local personagem = toque.Parent
		local jogador = personagem and Players:GetPlayerFromCharacter(personagem)
		local raiz = personagem and personagem:FindFirstChild("HumanoidRootPart")
		if not jogador or not raiz then
			return
		end
		local agora = os.clock()
		if ultimoTeleporte[jogador] and agora - ultimoTeleporte[jogador] < 2 then
			return
		end
		ultimoTeleporte[jogador] = agora
		raiz.CFrame = CFrame.lookAt(destino, destino + olharPara)
		raiz.AssemblyLinearVelocity = Vector3.zero
		if chaveRotulo and garantirProgresso then
			local dados = garantirProgresso(jogador)
			if chaveRotulo == "CONTADOR" then
				dados.rotulo.Text = string.format(T(jogador, "contador"), dados.total)
			else
				dados.rotulo.Text = T(jogador, chaveRotulo)
			end
		end
	end)
	return grupo
end


-- HUB: quintal central com casinha e os seis portais ---------------------

parte("ChaoHub", Vector3.new(200, 1, 240), Vector3.new(0, -0.45, 0), Color3.fromRGB(125, 205, 115))

-- Casinha fofa ao fundo
do
	local parede = Color3.fromRGB(255, 240, 210)
	local telha = Color3.fromRGB(215, 95, 80)
	parte("CasaParede", Vector3.new(26, 13, 18), Vector3.new(0, 6.5, 88), parede)
	-- Telhado: duas aguas inclinadas
	for _, lado in ipairs({ -1, 1 }) do
		local agua = parte("CasaTelhado", Vector3.new(17, 0.8, 21), Vector3.new(lado * 6.8, 15.6, 88), telha)
		agua.CFrame = CFrame.new(lado * 6.8, 15.6, 88) * CFrame.Angles(0, 0, math.rad(lado * -32))
	end
	parte("CasaChamine", Vector3.new(2.4, 5, 2.4), Vector3.new(8, 17.5, 90), Color3.fromRGB(170, 110, 90))
	parte("CasaPorta", Vector3.new(4.6, 8, 0.5), Vector3.new(0, 4, 78.8), Color3.fromRGB(140, 95, 55))
	local macaneta = parte("CasaMacaneta", Vector3.new(0.6, 0.6, 0.6), Vector3.new(1.6, 4, 78.4), Color3.fromRGB(255, 215, 60))
	macaneta.Shape = Enum.PartType.Ball
	for _, lado in ipairs({ -1, 1 }) do
		local janela = parte("CasaJanela", Vector3.new(4.4, 4.4, 0.4), Vector3.new(lado * 8, 7.5, 78.9), Color3.fromRGB(170, 225, 255))
		janela.Material = Enum.Material.Glass
		janela.Transparency = 0.2
		parte("CasaJanelaCruzV", Vector3.new(0.35, 4.4, 0.45), Vector3.new(lado * 8, 7.5, 78.85), Color3.fromRGB(140, 95, 55))
		parte("CasaJanelaCruzH", Vector3.new(4.4, 0.35, 0.45), Vector3.new(lado * 8, 7.5, 78.85), Color3.fromRGB(140, 95, 55))
	end
end

-- Placa principal do hub: bem ALTA, acima do telhado/chamine da
-- casinha (~20 studs), totalmente visivel de quem spawna.
placaComTexto(Vector3.new(0, 24, 70), Vector3.new(46, 10, 1),
	"placaHub",
	Color3.fromRGB(105, 68, 38), Color3.fromRGB(255, 248, 220))
parte("PlacaHubPosteEsq", Vector3.new(1.4, 25, 1.4), Vector3.new(-19, 12.5, 70), Color3.fromRGB(85, 55, 32))
parte("PlacaHubPosteDir", Vector3.new(1.4, 25, 1.4), Vector3.new(19, 12.5, 70), Color3.fromRGB(85, 55, 32))

-- Nascimento do jogador (no hub)
local spawn = Instance.new("SpawnLocation")
spawn.Name = "EntradaHub"
spawn.Size = Vector3.new(8, 1, 8)
spawn.CFrame = CFrame.lookAt(Vector3.new(0, 0.5, -108), Vector3.new(0, 0.5, -88))
spawn.Anchored = true
spawn.Neutral = true
spawn.Color = Color3.fromRGB(240, 225, 180)
spawn.Material = Enum.Material.SmoothPlastic
spawn.Parent = mundo

-- Garantia extra: todo nascimento/respawn comeca na entrada do hub,
-- olhando para dentro (Nina/Téo, portais e casinha a frente), mesmo
-- que o personagem tenha nascido antes deste script rodar.
local function posicionarNaEntrada(personagem)
	local raiz = personagem:WaitForChild("HumanoidRootPart", 10)
	if raiz then
		raiz.CFrame = CFrame.lookAt(Vector3.new(0, 3, -108), Vector3.new(0, 3, -88))
		raiz.AssemblyLinearVelocity = Vector3.zero
	end
end
local function ligarNascimento(jogador)
	jogador.CharacterAdded:Connect(function(personagem)
		task.spawn(posicionarNaEntrada, personagem)
	end)
	if jogador.Character then
		task.spawn(posicionarNaEntrada, jogador.Character)
	end
end
Players.PlayerAdded:Connect(ligarNascimento)
for _, jogador in ipairs(Players:GetPlayers()) do
	ligarNascimento(jogador)
end

-- Cerca simples do hub (com abertura atras do spawn)
do
	local corCerca = Color3.fromRGB(140, 95, 55)
	local corPoste = Color3.fromRGB(110, 75, 45)
	local function cercaHub(x1, z1, x2, z2)
		local dx, dz = x2 - x1, z2 - z1
		local comprimento = math.sqrt(dx * dx + dz * dz)
		local meio = Vector3.new((x1 + x2) / 2, 0, (z1 + z2) / 2)
		local yaw = math.atan2(dx, dz)
		for _, altura in ipairs({ 1.2, 2.4 }) do
			local travessa = parte("CercaHub", Vector3.new(0.35, 0.5, comprimento), meio + Vector3.new(0, altura, 0), corCerca)
			travessa.CFrame = CFrame.new(meio + Vector3.new(0, altura, 0)) * CFrame.Angles(0, yaw, 0)
		end
		local postes = math.max(2, math.floor(comprimento / 7) + 1)
		for i = 0, postes - 1 do
			local t = i / (postes - 1)
			parte("CercaHubPoste", Vector3.new(0.6, 3.2, 0.6), Vector3.new(x1 + dx * t, 1.6, z1 + dz * t), corPoste)
		end
	end
	cercaHub(-95, -115, -8, -115)
	cercaHub(8, -115, 95, -115)
	cercaHub(-95, -115, -95, 115)
	cercaHub(95, -115, 95, 115)
	cercaHub(-95, 115, 95, 115)
end

-- Estradas de pedrinhas: entrada -> praca central -> cada portal/casa.
-- O eixo central (x=0) fica livre: nenhum portal na frente da casinha
-- nem da placa "Mundo da Nina e do Teo".
local PRACA = Vector3.new(0, 0, -30)
local function estradaHub(de, para)
	local delta = para - de
	local comprimento = math.sqrt(delta.X * delta.X + delta.Z * delta.Z)
	local passos = math.max(1, math.floor(comprimento / 3.1))
	-- perpendicular no plano XZ, para a curvinha das pedras
	local perp = Vector3.new(-delta.Z / comprimento, 0, delta.X / comprimento)
	for i = 0, passos do
		local t = i / passos
		local pos = de + delta * t + perp * (math.sin(i * 0.7) * 1.1)
		local pedra = parte("PedrinhaHub", Vector3.new(0.35, 3, 3),
			Vector3.new(pos.X, 0.2, pos.Z), Color3.fromRGB(205, 195, 175))
		pedra.Shape = Enum.PartType.Cylinder
		pedra.CFrame = CFrame.new(pedra.Position) * CFrame.Angles(0, 0, math.rad(90))
		pedra.CanCollide = false
	end
end
-- Praca central redonda onde as estradas se encontram
do
	local praca = parte("PracaHub", Vector3.new(0.35, 22, 22),
		Vector3.new(PRACA.X, 0.12, PRACA.Z), Color3.fromRGB(225, 210, 180))
	praca.Shape = Enum.PartType.Cylinder
	praca.CFrame = CFrame.new(praca.Position) * CFrame.Angles(0, 0, math.rad(90))
	praca.CanCollide = false
	local anel = parte("PracaHubAnel", Vector3.new(0.3, 24, 24),
		Vector3.new(PRACA.X, 0.06, PRACA.Z), Color3.fromRGB(190, 170, 140))
	anel.Shape = Enum.PartType.Cylinder
	anel.CFrame = CFrame.new(anel.Position) * CFrame.Angles(0, 0, math.rad(90))
	anel.CanCollide = false
end
estradaHub(Vector3.new(0, 0, -101), PRACA) -- entrada -> praca
estradaHub(PRACA, Vector3.new(-61, 0, -9)) -- praca -> portal da Nuvem
estradaHub(PRACA, Vector3.new(-36, 0, 39)) -- praca -> portal do Museu
estradaHub(PRACA, Vector3.new(57, 0, 12)) -- praca -> portal da Chaleira
estradaHub(PRACA, Vector3.new(0, 0, 66)) -- praca -> casinha/placa
estradaHub(PRACA, Vector3.new(61, 0, -52)) -- praca -> portal da Semente
estradaHub(PRACA, Vector3.new(-59, 0, -58)) -- praca -> portal da Biblioteca
estradaHub(PRACA, Vector3.new(40, 0, 50)) -- praca -> portal do Baile

-- Portaozinho de entrada (atras do spawn, na cerca)
for _, lado in ipairs({ -1, 1 }) do
	parte("PortaoPoste", Vector3.new(1, 6, 1), Vector3.new(lado * 8, 3, -115), Color3.fromRGB(110, 75, 45))
	local bolaPortao = parte("PortaoBola", Vector3.new(1.4, 1.4, 1.4), Vector3.new(lado * 8, 6.4, -115), Color3.fromRGB(255, 180, 90))
	bolaPortao.Shape = Enum.PartType.Ball
end
parte("PortaoViga", Vector3.new(17, 1, 1), Vector3.new(0, 5.8, -115), Color3.fromRGB(140, 95, 55))

-- Decoracao do hub: arvores, flores e lagoa nas laterais/fundo
do
	local posicoesArvores = {
		{ -80, -80 }, { 80, -80 }, { -84, -30 }, { 84, -30 }, { -80, 30 }, { 80, 30 },
		{ -70, 80 }, { 70, 80 }, { -40, 100 }, { 40, 100 }, { -84, 70 }, { 84, 70 },
	}
	for _, pos in ipairs(posicoesArvores) do
		local tronco = parte("ArvoreHubTronco", Vector3.new(7, 1.6, 1.6), Vector3.new(pos[1], 3.5, pos[2]), Color3.fromRGB(120, 85, 50))
		tronco.Shape = Enum.PartType.Cylinder
		tronco.CFrame = CFrame.new(tronco.Position) * CFrame.Angles(0, 0, math.rad(90))
		local copa = parte("ArvoreHubCopa", Vector3.new(9, 9, 9), Vector3.new(pos[1], 10, pos[2]), Color3.fromRGB(80, 175, 85))
		copa.Shape = Enum.PartType.Ball
		local copa2 = parte("ArvoreHubCopa", Vector3.new(6.5, 6.5, 6.5), Vector3.new(pos[1] + 3, 13, pos[2]), Color3.fromRGB(100, 195, 100))
		copa2.Shape = Enum.PartType.Ball
	end
	local coresFloresHub = {
		Color3.fromRGB(255, 130, 170), Color3.fromRGB(255, 215, 80),
		Color3.fromRGB(190, 150, 255), Color3.fromRGB(255, 160, 110),
	}
	for i = 1, 36 do
		local lado = (i % 2 == 0) and 1 or -1
		local x = lado * (18 + (i * 37) % 62)
		local z = -100 + (i * 53) % 200
		if math.abs(x) > 14 then
			local flor = parte("FlorHub", Vector3.new(0.9, 0.9, 0.9), Vector3.new(x, 0.8, z), coresFloresHub[(i - 1) % #coresFloresHub + 1])
			flor.Shape = Enum.PartType.Ball
			flor.CanCollide = false
		end
	end
	local lagoa = parte("LagoaHub", Vector3.new(0.4, 26, 20), Vector3.new(-62, 0.15, 52), Color3.fromRGB(120, 200, 245))
	lagoa.Shape = Enum.PartType.Cylinder
	lagoa.CFrame = CFrame.new(lagoa.Position) * CFrame.Angles(0, 0, math.rad(90))
	lagoa.CanCollide = false
	lagoa.Transparency = 0.15
end

-- Placar de aventuras + trofeu -----------------------------------------
-- Placa ao lado da casinha, de frente para quem chega pela estrada:
-- lista os 6 portais com check verde (concluido) ou circulo (pendente).
-- Mostra o progresso do ultimo jogador ativo (jogadorDoPlacar), no
-- idioma selecionado. Ao concluir todas as aventuras conclutiveis,
-- um trofeu dourado aparece na praca central com confetes + HUD.
do
	local Debris = game:GetService("Debris")
	-- Ao lado da casinha (casa em x=-13..13, z=79..97; placa principal
	-- em z=70): afastado dos portais e das estradas, sem obstruir a
	-- casa nem a placa principal, visivel de quem vem pela estrada.
	local centroPlacar = Vector3.new(34, 0, 84)
	local placa = parte("PlacarAventuras", Vector3.new(27, 21, 1),
		centroPlacar + Vector3.new(0, 12, 0), Color3.fromRGB(105, 68, 38))
	for _, lado in ipairs({ -1, 1 }) do
		parte("PlacarPoste", Vector3.new(1.2, 23, 1.2),
			centroPlacar + Vector3.new(lado * 11, 11.5, 0), Color3.fromRGB(85, 55, 32))
	end
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.Parent = placa
	local function rotuloPlacar(posY, altura)
		local rotulo = Instance.new("TextLabel")
		rotulo.Size = UDim2.fromScale(0.94, altura)
		rotulo.Position = UDim2.fromScale(0.03, posY)
		rotulo.BackgroundTransparency = 1
		rotulo.Font = Enum.Font.FredokaOne
		rotulo.TextScaled = true
		rotulo.TextWrapped = true
		rotulo.TextColor3 = Color3.fromRGB(255, 248, 220)
		rotulo.TextStrokeTransparency = 0.55
		rotulo.Parent = gui
		return rotulo
	end
	local tituloPlacar = rotuloPlacar(0.02, 0.13)
	local linhasPlacar = {}
	for i, chave in ipairs({ "museu", "chaleira", "nuvem", "semente", "biblioteca", "baile" }) do
		linhasPlacar[chave] = rotuloPlacar(0.17 + (i - 1) * 0.135, 0.125)
	end

	-- Trofeu dourado na praca central (comeca escondido)
	local trofeuPecas = {}
	local ouro = Color3.fromRGB(255, 200, 40)
	local ouroEscuro = Color3.fromRGB(215, 155, 25)
	local function pecaTrofeu(nome, tamanho, posicao, cor, forma)
		local p = parte(nome, tamanho, PRACA + posicao, cor, forma)
		p.Material = Enum.Material.Metal
		p.CanCollide = false
		p.Transparency = 1
		table.insert(trofeuPecas, p)
		return p
	end
	-- Pedestal de pedra + base, haste e taca do trofeu
	local pedestal = parte("TrofeuPedestal", Vector3.new(1.6, 7, 7),
		PRACA + Vector3.new(0, 0.8, 0), Color3.fromRGB(170, 160, 145), Enum.PartType.Cylinder)
	pedestal.CFrame = CFrame.new(pedestal.Position) * CFrame.Angles(0, 0, math.rad(90))
	pedestal.CanCollide = false
	pedestal.Transparency = 1
	table.insert(trofeuPecas, pedestal)
	pecaTrofeu("TrofeuBase", Vector3.new(4.6, 1, 4.6), Vector3.new(0, 2.1, 0), ouroEscuro)
	pecaTrofeu("TrofeuHaste", Vector3.new(1.3, 2.4, 1.3), Vector3.new(0, 3.8, 0), ouro, Enum.PartType.Cylinder)
	local taca = pecaTrofeu("TrofeuTaca", Vector3.new(6.4, 5.2, 6.4), Vector3.new(0, 7.4, 0), ouro, Enum.PartType.Ball)
	for _, lado in ipairs({ -1, 1 }) do
		-- Alcas: arcos de bolinhas douradas dos lados da taca
		for i = 0, 4 do
			local angulo = math.rad(-70 + i * 35)
			pecaTrofeu("TrofeuAlca", Vector3.new(1.1, 1.1, 1.1),
				Vector3.new(lado * (3.1 + math.cos(angulo) * 1.5), 7.4 + math.sin(angulo) * 2.1, 0),
				ouroEscuro, Enum.PartType.Ball)
		end
	end
	local brilhoTrofeu = Instance.new("ParticleEmitter")
	brilhoTrofeu.Rate = 18
	brilhoTrofeu.Lifetime = NumberRange.new(0.8, 1.6)
	brilhoTrofeu.Speed = NumberRange.new(1, 2.5)
	brilhoTrofeu.Size = NumberSequence.new(0.4)
	brilhoTrofeu.Color = ColorSequence.new(ouro)
	brilhoTrofeu.Enabled = false
	brilhoTrofeu.Parent = taca
	local bbTrofeu = Instance.new("BillboardGui")
	bbTrofeu.Size = UDim2.new(0, 90, 0, 90)
	bbTrofeu.StudsOffset = Vector3.new(0, 4.6, 0)
	bbTrofeu.AlwaysOnTop = true
	bbTrofeu.MaxDistance = 90
	bbTrofeu.Enabled = false
	bbTrofeu.Parent = taca
	local rotuloTrofeu = Instance.new("TextLabel")
	rotuloTrofeu.Size = UDim2.fromScale(1, 1)
	rotuloTrofeu.BackgroundTransparency = 1
	rotuloTrofeu.Font = Enum.Font.FredokaOne
	rotuloTrofeu.TextScaled = true
	rotuloTrofeu.Text = "🏆"
	rotuloTrofeu.Parent = bbTrofeu

	local function todasConcluidas(jogador)
		local feitas = jogador and aventurasConcluidas[jogador]
		if not feitas then
			return false
		end
		for _, chave in ipairs(AVENTURAS_CONCLUIVEIS) do
			if not feitas[chave] then
				return false
			end
		end
		return true
	end

	atualizarPlacarAventuras = function()
		tituloPlacar.Text = TEXTOS[idiomaMundo].placarTitulo
		local feitas = jogadorDoPlacar and aventurasConcluidas[jogadorDoPlacar]
		for chave, rotulo in pairs(linhasPlacar) do
			if feitas and feitas[chave] then
				rotulo.Text = "✓ " .. TEXTOS[idiomaMundo][chave]
				rotulo.TextColor3 = Color3.fromRGB(120, 255, 140)
			else
				rotulo.Text = "○ " .. TEXTOS[idiomaMundo][chave]
				rotulo.TextColor3 = Color3.fromRGB(255, 248, 220)
			end
		end
		local mostrar = todasConcluidas(jogadorDoPlacar)
		for _, p in ipairs(trofeuPecas) do
			p.Transparency = mostrar and 0 or 1
		end
		brilhoTrofeu.Enabled = mostrar
		bbTrofeu.Enabled = mostrar
	end

	local function confetesNoTrofeu()
		for _ = 1, 80 do
			local confete = parte("ConfeteTrofeu", Vector3.new(0.4, 0.4, 0.4),
				PRACA + Vector3.new(math.random(-9, 9), math.random(11, 19), math.random(-9, 9)),
				Color3.fromHSV(math.random(), 0.8, 1))
			confete.Anchored = false
			confete.CanCollide = false
			Debris:AddItem(confete, 4)
		end
	end

	marcarAventuraConcluida = function(jogador, chave)
		if not aventurasConcluidas[jogador] then
			aventurasConcluidas[jogador] = {}
		end
		local jaEstava = aventurasConcluidas[jogador][chave]
		aventurasConcluidas[jogador][chave] = true
		jogadorDoPlacar = jogador
		atualizarPlacarAventuras()
		if not jaEstava and todasConcluidas(jogador) and not trofeuCelebrado[jogador] then
			trofeuCelebrado[jogador] = true
			confetesNoTrofeu()
			-- HUD um pouquinho depois, para nao apagar a mensagem de
			-- vitoria da area que o jogador acabou de concluir
			task.delay(3, function()
				if garantirProgresso and jogador.Parent then
					garantirProgresso(jogador).rotulo.Text = T(jogador, "trofeuHud")
				end
			end)
		end
	end

	Players.PlayerAdded:Connect(function(jogador)
		if not jogadorDoPlacar then
			jogadorDoPlacar = jogador
			atualizarPlacarAventuras()
		end
	end)
	for _, jogador in ipairs(Players:GetPlayers()) do
		if not jogadorDoPlacar then
			jogadorDoPlacar = jogador
		end
	end
	atualizarPlacarAventuras()
end

-- Os seis portais das aventuras, todos fora do eixo central para nao
-- obstruir a vista da casinha e da placa de quem spawna.
criarPortal(Vector3.new(-66, 0, -6), Color3.fromRGB(140, 200, 255), "nuvem",
	OFFSET_NUVEM + Vector3.new(0, 3, -30), Vector3.new(0, 0, 1), "nuvemMissao")
criarPortal(Vector3.new(-40, 0, 44), Color3.fromRGB(255, 180, 90), "museu",
	OFFSET_MUSEU + Vector3.new(0, 3, -58), Vector3.new(0, 0, 1), "museuMissao")
criarPortal(Vector3.new(62, 0, 16), Color3.fromRGB(255, 130, 110), "chaleira",
	OFFSET_CHALEIRA + Vector3.new(0, 3, -30), Vector3.new(0, 0, 1), "chaleiraMissao")
criarPortal(Vector3.new(66, 0, -48), Color3.fromRGB(120, 215, 110), "semente",
	OFFSET_SEMENTE + Vector3.new(0, 3, -30), Vector3.new(0, 0, 1), "sementeMissao")
criarPortal(Vector3.new(-64, 0, -54), Color3.fromRGB(190, 150, 255), "biblioteca",
	OFFSET_BIBLIOTECA + Vector3.new(0, 3, -70), Vector3.new(0, 0, 1), "bibliotecaMissao")
criarPortal(Vector3.new(44, 0, 54), Color3.fromRGB(110, 130, 230), "baile",
	OFFSET_BAILE + Vector3.new(0, 3, -70), Vector3.new(0, 0, 1), "baileMissao")

-- Placa de selecao de idioma (bandeiras desenhadas em pecas) -------------
-- Logo apos o spawn, dos dois lados do caminho, antes da Nina e do Teo.
-- Tocar no painel ou pisar no tapete em frente seleciona o idioma.
do
	local ultimoIdioma = {} -- [jogador] = instante (debounce)

	local function selecionarIdioma(jogador, idioma)
		local agora = os.clock()
		if ultimoIdioma[jogador] and agora - ultimoIdioma[jogador] < 1 then
			return
		end
		ultimoIdioma[jogador] = agora
		idiomaJogador[jogador] = idioma
		idiomaMundo = idioma
		jogadorDoPlacar = jogador -- placar passa a mostrar este jogador
		atualizarTextosDinamicos()
		if garantirProgresso then
			local dados = garantirProgresso(jogador)
			dados.feedback = (dados.feedback or 0) + 1
			local meuFeedback = dados.feedback
			dados.rotulo.Text = T(jogador, "idiomaSelecionado")
			task.delay(2.5, function()
				if progresso[jogador] == dados and dados.feedback == meuFeedback then
					dados.rotulo.Text = T(jogador, "boasVindas")
				end
			end)
		end
	end

	local function painelIdioma(centroX, idioma, texto, corBase, desenharBandeira)
		-- Afastado do spawn (z=-108): painel 25 studs a frente, nas laterais,
		-- para nao poluir a tela de quem nasce. Frente voltada p/ o spawn (-Z).
		local cz = -83
		parte("IdiomaPoste", Vector3.new(0.8, 3.6, 0.8), Vector3.new(centroX, 1.8, cz + 0.4), Color3.fromRGB(110, 75, 45))
		local painel = parte("IdiomaPainel_" .. idioma, Vector3.new(9, 5.4, 0.6), Vector3.new(centroX, 6.2, cz), corBase)
		desenharBandeira(centroX, cz)
		-- Nome do idioma abaixo da bandeira, A FRENTE do poste (nada escondido)
		local placaNome = parte("IdiomaNome_" .. idioma, Vector3.new(9, 1.9, 0.5), Vector3.new(centroX, 2.6, cz - 0.55), Color3.fromRGB(150, 105, 65))
		local gui = Instance.new("SurfaceGui")
		gui.Face = Enum.NormalId.Front
		gui.Parent = placaNome
		local rotulo = Instance.new("TextLabel")
		rotulo.Size = UDim2.fromScale(1, 1)
		rotulo.BackgroundTransparency = 1
		rotulo.Font = Enum.Font.FredokaOne
		rotulo.TextScaled = true
		rotulo.TextColor3 = Color3.fromRGB(255, 248, 220)
		rotulo.Text = texto
		rotulo.Parent = gui
		-- Tapete pisavel em frente ao painel
		local tapete = parte("IdiomaTapete_" .. idioma, Vector3.new(7.5, 0.3, 4.5), Vector3.new(centroX, 0.22, cz - 4.8), corBase)
		tapete.CanCollide = false
		local function aoTocar(toque)
			local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
			if jogador then
				selecionarIdioma(jogador, idioma)
			end
		end
		painel.Touched:Connect(aoTocar)
		placaNome.Touched:Connect(aoTocar)
		tapete.Touched:Connect(aoTocar)
		registrarBotaoPulo(tapete, 4.5, aoTocar)
	end

	-- Brasil: verde, losango amarelo, circulo azul
	painelIdioma(-18, "pt", "🇧🇷 Português", Color3.fromRGB(0, 155, 60), function(cx, cz)
		local losango = parte("BandeiraBRLosango", Vector3.new(4.6, 4.6, 0.3), Vector3.new(cx, 6.2, cz - 0.45), Color3.fromRGB(255, 220, 0))
		losango.CFrame = CFrame.new(cx, 6.2, cz - 0.45) * CFrame.Angles(0, 0, math.rad(45))
		losango.CanCollide = false
		local circulo = parte("BandeiraBRCirculo", Vector3.new(0.3, 2.8, 2.8), Vector3.new(cx, 6.2, cz - 0.65), Color3.fromRGB(0, 40, 160))
		circulo.Shape = Enum.PartType.Cylinder
		circulo.CFrame = CFrame.new(cx, 6.2, cz - 0.65) * CFrame.Angles(0, math.rad(90), 0)
		circulo.CanCollide = false
	end)

	-- EUA: listras vermelhas/brancas + canto azul
	painelIdioma(18, "en", "🇺🇸 English", Color3.new(1, 1, 1), function(cx, cz)
		for i = 0, 6 do
			if i % 2 == 0 then
				local listra = parte("BandeiraUSListra", Vector3.new(9, 0.78, 0.3),
					Vector3.new(cx, 8.51 - i * 0.77, cz - 0.45), Color3.fromRGB(200, 30, 50))
				listra.CanCollide = false
			end
		end
		local canto = parte("BandeiraUSCanto", Vector3.new(3.9, 2.9, 0.35), Vector3.new(cx - 2.55, 7.45, cz - 0.55), Color3.fromRGB(30, 40, 130))
		canto.CanCollide = false
		for _, dx in ipairs({ -1.2, 0, 1.2 }) do
			for _, dy in ipairs({ -0.75, 0.15, 1.0 }) do
				local estrela = parte("BandeiraUSEstrela", Vector3.new(0.4, 0.4, 0.2),
					Vector3.new(cx - 2.55 + dx, 7.45 + dy, cz - 0.8), Color3.new(1, 1, 1))
				estrela.Shape = Enum.PartType.Ball
				estrela.CanCollide = false
			end
		end
	end)
end

-- A partir daqui, construcao da area do Museu (deslocada)
deslocamentoAtual = OFFSET_MUSEU

-- Chao do quintal-museu (v66: area bem maior, estacoes espalhadas)
parte("Chao", Vector3.new(275, 1, 205), Vector3.new(0, -0.45, 12), Color3.fromRGB(120, 200, 110))

-- Placa de entrada
local placa = parte("Placa", Vector3.new(22, 7, 1), Vector3.new(0, 7, -68), Color3.fromRGB(150, 105, 65))
parte("PosteEsq", Vector3.new(1, 8, 1), Vector3.new(-9, 4, -68), Color3.fromRGB(110, 75, 45))
parte("PosteDir", Vector3.new(1, 8, 1), Vector3.new(9, 4, -68), Color3.fromRGB(110, 75, 45))

local guiPlaca = Instance.new("SurfaceGui")
guiPlaca.Face = Enum.NormalId.Front
guiPlaca.Parent = placa
local textoPlaca = Instance.new("TextLabel")
textoPlaca.Size = UDim2.fromScale(1, 1)
textoPlaca.BackgroundTransparency = 1
registrarTexto(textoPlaca, "museuPlaca")
textoPlaca.Font = Enum.Font.FredokaOne
textoPlaca.TextScaled = true
textoPlaca.TextColor3 = Color3.fromRGB(255, 248, 220)
textoPlaca.Parent = guiPlaca

-- Tapete de chegada do museu (o nascimento e no hub)
local tapeteChegada = parte("ChegadaMuseu", Vector3.new(0.35, 9, 9), Vector3.new(0, 0.2, -58), Color3.fromRGB(240, 225, 180))
tapeteChegada.Shape = Enum.PartType.Cylinder
tapeteChegada.CFrame = CFrame.new(tapeteChegada.Position) * CFrame.Angles(0, 0, math.rad(90))
tapeteChegada.CanCollide = false

-- Portal de retorno ao hub (coordenadas do mundo: deslocamento zero)
deslocamentoAtual = Vector3.zero
criarPortal(OFFSET_MUSEU + Vector3.new(20, 0, -60), Color3.fromRGB(150, 220, 150), "voltar",
	Vector3.new(0, 3, -104), Vector3.new(0, 0, 1), "boasVindas")
deslocamentoAtual = OFFSET_MUSEU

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
		travessa.CFrame = CFrame.new(meio + Vector3.new(0, altura, 0) + deslocamentoAtual) * CFrame.Angles(0, yaw, 0)
	end
	local postes = math.max(2, math.floor(comprimento / 6) + 1)
	for i = 0, postes - 1 do
		local t = i / (postes - 1)
		parte("CercaPoste", Vector3.new(0.6, 3.2, 0.6), Vector3.new(x1 + dx * t, 1.6, z1 + dz * t), corMadeiraEscura)
	end
end

trechoCerca(-122, -72, -7, -72) -- frente, esquerda da entrada
trechoCerca(7, -72, 122, -72) -- frente, direita da entrada
trechoCerca(-122, -72, -122, 102) -- lateral esquerda
trechoCerca(122, -72, 122, 102) -- lateral direita
trechoCerca(-122, 102, 122, 102) -- fundo

-- Arvores nos cantos (tronco + copa)
local function arvore(x, z, escala)
	local tronco = parte("ArvoreTronco", Vector3.new(7 * escala, 1.6 * escala, 1.6 * escala), Vector3.new(x, 3.5 * escala, z), corMadeiraEscura)
	tronco.Shape = Enum.PartType.Cylinder
	tronco.CFrame = CFrame.new(Vector3.new(x, 3.5 * escala, z) + deslocamentoAtual) * CFrame.Angles(0, 0, math.rad(90))
	local copa = parte("ArvoreCopa", Vector3.new(9 * escala, 9 * escala, 9 * escala), Vector3.new(x, 10 * escala, z), Color3.fromRGB(70, 160, 80))
	copa.Shape = Enum.PartType.Ball
	copa.CanCollide = false
	local copa2 = parte("ArvoreCopa", Vector3.new(6 * escala, 6 * escala, 6 * escala), Vector3.new(x + 3 * escala, 8 * escala, z + 1), Color3.fromRGB(90, 180, 95))
	copa2.Shape = Enum.PartType.Ball
	copa2.CanCollide = false
end

-- Arvores so nos cantos/fundo, longe das estacoes
arvore(-110, 90, 1.2)
arvore(110, 92, 1.1)
arvore(-112, -58, 1)
arvore(112, -34, 1.15)
arvore(-112, 28, 0.95)
arvore(112, 30, 1)
arvore(-38, 93, 0.9)
arvore(38, 93, 1)

-- Lagoa da Pati num canto
local lagoa = parte("Lagoa", Vector3.new(0.4, 19, 19), Vector3.new(56, 0.25, -52), Color3.fromRGB(90, 180, 240))
lagoa.Shape = Enum.PartType.Cylinder
lagoa.CFrame = CFrame.new(Vector3.new(56, 0.25, -52) + deslocamentoAtual) * CFrame.Angles(0, 0, math.rad(90))
lagoa.CanCollide = false
lagoa.Material = Enum.Material.Glass
lagoa.Transparency = 0.25

-- Caminho de pedrinhas do spawn ate o semicirculo
for i = 0, 15 do
	local pedra = parte(
		"Pedrinha",
		Vector3.new(0.35, 2.8, 2.8),
		Vector3.new(math.sin(i * 0.7) * 3.2, 0.2, -55 + i * 2.6),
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
	{ -100, -66 }, { -70, -67 }, { -36, -66 }, { 36, -67 }, { 84, -66 }, { 108, -60 },
	{ -114, -24 }, { -114, 58 }, { 114, -6 }, { 114, 62 },
	{ -84, 94 }, { -8, 95 }, { 70, 94 }, { 104, 90 },
	{ -39, -34 }, { 39, -34 }, { -39, 29 }, { 39, 29 }, { -108, 29 }, { 108, 29 },
}
for i, pos in ipairs(posicoesFlores) do
	parte("FlorCaule", Vector3.new(0.18, 0.9, 0.18), Vector3.new(pos[1], 0.45, pos[2]), Color3.fromRGB(60, 150, 70)).CanCollide = false
	local flor = parte("Flor", Vector3.new(0.85, 0.85, 0.85), Vector3.new(pos[1], 1.1, pos[2]), coresFlores[(i - 1) % #coresFlores + 1])
	flor.Shape = Enum.PartType.Ball
	flor.CanCollide = false
end


-- Nina e Teo no HUB, recebendo quem chega (NPCs de pecas, acenando) -----
deslocamentoAtual = Vector3.zero

local acenando = {} -- { parte, pivo, deslocamento, fase }

local function billboardBoasVindas(alvo, chave, altura)
	local bb = Instance.new("BillboardGui")
	bb.Size = UDim2.new(0, 190, 0, 44)
	bb.StudsOffset = Vector3.new(0, altura, 0)
	bb.AlwaysOnTop = false
	bb.MaxDistance = 70
	bb.Parent = alvo
	local rotulo = Instance.new("TextLabel")
	rotulo.Size = UDim2.fromScale(1, 1)
	rotulo.BackgroundTransparency = 1
	rotulo.Font = Enum.Font.FredokaOne
	rotulo.TextScaled = true
	rotulo.TextColor3 = Color3.new(1, 1, 1)
	rotulo.TextStrokeTransparency = 0.35
	registrarTexto(rotulo, chave)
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
	local base = Vector3.new(-9, 0, -76)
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
	billboardBoasVindas(corpo, "ninaOi", 4.6)
end

-- Teo, o sapo (a direita de quem entra)
do
	local base = Vector3.new(9, 0, -76)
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
	billboardBoasVindas(corpo, "teoOi", 3.9)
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
	rotulo.RichText = true -- nota musical colorida na danca do Baile (v62)
	rotulo.TextColor3 = Color3.new(1, 1, 1)
	rotulo.Text = T(jogador, "boasVindas")
	rotulo.Parent = gui

	local canto = Instance.new("UICorner")
	canto.CornerRadius = UDim.new(0, 16)
	canto.Parent = rotulo

	gui.Parent = jogador:WaitForChild("PlayerGui")
	return rotulo
end

progresso = {} -- [jogador] = { encontradas = {[indice]=true}, total = n, rotulo = TextLabel }
local iniciarBoss -- definido mais abaixo, chamado ao completar as 6 pegadas

garantirProgresso = function(jogador)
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
	idiomaJogador[jogador] = nil
	aventurasConcluidas[jogador] = nil
	trofeuCelebrado[jogador] = nil
	if jogadorDoPlacar == jogador then
		jogadorDoPlacar = nil
		if atualizarPlacarAventuras then
			atualizarPlacarAventuras()
		end
	end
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

-- Estacoes de pegadas (v66: pegadas legiveis alto contraste, placas sem Neon, cortina de teatro) -------
deslocamentoAtual = OFFSET_MUSEU

local girando = {}
-- Guia visual: so a estacao da vez acende (pedestal, placas, botoes,
-- legenda e luz); encontradas e futuras ficam discretas.
local estacoesGuia = {}
local jogadorGuiaMuseu = nil
local function atualizarGuiaMuseu(jogador)
	if jogador then
		jogadorGuiaMuseu = jogador
	end
	local dados = jogadorGuiaMuseu and progresso and progresso[jogadorGuiaMuseu]
	local proxima = nil
	for i = 1, TOTAL do
		if not (dados and dados.encontradas[i]) then
			proxima = i
			break
		end
	end
	for indice, g in pairs(estacoesGuia) do
		local ativa = (indice == proxima)
		local achada = dados and dados.encontradas[indice]
		g.anel.Material = Enum.Material.SmoothPlastic
		g.anel.Transparency = ativa and 0.45 or (achada and 0.75 or 0.65)
		g.bb.Enabled = ativa
		g.luz.Enabled = ativa
		-- v65: qualquer estacao responde, em qualquer ordem; so a
		-- ja encontrada fica apagada. O destaque (anel/luz/legenda)
		-- marca a proxima sugerida, sem travar as outras.
		for _, placa in ipairs(g.placas) do
			placa.Material = Enum.Material.SmoothPlastic
			placa.Transparency = achada and 0.4 or 0
		end
		for _, botao in ipairs(g.botoes) do
			botao.Material = Enum.Material.SmoothPlastic
			botao.Transparency = achada and 0.45 or 0
		end
	end
end

-- Estrela final do Museu (padrao do Baile v59): fisica dourada grande
-- + luz + billboard, mostrada na vitoria sobre o dragao.
local ESTRELA_MUSEU_POS = Vector3.new(0, 22, 29)
local estrelaMuseu = parte("EstrelaMuseu", Vector3.new(1, 1, 1), ESTRELA_MUSEU_POS,
	Color3.fromRGB(255, 215, 60))
estrelaMuseu.CanCollide = false
estrelaMuseu.Transparency = 1
local luzEstrelaMuseu = Instance.new("PointLight")
luzEstrelaMuseu.Color = Color3.fromRGB(255, 215, 110)
luzEstrelaMuseu.Brightness = 2.2
luzEstrelaMuseu.Range = 42
luzEstrelaMuseu.Enabled = false
luzEstrelaMuseu.Parent = estrelaMuseu
local pecasEstrelaMuseu = {}
local centroEstrelaMuseu = parte("EstrelaMuseuCentro", Vector3.new(1.2, 5.2, 5.2),
	ESTRELA_MUSEU_POS, Color3.fromRGB(255, 205, 45), Enum.PartType.Cylinder)
centroEstrelaMuseu.CFrame = CFrame.new(centroEstrelaMuseu.Position) * CFrame.Angles(0, 0, math.rad(90))
centroEstrelaMuseu.CanCollide = false
centroEstrelaMuseu.Material = Enum.Material.Neon
centroEstrelaMuseu.Transparency = 1
table.insert(pecasEstrelaMuseu, centroEstrelaMuseu)
for i = 0, 4 do
	local angulo = math.rad(90 + i * 72)
	local ponta = parte("EstrelaMuseuPonta", Vector3.new(2.6, 7.5, 1.1),
		ESTRELA_MUSEU_POS + Vector3.new(math.cos(angulo) * 4.6, math.sin(angulo) * 4.6, 0),
		Color3.fromRGB(255, 205, 45))
	ponta.CFrame = CFrame.new(ponta.Position) * CFrame.Angles(0, 0, angulo - math.rad(90))
	ponta.CanCollide = false
	ponta.Material = Enum.Material.Neon
	ponta.Transparency = 1
	table.insert(pecasEstrelaMuseu, ponta)
end
local bbEstrelaMuseu = Instance.new("BillboardGui")
bbEstrelaMuseu.Size = UDim2.new(0, 230, 0, 230)
bbEstrelaMuseu.AlwaysOnTop = true
bbEstrelaMuseu.MaxDistance = 150
bbEstrelaMuseu.Enabled = false
bbEstrelaMuseu.Parent = estrelaMuseu
local rotuloEstrelaMuseu = Instance.new("TextLabel")
rotuloEstrelaMuseu.Size = UDim2.fromScale(1, 1)
rotuloEstrelaMuseu.BackgroundTransparency = 1
rotuloEstrelaMuseu.Font = Enum.Font.FredokaOne
rotuloEstrelaMuseu.TextScaled = true
rotuloEstrelaMuseu.Text = "⭐"
rotuloEstrelaMuseu.Parent = bbEstrelaMuseu
local function mostrarEstrelaMuseu(mostrar)
	estrelaMuseu.Transparency = mostrar and 0 or 1
	luzEstrelaMuseu.Enabled = mostrar
	bbEstrelaMuseu.Enabled = mostrar
	for _, peca in ipairs(pecasEstrelaMuseu) do
		peca.Transparency = mostrar and 0 or 1
	end
end

-- v66: grade 3x2 com muito respiro (centros a 78 studs, fileiras a
-- 58); cada estacao tem ~47 de largura (pegada a esquerda, cortina
-- no meio, opcoes na frente da cortina).
local POSICOES_ESTACOES = {
	Vector3.new(-78, 0, 0), -- Pati
	Vector3.new(0, 0, 0), -- Bento
	Vector3.new(78, 0, 0), -- Mimi
	Vector3.new(-78, 0, 58), -- Lili
	Vector3.new(0, 0, 58), -- Formiga
	Vector3.new(78, 0, 58), -- Nina e Teo
}
local EMOJIS_ANIMAIS = { "🦆", "🐰", "🐌", "🐛", "🐜", "🦫🐸" }
local revelacoesMuseu = {} -- [indice] = { cortinas, sombra, animal, revelado }

local function resetarEstacoesMuseu()
	for _, r in pairs(revelacoesMuseu) do
		r.revelado = false
		for _, c in ipairs(r.cortinas) do
			c.parte.Position = c.base
		end
		for _, p in ipairs(r.tecido) do
			p.Transparency = 0
		end
		for _, p in ipairs(r.sombra) do
			p.Transparency = 0
		end
		for _, item in ipairs(r.animal) do
			item.parte.Position = item.base
			item.parte.Transparency = 1
		end
	end
	mostrarEstrelaMuseu(false)
	atualizarGuiaMuseu()
end

for indice, estacao in ipairs(ESTACOES) do
	local centro = POSICOES_ESTACOES[indice]
	-- Todas de frente para a entrada (sul): dx negativo = esquerda de
	-- quem olha para a estacao, dz positivo = frente (lado do jogador).
	local direcao = Vector3.new(0, 0, -1)
	local lateral = Vector3.new(1, 0, 0)
	local yawEstacao = math.atan2(direcao.X, direcao.Z)
	local function local3(dx, altura, dz)
		return centro + lateral * dx + direcao * dz + Vector3.new(0, altura, 0)
	end
	local function pecaLocal(nome, tamanho, dx, altura, dz, cor, forma, giroY)
		local p = parte(nome, tamanho, local3(dx, altura, dz), cor)
		if forma then
			p.Shape = forma
		end
		p.CFrame = CFrame.new(local3(dx, altura, dz) + deslocamentoAtual)
			* CFrame.Angles(0, yawEstacao + (giroY or 0), 0)
		p.CanCollide = false
		return p
	end
	-- Disco plano deitado (pegada no pedestal) e disco em pe (placa/cortina)
	local function discoChao(nome, diametro, dx, altura, dz, cor)
		local p = parte(nome, Vector3.new(0.35, diametro, diametro), local3(dx, altura, dz), cor, Enum.PartType.Cylinder)
		p.CFrame = CFrame.new(local3(dx, altura, dz) + deslocamentoAtual)
			* CFrame.Angles(0, yawEstacao, math.rad(90))
		p.CanCollide = false
		return p
	end
	local function discoPe(nome, diametro, dx, altura, dz, cor)
		local p = parte(nome, Vector3.new(0.35, diametro, diametro), local3(dx, altura, dz), cor, Enum.PartType.Cylinder)
		p.CFrame = CFrame.new(local3(dx, altura, dz) + deslocamentoAtual)
			* CFrame.Angles(0, yawEstacao + math.rad(90), math.rad(90))
		p.CanCollide = false
		return p
	end

	-- Painel inclinado de museu (v65): a pegada fica NO TOPO de um
	-- painel claro inclinado para o jogador, visivel de frente e de
	-- cima (antes ficava plana atras das placas). Base larga embaixo
	-- e anel colorido no chao marcando a estacao.
	local INCLINACAO = math.rad(20)
	local PAINEL_ALTURA = 3.6
	local PAINEL_DZ = -0.5
	local DX_PEGADA = -17 -- painel da pegada a ESQUERDA da cortina
	local function posPainel(dx, dz, elevacao)
		elevacao = elevacao or 0.55
		return local3(dx + DX_PEGADA,
			PAINEL_ALTURA - dz * math.sin(INCLINACAO) + elevacao * math.cos(INCLINACAO),
			PAINEL_DZ + dz * math.cos(INCLINACAO) + elevacao * math.sin(INCLINACAO))
	end
	local basePedestal = pecaLocal("PedestalBase" .. indice, Vector3.new(14, 2.0, 9.5),
		DX_PEGADA, 1.0, -0.5, Color3.fromRGB(160, 120, 80))
	basePedestal.CanTouch = false
	local painelPegada = parte("PainelPegada" .. indice, Vector3.new(17.5, 0.7, 13.5),
		posPainel(0, 0, 0), Color3.fromRGB(252, 246, 228))
	painelPegada.CFrame = CFrame.new(posPainel(0, 0, 0) + deslocamentoAtual)
		* CFrame.Angles(0, yawEstacao, 0) * CFrame.Angles(INCLINACAO, 0, 0)
	painelPegada.CanCollide = false
	painelPegada.CanTouch = false
	-- Moldura colorida em volta do painel
	for _, lado in ipairs({ -1, 1 }) do
		local borda = parte("PainelBorda" .. indice, Vector3.new(0.9, 0.85, 13.5),
			posPainel(lado * 8.75, 0, 0.1), estacao.cor)
		borda.CFrame = CFrame.new(posPainel(lado * 8.75, 0, 0.1) + deslocamentoAtual)
			* CFrame.Angles(0, yawEstacao, 0) * CFrame.Angles(INCLINACAO, 0, 0)
		borda.CanCollide = false
		borda.CanTouch = false
		local borda2 = parte("PainelBorda" .. indice, Vector3.new(18.4, 0.85, 0.9),
			posPainel(0, lado * 6.75, 0.1), estacao.cor)
		borda2.CFrame = CFrame.new(posPainel(0, lado * 6.75, 0.1) + deslocamentoAtual)
			* CFrame.Angles(0, yawEstacao, 0) * CFrame.Angles(INCLINACAO, 0, 0)
		borda2.CanCollide = false
		borda2.CanTouch = false
	end
	local anel = parte("AnelEstacao" .. indice, Vector3.new(0.5, 50, 34),
		centro + Vector3.new(-3, 0.25, 0), estacao.cor, Enum.PartType.Cylinder)
	anel.CFrame = CFrame.new(anel.Position) * CFrame.Angles(0, 0, math.rad(90))
	anel.CanCollide = false
	anel.CanTouch = false

	-- PEGADA ENORME e simples sobre o painel inclinado claro (v65):
	-- forma classica almofada + dedos, distinta e obvia por animal.
	-- Discos/blocos planos grossos (nada de Ball achatada).
	local function pegadaDisco(d, dx, dz, cor, elevacao)
		local pos = posPainel(dx, dz, elevacao)
		local p = parte("PegadaGigante" .. indice, Vector3.new(0.55, d, d), pos, cor, Enum.PartType.Cylinder)
		p.CFrame = CFrame.new(pos + deslocamentoAtual)
			* CFrame.Angles(0, yawEstacao, 0) * CFrame.Angles(INCLINACAO, 0, 0)
			* CFrame.Angles(0, 0, math.rad(90))
		p.CanCollide = false
		p.CanTouch = false
		return p
	end
	local function pegadaBloco(larg, comp, dx, dz, cor, giro, elevacao)
		local pos = posPainel(dx, dz, elevacao)
		local p = parte("PegadaGigante" .. indice, Vector3.new(larg, 0.55, comp), pos, cor)
		p.CFrame = CFrame.new(pos + deslocamentoAtual)
			* CFrame.Angles(0, yawEstacao, 0) * CFrame.Angles(INCLINACAO, 0, 0)
			* CFrame.Angles(0, giro or 0, 0)
		p.CanCollide = false
		p.CanTouch = false
		return p
	end
	-- Almofada oval: fileira de discos com diametro afinando nas pontas
	local function pegadaOval(larg, comp, dx, dz, cor, giro, elevacao)
		giro = giro or 0
		local passos = 6
		for i = 0, passos do
			local t = i / passos
			local d = larg * (0.45 + 0.55 * math.sin(t * math.pi))
			local avanco = (t - 0.5) * (comp - larg * 0.6)
			pegadaDisco(d, dx + math.sin(giro) * avanco, dz + math.cos(giro) * avanco, cor, elevacao)
		end
	end
	if indice == 1 then
		-- Pati (v67): membrana CLARA e menor atras + 3 dedos LONGOS,
		-- escuros e bem separados por cima (antes virava mancha unica)
		local membrana = Color3.fromRGB(255, 185, 80)
		local laranja = Color3.fromRGB(195, 80, 5)
		for i = 0, 5 do -- leque da membrana, so ate o meio do painel
			local t = i / 5
			pegadaDisco(2.6 + t * 5.0, 0, -5.0 + t * 5.2, membrana, 0.45)
		end
		pegadaDisco(3.0, 0, -5.2, laranja, 0.9) -- calcanhar
		for _, giro in ipairs({ -0.66, 0, 0.66 }) do
			-- dedo longo afunilando: fileira de discos do calcanhar a ponta
			for i = 0, 6 do
				local t = i / 6
				local dist = 1.2 + t * 8.6
				pegadaDisco(2.15 - t * 0.85, math.sin(giro) * dist,
					-4.6 + math.cos(giro) * dist, laranja, 0.95)
			end
			-- unha/ponta do dedo
			pegadaDisco(1.5, math.sin(giro) * 10.2, -4.6 + math.cos(giro) * 10.2, laranja, 0.95)
		end
	elseif indice == 2 then
		-- Bento: dois pes compridos ovais enormes + dedos
		local marrom = Color3.fromRGB(105, 70, 45)
		for _, lado in ipairs({ -1, 1 }) do
			pegadaOval(3.3, 9.6, lado * 2.9, -0.4, marrom)
			for _, ddx in ipairs({ -1.25, 0, 1.25 }) do
				pegadaDisco(1.65, lado * 2.9 + ddx, 5.15, marrom, 0.9) -- dedos
			end
		end
	elseif indice == 3 then
		-- Mimi (v67): ESPIRAL bem definida da concha -- linha fina com
		-- respiro entre as voltas (antes os discos grossos viravam
		-- mancha rosa) + rastro ondulado embaixo
		local rosa = Color3.fromRGB(195, 55, 115)
		pegadaDisco(1.7, 0, 1.6, rosa, 0.9) -- centro da concha
		for i = 0, 52 do
			local t = i / 52
			local ang = t * math.pi * 5.2 -- 2,6 voltas
			local raio = 0.55 + t * 4.75
			pegadaDisco(1.15 + t * 0.55, math.cos(ang) * raio,
				1.6 + math.sin(ang) * raio * 0.82, rosa, 0.9)
		end
		for i = 0, 7 do -- rastro brilhante ondulado
			pegadaDisco(1.25, -4.6 + i * 1.3, -5.3 + math.sin(i * 1.1) * 0.55,
				Color3.fromRGB(70, 160, 170), 0.7)
		end
	elseif indice == 4 then
		-- Lili: fileira de bolas grandes em diagonal + cabeca com antenas
		local verde = Color3.fromRGB(35, 140, 55)
		for i = 0, 5 do
			pegadaDisco(3.3 - i * 0.14, -5.2 + i * 2.05, -3.6 + i * 1.42, verde)
		end
		pegadaDisco(3.9, 5.9, 4.3, verde) -- cabeca
		for _, lado in ipairs({ -1, 1 }) do
			pegadaBloco(0.6, 1.9, 5.9 + lado * 1.2, 5.85, verde, lado * 0.45)
			pegadaDisco(1.15, 5.9 + lado * 1.65, 6.45, verde)
		end
	elseif indice == 5 then
		-- Formiga (v67): pontinhos bem MENORES (ela e pequenininha!) --
		-- trilha de pegadinhas miudas em zigue-zague atravessando o
		-- painel, em grupos de 6 (as 6 patinhas), sem corpo gigante
		local marrom = Color3.fromRGB(85, 45, 25)
		for grupo = 0, 2 do
			local dzBase = -4.6 + grupo * 4.4
			local dxBase = (grupo % 2 == 0) and -2.4 or 2.4
			for i = 0, 2 do
				for _, lado in ipairs({ -1, 1 }) do
					pegadaDisco(0.95, dxBase + lado * (i == 1 and 1.75 or 1.25),
						dzBase + (i - 1) * 1.25 + lado * 0.3, marrom, 0.85)
				end
			end
		end
	else
		-- Nina + Teo: almofada redonda com 4 dedos / pe de sapo 3 dedos longos
		local marrom = Color3.fromRGB(105, 70, 45)
		pegadaOval(5.5, 6.9, -3.7, -1.1, marrom)
		for _, ddx in ipairs({ -2.15, -0.72, 0.72, 2.15 }) do
			pegadaDisco(1.95, -3.7 + ddx, 3.55, marrom, 0.9)
		end
		local verde = Color3.fromRGB(35, 140, 55)
		pegadaDisco(3.3, 4.1, -3.9, verde)
		for _, giro in ipairs({ -0.62, 0, 0.62 }) do
			pegadaBloco(1.35, 6.0, 4.1 + math.sin(giro) * 2.7, -0.7 + math.cos(giro) * 1.4, verde, giro)
			pegadaDisco(2.0, 4.1 + math.sin(giro) * 4.3, 1.5 + math.cos(giro) * 2.3, verde)
		end
	end
	-- Trilha de pegadinhas escuras na grama chegando ao pedestal (lado)
	for i = 0, 3 do
		local dzTrilha = 19 - i * 3.4
		local dxTrilha = DX_PEGADA + (i % 2) * 1.8 - 0.9
		local mini = discoChao("TrilhaPegada" .. indice, 2.0, dxTrilha, 0.6, dzTrilha,
			Color3.fromRGB(95, 65, 40))
		mini.Size = Vector3.new(0.3, 2.0, 2.0)
		for _, ddx in ipairs({ -0.85, 0, 0.85 }) do
			local dedinho = discoChao("TrilhaPegada" .. indice, 0.85, dxTrilha + ddx, 0.6,
				dzTrilha - 1.55, Color3.fromRGB(95, 65, 40))
			dedinho.Size = Vector3.new(0.3, 0.85, 0.85)
		end
	end

	-- Cortina de TEATRO vermelha atras do pedestal: dobras verticais,
	-- sancafa dourada no topo e barra dourada embaixo. No meio, um "?"
	-- dourado gigante (a sombra antiga era confusa e saiu na v64).
	local fundoCortina = -10.5
	local DX_CORTINA = 7 -- cortina NO MEIO da estacao (pegada a esquerda)
	-- Todo o tecido (paineis, dobras, barra, sancafa, franja) some por
	-- completo ao abrir: nada de pedacos vermelhos sobrando (v66).
	local tecidoCortina = {}
	local function registrarTecido(p)
		p.CanTouch = false
		table.insert(tecidoCortina, p)
		return p
	end
	for _, lado in ipairs({ -1, 1 }) do
		pecaLocal("CortinaPoste" .. indice, Vector3.new(0.8, 10.5, 0.8), DX_CORTINA + lado * 6.0, 5.25, fundoCortina, corMadeiraEscura)
		pecaLocal("CortinaPosteTopo" .. indice, Vector3.new(1.3, 1.3, 1.3), DX_CORTINA + lado * 6.0, 10.9, fundoCortina,
			Color3.fromRGB(240, 185, 60), Enum.PartType.Ball)
	end
	pecaLocal("CortinaViga" .. indice, Vector3.new(13.2, 0.9, 0.9), DX_CORTINA, 10.6, fundoCortina, corMadeiraEscura)
	local cortinas = {}
	for _, lado in ipairs({ -1, 1 }) do
		local painel = registrarTecido(pecaLocal("Cortina" .. indice, Vector3.new(5.9, 9.4, 0.4),
			DX_CORTINA + lado * 2.98, 5.5, fundoCortina, Color3.fromRGB(185, 32, 48)))
		-- Dobras: listras verticais mais escuras coladas no painel (filhas,
		-- para abrirem junto com a cortina)
		for i = 0, 3 do
			local dobra = registrarTecido(parte("CortinaDobra" .. indice, Vector3.new(0.55, 9.4, 0.22),
				local3(DX_CORTINA + lado * (0.85 + i * 1.45), 5.5, fundoCortina + 0.3), Color3.fromRGB(140, 20, 36)))
			dobra.CFrame = CFrame.new(local3(DX_CORTINA + lado * (0.85 + i * 1.45), 5.5, fundoCortina + 0.3) + deslocamentoAtual)
				* CFrame.Angles(0, yawEstacao, 0)
			dobra.CanCollide = false
			-- gruda na cortina com WeldConstraint seguindo o painel
			local solda = Instance.new("WeldConstraint")
			solda.Part0 = painel
			solda.Part1 = dobra
			solda.Parent = dobra
			dobra.Anchored = false
		end
		-- Barra dourada embaixo do painel
		local barra = registrarTecido(parte("CortinaBarra" .. indice, Vector3.new(5.9, 0.7, 0.25),
			local3(DX_CORTINA + lado * 2.98, 1.15, fundoCortina + 0.32), Color3.fromRGB(240, 185, 60)))
		barra.CFrame = CFrame.new(local3(DX_CORTINA + lado * 2.98, 1.15, fundoCortina + 0.32) + deslocamentoAtual)
			* CFrame.Angles(0, yawEstacao, 0)
		barra.CanCollide = false
		local soldaBarra = Instance.new("WeldConstraint")
		soldaBarra.Part0 = painel
		soldaBarra.Part1 = barra
		soldaBarra.Parent = barra
		barra.Anchored = false
		table.insert(cortinas, { parte = painel, base = painel.Position, lado = lado })
	end
	-- Sancafa: faixa vermelha escura + franja dourada sobre a cortina
	registrarTecido(pecaLocal("CortinaSancafa" .. indice, Vector3.new(12.6, 1.7, 0.55), DX_CORTINA, 10.0, fundoCortina + 0.25,
		Color3.fromRGB(150, 24, 40)))
	registrarTecido(pecaLocal("CortinaFranja" .. indice, Vector3.new(12.6, 0.55, 0.6), DX_CORTINA, 9.05, fundoCortina + 0.25,
		Color3.fromRGB(240, 185, 60)))
	-- "?" dourado gigante no meio da cortina (some ao revelar)
	local sombra = {}
	local corInterrogacao = Color3.fromRGB(255, 205, 70)
	local function interDisco(d, dx, altura)
		local p = discoPe("Interrogacao" .. indice, d, DX_CORTINA + dx, altura, fundoCortina + 0.55, corInterrogacao)
		table.insert(sombra, p)
		return p
	end
	for i = 0, 10 do -- arco superior do "?"
		local ang = math.rad(200 - i * 26)
		interDisco(1.35, math.cos(ang) * 1.75, 7.95 + math.sin(ang) * 1.75)
	end
	interDisco(1.35, 0.55, 6.25) -- descida para o centro
	interDisco(1.35, 0.15, 5.45)
	interDisco(1.5, 0, 3.75) -- pontinho

	-- Animal escondido atras da cortina (pecas uniformes, sem achatar)
	local animal = {}
	local function pecaAnimal(nome, tamanho, dx, altura, dz, cor, forma)
		local p = pecaLocal(nome .. indice, tamanho, DX_CORTINA + dx, altura, dz, cor, forma)
		p.Transparency = 1
		table.insert(animal, { parte = p, base = p.Position })
		return p
	end
	local dzAnimal = fundoCortina - 1.6
	if indice == 1 then -- Pati, a pata
		local branco = Color3.new(1, 1, 1)
		pecaAnimal("PatiCorpo", Vector3.new(3.6, 3.0, 4.2), 0, 2.2, dzAnimal, branco, Enum.PartType.Ball)
		pecaAnimal("PatiCabeca", Vector3.new(2.4, 2.4, 2.4), 0, 4.6, dzAnimal + 1.2, branco, Enum.PartType.Ball)
		pecaAnimal("PatiBico", Vector3.new(1.8, 0.7, 1.6), 0, 4.3, dzAnimal + 2.6, Color3.fromRGB(245, 140, 40))
		for _, lado in ipairs({ -1, 1 }) do
			pecaAnimal("PatiOlho", Vector3.new(0.45, 0.45, 0.45), lado * 0.8, 5.0, dzAnimal + 2.1, Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
			pecaAnimal("PatiAsa", Vector3.new(0.7, 2.0, 3.0), lado * 1.9, 2.4, dzAnimal, Color3.fromRGB(240, 235, 220))
			pecaAnimal("PatiPe", Vector3.new(1.2, 0.4, 1.8), lado * 0.9, 0.35, dzAnimal + 1.2, Color3.fromRGB(245, 140, 40))
		end
	elseif indice == 2 then -- Bento, o coelho
		local cinza = Color3.fromRGB(210, 210, 220)
		pecaAnimal("BentoCorpo", Vector3.new(3.2, 3.4, 3.2), 0, 2.0, dzAnimal, cinza, Enum.PartType.Ball)
		pecaAnimal("BentoCabeca", Vector3.new(2.6, 2.6, 2.6), 0, 4.6, dzAnimal + 0.6, cinza, Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			pecaAnimal("BentoOrelha", Vector3.new(0.9, 3.8, 0.5), lado * 0.9, 7.6, dzAnimal + 0.4, cinza)
			pecaAnimal("BentoOrelhaDentro", Vector3.new(0.5, 3.0, 0.3), lado * 0.9, 7.6, dzAnimal + 0.75, Color3.fromRGB(255, 170, 195))
			pecaAnimal("BentoOlho", Vector3.new(0.45, 0.45, 0.45), lado * 0.85, 5.0, dzAnimal + 1.75, Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
			pecaAnimal("BentoPe", Vector3.new(1.1, 0.5, 2.4), lado * 1.0, 0.35, dzAnimal + 1.4, cinza)
		end
		pecaAnimal("BentoNariz", Vector3.new(0.6, 0.45, 0.45), 0, 4.4, dzAnimal + 1.95, Color3.fromRGB(255, 130, 165), Enum.PartType.Ball)
	elseif indice == 3 then -- Mimi, a caracol
		pecaAnimal("MimiCorpo", Vector3.new(2.2, 1.8, 5.2), 0, 1.1, dzAnimal + 0.6, Color3.fromRGB(255, 205, 170), Enum.PartType.Ball)
		pecaAnimal("MimiConcha", Vector3.new(4.4, 4.4, 4.4), 0, 3.6, dzAnimal - 0.6, Color3.fromRGB(255, 130, 175), Enum.PartType.Ball)
		pecaAnimal("MimiConchaDentro", Vector3.new(2.6, 2.6, 2.6), 0, 3.6, dzAnimal + 1.3, Color3.fromRGB(255, 180, 205), Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			pecaAnimal("MimiAntena", Vector3.new(0.35, 2.2, 0.35), lado * 0.7, 3.4, dzAnimal + 2.8, Color3.fromRGB(255, 205, 170))
			pecaAnimal("MimiOlho", Vector3.new(0.65, 0.65, 0.65), lado * 0.7, 4.7, dzAnimal + 2.8, Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
		end
	elseif indice == 4 then -- Lili, a lagarta
		for i = 0, 4 do
			pecaAnimal("LiliSegmento", Vector3.new(2.1, 2.1, 2.1), -3.4 + i * 1.7, 1.35 + math.sin(i * 1.2) * 0.35,
				dzAnimal, Color3.fromRGB(120, 215, 120), Enum.PartType.Ball)
		end
		pecaAnimal("LiliCabeca", Vector3.new(2.5, 2.5, 2.5), 4.3, 1.9, dzAnimal, Color3.fromRGB(150, 230, 140), Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			pecaAnimal("LiliOlho", Vector3.new(0.45, 0.45, 0.45), 4.3 + lado * 0.7, 2.4, dzAnimal + 1.15, Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
			pecaAnimal("LiliAntena", Vector3.new(0.3, 1.6, 0.3), 4.3 + lado * 0.6, 3.8, dzAnimal + 0.6, Color3.fromRGB(80, 170, 90))
			pecaAnimal("LiliAntenaPonta", Vector3.new(0.6, 0.6, 0.6), 4.3 + lado * 0.6, 4.7, dzAnimal + 0.6, Color3.fromRGB(255, 210, 80), Enum.PartType.Ball)
		end
	elseif indice == 5 then -- A formiga
		local marromFormiga = Color3.fromRGB(150, 85, 50)
		pecaAnimal("FormigaAbdomen", Vector3.new(3.0, 2.7, 3.6), -2.6, 1.9, dzAnimal, marromFormiga, Enum.PartType.Ball)
		pecaAnimal("FormigaTorax", Vector3.new(2.0, 2.0, 2.2), 0, 1.9, dzAnimal, marromFormiga, Enum.PartType.Ball)
		pecaAnimal("FormigaCabeca", Vector3.new(2.5, 2.5, 2.5), 2.5, 2.5, dzAnimal, marromFormiga, Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			pecaAnimal("FormigaOlho", Vector3.new(0.5, 0.5, 0.5), 3.1, 3.0, dzAnimal + lado * 0.85, Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
			pecaAnimal("FormigaAntena", Vector3.new(0.3, 2.0, 0.3), 3.3, 4.4, dzAnimal + lado * 0.7, marromFormiga)
			for i = 0, 2 do
				pecaAnimal("FormigaPerna", Vector3.new(0.35, 2.0, 0.35), -1.2 + i * 1.2, 0.9, dzAnimal + lado * 1.5, marromFormiga)
			end
		end
	else -- Nina e Teo
		local marrom = Color3.fromRGB(150, 105, 70)
		pecaAnimal("NinaMuseuCorpo", Vector3.new(3.4, 2.8, 4.2), -2.2, 1.9, dzAnimal, marrom, Enum.PartType.Ball)
		pecaAnimal("NinaMuseuCabeca", Vector3.new(2.5, 2.3, 2.3), -2.2, 3.9, dzAnimal + 1.5, marrom, Enum.PartType.Ball)
		pecaAnimal("NinaMuseuFocinho", Vector3.new(1.8, 1.3, 1.4), -2.2, 3.5, dzAnimal + 2.8, Color3.fromRGB(190, 145, 100), Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			pecaAnimal("NinaMuseuOlho", Vector3.new(0.45, 0.45, 0.45), -2.2 + lado * 0.8, 4.3, dzAnimal + 2.5, Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
			pecaAnimal("NinaMuseuOrelha", Vector3.new(0.75, 0.75, 0.4), -2.2 + lado * 1.0, 5.1, dzAnimal + 1.2, Color3.fromRGB(190, 145, 100), Enum.PartType.Ball)
		end
		local verde = Color3.fromRGB(85, 190, 95)
		pecaAnimal("TeoMuseuCorpo", Vector3.new(3.0, 2.7, 2.8), 2.4, 1.7, dzAnimal, verde, Enum.PartType.Ball)
		pecaAnimal("TeoMuseuBarriga", Vector3.new(2.0, 2.0, 1.2), 2.4, 1.45, dzAnimal + 1.25, Color3.fromRGB(215, 245, 190), Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			pecaAnimal("TeoMuseuOlhoBase", Vector3.new(0.95, 0.95, 0.95), 2.4 + lado * 0.8, 3.3, dzAnimal + 0.8, verde, Enum.PartType.Ball)
			pecaAnimal("TeoMuseuOlho", Vector3.new(0.72, 0.72, 0.72), 2.4 + lado * 0.8, 3.45, dzAnimal + 1.15, Color3.new(1, 1, 1), Enum.PartType.Ball)
			pecaAnimal("TeoMuseuPupila", Vector3.new(0.36, 0.36, 0.36), 2.4 + lado * 0.8, 3.5, dzAnimal + 1.5, Color3.fromRGB(30, 30, 40), Enum.PartType.Ball)
		end
	end
	revelacoesMuseu[indice] = { cortinas = cortinas, tecido = tecidoCortina, sombra = sombra, animal = animal, revelado = false }

	local function revelarAnimal()
		local r = revelacoesMuseu[indice]
		if r.revelado then
			return
		end
		r.revelado = true
		for _, p in ipairs(r.sombra) do
			p.Transparency = 1
		end
		for _, item in ipairs(r.animal) do
			item.parte.Transparency = 0
		end
		-- Cortinas recolhem para as laterais e o tecido inteiro some
		-- (sem pedacos vermelhos); o animal vem para o meio pulando.
		task.spawn(function()
			for passo = 1, 20 do
				local t = passo / 20
				for _, c in ipairs(r.cortinas) do
					c.parte.Position = c.base + lateral * (c.lado * 7.8 * t)
				end
				for _, p in ipairs(r.tecido) do
					p.Transparency = t
				end
				local pulo = math.abs(math.sin(t * math.pi * 3)) * 1.6
				for _, item in ipairs(r.animal) do
					item.parte.Position = item.base + direcao * (7.5 * t) + Vector3.new(0, pulo, 0)
				end
				task.wait(0.05)
			end
			for _, p in ipairs(r.tecido) do
				p.Transparency = 1
			end
			for _, item in ipairs(r.animal) do
				item.parte.Position = item.base + direcao * 7.5
			end
		end)
	end

	-- Legenda da estacao (so acende na vez)
	local luzEstacao = Instance.new("PointLight")
	luzEstacao.Color = estacao.cor
	luzEstacao.Brightness = 0.5
	luzEstacao.Range = 20
	luzEstacao.Enabled = false
	luzEstacao.Parent = painelPegada
	local guiaEstacao = { anel = anel, placas = {}, botoes = {}, bb = nil, luz = luzEstacao }
	estacoesGuia[indice] = guiaEstacao

	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 300, 0, 52)
	billboard.StudsOffset = Vector3.new(10, 12.5, 0) -- sobre a cortina (anel em dx=-3)
	billboard.AlwaysOnTop = true
	billboard.MaxDistance = 80
	billboard.Enabled = false
	billboard.Parent = anel
	local nome = Instance.new("TextLabel")
	nome.Size = UDim2.fromScale(1, 1)
	nome.BackgroundTransparency = 1
	nome.Font = Enum.Font.FredokaOne
	nome.TextScaled = true
	nome.TextColor3 = Color3.new(1, 1, 1)
	nome.TextStrokeTransparency = 0.35
	nome.Text = TEXTOS[idiomaMundo].quemPassou
	table.insert(textosDinamicos, { rotulo = nome, chave = "quemPassou" })
	nome.Parent = billboard
	guiaEstacao.bb = billboard

	-- Opcoes: a certa + 2 erradas sorteadas, posicoes embaralhadas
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

	local coresPlacas = {
		Color3.fromRGB(255, 190, 85),
		Color3.fromRGB(115, 195, 250),
		Color3.fromRGB(255, 145, 180),
	}
	local ultimoToque = {}

	for posicao, opcao in ipairs(opcoes) do
		-- Fileira BAIXA na frente da cortina (centrada nela, dx=+7),
		-- sem tapar a pegada (esquerda) nem o animal revelado (meio).
		local dxPlaca = DX_CORTINA + (posicao - 2) * 9.0
		-- PLACA VERTICAL com desenho (emoji grande) + nome legivel
		-- Moldura escura atras (contraste) + placa colorida na frente
		local moldura = pecaLocal("PlacaMoldura" .. indice .. "_" .. posicao,
			Vector3.new(9.1, 5.6, 0.35), dxPlaca, 3.1, 6.2, Color3.fromRGB(95, 62, 38))
		moldura.CanTouch = false
		local placa = pecaLocal("PlacaResposta" .. indice .. "_" .. posicao,
			Vector3.new(8.4, 4.9, 0.45), dxPlaca, 3.1, 6.5, coresPlacas[posicao])
		table.insert(guiaEstacao.placas, placa)
		for _, lado in ipairs({ -1, 1 }) do
			local postePlaca = pecaLocal("PlacaPoste" .. indice, Vector3.new(0.7, 1.6, 0.7),
				dxPlaca + lado * 3.4, 0.8, 6.4, corMadeiraEscura)
			postePlaca.CanTouch = false
		end
		local guiPlaca = Instance.new("SurfaceGui")
		guiPlaca.Face = Enum.NormalId.Back -- +Z local = direcao do jogador
		guiPlaca.LightInfluence = 0 -- texto sempre legivel, sem estouro de luz
		-- PixelsPerStud: o canvas acompanha o tamanho da placa, entao o
		-- emoji e o nome ocupam a placa de verdade (no FixedSize padrao
		-- o icone saia minusculo, v64)
		guiPlaca.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
		guiPlaca.PixelsPerStud = 60
		guiPlaca.Parent = placa
		local desenho = Instance.new("TextLabel")
		desenho.Size = UDim2.fromScale(1, 0.68)
		desenho.BackgroundTransparency = 1
		desenho.Font = Enum.Font.GothamBlack
		desenho.TextScaled = true
		desenho.Text = EMOJIS_ANIMAIS[opcao]
		desenho.Parent = guiPlaca
		local textoPlaca = Instance.new("TextLabel")
		textoPlaca.Position = UDim2.fromScale(0, 0.68)
		textoPlaca.Size = UDim2.fromScale(1, 0.3)
		textoPlaca.BackgroundTransparency = 1
		textoPlaca.Font = Enum.Font.FredokaOne
		textoPlaca.TextScaled = true
		textoPlaca.TextWrapped = true
		textoPlaca.TextColor3 = Color3.fromRGB(70, 45, 25)
		textoPlaca.Text = TEXTOS[idiomaMundo].animais[opcao]
		table.insert(textosDinamicos, { rotulo = textoPlaca, animal = opcao })
		textoPlaca.Parent = guiPlaca

		-- Botao redondo em frente a placa (pisar/pular escolhe)
		local centroBotao = local3(dxPlaca, 0.55, 10.8)
		local botao = parte("BotaoResposta" .. indice .. "_" .. posicao,
			Vector3.new(1.1, 6.2, 6.2), centroBotao, coresPlacas[posicao], Enum.PartType.Cylinder)
		botao.CFrame = CFrame.new(centroBotao + deslocamentoAtual) * CFrame.Angles(0, 0, math.rad(90))
		botao.CanCollide = false
		botao.CanTouch = true
		table.insert(guiaEstacao.botoes, botao)
		local anelBotao = parte("BotaoAnel" .. indice .. "_" .. posicao,
			Vector3.new(0.35, 7.4, 7.4), local3(dxPlaca, 0.55, 10.8),
			Color3.fromRGB(95, 62, 38), Enum.PartType.Cylinder)
		anelBotao.CFrame = CFrame.new(local3(dxPlaca, 0.55, 10.8) + deslocamentoAtual)
			* CFrame.Angles(0, 0, math.rad(90))
		anelBotao.CanCollide = false
		anelBotao.CanTouch = false

		local ehCerta = (opcao == indice)
		local placaBaseCFrame = placa.CFrame
		local function aoEscolher(toque)
			local personagem = toque.Parent
			local jogador = personagem and Players:GetPlayerFromCharacter(personagem)
			if not jogador then
				return
			end
			local agora = os.clock()
			if ultimoToque[jogador] and agora - ultimoToque[jogador] < 0.7 then
				return
			end
			ultimoToque[jogador] = agora

			local dados = garantirProgresso(jogador)
			atualizarGuiaMuseu(jogador)
			if dados.encontradas[indice] then
				return
			end
			-- v65: qualquer estacao responde, em qualquer ordem. Antes
			-- so a "da vez" respondia e as outras engoliam o toque sem
			-- feedback -- parecia que os botoes nao funcionavam.
			print("[Museu] escolha na estacao", indice, "certa?", ehCerta)

			if not ehCerta then
				-- Placa balanca + dica do Teo, sem punicao
				dados.rotulo.Text = TEXTOS[idiomaDe(jogador)].dicasMuseu[indice]
				dados.feedback = (dados.feedback or 0) + 1
				local meuFeedback = dados.feedback
				task.spawn(function()
					for passo = 1, 12 do
						local giro = math.sin(passo / 12 * math.pi * 4) * 0.14
						placa.CFrame = placaBaseCFrame * CFrame.Angles(0, giro, 0)
						task.wait(0.05)
					end
					placa.CFrame = placaBaseCFrame
				end)
				task.delay(2.6, function()
					if progresso[jogador] == dados and dados.feedback == meuFeedback
						and not dados.encontradas[indice] then
						dados.rotulo.Text = T(jogador, "museuMissao")
					end
				end)
				return
			end

			dados.encontradas[indice] = true
			dados.total += 1
			dados.stats.Value = dados.total
			dados.feedback = (dados.feedback or 0) + 1
			revelarAnimal()
			comemorar(personagem)
			atualizarGuiaMuseu(jogador)

			if dados.total >= TOTAL then
				dados.rotulo.Text = T(jogador, "completou")
				task.delay(2.5, function()
					if progresso[jogador] and iniciarBoss then
						iniciarBoss(jogador)
					end
				end)
			else
				dados.rotulo.Text = string.format(T(jogador, "issoEra"), TEXTOS[idiomaDe(jogador)].animais[indice], dados.total)
				local meuFeedback = dados.feedback
				task.delay(2.4, function()
					if progresso[jogador] == dados and dados.feedback == meuFeedback then
						dados.rotulo.Text = string.format(T(jogador, "contador"), dados.total)
					end
				end)
			end
		end
		botao.Touched:Connect(aoEscolher)
		placa.Touched:Connect(aoEscolher) -- encostar na placa tambem escolhe
		registrarBotaoPulo(botao, 3.9, aoEscolher)
	end
end
atualizarGuiaMuseu()
print("[Museu] area pronta v67: area maior, cortina no meio, pegada a esquerda, opcoes baixas na frente")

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
	Vector3.new(-39, 0, -32), Vector3.new(39, 0, -32), Vector3.new(0, 0, -32),
	Vector3.new(-39, 0, 29), Vector3.new(39, 0, 29), Vector3.new(-108, 0, 29),
	Vector3.new(108, 0, 29), Vector3.new(-39, 0, 86), Vector3.new(39, 0, 86),
}

local function rotuloBoss(jogador)
	local dados = progresso[jogador]
	if not dados then
		return
	end
	local coragem = dados.coragem or 3
	dados.rotulo.Text = T(jogador, "acalme")
		.. string.rep("❤️", math.max(boss.coracoes, 0))
		.. T(jogador, "coragem") .. string.rep("💛", math.max(coragem, 0))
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
	local raio = 62
	local y = boss.altura + math.sin(t * 2.2 - s * 0.7) * 1.6
	return OFFSET_MUSEU + Vector3.new(math.cos(a) * raio, y, 29 + math.sin(a) * raio * 0.62), a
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
	local ponto = OFFSET_MUSEU + PONTOS_PEGADA[math.random(1, #PONTOS_PEGADA)]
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
	billboard.MaxDistance = 80
	billboard.Parent = pegada
	local estrela = Instance.new("TextLabel")
	estrela.Size = UDim2.fromScale(1, 1)
	estrela.BackgroundTransparency = 1
	estrela.Font = Enum.Font.FredokaOne
	estrela.TextScaled = true
	estrela.Text = "⭐"
	estrela.Parent = billboard

	local usada = false
	local function aoPisarPegada(toque)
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
	end
	pegada.Touched:Connect(aoPisarPegada)
	registrarBotaoPulo(pegada, 3.5, aoPisarPegada)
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
			dados.rotulo.Text = string.format(T(jogador, "museuPegadaHud"), 1)
		end
	end
	resetarEstacoesMuseu()
	boss.participantes = {}
end

vitoriaBoss = function()
	boss.amigo = true
	pintarDragao()
	mostrarEstrelaMuseu(true)
	if boss.pegadaBrilhante then
		boss.pegadaBrilhante:Destroy()
		boss.pegadaBrilhante = nil
	end
	for jogador in pairs(boss.participantes) do
		local dados = progresso[jogador]
		if dados then
			dados.rotulo.Text = T(jogador, "vitoria")
		end
		if jogador.Character then
			comemorar(jogador.Character)
		end
		marcarAventuraConcluida(jogador, "museu")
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
			dados.rotulo.Text = T(jogador, "coragemVoltou")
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
		math.clamp(centro.X + math.random(-7, 7), OFFSET_MUSEU.X - 110, OFFSET_MUSEU.X + 110),
		0,
		math.clamp(centro.Z + math.random(-7, 7), -60, 92)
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

atualizarGuiaMuseu(nil)

-- Animacao dos discos (a estacao ativa pulsa a luz do guia)
RunService.Heartbeat:Connect(function()
	local t = os.clock()
	for _, g in pairs(estacoesGuia) do
		if g.luz.Enabled then
			g.luz.Brightness = 0.5 + math.sin(t * 3.4) * 0.14
		end
	end
	for _, item in ipairs(girando) do
		local y = item.base.Y + math.sin(t * 2 + item.fase) * 0.5
		item.parte.CFrame = CFrame.new(item.base.X, y, item.base.Z)
			* CFrame.Angles(0, t * 1.5 + item.fase, math.rad(90))
	end
end)


-- Nuvem que Espirrava: area jogavel em 3 atos ---------------------------
-- Ato 1: botao CHAMAR O POMPOM; ele desce e espirra chuva de gotinhas.
-- Ato 2: 3 estacoes de cheiros (polen = espirro gigante, folhas =
-- espirro medio, morango = sem espirro) ate descobrir o culpado.
-- Ato 3: coleta de 4 itens, entrega ao Pompom e o ultimo espirro
-- vira arco-iris sobre o jardim. Depois a area reseta.
do
	deslocamentoAtual = OFFSET_NUVEM
	parte("ChaoNuvem", Vector3.new(165, 1, 150), Vector3.new(0, -0.45, 4), Color3.fromRGB(150, 220, 160))
	placaComTexto(Vector3.new(0, 19, 44), Vector3.new(34, 7, 1), "nuvem",
		Color3.fromRGB(150, 105, 65), Color3.fromRGB(255, 248, 220))
	parte("PlacaNuvemPosteEsq", Vector3.new(1.2, 24, 1.2), Vector3.new(-14, 12, 44), corMadeiraEscura)
	parte("PlacaNuvemPosteDir", Vector3.new(1.2, 24, 1.2), Vector3.new(14, 12, 44), corMadeiraEscura)

	-- Cerca do jardim
	trechoCerca(-72, -48, 72, -48)
	trechoCerca(-72, -48, -72, 64)
	trechoCerca(72, -48, 72, 64)
	trechoCerca(-72, 64, 72, 64)
	-- Arvores so nos cantos, longe de itens/estacoes
	arvore(-63, 54, 1.05)
	arvore(63, 55, 1)
	arvore(-65, -18, 0.95) -- longe do portal de voltar (-50,-40)
	arvore(65, -20, 1)

	-- Tapete de chegada
	local chegada = parte("ChegadaNuvem", Vector3.new(0.35, 9, 9), Vector3.new(0, 0.2, -38), Color3.fromRGB(240, 225, 180))
	chegada.Shape = Enum.PartType.Cylinder
	chegada.CFrame = CFrame.new(chegada.Position) * CFrame.Angles(0, 0, math.rad(90))
	chegada.CanCollide = false

	-- Jardim: muitas flores coloridas (balancam no espirro e abrem
	-- no arco-iris do final)
	local floresJardim = {} -- { parte, base, tamanhoBase, fase }
	local coresJardim = {
		Color3.fromRGB(255, 110, 160), Color3.fromRGB(255, 210, 80),
		Color3.fromRGB(170, 130, 255), Color3.fromRGB(255, 140, 90),
		Color3.fromRGB(120, 200, 255), Color3.new(1, 1, 1),
	}
	for i = 1, 44 do
		local x = -52 + (i * 37) % 104
		local z = -42 + (i * 53) % 88
		-- Fora do caminho central, do botao e das estacoes/itens
		if math.abs(x) > 9 or z < -16 then
			local caule = parte("FlorNuvemCaule", Vector3.new(0.2, 1.1, 0.2),
				Vector3.new(x, 0.55, z), Color3.fromRGB(60, 150, 70))
			caule.CanCollide = false
			local flor = parte("FlorNuvem", Vector3.new(1.15, 1.15, 1.15),
				Vector3.new(x, 1.45, z), coresJardim[(i - 1) % #coresJardim + 1], Enum.PartType.Ball)
			flor.CanCollide = false
			table.insert(floresJardim, { parte = flor, base = flor.Position, tamanhoBase = flor.Size, fase = i * 0.9 })
		end
	end

	-- Nina e Teo da area, de frente para quem chega
	local function npcNuvem(base, ehNina)
		if ehNina then
			local marrom = Color3.fromRGB(150, 105, 70)
			local claro = Color3.fromRGB(190, 145, 100)
			pecaNpc("NinaNuvemCorpo", Vector3.new(3.4, 2.6, 4.2), base + Vector3.new(0, 1.7, 0), marrom, Enum.PartType.Ball)
			pecaNpc("NinaNuvemCabeca", Vector3.new(2.4, 2.1, 2.2), base + Vector3.new(0, 3.3, -1.4), marrom, Enum.PartType.Ball)
			pecaNpc("NinaNuvemFocinho", Vector3.new(1.7, 1.2, 1.4), base + Vector3.new(0, 2.9, -2.7), claro, Enum.PartType.Ball)
			for _, lado in ipairs({ -1, 1 }) do
				pecaNpc("NinaNuvemOrelha", Vector3.new(0.7, 0.7, 0.35), base + Vector3.new(lado * 0.95, 4.35, -1.2), claro, Enum.PartType.Ball)
				pecaNpc("NinaNuvemOlho", Vector3.new(0.42, 0.42, 0.42), base + Vector3.new(lado * 0.75, 3.7, -2.35), Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
				pecaNpc("NinaNuvemPata", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, -1.3), claro)
				pecaNpc("NinaNuvemPataTras", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, 1.4), claro)
			end
		else
			local verde = Color3.fromRGB(85, 190, 95)
			local claro = Color3.fromRGB(215, 245, 190)
			pecaNpc("TeoNuvemCorpo", Vector3.new(3, 2.7, 2.8), base + Vector3.new(0, 1.6, 0), verde, Enum.PartType.Ball)
			pecaNpc("TeoNuvemBarriga", Vector3.new(2, 2, 1.2), base + Vector3.new(0, 1.35, -1.15), claro, Enum.PartType.Ball)
			for _, lado in ipairs({ -1, 1 }) do
				pecaNpc("TeoNuvemOlhoBase", Vector3.new(0.95, 0.95, 0.95), base + Vector3.new(lado * 0.8, 3.15, -0.7), verde, Enum.PartType.Ball)
				pecaNpc("TeoNuvemOlho", Vector3.new(0.72, 0.72, 0.72), base + Vector3.new(lado * 0.8, 3.3, -1.05), Color3.new(1, 1, 1), Enum.PartType.Ball)
				pecaNpc("TeoNuvemPupila", Vector3.new(0.36, 0.36, 0.36), base + Vector3.new(lado * 0.8, 3.35, -1.42), Color3.fromRGB(30, 30, 40), Enum.PartType.Ball)
				pecaNpc("TeoNuvemPerna", Vector3.new(1.5, 0.8, 2.2), base + Vector3.new(lado * 1.7, 0.4, 0.5), verde, Enum.PartType.Ball)
			end
		end
	end
	npcNuvem(Vector3.new(-15, 0, -6), true)
	npcNuvem(Vector3.new(15, 0, -6), false)

	-- Pompom, a nuvem fofa (grupo movel que flutua e balanca)
	local pompomGrupo = {} -- { parte, desloc }
	local function pecaPompom(nome, tamanho, desloc, cor, forma)
		local p = parte(nome, tamanho, Vector3.new(0, 15, 10) + desloc, cor)
		if forma then
			p.Shape = forma
		end
		p.CanCollide = false
		table.insert(pompomGrupo, { parte = p, desloc = desloc })
		return p
	end
	local brancoNuvem = Color3.new(1, 1, 1)
	local sombraNuvem = Color3.fromRGB(225, 235, 250)
	local pompomCorpo = pecaPompom("PompomCorpo", Vector3.new(13, 7.5, 9), Vector3.new(0, 0, 0), brancoNuvem, Enum.PartType.Ball)
	pecaPompom("PompomBolotaEsq", Vector3.new(7.5, 6, 7.5), Vector3.new(-5.5, -1, 0.5), brancoNuvem, Enum.PartType.Ball)
	pecaPompom("PompomBolotaDir", Vector3.new(7.5, 6, 7.5), Vector3.new(5.5, -1, 0.5), brancoNuvem, Enum.PartType.Ball)
	pecaPompom("PompomTopo", Vector3.new(8, 6, 7.5), Vector3.new(0, 2.8, -0.5), brancoNuvem, Enum.PartType.Ball)
	pecaPompom("PompomBase", Vector3.new(10, 4.5, 7.5), Vector3.new(0, -2.6, 0.3), sombraNuvem, Enum.PartType.Ball)
	for _, lado in ipairs({ -1, 1 }) do
		pecaPompom("PompomOlho", Vector3.new(0.9, 1.35, 0.9), Vector3.new(lado * 2.4, 0.7, -4.3),
			Color3.fromRGB(40, 40, 60), Enum.PartType.Ball)
		pecaPompom("PompomOlhoBrilho", Vector3.new(0.32, 0.32, 0.32), Vector3.new(lado * 2.2, 1.05, -4.65),
			Color3.new(1, 1, 1), Enum.PartType.Ball)
		pecaPompom("PompomBochecha", Vector3.new(1.8, 1.05, 0.8), Vector3.new(lado * 4.4, -0.7, -3.9),
			Color3.fromRGB(255, 180, 195), Enum.PartType.Ball)
		-- Bracinho fofo dos lados
		pecaPompom("PompomBraco", Vector3.new(2.6, 1.7, 1.7), Vector3.new(lado * 7.6, -1.6, -1.2),
			brancoNuvem, Enum.PartType.Ball)
	end
	-- Narizinho vermelho (o culpado dos espirros!) e boquinha
	pecaPompom("PompomNariz", Vector3.new(1.6, 1.6, 1.6), Vector3.new(0, -0.1, -4.7),
		Color3.fromRGB(240, 80, 90), Enum.PartType.Ball)
	pecaPompom("PompomBoquinha", Vector3.new(1.3, 1.3, 0.7), Vector3.new(0, -1.9, -4.3),
		Color3.fromRGB(90, 60, 70), Enum.PartType.Ball)
	-- Balao do Pompom (texto muda por ato, idioma selecionado)
	local bbPompom = Instance.new("BillboardGui")
	bbPompom.Size = UDim2.new(0, 230, 0, 46)
	bbPompom.StudsOffset = Vector3.new(0, 6.4, 0)
	bbPompom.AlwaysOnTop = false
	bbPompom.MaxDistance = 80
	bbPompom.Enabled = false
	bbPompom.Parent = pompomCorpo
	local rotuloPompom = Instance.new("TextLabel")
	rotuloPompom.Size = UDim2.fromScale(1, 1)
	rotuloPompom.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
	rotuloPompom.BackgroundTransparency = 0.25
	rotuloPompom.Font = Enum.Font.FredokaOne
	rotuloPompom.TextScaled = true
	rotuloPompom.TextWrapped = true
	rotuloPompom.TextColor3 = Color3.new(1, 1, 1)
	rotuloPompom.Parent = bbPompom
	local itemTextoPompom = { rotulo = rotuloPompom, chave = "pompomOi" }
	rotuloPompom.Text = TEXTOS[idiomaMundo].pompomOi
	table.insert(textosDinamicos, itemTextoPompom)

	-- Botao CHAMAR O POMPOM: disco redondo vibrante em frente ao
	-- jardim; o Ato 1 so comeca ao pisar nele
	local anelChamar = parte("AnelChamarPompom", Vector3.new(0.5, 12.5, 12.5), Vector3.new(0, 0.25, -7),
		Color3.fromRGB(255, 215, 60), Enum.PartType.Cylinder)
	anelChamar.CFrame = CFrame.new(anelChamar.Position) * CFrame.Angles(0, 0, math.rad(90))
	anelChamar.Material = Enum.Material.Neon
	anelChamar.CanCollide = false
	local botaoChamar = parte("BotaoChamarPompom", Vector3.new(1, 10, 10), Vector3.new(0, 0.55, -7),
		Color3.fromRGB(80, 180, 255), Enum.PartType.Cylinder)
	botaoChamar.CFrame = CFrame.new(botaoChamar.Position) * CFrame.Angles(0, 0, math.rad(90))
	botaoChamar.Material = Enum.Material.Neon
	botaoChamar.CanCollide = false
	local luzChamar = Instance.new("PointLight")
	luzChamar.Color = Color3.fromRGB(120, 200, 255)
	luzChamar.Brightness = 1.2
	luzChamar.Range = 16
	luzChamar.Parent = botaoChamar
	local bbChamar = Instance.new("BillboardGui")
	bbChamar.Size = UDim2.new(0, 150, 0, 34)
	bbChamar.StudsOffset = Vector3.new(0, 2.6, 0)
	bbChamar.AlwaysOnTop = true
	bbChamar.MaxDistance = 70
	bbChamar.Parent = botaoChamar
	local textoChamar = Instance.new("TextLabel")
	textoChamar.Size = UDim2.fromScale(1, 1)
	textoChamar.BackgroundColor3 = Color3.fromRGB(30, 90, 150)
	textoChamar.BackgroundTransparency = 0.15
	textoChamar.Font = Enum.Font.FredokaOne
	textoChamar.TextScaled = true
	textoChamar.TextColor3 = Color3.new(1, 1, 1)
	textoChamar.TextStrokeTransparency = 0
	registrarTexto(textoChamar, "chamarPompom")
	textoChamar.Parent = bbChamar

	-- Estacoes de cheiros do Ato 2: modelo + tapete + nome flutuante
	local estacoesCheiros = {} -- { chave, posicao, tapete, chaveHud, forca }
	local function criarEstacaoCheiro(chave, chaveNome, chaveHud, forca, posicao, corTapete, montar)
		montar()
		local anel = parte("AnelCheiro", Vector3.new(0.5, 11.5, 11.5), posicao + Vector3.new(0, 0.25, -9),
			Color3.fromRGB(255, 215, 60), Enum.PartType.Cylinder)
		anel.CFrame = CFrame.new(anel.Position) * CFrame.Angles(0, 0, math.rad(90))
		anel.Material = Enum.Material.Neon
		anel.CanCollide = false
		local tapete = parte("TapeteCheiro", Vector3.new(1, 9.5, 9.5), posicao + Vector3.new(0, 0.55, -9),
			corTapete, Enum.PartType.Cylinder)
		tapete.CFrame = CFrame.new(tapete.Position) * CFrame.Angles(0, 0, math.rad(90))
		tapete.Material = Enum.Material.Neon
		tapete.CanCollide = false
		local ancora = parte("CheiroAncora", Vector3.new(1, 1, 1), posicao + Vector3.new(0, 6.2, 0),
			Color3.fromRGB(255, 220, 120))
		ancora.CanCollide = false
		ancora.Transparency = 1
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.new(0, 110, 0, 30)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 70
		bb.Parent = ancora
		local rotulo = Instance.new("TextLabel")
		rotulo.Size = UDim2.fromScale(1, 1)
		rotulo.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		rotulo.BackgroundTransparency = 0.2
		rotulo.Font = Enum.Font.FredokaOne
		rotulo.TextScaled = true
		rotulo.TextColor3 = Color3.new(1, 1, 1)
		rotulo.TextStrokeTransparency = 0
		registrarTexto(rotulo, chaveNome)
		rotulo.Parent = bb
		local luzCheiro = Instance.new("PointLight")
		luzCheiro.Color = corTapete
		luzCheiro.Brightness = 1.5
		luzCheiro.Range = 17
		luzCheiro.Enabled = false
		luzCheiro.Parent = tapete
		local estacao = {
			chave = chave, posicao = posicao, tapete = tapete, anel = anel,
			bb = bb, luz = luzCheiro,
			chaveHud = chaveHud, forca = forca, descoberta = false,
		}
		table.insert(estacoesCheiros, estacao)
		return estacao
	end
	-- Flores de polen amarelo: canteiro com flores amarelas e polen
	criarEstacaoCheiro("polen", "nomePolen", "cheiroPolen", 3, Vector3.new(-36, 0, 18),
		Color3.fromRGB(255, 200, 50), function()
			local canteiro = parte("CanteiroPolen", Vector3.new(0.8, 13, 13), Vector3.new(-36, 0.4, 18),
				Color3.fromRGB(90, 175, 85), Enum.PartType.Cylinder)
			canteiro.CFrame = CFrame.new(canteiro.Position) * CFrame.Angles(0, 0, math.rad(90))
			for i = 1, 12 do
				local x = -36 + math.cos(i * 2.4) * (2 + (i % 3) * 1.6)
				local z = 18 + math.sin(i * 2.4) * (2 + (i % 3) * 1.6)
				local caule = parte("PolenCaule", Vector3.new(0.22, 2.2, 0.22), Vector3.new(x, 1.4, z),
					Color3.fromRGB(60, 150, 70))
				caule.CanCollide = false
				local flor = parte("FlorPolen", Vector3.new(1.9, 1.9, 1.9), Vector3.new(x, 2.9, z),
					Color3.fromRGB(255, 215, 60), Enum.PartType.Ball)
				flor.CanCollide = false
				local miolo = parte("FlorPolenMiolo", Vector3.new(0.9, 0.9, 0.9), Vector3.new(x, 3.4, z - 0.6),
					Color3.fromRGB(240, 160, 50), Enum.PartType.Ball)
				miolo.CanCollide = false
			end
			local polen = Instance.new("ParticleEmitter")
			polen.Rate = 20
			polen.Lifetime = NumberRange.new(1, 2)
			polen.Speed = NumberRange.new(0.6, 1.4)
			polen.Size = NumberSequence.new(0.3)
			polen.Color = ColorSequence.new(Color3.fromRGB(255, 225, 100))
			polen.Parent = canteiro
		end)
	-- Pilha de folhas secas
	criarEstacaoCheiro("folhas", "nomeFolhas", "cheiroFolhas", 2, Vector3.new(36, 0, 18),
		Color3.fromRGB(235, 140, 60), function()
			local coresFolhas = {
				Color3.fromRGB(220, 130, 55), Color3.fromRGB(190, 95, 45),
				Color3.fromRGB(235, 170, 70), Color3.fromRGB(170, 75, 50),
			}
			for i = 1, 16 do
				local a = i * 2.7
				local raio = (i % 4) * 1.5
				local folha = parte("FolhaSeca", Vector3.new(3.4, 0.7, 2.6),
					Vector3.new(36 + math.cos(a) * raio, 0.6 + (i % 3) * 0.55, 18 + math.sin(a) * raio),
					coresFolhas[(i - 1) % #coresFolhas + 1], Enum.PartType.Ball)
				folha.CFrame = CFrame.new(folha.Position) * CFrame.Angles(0, a, math.rad(8))
				folha.CanCollide = false
			end
		end)
	-- Cesta de morangos
	criarEstacaoCheiro("morango", "nomeMorango", "cheiroMorango", 0, Vector3.new(0, 0, 34),
		Color3.fromRGB(240, 90, 110), function()
			parte("CestaMorango", Vector3.new(7, 3, 5.5), Vector3.new(0, 1.5, 34), corMadeira)
			parte("CestaMorangoBorda", Vector3.new(7.6, 0.6, 6.1), Vector3.new(0, 3.1, 34), corMadeiraEscura)
			for i = 1, 9 do
				local x = -2.4 + (i - 1) % 3 * 2.4
				local z = 34 - 1.5 + math.floor((i - 1) / 3) * 1.5
				local morango = parte("Morango", Vector3.new(1.7, 2, 1.7), Vector3.new(x, 3.9, z),
					Color3.fromRGB(230, 45, 75), Enum.PartType.Ball)
				morango.CanCollide = false
				local folha = parte("MorangoFolha", Vector3.new(1.1, 0.5, 1.1), Vector3.new(x, 4.95, z),
					Color3.fromRGB(80, 190, 95), Enum.PartType.Ball)
				folha.CanCollide = false
			end
		end)

	-- Itens coletaveis do Ato 3 (escondidos ate la), mesmo padrao da
	-- Chaleira: modelo reconhecivel, nome flutuante, brilho e flutuacao
	local itensNuvem = {}
	local function criarItemNuvem(chaveNome, chaveRotulo, posicao, montar)
		local pecas = {}
		local transparencias = {}
		local function peca(nome, tamanho, desloc, cor, forma, transparencia)
			local p = parte(nome, tamanho, posicao + desloc, cor)
			if forma then
				p.Shape = forma
			end
			p.CanCollide = false
			p.Transparency = 1
			transparencias[p] = transparencia or 0
			table.insert(pecas, p)
			return p
		end
		local function cilindroEmPe(p)
			p.CFrame = CFrame.new(p.Position) * CFrame.Angles(0, 0, math.rad(90))
			return p
		end
		montar(peca, cilindroEmPe)
		local ancora = parte("ItemNuvemAncora", Vector3.new(1, 1, 1), posicao + Vector3.new(0, 6.4, 0),
			Color3.fromRGB(255, 220, 120))
		ancora.CanCollide = false
		ancora.Transparency = 1
		local bbItem = Instance.new("BillboardGui")
		bbItem.Size = UDim2.new(0, 110, 0, 30)
		bbItem.AlwaysOnTop = true
		bbItem.MaxDistance = 70
		bbItem.Enabled = false
		bbItem.Parent = ancora
		local rotuloItem = Instance.new("TextLabel")
		rotuloItem.Size = UDim2.fromScale(1, 1)
		rotuloItem.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		rotuloItem.BackgroundTransparency = 0.2
		rotuloItem.Font = Enum.Font.FredokaOne
		rotuloItem.TextScaled = true
		rotuloItem.TextColor3 = Color3.new(1, 1, 1)
		rotuloItem.TextStrokeTransparency = 0
		registrarTexto(rotuloItem, chaveRotulo)
		rotuloItem.Parent = bbItem
		local luzItem = Instance.new("PointLight")
		luzItem.Color = Color3.fromRGB(255, 210, 110)
		luzItem.Brightness = 1.4
		luzItem.Range = 15
		luzItem.Enabled = false
		luzItem.Parent = ancora
		local faiscas = Instance.new("ParticleEmitter")
		faiscas.Rate = 16
		faiscas.Lifetime = NumberRange.new(0.7, 1.4)
		faiscas.Speed = NumberRange.new(1, 2.5)
		faiscas.Size = NumberSequence.new(0.4)
		faiscas.Color = ColorSequence.new(Color3.fromRGB(255, 220, 120))
		faiscas.Enabled = false
		faiscas.Parent = ancora
		local bases = {}
		for _, p in ipairs(pecas) do
			bases[p] = p.Position
		end
		local item = {
			chaveNome = chaveNome, pecas = pecas, bases = bases,
			transparencias = transparencias, coletado = false,
			rotulo = bbItem, luz = luzItem, particulas = faiscas,
			fase = #itensNuvem * 1.7,
		}
		table.insert(itensNuvem, item)
		return item
	end
	local function mostrarItemNuvem(item, mostrar)
		for _, p in ipairs(item.pecas) do
			p.Transparency = mostrar and item.transparencias[p] or 1
		end
		item.rotulo.Enabled = mostrar
		item.luz.Enabled = mostrar
		item.particulas.Enabled = mostrar
	end
	-- Lenco gigante: tecido quadrado branco aberto e ondulado, flutuando,
	-- com borda azul, xadrez clarinho e pontas caidas (nada de bolas!)
	criarItemNuvem("itemLenco", "nomeLenco", Vector3.new(-38, 0, -26), function(peca)
		local brancoTecido = Color3.fromRGB(252, 252, 250)
		local azulBorda = Color3.fromRGB(80, 150, 230)
		local azulXadrez = Color3.fromRGB(175, 215, 250)
		-- 4 faixas finas lado a lado com alturas/inclinacoes alternadas = onda
		for i = 0, 3 do
			local faixa = peca("ItemLencoFaixa", Vector3.new(2.35, 0.22, 9),
				Vector3.new(-3.55 + i * 2.37, 2.5 + (i % 2 == 0 and 0.35 or -0.1), 0),
				brancoTecido)
			faixa.CFrame = CFrame.new(faixa.Position)
				* CFrame.Angles(0, 0, math.rad(i % 2 == 0 and 9 or -9))
		end
		-- Borda azul nas 4 laterais do quadrado
		for _, dz in ipairs({ -4.55, 4.55 }) do
			peca("ItemLencoBorda", Vector3.new(9.6, 0.3, 0.85), Vector3.new(0, 2.55, dz),
				azulBorda)
		end
		for _, dx in ipairs({ -4.75, 4.75 }) do
			local borda = peca("ItemLencoBorda", Vector3.new(0.85, 0.3, 9.9),
				Vector3.new(dx, 2.55, 0), azulBorda)
			borda.CFrame = CFrame.new(borda.Position)
				* CFrame.Angles(0, 0, math.rad(dx < 0 and 9 or -9))
		end
		-- Linhas do xadrez clarinho sobre o tecido
		for _, d in ipairs({ -2.4, 0, 2.4 }) do
			peca("ItemLencoXadrez", Vector3.new(9.2, 0.14, 0.4), Vector3.new(0, 2.78, d),
				azulXadrez)
			peca("ItemLencoXadrez", Vector3.new(0.4, 0.14, 9.2), Vector3.new(d, 2.8, 0),
				azulXadrez)
		end
		-- Pontas caidas nos cantos da frente, como tecido de verdade
		for _, dx in ipairs({ -4.3, 4.3 }) do
			local ponta = peca("ItemLencoPonta", Vector3.new(1.7, 0.2, 2.4),
				Vector3.new(dx, 1.75, -5.3), brancoTecido)
			ponta.CFrame = CFrame.new(ponta.Position)
				* CFrame.Angles(math.rad(38), 0, math.rad(dx < 0 and 8 or -8))
			local pontaBorda = peca("ItemLencoPontaBorda", Vector3.new(1.7, 0.24, 0.6),
				Vector3.new(dx, 1.15, -6.15), azulBorda)
			pontaBorda.CFrame = CFrame.new(pontaBorda.Position)
				* CFrame.Angles(math.rad(38), 0, math.rad(dx < 0 and 8 or -8))
		end
	end)
	-- Oculos de sol: lentes escuras redondas, ponte e hastes
	criarItemNuvem("itemOculos", "nomeOculos", Vector3.new(40, 0, -14), function(peca)
		for _, lado in ipairs({ -1, 1 }) do
			local aro = peca("ItemOculosAro", Vector3.new(0.6, 3.4, 3.4), Vector3.new(lado * 2.1, 2.6, 0),
				Color3.fromRGB(240, 90, 110), Enum.PartType.Cylinder)
			aro.CFrame = CFrame.new(aro.Position) * CFrame.Angles(0, math.rad(90), 0)
			local lente = peca("ItemOculosLente", Vector3.new(0.7, 2.8, 2.8), Vector3.new(lado * 2.1, 2.6, -0.1),
				Color3.fromRGB(45, 45, 70), Enum.PartType.Cylinder, 0.25)
			lente.CFrame = CFrame.new(lente.Position) * CFrame.Angles(0, math.rad(90), 0)
			peca("ItemOculosHaste", Vector3.new(0.45, 0.45, 4.6), Vector3.new(lado * 3.9, 3.4, 2.2),
				Color3.fromRGB(240, 90, 110))
		end
		for _, lado in ipairs({ -1, 1 }) do
			peca("ItemOculosBrilho", Vector3.new(0.3, 0.85, 0.85),
				Vector3.new(lado * 2.1 - 0.55, 3.25, -0.55),
				Color3.fromRGB(210, 235, 255), Enum.PartType.Ball)
		end
		peca("ItemOculosPonte", Vector3.new(1.6, 0.5, 0.5), Vector3.new(0, 3.3, 0),
			Color3.fromRGB(240, 90, 110))
	end)
	-- Guarda-chuva ABERTO: cupula em meia-esfera achatada feita de gomos
	-- inclinados (2 fileiras), bolinhas, haste fina e cabo curvo em J
	criarItemNuvem("itemGuardaChuva", "nomeGuardaChuva", Vector3.new(-40, 0, 38), function(peca)
		local vermelho = Color3.fromRGB(235, 70, 80)
		local vermelhoClaro = Color3.fromRGB(250, 130, 135)
		for i = 0, 7 do
			local a = i / 8 * math.pi * 2
			local cor = i % 2 == 0 and vermelho or vermelhoClaro
			-- Gomo interno (perto do topo, quase plano)
			local interno = peca("ItemGuardaChuvaGomo", Vector3.new(3, 0.28, 2.3),
				Vector3.new(math.cos(a) * 1.35, 6.45, math.sin(a) * 1.35), cor)
			interno.CFrame = CFrame.new(interno.Position)
				* CFrame.Angles(0, -a, 0) * CFrame.Angles(0, 0, math.rad(-14))
			-- Gomo externo (borda da cupula, bem inclinado para baixo)
			local externo = peca("ItemGuardaChuvaGomo", Vector3.new(3.4, 0.28, 3.7),
				Vector3.new(math.cos(a) * 3.55, 5.35, math.sin(a) * 3.55), cor)
			externo.CFrame = CFrame.new(externo.Position)
				* CFrame.Angles(0, -a, 0) * CFrame.Angles(0, 0, math.rad(-40))
			-- Bolinha branca sobre cada gomo externo
			peca("ItemGuardaChuvaBolinha", Vector3.new(1.1, 0.55, 1.1),
				Vector3.new(math.cos(a) * 3.7, 5.85, math.sin(a) * 3.7),
				Color3.new(1, 1, 1), Enum.PartType.Ball)
			-- Pontinha da vareta na borda
			peca("ItemGuardaChuvaVareta", Vector3.new(0.4, 0.4, 0.4),
				Vector3.new(math.cos(a) * 4.85, 4.3, math.sin(a) * 4.85),
				Color3.fromRGB(255, 215, 60), Enum.PartType.Ball)
		end
		-- Topinho e ponta
		peca("ItemGuardaChuvaTopo", Vector3.new(1.7, 0.8, 1.7), Vector3.new(0, 6.85, 0),
			vermelho, Enum.PartType.Ball)
		peca("ItemGuardaChuvaPonta", Vector3.new(0.4, 1.5, 0.4), Vector3.new(0, 7.7, 0),
			Color3.fromRGB(255, 215, 60))
		-- Haste central fina, visivel sob a cupula aberta
		peca("ItemGuardaChuvaHaste", Vector3.new(0.42, 5.6, 0.42), Vector3.new(0, 3.9, 0),
			corMadeiraEscura)
		-- Cabo curvo em J (curva de segmentinhos)
		for i = 0, 6 do
			local a = math.pi + i / 6 * math.pi
			peca("ItemGuardaChuvaCaboJ", Vector3.new(0.58, 0.58, 0.58),
				Vector3.new(0.85 + math.cos(a) * 0.85, 1.15 + math.sin(a) * 0.85, 0),
				corMadeiraEscura, Enum.PartType.Ball)
		end
		peca("ItemGuardaChuvaCaboPonta", Vector3.new(0.5, 1.1, 0.5),
			Vector3.new(1.7, 1.55, 0), corMadeiraEscura)
	end)
	-- Pote de mel: vidro ambar, tampa, rotulo e colher de mel
	criarItemNuvem("itemMel", "nomeMel", Vector3.new(40, 0, 38), function(peca, cilindroEmPe)
		cilindroEmPe(peca("ItemMelConteudo", Vector3.new(3.8, 3.1, 3.1), Vector3.new(0, 2.1, 0),
			Color3.fromRGB(245, 165, 40), Enum.PartType.Cylinder))
		cilindroEmPe(peca("ItemMelVidro", Vector3.new(4.3, 3.6, 3.6), Vector3.new(0, 2.25, 0),
			Color3.fromRGB(255, 230, 180), Enum.PartType.Cylinder, 0.4))
		cilindroEmPe(peca("ItemMelTampa", Vector3.new(0.9, 3.9, 3.9), Vector3.new(0, 4.7, 0),
			Color3.fromRGB(160, 100, 55), Enum.PartType.Cylinder))
		peca("ItemMelRotulo", Vector3.new(2.3, 1.8, 0.25), Vector3.new(0, 2.1, -1.82),
			Color3.fromRGB(255, 248, 230))
		peca("ItemMelAbelha", Vector3.new(1.1, 1.1, 0.5), Vector3.new(0, 2.1, -2),
			Color3.fromRGB(255, 205, 60), Enum.PartType.Ball)
		local colher = peca("ItemMelColher", Vector3.new(0.45, 5.2, 0.45), Vector3.new(2.9, 3.4, 0),
			corMadeira)
		colher.CFrame = CFrame.new(colher.Position) * CFrame.Angles(0, 0, math.rad(-22))
		peca("ItemMelColherPonta", Vector3.new(1.6, 1.9, 1.6), Vector3.new(3.9, 5.9, 0),
			Color3.fromRGB(245, 165, 40), Enum.PartType.Ball)
	end)

	-- Arco-iris do final (escondido ate o ultimo espirro): arcos
	-- coloridos de bolinhas sobre o jardim, de frente para a chegada
	local arcoIrisPecas = {}
	local coresArcoIris = {
		Color3.fromRGB(240, 80, 80), Color3.fromRGB(245, 150, 60),
		Color3.fromRGB(250, 215, 70), Color3.fromRGB(95, 205, 110),
		Color3.fromRGB(90, 170, 245), Color3.fromRGB(165, 120, 235),
	}
	for faixa, cor in ipairs(coresArcoIris) do
		local raio = 36 - (faixa - 1) * 2.4
		for i = 0, 26 do
			local a = math.pi * (i / 26)
			local seg = parte("ArcoIris", Vector3.new(3.1, 3.1, 2.2),
				Vector3.new(math.cos(a) * raio, math.sin(a) * raio * 0.72 + 1, 26),
				cor, Enum.PartType.Ball)
			seg.CanCollide = false
			seg.Transparency = 1
			table.insert(arcoIrisPecas, seg)
		end
	end

	-- Estrela da aventura (final)
	local estrelaNuvem = parte("EstrelaNuvem", Vector3.new(1, 1, 1), Vector3.new(0, 14, 0), Color3.fromRGB(255, 215, 60))
	estrelaNuvem.CanCollide = false
	estrelaNuvem.Transparency = 1
	local bbEstrelaNuvem = Instance.new("BillboardGui")
	bbEstrelaNuvem.Size = UDim2.new(0, 130, 0, 130)
	bbEstrelaNuvem.AlwaysOnTop = true
	bbEstrelaNuvem.MaxDistance = 80
	bbEstrelaNuvem.Enabled = false
	bbEstrelaNuvem.Parent = estrelaNuvem
	local rotuloEstrelaNuvem = Instance.new("TextLabel")
	rotuloEstrelaNuvem.Size = UDim2.fromScale(1, 1)
	rotuloEstrelaNuvem.BackgroundTransparency = 1
	rotuloEstrelaNuvem.Font = Enum.Font.FredokaOne
	rotuloEstrelaNuvem.TextScaled = true
	rotuloEstrelaNuvem.Text = "⭐"
	rotuloEstrelaNuvem.Parent = bbEstrelaNuvem

	deslocamentoAtual = Vector3.zero
	-- Portal de voltar junto a cerca do canto da frente, virado de
	-- lado (90 graus) para ficar de frente para quem esta na area
	criarPortal(OFFSET_NUVEM + Vector3.new(-50, 0, -40), Color3.fromRGB(150, 220, 150), "voltar",
		Vector3.new(0, 3, -104), Vector3.new(0, 0, 1), "boasVindas", 90)

	-- Anel de entrega sob o Pompom: so acende quando e a vez de entregar
	local anelEntregaNuvem = parte("AnelEntregaNuvem", Vector3.new(0.5, 17, 17), OFFSET_NUVEM + Vector3.new(0, 0.25, 4),
		Color3.fromRGB(255, 215, 60), Enum.PartType.Cylinder)
	anelEntregaNuvem.CFrame = CFrame.new(anelEntregaNuvem.Position) * CFrame.Angles(0, 0, math.rad(90))
	anelEntregaNuvem.CanCollide = false
	local discoEntregaNuvem = parte("DiscoEntregaNuvem", Vector3.new(1, 14.5, 14.5), OFFSET_NUVEM + Vector3.new(0, 0.55, 4),
		Color3.fromRGB(120, 210, 255), Enum.PartType.Cylinder)
	discoEntregaNuvem.CFrame = CFrame.new(discoEntregaNuvem.Position) * CFrame.Angles(0, 0, math.rad(90))
	discoEntregaNuvem.CanCollide = false
	local luzEntregaNuvem = Instance.new("PointLight")
	luzEntregaNuvem.Color = Color3.fromRGB(140, 215, 255)
	luzEntregaNuvem.Brightness = 1.6
	luzEntregaNuvem.Range = 18
	luzEntregaNuvem.Enabled = false
	luzEntregaNuvem.Parent = discoEntregaNuvem
	local bbEntregaNuvem = Instance.new("BillboardGui")
	bbEntregaNuvem.Size = UDim2.new(0, 120, 0, 32)
	bbEntregaNuvem.StudsOffset = Vector3.new(0, 3, 0)
	bbEntregaNuvem.AlwaysOnTop = true
	bbEntregaNuvem.MaxDistance = 70
	bbEntregaNuvem.Enabled = false
	bbEntregaNuvem.Parent = discoEntregaNuvem
	local textoEntregaNuvem = Instance.new("TextLabel")
	textoEntregaNuvem.Size = UDim2.fromScale(1, 1)
	textoEntregaNuvem.BackgroundColor3 = Color3.fromRGB(30, 90, 150)
	textoEntregaNuvem.BackgroundTransparency = 0.15
	textoEntregaNuvem.Font = Enum.Font.FredokaOne
	textoEntregaNuvem.TextScaled = true
	textoEntregaNuvem.TextColor3 = Color3.new(1, 1, 1)
	textoEntregaNuvem.TextStrokeTransparency = 0
	registrarTexto(textoEntregaNuvem, "entregarRotulo")
	textoEntregaNuvem.Parent = bbEntregaNuvem

	-- Estado da aventura (compartilhado no servidor, como a Chaleira)
	local aventuraNuvem = {
		fase = 0, -- 0 espera, 1 intro, 2 cheiros, 3 coleta, 4 final
		descobertas = 0,
		coletados = 0,
		geracao = 0,
		participantes = {},
		cheirando = false,
	}
	-- Guia visual: so acende a area de acao da vez
	local function acenderNuvem(pecas, bb, luz, ativo)
		for _, peca in ipairs(pecas) do
			peca.Material = ativo and Enum.Material.Neon or Enum.Material.SmoothPlastic
			peca.Transparency = ativo and 0 or 0.6
		end
		if bb then bb.Enabled = ativo end
		if luz then luz.Enabled = ativo end
	end
	local function atualizarGuiaNuvem(t)
		acenderNuvem({ botaoChamar, anelChamar }, bbChamar, luzChamar, aventuraNuvem.fase == 0)
		if aventuraNuvem.fase == 0 then
			luzChamar.Brightness = 1.2 + math.sin(t * 3.2) * 0.45
		end
		for _, estacao in ipairs(estacoesCheiros) do
			local ativa = aventuraNuvem.fase == 2 and not estacao.descoberta
			acenderNuvem({ estacao.tapete, estacao.anel }, estacao.bb, estacao.luz, ativa)
			if ativa then
				estacao.luz.Brightness = 1.5 + math.sin(t * 3.4) * 0.55
			end
		end
		local entregar = aventuraNuvem.fase == 3 and aventuraNuvem.coletados >= 4
		acenderNuvem({ discoEntregaNuvem, anelEntregaNuvem }, bbEntregaNuvem, luzEntregaNuvem, entregar)
		if entregar then
			luzEntregaNuvem.Brightness = 1.6 + math.sin(t * 3.4) * 0.6
		end
	end
	local pompomCentro = OFFSET_NUVEM + Vector3.new(0, 15, 10)
	local pompomAlvo = pompomCentro
	local sacudindoAte = 0
	local floresBalancandoAte = 0
	local floresAbertas = false

	local function hudNuvem(jogador, texto)
		local dados = garantirProgresso(jogador)
		dados.feedback = (dados.feedback or 0) + 1
		dados.rotulo.Text = texto
	end
	local function hudTodosNuvem(montarTexto)
		for jogador in pairs(aventuraNuvem.participantes) do
			hudNuvem(jogador, montarTexto(jogador))
		end
	end
	local function textoMissaoNuvem(jogador)
		if aventuraNuvem.fase == 2 then
			return string.format(T(jogador, "cheirosMissao"), aventuraNuvem.descobertas)
		elseif aventuraNuvem.fase == 3 then
			if aventuraNuvem.coletados >= 4 then
				return T(jogador, "nuvemEntregarMissao")
			end
			local atual = itensNuvem[aventuraNuvem.coletados + 1]
			return string.format(T(jogador, "nuvemColetaMissao"),
				atual and T(jogador, atual.chaveNome) or "", aventuraNuvem.coletados)
		elseif aventuraNuvem.fase == 4 then
			return T(jogador, "nuvemVitoria")
		end
		return T(jogador, "nuvemMissao")
	end

	-- Espirro: Pompom sacode, chuva de gotinhas cai e as flores
	-- balancam. forca 0 = sem espirro; chuva colorida no espirro
	-- gigante (polen) e no final.
	local function espirrar(forca, colorida)
		if forca <= 0 then
			return
		end
		sacudindoAte = os.clock() + 0.7 + forca * 0.35
		floresBalancandoAte = os.clock() + 2.2
		local Debris = game:GetService("Debris")
		local quantidade = 30 + forca * 35
		for _ = 1, quantidade do
			local cor = colorida and Color3.fromHSV(math.random(), 0.65, 1)
				or Color3.fromRGB(140, 200, 250)
			local gotinha = parte("GotinhaEspirro", Vector3.new(0.45, 0.7, 0.45),
				pompomCentro + Vector3.new(math.random(-16, 16), math.random(-3, 2), math.random(-12, 8)),
				cor, Enum.PartType.Ball)
			gotinha.Anchored = false
			gotinha.CanCollide = false
			gotinha.AssemblyLinearVelocity = Vector3.new(math.random(-4, 4), -6, math.random(-9, -3))
			Debris:AddItem(gotinha, 3)
		end
	end

	local function resetarNuvem()
		aventuraNuvem.geracao += 1
		aventuraNuvem.fase = 0
		aventuraNuvem.descobertas = 0
		aventuraNuvem.coletados = 0
		aventuraNuvem.cheirando = false
		for _, estacao in ipairs(estacoesCheiros) do
			estacao.descoberta = false
		end
		pompomAlvo = OFFSET_NUVEM + Vector3.new(0, 15, 10)
		bbPompom.Enabled = false
		bbEstrelaNuvem.Enabled = false
		estrelaNuvem.Transparency = 1
		for _, item in ipairs(itensNuvem) do
			item.coletado = false
			mostrarItemNuvem(item, false)
		end
		for _, p in ipairs(arcoIrisPecas) do
			p.Transparency = 1
		end
		floresAbertas = false
		for _, flor in ipairs(floresJardim) do
			flor.parte.Size = flor.tamanhoBase
			flor.parte.Position = flor.base
		end
		itemTextoPompom.chave = "pompomOi"
		atualizarTextosDinamicos()
	end

	local function iniciarAto3Nuvem()
		aventuraNuvem.fase = 3
		pompomAlvo = OFFSET_NUVEM + Vector3.new(0, 10, 8)
		-- Itens um de cada vez: so o primeiro aparece
		for i, item in ipairs(itensNuvem) do
			mostrarItemNuvem(item, i == 1)
		end
		itensNuvem[1].particulas:Emit(28)
		hudTodosNuvem(function(jogador)
			return string.format(T(jogador, "nuvemColetaMissao"), T(jogador, itensNuvem[1].chaveNome), 0)
		end)
	end

	local function finalizarNuvem(geracao)
		aventuraNuvem.fase = 4
		-- Ultimo espirro: chuva colorida que vira arco-iris
		espirrar(3, true)
		task.delay(0.9, function()
			if geracao ~= aventuraNuvem.geracao then
				return
			end
			for _, p in ipairs(arcoIrisPecas) do
				p.Transparency = 0.12
			end
			-- Flores abrem coloridas sob o arco-iris
			floresAbertas = true
			for _, flor in ipairs(floresJardim) do
				flor.parte.Size = flor.tamanhoBase * 1.9
			end
		end)
		itemTextoPompom.chave = "pompomFinal"
		atualizarTextosDinamicos()
		bbPompom.Enabled = true
		estrelaNuvem.Transparency = 0
		bbEstrelaNuvem.Enabled = true
		hudTodosNuvem(function(jogador)
			return T(jogador, "nuvemVitoria")
		end)
		for jogador in pairs(aventuraNuvem.participantes) do
			if jogador.Character then
				comemorar(jogador.Character)
			end
			marcarAventuraConcluida(jogador, "nuvem")
		end
		task.delay(11, function()
			if geracao == aventuraNuvem.geracao and aventuraNuvem.fase == 4 then
				resetarNuvem()
				hudTodosNuvem(function(jogador)
					return T(jogador, "nuvemMissao")
				end)
			end
		end)
	end

	local function iniciarIntroNuvem(jogador)
		aventuraNuvem.participantes[jogador] = true
		if aventuraNuvem.fase ~= 0 then
			hudNuvem(jogador, textoMissaoNuvem(jogador))
			return
		end
		aventuraNuvem.fase = 1
		print("[Nuvem] Ato 1 disparado para " .. jogador.Name)
		aventuraNuvem.geracao += 1
		local geracao = aventuraNuvem.geracao
		-- Pompom desce para perto do jardim e espirra
		pompomAlvo = OFFSET_NUVEM + Vector3.new(0, 10.5, 8)
		itemTextoPompom.chave = "pompomOi"
		atualizarTextosDinamicos()
		task.spawn(function()
			task.wait(1.8)
			if geracao ~= aventuraNuvem.geracao then
				return
			end
			espirrar(2, false)
			bbPompom.Enabled = true
			task.wait(3)
			if geracao ~= aventuraNuvem.geracao then
				return
			end
			aventuraNuvem.fase = 2
			hudTodosNuvem(function(j)
				return string.format(T(j, "cheirosMissao"), 0)
			end)
		end)
	end

	-- Ato 1 so comeca ao pisar no botao CHAMAR O POMPOM
	local function aoChamarPompom(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if jogador then
			iniciarIntroNuvem(jogador)
		end
	end
	botaoChamar.Touched:Connect(aoChamarPompom)
	registrarBotaoPulo(botaoChamar, 5.5, aoChamarPompom)

	-- Ato 2: pisar no tapete chama o Pompom para cheirar a estacao
	for _, estacao in ipairs(estacoesCheiros) do
		local function aoCheirarEstacao(toque)
			local personagem = toque.Parent
			local jogador = personagem and Players:GetPlayerFromCharacter(personagem)
			if not jogador or aventuraNuvem.fase ~= 2 or aventuraNuvem.cheirando then
				return
			end
			aventuraNuvem.participantes[jogador] = true
			aventuraNuvem.cheirando = true
			local geracao = aventuraNuvem.geracao
			-- Pompom voa ate cima da estacao para cheirar
			pompomAlvo = OFFSET_NUVEM + estacao.posicao + Vector3.new(0, 10, 2)
			task.spawn(function()
				task.wait(1.9)
				if geracao ~= aventuraNuvem.geracao or aventuraNuvem.fase ~= 2 then
					aventuraNuvem.cheirando = false
					return
				end
				espirrar(estacao.forca, estacao.forca >= 3)
				if estacao.forca > 0 and personagem then
					comemorar(personagem)
				end
				local novaDescoberta = not estacao.descoberta
				if novaDescoberta then
					estacao.descoberta = true
					aventuraNuvem.descobertas += 1
				end
				hudTodosNuvem(function(j)
					return T(j, estacao.chaveHud)
				end)
				task.wait(2.4)
				if geracao ~= aventuraNuvem.geracao then
					return
				end
				pompomAlvo = OFFSET_NUVEM + Vector3.new(0, 10.5, 8)
				aventuraNuvem.cheirando = false
				if aventuraNuvem.descobertas >= 3 and aventuraNuvem.fase == 2 then
					hudTodosNuvem(function(j)
						return T(j, "teoDescoberta")
					end)
					task.delay(2.6, function()
						if geracao == aventuraNuvem.geracao and aventuraNuvem.fase == 2 then
							iniciarAto3Nuvem()
						end
					end)
				elseif aventuraNuvem.fase == 2 then
					hudTodosNuvem(function(j)
						return string.format(T(j, "cheirosMissao"), aventuraNuvem.descobertas)
					end)
				end
			end)
		end
		estacao.tapete.Touched:Connect(aoCheirarEstacao)
		registrarBotaoPulo(estacao.tapete, 5, aoCheirarEstacao)
	end

	-- Coleta dos itens e entrega ao Pompom (zona sob ele)
	for indiceItem, item in ipairs(itensNuvem) do
		for _, peca in ipairs(item.pecas) do
			peca.Touched:Connect(function(toque)
				local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
				-- So o item da vez pode ser pego (os outros nem aparecem)
				if not jogador or aventuraNuvem.fase ~= 3 or item.coletado
					or indiceItem ~= aventuraNuvem.coletados + 1 then
					return
				end
				item.coletado = true
				aventuraNuvem.coletados += 1
				aventuraNuvem.participantes[jogador] = true
				mostrarItemNuvem(item, false)
				if aventuraNuvem.coletados >= 4 then
					hudTodosNuvem(function(j)
						return T(j, "nuvemEntregarMissao")
					end)
				else
					-- Surge o proximo item, com faisquinha
					local proximo = itensNuvem[aventuraNuvem.coletados + 1]
					mostrarItemNuvem(proximo, true)
					proximo.particulas:Emit(28)
					hudTodosNuvem(function(j)
						return string.format(T(j, "itemPegouProximo"),
							T(j, item.chaveNome), T(j, proximo.chaveNome), aventuraNuvem.coletados)
					end)
				end
			end)
		end
	end
	local zonaPompom = parte("ZonaEntregaPompom", Vector3.new(20, 10, 14),
		OFFSET_NUVEM + Vector3.new(0, 4, 4), Color3.fromRGB(170, 220, 255))
	zonaPompom.Transparency = 1
	zonaPompom.CanCollide = false
	zonaPompom.CanQuery = false
	local function aoEntregarPompom(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if not jogador or aventuraNuvem.fase ~= 3 or aventuraNuvem.coletados < 4 then
			return
		end
		aventuraNuvem.participantes[jogador] = true
		finalizarNuvem(aventuraNuvem.geracao)
	end
	zonaPompom.Touched:Connect(aoEntregarPompom)
	registrarBotaoPulo(zonaPompom, 8, aoEntregarPompom)

	-- Animacao: Pompom flutuando/balancando (sacode no espirro),
	-- botao pulsando, itens flutuando e flores balancando
	RunService.Heartbeat:Connect(function(dt)
		local t = os.clock()
		pompomCentro = pompomCentro:Lerp(pompomAlvo, math.min(1, dt * 1.4))
		local bob = math.sin(t * 1.6) * 0.55
		local sacode = 0
		if t < sacudindoAte then
			sacode = math.sin(t * 38) * 0.5
		end
		for _, item in ipairs(pompomGrupo) do
			item.parte.Position = pompomCentro + item.desloc
				+ Vector3.new(sacode, bob + math.abs(sacode) * 0.5, 0)
		end
		local pulso = 10 + math.sin(t * 3.2) * 0.6
		botaoChamar.Size = Vector3.new(1, pulso, pulso)
		atualizarGuiaNuvem(t)
		if aventuraNuvem.fase == 3 then
			for indiceItem, item in ipairs(itensNuvem) do
				if not item.coletado and indiceItem == aventuraNuvem.coletados + 1 then
					local sobe = math.sin(t * 2.2 + item.fase) * 0.45 + 0.45
					for _, p in ipairs(item.pecas) do
						p.Position = item.bases[p] + Vector3.new(0, sobe, 0)
					end
				end
			end
		end
		if t < floresBalancandoAte then
			for _, flor in ipairs(floresJardim) do
				flor.parte.Position = flor.base
					+ Vector3.new(math.sin(t * 9 + flor.fase) * 0.35, 0, 0)
			end
		elseif not floresAbertas then
			for _, flor in ipairs(floresJardim) do
				if flor.parte.Position ~= flor.base then
					flor.parte.Position = flor.base
				end
			end
		end
	end)
end

print("[Nuvem] area pronta: jardim, Pompom, cheiros e arco-iris registrados")
deslocamentoAtual = Vector3.zero

-- Dragao da Chaleira: area jogavel em 3 atos ----------------------------
-- Ato 1: a chaleira treme, a tampa pula e o Brasa aparece.
-- Ato 2: mini-game do sopro (pisar em SOPRAR com o marcador na zona
-- verde = sopro suave; na vermelha o paozinho faz "toc!").
-- Ato 3: Sol chega no portao, coleta de 4 itens, entrega na mesa e o
-- pao em forma de dragao sai do forno. Depois a area reseta.
do
	deslocamentoAtual = OFFSET_CHALEIRA
	parte("ChaoChaleira", Vector3.new(165, 1, 150), Vector3.new(0, -0.45, 4), Color3.fromRGB(150, 215, 130))
	placaComTexto(Vector3.new(0, 19, 44), Vector3.new(34, 7, 1), "chaleira",
		Color3.fromRGB(150, 105, 65), Color3.fromRGB(255, 248, 220))
	parte("PlacaChaleiraPosteEsq", Vector3.new(1.2, 24, 1.2), Vector3.new(-14, 12, 44), corMadeiraEscura)
	parte("PlacaChaleiraPosteDir", Vector3.new(1.2, 24, 1.2), Vector3.new(14, 12, 44), corMadeiraEscura)

	-- Cerca do quintal (abertura no portao, canto direito da frente)
	trechoCerca(-72, -48, 26, -48)
	trechoCerca(42, -48, 72, -48)
	trechoCerca(-72, -48, -72, 64)
	trechoCerca(72, -48, 72, 64)
	trechoCerca(-72, 64, 72, 64)
	-- Arvores so nos cantos, longe dos itens
	arvore(-63, 54, 1.1)
	arvore(63, 55, 1)
	arvore(-65, -18, 0.95) -- longe do portal de voltar (-50,-40)
	arvore(65, 2, 1.05)

	-- Portaozinho onde a Sol aparece
	for _, lado in ipairs({ -1, 1 }) do
		parte("PortaoChaleiraPoste", Vector3.new(1, 7, 1), Vector3.new(34 + lado * 8, 3.5, -48), corMadeiraEscura)
		local bola = parte("PortaoChaleiraBola", Vector3.new(1.5, 1.5, 1.5), Vector3.new(34 + lado * 8, 7.4, -48), Color3.fromRGB(255, 180, 90))
		bola.Shape = Enum.PartType.Ball
	end
	parte("PortaoChaleiraViga", Vector3.new(17, 1, 1), Vector3.new(34, 6.8, -48), corMadeira)

	-- Tapete de chegada
	local chegada = parte("ChegadaChaleira", Vector3.new(0.35, 9, 9), Vector3.new(0, 0.2, -38), Color3.fromRGB(240, 225, 180))
	chegada.Shape = Enum.PartType.Cylinder
	chegada.CFrame = CFrame.new(chegada.Position) * CFrame.Angles(0, 0, math.rad(90))
	chegada.CanCollide = false

	-- Chaleira gigante no centro (grupo que treme no Ato 1)
	local chaleiraGrupo = {} -- { parte, base (posicao local) }
	local function pecaChaleira(nome, tamanho, posicao, cor, forma)
		local p = parte(nome, tamanho, posicao, cor)
		if forma then
			p.Shape = forma
		end
		table.insert(chaleiraGrupo, { parte = p, base = posicao })
		return p
	end
	local metal = Color3.fromRGB(205, 85, 70)
	local metalEscuro = Color3.fromRGB(165, 60, 52)
	-- Base plana + corpo bojudo achatado + gargalo
	local baseChaleira = pecaChaleira("ChaleiraBase", Vector3.new(1.6, 12.5, 12.5), Vector3.new(0, 0.8, 8), metalEscuro, Enum.PartType.Cylinder)
	baseChaleira.CFrame = CFrame.new(baseChaleira.Position) * CFrame.Angles(0, 0, math.rad(90))
	pecaChaleira("ChaleiraCorpo", Vector3.new(16, 10.5, 16), Vector3.new(0, 5.6, 8), metal, Enum.PartType.Ball)
	pecaChaleira("ChaleiraBarriga", Vector3.new(13, 7, 13), Vector3.new(0, 3.6, 8), metal, Enum.PartType.Ball)
	local gargalo = pecaChaleira("ChaleiraGargalo", Vector3.new(2.2, 8.6, 8.6), Vector3.new(0, 10.6, 8), metalEscuro, Enum.PartType.Cylinder)
	gargalo.CFrame = CFrame.new(gargalo.Position) * CFrame.Angles(0, 0, math.rad(90))
	-- Tampa em cupula com pegador redondo (grupo que pula no Ato 1)
	local tampaPecas = {}
	local tampa = pecaChaleira("ChaleiraTampa", Vector3.new(8.2, 2.6, 8.2), Vector3.new(0, 12.2, 8), metalEscuro, Enum.PartType.Ball)
	table.insert(tampaPecas, { parte = tampa, desloc = Vector3.zero })
	local pegador = pecaChaleira("ChaleiraPegador", Vector3.new(2.2, 2.2, 2.2), Vector3.new(0, 14.1, 8), corMadeiraEscura, Enum.PartType.Ball)
	table.insert(tampaPecas, { parte = pegador, desloc = Vector3.new(0, 1.9, 0) })
	-- Bico curvo para cima (3 cilindros em angulo crescente, lado esquerdo)
	local bico1 = pecaChaleira("ChaleiraBicoBase", Vector3.new(6, 3.4, 3.4), Vector3.new(-8.2, 5.2, 8), metal, Enum.PartType.Cylinder)
	bico1.CFrame = CFrame.new(bico1.Position) * CFrame.Angles(0, 0, math.rad(115))
	local bico2 = pecaChaleira("ChaleiraBicoMeio", Vector3.new(5.4, 2.7, 2.7), Vector3.new(-11.2, 7.6, 8), metal, Enum.PartType.Cylinder)
	bico2.CFrame = CFrame.new(bico2.Position) * CFrame.Angles(0, 0, math.rad(135))
	local bico3 = pecaChaleira("ChaleiraBicoPonta", Vector3.new(3.6, 2.1, 2.1), Vector3.new(-12.6, 10.2, 8), metalEscuro, Enum.PartType.Cylinder)
	bico3.CFrame = CFrame.new(bico3.Position) * CFrame.Angles(0, 0, math.rad(158))
	-- Alca larga em arco por cima (segmentos seguindo um semicirculo)
	for i = 0, 8 do
		local a = math.pi * (i / 8)
		local hx = math.cos(a) * 8.6
		local hy = 9.5 + math.sin(a) * 6.4
		local seg = pecaChaleira("ChaleiraAlca", Vector3.new(3.4, 1.25, 1.25), Vector3.new(hx, hy, 8), corMadeiraEscura, Enum.PartType.Cylinder)
		seg.CFrame = CFrame.new(seg.Position) * CFrame.Angles(0, 0, a + math.pi / 2)
	end
	-- Tres bolinhas grandes na lateral (como no livro)
	for _, dx in ipairs({ -4.4, 0, 4.4 }) do
		local bolinha = pecaChaleira("ChaleiraBolinha", Vector3.new(2.3, 2.3, 1.1), Vector3.new(dx, 5.4, 0.6), Color3.fromRGB(255, 235, 190), Enum.PartType.Ball)
		bolinha.CanCollide = false
	end

	-- Brasa, o dragaozinho (grupo movel; comeca escondido na chaleira)
	local brasaGrupo = {} -- { parte, deslocamento local }
	local function pecaBrasa(nome, tamanho, desloc, cor, forma)
		local p = parte(nome, tamanho, Vector3.new(0, 6, 8) + desloc, cor)
		if forma then
			p.Shape = forma
		end
		p.CanCollide = false
		table.insert(brasaGrupo, { parte = p, desloc = desloc })
		return p
	end
	local verdeBrasa = Color3.fromRGB(235, 95, 55) -- vermelho-alaranjado do livro/video
	local verdeEscuro = Color3.fromRGB(190, 60, 40)
	local cremeBrasa = Color3.fromRGB(255, 240, 200)
	local laranjaBrasa = Color3.fromRGB(255, 160, 80)
	-- Corpo oval + cabeca separada por pescoco (nao vira uma bola so)
	pecaBrasa("BrasaCorpo", Vector3.new(3.2, 3.6, 3.4), Vector3.new(0, -0.2, 0.4), verdeBrasa, Enum.PartType.Ball)
	pecaBrasa("BrasaPescoco", Vector3.new(1.9, 1.8, 1.9), Vector3.new(0, 1.7, -0.2), verdeBrasa, Enum.PartType.Ball)
	local brasaCabeca = pecaBrasa("BrasaCabeca", Vector3.new(3.6, 3.1, 3.3), Vector3.new(0, 3.1, -0.3), verdeBrasa, Enum.PartType.Ball)
	-- Barriga clara segmentada
	for i = 0, 2 do
		pecaBrasa("BrasaBarriga", Vector3.new(2.1 - i * 0.25, 0.95, 1.1),
			Vector3.new(0, -1.25 + i * 1.05, -1.35 + i * 0.12), cremeBrasa, Enum.PartType.Ball)
	end
	-- Focinho claro saliente, narinas e sorrisinho
	pecaBrasa("BrasaFocinho", Vector3.new(2.3, 1.5, 1.9), Vector3.new(0, 2.55, -1.95), Color3.fromRGB(255, 205, 160), Enum.PartType.Ball)
	pecaBrasa("BrasaQueixo", Vector3.new(1.7, 0.8, 1.4), Vector3.new(0, 1.95, -1.8), cremeBrasa, Enum.PartType.Ball)
	for _, lado in ipairs({ -1, 1 }) do
		pecaBrasa("BrasaNarina", Vector3.new(0.34, 0.34, 0.3), Vector3.new(lado * 0.55, 2.95, -2.75), verdeEscuro, Enum.PartType.Ball)
		-- Olhoes brancos com pupila e brilho
		pecaBrasa("BrasaOlhoBranco", Vector3.new(1.05, 1.25, 0.7), Vector3.new(lado * 1.05, 3.75, -1.65), Color3.new(1, 1, 1), Enum.PartType.Ball)
		pecaBrasa("BrasaOlho", Vector3.new(0.55, 0.7, 0.4), Vector3.new(lado * 1.05, 3.7, -2.0), Color3.fromRGB(35, 35, 45), Enum.PartType.Ball)
		pecaBrasa("BrasaOlhoBrilho", Vector3.new(0.22, 0.22, 0.2), Vector3.new(lado * 0.88, 3.95, -2.18), Color3.new(1, 1, 1), Enum.PartType.Ball)
		pecaBrasa("BrasaBochecha", Vector3.new(0.95, 0.6, 0.4), Vector3.new(lado * 1.7, 2.85, -1.45), Color3.fromRGB(255, 160, 145), Enum.PartType.Ball)
		-- Chifre redondo curvado (dois segmentos bege)
		local chifre = pecaBrasa("BrasaChifre", Vector3.new(1.7, 0.62, 0.62), Vector3.new(lado * 1.25, 4.95, 0.35), Color3.fromRGB(245, 230, 195), Enum.PartType.Cylinder)
		chifre.CFrame = CFrame.new(chifre.Position) * CFrame.Angles(math.rad(-18), 0, math.rad(90 + lado * 28))
		pecaBrasa("BrasaChifrePonta", Vector3.new(0.62, 0.62, 0.62), Vector3.new(lado * 1.85, 5.55, 0.65), Color3.fromRGB(245, 230, 195), Enum.PartType.Ball)
		-- Orelhinha de dragao
		local orelha = pecaBrasa("BrasaOrelha", Vector3.new(1.5, 1.1, 0.3), Vector3.new(lado * 2.0, 3.9, 0.2), laranjaBrasa, Enum.PartType.Ball)
		orelha.CFrame = CFrame.new(orelha.Position) * CFrame.Angles(0, math.rad(lado * -35), math.rad(lado * 30))
		-- Asa grande levantada nas costas: membrana + bracinho
		local asa = pecaBrasa("BrasaAsa", Vector3.new(4.2, 3.0, 0.35), Vector3.new(lado * 3.1, 2.2, 1.5), laranjaBrasa, Enum.PartType.Ball)
		asa.CFrame = CFrame.new(asa.Position) * CFrame.Angles(math.rad(-12), math.rad(lado * -30), math.rad(lado * 38))
		local asaBraco = pecaBrasa("BrasaAsaBraco", Vector3.new(3.6, 0.55, 0.55), Vector3.new(lado * 2.5, 3.1, 1.3), verdeEscuro, Enum.PartType.Cylinder)
		asaBraco.CFrame = CFrame.new(asaBraco.Position) * CFrame.Angles(0, math.rad(lado * -25), math.rad(90 + lado * 42))
		-- Bracinho com maozinha e pezinho com dedinhos
		local braco = pecaBrasa("BrasaBraco", Vector3.new(1.9, 0.65, 0.65), Vector3.new(lado * 1.95, 0.35, -0.9), verdeBrasa, Enum.PartType.Cylinder)
		braco.CFrame = CFrame.new(braco.Position) * CFrame.Angles(math.rad(20), 0, math.rad(90 + lado * 55))
		pecaBrasa("BrasaMao", Vector3.new(0.85, 0.85, 0.85), Vector3.new(lado * 2.55, -0.35, -1.25), verdeBrasa, Enum.PartType.Ball)
		pecaBrasa("BrasaPe", Vector3.new(1.15, 0.8, 1.7), Vector3.new(lado * 1.25, -2.05, -1.0), verdeEscuro, Enum.PartType.Ball)
		for d = -1, 1 do
			pecaBrasa("BrasaDedoPe", Vector3.new(0.38, 0.38, 0.55),
				Vector3.new(lado * 1.25 + d * 0.42, -2.2, -1.95), cremeBrasa, Enum.PartType.Ball)
		end
	end
	-- Espinhos laranja no dorso (cabeca ate a cauda)
	for i = 0, 4 do
		local espinho = pecaBrasa("BrasaEspinho", Vector3.new(0.75, 1.15 - i * 0.12, 0.4),
			Vector3.new(0, 4.75 - i * 1.35, 0.55 + i * 0.42), laranjaBrasa, Enum.PartType.Ball)
		espinho.CFrame = CFrame.new(espinho.Position) * CFrame.Angles(math.rad(18 + i * 8), 0, 0)
	end
	-- Cauda grossa enrolada ao lado, visivel de frente, ponta em leque
	for i = 0, 9 do
		local a = i / 9 * math.pi * 1.55
		local raio = 2.5 - i * 0.1
		pecaBrasa("BrasaCauda", Vector3.new(1.05 - i * 0.05, 1.05 - i * 0.05, 1.05 - i * 0.05),
			Vector3.new(1.4 + math.cos(a) * raio, -2.15 + math.sin(i * 0.9) * 0.18, 0.9 + math.sin(a) * raio * 0.8),
			verdeEscuro, Enum.PartType.Ball)
	end
	local pontaCaudaBrasa = pecaBrasa("BrasaCaudaPonta", Vector3.new(1.7, 1.5, 0.4),
		Vector3.new(3.6, -1.55, -1.15), laranjaBrasa, Enum.PartType.Ball)
	pontaCaudaBrasa.CFrame = CFrame.new(pontaCaudaBrasa.Position) * CFrame.Angles(0, math.rad(-30), math.rad(-25))
	-- Balao do Brasa (texto muda por ato, sempre no idioma selecionado)
	local bbBrasa = Instance.new("BillboardGui")
	bbBrasa.Size = UDim2.new(0, 230, 0, 46)
	bbBrasa.StudsOffset = Vector3.new(0, 4.2, 0)
	bbBrasa.AlwaysOnTop = false
	bbBrasa.MaxDistance = 80
	bbBrasa.Enabled = false
	bbBrasa.Parent = brasaCabeca
	local rotuloBrasa = Instance.new("TextLabel")
	rotuloBrasa.Size = UDim2.fromScale(1, 1)
	rotuloBrasa.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
	rotuloBrasa.BackgroundTransparency = 0.25
	rotuloBrasa.Font = Enum.Font.FredokaOne
	rotuloBrasa.TextScaled = true
	rotuloBrasa.TextWrapped = true
	rotuloBrasa.TextColor3 = Color3.new(1, 1, 1)
	rotuloBrasa.Parent = bbBrasa
	local itemTextoBrasa = { rotulo = rotuloBrasa, chave = "brasaOi" }
	rotuloBrasa.Text = TEXTOS[idiomaMundo].brasaOi
	table.insert(textosDinamicos, itemTextoBrasa)

	-- Nina e Teo da area, de frente para quem chega
	local function npcSimples(base, ehNina)
		if ehNina then
			local marrom = Color3.fromRGB(150, 105, 70)
			local claro = Color3.fromRGB(190, 145, 100)
			pecaNpc("NinaChaleiraCorpo", Vector3.new(3.4, 2.6, 4.2), base + Vector3.new(0, 1.7, 0), marrom, Enum.PartType.Ball)
			pecaNpc("NinaChaleiraCabeca", Vector3.new(2.4, 2.1, 2.2), base + Vector3.new(0, 3.3, -1.4), marrom, Enum.PartType.Ball)
			pecaNpc("NinaChaleiraFocinho", Vector3.new(1.7, 1.2, 1.4), base + Vector3.new(0, 2.9, -2.7), claro, Enum.PartType.Ball)
			for _, lado in ipairs({ -1, 1 }) do
				pecaNpc("NinaChaleiraOrelha", Vector3.new(0.7, 0.7, 0.35), base + Vector3.new(lado * 0.95, 4.35, -1.2), claro, Enum.PartType.Ball)
				pecaNpc("NinaChaleiraOlho", Vector3.new(0.42, 0.42, 0.42), base + Vector3.new(lado * 0.75, 3.7, -2.35), Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
				pecaNpc("NinaChaleiraPata", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, -1.3), claro)
				pecaNpc("NinaChaleiraPataTras", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, 1.4), claro)
			end
		else
			local verde = Color3.fromRGB(85, 190, 95)
			local claro = Color3.fromRGB(215, 245, 190)
			pecaNpc("TeoChaleiraCorpo", Vector3.new(3, 2.7, 2.8), base + Vector3.new(0, 1.6, 0), verde, Enum.PartType.Ball)
			pecaNpc("TeoChaleiraBarriga", Vector3.new(2, 2, 1.2), base + Vector3.new(0, 1.35, -1.15), claro, Enum.PartType.Ball)
			for _, lado in ipairs({ -1, 1 }) do
				pecaNpc("TeoChaleiraOlhoBase", Vector3.new(0.95, 0.95, 0.95), base + Vector3.new(lado * 0.8, 3.15, -0.7), verde, Enum.PartType.Ball)
				pecaNpc("TeoChaleiraOlho", Vector3.new(0.72, 0.72, 0.72), base + Vector3.new(lado * 0.8, 3.3, -1.05), Color3.new(1, 1, 1), Enum.PartType.Ball)
				pecaNpc("TeoChaleiraPupila", Vector3.new(0.36, 0.36, 0.36), base + Vector3.new(lado * 0.8, 3.35, -1.42), Color3.fromRGB(30, 30, 40), Enum.PartType.Ball)
				pecaNpc("TeoChaleiraPerna", Vector3.new(1.5, 0.8, 2.2), base + Vector3.new(lado * 1.7, 0.4, 0.5), verde, Enum.PartType.Ball)
			end
		end
	end
	npcSimples(Vector3.new(-15, 0, -6), true)
	npcSimples(Vector3.new(15, 0, -6), false)

	-- Mesa com massa (entrega do Ato 3)
	parte("MesaChaleiraTampo", Vector3.new(13, 0.8, 8), Vector3.new(-28, 3.2, 18), corMadeira)
	for _, dx in ipairs({ -5.5, 5.5 }) do
		for _, dz in ipairs({ -3, 3 }) do
			parte("MesaChaleiraPerna", Vector3.new(0.9, 3.2, 0.9), Vector3.new(-28 + dx, 1.6, 18 + dz), corMadeiraEscura)
		end
	end
	local massa = parte("MassaPao", Vector3.new(5.5, 3, 5.5), Vector3.new(-30, 5.1, 18), Color3.fromRGB(250, 235, 200), Enum.PartType.Ball)
	massa.CanCollide = false

	-- Forno de barro de verdade (lado direito): base de tijolos, cupula
	-- achatada, boca em arco escura com brasa dentro e chamine pequena.
	-- Menor que a chaleira; barra de sopro acima e botao SOPRAR em frente.
	local barro = Color3.fromRGB(185, 120, 85)
	local barroEscuro = Color3.fromRGB(150, 90, 60)
	local tijolo = Color3.fromRGB(165, 85, 60)
	-- Base retangular de tijolos com fiadas aparentes
	local baseForno = parte("FornoBase", Vector3.new(14, 3, 12), Vector3.new(28, 1.5, 22), tijolo)
	baseForno.CanCollide = true
	for i = 1, 3 do
		parte("FornoFiada", Vector3.new(14.2, 0.35, 12.2), Vector3.new(28, i * 0.95, 22), Color3.fromRGB(215, 180, 150))
	end
	for _, dx in ipairs({ -4.5, 0, 4.5 }) do
		parte("FornoJunta", Vector3.new(0.35, 3, 12.2), Vector3.new(28 + dx, 1.5, 22), Color3.fromRGB(215, 180, 150))
	end
	-- Prateleira de pedra na frente da boca
	parte("FornoPrateleira", Vector3.new(10, 0.6, 3.5), Vector3.new(28, 3.1, 15.2), Color3.fromRGB(190, 175, 160))
	-- Cupula de barro: meia-esfera achatada sobre a base (nao bola inteira)
	local cupula = parte("FornoCupula", Vector3.new(13, 7.5, 11), Vector3.new(28, 5.2, 22.5), barro, Enum.PartType.Ball)
	cupula.CanCollide = true
	-- Anel de barro escuro na base da cupula
	local anelCupula = parte("FornoAnel", Vector3.new(1.1, 13.4, 11.4), Vector3.new(28, 3.3, 22.5), barroEscuro, Enum.PartType.Cylinder)
	anelCupula.CFrame = CFrame.new(anelCupula.Position) * CFrame.Angles(0, 0, math.rad(90))
	-- Boca em arco: moldura de tijolos + abertura escura + brasa dentro
	local moldura = parte("FornoMoldura", Vector3.new(7.6, 6.4, 1), Vector3.new(28, 5.6, 17.1), tijolo, Enum.PartType.Ball)
	moldura.CanCollide = false
	local boca = parte("FornoBoca", Vector3.new(6.2, 5.2, 1.2), Vector3.new(28, 5.3, 16.9), Color3.fromRGB(35, 22, 18), Enum.PartType.Ball)
	boca.CanCollide = false
	local brasa = parte("FornoBrasa", Vector3.new(4.6, 1.6, 0.8), Vector3.new(28, 3.9, 16.6), Color3.fromRGB(255, 110, 40), Enum.PartType.Ball)
	brasa.Material = Enum.Material.Neon
	brasa.CanCollide = false
	local luzForno = Instance.new("PointLight")
	luzForno.Color = Color3.fromRGB(255, 130, 60)
	luzForno.Brightness = 1
	luzForno.Range = 12
	luzForno.Parent = brasa
	-- Chamine pequena no topo traseiro da cupula
	local chamineForno = parte("FornoChamine", Vector3.new(3.6, 1.8, 1.8), Vector3.new(28, 9.6, 25), barroEscuro, Enum.PartType.Cylinder)
	chamineForno.CFrame = CFrame.new(chamineForno.Position) * CFrame.Angles(0, 0, math.rad(90))
	local chapeuChamine = parte("FornoChamineChapeu", Vector3.new(0.7, 2.6, 2.6), Vector3.new(28, 11.6, 25), tijolo, Enum.PartType.Cylinder)
	chapeuChamine.CFrame = CFrame.new(chapeuChamine.Position) * CFrame.Angles(0, 0, math.rad(90))
	-- Pa de madeira encostada ao lado do forno
	local paCabo = parte("PaCabo", Vector3.new(0.45, 7, 0.45), Vector3.new(36.5, 3.2, 17), corMadeira)
	paCabo.CFrame = CFrame.new(paCabo.Position) * CFrame.Angles(math.rad(-18), 0, math.rad(12))
	local paLamina = parte("PaLamina", Vector3.new(3.2, 0.35, 4), Vector3.new(35.6, 0.5, 15.4), Color3.fromRGB(220, 185, 140))
	paLamina.CFrame = CFrame.new(paLamina.Position) * CFrame.Angles(math.rad(-10), math.rad(15), 0)
	-- Chama pequena e redonda na boca (aparece no sopro certo)
	local chama = parte("ChamaForno", Vector3.new(2.6, 2.6, 1.4), Vector3.new(28, 5, 16.2), Color3.fromRGB(255, 160, 60), Enum.PartType.Ball)
	chama.Material = Enum.Material.Neon
	chama.CanCollide = false
	chama.Transparency = 1
	-- Bandeja com paozinho (faz "toc!" no sopro forte)
	parte("Bandeja", Vector3.new(6, 0.5, 5), Vector3.new(19, 2.6, 10), Color3.fromRGB(170, 175, 185))
	parte("BandejaPe", Vector3.new(0.8, 2.6, 0.8), Vector3.new(19, 1.3, 10), corMadeiraEscura)
	local paozinho = parte("PaozinhoToc", Vector3.new(2.6, 1.8, 2.6), Vector3.new(19, 3.8, 10), Color3.fromRGB(215, 165, 95), Enum.PartType.Ball)
	paozinho.CanCollide = false
	local paozinhoBase = paozinho.Position

	-- Barra de sopro acima do forno: vermelho | verde | vermelho
	local barraCentro = Vector3.new(28, 15.5, 14)
	parte("BarraSoproFundo", Vector3.new(19, 2.4, 0.6), barraCentro, Color3.fromRGB(70, 50, 35))
	parte("BarraSoproVermelhoEsq", Vector3.new(6, 1.5, 0.7), barraCentro + Vector3.new(-6, 0, -0.1), Color3.fromRGB(230, 80, 70))
	parte("BarraSoproVerde", Vector3.new(6, 1.5, 0.7), barraCentro + Vector3.new(0, 0, -0.1), Color3.fromRGB(90, 210, 110))
	parte("BarraSoproVermelhoDir", Vector3.new(6, 1.5, 0.7), barraCentro + Vector3.new(6, 0, -0.1), Color3.fromRGB(230, 80, 70))
	local marcador = parte("BarraSoproMarcador", Vector3.new(1.1, 2.9, 1), barraCentro + Vector3.new(0, 0, -0.4), Color3.new(1, 1, 1))
	marcador.Material = Enum.Material.Neon
	marcador.CanCollide = false
	local marcadorBase = marcador.Position

	-- Botao SOPRAR redondo e vibrante em frente ao forno (disco neon
	-- com anel amarelo, texto flutuante legivel e pulsacao suave)
	local anelSoprar = parte("AnelSoprar", Vector3.new(0.5, 13.5, 13.5), Vector3.new(28, 0.25, 4),
		Color3.fromRGB(255, 215, 60), Enum.PartType.Cylinder)
	anelSoprar.CFrame = CFrame.new(anelSoprar.Position) * CFrame.Angles(0, 0, math.rad(90))
	anelSoprar.Material = Enum.Material.Neon
	anelSoprar.CanCollide = false
	local tapeteSoprar = parte("TapeteSoprar", Vector3.new(1, 11, 11), Vector3.new(28, 0.55, 4),
		Color3.fromRGB(255, 95, 45), Enum.PartType.Cylinder)
	tapeteSoprar.CFrame = CFrame.new(tapeteSoprar.Position) * CFrame.Angles(0, 0, math.rad(90))
	tapeteSoprar.Material = Enum.Material.Neon
	tapeteSoprar.CanCollide = false
	local luzSoprar = Instance.new("PointLight")
	luzSoprar.Color = Color3.fromRGB(255, 130, 60)
	luzSoprar.Brightness = 1.2
	luzSoprar.Range = 16
	luzSoprar.Parent = tapeteSoprar
	local bbSoprar = Instance.new("BillboardGui")
	bbSoprar.Size = UDim2.new(0, 105, 0, 30)
	bbSoprar.StudsOffset = Vector3.new(0, 2.6, 0)
	bbSoprar.AlwaysOnTop = true
	bbSoprar.MaxDistance = 70
	bbSoprar.Parent = tapeteSoprar
	local textoSoprar = Instance.new("TextLabel")
	textoSoprar.Size = UDim2.fromScale(1, 1)
	textoSoprar.BackgroundColor3 = Color3.fromRGB(150, 45, 20)
	textoSoprar.BackgroundTransparency = 0.15
	textoSoprar.Font = Enum.Font.FredokaOne
	textoSoprar.TextScaled = true
	textoSoprar.TextColor3 = Color3.new(1, 1, 1)
	textoSoprar.TextStrokeTransparency = 0
	registrarTexto(textoSoprar, "soprar")
	textoSoprar.Parent = bbSoprar

	-- Botao ACORDAR O BRASA: disco redondo vibrante em frente a
	-- chaleira; o Ato 1 so comeca ao pisar nele (nada de gatilho
	-- automatico por proximidade ao chegar na area)
	local anelAcordar = parte("AnelAcordar", Vector3.new(0.5, 12.5, 12.5), Vector3.new(0, 0.25, -7),
		Color3.fromRGB(255, 215, 60), Enum.PartType.Cylinder)
	anelAcordar.CFrame = CFrame.new(anelAcordar.Position) * CFrame.Angles(0, 0, math.rad(90))
	anelAcordar.Material = Enum.Material.Neon
	anelAcordar.CanCollide = false
	local botaoAcordar = parte("BotaoAcordarBrasa", Vector3.new(1, 10, 10), Vector3.new(0, 0.55, -7),
		Color3.fromRGB(170, 80, 255), Enum.PartType.Cylinder)
	botaoAcordar.CFrame = CFrame.new(botaoAcordar.Position) * CFrame.Angles(0, 0, math.rad(90))
	botaoAcordar.Material = Enum.Material.Neon
	botaoAcordar.CanCollide = false
	local luzAcordar = Instance.new("PointLight")
	luzAcordar.Color = Color3.fromRGB(190, 110, 255)
	luzAcordar.Brightness = 1.2
	luzAcordar.Range = 16
	luzAcordar.Parent = botaoAcordar
	local bbAcordar = Instance.new("BillboardGui")
	bbAcordar.Size = UDim2.new(0, 150, 0, 34)
	bbAcordar.StudsOffset = Vector3.new(0, 2.6, 0)
	bbAcordar.AlwaysOnTop = true
	bbAcordar.MaxDistance = 70
	bbAcordar.Parent = botaoAcordar
	local textoAcordar = Instance.new("TextLabel")
	textoAcordar.Size = UDim2.fromScale(1, 1)
	textoAcordar.BackgroundColor3 = Color3.fromRGB(85, 40, 140)
	textoAcordar.BackgroundTransparency = 0.15
	textoAcordar.Font = Enum.Font.FredokaOne
	textoAcordar.TextScaled = true
	textoAcordar.TextColor3 = Color3.new(1, 1, 1)
	textoAcordar.TextStrokeTransparency = 0
	registrarTexto(textoAcordar, "acordar")
	textoAcordar.Parent = bbAcordar

	-- Sol, a coelha com cestinha (escondida ate o Ato 3)
	local solGrupo = {}
	local function pecaSol(nome, tamanho, posicao, cor, forma)
		local p = parte(nome, tamanho, posicao, cor)
		if forma then
			p.Shape = forma
		end
		p.CanCollide = false
		p.Transparency = 1
		table.insert(solGrupo, p)
		return p
	end
	-- Atras da cerca/portao (z=-48), de frente para dentro do quintal (+z),
	-- como na historia: ela olha por cima da cerca e pergunta do pao.
	local solBase = Vector3.new(34, 0, -52.5)
	local peloSol = Color3.fromRGB(248, 240, 230)
	local cremeSol = Color3.fromRGB(255, 250, 242)
	local rosaSol = Color3.fromRGB(255, 170, 190)
	-- Corpo oval com barriga clara e rabinho fofo atras
	local solCorpo = pecaSol("SolCorpo", Vector3.new(3, 3.4, 2.6), solBase + Vector3.new(0, 1.9, 0), peloSol, Enum.PartType.Ball)
	pecaSol("SolBarriga", Vector3.new(2, 2.4, 1), solBase + Vector3.new(0, 1.8, 1), cremeSol, Enum.PartType.Ball)
	pecaSol("SolRabo", Vector3.new(1.2, 1.2, 1.2), solBase + Vector3.new(0, 1.6, -1.3), cremeSol, Enum.PartType.Ball)
	-- Cabeca com focinho, nariz, dentinhos, olhos com brilho e bochechas
	pecaSol("SolCabeca", Vector3.new(2.6, 2.4, 2.4), solBase + Vector3.new(0, 4.4, 0.2), peloSol, Enum.PartType.Ball)
	pecaSol("SolFocinho", Vector3.new(1.6, 1.1, 1), solBase + Vector3.new(0, 4.1, 1.3), cremeSol, Enum.PartType.Ball)
	pecaSol("SolNariz", Vector3.new(0.5, 0.4, 0.4), solBase + Vector3.new(0, 4.35, 1.85), Color3.fromRGB(255, 130, 160), Enum.PartType.Ball)
	pecaSol("SolDentes", Vector3.new(0.55, 0.55, 0.2), solBase + Vector3.new(0, 3.72, 1.72), Color3.fromRGB(255, 255, 255))
	for _, lado in ipairs({ -1, 1 }) do
		-- Orelhas longas para cima, levemente inclinadas, interior rosa
		local orelha = pecaSol("SolOrelha", Vector3.new(0.85, 3.6, 0.45), solBase + Vector3.new(lado * 0.75, 7.3, 0.1), peloSol, Enum.PartType.Ball)
		orelha.CFrame = CFrame.new(orelha.Position) * CFrame.Angles(0, 0, math.rad(-lado * 8))
		local orelhaDentro = pecaSol("SolOrelhaDentro", Vector3.new(0.45, 2.7, 0.3), solBase + Vector3.new(lado * 0.78, 7.25, 0.38), rosaSol, Enum.PartType.Ball)
		orelhaDentro.CFrame = CFrame.new(orelhaDentro.Position) * CFrame.Angles(0, 0, math.rad(-lado * 8))
		pecaSol("SolOlho", Vector3.new(0.5, 0.55, 0.4), solBase + Vector3.new(lado * 0.7, 4.75, 1.25), Color3.fromRGB(35, 30, 35), Enum.PartType.Ball)
		pecaSol("SolOlhoBrilho", Vector3.new(0.18, 0.18, 0.18), solBase + Vector3.new(lado * 0.58, 4.9, 1.45), Color3.fromRGB(255, 255, 255), Enum.PartType.Ball)
		pecaSol("SolBochecha", Vector3.new(0.75, 0.5, 0.4), solBase + Vector3.new(lado * 1.05, 4.15, 1.05), rosaSol, Enum.PartType.Ball)
		-- Bracinhos para a frente e pezinhos compridos
		local braco = pecaSol("SolBraco", Vector3.new(0.7, 1.7, 0.7), solBase + Vector3.new(lado * 1.55, 2.6, 0.9), peloSol, Enum.PartType.Ball)
		braco.CFrame = CFrame.new(braco.Position) * CFrame.Angles(math.rad(35), 0, math.rad(lado * 15))
		pecaSol("SolPe", Vector3.new(1.1, 0.5, 2), solBase + Vector3.new(lado * 0.9, 0.3, 0.8), peloSol, Enum.PartType.Ball)
	end
	-- Lacinho rosa na base da orelha direita
	pecaSol("SolLacoEsq", Vector3.new(0.7, 0.45, 0.3), solBase + Vector3.new(0.45, 5.85, 0.75), Color3.fromRGB(255, 110, 160), Enum.PartType.Ball)
	pecaSol("SolLacoDir", Vector3.new(0.7, 0.45, 0.3), solBase + Vector3.new(1.15, 5.85, 0.75), Color3.fromRGB(255, 110, 160), Enum.PartType.Ball)
	pecaSol("SolLacoCentro", Vector3.new(0.4, 0.4, 0.4), solBase + Vector3.new(0.8, 5.85, 0.85), Color3.fromRGB(230, 80, 130), Enum.PartType.Ball)
	-- Cestinha com geleias ao lado dela, atras da cerca
	pecaSol("SolCesta", Vector3.new(2.6, 1.8, 2.2), solBase + Vector3.new(3.1, 1, 0.6), corMadeira)
	pecaSol("SolCestaBorda", Vector3.new(2.9, 0.35, 2.5), solBase + Vector3.new(3.1, 1.95, 0.6), corMadeiraEscura)
	pecaSol("SolGeleia1", Vector3.new(0.9, 1.2, 0.9), solBase + Vector3.new(2.6, 2.5, 0.6), Color3.fromRGB(200, 60, 90), Enum.PartType.Cylinder)
	pecaSol("SolGeleia1Tampa", Vector3.new(0.95, 0.3, 0.95), solBase + Vector3.new(2.6, 3.2, 0.6), Color3.fromRGB(255, 240, 220), Enum.PartType.Cylinder)
	pecaSol("SolGeleia2", Vector3.new(0.9, 1.2, 0.9), solBase + Vector3.new(3.7, 2.5, 0.6), Color3.fromRGB(240, 160, 60), Enum.PartType.Cylinder)
	pecaSol("SolGeleia2Tampa", Vector3.new(0.95, 0.3, 0.95), solBase + Vector3.new(3.7, 3.2, 0.6), Color3.fromRGB(255, 240, 220), Enum.PartType.Cylinder)
	local bbSol = Instance.new("BillboardGui")
	bbSol.Size = UDim2.new(0, 180, 0, 40)
	bbSol.StudsOffset = Vector3.new(0, 7.7, 0)
	bbSol.MaxDistance = 80
	bbSol.Enabled = false
	bbSol.Parent = solCorpo
	local rotuloSol = Instance.new("TextLabel")
	rotuloSol.Size = UDim2.fromScale(1, 1)
	rotuloSol.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
	rotuloSol.BackgroundTransparency = 0.25
	rotuloSol.Font = Enum.Font.FredokaOne
	rotuloSol.TextScaled = true
	rotuloSol.TextColor3 = Color3.new(1, 1, 1)
	registrarTexto(rotuloSol, "solOi")
	rotuloSol.Parent = bbSol

	-- Itens coletaveis do Ato 3 (escondidos ate la): modelos
	-- reconheciveis, nome flutuante bilingue, brilho e flutuacao
	local itens = {} -- { chaveNome, pecas, bases, transparencias, coletado, rotulo, luz, particulas }
	local function criarItem(chaveNome, chaveRotulo, posicao, montar)
		local pecas = {}
		local transparencias = {}
		local function peca(nome, tamanho, desloc, cor, forma, transparencia)
			local p = parte(nome, tamanho, posicao + desloc, cor)
			if forma then
				p.Shape = forma
			end
			p.CanCollide = false
			p.Transparency = 1
			transparencias[p] = transparencia or 0
			table.insert(pecas, p)
			return p
		end
		-- Cilindro "em pe": o eixo do cilindro e X, entao gira 90 graus
		local function cilindroEmPe(p)
			p.CFrame = CFrame.new(p.Position) * CFrame.Angles(0, 0, math.rad(90))
			return p
		end
		montar(peca, cilindroEmPe)
		-- Ancora invisivel: nome flutuante + brilho + faiscas
		local ancora = parte("ItemAncora", Vector3.new(1, 1, 1), posicao + Vector3.new(0, 5.6, 0),
			Color3.fromRGB(255, 220, 120))
		ancora.CanCollide = false
		ancora.Transparency = 1
		local bbItem = Instance.new("BillboardGui")
		bbItem.Size = UDim2.new(0, 95, 0, 26)
		bbItem.AlwaysOnTop = true
		bbItem.MaxDistance = 70
		bbItem.Enabled = false
		bbItem.Parent = ancora
		local rotuloItem = Instance.new("TextLabel")
		rotuloItem.Size = UDim2.fromScale(1, 1)
		rotuloItem.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		rotuloItem.BackgroundTransparency = 0.2
		rotuloItem.Font = Enum.Font.FredokaOne
		rotuloItem.TextScaled = true
		rotuloItem.TextColor3 = Color3.new(1, 1, 1)
		rotuloItem.TextStrokeTransparency = 0
		registrarTexto(rotuloItem, chaveRotulo)
		rotuloItem.Parent = bbItem
		local luzItem = Instance.new("PointLight")
		luzItem.Color = Color3.fromRGB(255, 210, 110)
		luzItem.Brightness = 1.4
		luzItem.Range = 15
		luzItem.Enabled = false
		luzItem.Parent = ancora
		local faiscas = Instance.new("ParticleEmitter")
		faiscas.Rate = 16
		faiscas.Lifetime = NumberRange.new(0.7, 1.4)
		faiscas.Speed = NumberRange.new(1, 2.5)
		faiscas.Size = NumberSequence.new(0.4)
		faiscas.Color = ColorSequence.new(Color3.fromRGB(255, 220, 120))
		faiscas.Enabled = false
		faiscas.Parent = ancora
		local bases = {}
		for _, p in ipairs(pecas) do
			bases[p] = p.Position
		end
		local item = {
			chaveNome = chaveNome, pecas = pecas, bases = bases,
			transparencias = transparencias, coletado = false,
			rotulo = bbItem, luz = luzItem, particulas = faiscas,
			fase = #itens * 1.7,
		}
		table.insert(itens, item)
		return item
	end
	local function mostrarItem(item, mostrar)
		for _, p in ipairs(item.pecas) do
			p.Transparency = mostrar and item.transparencias[p] or 1
		end
		item.rotulo.Enabled = mostrar
		item.luz.Enabled = mostrar
		item.particulas.Enabled = mostrar
	end
	-- Farinha: saco bege amarrado, monte branco no topo e espiga de
	-- trigo desenhada na frente
	criarItem("itemFarinha", "nomeFarinha", Vector3.new(-38, 0, -26), function(peca, cilindroEmPe)
		peca("ItemFarinhaSaco", Vector3.new(4.2, 4.8, 3.4), Vector3.new(0, 2.4, 0),
			Color3.fromRGB(225, 200, 160), Enum.PartType.Ball)
		cilindroEmPe(peca("ItemFarinhaAmarra", Vector3.new(1.1, 2.2, 2.2), Vector3.new(0, 5, 0),
			Color3.fromRGB(180, 130, 80), Enum.PartType.Cylinder))
		peca("ItemFarinhaMonte", Vector3.new(2.8, 1.5, 2.8), Vector3.new(0, 5.7, 0),
			Color3.new(1, 1, 1), Enum.PartType.Ball)
		-- Espiga: haste + graos amarelos em pares
		peca("ItemTrigoHaste", Vector3.new(0.28, 3.4, 0.28), Vector3.new(0, 2.5, -1.75),
			Color3.fromRGB(190, 155, 70))
		for i = 0, 3 do
			for _, lado in ipairs({ -1, 1 }) do
				local grao = peca("ItemTrigoGrao", Vector3.new(0.75, 1.15, 0.5),
					Vector3.new(lado * 0.55, 3.1 + i * 0.62, -1.8),
					Color3.fromRGB(245, 200, 80), Enum.PartType.Ball)
				grao.CFrame = CFrame.new(grao.Position) * CFrame.Angles(0, 0, math.rad(lado * -32))
			end
		end
	end)
	-- Geleia: pote de vidro com conteudo vermelho, tampa vermelha com
	-- bolinhas brancas, rotulo e moranguinho
	criarItem("itemGeleia", "nomeGeleia", Vector3.new(40, 0, -14), function(peca, cilindroEmPe)
		cilindroEmPe(peca("ItemGeleiaConteudo", Vector3.new(3.6, 2.9, 2.9), Vector3.new(0, 2, 0),
			Color3.fromRGB(205, 35, 70), Enum.PartType.Cylinder))
		cilindroEmPe(peca("ItemGeleiaVidro", Vector3.new(4.1, 3.4, 3.4), Vector3.new(0, 2.15, 0),
			Color3.fromRGB(200, 230, 245), Enum.PartType.Cylinder, 0.45))
		cilindroEmPe(peca("ItemGeleiaTampa", Vector3.new(0.9, 3.7, 3.7), Vector3.new(0, 4.55, 0),
			Color3.fromRGB(215, 45, 55), Enum.PartType.Cylinder))
		for i = 0, 7 do
			local a = i / 8 * math.pi * 2
			peca("ItemGeleiaBolinhaTampa", Vector3.new(0.55, 0.55, 0.55),
				Vector3.new(math.cos(a) * 1.45, 5.05, math.sin(a) * 1.45),
				Color3.new(1, 1, 1), Enum.PartType.Ball)
		end
		peca("ItemGeleiaRotulo", Vector3.new(2.2, 1.7, 0.25), Vector3.new(0, 2, -1.72),
			Color3.fromRGB(255, 248, 230))
		peca("ItemGeleiaMorango", Vector3.new(1.05, 1.25, 0.5), Vector3.new(0, 2, -1.9),
			Color3.fromRGB(225, 40, 70), Enum.PartType.Ball)
		peca("ItemGeleiaFolha", Vector3.new(0.9, 0.4, 0.4), Vector3.new(0, 2.75, -1.9),
			Color3.fromRGB(80, 190, 95), Enum.PartType.Ball)
	end)
	-- Pratos: pilha de discos brancos com borda e faixa azul
	criarItem("itemPratos", "nomePratos", Vector3.new(-40, 0, 38), function(peca, cilindroEmPe)
		for i = 0, 3 do
			local y = 0.55 + i * 0.85
			cilindroEmPe(peca("ItemPrato", Vector3.new(0.5, 5, 5), Vector3.new(0, y, 0),
				Color3.new(1, 1, 1), Enum.PartType.Cylinder))
			cilindroEmPe(peca("ItemPratoFaixa", Vector3.new(0.56, 4.1, 4.1), Vector3.new(0, y, 0),
				Color3.fromRGB(110, 175, 235), Enum.PartType.Cylinder))
			cilindroEmPe(peca("ItemPratoCentro", Vector3.new(0.62, 3.1, 3.1), Vector3.new(0, y + 0.08, 0),
				Color3.new(1, 1, 1), Enum.PartType.Cylinder))
		end
	end)
	-- Travesseiro: bloco arredondado azul com listras brancas, cantos
	-- fofos e botao no meio
	criarItem("itemTravesseiro", "nomeTravesseiro", Vector3.new(6, 0, 42), function(peca)
		peca("ItemTravesseiro", Vector3.new(6, 2.4, 4.4), Vector3.new(0, 1.7, 0),
			Color3.fromRGB(150, 200, 250), Enum.PartType.Ball)
		for _, dx in ipairs({ -1.9, 0, 1.9 }) do
			peca("ItemTravesseiroListra", Vector3.new(0.85, 2.55, 4.55), Vector3.new(dx, 1.7, 0),
				Color3.new(1, 1, 1), Enum.PartType.Ball)
		end
		for _, dx in ipairs({ -2.9, 2.9 }) do
			for _, dz in ipairs({ -2.1, 2.1 }) do
				peca("ItemTravesseiroCanto", Vector3.new(1.15, 1.15, 1.15), Vector3.new(dx, 1.7, dz),
					Color3.fromRGB(120, 180, 240), Enum.PartType.Ball)
			end
		end
		peca("ItemTravesseiroBotao", Vector3.new(0.85, 0.5, 0.85), Vector3.new(0, 2.95, 0),
			Color3.fromRGB(255, 170, 190), Enum.PartType.Ball)
	end)

	-- Pao em forma de dragao (escondido no forno ate o final)
	local paoGrupo = {}
	local function pecaPao(nome, tamanho, desloc, cor, forma)
		local p = parte(nome, tamanho, Vector3.new(28, 3.4, 13) + desloc, cor)
		if forma then
			p.Shape = forma
		end
		p.CanCollide = false
		p.Transparency = 1
		table.insert(paoGrupo, { parte = p, desloc = desloc })
		return p
	end
	-- Pao-dragao: corpo oval dourado de pao (com casca mais escura no
	-- topo e cortes claros), cabeca com focinho/chifres/olhos, asas
	-- largas levantadas, patinhas e cauda enrolada com ponta em leque
	local corPao = Color3.fromRGB(232, 178, 98)
	local corCasca = Color3.fromRGB(198, 132, 62)
	local corMiolo = Color3.fromRGB(255, 238, 205)
	pecaPao("PaoDragaoCorpo", Vector3.new(5.2, 3.6, 7.2), Vector3.new(0, 0, 0.4), corPao, Enum.PartType.Ball)
	pecaPao("PaoDragaoCasca", Vector3.new(4.7, 2.6, 6.6), Vector3.new(0, 0.85, 0.4), corCasca, Enum.PartType.Ball)
	-- Cortes de pao no topo (risquinhos claros inclinados)
	for i = -1, 1 do
		local corte = pecaPao("PaoDragaoCorte", Vector3.new(2.6, 0.55, 0.85),
			Vector3.new(0, 2.05, 0.4 + i * 1.9), corMiolo, Enum.PartType.Ball)
		corte.CFrame = CFrame.new(corte.Position) * CFrame.Angles(0, math.rad(28), 0)
	end
	-- Cabeca com focinho, narinas, olhos e bochechas
	pecaPao("PaoDragaoCabeca", Vector3.new(3.2, 2.8, 3), Vector3.new(0, 1.15, -3.9), corPao, Enum.PartType.Ball)
	pecaPao("PaoDragaoFocinho", Vector3.new(2.3, 1.5, 1.9), Vector3.new(0, 0.75, -5.6), corMiolo, Enum.PartType.Ball)
	for _, lado in ipairs({ -1, 1 }) do
		pecaPao("PaoDragaoNarina", Vector3.new(0.42, 0.42, 0.42), Vector3.new(lado * 0.55, 1.05, -6.45),
			Color3.fromRGB(120, 75, 40), Enum.PartType.Ball)
		pecaPao("PaoDragaoOlho", Vector3.new(0.62, 0.62, 0.62), Vector3.new(lado * 1.05, 1.85, -5.15),
			Color3.fromRGB(45, 30, 20), Enum.PartType.Ball)
		pecaPao("PaoDragaoBrilhoOlho", Vector3.new(0.22, 0.22, 0.22), Vector3.new(lado * 0.92, 2.05, -5.45),
			Color3.new(1, 1, 1), Enum.PartType.Ball)
		pecaPao("PaoDragaoBochecha", Vector3.new(0.95, 0.65, 0.5), Vector3.new(lado * 1.55, 1.15, -4.95),
			Color3.fromRGB(245, 165, 130), Enum.PartType.Ball)
		-- Chifre inclinado para tras + orelha de massa
		local chifre = pecaPao("PaoDragaoChifre", Vector3.new(2, 0.62, 0.62),
			Vector3.new(lado * 1.05, 3.15, -3.3), corCasca, Enum.PartType.Cylinder)
		chifre.CFrame = CFrame.new(chifre.Position) * CFrame.Angles(math.rad(-38), 0, math.rad(90 + lado * 18))
		local orelha = pecaPao("PaoDragaoOrelha", Vector3.new(1.5, 1.9, 0.45),
			Vector3.new(lado * 1.95, 2.2, -3.7), corCasca, Enum.PartType.Ball)
		orelha.CFrame = CFrame.new(orelha.Position) * CFrame.Angles(0, 0, math.rad(lado * -30))
		-- Asa larga levantada com dedos de massa
		local asa = pecaPao("PaoDragaoAsa", Vector3.new(5.4, 0.65, 3.4),
			Vector3.new(lado * 4.7, 2.15, 0.7), Color3.fromRGB(240, 196, 120), Enum.PartType.Ball)
		asa.CFrame = CFrame.new(asa.Position) * CFrame.Angles(0, math.rad(lado * 14), math.rad(lado * 26))
		for d = 0, 2 do
			local dedo = pecaPao("PaoDragaoDedoAsa", Vector3.new(3.6 - d * 0.7, 0.42, 0.42),
				Vector3.new(lado * (4.1 + d * 0.55), 2.75 + d * 0.5, -0.5 + d * 1.15), corCasca, Enum.PartType.Cylinder)
			dedo.CFrame = CFrame.new(dedo.Position) * CFrame.Angles(0, math.rad(lado * 18), math.rad(lado * 26))
		end
		-- Patinhas dianteiras e traseiras
		pecaPao("PaoDragaoPataFrente", Vector3.new(1.5, 1.7, 1.9), Vector3.new(lado * 1.9, -1.55, -2.5), corCasca, Enum.PartType.Ball)
		pecaPao("PaoDragaoPataTras", Vector3.new(1.7, 1.9, 2.1), Vector3.new(lado * 2.1, -1.5, 2.9), corCasca, Enum.PartType.Ball)
	end
	-- Espinhos de massa ao longo do dorso
	for i = 0, 3 do
		local espinho = pecaPao("PaoDragaoEspinho", Vector3.new(0.95, 1.5, 0.5),
			Vector3.new(0, 2.45 - i * 0.18, -1.7 + i * 1.65), corCasca, Enum.PartType.Ball)
		espinho.CFrame = CFrame.new(espinho.Position) * CFrame.Angles(math.rad(-18), 0, 0)
	end
	-- Cauda afunilando e enrolando para o lado, com ponta em leque
	for i = 0, 5 do
		local a = i / 5 * math.pi * 1.15
		local tam = 1.75 - i * 0.2
		pecaPao("PaoDragaoCauda", Vector3.new(tam, tam * 0.9, tam),
			Vector3.new(math.sin(a) * 2.7, -0.85 + i * 0.3, 4.1 + math.cos(a) * 1.9), corPao, Enum.PartType.Ball)
	end
	local pontaCauda = pecaPao("PaoDragaoPontaCauda", Vector3.new(2.3, 2.6, 0.55),
		Vector3.new(3.1, 1.35, 3.1), corCasca, Enum.PartType.Ball)
	pontaCauda.CFrame = CFrame.new(pontaCauda.Position) * CFrame.Angles(0, math.rad(35), math.rad(-22))

	-- Estrela da aventura (final)
	local estrelaParte = parte("EstrelaChaleira", Vector3.new(1, 1, 1), Vector3.new(0, 12, 0), Color3.fromRGB(255, 215, 60))
	estrelaParte.CanCollide = false
	estrelaParte.Transparency = 1
	local bbEstrela = Instance.new("BillboardGui")
	bbEstrela.Size = UDim2.new(0, 130, 0, 130)
	bbEstrela.AlwaysOnTop = true
	bbEstrela.MaxDistance = 80
	bbEstrela.Enabled = false
	bbEstrela.Parent = estrelaParte
	local rotuloEstrela = Instance.new("TextLabel")
	rotuloEstrela.Size = UDim2.fromScale(1, 1)
	rotuloEstrela.BackgroundTransparency = 1
	rotuloEstrela.Font = Enum.Font.FredokaOne
	rotuloEstrela.TextScaled = true
	rotuloEstrela.Text = "⭐"
	rotuloEstrela.Parent = bbEstrela

	deslocamentoAtual = Vector3.zero
	-- Portal de voltar junto a cerca do canto da frente, virado de
	-- lado (90 graus) para ficar de frente para quem esta na area
	criarPortal(OFFSET_CHALEIRA + Vector3.new(-50, 0, -40), Color3.fromRGB(150, 220, 150), "voltar",
		Vector3.new(0, 3, -104), Vector3.new(0, 0, 1), "boasVindas", 90)

	-- Anel de entrega em frente a mesa: so acende quando e a vez
	local anelEntregaMesa = parte("AnelEntregaMesa", Vector3.new(0.5, 16, 16), OFFSET_CHALEIRA + Vector3.new(-28, 0.25, 10),
		Color3.fromRGB(255, 215, 60), Enum.PartType.Cylinder)
	anelEntregaMesa.CFrame = CFrame.new(anelEntregaMesa.Position) * CFrame.Angles(0, 0, math.rad(90))
	anelEntregaMesa.CanCollide = false
	local discoEntregaMesa = parte("DiscoEntregaMesa", Vector3.new(1, 13.5, 13.5), OFFSET_CHALEIRA + Vector3.new(-28, 0.55, 10),
		Color3.fromRGB(140, 230, 140), Enum.PartType.Cylinder)
	discoEntregaMesa.CFrame = CFrame.new(discoEntregaMesa.Position) * CFrame.Angles(0, 0, math.rad(90))
	discoEntregaMesa.CanCollide = false
	local luzEntregaMesa = Instance.new("PointLight")
	luzEntregaMesa.Color = Color3.fromRGB(150, 235, 150)
	luzEntregaMesa.Brightness = 1.6
	luzEntregaMesa.Range = 18
	luzEntregaMesa.Enabled = false
	luzEntregaMesa.Parent = discoEntregaMesa
	local bbEntregaMesa = Instance.new("BillboardGui")
	bbEntregaMesa.Size = UDim2.new(0, 120, 0, 32)
	bbEntregaMesa.StudsOffset = Vector3.new(0, 3, 0)
	bbEntregaMesa.AlwaysOnTop = true
	bbEntregaMesa.MaxDistance = 70
	bbEntregaMesa.Enabled = false
	bbEntregaMesa.Parent = discoEntregaMesa
	local textoEntregaMesa = Instance.new("TextLabel")
	textoEntregaMesa.Size = UDim2.fromScale(1, 1)
	textoEntregaMesa.BackgroundColor3 = Color3.fromRGB(35, 110, 45)
	textoEntregaMesa.BackgroundTransparency = 0.15
	textoEntregaMesa.Font = Enum.Font.FredokaOne
	textoEntregaMesa.TextScaled = true
	textoEntregaMesa.TextColor3 = Color3.new(1, 1, 1)
	textoEntregaMesa.TextStrokeTransparency = 0
	registrarTexto(textoEntregaMesa, "entregarRotulo")
	textoEntregaMesa.Parent = bbEntregaMesa

	-- Estado da aventura (compartilhado no servidor, como o boss)
	local aventura = {
		fase = 0, -- 0 espera, 1 intro, 2 sopro, 3 coleta, 4 final
		sopros = 0,
		coletados = 0,
		errou = false,
		geracao = 0,
		participantes = {},
	}
	-- Guia visual: so acende a area de acao da vez
	-- (acordar -> soprar -> item da vez -> mesa)
	local function acenderChaleira(pecas, bb, luz, ativo)
		for _, peca in ipairs(pecas) do
			peca.Material = ativo and Enum.Material.Neon or Enum.Material.SmoothPlastic
			peca.Transparency = ativo and 0 or 0.6
		end
		if bb then bb.Enabled = ativo end
		if luz then luz.Enabled = ativo end
	end
	local function atualizarGuiaChaleira(t)
		acenderChaleira({ botaoAcordar, anelAcordar }, bbAcordar, luzAcordar, aventura.fase == 0)
		if aventura.fase == 0 then
			luzAcordar.Brightness = 1.2 + math.sin(t * 3.2 + 1.5) * 0.45
		end
		acenderChaleira({ tapeteSoprar, anelSoprar }, bbSoprar, luzSoprar, aventura.fase == 2)
		if aventura.fase == 2 then
			luzSoprar.Brightness = 1.2 + math.sin(t * 3.2) * 0.45
		end
		local entregar = aventura.fase == 3 and aventura.coletados >= 4
		acenderChaleira({ discoEntregaMesa, anelEntregaMesa }, bbEntregaMesa, luzEntregaMesa, entregar)
		if entregar then
			luzEntregaMesa.Brightness = 1.6 + math.sin(t * 3.4) * 0.6
		end
	end
	local brasaCentro = OFFSET_CHALEIRA + Vector3.new(0, 6, 8) -- escondido
	local brasaAlvo = brasaCentro
	local tremendo = false
	local ultimoSopro = {}

	local function hudAventura(jogador, texto)
		local dados = garantirProgresso(jogador)
		dados.feedback = (dados.feedback or 0) + 1
		dados.rotulo.Text = texto
	end
	local function hudTodos(montarTexto)
		for jogador in pairs(aventura.participantes) do
			hudAventura(jogador, montarTexto(jogador))
		end
	end
	local function textoMissao(jogador)
		if aventura.fase == 2 then
			return string.format(T(jogador, "soproMissao"), aventura.sopros)
		elseif aventura.fase == 3 then
			if aventura.coletados >= 4 then
				return T(jogador, "entregarMissao")
			end
			local atual = itens[aventura.coletados + 1]
			return string.format(T(jogador, "coletaMissao"),
				atual and T(jogador, atual.chaveNome) or "", aventura.coletados)
		elseif aventura.fase == 4 then
			return T(jogador, "chaleiraVitoria")
		end
		return T(jogador, "chaleiraMissao")
	end

	local function mostrarGrupo(pecas, mostrar)
		for _, p in ipairs(pecas) do
			p.Transparency = mostrar and 0 or 1
		end
	end

	local function resetarAventura()
		aventura.geracao += 1
		aventura.fase = 0
		aventura.sopros = 0
		aventura.coletados = 0
		aventura.errou = false
		brasaAlvo = OFFSET_CHALEIRA + Vector3.new(0, 6, 8)
		bbBrasa.Enabled = false
		bbSol.Enabled = false
		bbEstrela.Enabled = false
		estrelaParte.Transparency = 1
		chama.Transparency = 1
		mostrarGrupo(solGrupo, false)
		for _, item in ipairs(itens) do
			item.coletado = false
			mostrarItem(item, false)
		end
		for _, item in ipairs(paoGrupo) do
			item.parte.Transparency = 1
		end
		-- Tampa de volta no lugar
		for _, tp in ipairs(tampaPecas) do
			tp.parte.Position = OFFSET_CHALEIRA + Vector3.new(0, 12.2, 8) + tp.desloc
			tp.parte.CFrame = CFrame.new(tp.parte.Position)
		end
		itemTextoBrasa.chave = "brasaOi"
		atualizarTextosDinamicos()
	end

	local function iniciarAto3(geracao)
		aventura.fase = 3
		mostrarGrupo(solGrupo, true)
		bbSol.Enabled = true
		-- Itens um de cada vez: so o primeiro aparece
		for i, item in ipairs(itens) do
			mostrarItem(item, i == 1)
		end
		itens[1].particulas:Emit(28)
		hudTodos(function(jogador)
			return string.format(T(jogador, "coletaMissao"), T(jogador, itens[1].chaveNome), 0)
		end)
	end

	local function finalizarAventura(geracao)
		aventura.fase = 4
		-- Pao-dragao sai do forno e pousa na mesa
		for _, item in ipairs(paoGrupo) do
			item.parte.Transparency = 0
		end
		task.spawn(function()
			local de = OFFSET_CHALEIRA + Vector3.new(28, 3.4, 13)
			local para = OFFSET_CHALEIRA + Vector3.new(-24, 5.2, 18)
			for i = 1, 40 do
				if geracao ~= aventura.geracao then
					return
				end
				local t = i / 40
				local centro = de:Lerp(para, t) + Vector3.new(0, math.sin(t * math.pi) * 7, 0)
				for _, item in ipairs(paoGrupo) do
					item.parte.Position = centro + item.desloc
				end
				task.wait(0.05)
			end
		end)
		-- Brasa boceja na chaleira (com travesseiro entregue)
		brasaAlvo = OFFSET_CHALEIRA + Vector3.new(0, 13.5, 8)
		itemTextoBrasa.chave = "brasaFinal"
		atualizarTextosDinamicos()
		bbBrasa.Enabled = true
		estrelaParte.Transparency = 0
		bbEstrela.Enabled = true
		hudTodos(function(jogador)
			return T(jogador, "chaleiraVitoria")
		end)
		for jogador in pairs(aventura.participantes) do
			if jogador.Character then
				comemorar(jogador.Character)
			end
			marcarAventuraConcluida(jogador, "chaleira")
		end
		task.delay(11, function()
			if geracao == aventura.geracao and aventura.fase == 4 then
				resetarAventura()
				hudTodos(function(jogador)
					return T(jogador, "chaleiraMissao")
				end)
			end
		end)
	end

	local function iniciarIntro(jogador)
		aventura.participantes[jogador] = true
		if aventura.fase ~= 0 then
			hudAventura(jogador, textoMissao(jogador))
			return
		end
		aventura.fase = 1
		print("[Chaleira] Ato 1 disparado para " .. jogador.Name)
		aventura.geracao += 1
		local geracao = aventura.geracao
		hudTodos(function(j)
			return T(j, "chaleiraMissao")
		end)
		task.spawn(function()
			-- Chaleira treme
			tremendo = true
			task.wait(1.6)
			tremendo = false
			if geracao ~= aventura.geracao then
				return
			end
			for _, item in ipairs(chaleiraGrupo) do
				item.parte.Position = OFFSET_CHALEIRA + item.base
			end
			-- Tampa pula e cai ao lado
			task.spawn(function()
				local de = tampa.Position
				local para = OFFSET_CHALEIRA + Vector3.new(11, 1.2, 2)
				for i = 1, 24 do
					local t = i / 24
					local centroTampa = de:Lerp(para, t) + Vector3.new(0, math.sin(t * math.pi) * 8, 0)
					for _, tp in ipairs(tampaPecas) do
						tp.parte.CFrame = CFrame.new(centroTampa + tp.desloc)
							* CFrame.Angles(0, 0, t * math.pi * 1.5)
					end
					task.wait(0.04)
				end
			end)
			-- Brasa sai da chaleira e pousa ao lado do forno
			brasaAlvo = OFFSET_CHALEIRA + Vector3.new(17, 4.6, 6)
			itemTextoBrasa.chave = "brasaOi"
			atualizarTextosDinamicos()
			bbBrasa.Enabled = true
			task.wait(3.2)
			if geracao ~= aventura.geracao then
				return
			end
			aventura.fase = 2
			hudTodos(function(j)
				return string.format(T(j, "soproMissao"), 0)
			end)
		end)
	end

	-- Ato 1 so comeca ao pisar no botao ACORDAR O BRASA
	local function aoAcordarBrasa(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if jogador then
			iniciarIntro(jogador)
		end
	end
	botaoAcordar.Touched:Connect(aoAcordarBrasa)
	registrarBotaoPulo(botaoAcordar, 5.5, aoAcordarBrasa)

	-- Tapete SOPRAR: trava o marcador da barra
	local function aoSoprar(toque)
		local personagem = toque.Parent
		local jogador = personagem and Players:GetPlayerFromCharacter(personagem)
		if not jogador or aventura.fase ~= 2 then
			return
		end
		local agora = os.clock()
		if ultimoSopro[jogador] and agora - ultimoSopro[jogador] < 1.4 then
			return
		end
		ultimoSopro[jogador] = agora
		aventura.participantes[jogador] = true
		local desloc = marcador.Position.X - marcadorBase.X
		if math.abs(desloc) <= 3 then
			-- Sopro suave: chama pequena e redonda
			aventura.sopros += 1
			chama.Transparency = 0
			task.delay(1.1, function()
				chama.Transparency = 1
			end)
			comemorar(personagem)
			if aventura.sopros >= 3 then
				hudTodos(function(j)
					return string.format(T(j, "soproCerto"), 3)
				end)
				local geracao = aventura.geracao
				task.delay(1.8, function()
					if geracao == aventura.geracao and aventura.fase == 2 then
						iniciarAto3(geracao)
					end
				end)
			else
				hudTodos(function(j)
					return string.format(T(j, "soproCerto"), aventura.sopros)
				end)
			end
		else
			-- Sopro forte: paozinho duro faz "toc!" na bandeja
			task.spawn(function()
				for i = 1, 10 do
					paozinho.Position = paozinhoBase + Vector3.new(0, math.sin(i / 10 * math.pi) * 2.2, 0)
					task.wait(0.05)
				end
				paozinho.Position = paozinhoBase
			end)
			local primeiraVez = not aventura.errou
			aventura.errou = true
			hudTodos(function(j)
				return T(j, "soproForte")
			end)
			if primeiraVez then
				local geracao = aventura.geracao
				task.delay(2.2, function()
					if geracao == aventura.geracao and aventura.fase == 2 then
						hudTodos(function(j)
							return T(j, "teoDica")
						end)
					end
				end)
			end
		end
	end
	tapeteSoprar.Touched:Connect(aoSoprar)
	registrarBotaoPulo(tapeteSoprar, 6, aoSoprar)

	-- Coleta dos itens e entrega na mesa
	for indiceItem, item in ipairs(itens) do
		for _, peca in ipairs(item.pecas) do
			peca.Touched:Connect(function(toque)
				local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
				-- So o item da vez pode ser pego (os outros nem aparecem)
				if not jogador or aventura.fase ~= 3 or item.coletado
					or indiceItem ~= aventura.coletados + 1 then
					return
				end
				item.coletado = true
				aventura.coletados += 1
				aventura.participantes[jogador] = true
				mostrarItem(item, false)
				if aventura.coletados >= 4 then
					hudTodos(function(j)
						return T(j, "entregarMissao")
					end)
				else
					-- Surge o proximo item, com faisquinha
					local proximo = itens[aventura.coletados + 1]
					mostrarItem(proximo, true)
					proximo.particulas:Emit(28)
					hudTodos(function(j)
						return string.format(T(j, "itemPegouProximo"),
							T(j, item.chaveNome), T(j, proximo.chaveNome), aventura.coletados)
					end)
				end
			end)
		end
	end
	local zonaMesa = parte("ZonaMesaChaleira", Vector3.new(18, 8, 14),
		OFFSET_CHALEIRA + Vector3.new(-28, 4, 12), Color3.fromRGB(255, 205, 120))
	zonaMesa.Transparency = 1
	zonaMesa.CanCollide = false
	zonaMesa.CanQuery = false
	local function aoEntregarMesa(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if not jogador or aventura.fase ~= 3 or aventura.coletados < 4 then
			return
		end
		aventura.participantes[jogador] = true
		finalizarAventura(aventura.geracao)
	end
	zonaMesa.Touched:Connect(aoEntregarMesa)
	registrarBotaoPulo(zonaMesa, 8, aoEntregarMesa)

	-- Animacao: marcador do sopro, Brasa flutuando e chaleira tremendo
	RunService.Heartbeat:Connect(function(dt)
		local t = os.clock()
		if aventura.fase == 2 then
			local velocidade = 1.55 + aventura.sopros * 0.22
			marcador.Position = marcadorBase + Vector3.new(math.sin(t * velocidade) * 8.2, 0, 0)
		end
		-- Guia visual + botoes pulsando so quando e a vez deles
		atualizarGuiaChaleira(t)
		local pulso = 11 + (aventura.fase == 2 and math.sin(t * 3.2) * 0.7 or 0)
		tapeteSoprar.Size = Vector3.new(1, pulso, pulso)
		local pulsoAcordar = 10 + (aventura.fase == 0 and math.sin(t * 3.2 + 1.5) * 0.6 or 0)
		botaoAcordar.Size = Vector3.new(1, pulsoAcordar, pulsoAcordar)
		-- Item da vez flutuando de leve ate ser coletado
		if aventura.fase == 3 then
			for indiceItem, item in ipairs(itens) do
				if not item.coletado and indiceItem == aventura.coletados + 1 then
					local sobe = math.sin(t * 2.2 + item.fase) * 0.45 + 0.45
					for _, p in ipairs(item.pecas) do
						p.Position = item.bases[p] + Vector3.new(0, sobe, 0)
					end
				end
			end
		end
		brasaCentro = brasaCentro:Lerp(brasaAlvo, math.min(1, dt * 1.6))
		local bob = math.sin(t * 2) * 0.35
		for _, item in ipairs(brasaGrupo) do
			-- Preserva rotacao de chifres/asas: so translada
			local atual = item.parte.CFrame
			local destino = brasaCentro + item.desloc + Vector3.new(0, bob, 0)
			item.parte.CFrame = CFrame.new(destino) * (atual - atual.Position)
		end
		if tremendo then
			local sacode = math.sin(t * 42) * 0.35
			for _, item in ipairs(chaleiraGrupo) do
				item.parte.Position = OFFSET_CHALEIRA + item.base + Vector3.new(sacode, math.abs(sacode) * 0.4, 0)
			end
		end
	end)
end

print("[Chaleira] area pronta: forno, portal de voltar virado e botao ACORDAR O BRASA registrados")
deslocamentoAtual = Vector3.zero

-- Biblioteca Sobre Rodas: area jogavel em 3 atos -------------------------
-- Ato 1: preparar o carrinho de madeira do galpao (limpar a poeira,
-- pregar a placa com o livro aberto desenhado, arrumar os 3 livros
-- baleia/caracol/pipa um de cada vez e amarrar a sineta na alca).
-- Ato 2: a viagem com paradas guiadas: na descida os livros caem no
-- capim (recolher um de cada vez e passar a fita larga), no bambuzal
-- a sineta chama os tres quatis para ler, e a escada de pedras exige
-- achar a rampinha escondida atras das folhas grandes.
-- Ato 3: no alto, Dudu ouve o "trim, trim!", escolhe o livro da
-- baleia, a irma traz as almofadas, Nina le "mergulhou" e Teo faz
-- "tchibum!"; Dudu desenha a baleia e o desenho vai preso na lateral
-- do carrinho. Depois a area reseta para rejogar.
do
	deslocamentoAtual = OFFSET_BIBLIOTECA
	parte("ChaoBiblioteca", Vector3.new(310, 1, 245), Vector3.new(0, -0.45, 16),
		Color3.fromRGB(145, 215, 150))
	-- Placa do titulo bem alta e livre, no fundo, acima da casa do Dudu
	placaComTexto(Vector3.new(0, 29, 112), Vector3.new(44, 7.5, 1), "biblioteca",
		Color3.fromRGB(150, 105, 65), Color3.fromRGB(255, 248, 220))
	parte("PlacaBibliotecaPosteEsq", Vector3.new(1.2, 23, 1.2), Vector3.new(-16, 17.5, 112), corMadeiraEscura)
	parte("PlacaBibliotecaPosteDir", Vector3.new(1.2, 23, 1.2), Vector3.new(16, 17.5, 112), corMadeiraEscura)

	trechoCerca(-136, -86, 136, -86)
	trechoCerca(-136, -86, -136, 118)
	trechoCerca(136, -86, 136, 118)
	trechoCerca(-136, 118, 136, 118)
	-- Arvores so nos cantos/bordas, longe das estacoes da historia
	arvore(-122, -76, 1.05)
	arvore(124, -74, 1)
	arvore(126, 52, 1.05)
	arvore(-126, 34, 0.95)
	arvore(122, 106, 1)
	arvore(-124, 106, 1.05)
	arvore(96, -76, 0.9)

	local chegada = parte("ChegadaBiblioteca", Vector3.new(0.35, 9, 9), Vector3.new(0, 0.2, -70),
		Color3.fromRGB(240, 225, 180), Enum.PartType.Cylinder)
	chegada.CFrame = CFrame.new(chegada.Position) * CFrame.Angles(0, 0, math.rad(90))
	chegada.CanCollide = false

	-- Caminho de terra ligando as paradas da viagem
	local function caminhoBib(pontos, altura)
		for i = 1, #pontos - 1 do
			local a, b = pontos[i], pontos[i + 1]
			local delta = b - a
			local passos = math.max(1, math.floor(delta.Magnitude / 4))
			for j = 0, passos - 1 do
				local p = a + delta * (j / passos)
				local pedra = parte("CaminhoBiblioteca", Vector3.new(0.3, 5.2, 5.2),
					Vector3.new(p.X, (altura or 0) + 0.14, p.Z), Color3.fromRGB(232, 214, 175),
					Enum.PartType.Cylinder)
				pedra.CFrame = CFrame.new(pedra.Position) * CFrame.Angles(0, 0, math.rad(90))
				pedra.CanCollide = false
			end
		end
	end
	caminhoBib({
		Vector3.new(0, 0, -54), Vector3.new(-24, 0, -42), Vector3.new(-46, 0, -30),
		Vector3.new(-46, 0, -16), Vector3.new(-24, 0, -16),
	})
	caminhoBib({
		Vector3.new(34, 0, -16), Vector3.new(41, 0, -5), Vector3.new(45, 0, 5),
		Vector3.new(34, 0, 19), Vector3.new(18, 0, 29), Vector3.new(12, 0, 34),
	})
	caminhoBib({
		Vector3.new(22, 0, 58), Vector3.new(8, 0, 60), Vector3.new(-6, 0, 60),
		Vector3.new(-14, 0, 55),
	}, 6)

	-- Flores e tufos de capim pelas bordas (longe do caminho)
	local coresFloresBib = {
		Color3.fromRGB(255, 130, 170), Color3.fromRGB(255, 215, 80),
		Color3.fromRGB(190, 150, 255), Color3.fromRGB(255, 160, 110),
	}
	for i, pos in ipairs({
		{ -80, -44 }, { -64, -50 }, { -18, -52 }, { 26, -50 }, { 58, -44 }, { 82, -30 },
		{ -84, -8 }, { -82, 44 }, { 84, 8 }, { 78, 58 }, { -58, 34 }, { 62, 40 },
		{ -30, 6 }, { 14, -40 }, { -70, 58 },
	}) do
		parte("FlorBibCaule", Vector3.new(0.18, 0.9, 0.18), Vector3.new(pos[1], 0.45, pos[2]),
			Color3.fromRGB(60, 150, 70)).CanCollide = false
		local flor = parte("FlorBib", Vector3.new(0.9, 0.9, 0.9), Vector3.new(pos[1], 1.15, pos[2]),
			coresFloresBib[(i - 1) % #coresFloresBib + 1], Enum.PartType.Ball)
		flor.CanCollide = false
	end
	local function tufoCapim(x, z, escala)
		for j = 0, 2 do
			local folha = parte("TufoCapimBib", Vector3.new(0.35, 2.4 * escala, 0.9),
				Vector3.new(x + (j - 1) * 0.7, 1.1 * escala, z), Color3.fromRGB(70, 175, 85))
			folha.CFrame = CFrame.new(folha.Position)
				* CFrame.Angles(0, j * 1.1, math.rad((j - 1) * 16))
			folha.CanCollide = false
		end
	end
	for _, pos in ipairs({
		{ 22, -26 }, { 30, -33 }, { 40, -27 }, { 36, -22 }, { 18, -30 },
		{ -34, -38 }, { 52, -12 }, { 38, 14 }, { -8, 22 }, { 66, 30 },
	}) do
		tufoCapim(pos[1], pos[2], 1.15)
	end

	-- Galpao aberto a oeste, com a estante baixinha dos livros ---------
	do
		parte("GalpaoFundo", Vector3.new(1, 11, 27), Vector3.new(-86, 5.5, -16), corMadeira)
		for _, lado in ipairs({ -1, 1 }) do
			parte("GalpaoLateral", Vector3.new(13, 11, 1), Vector3.new(-80, 5.5, -16 + lado * 13.5), corMadeira)
			parte("GalpaoPoste", Vector3.new(0.9, 10.5, 0.9), Vector3.new(-73.5, 5.25, -16 + lado * 13), corMadeiraEscura)
		end
		local telhado = parte("GalpaoTelhado", Vector3.new(17, 0.8, 30), Vector3.new(-79.5, 12, -16),
			Color3.fromRGB(215, 95, 80))
		telhado.CFrame = CFrame.new(telhado.Position) * CFrame.Angles(0, 0, math.rad(13))
		-- Ripas da parede do fundo
		for i = 0, 6 do
			parte("GalpaoRipa", Vector3.new(0.3, 11, 0.7), Vector3.new(-85.4, 5.5, -27 + i * 3.7), corMadeiraEscura)
		end
		-- Estante baixinha encostada no fundo, de frente para o carrinho
		for _, lado in ipairs({ -1, 1 }) do
			parte("EstanteLateral", Vector3.new(2.4, 6.4, 0.6), Vector3.new(-83, 3.2, -16 + lado * 8.6), corMadeiraEscura)
		end
		for _, altura in ipairs({ 0.9, 3.1, 5.3, 6.5 }) do
			parte("EstantePrateleira", Vector3.new(2.6, 0.5, 17.8), Vector3.new(-83, altura, -16), corMadeira)
		end
		-- Livrinhos de decoracao na prateleira de cima
		local coresDeco = {
			Color3.fromRGB(235, 90, 90), Color3.fromRGB(90, 160, 240), Color3.fromRGB(250, 200, 70),
			Color3.fromRGB(120, 210, 130), Color3.fromRGB(190, 140, 240), Color3.fromRGB(250, 150, 90),
		}
		for i = 1, 9 do
			parte("LivroDecoEstante", Vector3.new(1.7, 2.1, 1.15),
				Vector3.new(-83, 4.4, -23 + (i - 1) * 1.75), coresDeco[(i - 1) % #coresDeco + 1])
		end
		-- Almofada redonda do Teo e moita florida ao lado do galpao
		local almofada = parte("AlmofadaTeo", Vector3.new(1.1, 5.4, 5.4), Vector3.new(-67, 0.55, -38),
			Color3.fromRGB(255, 150, 180), Enum.PartType.Cylinder)
		almofada.CFrame = CFrame.new(almofada.Position) * CFrame.Angles(0, 0, math.rad(90))
		almofada.CanCollide = false
		for _, desloc in ipairs({ { 0, 1.6, 0 }, { 2.2, 1.2, 0.8 }, { -2.2, 1.2, -0.6 }, { 0.6, 2.6, -0.4 } }) do
			local moita = parte("MoitaBib", Vector3.new(4.4, 3.2, 4.4),
				Vector3.new(-33 + desloc[1], desloc[2], -37 + desloc[3]),
				Color3.fromRGB(75, 175, 90), Enum.PartType.Ball)
			moita.CanCollide = false
		end
	end

	-- Descida: colina com subida, topo e descida (os livros caem) -----
	do
		local subida = parte("ColinaSubida", Vector3.new(19.5, 1, 17), Vector3.new(-7, 2.2, -16),
			Color3.fromRGB(120, 205, 115))
		subida.CFrame = CFrame.new(subida.Position) * CFrame.Angles(0, 0, math.rad(15.5))
		parte("ColinaTopo", Vector3.new(11, 5, 17), Vector3.new(7, 2.5, -16), Color3.fromRGB(125, 210, 118))
		local descida = parte("ColinaDescida", Vector3.new(17.5, 1, 17), Vector3.new(20, 2.2, -16),
			Color3.fromRGB(120, 205, 115))
		descida.CFrame = CFrame.new(descida.Position) * CFrame.Angles(0, 0, math.rad(-17.5))
		-- Faixa de terra do caminho sobre a colina
		local faixaSubida = parte("ColinaFaixa", Vector3.new(19.5, 0.35, 6.4), Vector3.new(-7, 2.85, -16),
			Color3.fromRGB(232, 214, 175))
		faixaSubida.CFrame = CFrame.new(faixaSubida.Position) * CFrame.Angles(0, 0, math.rad(15.5))
		faixaSubida.CanCollide = false
		parte("ColinaFaixaTopo", Vector3.new(11, 0.35, 6.4), Vector3.new(7, 5.15, -16),
			Color3.fromRGB(232, 214, 175)).CanCollide = false
		local faixaDescida = parte("ColinaFaixa", Vector3.new(17.5, 0.35, 6.4), Vector3.new(20, 2.85, -16),
			Color3.fromRGB(232, 214, 175))
		faixaDescida.CFrame = CFrame.new(faixaDescida.Position) * CFrame.Angles(0, 0, math.rad(-17.5))
		faixaDescida.CanCollide = false
	end

	-- Bambuzal a nordeste (os quatis espiam entre os bambus) ----------
	do
		local verdeBambu = Color3.fromRGB(95, 195, 110)
		local verdeBambuEscuro = Color3.fromRGB(65, 165, 85)
		local posicoes = {
			{ 78, 10 }, { 83, 14 }, { 88, 9 }, { 93, 15 }, { 98, 10 }, { 80, 21 },
			{ 86, 25 }, { 92, 22 }, { 98, 27 }, { 77, 27 }, { 90, 32 }, { 101, 18 },
			{ 74, 16 }, { 96, 5 },
		}
		for i, pos in ipairs(posicoes) do
			local altura = 13 + (i * 7) % 7
			local caule = parte("Bambu", Vector3.new(altura, 1.15, 1.15),
				Vector3.new(pos[1], altura / 2, pos[2]), i % 2 == 0 and verdeBambu or verdeBambuEscuro,
				Enum.PartType.Cylinder)
			caule.CFrame = CFrame.new(caule.Position) * CFrame.Angles(0, 0, math.rad(90))
			caule.CanCollide = false
			for anel = 1, 3 do
				local no = parte("BambuNo", Vector3.new(0.55, 1.45, 1.45),
					Vector3.new(pos[1], altura * anel / 4, pos[2]), verdeBambuEscuro, Enum.PartType.Cylinder)
				no.CFrame = CFrame.new(no.Position) * CFrame.Angles(0, 0, math.rad(90))
				no.CanCollide = false
			end
			for j = 0, 2 do
				local folha = parte("BambuFolha", Vector3.new(4.6, 0.5, 1.5),
					Vector3.new(pos[1] + (j - 1) * 1.8, altura - 0.6 + j * 0.7, pos[2]),
					Color3.fromRGB(85, 200, 105), Enum.PartType.Ball)
				folha.CFrame = CFrame.new(folha.Position) * CFrame.Angles(0, j * 1.05, math.rad((j - 1) * 24))
				folha.CanCollide = false
			end
		end
	end

	-- Plato alto ao norte: escada de pedras, rampinha e casa do Dudu --
	do
		parte("PlatoTerra", Vector3.new(190, 4.5, 66), Vector3.new(-18, 2.25, 78),
			Color3.fromRGB(165, 120, 80))
		parte("PlatoGrama", Vector3.new(190, 1.5, 66), Vector3.new(-18, 5.25, 78),
			Color3.fromRGB(130, 212, 122))
		-- Escada feita de pedras (degraus largos, o carrinho nao sobe)
		for i = 1, 4 do
			local degrau = parte("EscadaPedra", Vector3.new(11, i * 1.2, 3.4),
				Vector3.new(6, i * 0.6, 36.5 + i * 3.1), Color3.fromRGB(175, 172, 168))
			degrau.Material = Enum.Material.Slate
			parte("EscadaPedraBorda", Vector3.new(11.4, 0.45, 0.8),
				Vector3.new(6, i * 1.2 + 0.1, 35 + i * 3.1), Color3.fromRGB(150, 148, 145))
		end
		for _, lado in ipairs({ -1, 1 }) do
			for i = 0, 3 do
				local pedra = parte("EscadaPedraLateral", Vector3.new(2.2, 1.8, 2.4),
					Vector3.new(6 + lado * 6.8, 0.8 + i * 1.2, 39 + i * 3.1),
					Color3.fromRGB(160, 158, 155), Enum.PartType.Ball)
				pedra.CanCollide = false
			end
		end
		-- Rampinha ao lado da escada (escondida atras das folhas grandes)
		local rampa = parte("Rampinha", Vector3.new(8.5, 0.8, 18), Vector3.new(22, 2.8, 44),
			Color3.fromRGB(190, 145, 95))
		rampa.CFrame = CFrame.new(rampa.Position) * CFrame.Angles(math.rad(-20.5), 0, 0)
		for i = 0, 5 do
			local t = i / 5
			local ripa = parte("RampinhaRipa", Vector3.new(8.5, 0.35, 0.9),
				Vector3.new(22, 0.7 + t * 5.3, 36.5 + t * 15), corMadeiraEscura)
			ripa.CFrame = CFrame.new(ripa.Position) * CFrame.Angles(math.rad(-20.5), 0, 0)
			ripa.CanCollide = false
		end
		for _, lado in ipairs({ -1, 1 }) do
			local trilho = parte("RampinhaTrilho", Vector3.new(0.6, 0.6, 18),
				Vector3.new(22 + lado * 4.1, 3.6, 44), corMadeiraEscura)
			trilho.CFrame = CFrame.new(trilho.Position) * CFrame.Angles(math.rad(-20.5), 0, 0)
			trilho.CanCollide = false
		end
		-- Casa do Dudu no plato, com portao, janela e sacola de livros
		parte("CasaDuduParede", Vector3.new(20, 10, 14), Vector3.new(-52, 11, 84),
			Color3.fromRGB(255, 238, 205))
		for _, lado in ipairs({ -1, 1 }) do
			local agua = parte("CasaDuduTelhado", Vector3.new(13.5, 0.8, 17),
				Vector3.new(-52 + lado * 5.4, 17.6, 84), Color3.fromRGB(120, 170, 230))
			agua.CFrame = CFrame.new(agua.Position) * CFrame.Angles(0, 0, math.rad(lado * -30))
		end
		parte("CasaDuduPorta", Vector3.new(4.4, 7.6, 0.5), Vector3.new(-52, 9.8, 76.8), corMadeira)
		local macaneta = parte("CasaDuduMacaneta", Vector3.new(0.6, 0.6, 0.6),
			Vector3.new(-50.6, 9.8, 76.4), Color3.fromRGB(255, 215, 60), Enum.PartType.Ball)
		macaneta.CanCollide = false
		for _, lado in ipairs({ -1, 1 }) do
			local janela = parte("CasaDuduJanela", Vector3.new(4.2, 4.2, 0.4),
				Vector3.new(-52 + lado * 6.4, 12.4, 76.9), Color3.fromRGB(170, 225, 255))
			janela.Material = Enum.Material.Glass
			janela.Transparency = 0.2
			parte("CasaDuduJanelaCruzV", Vector3.new(0.35, 4.2, 0.45),
				Vector3.new(-52 + lado * 6.4, 12.4, 76.85), corMadeiraEscura)
			parte("CasaDuduJanelaCruzH", Vector3.new(4.2, 0.35, 0.45),
				Vector3.new(-30 + lado * 6.4, 12.4, 68.85), corMadeiraEscura)
			parte("CasaDuduFloreira", Vector3.new(4.8, 1, 1.1),
				Vector3.new(-52 + lado * 6.4, 9.9, 76.5), Color3.fromRGB(235, 120, 150))
		end
		-- Cerca e portaozinho na frente da casa
		local function cercaPlatoBib(x1, x2)
			for _, altura in ipairs({ 7.2, 8.4 }) do
				parte("CercaPlatoTravessa", Vector3.new(x2 - x1, 0.5, 0.35),
					Vector3.new((x1 + x2) / 2, altura, 72), corMadeira)
			end
			for x = x1, x2, 5.5 do
				parte("CercaPlatoPoste", Vector3.new(0.6, 3.2, 0.6), Vector3.new(x, 7.6, 72), corMadeiraEscura)
			end
		end
		cercaPlatoBib(-70, -58)
		cercaPlatoBib(-46, -34)
		for _, poste in ipairs({ -58, -46 }) do
			parte("PortaoDuduPoste", Vector3.new(0.8, 8.6, 0.8), Vector3.new(poste, 10.3, 72), corMadeiraEscura)
			local bola = parte("PortaoDuduBola", Vector3.new(1.3, 1.3, 1.3),
				Vector3.new(poste, 15, 72), Color3.fromRGB(255, 180, 90), Enum.PartType.Ball)
			bola.CanCollide = false
		end
		-- Sacola de livros do Dudu ao lado da porta
		parte("SacolaDudu", Vector3.new(3, 3.4, 2.2), Vector3.new(-44.5, 7.7, 75.5),
			Color3.fromRGB(250, 190, 90))
		for i, cor in ipairs({ Color3.fromRGB(235, 90, 90), Color3.fromRGB(90, 160, 240) }) do
			local livroSacola = parte("LivroSacolaDudu", Vector3.new(1.1, 2.6, 1.8),
				Vector3.new(-45.2 + i * 1.3, 10, 75.5), cor)
			livroSacola.CFrame = CFrame.new(livroSacola.Position) * CFrame.Angles(0, 0, math.rad(i == 1 and -9 or 9))
			livroSacola.CanCollide = false
		end
		-- Arvore e flores do plato, longe do cantinho de leitura
		local tronco = parte("ArvorePlatoTronco", Vector3.new(7, 1.6, 1.6), Vector3.new(-62, 9.5, 82),
			corMadeiraEscura, Enum.PartType.Cylinder)
		tronco.CFrame = CFrame.new(tronco.Position) * CFrame.Angles(0, 0, math.rad(90))
		local copa = parte("ArvorePlatoCopa", Vector3.new(9.5, 9.5, 9.5), Vector3.new(-62, 16.5, 82),
			Color3.fromRGB(80, 175, 85), Enum.PartType.Ball)
		copa.CanCollide = false
		for i, pos in ipairs({ { -52, 58 }, { -44, 84 }, { 16, 84 }, { 22, 66 }, { -58, 68 } }) do
			local flor = parte("FlorPlato", Vector3.new(0.9, 0.9, 0.9), Vector3.new(pos[1], 7.1, pos[2]),
				coresFloresBib[(i - 1) % #coresFloresBib + 1], Enum.PartType.Ball)
			flor.CanCollide = false
		end
	end

	-- Sol e nuvens de decoracao, bem no alto
	do
		local sol = parte("SolBib", Vector3.new(10, 10, 2.2), Vector3.new(72, 38, 78),
			Color3.fromRGB(255, 215, 70), Enum.PartType.Ball)
		sol.CanCollide = false
		sol.Material = Enum.Material.Neon
		for _, pos in ipairs({ { -58, 36, 66 }, { 30, 40, 84 }, { -20, 38, -58 } }) do
			for _, desloc in ipairs({ { 0, 0, 0 }, { 3.6, -0.8, 0 }, { -3.6, -0.8, 0 } }) do
				local nuvem = parte("NuvemBib", Vector3.new(8, 4.4, 3.6),
					Vector3.new(pos[1] + desloc[1], pos[2] + desloc[2], pos[3]),
					Color3.new(1, 1, 1), Enum.PartType.Ball)
				nuvem.CanCollide = false
			end
		end
	end

	-- Grupos moveis (carrinho, personagens, folhas, almofadas): pecas
	-- construidas nas posicoes iniciais; aplicar() reposiciona o grupo
	-- inteiro com posicao + giro (yaw/pitch/roll), mantendo cada peca
	-- no seu lugar relativo. Entradas podem ter pivo proprio (rodas
	-- girando, sineta balancando) e visibilidade por subgrupo.
	local function novoGrupoBib(origem)
		local grupo = { origem = origem, entradas = {}, pos = origem, yaw = 0, pitch = 0, roll = 0 }
		function grupo.adicionar(nome, tamanho, posLocal, cor, forma, giro, transp)
			local p = parte(nome, tamanho, posLocal, cor)
			if forma then
				p.Shape = forma
			end
			if giro then
				p.CFrame = CFrame.new(p.Position)
					* CFrame.Angles(math.rad(giro.X), math.rad(giro.Y), math.rad(giro.Z))
			end
			p.CanCollide = false
			local entrada = {
				parte = p,
				rel = CFrame.new(origem + OFFSET_BIBLIOTECA):Inverse() * p.CFrame,
				transp = transp or 0,
				visivel = true,
			}
			table.insert(grupo.entradas, entrada)
			return entrada
		end
		function grupo.aplicar()
			local base = CFrame.new(OFFSET_BIBLIOTECA + grupo.pos)
				* CFrame.Angles(0, math.rad(grupo.yaw), 0)
				* CFrame.Angles(math.rad(grupo.pitch), 0, 0)
				* CFrame.Angles(0, 0, math.rad(grupo.roll))
			for _, entrada in ipairs(grupo.entradas) do
				local extra = CFrame.new()
				if entrada.pivo then
					extra = CFrame.new(entrada.pivo)
						* CFrame.Angles(entrada.giroX or 0, 0, entrada.giroZ or 0)
						* CFrame.new(-entrada.pivo)
				end
				entrada.parte.CFrame = base * extra * entrada.rel
				entrada.parte.Transparency = entrada.visivel and entrada.transp or 1
			end
		end
		function grupo.mostrar(mostrar)
			for _, entrada in ipairs(grupo.entradas) do
				entrada.visivel = mostrar
			end
			grupo.aplicar()
		end
		return grupo
	end

	-- Livros reconheciveis: capa colorida com o desenho da historia
	-- (baleia soltando jato, caracol de chapeu, pipa com rabiola).
	-- Frente da capa virada para -Z; montarLivro gira/escala o conjunto.
	local function pecasLivroBib(tipo)
		local pecas = {}
		local function add(nome, tamanho, desloc, cor, forma, giro)
			table.insert(pecas, {
				nome = nome, tamanho = tamanho, desloc = desloc, cor = cor,
				forma = forma, giro = giro,
			})
		end
		local creme = Color3.fromRGB(255, 250, 235)
		if tipo == "baleia" then
			add("LivroBaleiaCapa", Vector3.new(3.1, 4.4, 0.6), Vector3.zero, Color3.fromRGB(70, 150, 230))
			add("LivroBaleiaPaginas", Vector3.new(2.85, 4.15, 0.5), Vector3.new(0.1, 0, 0.12), creme)
			add("LivroBaleiaLombada", Vector3.new(0.5, 4.4, 0.68), Vector3.new(-1.35, 0, 0), Color3.fromRGB(45, 110, 190))
			add("LivroBaleiaTitulo", Vector3.new(2.1, 0.55, 0.12), Vector3.new(0.2, 1.72, -0.34), creme)
			add("LivroBaleiaCorpo", Vector3.new(2.35, 1.3, 0.3), Vector3.new(0.05, -0.25, -0.46),
				Color3.fromRGB(40, 95, 175), Enum.PartType.Ball)
			add("LivroBaleiaBarriga", Vector3.new(1.95, 0.72, 0.32), Vector3.new(0.1, -0.62, -0.5),
				Color3.fromRGB(190, 225, 250), Enum.PartType.Ball)
			for _, lado in ipairs({ -1, 1 }) do
				add("LivroBaleiaCauda", Vector3.new(1.05, 0.55, 0.26), Vector3.new(-1.3, 0.28 + lado * 0.32, -0.46),
					Color3.fromRGB(40, 95, 175), Enum.PartType.Ball, Vector3.new(0, 0, lado * 38))
			end
			add("LivroBaleiaOlho", Vector3.new(0.24, 0.24, 0.16), Vector3.new(0.82, -0.08, -0.64),
				Color3.fromRGB(30, 35, 50), Enum.PartType.Ball)
			for i, desloc in ipairs({ { 0.45, 0.62 }, { 0.72, 0.95 }, { 1.02, 0.68 } }) do
				add("LivroBaleiaJato", Vector3.new(0.3, 0.62, 0.2), Vector3.new(desloc[1], desloc[2], -0.46),
					Color3.fromRGB(170, 225, 255), Enum.PartType.Ball, Vector3.new(0, 0, (i - 2) * 26))
			end
			for i = 0, 2 do
				add("LivroBaleiaOnda", Vector3.new(0.95, 0.34, 0.2), Vector3.new(-0.95 + i * 0.95, -1.58, -0.44),
					Color3.fromRGB(220, 245, 255), Enum.PartType.Ball)
			end
		elseif tipo == "caracol" then
			add("LivroCaracolCapa", Vector3.new(3.1, 4.4, 0.6), Vector3.zero, Color3.fromRGB(245, 150, 180))
			add("LivroCaracolPaginas", Vector3.new(2.85, 4.15, 0.5), Vector3.new(0.1, 0, 0.12), creme)
			add("LivroCaracolLombada", Vector3.new(0.5, 4.4, 0.68), Vector3.new(-1.35, 0, 0), Color3.fromRGB(215, 105, 145))
			add("LivroCaracolTitulo", Vector3.new(2.1, 0.55, 0.12), Vector3.new(0.2, 1.72, -0.34), creme)
			add("LivroCaracolCorpo", Vector3.new(2.25, 0.78, 0.3), Vector3.new(-0.05, -1.18, -0.46),
				Color3.fromRGB(140, 215, 140), Enum.PartType.Ball)
			add("LivroCaracolCabeca", Vector3.new(0.88, 1.0, 0.32), Vector3.new(1.02, -0.58, -0.46),
				Color3.fromRGB(165, 230, 160), Enum.PartType.Ball)
			for _, lado in ipairs({ -1, 1 }) do
				add("LivroCaracolAntena", Vector3.new(0.14, 0.85, 0.14), Vector3.new(1.02 + lado * 0.3, 0.12, -0.46),
					Color3.fromRGB(90, 180, 100), nil, Vector3.new(0, 0, lado * -18))
				add("LivroCaracolAntenaPonta", Vector3.new(0.3, 0.3, 0.2), Vector3.new(1.02 + lado * 0.45, 0.55, -0.46),
					Color3.fromRGB(255, 215, 80), Enum.PartType.Ball)
			end
			add("LivroCaracolConcha", Vector3.new(0.32, 1.95, 1.95), Vector3.new(-0.5, -0.12, -0.48),
				Color3.fromRGB(250, 160, 80), Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
			add("LivroCaracolEspiral", Vector3.new(0.34, 1.3, 1.3), Vector3.new(-0.5, -0.12, -0.58),
				Color3.fromRGB(235, 110, 90), Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
			add("LivroCaracolEspiral2", Vector3.new(0.36, 0.68, 0.68), Vector3.new(-0.5, -0.12, -0.66),
				Color3.fromRGB(255, 205, 130), Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
			-- Chapeu quase do tamanho da pagina, como no roteiro
			add("LivroCaracolChapeuAba", Vector3.new(0.18, 2.1, 2.1), Vector3.new(0.95, 0.62, -0.46),
				Color3.fromRGB(255, 215, 80), Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
			add("LivroCaracolChapeuCopa", Vector3.new(1.15, 0.85, 1.15), Vector3.new(0.95, 1.02, -0.46),
				Color3.fromRGB(235, 90, 90), Enum.PartType.Ball)
			add("LivroCaracolOlho", Vector3.new(0.22, 0.22, 0.16), Vector3.new(1.18, -0.48, -0.64),
				Color3.fromRGB(35, 30, 25), Enum.PartType.Ball)
		else -- pipa
			add("LivroPipaCapa", Vector3.new(3.1, 4.4, 0.6), Vector3.zero, Color3.fromRGB(250, 205, 80))
			add("LivroPipaPaginas", Vector3.new(2.85, 4.15, 0.5), Vector3.new(0.1, 0, 0.12), creme)
			add("LivroPipaLombada", Vector3.new(0.5, 4.4, 0.68), Vector3.new(-1.35, 0, 0), Color3.fromRGB(230, 165, 45))
			add("LivroPipaTitulo", Vector3.new(2.1, 0.55, 0.12), Vector3.new(0.2, 1.72, -0.34), creme)
			add("LivroPipaLosango", Vector3.new(1.75, 1.75, 0.24), Vector3.new(0.25, 0.5, -0.46),
				Color3.fromRGB(235, 90, 90), nil, Vector3.new(0, 0, 45))
			add("LivroPipaLosango2", Vector3.new(1.1, 1.1, 0.26), Vector3.new(0.25, 0.5, -0.5),
				Color3.fromRGB(80, 200, 200), nil, Vector3.new(0, 0, 45))
			add("LivroPipaVaretaV", Vector3.new(0.14, 2.3, 0.14), Vector3.new(0.25, 0.5, -0.56), corMadeiraEscura)
			add("LivroPipaVaretaH", Vector3.new(2.3, 0.14, 0.14), Vector3.new(0.25, 0.5, -0.56), corMadeiraEscura)
			for i = 0, 3 do
				add("LivroPipaRabiola", Vector3.new(0.12, 0.62, 0.12),
					Vector3.new(0.1 - i * 0.34, -0.95 - i * 0.42, -0.46),
					Color3.fromRGB(90, 80, 70), nil, Vector3.new(0, 0, 38))
				add("LivroPipaLacinho", Vector3.new(0.5, 0.34, 0.18),
					Vector3.new(-0.05 - i * 0.34, -1.18 - i * 0.42, -0.48),
					i % 2 == 0 and Color3.fromRGB(120, 210, 130) or Color3.fromRGB(190, 140, 240),
					Enum.PartType.Ball, Vector3.new(0, 0, i % 2 == 0 and 30 or -30))
			end
			add("LivroPipaNuvem", Vector3.new(1.25, 0.62, 0.22), Vector3.new(-0.95, 1.28, -0.44),
				Color3.new(1, 1, 1), Enum.PartType.Ball)
			add("LivroPipaSol", Vector3.new(0.2, 0.85, 0.85), Vector3.new(1.08, 1.32, -0.44),
				Color3.fromRGB(255, 170, 60), Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		end
		return pecas
	end
	local function montarLivroBib(adicionar, centro, tipo, escala, yawGraus)
		local yaw = math.rad(yawGraus or 0)
		local cosY, sinY = math.cos(yaw), math.sin(yaw)
		for _, peca in ipairs(pecasLivroBib(tipo)) do
			local d = peca.desloc * escala
			local girado = Vector3.new(d.X * cosY + d.Z * sinY, d.Y, -d.X * sinY + d.Z * cosY)
			local giro = peca.giro or Vector3.zero
			adicionar(peca.nome, peca.tamanho * escala, centro + girado, peca.cor, peca.forma,
				Vector3.new(giro.X, giro.Y + (yawGraus or 0), giro.Z))
		end
	end
	-- Livro aberto deitado (leitura dos quatis e do Dudu)
	local function montarLivroAbertoBib(adicionar, centro, tipo, escala, yawGraus)
		local yaw = math.rad(yawGraus or 0)
		local cosY, sinY = math.cos(yaw), math.sin(yaw)
		local function add(nome, tamanho, desloc, cor, forma, giro)
			local d = desloc * escala
			local girado = Vector3.new(d.X * cosY + d.Z * sinY, d.Y, -d.X * sinY + d.Z * cosY)
			local g = giro or Vector3.zero
			adicionar(nome, tamanho * escala, centro + girado, cor, forma,
				Vector3.new(g.X, g.Y + (yawGraus or 0), g.Z))
		end
		local creme = Color3.fromRGB(255, 250, 235)
		local corCapa = tipo == "baleia" and Color3.fromRGB(70, 150, 230) or Color3.fromRGB(245, 150, 180)
		add("LivroAbertoCapa", Vector3.new(6.6, 0.35, 4.8), Vector3.new(0, 0.18, 0), corCapa)
		for _, lado in ipairs({ -1, 1 }) do
			add("LivroAbertoPagina", Vector3.new(3.05, 0.24, 4.35), Vector3.new(lado * 1.5, 0.52, 0),
				creme, nil, Vector3.new(0, 0, lado * -11))
		end
		-- Linhinhas de texto na pagina esquerda
		for i = 0, 4 do
			add("LivroAbertoLinha", Vector3.new(2.1 - (i % 2) * 0.5, 0.1, 0.3),
				Vector3.new(-1.55, 0.72, -1.5 + i * 0.75), Color3.fromRGB(120, 110, 100),
				nil, Vector3.new(0, 0, 11))
		end
		if tipo == "baleia" then
			add("LivroAbertoBaleia", Vector3.new(2.3, 0.3, 1.25), Vector3.new(1.5, 0.74, 0.1),
				Color3.fromRGB(40, 95, 175), Enum.PartType.Ball, Vector3.new(0, 0, -11))
			add("LivroAbertoBaleiaBarriga", Vector3.new(1.9, 0.32, 0.7), Vector3.new(1.55, 0.76, 0.45),
				Color3.fromRGB(190, 225, 250), Enum.PartType.Ball, Vector3.new(0, 0, -11))
			for _, lado in ipairs({ -1, 1 }) do
				add("LivroAbertoBaleiaCauda", Vector3.new(0.95, 0.26, 0.55), Vector3.new(0.28, 0.74, -0.25 + lado * 0.4),
					Color3.fromRGB(40, 95, 175), Enum.PartType.Ball, Vector3.new(0, lado * 35, -11))
			end
			add("LivroAbertoBaleiaOlho", Vector3.new(0.24, 0.2, 0.24), Vector3.new(2.3, 0.92, -0.18),
				Color3.fromRGB(30, 35, 50), Enum.PartType.Ball)
			for i = 0, 2 do
				add("LivroAbertoOnda", Vector3.new(0.8, 0.2, 0.34), Vector3.new(0.75 + i * 0.8, 0.74, 1.35),
					Color3.fromRGB(120, 200, 245), Enum.PartType.Ball, Vector3.new(0, 0, -11))
			end
		else
			add("LivroAbertoConcha", Vector3.new(0.3, 1.8, 1.8), Vector3.new(1.35, 0.72, -0.2),
				Color3.fromRGB(250, 160, 80), Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
			add("LivroAbertoEspiral", Vector3.new(0.32, 1.15, 1.15), Vector3.new(1.35, 0.78, -0.2),
				Color3.fromRGB(235, 110, 90), Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
			add("LivroAbertoCaracolCorpo", Vector3.new(2.1, 0.28, 0.75), Vector3.new(1.5, 0.72, 0.95),
				Color3.fromRGB(140, 215, 140), Enum.PartType.Ball, Vector3.new(0, 0, -11))
			add("LivroAbertoChapeu", Vector3.new(0.2, 1.7, 1.7), Vector3.new(2.35, 0.86, 0.55),
				Color3.fromRGB(255, 215, 80), Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		end
	end

	-- O carrinho de madeira (grupo movel, frente = +Z, alca na frente,
	-- capas dos livros e placa viradas para quem segue atras, -Z) -----
	local CARRINHO_CASA = Vector3.new(-62, 0, -16)
	local carrinho = novoGrupoBib(CARRINHO_CASA)
	local giroRodas = 0
	local balancoSineta = 0
	local tocandoSineta = false
	local visibilidadeCarrinho = {
		base = true, poeira = true, placa = false, sineta = false, fita = false,
		desenho = false, livroBaleia = false, livroCaracol = false, livroPipa = false,
	}
	local function pecaCarrinho(grupoNome, nome, tamanho, desloc, cor, forma, giro, transp)
		local entrada = carrinho.adicionar(nome, tamanho, CARRINHO_CASA + desloc, cor, forma, giro, transp)
		entrada.grupo = grupoNome
		return entrada
	end
	do
		local madeira = Color3.fromRGB(175, 130, 80)
		local madeiraClara = Color3.fromRGB(200, 155, 100)
		-- Caixa de tabuas com borda baixinha (metade das capas de fora)
		pecaCarrinho("base", "CarrinhoFundo", Vector3.new(11, 0.7, 7), Vector3.new(0, 2.6, 0), madeira)
		for _, lado in ipairs({ -1, 1 }) do
			pecaCarrinho("base", "CarrinhoLateral", Vector3.new(0.6, 3.1, 7), Vector3.new(lado * 5.25, 4.2, 0), madeira)
			pecaCarrinho("base", "CarrinhoLateralRipa", Vector3.new(0.75, 0.55, 7.1), Vector3.new(lado * 5.25, 5.85, 0), corMadeiraEscura)
			pecaCarrinho("base", "CarrinhoLateralFaixa", Vector3.new(0.72, 0.5, 7.05), Vector3.new(lado * 5.25, 3.6, 0), madeiraClara)
			for _, ponta in ipairs({ -1, 1 }) do
				pecaCarrinho("base", "CarrinhoCanto", Vector3.new(0.85, 3.6, 0.85),
					Vector3.new(lado * 5.25, 4.3, ponta * 3.25), corMadeiraEscura)
			end
			-- Pezinhos de apoio atras
			pecaCarrinho("base", "CarrinhoPe", Vector3.new(0.7, 2.6, 0.7), Vector3.new(lado * 4.4, 1.3, -2.9),
				corMadeiraEscura, nil, Vector3.new(12, 0, 0))
		end
		pecaCarrinho("base", "CarrinhoFrente", Vector3.new(11, 3.1, 0.6), Vector3.new(0, 4.2, 3.25), madeira)
		pecaCarrinho("base", "CarrinhoFrenteRipa", Vector3.new(11.1, 0.55, 0.75), Vector3.new(0, 5.85, 3.25), corMadeiraEscura)
		pecaCarrinho("base", "CarrinhoTras", Vector3.new(11, 2.3, 0.6), Vector3.new(0, 3.75, -3.25), madeira)
		pecaCarrinho("base", "CarrinhoTrasRipa", Vector3.new(11.1, 0.55, 0.75), Vector3.new(0, 5.0, -3.25), corMadeiraEscura)
		for i = -2, 2 do
			pecaCarrinho("base", "CarrinhoTabuaTras", Vector3.new(0.4, 2.3, 0.72), Vector3.new(i * 2.2, 3.75, -3.25), madeiraClara)
		end
		-- Eixo e duas rodas grandes de madeira com raios (giram andando)
		pecaCarrinho("base", "CarrinhoEixo", Vector3.new(12.6, 0.7, 0.7), Vector3.new(0, 2.9, 0.4),
			corMadeiraEscura, Enum.PartType.Cylinder)
		for _, lado in ipairs({ -1, 1 }) do
			local centroRoda = Vector3.new(lado * 6.15, 2.9, 0.4)
			local aro = pecaCarrinho("base", "CarrinhoRodaAro", Vector3.new(0.95, 5.8, 5.8), centroRoda,
				corMadeiraEscura, Enum.PartType.Cylinder)
			aro.pivo = centroRoda
			aro.tipoGiro = "roda"
			local miolo = pecaCarrinho("base", "CarrinhoRodaMiolo", Vector3.new(1.25, 4.7, 4.7), centroRoda,
				madeiraClara, Enum.PartType.Cylinder)
			miolo.pivo = centroRoda
			miolo.tipoGiro = "roda"
			for i = 0, 2 do
				local raio = pecaCarrinho("base", "CarrinhoRodaRaio", Vector3.new(1.35, 5.3, 0.6), centroRoda,
					madeira, nil, Vector3.new(i * 60, 0, 0))
				raio.pivo = centroRoda
				raio.tipoGiro = "roda"
			end
			local cubo = pecaCarrinho("base", "CarrinhoRodaCubo", Vector3.new(1.5, 1.7, 1.7), centroRoda,
				Color3.fromRGB(255, 205, 60), Enum.PartType.Cylinder)
			cubo.pivo = centroRoda
			cubo.tipoGiro = "roda"
			cubo.parte.Material = Enum.Material.Metal
		end
		-- Alca comprida para puxar, com travessao na ponta
		for _, lado in ipairs({ -1, 1 }) do
			pecaCarrinho("base", "CarrinhoAlca", Vector3.new(0.55, 0.55, 6.4), Vector3.new(lado * 3.6, 4.05, 6.2),
				corMadeiraEscura, nil, Vector3.new(-11, 0, 0))
		end
		pecaCarrinho("base", "CarrinhoAlcaTravessao", Vector3.new(7.9, 0.62, 0.62), Vector3.new(0, 4.68, 9.15),
			corMadeira, Enum.PartType.Cylinder)
		-- Poeira do galpao (some quando a Nina limpa)
		local corPoeira = Color3.fromRGB(205, 195, 175)
		pecaCarrinho("poeira", "CarrinhoPoeiraFundo", Vector3.new(10.4, 0.35, 6.4), Vector3.new(0, 3.1, 0), corPoeira, nil, nil, 0.25)
		for _, lado in ipairs({ -1, 1 }) do
			pecaCarrinho("poeira", "CarrinhoPoeiraLateral", Vector3.new(0.3, 2.6, 6.6), Vector3.new(lado * 5.62, 4.4, 0), corPoeira, nil, nil, 0.35)
			local nuvem = pecaCarrinho("poeira", "CarrinhoPoeiraNuvem", Vector3.new(2.6, 1.1, 2.2),
				Vector3.new(lado * 3.4, 6.2, -2.4), corPoeira, Enum.PartType.Ball, nil, 0.3)
			nuvem.parte.CanCollide = false
		end
		pecaCarrinho("poeira", "CarrinhoPoeiraTras", Vector3.new(10.6, 2.0, 0.3), Vector3.new(0, 4.1, -3.62), corPoeira, nil, nil, 0.35)
		-- Placa do Teo atras: livro aberto desenhado em tracos simples
		pecaCarrinho("placa", "PlacaCarrinho", Vector3.new(8.8, 4.7, 0.45), Vector3.new(0, 4.35, -3.85),
			Color3.fromRGB(235, 205, 160))
		for _, lado in ipairs({ -1, 1 }) do
			pecaCarrinho("placa", "PlacaCarrinhoMoldura", Vector3.new(0.55, 4.9, 0.55), Vector3.new(lado * 4.4, 4.35, -3.85), corMadeiraEscura)
			pecaCarrinho("placa", "PlacaLivroCapa", Vector3.new(3.5, 2.9, 0.22), Vector3.new(lado * 1.72, 4.35, -4.12),
				Color3.fromRGB(80, 180, 200), nil, Vector3.new(0, lado * -14, 0))
			pecaCarrinho("placa", "PlacaLivroPagina", Vector3.new(3.2, 2.6, 0.24), Vector3.new(lado * 1.62, 4.35, -4.26),
				Color3.fromRGB(255, 250, 235), nil, Vector3.new(0, lado * -14, 0))
			for i = 0, 2 do
				pecaCarrinho("placa", "PlacaLivroLinha", Vector3.new(2.1 - i * 0.35, 0.2, 0.12),
					Vector3.new(lado * 1.62, 4.95 - i * 0.62, -4.44), Color3.fromRGB(120, 110, 100),
					nil, Vector3.new(0, lado * -14, 0))
			end
		end
		pecaCarrinho("placa", "PlacaLivroLombada", Vector3.new(0.4, 2.9, 0.3), Vector3.new(0, 4.35, -4.3), Color3.fromRGB(55, 140, 165))
		-- Os tres livros em pe, capas aparecendo para quem segue
		for i, tipo in ipairs({ "baleia", "caracol", "pipa" }) do
			local grupoNome = "livro" .. string.upper(string.sub(tipo, 1, 1)) .. string.sub(tipo, 2)
			montarLivroBib(function(nome, tamanho, posLocal, cor, forma, giro)
				pecaCarrinho(grupoNome, nome, tamanho, posLocal - CARRINHO_CASA, cor, forma, giro)
			end, CARRINHO_CASA + Vector3.new((i - 2) * 3.45, 6.35, 0.7), tipo, 1, 0)
		end
		-- Fita larga na frente das capas (depois da queda na descida)
		pecaCarrinho("fita", "FitaCarrinho", Vector3.new(10.7, 1.55, 0.28), Vector3.new(0, 6.15, -0.05),
			Color3.fromRGB(235, 80, 110))
		for i = -3, 3 do
			local bolinha = pecaCarrinho("fita", "FitaBolinha", Vector3.new(0.55, 0.55, 0.2),
				Vector3.new(i * 1.45, 6.15 + (i % 2 == 0 and 0.32 or -0.32), -0.24),
				Color3.new(1, 1, 1), Enum.PartType.Ball)
			bolinha.parte.CanCollide = false
		end
		for _, lado in ipairs({ -1, 1 }) do
			pecaCarrinho("fita", "FitaPonta", Vector3.new(0.3, 1.55, 2.2), Vector3.new(lado * 5.45, 6.15, 1.0),
				Color3.fromRGB(215, 60, 95))
			pecaCarrinho("fita", "FitaLaco", Vector3.new(1.15, 0.75, 0.4), Vector3.new(lado * 5.5, 6.95, -0.1),
				Color3.fromRGB(255, 130, 165), Enum.PartType.Ball, Vector3.new(0, 0, lado * 28))
		end
		-- Sineta dourada amarrada com laco grande na alca
		local pivoSineta = Vector3.new(1.9, 4.68, 9.15)
		local function pecaSineta(nome, tamanho, desloc, cor, forma, giro)
			local entrada = pecaCarrinho("sineta", nome, tamanho, desloc, cor, forma, giro)
			entrada.pivo = pivoSineta
			entrada.tipoGiro = "sineta"
			return entrada
		end
		for _, lado in ipairs({ -1, 1 }) do
			pecaSineta("SinetaLaco", Vector3.new(1.35, 0.8, 0.45), pivoSineta + Vector3.new(lado * 0.75, 0.55, 0),
				Color3.fromRGB(235, 80, 110), Enum.PartType.Ball, Vector3.new(0, 0, lado * 30))
		end
		pecaSineta("SinetaLacoNo", Vector3.new(0.62, 0.62, 0.62), pivoSineta + Vector3.new(0, 0.45, 0),
			Color3.fromRGB(215, 60, 95), Enum.PartType.Ball)
		pecaSineta("SinetaCorda", Vector3.new(0.22, 0.85, 0.22), pivoSineta + Vector3.new(0, -0.35, 0), corMadeiraEscura)
		local sino = pecaSineta("Sineta", Vector3.new(1.65, 1.5, 1.65), pivoSineta + Vector3.new(0, -1.35, 0),
			Color3.fromRGB(255, 205, 60), Enum.PartType.Ball)
		sino.parte.Material = Enum.Material.Metal
		local boca = pecaSineta("SinetaBoca", Vector3.new(0.5, 1.95, 1.95), pivoSineta + Vector3.new(0, -2.0, 0),
			Color3.fromRGB(240, 180, 45), Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		boca.parte.Material = Enum.Material.Metal
		pecaSineta("SinetaBadalo", Vector3.new(0.55, 0.55, 0.55), pivoSineta + Vector3.new(0, -2.35, 0),
			Color3.fromRGB(160, 110, 40), Enum.PartType.Ball)
		-- Desenho da baleia do Dudu preso na lateral (final da historia)
		pecaCarrinho("desenho", "DesenhoLateralPapel", Vector3.new(0.28, 4.3, 5.6), Vector3.new(5.72, 4.5, 0.3),
			Color3.fromRGB(255, 252, 240))
		local azulDesenho = Color3.fromRGB(55, 135, 225)
		-- Baleia SALTANDO: cabeca para cima (z alto, y alto), rabo
		-- para baixo perto das ondas (v52), igual ao cavalete
		pecaCarrinho("desenho", "DesenhoLateralBaleia", Vector3.new(0.5, 2.4, 2.4), Vector3.new(6.12, 5.45, 1.55),
			azulDesenho, Enum.PartType.Cylinder, Vector3.new(-42, 0, 0))
		pecaCarrinho("desenho", "DesenhoLateralBaleiaMeio", Vector3.new(0.5, 2.05, 2.05), Vector3.new(6.12, 4.7, 0.55),
			azulDesenho, Enum.PartType.Cylinder, Vector3.new(-42, 0, 0))
		pecaCarrinho("desenho", "DesenhoLateralBaleiaCaudaCorpo", Vector3.new(0.5, 1.5, 1.5), Vector3.new(6.12, 4.05, -0.4),
			azulDesenho, Enum.PartType.Cylinder, Vector3.new(-42, 0, 0))
		pecaCarrinho("desenho", "DesenhoLateralBarriga", Vector3.new(0.54, 1.8, 1.8), Vector3.new(6.14, 5.0, 1.85),
			Color3.fromRGB(205, 235, 252), Enum.PartType.Cylinder, Vector3.new(-42, 0, 0))
		-- Cauda bifurcada embaixo: giro X 110/160 aponta os lobos
		-- para baixo (-y) espalhados em -z
		for _, angulo in ipairs({ 110, 160 }) do
			local rad = math.rad(angulo)
			local dirY, dirZ = -math.sin(rad), math.cos(rad)
			pecaCarrinho("desenho", "DesenhoLateralCauda", Vector3.new(0.5, 0.5, 1.2),
				Vector3.new(6.12, 3.55 + dirY * 0.5, -1.05 + dirZ * 0.5), azulDesenho,
				Enum.PartType.Block, Vector3.new(angulo, 0, 0))
			pecaCarrinho("desenho", "DesenhoLateralCaudaPonta", Vector3.new(0.5, 0.28, 0.65),
				Vector3.new(6.12, 3.55 + dirY * 1.0, -1.05 + dirZ * 1.0), azulDesenho,
				Enum.PartType.Block, Vector3.new(angulo, 0, 0))
		end
		pecaCarrinho("desenho", "DesenhoLateralNadadeira", Vector3.new(0.52, 0.6, 1.2), Vector3.new(6.14, 4.15, 1.35),
			Color3.fromRGB(40, 110, 200), Enum.PartType.Block, Vector3.new(55, 0, 0))
		pecaCarrinho("desenho", "DesenhoLateralOlho", Vector3.new(0.56, 0.42, 0.42), Vector3.new(6.16, 5.7, 2.15),
			Color3.fromRGB(25, 30, 48), Enum.PartType.Cylinder)
		pecaCarrinho("desenho", "DesenhoLateralBochecha", Vector3.new(0.54, 0.46, 0.46), Vector3.new(6.16, 5.3, 1.95),
			Color3.fromRGB(255, 170, 190), Enum.PartType.Cylinder)
		for _, gota in ipairs({
			{ 6.28, 1.25, 0.24 }, { 6.42, 1.55, 0.3 }, { 6.45, 1.85, 0.32 },
			{ 6.45, 2.12, 0.27 }, { 6.25, 2.35, 0.22 },
		}) do
			pecaCarrinho("desenho", "DesenhoLateralGota", Vector3.new(0.34, gota[3], gota[3]),
				Vector3.new(6.12, gota[1], gota[2]), Color3.fromRGB(140, 215, 255),
				Enum.PartType.Cylinder)
		end
		for fileira = 0, 1 do
			for i = 0, 6 do
				pecaCarrinho("desenho", "DesenhoLateralOnda", Vector3.new(0.5, 0.15, 0.78),
					Vector3.new(6.12, 2.78 - fileira * 0.38 + (i % 2) * 0.13, -2.05 + i * 0.72),
					fileira == 0 and Color3.fromRGB(90, 190, 245) or Color3.fromRGB(150, 215, 250),
					Enum.PartType.Block, Vector3.new(i % 2 == 0 and 17 or -17, 0, 0))
			end
		end
		for _, canto in ipairs({ { 5.8, 6.05, -1.9 }, { 5.8, 6.05, 2.5 } }) do
			pecaCarrinho("desenho", "DesenhoLateralFita", Vector3.new(0.4, 0.7, 0.7),
				Vector3.new(canto[1], canto[2], canto[3]), Color3.fromRGB(255, 215, 120))
		end
	end
	local function aplicarCarrinho()
		for _, entrada in ipairs(carrinho.entradas) do
			entrada.visivel = visibilidadeCarrinho[entrada.grupo] == true
			if entrada.tipoGiro == "roda" then
				entrada.giroX = giroRodas
			elseif entrada.tipoGiro == "sineta" then
				entrada.giroX = balancoSineta
			end
		end
		carrinho.aplicar()
	end
	-- Ancora invisivel para poeira/brilhos sobre o carrinho
	local ancoraCarrinho = pecaCarrinho("base", "CarrinhoAncora", Vector3.new(1, 1, 1),
		Vector3.new(0, 8.6, 0), Color3.fromRGB(255, 220, 120), nil, nil, 1)
	local function criarEmissorBib(alvo, cor, tamanho)
		local emissor = Instance.new("ParticleEmitter")
		emissor.Rate = 0
		emissor.Lifetime = NumberRange.new(0.7, 1.4)
		emissor.Speed = NumberRange.new(1.5, 3.5)
		emissor.Size = NumberSequence.new(tamanho or 0.45)
		emissor.Color = ColorSequence.new(cor)
		emissor.Parent = alvo
		return emissor
	end
	local poeiraEmissor = criarEmissorBib(ancoraCarrinho.parte, Color3.fromRGB(220, 205, 180), 0.8)
	local brilhoCarrinho = criarEmissorBib(ancoraCarrinho.parte, Color3.fromRGB(255, 220, 120), 0.45)
	aplicarCarrinho()

	-- Personagens (grupos moveis; construidos olhando para -Z) --------
	local function rotuloNpcBib(alvo, chave, altura, largura)
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.new(0, largura or 170, 0, 40)
		bb.StudsOffset = Vector3.new(0, altura, 0)
		bb.AlwaysOnTop = false
		bb.MaxDistance = 55
		bb.Parent = alvo
		local rotulo = Instance.new("TextLabel")
		rotulo.Size = UDim2.fromScale(1, 1)
		rotulo.BackgroundTransparency = 1
		rotulo.Font = Enum.Font.FredokaOne
		rotulo.TextScaled = true
		rotulo.TextColor3 = Color3.new(1, 1, 1)
		rotulo.TextStrokeTransparency = 0.35
		registrarTexto(rotulo, chave)
		rotulo.Parent = bb
		return bb
	end
	local function criarNinaBib(base)
		local grupo = novoGrupoBib(base)
		local marrom = Color3.fromRGB(150, 105, 70)
		local claro = Color3.fromRGB(190, 145, 100)
		local corpo = grupo.adicionar("NinaBibCorpo", Vector3.new(3.4, 2.6, 4.2), base + Vector3.new(0, 1.7, 0), marrom, Enum.PartType.Ball)
		grupo.adicionar("NinaBibCabeca", Vector3.new(2.4, 2.1, 2.2), base + Vector3.new(0, 3.3, -1.4), marrom, Enum.PartType.Ball)
		grupo.adicionar("NinaBibFocinho", Vector3.new(1.7, 1.2, 1.4), base + Vector3.new(0, 2.9, -2.7), claro, Enum.PartType.Ball)
		grupo.adicionar("NinaBibNariz", Vector3.new(0.55, 0.4, 0.4), base + Vector3.new(0, 3.15, -3.4), Color3.fromRGB(90, 55, 40), Enum.PartType.Ball)
		grupo.adicionar("NinaBibDente", Vector3.new(0.5, 0.55, 0.25), base + Vector3.new(0, 2.35, -3.25), Color3.new(1, 1, 1))
		for _, lado in ipairs({ -1, 1 }) do
			grupo.adicionar("NinaBibOrelha", Vector3.new(0.7, 0.7, 0.35), base + Vector3.new(lado * 0.95, 4.35, -1.2), claro, Enum.PartType.Ball)
			grupo.adicionar("NinaBibOlho", Vector3.new(0.42, 0.42, 0.42), base + Vector3.new(lado * 0.75, 3.7, -2.35), Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
			grupo.adicionar("NinaBibPata", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, -1.3), claro)
			grupo.adicionar("NinaBibPataTras", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, 1.4), claro)
		end
		rotuloNpcBib(corpo.parte, "ninaOi", 4.6)
		grupo.aplicar()
		return grupo
	end
	local function criarTeoBib(base)
		local grupo = novoGrupoBib(base)
		local verde = Color3.fromRGB(85, 190, 95)
		local claro = Color3.fromRGB(215, 245, 190)
		local corpo = grupo.adicionar("TeoBibCorpo", Vector3.new(3, 2.7, 2.8), base + Vector3.new(0, 1.6, 0), verde, Enum.PartType.Ball)
		grupo.adicionar("TeoBibBarriga", Vector3.new(2, 2, 1.2), base + Vector3.new(0, 1.35, -1.15), claro, Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			grupo.adicionar("TeoBibOlhoBase", Vector3.new(0.95, 0.95, 0.95), base + Vector3.new(lado * 0.8, 3.15, -0.7), verde, Enum.PartType.Ball)
			grupo.adicionar("TeoBibOlho", Vector3.new(0.72, 0.72, 0.72), base + Vector3.new(lado * 0.8, 3.3, -1.05), Color3.new(1, 1, 1), Enum.PartType.Ball)
			grupo.adicionar("TeoBibPupila", Vector3.new(0.36, 0.36, 0.36), base + Vector3.new(lado * 0.8, 3.35, -1.42), Color3.fromRGB(30, 30, 40), Enum.PartType.Ball)
			grupo.adicionar("TeoBibBochecha", Vector3.new(0.6, 0.45, 0.3), base + Vector3.new(lado * 1.25, 2.15, -1.25), Color3.fromRGB(255, 170, 180), Enum.PartType.Ball)
			grupo.adicionar("TeoBibPerna", Vector3.new(1.5, 0.8, 2.2), base + Vector3.new(lado * 1.7, 0.4, 0.5), verde, Enum.PartType.Ball)
			grupo.adicionar("TeoBibPe", Vector3.new(1.3, 0.45, 1.1), base + Vector3.new(lado * 1.8, 0.25, -1.2), claro, Enum.PartType.Ball)
			grupo.adicionar("TeoBibBraco", Vector3.new(0.55, 1.5, 0.55), base + Vector3.new(lado * 1.65, 1.7, -0.7), verde, nil, Vector3.new(0, 0, lado * 22))
		end
		rotuloNpcBib(corpo.parte, "teoOi", 3.9)
		grupo.aplicar()
		return grupo
	end
	local function criarCoelhoBib(base, corCorpo, corClara, ehIrma)
		local grupo = novoGrupoBib(base)
		local corpo = grupo.adicionar("CoelhoBibCorpo", Vector3.new(2.7, 3.1, 2.5), base + Vector3.new(0, 1.85, 0), corCorpo, Enum.PartType.Ball)
		grupo.adicionar("CoelhoBibBarriga", Vector3.new(1.8, 2.2, 1.1), base + Vector3.new(0, 1.65, -1.05), corClara, Enum.PartType.Ball)
		grupo.adicionar("CoelhoBibCabeca", Vector3.new(2.3, 2.2, 2.1), base + Vector3.new(0, 4.15, -0.25), corCorpo, Enum.PartType.Ball)
		grupo.adicionar("CoelhoBibFocinho", Vector3.new(1.35, 0.95, 0.95), base + Vector3.new(0, 3.75, -1.35), corClara, Enum.PartType.Ball)
		grupo.adicionar("CoelhoBibNariz", Vector3.new(0.42, 0.32, 0.3), base + Vector3.new(0, 4.02, -1.82), Color3.fromRGB(240, 130, 160), Enum.PartType.Ball)
		grupo.adicionar("CoelhoBibDente", Vector3.new(0.55, 0.62, 0.22), base + Vector3.new(0, 3.28, -1.72), Color3.new(1, 1, 1))
		for _, lado in ipairs({ -1, 1 }) do
			-- Orelhas bem compridas, levemente inclinadas para fora
			grupo.adicionar("CoelhoBibOrelha", Vector3.new(0.72, 3.1, 0.42), base + Vector3.new(lado * 0.68, 6.55, -0.1),
				corCorpo, Enum.PartType.Ball, Vector3.new(0, 0, lado * -11))
			grupo.adicionar("CoelhoBibOrelhaDentro", Vector3.new(0.4, 2.4, 0.24), base + Vector3.new(lado * 0.78, 6.5, -0.36),
				Color3.fromRGB(255, 190, 205), Enum.PartType.Ball, Vector3.new(0, 0, lado * -11))
			grupo.adicionar("CoelhoBibOlho", Vector3.new(0.4, 0.48, 0.3), base + Vector3.new(lado * 0.68, 4.45, -1.22),
				Color3.fromRGB(35, 30, 40), Enum.PartType.Ball)
			grupo.adicionar("CoelhoBibBochecha", Vector3.new(0.58, 0.42, 0.28), base + Vector3.new(lado * 1.08, 3.95, -1.12),
				Color3.fromRGB(255, 180, 195), Enum.PartType.Ball)
			grupo.adicionar("CoelhoBibBraco", Vector3.new(0.58, 1.7, 0.58), base + Vector3.new(lado * 1.5, 2.2, -0.65),
				corCorpo, nil, Vector3.new(-18, 0, lado * 20))
			grupo.adicionar("CoelhoBibPe", Vector3.new(0.95, 0.55, 2.1), base + Vector3.new(lado * 0.85, 0.3, -0.85), corClara, Enum.PartType.Ball)
		end
		grupo.adicionar("CoelhoBibRabinho", Vector3.new(1.05, 1.05, 1.05), base + Vector3.new(0, 1.35, 1.35),
			Color3.new(1, 1, 1), Enum.PartType.Ball)
		if ehIrma then
			for _, lado in ipairs({ -1, 1 }) do
				grupo.adicionar("IrmaBibLaco", Vector3.new(0.85, 0.55, 0.35), base + Vector3.new(0.95 + lado * 0.5, 5.35, -0.75),
					Color3.fromRGB(235, 80, 110), Enum.PartType.Ball, Vector3.new(0, 0, lado * 30))
			end
			grupo.adicionar("IrmaBibLacoNo", Vector3.new(0.45, 0.45, 0.45), base + Vector3.new(0.95, 5.35, -0.85),
				Color3.fromRGB(215, 60, 95), Enum.PartType.Ball)
		end
		grupo.aplicar()
		return grupo, corpo.parte
	end
	local function criarQuatiBib(base, escala)
		local grupo = novoGrupoBib(base)
		local marrom = Color3.fromRGB(165, 115, 75)
		local claro = Color3.fromRGB(230, 200, 160)
		local escuro = Color3.fromRGB(105, 72, 45)
		local function add(nome, tamanho, desloc, cor, forma, giro)
			return grupo.adicionar(nome, tamanho * escala, base + desloc * escala, cor, forma, giro)
		end
		local corpo = add("QuatiCorpo", Vector3.new(2.1, 1.9, 3.0), Vector3.new(0, 1.35, 0.3), marrom, Enum.PartType.Ball)
		add("QuatiCabeca", Vector3.new(1.7, 1.6, 1.7), Vector3.new(0, 2.15, -1.35), marrom, Enum.PartType.Ball)
		-- Focinho comprido e pontudo de quati
		add("QuatiFocinho", Vector3.new(0.85, 0.8, 1.7), Vector3.new(0, 1.95, -2.55), claro, Enum.PartType.Ball)
		add("QuatiNariz", Vector3.new(0.5, 0.45, 0.5), Vector3.new(0, 2.05, -3.35), Color3.fromRGB(60, 40, 35), Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			add("QuatiOrelha", Vector3.new(0.68, 0.68, 0.32), Vector3.new(lado * 0.72, 2.95, -1.15), escuro, Enum.PartType.Ball)
			add("QuatiOrelhaDentro", Vector3.new(0.38, 0.38, 0.2), Vector3.new(lado * 0.72, 2.95, -1.34), claro, Enum.PartType.Ball)
			add("QuatiOlho", Vector3.new(0.36, 0.4, 0.28), Vector3.new(lado * 0.55, 2.45, -2.05), Color3.fromRGB(35, 28, 22), Enum.PartType.Ball)
			add("QuatiPata", Vector3.new(0.62, 0.95, 0.62), Vector3.new(lado * 0.75, 0.48, -0.85), escuro)
			add("QuatiPataTras", Vector3.new(0.62, 0.95, 0.62), Vector3.new(lado * 0.75, 0.48, 1.25), escuro)
		end
		-- Rabo comprido listrado, levantado em curva
		for i = 0, 5 do
			local t = i / 5
			add("QuatiRabo", Vector3.new(0.62, 0.62, 0.95),
				Vector3.new(0, 1.7 + math.sin(t * math.pi * 0.62) * 2.5, 1.75 + t * 1.15),
				i % 2 == 0 and marrom or claro, Enum.PartType.Ball, Vector3.new(-32 - t * 38, 0, 0))
		end
		grupo.aplicar()
		return grupo, corpo.parte
	end

	local NINA_CASA = Vector3.new(-72, 0, -27)
	local TEO_CASA = Vector3.new(-52, 0, -27)
	local nina = criarNinaBib(NINA_CASA)
	local teo = criarTeoBib(TEO_CASA)
	local DUDU_CASA = Vector3.new(-52, 6, 73.5)
	local IRMA_CASA = Vector3.new(-46, 6, 74.5)
	local dudu, duduCorpo = criarCoelhoBib(DUDU_CASA, Color3.fromRGB(170, 185, 205), Color3.new(1, 1, 1), false)
	rotuloNpcBib(duduCorpo, "duduOi", 5.6)
	local irma = criarCoelhoBib(IRMA_CASA, Color3.fromRGB(245, 225, 195), Color3.new(1, 1, 1), true)
	local QUATIS_CASA = {
		Vector3.new(57.5, 0, 12.5), Vector3.new(61.5, 0, 16.5), Vector3.new(54.5, 0, 18.5),
	}
	local quatis = {}
	for i, pos in ipairs(QUATIS_CASA) do
		local quati, quatiCorpo = criarQuatiBib(pos, 0.92 + i * 0.07)
		quati.yaw = -18 + i * 14
		quati.aplicar()
		table.insert(quatis, quati)
		if i == 2 then
			rotuloNpcBib(quatiCorpo, "quatisOi", 4.2, 150)
		end
	end

	-- Folhas bem grandes escondendo a rampinha -------------------------
	local FOLHAS_CASA = Vector3.new(22, 0, 38.5)
	local folhasGrandes = novoGrupoBib(FOLHAS_CASA)
	do
		local verdeFolha = Color3.fromRGB(65, 175, 90)
		local verdeClaro = Color3.fromRGB(95, 205, 115)
		for i, dados in ipairs({
			{ -4.6, 3.4, 0.5, -26 }, { -1.6, 4.4, -0.4, -9 }, { 1.6, 4.7, 0.3, 8 },
			{ 4.6, 3.6, -0.5, 25 }, { 0, 2.6, -1.6, 0 },
		}) do
			folhasGrandes.adicionar("FolhaGrandeCaule", Vector3.new(0.45, 5.4, 0.45),
				FOLHAS_CASA + Vector3.new(dados[1] * 0.55, 2.2, dados[3] + 0.8), Color3.fromRGB(55, 145, 70),
				nil, Vector3.new(14, 0, dados[4] * 0.55))
			folhasGrandes.adicionar("FolhaGrande", Vector3.new(6.4, 8.6, 0.65),
				FOLHAS_CASA + Vector3.new(dados[1], dados[2] + 1.6, dados[3]),
				i % 2 == 0 and verdeFolha or verdeClaro, Enum.PartType.Ball,
				Vector3.new(-13, dados[4] * 0.7, dados[4]))
			folhasGrandes.adicionar("FolhaGrandeVeio", Vector3.new(0.4, 7.6, 0.4),
				FOLHAS_CASA + Vector3.new(dados[1], dados[2] + 1.6, dados[3] - 0.42),
				Color3.fromRGB(45, 135, 65), nil, Vector3.new(-13, dados[4] * 0.7, dados[4]))
		end
		folhasGrandes.aplicar()
	end

	-- Almofadas que a irma do Dudu traz para a leitura -----------------
	local ALMOFADAS_CASA = Vector3.new(-41, 6, 74)
	local almofadas = novoGrupoBib(ALMOFADAS_CASA)
	do
		for i, dados in ipairs({ { -1.9, 0, Color3.fromRGB(255, 150, 180) }, { 1.9, 0.4, Color3.fromRGB(140, 205, 255) } }) do
			local almofada = almofadas.adicionar("AlmofadaLeitura", Vector3.new(1.15, 4.6, 4.6),
				ALMOFADAS_CASA + Vector3.new(dados[1], 0.58, dados[2]), dados[3], Enum.PartType.Cylinder,
				Vector3.new(0, 0, 90))
			almofada.parte.CanCollide = false
			almofadas.adicionar("AlmofadaLeituraBotao", Vector3.new(0.7, 0.5, 0.7),
				ALMOFADAS_CASA + Vector3.new(dados[1], 1.25, dados[2]), Color3.new(1, 1, 1), Enum.PartType.Ball)
		end
		almofadas.aplicar()
	end

	-- Livros abertos de leitura (quatis no bambuzal, Dudu no plato) ---
	local livroQuatis = novoGrupoBib(Vector3.new(74, 0, -6))
	montarLivroAbertoBib(function(nome, tamanho, posLocal, cor, forma, giro)
		livroQuatis.adicionar(nome, tamanho, posLocal, cor, forma, giro)
	end, Vector3.new(74, 0.1, -6), "caracol", 1, 0)
	livroQuatis.mostrar(false)
	local livroDudu = novoGrupoBib(Vector3.new(-24, 6, 60))
	montarLivroAbertoBib(function(nome, tamanho, posLocal, cor, forma, giro)
		livroDudu.adicionar(nome, tamanho, posLocal, cor, forma, giro)
	end, Vector3.new(-24, 6.65, 60), "baleia", 1.22, 180)
	livroDudu.mostrar(false)
	-- Banquinho de leitura sob o livro do Dudu
	do
		parte("BanquinhoLeitura", Vector3.new(7.6, 0.6, 5.6), Vector3.new(-24, 6.55, 60), corMadeira)
		for _, dx in ipairs({ -3.2, 3.2 }) do
			for _, dz in ipairs({ -2.2, 2.2 }) do
				parte("BanquinhoLeituraPe", Vector3.new(0.6, 0.7, 0.6), Vector3.new(-24 + dx, 6.2, 60 + dz), corMadeiraEscura)
			end
		end
	end

	-- Cavalete com o papel do desenho da baleia (aparece por etapas) --
	local desenhoPecas = {}
	do
		local base = Vector3.new(36, 6, 86) -- atras, fora da rota do carrinho (v49)
		for _, lado in ipairs({ -1, 1 }) do
			local perna = parte("CavaletePerna", Vector3.new(0.55, 7.6, 0.55),
				base + Vector3.new(lado * 2.6, 3.4, 0.4), corMadeiraEscura)
			perna.CFrame = CFrame.new(perna.Position) * CFrame.Angles(math.rad(-9), 0, math.rad(lado * 7))
			perna.CanCollide = false
		end
		local apoio = parte("CavaleteApoio", Vector3.new(6.4, 0.55, 0.9), base + Vector3.new(0, 1.7, -0.55), corMadeira)
		apoio.CanCollide = false
		local papel = parte("DesenhoPapel", Vector3.new(8.2, 6.6, 0.28), base + Vector3.new(0, 5.0, -0.15),
			Color3.fromRGB(255, 252, 240))
		papel.CFrame = CFrame.new(papel.Position) * CFrame.Angles(math.rad(-7), 0, 0)
		papel.CanCollide = false
		local function pecaDesenho(etapa, nome, tamanho, desloc, cor, forma, giro)
			-- O papel e inclinado -7 graus (topo para o jogador): o z de
			-- cada peca precisa acompanhar o plano inclinado, senao as
			-- pecas de cima afundam atras do papel e so aparecem
			-- pontinhos (bug v47). Frente do papel em y=5: z=-0.29;
			-- sobe tan(7) por stud de altura. Peca inteira na frente.
			-- CAUSA RAIZ v49: PartType.Ball achatado (ex. 3.9x2.7x0.5)
			-- renderiza esfera com diametro da MENOR dimensao (0.5):
			-- o corpo da baleia virava bolinhas soltas no papel.
			-- Desenho plano usa disco (Cylinder virado) ou bloco alongado.
			local zFrente = -0.29 - math.tan(math.rad(7)) * (desloc.Y - 5.0)
			local pos = Vector3.new(desloc.X, desloc.Y, zFrente - tamanho.Z / 2 - 0.05)
			local ehDisco = forma == Enum.PartType.Ball and not (nome:find("Cauda") or nome:find("Nadadeira")
				or nome:find("Sorriso") or nome:find("Jato"))
			local p
			if ehDisco then
				local diametro = (tamanho.X + tamanho.Y) / 2
				p = parte(nome, Vector3.new(tamanho.Z, diametro, diametro), base + pos, cor,
					Enum.PartType.Cylinder)
				local gx = giro and giro.X or 0
				local gz = giro and giro.Z or 0
				p.CFrame = CFrame.new(p.Position)
					* CFrame.Angles(math.rad(gx - 7), 0, math.rad(gz))
					* CFrame.Angles(0, math.rad(90), 0)
			else
				p = parte(nome, tamanho, base + pos, cor,
					forma == Enum.PartType.Ball and Enum.PartType.Block or forma)
				if giro then
					p.CFrame = CFrame.new(p.Position)
						* CFrame.Angles(math.rad(giro.X - 7), math.rad(giro.Y), math.rad(giro.Z))
				else
					p.CFrame = CFrame.new(p.Position) * CFrame.Angles(math.rad(-7), 0, 0)
				end
			end
			p.CanCollide = false
			p.Transparency = 1
			table.insert(desenhoPecas, { parte = p, etapa = etapa })
			return p
		end
		-- Desenho infantil da baleia SALTANDO para fora da agua, em
		-- etapas: cabeca para CIMA (topo direito) e rabo para BAIXO
		-- (perto das ondas), diagonal ascendente (v52); 1 corpo curvo
		-- (3 volumes) + barriga clara no lado de baixo; 2 cauda
		-- bifurcada, nadadeira, olhinho, sorriso e esguicho sobre a
		-- cabeca; 3 ondas na base sob a cauda e gotinhas do salto
		local azulBaleia = Color3.fromRGB(55, 135, 225)
		pecaDesenho(1, "DesenhoBaleiaCorpo", Vector3.new(3.7, 2.6, 0.5), Vector3.new(1.55, 6.45, -0.48),
			azulBaleia, Enum.PartType.Ball, Vector3.new(0, 0, 42))
		pecaDesenho(1, "DesenhoBaleiaCorpoMeio", Vector3.new(3.2, 2.2, 0.5), Vector3.new(0.25, 5.45, -0.48),
			azulBaleia, Enum.PartType.Ball, Vector3.new(0, 0, 42))
		pecaDesenho(1, "DesenhoBaleiaCorpoCauda", Vector3.new(2.4, 1.5, 0.5), Vector3.new(-0.95, 4.55, -0.48),
			azulBaleia, Enum.PartType.Ball, Vector3.new(0, 0, 42))
		pecaDesenho(1, "DesenhoBaleiaBarriga", Vector3.new(3.3, 1.4, 0.54), Vector3.new(1.95, 5.85, -0.52),
			Color3.fromRGB(205, 235, 252), Enum.PartType.Ball, Vector3.new(0, 0, 42))
		pecaDesenho(1, "DesenhoBaleiaBarrigaMeio", Vector3.new(2.5, 1.1, 0.54), Vector3.new(0.65, 4.9, -0.52),
			Color3.fromRGB(205, 235, 252), Enum.PartType.Ball, Vector3.new(0, 0, 42))
		-- Cauda bifurcada em V: dois lobos inclinados saindo da ponta
		-- do corpo, cada um afunilando (base larga + ponta estreita)
		-- para ler como triangulo, nao bloco retangular (v51)
		-- Cauda embaixo, lobos apontando para baixo (200/250 graus)
		for _, angulo in ipairs({ 200, 250 }) do
			local rad = math.rad(angulo)
			local dirX, dirY = math.cos(rad), math.sin(rad)
			pecaDesenho(2, "DesenhoBaleiaCauda", Vector3.new(1.3, 0.6, 0.5),
				Vector3.new(-1.75 + dirX * 0.55, 3.95 + dirY * 0.55, -0.48), azulBaleia,
				Enum.PartType.Block, Vector3.new(0, 0, angulo))
			pecaDesenho(2, "DesenhoBaleiaCaudaPonta", Vector3.new(0.72, 0.33, 0.5),
				Vector3.new(-1.75 + dirX * 1.1, 3.95 + dirY * 1.1, -0.48), azulBaleia,
				Enum.PartType.Block, Vector3.new(0, 0, angulo))
		end
		pecaDesenho(2, "DesenhoBaleiaNadadeira", Vector3.new(1.6, 0.75, 0.52), Vector3.new(1.35, 4.75, -0.56),
			Color3.fromRGB(40, 110, 200), Enum.PartType.Ball, Vector3.new(0, 0, -55))
		pecaDesenho(2, "DesenhoBaleiaOlho", Vector3.new(0.55, 0.55, 0.56), Vector3.new(2.35, 6.75, -0.68),
			Color3.fromRGB(25, 30, 48), Enum.PartType.Ball)
		pecaDesenho(2, "DesenhoBaleiaOlhoBrilho", Vector3.new(0.16, 0.16, 0.32), Vector3.new(2.46, 6.87, -0.7),
			Color3.fromRGB(255, 255, 255), Enum.PartType.Ball)
		pecaDesenho(2, "DesenhoBaleiaSorriso", Vector3.new(0.85, 0.2, 0.3), Vector3.new(2.6, 6.15, -0.66),
			Color3.fromRGB(25, 30, 48), Enum.PartType.Ball, Vector3.new(0, 0, 24))
		pecaDesenho(2, "DesenhoBaleiaBochecha", Vector3.new(0.55, 0.4, 0.3), Vector3.new(1.95, 6.2, -0.64),
			Color3.fromRGB(255, 170, 190), Enum.PartType.Ball)
		-- Esguicho: gotinhas redondas subindo em leque sobre a cabeca
		-- (discos pequenos, nao blocos alongados) (v51)
		for _, gota in ipairs({
			{ 1.3, 7.68, 0.28 }, { 1.58, 7.92, 0.34 }, { 1.88, 8.0, 0.38 },
			{ 2.16, 7.88, 0.32 }, { 2.38, 7.6, 0.26 },
		}) do
			pecaDesenho(2, "DesenhoBaleiaGota", Vector3.new(gota[3], gota[3], 0.3),
				Vector3.new(gota[1], gota[2], -0.48), Color3.fromRGB(140, 215, 255),
				Enum.PartType.Ball)
		end
		-- Ondas: duas linhas onduladas finas (segmentos curtos em
		-- zigzag), nao circulos grandes na base do desenho (v51)
		for fileira = 0, 1 do
			for i = 0, 7 do
				pecaDesenho(3, "DesenhoOnda", Vector3.new(0.88, 0.17, 0.34),
					Vector3.new(-3.15 + i * 0.9, 2.72 - fileira * 0.5 + (i % 2) * 0.16, -0.48),
					fileira == 0 and Color3.fromRGB(90, 190, 245) or Color3.fromRGB(150, 215, 250),
					Enum.PartType.Block, Vector3.new(0, 0, i % 2 == 0 and 17 or -17))
			end
		end
		for _, desloc in ipairs({ { -2.6, 3.35 }, { -1.15, 3.2 }, { 0.35, 3.45 } }) do
			pecaDesenho(3, "DesenhoGotinhaSalto", Vector3.new(0.34, 0.55, 0.3),
				Vector3.new(desloc[1], desloc[2], -0.48), Color3.fromRGB(140, 215, 255), Enum.PartType.Ball)
		end
		-- Tres lapis grossos ao lado do papel
		for i, cor in ipairs({ Color3.fromRGB(235, 90, 90), Color3.fromRGB(70, 150, 230), Color3.fromRGB(250, 200, 70) }) do
			local lapis = parte("DesenhoLapis", Vector3.new(3.4, 0.55, 0.55),
				base + Vector3.new(4.6, 0.35, -1.4 + i * 1.05), cor, Enum.PartType.Cylinder)
			lapis.CFrame = CFrame.new(lapis.Position) * CFrame.Angles(0, math.rad(18), 0)
			lapis.CanCollide = false
			local ponta = parte("DesenhoLapisPonta", Vector3.new(0.8, 0.5, 0.5),
				base + Vector3.new(6.15, 0.35, -1.95 + i * 1.05), Color3.fromRGB(245, 220, 180), Enum.PartType.Ball)
			ponta.CanCollide = false
		end
	end
	local function mostrarDesenho(etapaMaxima)
		print("[Biblioteca] desenho da baleia etapa", etapaMaxima, "pecas", #desenhoPecas)
		for _, item in ipairs(desenhoPecas) do
			item.parte.Transparency = item.etapa <= etapaMaxima and 0 or 1
		end
	end

	-- Estrela da aventura sobre o carrinho no final --------------------
	local estrelaBib = parte("EstrelaBiblioteca", Vector3.new(1, 1, 1), Vector3.new(6, 18.5, 68),
		Color3.fromRGB(255, 215, 60))
	estrelaBib.CanCollide = false
	estrelaBib.Transparency = 1
	local bbEstrelaBib = Instance.new("BillboardGui")
	bbEstrelaBib.Size = UDim2.new(0, 130, 0, 130)
	bbEstrelaBib.AlwaysOnTop = true
	bbEstrelaBib.MaxDistance = 80
	bbEstrelaBib.Enabled = false
	bbEstrelaBib.Parent = estrelaBib
	local rotuloEstrelaBib = Instance.new("TextLabel")
	rotuloEstrelaBib.Size = UDim2.fromScale(1, 1)
	rotuloEstrelaBib.BackgroundTransparency = 1
	rotuloEstrelaBib.Font = Enum.Font.FredokaOne
	rotuloEstrelaBib.TextScaled = true
	rotuloEstrelaBib.Text = "⭐"
	rotuloEstrelaBib.Parent = bbEstrelaBib

	-- Itens um de cada vez (livros da estante e livros caidos) --------
	local itensBib = {}
	local function criarItemBib(chaveNome, chaveRotulo, posicao, montar, inclinacao)
		local pecas = {}
		local function peca(nome, tamanho, desloc, cor, forma, giro)
			local p = parte(nome, tamanho, posicao + desloc, cor)
			if forma then
				p.Shape = forma
			end
			if giro then
				p.CFrame = CFrame.new(p.Position)
					* CFrame.Angles(math.rad(giro.X), math.rad(giro.Y), math.rad(giro.Z))
			end
			p.CanCollide = false
			p.Transparency = 1
			table.insert(pecas, p)
			return p
		end
		montar(peca)
		if inclinacao then
			local centroMundo = posicao + OFFSET_BIBLIOTECA
			local giroTotal = CFrame.Angles(math.rad(inclinacao.X), math.rad(inclinacao.Y), math.rad(inclinacao.Z))
			for _, p in ipairs(pecas) do
				p.CFrame = CFrame.new(centroMundo) * giroTotal * (CFrame.new(-centroMundo) * p.CFrame)
			end
		end
		local ancora = parte("ItemBibAncora", Vector3.new(1, 1, 1), posicao + Vector3.new(0, 3.6, 0),
			Color3.fromRGB(255, 220, 120))
		ancora.CanCollide = false
		ancora.Transparency = 1
		local bbItem = Instance.new("BillboardGui")
		bbItem.Size = UDim2.new(0, 118, 0, 30)
		bbItem.AlwaysOnTop = true
		bbItem.MaxDistance = 55
		bbItem.Enabled = false
		bbItem.Parent = ancora
		local rotuloItem = Instance.new("TextLabel")
		rotuloItem.Size = UDim2.fromScale(1, 1)
		rotuloItem.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		rotuloItem.BackgroundTransparency = 0.2
		rotuloItem.Font = Enum.Font.FredokaOne
		rotuloItem.TextScaled = true
		rotuloItem.TextColor3 = Color3.new(1, 1, 1)
		rotuloItem.TextStrokeTransparency = 0
		registrarTexto(rotuloItem, chaveRotulo)
		rotuloItem.Parent = bbItem
		local luzItem = Instance.new("PointLight")
		luzItem.Color = Color3.fromRGB(255, 210, 110)
		luzItem.Brightness = 1.4
		luzItem.Range = 14
		luzItem.Enabled = false
		luzItem.Parent = ancora
		local faiscas = criarEmissorBib(ancora, Color3.fromRGB(255, 220, 120), 0.4)
		faiscas.Rate = 14
		faiscas.Enabled = false
		local bases = {}
		for _, p in ipairs(pecas) do
			bases[p] = p.Position
		end
		local item = {
			chaveNome = chaveNome, pecas = pecas, bases = bases, coletado = false,
			rotulo = bbItem, luz = luzItem, particulas = faiscas,
		}
		table.insert(itensBib, item)
		return item
	end
	local function mostrarItemBib(item, mostrar)
		for _, p in ipairs(item.pecas) do
			p.Transparency = mostrar and 0 or 1
		end
		item.rotulo.Enabled = mostrar
		item.luz.Enabled = mostrar
		item.particulas.Enabled = mostrar
	end
	local TIPOS_LIVROS = { "baleia", "caracol", "pipa" }
	local CHAVES_ITEM_LIVRO = { baleia = "itemLivroBaleia", caracol = "itemLivroCaracol", pipa = "itemLivroPipa" }
	local CHAVES_NOME_LIVRO = { baleia = "nomeLivroBaleia", caracol = "nomeLivroCaracol", pipa = "nomeLivroPipa" }
	local GRUPOS_LIVRO_CARRINHO = { baleia = "livroBaleia", caracol = "livroCaracol", pipa = "livroPipa" }
	-- Na estante baixinha do galpao, capas viradas para o carrinho
	local livrosEstante = {}
	for i, tipo in ipairs(TIPOS_LIVROS) do
		livrosEstante[i] = criarItemBib(CHAVES_ITEM_LIVRO[tipo], CHAVES_NOME_LIVRO[tipo],
			Vector3.new(-81.6, 3.35, -22 + (i - 1) * 6), function(peca)
				montarLivroBib(peca, Vector3.zero, tipo, 0.95, -90)
			end)
	end
	-- Caidos no capim ao pe da descida, tortinhos
	local livrosCaidos = {}
	for i, tipo in ipairs(TIPOS_LIVROS) do
		local posicoes = { Vector3.new(24, 1.9, -25), Vector3.new(32.5, 1.9, -32), Vector3.new(41, 1.9, -24.5) }
		livrosCaidos[i] = criarItemBib(CHAVES_ITEM_LIVRO[tipo], CHAVES_NOME_LIVRO[tipo],
			posicoes[i], function(peca)
				montarLivroBib(peca, Vector3.zero, tipo, 1.02, -25 + i * 22)
			end, Vector3.new(-16, 0, i % 2 == 0 and 14 or -13))
	end

	-- Guias de acao menores, um por parada, rotulo troca por etapa ----
	local function criarGuiaBib(nome, posicao, cor, chaveInicial)
		local anel = parte("Anel" .. nome, Vector3.new(0.5, 7.7, 7.7), posicao + Vector3.new(0, 0.25, 0),
			Color3.fromRGB(255, 215, 60), Enum.PartType.Cylinder)
		anel.CFrame = CFrame.new(anel.Position) * CFrame.Angles(0, 0, math.rad(90))
		anel.CanCollide = false
		local disco = parte("Guia" .. nome, Vector3.new(1, 6, 6), posicao + Vector3.new(0, 0.55, 0),
			cor, Enum.PartType.Cylinder)
		disco.CFrame = CFrame.new(disco.Position) * CFrame.Angles(0, 0, math.rad(90))
		disco.CanCollide = false
		local luz = Instance.new("PointLight")
		luz.Color = cor
		luz.Brightness = 1.4
		luz.Range = 15
		luz.Enabled = false
		luz.Parent = disco
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.new(0, 122, 0, 29)
		bb.StudsOffset = Vector3.new(0, 2.1, 0)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 55
		bb.Enabled = false
		bb.Parent = disco
		local texto = Instance.new("TextLabel")
		texto.Size = UDim2.fromScale(1, 1)
		texto.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		texto.BackgroundTransparency = 0.2
		texto.Font = Enum.Font.FredokaOne
		texto.TextScaled = true
		texto.TextColor3 = Color3.new(1, 1, 1)
		texto.TextStrokeTransparency = 0
		local entrada = { rotulo = texto, chave = chaveInicial }
		texto.Text = TEXTOS[idiomaMundo][chaveInicial]
		table.insert(textosDinamicos, entrada)
		texto.Parent = bb
		return { disco = disco, anel = anel, bb = bb, luz = luz, entrada = entrada }
	end
	local function definirGuiaBib(guia, chave)
		guia.entrada.chave = chave
		guia.entrada.rotulo.Text = TEXTOS[idiomaMundo][chave]
	end
	-- Botao de comecar junto ao galpao/carrinho, longe da chegada
	local guiaPreparo = criarGuiaBib("PreparoBib", Vector3.new(-51, 0, -25), Color3.fromRGB(110, 215, 110), "bibComecarBtn")
	local guiaDescida = criarGuiaBib("DescidaBib", Vector3.new(33, 0, -26.5), Color3.fromRGB(255, 180, 90), "bibFitaBtn")
	local guiaBambu = criarGuiaBib("BambuBib", Vector3.new(62, 0, -10), Color3.fromRGB(190, 150, 255), "bibLerQuatisBtn")
	local guiaEscada = criarGuiaBib("EscadaBib", Vector3.new(14, 0, 26), Color3.fromRGB(120, 210, 255), "bibFolhasBtn")
	local guiaDudu = criarGuiaBib("DuduBib", Vector3.new(-13, 6, 47), Color3.fromRGB(255, 150, 180), "bibEntregarBtn")
	local guiaDesenho = criarGuiaBib("DesenhoBib", Vector3.new(36, 6, 74), Color3.fromRGB(120, 200, 255), "bibDesenharBtn")
	local guiasBib = { guiaPreparo, guiaDescida, guiaBambu, guiaEscada, guiaDudu, guiaDesenho }

	deslocamentoAtual = Vector3.zero
	-- Portal de voltar junto a cerca esquerda, virado de frente para
	-- quem vem da area (arco girado 90 graus, como nas outras areas)
	criarPortal(OFFSET_BIBLIOTECA + Vector3.new(-124, 0, -70), Color3.fromRGB(190, 150, 255), "voltar",
		Vector3.new(0, 3, -104), Vector3.new(0, 0, 1), "boasVindas", 90)

	-- Estado da aventura ------------------------------------------------
	-- fases: 0 espera, 1 limpar, 2 placa, 3 livros da estante,
	-- 4 sineta, 5 puxar p/ descida, 6 recolher caidos, 7 fita,
	-- 8 puxar p/ bambuzal, 9 ler com quatis, 10 puxar p/ escada,
	-- 11 afastar folhas, 12 subir rampinha, 13 entregar baleia,
	-- 14 ler juntos (mergulhou/tchibum), 15 desenhar, 16 final
	local aventuraBib = {
		fase = 0,
		geracao = 0,
		participantes = {},
		ocupado = false,
		itemAtual = 1,
		seguindo = false, -- Nina puxa e Teo empurra atras do carrinho
	}
	local function guiaDaFaseBib()
		if aventuraBib.ocupado then
			return nil
		end
		local f = aventuraBib.fase
		if f == 0 or f == 1 or f == 2 or f == 4 or f == 5 then
			return guiaPreparo
		elseif f == 7 or f == 8 then
			return guiaDescida
		elseif f == 9 or f == 10 then
			return guiaBambu
		elseif f == 11 or f == 12 then
			return guiaEscada
		elseif f == 13 or f == 14 then
			return guiaDudu
		elseif f == 15 then
			return guiaDesenho
		end
		return nil
	end
	local function atualizarGuiaBib(t)
		local ativo = guiaDaFaseBib()
		for _, guia in ipairs(guiasBib) do
			local ligado = guia == ativo
			for _, peca in ipairs({ guia.disco, guia.anel }) do
				peca.Material = ligado and Enum.Material.Neon or Enum.Material.SmoothPlastic
				peca.Transparency = ligado and 0 or 0.62
			end
			guia.bb.Enabled = ligado
			guia.luz.Enabled = ligado
			if ligado then
				guia.luz.Brightness = 1.4 + math.sin(t * 3.4) * 0.55
				local pulso = 6 + math.sin(t * 3.2) * 0.35
				guia.disco.Size = Vector3.new(1, pulso, pulso)
			end
		end
	end
	local function hudBib(jogador, texto)
		garantirProgresso(jogador).rotulo.Text = texto
	end
	local function hudTodosBib(chave)
		for jogador in pairs(aventuraBib.participantes) do
			hudBib(jogador, T(jogador, chave))
		end
	end
	local function textoMissaoBib(jogador)
		local f = aventuraBib.fase
		if f == 3 or f == 6 then
			local tipo = TIPOS_LIVROS[aventuraBib.itemAtual]
			local chave = f == 3 and "bibLivroMissao" or "bibRecolherMissao"
			return string.format(T(jogador, chave), T(jogador, CHAVES_ITEM_LIVRO[tipo]), aventuraBib.itemAtual)
		end
		local chaves = {
			[0] = "bibliotecaMissao", [1] = "bibLimparMissao", [2] = "bibPlacaMissao",
			[4] = "bibSinetaMissao", [5] = "bibPuxarDescidaMissao", [7] = "bibFitaMissao",
			[8] = "bibPuxarBambuMissao", [9] = "bibLerQuatisMissao", [10] = "bibPuxarEscadaMissao",
			[11] = "bibFolhasMissao", [12] = "bibSubirMissao", [13] = "bibEntregarMissao",
			[14] = "bibLerJuntosMissao", [15] = "bibDesenharMissao", [16] = "bibVitoria",
		}
		return T(jogador, chaves[f] or "bibliotecaMissao")
	end
	local function hudMissaoBib()
		for jogador in pairs(aventuraBib.participantes) do
			hudBib(jogador, textoMissaoBib(jogador))
		end
	end
	local function respingosBib(posicaoMundo, quantidade, cor)
		local Debris = game:GetService("Debris")
		for _ = 1, quantidade do
			local gota = parte("RespingoBib", Vector3.new(0.45, 0.7, 0.45),
				posicaoMundo + Vector3.new(math.random(-4, 4), math.random(2, 6), math.random(-4, 4)),
				cor or Color3.fromRGB(140, 200, 250), Enum.PartType.Ball)
			gota.Anchored = false
			gota.CanCollide = false
			gota.AssemblyLinearVelocity = Vector3.new(0, -4, 0)
			Debris:AddItem(gota, 2.5)
		end
	end

	-- Movimento suave de grupos (com pulinhos opcionais) ---------------
	local function anguloCurtoBib(diferenca)
		while diferenca > 180 do
			diferenca -= 360
		end
		while diferenca < -180 do
			diferenca += 360
		end
		return diferenca
	end
	local function posicionarSeguidoresBib()
		local yaw = math.rad(carrinho.yaw)
		local frente = Vector3.new(math.sin(yaw), 0, math.cos(yaw))
		local lado = Vector3.new(math.cos(yaw), 0, -math.sin(yaw))
		local pulo = math.abs(math.sin(os.clock() * 7)) * 0.28
		-- Nina puxando pela alca na frente, Teo empurrando atras
		local subidaFrente = -math.sin(math.rad(carrinho.pitch)) * 11.6
		nina.pos = carrinho.pos + frente * 11.6 + Vector3.new(0, pulo + subidaFrente, 0)
		if carrinho.pos.Y < 5.5 and nina.pos.Y < 0 then
			nina.pos = Vector3.new(nina.pos.X, 0, nina.pos.Z)
		end
		nina.yaw = carrinho.yaw + 180
		nina.aplicar()
		local subidaTras = math.sin(math.rad(carrinho.pitch)) * 7.6
		teo.pos = carrinho.pos - frente * 7.6 + lado * 2.6 + Vector3.new(0, pulo + subidaTras, 0)
		if carrinho.pos.Y < 5.5 and teo.pos.Y < 0 then
			teo.pos = Vector3.new(teo.pos.X, 0, teo.pos.Z)
		end
		teo.yaw = carrinho.yaw + 180
		teo.aplicar()
	end
	local function moverGrupoBib(grupo, destino, yawDestino, duracao, geracao, opcoes)
		opcoes = opcoes or {}
		local inicio = grupo.pos
		local yaw0 = grupo.yaw
		local pitch0 = grupo.pitch
		local pitch1 = opcoes.pitch or 0
		local t0 = os.clock()
		local posAnterior = grupo.pos
		while true do
			if geracao ~= aventuraBib.geracao then
				return false
			end
			local t = math.min(1, (os.clock() - t0) / duracao)
			local e = t * t * (3 - 2 * t)
			local pulo = 0
			if opcoes.pulo then
				pulo = math.abs(math.sin(t * math.pi * (opcoes.pulos or 3))) * opcoes.pulo
			end
			grupo.pos = inicio:Lerp(destino, e) + Vector3.new(0, pulo, 0)
			grupo.yaw = yaw0 + anguloCurtoBib(yawDestino - yaw0) * e
			grupo.pitch = pitch0 + (pitch1 - pitch0) * e
			if grupo == carrinho then
				local delta = grupo.pos - posAnterior
				local yawRad = math.rad(grupo.yaw)
				local frente = Vector3.new(math.sin(yawRad), 0, math.cos(yawRad))
				giroRodas += delta:Dot(frente) / 2.9
				aplicarCarrinho()
				if aventuraBib.seguindo then
					posicionarSeguidoresBib()
				end
			else
				grupo.aplicar()
			end
			posAnterior = grupo.pos
			if t >= 1 then
				break
			end
			task.wait()
		end
		return true
	end
	-- Viagem do carrinho por trechos { pos, yaw, pitch, duracao }
	local function viajarCarrinhoBib(trechos, geracao)
		for _, trecho in ipairs(trechos) do
			local ok = moverGrupoBib(carrinho, trecho[1], trecho[2], trecho[4], geracao,
				{ pitch = trecho[3] })
			if not ok then
				return false
			end
		end
		return true
	end
	local function esperarBib(segundos, geracao)
		task.wait(segundos)
		return geracao == aventuraBib.geracao
	end

	-- Reset para rejogar -------------------------------------------------
	local function resetarBib()
		aventuraBib.geracao += 1
		aventuraBib.fase = 0
		aventuraBib.ocupado = false
		aventuraBib.itemAtual = 1
		aventuraBib.seguindo = false
		tocandoSineta = false
		balancoSineta = 0
		carrinho.pos = CARRINHO_CASA
		carrinho.yaw = 0
		carrinho.pitch = 0
		carrinho.roll = 0
		visibilidadeCarrinho = {
			base = true, poeira = true, placa = false, sineta = false, fita = false,
			desenho = false, livroBaleia = false, livroCaracol = false, livroPipa = false,
		}
		aplicarCarrinho()
		nina.pos, nina.yaw, nina.pitch, nina.roll = NINA_CASA, 0, 0, 0
		nina.aplicar()
		teo.pos, teo.yaw, teo.pitch, teo.roll = TEO_CASA, 0, 0, 0
		teo.aplicar()
		dudu.pos, dudu.yaw, dudu.pitch, dudu.roll = DUDU_CASA, 0, 0, 0
		dudu.aplicar()
		irma.pos, irma.yaw, irma.pitch, irma.roll = IRMA_CASA, 0, 0, 0
		irma.aplicar()
		almofadas.pos, almofadas.yaw = ALMOFADAS_CASA, 0
		almofadas.aplicar()
		for i, quati in ipairs(quatis) do
			quati.pos = QUATIS_CASA[i]
			quati.yaw = -18 + i * 14
			quati.pitch, quati.roll = 0, 0
			quati.aplicar()
		end
		folhasGrandes.pos, folhasGrandes.yaw, folhasGrandes.roll = FOLHAS_CASA, 0, 0
		folhasGrandes.aplicar()
		livroQuatis.mostrar(false)
		livroDudu.mostrar(false)
		mostrarDesenho(0)
		for _, item in ipairs(itensBib) do
			item.coletado = false
			mostrarItemBib(item, false)
		end
		bbEstrelaBib.Enabled = false
		estrelaBib.Transparency = 1
		definirGuiaBib(guiaPreparo, "bibComecarBtn")
		definirGuiaBib(guiaDescida, "bibFitaBtn")
		definirGuiaBib(guiaBambu, "bibLerQuatisBtn")
		definirGuiaBib(guiaEscada, "bibFolhasBtn")
		definirGuiaBib(guiaDudu, "bibEntregarBtn")
		definirGuiaBib(guiaDesenho, "bibDesenharBtn")
	end

	-- Ato 1: preparar o carrinho -----------------------------------------
	local function iniciarBib(jogador)
		aventuraBib.participantes[jogador] = true
		if aventuraBib.fase ~= 0 or aventuraBib.ocupado then
			hudBib(jogador, textoMissaoBib(jogador))
			return
		end
		aventuraBib.fase = 1
		aventuraBib.ocupado = true
		aventuraBib.geracao += 1
		local geracao = aventuraBib.geracao
		print("[Biblioteca] Ato 1 disparado para " .. jogador.Name)
		hudTodosBib("bibIntro")
		task.spawn(function()
			-- Nina e Teo pulam de alegria com a ideia dos livros passeando
			moverGrupoBib(nina, NINA_CASA, 0, 1.6, geracao, { pulo = 0.9, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			if not esperarBib(1.6, geracao) then return end
			definirGuiaBib(guiaPreparo, "bibLimparBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function limparBib(jogador)
		if aventuraBib.fase ~= 1 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		local geracao = aventuraBib.geracao
		hudTodosBib("bibLimpando")
		task.spawn(function()
			-- Nina passa o pano: nuvem de poeira que faz cocegas
			poeiraEmissor:Emit(46)
			moverGrupoBib(nina, Vector3.new(-71.5, 0, -16), -90, 1.4, geracao, { pulo = 0.35, pulos = 4 })
			if geracao ~= aventuraBib.geracao then return end
			poeiraEmissor:Emit(38)
			if not esperarBib(0.9, geracao) then return end
			visibilidadeCarrinho.poeira = false
			aplicarCarrinho()
			brilhoCarrinho:Emit(26)
			hudTodosBib("bibAtchim")
			if not esperarBib(1.8, geracao) then return end
			moverGrupoBib(nina, NINA_CASA, 0, 1.2, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			aventuraBib.fase = 2
			definirGuiaBib(guiaPreparo, "bibPlacaBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function placaBib(jogador)
		if aventuraBib.fase ~= 2 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		local geracao = aventuraBib.geracao
		task.spawn(function()
			-- Teo desenha o livro aberto e prega a placa atras do carrinho
			moverGrupoBib(teo, Vector3.new(-62, 0, -26.5), 180, 1.3, geracao, { pulo = 0.5, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			visibilidadeCarrinho.placa = true
			aplicarCarrinho()
			brilhoCarrinho:Emit(30)
			hudTodosBib("bibPlacaPronta")
			if not esperarBib(2, geracao) then return end
			moverGrupoBib(teo, TEO_CASA, 0, 1.2, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			aventuraBib.fase = 3
			aventuraBib.itemAtual = 1
			mostrarItemBib(livrosEstante[1], true)
			livrosEstante[1].particulas:Emit(24)
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function sinetaBib(jogador)
		if aventuraBib.fase ~= 4 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		local geracao = aventuraBib.geracao
		task.spawn(function()
			moverGrupoBib(teo, Vector3.new(-54, 0, -4.5), 125, 1.4, geracao, { pulo = 0.5, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			visibilidadeCarrinho.sineta = true
			aplicarCarrinho()
			tocandoSineta = true
			brilhoCarrinho:Emit(24)
			hudTodosBib("bibSinetaPronta")
			if not esperarBib(2.4, geracao) then return end
			tocandoSineta = false
			moverGrupoBib(teo, TEO_CASA, 0, 1.3, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			aventuraBib.fase = 5
			definirGuiaBib(guiaPreparo, "bibPuxarBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end

	-- Ato 2: a viagem com paradas guiadas --------------------------------
	local function puxarDescidaBib(jogador)
		if aventuraBib.fase ~= 5 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		aventuraBib.seguindo = true
		tocandoSineta = true
		local geracao = aventuraBib.geracao
		hudTodosBib("bibViagemComecou")
		task.spawn(function()
			local ok = viajarCarrinhoBib({
				{ CARRINHO_CASA, 90, 0, 1.1 },
				{ Vector3.new(-40, 0, -16), 90, 0, 4.2 },
				{ Vector3.new(2, 5, -16), 90, -15.5, 3.4 },
				{ Vector3.new(12, 5, -16), 90, 0, 1.6 },
				{ Vector3.new(28, 0, -16), 90, 17.5, 2.8 },
				{ Vector3.new(33, 0, -16), 90, 0, 1.2 },
			}, geracao)
			if not ok then return end
			-- Na descida os livros escorregaram e cairam no capim!
			aventuraBib.seguindo = false
			tocandoSineta = false
			carrinho.roll = 5
			aplicarCarrinho()
			for _, tipo in ipairs(TIPOS_LIVROS) do
				visibilidadeCarrinho[GRUPOS_LIVRO_CARRINHO[tipo]] = false
			end
			aplicarCarrinho()
			respingosBib(OFFSET_BIBLIOTECA + Vector3.new(32, 3, -24), 26, Color3.fromRGB(140, 220, 140))
			hudTodosBib("bibLivrosCairam")
			if not esperarBib(1.2, geracao) then return end
			carrinho.roll = 0
			aplicarCarrinho()
			moverGrupoBib(nina, Vector3.new(38, 0, -23), 115, 1.4, geracao, { pulo = 0.45, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(teo, Vector3.new(27, 0, -22.5), -115, 1.2, geracao, { pulo = 0.45, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			aventuraBib.fase = 6
			aventuraBib.itemAtual = 1
			mostrarItemBib(livrosCaidos[1], true)
			livrosCaidos[1].particulas:Emit(24)
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function fitaBib(jogador)
		if aventuraBib.fase ~= 7 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		local geracao = aventuraBib.geracao
		task.spawn(function()
			-- Teo passa a fita larga na frente das capas coloridas
			moverGrupoBib(teo, Vector3.new(33, 0, -23.5), 180, 1.2, geracao, { pulo = 0.5, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			visibilidadeCarrinho.fita = true
			aplicarCarrinho()
			brilhoCarrinho:Emit(26)
			hudTodosBib("bibFitaPronta")
			if not esperarBib(1.6, geracao) then return end
			-- Nina balanca o carrinho: todos os livros ficam firmes!
			local t0 = os.clock()
			while os.clock() - t0 < 1.8 do
				if geracao ~= aventuraBib.geracao then return end
				carrinho.roll = math.sin((os.clock() - t0) * 9) * 4.5
				aplicarCarrinho()
				task.wait()
			end
			carrinho.roll = 0
			aplicarCarrinho()
			hudTodosBib("bibLivrosFirmes")
			if not esperarBib(1.8, geracao) then return end
			aventuraBib.fase = 8
			definirGuiaBib(guiaDescida, "bibPuxarBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function puxarBambuBib(jogador)
		if aventuraBib.fase ~= 8 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		aventuraBib.seguindo = true
		tocandoSineta = true
		local geracao = aventuraBib.geracao
		hudTodosBib("bibViagemContinua")
		task.spawn(function()
			local ok = viajarCarrinhoBib({
				{ Vector3.new(33, 0, -16), 55, 0, 1 },
				{ Vector3.new(50, 0, -9), 42, 0, 3.2 },
				{ Vector3.new(62, 0, 0), 35, 0, 3 },
			}, geracao)
			if not ok then return end
			aventuraBib.seguindo = false
			-- Trim, trim! A sineta chamou os tres filhotes de quati
			hudTodosBib("bibQuatisChegaram")
			if not esperarBib(1.4, geracao) then return end
			tocandoSineta = false
			local destinos = {
				Vector3.new(69, 0, -2), Vector3.new(74, 0, -0.5), Vector3.new(79, 0, -2),
			}
			for i, quati in ipairs(quatis) do
				moverGrupoBib(quati, destinos[i], -12 + i * 10, 1.5, geracao, { pulo = 0.85, pulos = 4 })
				if geracao ~= aventuraBib.geracao then return end
			end
			moverGrupoBib(nina, Vector3.new(58, 0, -4), -40, 1.3, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(teo, Vector3.new(66, 0, -11), -80, 1.2, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			aventuraBib.fase = 9
			definirGuiaBib(guiaBambu, "bibLerQuatisBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function lerQuatisBib(jogador)
		if aventuraBib.fase ~= 9 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		local geracao = aventuraBib.geracao
		task.spawn(function()
			-- Os quatis se apertam juntinhos ao redor do livro aberto
			livroQuatis.mostrar(true)
			hudTodosBib("bibQuatisLendo")
			for i, quati in ipairs(quatis) do
				moverGrupoBib(quati, quati.pos, quati.yaw, 1.3, geracao, { pulo = 0.55, pulos = 3 })
				if geracao ~= aventuraBib.geracao then return end
			end
			respingosBib(OFFSET_BIBLIOTECA + Vector3.new(74, 4, -5), 22, Color3.fromRGB(255, 170, 200))
			if not esperarBib(1.8, geracao) then return end
			aventuraBib.fase = 10
			definirGuiaBib(guiaBambu, "bibPuxarBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function puxarEscadaBib(jogador)
		if aventuraBib.fase ~= 10 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		aventuraBib.seguindo = true
		tocandoSineta = true
		local geracao = aventuraBib.geracao
		hudTodosBib("bibViagemContinua")
		task.spawn(function()
			local ok = viajarCarrinhoBib({
				{ Vector3.new(62, 0, 0), -42, 0, 1.4 },
				{ Vector3.new(32, 0, 19), -30, 0, 3.4 },
				{ Vector3.new(17, 0, 29), -12, 0, 2.8 },
				{ Vector3.new(10, 0, 32.5), 0, 0, 1.6 },
			}, geracao)
			if not ok then return end
			aventuraBib.seguindo = false
			tocandoSineta = false
			-- Uma escada feita de pedras! O carrinho nao sobe degraus...
			hudTodosBib("bibEscadaPedras")
			if not esperarBib(2.2, geracao) then return end
			moverGrupoBib(nina, Vector3.new(4, 0, 27), -160, 1.3, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(teo, Vector3.new(17.5, 0, 31), -120, 1.2, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			aventuraBib.fase = 11
			definirGuiaBib(guiaEscada, "bibFolhasBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function folhasBib(jogador)
		if aventuraBib.fase ~= 11 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		local geracao = aventuraBib.geracao
		task.spawn(function()
			-- Teo afasta as folhas bem grandes: uma rampinha escondida!
			moverGrupoBib(teo, Vector3.new(19, 0, 33.5), -150, 1.3, geracao, { pulo = 0.5, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(folhasGrandes, Vector3.new(33.5, 0, 31), 42, 1.8, geracao, { pulo = 0.3, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			brilhoCarrinho:Emit(18)
			hudTodosBib("bibRampinhaAchada")
			if not esperarBib(2.2, geracao) then return end
			aventuraBib.fase = 12
			definirGuiaBib(guiaEscada, "bibSubirBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function subirBib(jogador)
		if aventuraBib.fase ~= 12 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		aventuraBib.seguindo = true
		tocandoSineta = true
		local geracao = aventuraBib.geracao
		hudTodosBib("bibSubindoRampa")
		task.spawn(function()
			-- Nina puxa pela alca e Teo empurra atras, rampinha acima
			local ok = viajarCarrinhoBib({
				{ Vector3.new(10, 0, 32.5), 90, 0, 1 },
				{ Vector3.new(22, 0, 32.5), 90, 0, 2.4 },
				{ Vector3.new(22, 0.4, 36.5), 0, -8, 1.6 },
				{ Vector3.new(22, 3.1, 44), 0, -20.5, 2.6 },
				{ Vector3.new(22, 5.9, 52), 0, -12, 2.2 },
				{ Vector3.new(22, 6, 58), -45, 0, 1.8 },
				{ Vector3.new(16, 6, 68), -90, 0, 2.8 },
				{ Vector3.new(4, 6, 68), -90, 0, 2.6 },
			}, geracao)
			if not ok then return end
			aventuraBib.seguindo = false
			-- No alto, Dudu ouviu "trim, trim!" e correu ate eles
			hudTodosBib("bibDuduOuviu")
			moverGrupoBib(nina, Vector3.new(-12, 6, 56), 115, 1.3, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(teo, Vector3.new(2, 6, 55), 110, 1.2, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(dudu, Vector3.new(-52, 6, 68), 0, 1.5, geracao, { pulo = 0.95, pulos = 4 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(dudu, Vector3.new(-24, 6, 66), -90, 2.6, geracao, { pulo = 0.95, pulos = 5 })
			if geracao ~= aventuraBib.geracao then return end
			tocandoSineta = false
			aventuraBib.fase = 13
			definirGuiaBib(guiaDudu, "bibEntregarBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end

	-- Ato 3: casa do Dudu, leitura e desenho -----------------------------
	local function entregarBib(jogador)
		if aventuraBib.fase ~= 13 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		local geracao = aventuraBib.geracao
		task.spawn(function()
			-- Dudu escolheu a baleia! A irma chega com duas almofadas
			visibilidadeCarrinho.livroBaleia = false
			aplicarCarrinho()
			brilhoCarrinho:Emit(24)
			hudTodosBib("bibDuduEscolheu")
			moverGrupoBib(dudu, Vector3.new(-19, 6, 56), 180, 1.8, geracao, { pulo = 0.8, pulos = 4 })
			if geracao ~= aventuraBib.geracao then return end
			task.spawn(function()
				moverGrupoBib(almofadas, Vector3.new(-52, 6, 74), 0, 1.1, geracao, { pulo = 0.35, pulos = 2 })
				moverGrupoBib(almofadas, Vector3.new(-52, 6, 68), 0, 1.4, geracao, { pulo = 0.35, pulos = 3 })
				moverGrupoBib(almofadas, Vector3.new(-24, 6, 56), 0, 2.8, geracao, { pulo = 0.35, pulos = 4 })
			end)
			moverGrupoBib(irma, Vector3.new(-52, 6, 68), 0, 1.5, geracao, { pulo = 0.8, pulos = 4 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(irma, Vector3.new(-29, 6, 56), 180, 2.8, geracao, { pulo = 0.8, pulos = 5 })
			if geracao ~= aventuraBib.geracao then return end
			livroDudu.mostrar(true)
			moverGrupoBib(nina, Vector3.new(-31, 6, 64), -35, 1.4, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(teo, Vector3.new(-16, 6, 64), 35, 1.3, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBib.geracao then return end
			aventuraBib.fase = 14
			definirGuiaBib(guiaDudu, "bibLerJuntosBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function lerJuntosBib(jogador)
		if aventuraBib.fase ~= 14 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		local geracao = aventuraBib.geracao
		task.spawn(function()
			-- Dudu ainda lia devagar e parou numa palavra bem comprida
			hudTodosBib("bibPalavraComprida")
			moverGrupoBib(dudu, dudu.pos, 180, 2.2, geracao, { pulo = 0.22, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			-- Nina leu "mergulhou"... e Teo fez um grande "tchibum!"
			hudTodosBib("bibMergulhou")
			if not esperarBib(1.7, geracao) then return end
			local posTeo = teo.pos
			moverGrupoBib(teo, posTeo + Vector3.new(0, 3.1, -1.6), 35, 0.65, geracao, { pitch = -68 })
			if geracao ~= aventuraBib.geracao then return end
			hudTodosBib("bibTchibum")
			respingosBib(OFFSET_BIBLIOTECA + Vector3.new(-20, 9, 61), 42)
			moverGrupoBib(teo, posTeo, 35, 0.8, geracao, { pitch = 0, pulo = 0.7, pulos = 1 })
			if geracao ~= aventuraBib.geracao then return end
			-- Os dois coelhos riem nas almofadas
			moverGrupoBib(dudu, dudu.pos, 180, 1.4, geracao, { pulo = 0.65, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(irma, irma.pos, 180, 1.4, geracao, { pulo = 0.65, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			if not esperarBib(1.2, geracao) then return end
			aventuraBib.fase = 15
			definirGuiaBib(guiaDesenho, "bibDesenharBtn")
			aventuraBib.ocupado = false
			hudMissaoBib()
		end)
	end
	local function desenharBib(jogador)
		if aventuraBib.fase ~= 15 or aventuraBib.ocupado then return end
		aventuraBib.participantes[jogador] = true
		aventuraBib.ocupado = true
		local geracao = aventuraBib.geracao
		task.spawn(function()
			-- Dudu desenha a baleia dando um salto, etapa por etapa
			moverGrupoBib(dudu, Vector3.new(10.5, 6, 56), 90, 2.6, geracao, { pulo = 0.8, pulos = 4 })
			if geracao ~= aventuraBib.geracao then return end
			hudTodosBib("bibDesenhando")
			for etapa = 1, 3 do
				mostrarDesenho(etapa)
				respingosBib(OFFSET_BIBLIOTECA + Vector3.new(36, 13, 85), 14, Color3.fromRGB(255, 220, 120))
				if not esperarBib(1.5, geracao) then return end
			end
			-- O desenho vai preso na lateral do carrinho
			visibilidadeCarrinho.desenho = true
			aplicarCarrinho()
			brilhoCarrinho:Emit(34)
			hudTodosBib("bibDesenhoPronto")
			if not esperarBib(2.2, geracao) then return end
			aventuraBib.fase = 16
			estrelaBib.Transparency = 0
			bbEstrelaBib.Enabled = true
			hudTodosBib("bibVitoria")
			for participante in pairs(aventuraBib.participantes) do
				if participante.Character then
					comemorar(participante.Character)
				end
				marcarAventuraConcluida(participante, "biblioteca")
			end
			moverGrupoBib(nina, nina.pos, nina.yaw, 1.6, geracao, { pulo = 0.8, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			moverGrupoBib(teo, teo.pos, teo.yaw, 1.6, geracao, { pulo = 0.8, pulos = 3 })
			if geracao ~= aventuraBib.geracao then return end
			hudTodosBib("bibFinal")
			aventuraBib.ocupado = false
			task.delay(11, function()
				if geracao == aventuraBib.geracao and aventuraBib.fase == 16 then
					resetarBib()
					hudMissaoBib()
				end
			end)
		end)
	end

	-- Ligacao dos botoes (toque + pulo em cima) e dos itens ------------
	local function ligarGuiaBib(guia, acao)
		local function aoTocar(toque)
			local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
			if jogador then
				acao(jogador)
			end
		end
		guia.disco.Touched:Connect(aoTocar)
		registrarBotaoPulo(guia.disco, 4, aoTocar)
	end
	ligarGuiaBib(guiaPreparo, function(jogador)
		local f = aventuraBib.fase
		if f == 0 then
			iniciarBib(jogador)
		elseif f == 1 then
			limparBib(jogador)
		elseif f == 2 then
			placaBib(jogador)
		elseif f == 4 then
			sinetaBib(jogador)
		elseif f == 5 then
			puxarDescidaBib(jogador)
		else
			aventuraBib.participantes[jogador] = true
			hudBib(jogador, textoMissaoBib(jogador))
		end
	end)
	ligarGuiaBib(guiaDescida, function(jogador)
		if aventuraBib.fase == 7 then
			fitaBib(jogador)
		elseif aventuraBib.fase == 8 then
			puxarBambuBib(jogador)
		else
			aventuraBib.participantes[jogador] = true
			hudBib(jogador, textoMissaoBib(jogador))
		end
	end)
	ligarGuiaBib(guiaBambu, function(jogador)
		if aventuraBib.fase == 9 then
			lerQuatisBib(jogador)
		elseif aventuraBib.fase == 10 then
			puxarEscadaBib(jogador)
		else
			aventuraBib.participantes[jogador] = true
			hudBib(jogador, textoMissaoBib(jogador))
		end
	end)
	ligarGuiaBib(guiaEscada, function(jogador)
		if aventuraBib.fase == 11 then
			folhasBib(jogador)
		elseif aventuraBib.fase == 12 then
			subirBib(jogador)
		else
			aventuraBib.participantes[jogador] = true
			hudBib(jogador, textoMissaoBib(jogador))
		end
	end)
	ligarGuiaBib(guiaDudu, function(jogador)
		if aventuraBib.fase == 13 then
			entregarBib(jogador)
		elseif aventuraBib.fase == 14 then
			lerJuntosBib(jogador)
		else
			aventuraBib.participantes[jogador] = true
			hudBib(jogador, textoMissaoBib(jogador))
		end
	end)
	ligarGuiaBib(guiaDesenho, function(jogador)
		if aventuraBib.fase == 15 then
			desenharBib(jogador)
		else
			aventuraBib.participantes[jogador] = true
			hudBib(jogador, textoMissaoBib(jogador))
		end
	end)
	-- Pegar os livros um de cada vez (estante, depois os caidos)
	local function ligarItensBib(lista, faseEsperada, aoCompletar)
		for indice, item in ipairs(lista) do
			for _, peca in ipairs(item.pecas) do
				peca.Touched:Connect(function(toque)
					local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
					if not jogador or aventuraBib.fase ~= faseEsperada or aventuraBib.ocupado
						or item.coletado or indice ~= aventuraBib.itemAtual then
						return
					end
					item.coletado = true
					aventuraBib.participantes[jogador] = true
					mostrarItemBib(item, false)
					local tipo = TIPOS_LIVROS[indice]
					visibilidadeCarrinho[GRUPOS_LIVRO_CARRINHO[tipo]] = true
					aplicarCarrinho()
					brilhoCarrinho:Emit(22)
					if indice < 3 then
						aventuraBib.itemAtual = indice + 1
						local proximo = lista[indice + 1]
						mostrarItemBib(proximo, true)
						proximo.particulas:Emit(24)
						hudMissaoBib()
					else
						aoCompletar()
					end
				end)
			end
		end
	end
	ligarItensBib(livrosEstante, 3, function()
		aventuraBib.fase = 4
		definirGuiaBib(guiaPreparo, "bibSinetaBtn")
		hudMissaoBib()
	end)
	ligarItensBib(livrosCaidos, 6, function()
		aventuraBib.fase = 7
		definirGuiaBib(guiaDescida, "bibFitaBtn")
		hudMissaoBib()
	end)

	-- Animacao: guias pulsando, sineta balancando, item da vez flutuando
	RunService.Heartbeat:Connect(function()
		local t = os.clock()
		atualizarGuiaBib(t)
		if visibilidadeCarrinho.sineta and (tocandoSineta or aventuraBib.seguindo) then
			balancoSineta = math.sin(t * 9.5) * 0.42
			aplicarCarrinho()
		elseif balancoSineta ~= 0 then
			balancoSineta *= 0.9
			if math.abs(balancoSineta) < 0.01 then
				balancoSineta = 0
			end
			aplicarCarrinho()
		end
		local lista = nil
		if aventuraBib.fase == 3 then
			lista = livrosEstante
		elseif aventuraBib.fase == 6 then
			lista = livrosCaidos
		end
		if lista then
			local item = lista[aventuraBib.itemAtual]
			if item and not item.coletado then
				local sobe = math.sin(t * 2.2) * 0.32 + 0.32
				for _, p in ipairs(item.pecas) do
					p.Position = item.bases[p] + Vector3.new(0, sobe, 0)
				end
			end
		end
	end)
end

print("[Biblioteca] area pronta: galpao, carrinho com sineta, descida, bambuzal dos quatis, escada com rampinha e casa do Dudu registrados")

-- Baile das Sombras: area jogavel em 3 atos ------------------------------
-- Ato 1: preparar o baile na lagoa ao entardecer (bandeirinhas entre
-- o salgueiro e a figueira, Bia pendura a lanterna grande num galho
-- baixo, Nina gira na lama "chof, chof!", Teo atola e e resgatado).
-- Ato 2: descobrir as sombras na pedra lisa (tambor devagar, folhas
-- dancando, sombra da Nina, orelhas mexendo, Teo gigante, palco
-- marcado com galho, folha furada da Lila com 3 bolinhas de luz e
-- 3 batidas no tambor pisando/pulando no tapete).
-- Ato 3: o baile (patinhos chegam da lagoa, danca em roda com
-- tapetes guiados um de cada vez, sombra das asas da Bia e pose
-- final com uma pata no ar). Depois a area reseta para rejogar.
do
	deslocamentoAtual = OFFSET_BAILE
	parte("ChaoBaile", Vector3.new(310, 1, 245), Vector3.new(0, -0.45, 16),
		Color3.fromRGB(92, 158, 118))
	-- Placa do titulo bem alta e livre, no fundo, acima da pedra lisa
	placaComTexto(Vector3.new(0, 29, 112), Vector3.new(44, 7.5, 1), "baile",
		Color3.fromRGB(105, 68, 38), Color3.fromRGB(255, 248, 220))
	parte("PlacaBailePosteEsq", Vector3.new(1.2, 23, 1.2), Vector3.new(-16, 17.5, 112), corMadeiraEscura)
	parte("PlacaBailePosteDir", Vector3.new(1.2, 23, 1.2), Vector3.new(16, 17.5, 112), corMadeiraEscura)

	trechoCerca(-136, -86, 136, -86)
	trechoCerca(-136, -86, -136, 118)
	trechoCerca(136, -86, 136, 118)
	trechoCerca(-136, 118, 136, 118)
	-- Arvores so nos cantos/bordas, longe das estacoes da historia
	arvore(-122, -76, 1.05)
	arvore(124, -74, 1)
	arvore(126, 52, 1.05)
	arvore(-126, 78, 0.95)
	arvore(120, 106, 1)
	arvore(-120, 106, 1.05)
	arvore(96, -76, 0.9)

	local chegada = parte("ChegadaBaile", Vector3.new(0.35, 9, 9), Vector3.new(0, 0.2, -70),
		Color3.fromRGB(240, 225, 180), Enum.PartType.Cylinder)
	chegada.CFrame = CFrame.new(chegada.Position) * CFrame.Angles(0, 0, math.rad(90))
	chegada.CanCollide = false

	-- Caminho de pedrinhas da chegada ate a lagoa, a lama e a clareira
	local function caminhoBaile(pontos)
		for i = 1, #pontos - 1 do
			local a, b = pontos[i], pontos[i + 1]
			local delta = b - a
			local passos = math.max(1, math.floor(delta.Magnitude / 4))
			for j = 0, passos - 1 do
				local p = a + delta * (j / passos)
				local pedra = parte("CaminhoBaile", Vector3.new(0.3, 5.2, 5.2),
					Vector3.new(p.X, 0.14, p.Z), Color3.fromRGB(232, 214, 175),
					Enum.PartType.Cylinder)
				pedra.CFrame = CFrame.new(pedra.Position) * CFrame.Angles(0, 0, math.rad(90))
				pedra.CanCollide = false
			end
		end
	end
	-- Tracado limpo, sem cruzar botoes, lama nem a pista de danca:
	-- rota principal pelo leste (chegada -> pista -> teatro de
	-- sombras) e dois ramais para a margem da lagoa (preparo/lama
	-- ao sul, tambor a leste), sempre com respiro dos guias de acao
	caminhoBaile({
		Vector3.new(0, 0, -62), Vector3.new(8, 0, -50), Vector3.new(16, 0, -38),
		Vector3.new(22, 0, -24), Vector3.new(24, 0, -8), Vector3.new(24, 0, 10),
		Vector3.new(24, 0, 28), Vector3.new(20, 0, 44), Vector3.new(12, 0, 56),
		Vector3.new(-2, 0, 62), Vector3.new(-14, 0, 60),
	})
	caminhoBaile({
		Vector3.new(16, 0, -38), Vector3.new(4, 0, -44), Vector3.new(-8, 0, -48),
		Vector3.new(-22, 0, -50),
	})
	caminhoBaile({
		Vector3.new(-8, 0, -48), Vector3.new(-6, 0, -38), Vector3.new(-8, 0, -28),
		Vector3.new(-12, 0, -18),
	})

	-- Entardecer: sol baixinho a oeste, nuvens rosadas, lua crescente
	-- e estrelinhas ao fundo (lua/estrelas acendem quando escurece)
	local pecasNoite = {}
	do
		local sol = parte("SolPoenteBaile", Vector3.new(15, 15, 2), Vector3.new(-90, 13, 48),
			Color3.fromRGB(255, 150, 80), Enum.PartType.Ball)
		sol.CanCollide = false
		sol.Material = Enum.Material.Neon
		local solCentro = parte("SolPoenteCentro", Vector3.new(10.5, 10.5, 2.2), Vector3.new(-90, 13, 47.6),
			Color3.fromRGB(255, 195, 110), Enum.PartType.Ball)
		solCentro.CanCollide = false
		solCentro.Material = Enum.Material.Neon
		for i, dados in ipairs({
			{ -72, 24, 62, 26 }, { -40, 28, 70, 32 }, { 44, 26, 74, 28 }, { 78, 21, 58, 22 },
		}) do
			local nuvem = parte("NuvemEntardecer", Vector3.new(dados[4], 4.2, 3),
				Vector3.new(dados[1], dados[2], dados[3]),
				i % 2 == 0 and Color3.fromRGB(255, 170, 170) or Color3.fromRGB(255, 195, 150),
				Enum.PartType.Ball)
			nuvem.CanCollide = false
			nuvem.Transparency = 0.25
		end
		-- Lua crescente: disco dourado com um disco escuro por cima
		local lua = parte("LuaCrescenteBaile", Vector3.new(11, 11, 1.6), Vector3.new(64, 32, 72),
			Color3.fromRGB(255, 240, 190), Enum.PartType.Ball)
		lua.CanCollide = false
		lua.Material = Enum.Material.Neon
		lua.Transparency = 1
		local luaSombra = parte("LuaCrescenteSombra", Vector3.new(9.6, 9.6, 1.7), Vector3.new(67.2, 33.4, 71.7),
			Color3.fromRGB(58, 62, 110), Enum.PartType.Ball)
		luaSombra.CanCollide = false
		luaSombra.Transparency = 1
		table.insert(pecasNoite, lua)
		table.insert(pecasNoite, luaSombra)
		for i = 1, 22 do
			local estrela = parte("EstrelinhaBaile", Vector3.new(0.55, 0.55, 0.55),
				Vector3.new(-84 + (i * 37) % 168, 24 + (i * 13) % 15, 78 + (i * 7) % 10),
				Color3.fromRGB(255, 246, 200), Enum.PartType.Ball)
			estrela.CanCollide = false
			estrela.Material = Enum.Material.Neon
			estrela.Transparency = 1
			table.insert(pecasNoite, estrela)
		end
	end
	local function mostrarNoite(mostrar)
		for _, p in ipairs(pecasNoite) do
			p.Transparency = mostrar and 0 or 1
		end
	end

	-- Lagoa ao entardecer a sudoeste: margem de areia, agua, duas
	-- ondas largas, reflexo do sol e tufos de capim na margem
	do
		local areia = parte("MargemLagoaBaile", Vector3.new(0.35, 68, 46), Vector3.new(-60, 0.1, -14),
			Color3.fromRGB(238, 214, 165), Enum.PartType.Cylinder)
		areia.CFrame = CFrame.new(areia.Position) * CFrame.Angles(0, 0, math.rad(90))
		areia.CanCollide = false
		local agua = parte("LagoaBaile", Vector3.new(0.4, 59, 38), Vector3.new(-60, 0.22, -14),
			Color3.fromRGB(96, 170, 225), Enum.PartType.Cylinder)
		agua.CFrame = CFrame.new(agua.Position) * CFrame.Angles(0, 0, math.rad(90))
		agua.CanCollide = false
		agua.Material = Enum.Material.Glass
		agua.Transparency = 0.18
		-- Reflexo laranja do sol poente tremulando na agua
		for i = 0, 4 do
			local reflexo = parte("ReflexoSolLagoa", Vector3.new(7 - i * 0.9, 0.18, 1.5),
				Vector3.new(-76 + i * 1.6, 0.48, -26 + i * 5.2), Color3.fromRGB(255, 170, 95),
				Enum.PartType.Ball)
			reflexo.CanCollide = false
			reflexo.Material = Enum.Material.Neon
			reflexo.Transparency = 0.35
		end
		-- Duas ondas largas desenhadas em arcos de bolinhas achatadas
		for _, onda in ipairs({ { -52, -24, 11 }, { -64, -2, 13 } }) do
			for i = 0, 10 do
				local a = math.rad(15 + i * 15)
				local gota = parte("OndaLagoaBaile", Vector3.new(1.7, 0.32, 0.8),
					Vector3.new(onda[1] + math.cos(a) * onda[3], 0.5, onda[2] + math.sin(a) * onda[3] * 0.55),
					Color3.fromRGB(215, 242, 255), Enum.PartType.Ball)
				gota.CFrame = CFrame.new(gota.Position) * CFrame.Angles(0, -a, 0)
				gota.CanCollide = false
			end
		end
	end
	local function tufoCapimBaile(x, z, escala)
		for j = 0, 2 do
			local folha = parte("TufoCapimBaile", Vector3.new(0.35, 2.6 * escala, 0.95),
				Vector3.new(x + (j - 1) * 0.75, 1.2 * escala, z), Color3.fromRGB(66, 165, 92))
			folha.CFrame = CFrame.new(folha.Position)
				* CFrame.Angles(0, j * 1.1, math.rad((j - 1) * 16))
			folha.CanCollide = false
		end
	end
	for _, pos in ipairs({
		{ -34, -34 }, { -30, -18 }, { -36, -2 }, { -48, 8 }, { -72, 6 }, { -86, -30 },
		{ 26, -34 }, { 44, -22 }, { -18, 26 }, { 30, 44 }, { -30, 48 }, { 58, 22 },
	}) do
		tufoCapimBaile(pos[1], pos[2], 1.2)
	end
	local coresFloresBaile = {
		Color3.fromRGB(255, 130, 170), Color3.fromRGB(255, 215, 80),
		Color3.fromRGB(190, 150, 255), Color3.fromRGB(255, 160, 110),
	}
	for i, pos in ipairs({
		{ -80, -46 }, { 24, -48 }, { 56, -42 }, { 82, -28 }, { -84, 30 }, { 84, 8 },
		{ 66, 52 }, { -58, 40 }, { 18, -30 }, { -14, -46 },
	}) do
		parte("FlorBaileCaule", Vector3.new(0.18, 0.9, 0.18), Vector3.new(pos[1], 0.45, pos[2]),
			Color3.fromRGB(60, 150, 70)).CanCollide = false
		local flor = parte("FlorBaile", Vector3.new(0.95, 0.95, 0.95), Vector3.new(pos[1], 1.2, pos[2]),
			coresFloresBaile[(i - 1) % #coresFloresBaile + 1], Enum.PartType.Ball)
		flor.CanCollide = false
	end

	-- Salgueiro (oeste) e velha figueira (leste) da clareira ---------
	local function salgueiro(x, z)
		local tronco = parte("SalgueiroTronco", Vector3.new(15, 3.2, 3.2), Vector3.new(x, 7.5, z),
			Color3.fromRGB(120, 88, 58), Enum.PartType.Cylinder)
		tronco.CFrame = CFrame.new(tronco.Position) * CFrame.Angles(0, 0, math.rad(90))
		for i = 0, 5 do
			local a = i / 6 * math.pi * 2
			local raiz = parte("SalgueiroRaiz", Vector3.new(4.6, 1.1, 1.4),
				Vector3.new(x + math.cos(a) * 2.6, 0.55, z + math.sin(a) * 2.6),
				Color3.fromRGB(105, 76, 50), Enum.PartType.Ball)
			raiz.CFrame = CFrame.new(raiz.Position) * CFrame.Angles(0, -a, math.rad(-14))
			raiz.CanCollide = false
		end
		-- Galhos caidos com cortinas de folhas compridas
		for i = 0, 9 do
			local a = i / 10 * math.pi * 2
			local gx, gz = x + math.cos(a) * 6.4, z + math.sin(a) * 6.4
			local galho = parte("SalgueiroGalho", Vector3.new(8.5, 0.75, 0.75),
				Vector3.new(x + math.cos(a) * 3.6, 14.6, z + math.sin(a) * 3.6),
				Color3.fromRGB(110, 80, 52), Enum.PartType.Cylinder)
			galho.CFrame = CFrame.new(galho.Position)
				* CFrame.Angles(0, -a, math.rad(90 - 24))
			galho.CanCollide = false
			for j = 0, 2 do
				local cortina = parte("SalgueiroCortina", Vector3.new(1.5, 9.5 - j * 1.6, 1.5),
					Vector3.new(gx + math.cos(a + j) * 1.1, 10.4 - j * 0.7, gz + math.sin(a + j) * 1.1),
					j % 2 == 0 and Color3.fromRGB(86, 178, 104) or Color3.fromRGB(112, 198, 120),
					Enum.PartType.Ball)
				cortina.CanCollide = false
			end
		end
		local copa = parte("SalgueiroCopa", Vector3.new(15, 7, 15), Vector3.new(x, 16.4, z),
			Color3.fromRGB(96, 188, 110), Enum.PartType.Ball)
		copa.CanCollide = false
	end
	local function figueira(x, z)
		-- Tronco bem grosso com raizes grandes e copa larga
		local tronco = parte("FigueiraTronco", Vector3.new(13, 5.4, 5.4), Vector3.new(x, 6.5, z),
			Color3.fromRGB(128, 94, 62), Enum.PartType.Cylinder)
		tronco.CFrame = CFrame.new(tronco.Position) * CFrame.Angles(0, 0, math.rad(90))
		for i = 0, 6 do
			local a = i / 7 * math.pi * 2
			local raiz = parte("FigueiraRaiz", Vector3.new(6.4, 1.7, 2),
				Vector3.new(x + math.cos(a) * 4.2, 0.85, z + math.sin(a) * 4.2),
				Color3.fromRGB(112, 80, 54), Enum.PartType.Ball)
			raiz.CFrame = CFrame.new(raiz.Position) * CFrame.Angles(0, -a, math.rad(-16))
			raiz.CanCollide = false
		end
		for i = 0, 5 do
			local a = i / 6 * math.pi * 2 + 0.4
			local galho = parte("FigueiraGalho", Vector3.new(11, 1.15, 1.15),
				Vector3.new(x + math.cos(a) * 4.8, 13.6, z + math.sin(a) * 4.8),
				Color3.fromRGB(118, 86, 56), Enum.PartType.Cylinder)
			galho.CFrame = CFrame.new(galho.Position)
				* CFrame.Angles(0, -a, math.rad(90 - 32))
			galho.CanCollide = false
			local folha = parte("FigueiraFolhas", Vector3.new(9.5, 5.4, 9.5),
				Vector3.new(x + math.cos(a) * 9.4, 16.8, z + math.sin(a) * 9.4),
				i % 2 == 0 and Color3.fromRGB(72, 168, 88) or Color3.fromRGB(92, 188, 102),
				Enum.PartType.Ball)
			folha.CanCollide = false
		end
		local copa = parte("FigueiraCopa", Vector3.new(19, 8, 19), Vector3.new(x, 18.6, z),
			Color3.fromRGB(82, 178, 96), Enum.PartType.Ball)
		copa.CanCollide = false
		-- Figuinhas roxas penduradas na copa
		for i = 1, 9 do
			local figo = parte("FigueiraFigo", Vector3.new(0.85, 1.05, 0.85),
				Vector3.new(x - 9 + (i * 23) % 18, 13.8 + (i * 7) % 4, z - 6 + (i * 11) % 12),
				Color3.fromRGB(140, 95, 180), Enum.PartType.Ball)
			figo.CanCollide = false
		end
		-- Galho baixo e comprido rumo ao palco: e nele que a Bia
		-- pendura a lanterna, bem baixinho, de frente para a pedra
		local galhoBaixo = parte("FigueiraGalhoBaixo", Vector3.new(34, 0.95, 0.95),
			Vector3.new(x - 18, 9.6, z), Color3.fromRGB(118, 86, 56), Enum.PartType.Cylinder)
		galhoBaixo.CanCollide = false
		local forquilha = parte("FigueiraForquilha", Vector3.new(0.8, 8.6, 0.8),
			Vector3.new(x - 24, 4.6, z), Color3.fromRGB(112, 80, 54), Enum.PartType.Cylinder)
		forquilha.CFrame = CFrame.new(forquilha.Position) * CFrame.Angles(0, 0, math.rad(90 + 9))
		forquilha.CanCollide = false
		for i = 0, 4 do
			local tufo = parte("FigueiraGalhoFolhas", Vector3.new(4.6, 2.8, 4.6),
				Vector3.new(x - 6 - i * 7, 11.3, z + (i % 2 == 0 and 1.6 or -1.6)),
				Color3.fromRGB(88, 184, 100), Enum.PartType.Ball)
			tufo.CanCollide = false
		end
	end
	salgueiro(-36, 52)
	figueira(36, 52)

	-- Bandeirinhas entre o salgueiro e a figueira (aparecem no Ato 1):
	-- cordao em catenaria com bandeiras grandes de formatos diferentes
	local pecasBandeirinhas = {}
	do
		local coresBand = {
			Color3.fromRGB(255, 120, 150), Color3.fromRGB(255, 205, 80),
			Color3.fromRGB(110, 205, 255), Color3.fromRGB(140, 230, 150),
			Color3.fromRGB(200, 150, 255), Color3.fromRGB(255, 160, 100),
		}
		local function pontoCordao(t)
			return Vector3.new(-33 + t * 66, 18.2 - math.sin(t * math.pi) * 2.6, 52)
		end
		for i = 0, 15 do
			local a, b = pontoCordao(i / 16), pontoCordao((i + 1) / 16)
			local meio = (a + b) / 2
			local cordao = parte("CordaoBandeirinhas", Vector3.new((b - a).Magnitude, 0.22, 0.22),
				meio, Color3.fromRGB(240, 230, 205), Enum.PartType.Cylinder)
			cordao.CFrame = CFrame.lookAt(meio + OFFSET_BAILE, b + OFFSET_BAILE)
				* CFrame.Angles(0, math.rad(90), 0)
			cordao.CanCollide = false
			cordao.Transparency = 1
			table.insert(pecasBandeirinhas, cordao)
		end
		for i = 0, 10 do
			local t = 0.06 + i * 0.088
			local topo = pontoCordao(t)
			local cor = coresBand[i % #coresBand + 1]
			local formato = i % 5
			if formato == 0 then -- retangular
				local b = parte("BandeirinhaBaile", Vector3.new(3.1, 3.9, 0.24),
					topo + Vector3.new(0, -2, 0), cor)
				b.CanCollide = false
				b.Transparency = 1
				table.insert(pecasBandeirinhas, b)
			elseif formato == 1 then -- triangular (losango cortado pelo cordao)
				local b = parte("BandeirinhaBaile", Vector3.new(3.3, 3.3, 0.24),
					topo + Vector3.new(0, -1.35, 0), cor)
				b.CFrame = CFrame.new(b.Position) * CFrame.Angles(0, 0, math.rad(45))
				b.CanCollide = false
				b.Transparency = 1
				table.insert(pecasBandeirinhas, b)
			elseif formato == 2 then -- redonda
				local b = parte("BandeirinhaBaile", Vector3.new(3.5, 3.5, 0.24),
					topo + Vector3.new(0, -1.95, 0), cor, Enum.PartType.Ball)
				b.CanCollide = false
				b.Transparency = 1
				table.insert(pecasBandeirinhas, b)
			elseif formato == 3 then -- rabo de andorinha (duas pontas)
				for _, lado in ipairs({ -1, 1 }) do
					local b = parte("BandeirinhaBaile", Vector3.new(1.55, 3.9, 0.24),
						topo + Vector3.new(lado * 0.8, -2, 0), cor)
					b.CFrame = CFrame.new(b.Position) * CFrame.Angles(0, 0, math.rad(lado * -7))
					b.CanCollide = false
					b.Transparency = 1
					table.insert(pecasBandeirinhas, b)
				end
			else -- losango
				local b = parte("BandeirinhaBaile", Vector3.new(2.9, 2.9, 0.24),
					topo + Vector3.new(0, -2.15, 0), cor)
				b.CFrame = CFrame.new(b.Position) * CFrame.Angles(0, 0, math.rad(45))
				b.CanCollide = false
				b.Transparency = 1
				table.insert(pecasBandeirinhas, b)
			end
		end
	end
	local function mostrarBandeirinhas(mostrar)
		for _, p in ipairs(pecasBandeirinhas) do
			p.Transparency = mostrar and 0 or 1
		end
	end

	-- Pedra lisa grande ao fundo: face lisa virada para a clareira,
	-- e nela que as sombras da lanterna sao desenhadas por etapa
	do
		local pedra = parte("PedraLisaBaile", Vector3.new(36, 19, 5), Vector3.new(0, 9.5, 75),
			Color3.fromRGB(196, 192, 205))
		pedra.Material = Enum.Material.Slate
		local topo = parte("PedraLisaTopo", Vector3.new(36, 5.5, 5.5), Vector3.new(0, 19.6, 75),
			Color3.fromRGB(186, 182, 198), Enum.PartType.Cylinder)
		topo.Material = Enum.Material.Slate
		topo.CanCollide = false
		for _, lado in ipairs({ -1, 1 }) do
			local ombro = parte("PedraLisaOmbro", Vector3.new(13, 7, 7),
				Vector3.new(lado * 19.5, 6.5, 75.5), Color3.fromRGB(176, 172, 190), Enum.PartType.Cylinder)
			ombro.CFrame = CFrame.new(ombro.Position) * CFrame.Angles(0, 0, math.rad(90))
			ombro.Material = Enum.Material.Slate
			ombro.CanCollide = false
			local pedrinha = parte("PedraLisaBase", Vector3.new(3.4, 5.5, 5.5),
				Vector3.new(lado * 15, 1.6, 71.2), Color3.fromRGB(168, 164, 182), Enum.PartType.Cylinder)
			pedrinha.CFrame = CFrame.new(pedrinha.Position) * CFrame.Angles(0, 0, math.rad(90))
			pedrinha.Material = Enum.Material.Slate
			pedrinha.CanCollide = false
		end
		-- Veios suaves na face lisa
		for i, dados in ipairs({ { -11, 15.5, 9 }, { 9, 4.2, 12 }, { 13, 16.8, 7 } }) do
			local veio = parte("PedraLisaVeio", Vector3.new(dados[3], 0.5, 0.24),
				Vector3.new(dados[1], dados[2], 72.42), Color3.fromRGB(178, 174, 194))
			veio.CFrame = CFrame.new(veio.Position) * CFrame.Angles(0, 0, math.rad(i * 9 - 14))
			veio.CanCollide = false
		end
		-- Pedra seca baixinha onde o Teo senta para bater o tambor
		local pedraSeca = parte("PedraSecaTeo", Vector3.new(1.7, 6.4, 6.4), Vector3.new(-9, 0.85, 58),
			Color3.fromRGB(188, 184, 200), Enum.PartType.Cylinder)
		pedraSeca.CFrame = CFrame.new(pedraSeca.Position) * CFrame.Angles(0, 0, math.rad(90))
		pedraSeca.Material = Enum.Material.Slate
	end

	-- Sombras desenhadas na pedra (um conjunto por etapa da historia).
	-- Pecas achatadas na face da pedra (z = 72.15), cor indigo escura.
	local sombrasBaile = {}
	local bolinhasLuz = {}
	local corSombra = Color3.fromRGB(54, 50, 92)
	-- CAUSA RAIZ (mesmo bug da baleia v49/v50): PartType.Ball achatado
	-- (ex. corpo 14x7.6x0.3) renderiza esfera com diametro da MENOR
	-- dimensao (0.3): os corpos das sombras sumiam e so sobravam os
	-- retangulos roxos dos membros/galhos. Silhueta plana se faz com
	-- discos (Cylinder virado de frente) sobrepostos formando a oval,
	-- e membros/galhos com fileira de discos afunilando (ponta redonda).
	local sombraBaseBaile = {} -- [peca] = CFrame base, p/ o balanco
	local sombraAtualBaile = nil
	local function registrarSombra(conjunto, p)
		p.CanCollide = false
		p.Transparency = 1
		if not sombrasBaile[conjunto] then
			sombrasBaile[conjunto] = {}
		end
		table.insert(sombrasBaile[conjunto], p)
		sombraBaseBaile[p] = p.CFrame
		return p
	end
	local function discoSombra(conjunto, nome, diametro, espessura, x, y, cor)
		local p = parte(nome, Vector3.new(espessura, diametro, diametro),
			Vector3.new(x, y, 72.15), cor or corSombra, Enum.PartType.Cylinder)
		p.CFrame = CFrame.new(p.Position) * CFrame.Angles(0, math.rad(90), 0)
		return registrarSombra(conjunto, p)
	end
	local function pecaSombra(conjunto, nome, tamanho, x, y, cor, forma, giroZ)
		local ang = math.rad(giroZ or 0)
		local cosA, sinA = math.cos(ang), math.sin(ang)
		local function pos(dx, dy)
			return x + dx * cosA - dy * sinA, y + dx * sinA + dy * cosA
		end
		local maior = math.max(tamanho.X, tamanho.Y)
		local menor = math.min(tamanho.X, tamanho.Y)
		if forma == Enum.PartType.Ball and maior / menor < 1.4 then
			-- Quase redonda (orelha, olho, pe): um disco so
			return discoSombra(conjunto, nome, (tamanho.X + tamanho.Y) / 2, tamanho.Z, x, y, cor)
		end
		if forma == Enum.PartType.Ball or maior / menor > 1.8 then
			-- Oval (corpo, asa, folha) ou membro/galho alongado:
			-- fileira de discos ao longo do eixo maior; na oval o
			-- diametro afina nas pontas, no membro afunila de leve
			local horizontal = tamanho.X >= tamanho.Y
			local alcance = (maior - menor) / 2
			local passos = math.max(2, math.ceil((maior - menor) / (menor * 0.5)))
			local primeira = nil
			for i = 0, passos do
				local t = -1 + 2 * i / passos
				local fator
				if forma == Enum.PartType.Ball then
					fator = math.max(0.5, math.sqrt(math.max(0.12, 1 - t * t * 0.82)))
				else
					fator = 1 - 0.3 * math.abs(t)
				end
				local dx = horizontal and t * alcance or 0
				local dy = horizontal and 0 or t * alcance
				local px, py = pos(dx, dy)
				local p = discoSombra(conjunto, nome, menor * fator, tamanho.Z, px, py, cor)
				primeira = primeira or p
			end
			return primeira
		end
		local p = parte(nome, tamanho, Vector3.new(x, y, 72.15), cor or corSombra, forma)
		if giroZ then
			p.CFrame = CFrame.new(p.Position) * CFrame.Angles(0, 0, math.rad(giroZ))
		end
		return registrarSombra(conjunto, p)
	end
	-- Balanco da danca: o conjunto visivel desliza de leve na pedra,
	-- como sombra de lanterna (folhas e danca mais soltas, asas lenta)
	local function animarSombrasBaile(t)
		if not sombraAtualBaile then return end
		local amp = sombraAtualBaile == "asas" and 0.18 or 0.38
		local dx = math.sin(t * 1.6) * amp
		local dy = math.sin(t * 2.3) * amp * 0.55
		local function balancar(conjunto)
			for _, p in ipairs(sombrasBaile[conjunto] or {}) do
				p.CFrame = sombraBaseBaile[p] + Vector3.new(dx, dy, 0)
			end
		end
		balancar(sombraAtualBaile)
		if sombraAtualBaile == "nina" then
			balancar("orelhasInclinadas")
		end
	end
	local function mostrarSombra(conjunto)
		sombraAtualBaile = conjunto
		for nome, pecas in pairs(sombrasBaile) do
			for _, p in ipairs(pecas) do
				p.Transparency = nome == conjunto and 0.1 or 1
			end
		end
		for _, bolinha in ipairs(bolinhasLuz) do
			bolinha.Transparency = conjunto == "folha" and 0 or 1
		end
	end
	-- Folhas de um galho dancando na pedra
	do
		pecaSombra("folhas", "SombraGalho", Vector3.new(17, 1.1, 0.3), -6, 15.5, nil, nil, -24)
		pecaSombra("folhas", "SombraGalhoFino", Vector3.new(10, 0.8, 0.3), 2, 13.4, nil, nil, 18)
		for i, dados in ipairs({
			{ -13, 17.6, 30 }, { -9.5, 16.2, -20 }, { -5.5, 17.9, 45 }, { -1.5, 15.8, -35 },
			{ 2.5, 16.9, 25 }, { 6, 14.6, -15 }, { -11, 13.8, 55 }, { 0.5, 12.6, 40 },
		}) do
			pecaSombra("folhas", "SombraFolha", Vector3.new(4.6, 2.5, 0.3),
				dados[1], dados[2], nil, Enum.PartType.Ball, dados[3])
			pecaSombra("folhas", "SombraFolhaCaule", Vector3.new(2.6, 0.5, 0.3),
				dados[1], dados[2], nil, nil, dados[3])
		end
	end
	-- Sombra grande da Nina capivara (perfil, pata levantada);
	-- as orelhas tem versao reta e inclinada para mexer na etapa delas
	local sombraOrelhasRetas, sombraOrelhasInclinadas = {}, {}
	local function sombraNina(conjunto, cx, cy, escala)
		local s = escala
		pecaSombra(conjunto, "SombraNinaCorpo", Vector3.new(14 * s, 7.6 * s, 0.3), cx, cy, nil, Enum.PartType.Ball)
		pecaSombra(conjunto, "SombraNinaCabeca", Vector3.new(6.2 * s, 5.6 * s, 0.3),
			cx - 8.4 * s, cy + 3.4 * s, nil, Enum.PartType.Ball)
		pecaSombra(conjunto, "SombraNinaFocinho", Vector3.new(4.4 * s, 3.4 * s, 0.3),
			cx - 12 * s, cy + 2.2 * s, nil, Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			local orelha = pecaSombra(conjunto, "SombraNinaOrelha", Vector3.new(1.9 * s, 1.9 * s, 0.3),
				cx - 8.4 * s + lado * 2.1 * s, cy + 6.6 * s, nil, Enum.PartType.Ball)
			if conjunto == "nina" then
				table.insert(sombraOrelhasRetas, orelha)
			end
		end
		-- Patas: tres no chao e a da frente levantada no passo do baile
		pecaSombra(conjunto, "SombraNinaPataTras", Vector3.new(2.1 * s, 4.6 * s, 0.3),
			cx + 5.2 * s, cy - 5.2 * s)
		pecaSombra(conjunto, "SombraNinaPataTras2", Vector3.new(2.1 * s, 4.6 * s, 0.3),
			cx + 2.4 * s, cy - 5.2 * s)
		pecaSombra(conjunto, "SombraNinaPataFrente", Vector3.new(2.1 * s, 4.6 * s, 0.3),
			cx - 3.4 * s, cy - 5.2 * s)
		pecaSombra(conjunto, "SombraNinaPataLevantada", Vector3.new(2 * s, 5.4 * s, 0.3),
			cx - 7.6 * s, cy - 3.4 * s, nil, nil, 52)
	end
	sombraNina("nina", 1.5, 10.2, 1)
	for _, lado in ipairs({ -1, 1 }) do
		local orelha = pecaSombra("orelhasInclinadas", "SombraNinaOrelhaInclinada",
			Vector3.new(1.9, 2.6, 0.3), 1.5 - 8.4 + lado * 2.9, 10.2 + 6.3, nil, Enum.PartType.Ball, lado * 38)
		table.insert(sombraOrelhasInclinadas, orelha)
	end
	-- Sombra do Teo sapo gigante, patas bem abertas
	local function sombraTeo(conjunto, cx, cy, escala)
		local s = escala
		pecaSombra(conjunto, "SombraTeoCorpo", Vector3.new(15 * s, 11.5 * s, 0.3), cx, cy, nil, Enum.PartType.Ball)
		pecaSombra(conjunto, "SombraTeoBarriga", Vector3.new(9.5 * s, 8 * s, 0.32),
			cx, cy - 1.2 * s, Color3.fromRGB(74, 68, 118), Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			pecaSombra(conjunto, "SombraTeoOlho", Vector3.new(3.6 * s, 3.6 * s, 0.3),
				cx + lado * 4.2 * s, cy + 6.4 * s, nil, Enum.PartType.Ball)
			pecaSombra(conjunto, "SombraTeoBraco", Vector3.new(2 * s, 8.5 * s, 0.3),
				cx + lado * 9.2 * s, cy + 2.6 * s, nil, nil, lado * -48)
			pecaSombra(conjunto, "SombraTeoPerna", Vector3.new(2.6 * s, 9 * s, 0.3),
				cx + lado * 8.6 * s, cy - 5.4 * s, nil, nil, lado * 55)
			pecaSombra(conjunto, "SombraTeoPe", Vector3.new(4.4 * s, 2 * s, 0.3),
				cx + lado * 12.2 * s, cy - 8.6 * s, nil, Enum.PartType.Ball)
		end
	end
	sombraTeo("teo", 0, 10.6, 1)
	-- Folha furada da Lila: contorno escuro e 3 bolinhas de luz
	do
		pecaSombra("folha", "SombraFolhaLila", Vector3.new(19, 11.5, 0.3), 0, 10.8, nil, Enum.PartType.Ball, -14)
		pecaSombra("folha", "SombraFolhaLilaPonta", Vector3.new(8, 5, 0.3), 10.6, 13.6, nil, Enum.PartType.Ball, -32)
		pecaSombra("folha", "SombraFolhaLilaCaule", Vector3.new(7, 1.1, 0.3), -11.5, 6.8, nil, nil, -24)
		for _, dados in ipairs({ { -5.6, 13.2 }, { 0.4, 9.4 }, { 6.2, 12.6 } }) do
			local bolinha = parte("BolinhaLuzPedra", Vector3.new(0.36, 3.6, 3.6),
				Vector3.new(dados[1], dados[2], 72.05), Color3.fromRGB(255, 232, 150), Enum.PartType.Cylinder)
			bolinha.CFrame = CFrame.new(bolinha.Position) * CFrame.Angles(0, math.rad(90), 0)
			bolinha.CanCollide = false
			bolinha.Material = Enum.Material.Neon
			bolinha.Transparency = 1
			table.insert(bolinhasLuz, bolinha)
		end
	end
	-- Nina de bracos abertos e Teo saltando por baixo (passo de danca)
	do
		sombraNina("danca", -6.5, 9.6, 0.82)
		pecaSombra("danca", "SombraDancaBraco", Vector3.new(1.9, 8.5, 0.3), -14.5, 15.6, nil, nil, 58)
		sombraTeo("danca", 8.5, 8.8, 0.62)
	end
	-- Asas da Bia abracando a pedra, de ponta a ponta
	do
		pecaSombra("asas", "SombraBiaCorpo", Vector3.new(6.4, 8.6, 0.3), 0, 10.4, nil, Enum.PartType.Ball)
		pecaSombra("asas", "SombraBiaCabeca", Vector3.new(5.6, 5.2, 0.3), 0, 15.8, nil, Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			pecaSombra("asas", "SombraBiaTufo", Vector3.new(1.5, 3.2, 0.3),
				lado * 2.6, 18.9, nil, nil, lado * -24)
			for i = 0, 3 do
				pecaSombra("asas", "SombraBiaAsa", Vector3.new(11.5 - i * 1.3, 3.4, 0.3),
					lado * (8.6 + i * 1.15), 14.6 - i * 2.5, nil, Enum.PartType.Ball, lado * (16 + i * 9))
			end
			pecaSombra("asas", "SombraBiaPe", Vector3.new(1.5, 3.4, 0.3), lado * 1.8, 5.2)
		end
	end
	-- Pose final: sombras do grupo todo, com espaco entre elas
	do
		sombraNina("pose", -12.5, 8.6, 0.58)
		sombraTeo("pose", -4.2, 8.2, 0.46)
		pecaSombra("pose", "SombraPoseBiaCorpo", Vector3.new(4.6, 6.4, 0.3), 2.6, 9.6, nil, Enum.PartType.Ball)
		pecaSombra("pose", "SombraPoseBiaCabeca", Vector3.new(4.2, 3.9, 0.3), 2.6, 13.6, nil, Enum.PartType.Ball)
		pecaSombra("pose", "SombraPoseBiaAsaAlta", Vector3.new(7.6, 2.6, 0.3), 7.4, 14.8, nil, Enum.PartType.Ball, 42)
		pecaSombra("pose", "SombraPoseLilaCasco", Vector3.new(6.8, 4.2, 0.3), 10.6, 6.4, nil, Enum.PartType.Ball)
		pecaSombra("pose", "SombraPoseLilaCabeca", Vector3.new(2.4, 2.2, 0.3), 14.6, 7.4, nil, Enum.PartType.Ball)
		pecaSombra("pose", "SombraPoseLilaPataAlta", Vector3.new(1.4, 3.6, 0.3), 13.4, 9.8, nil, nil, -40)
		for i, cx in ipairs({ -16.6, 16.8 }) do
			pecaSombra("pose", "SombraPosePatinhoCorpo", Vector3.new(4.4, 3.4, 0.3), cx, 5.6, nil, Enum.PartType.Ball)
			pecaSombra("pose", "SombraPosePatinhoCabeca", Vector3.new(2.7, 2.6, 0.3),
				cx + (i == 1 and 1.6 or -1.6), 8.2, nil, Enum.PartType.Ball)
			pecaSombra("pose", "SombraPosePatinhoAsaAlta", Vector3.new(1.2, 3.4, 0.3),
				cx + (i == 1 and -1.8 or 1.8), 8.6, nil, nil, i == 1 and 42 or -42)
		end
	end

	-- Poca de lama do "chof, chof!" na margem da lagoa, fora da pista ------
	do
		local lama = parte("PocaLamaBaile", Vector3.new(0.4, 21, 14), Vector3.new(-32, 0.2, -32),
			Color3.fromRGB(122, 88, 58), Enum.PartType.Cylinder)
		lama.CFrame = CFrame.new(lama.Position) * CFrame.Angles(0, 0, math.rad(90))
		lama.CanCollide = false
		lama.Material = Enum.Material.SmoothPlastic
		local lamaClara = parte("PocaLamaClara", Vector3.new(0.42, 15, 9.5), Vector3.new(-33, 0.3, -32.5),
			Color3.fromRGB(146, 110, 74), Enum.PartType.Cylinder)
		lamaClara.CFrame = CFrame.new(lamaClara.Position) * CFrame.Angles(0, 0, math.rad(90))
		lamaClara.CanCollide = false
		for i = 1, 7 do
			local bolha = parte("BolhaLamaBaile", Vector3.new(1.6, 0.7, 1.6),
				Vector3.new(-40 + (i * 29) % 17, 0.55, -37 + (i * 17) % 10),
				Color3.fromRGB(160, 124, 86), Enum.PartType.Ball)
			bolha.CanCollide = false
		end
		-- Pegadinhas de lama saindo da poca
		for i = 0, 4 do
			local pegada = parte("PegadaLamaBaile", Vector3.new(0.24, 1.5, 1.9),
				Vector3.new(-24 + i * 2.6, 0.32, -38.5 - i * 0.7), Color3.fromRGB(122, 88, 58),
				Enum.PartType.Cylinder)
			pegada.CFrame = CFrame.new(pegada.Position) * CFrame.Angles(0, 0, math.rad(90))
			pegada.CanCollide = false
		end
	end

	-- Roda do baile na clareira + tapetes guiados da danca -----------
	local tapetesRoda = {}
	do
		local pista = parte("PistaBaile", Vector3.new(0.4, 31, 31), Vector3.new(2, 0.16, 10),
			Color3.fromRGB(205, 178, 150), Enum.PartType.Cylinder)
		pista.CFrame = CFrame.new(pista.Position) * CFrame.Angles(0, 0, math.rad(90))
		pista.CanCollide = false
		local anel = parte("PistaBaileAnel", Vector3.new(0.34, 34.5, 34.5), Vector3.new(2, 0.1, 10),
			Color3.fromRGB(196, 158, 226), Enum.PartType.Cylinder)
		anel.CFrame = CFrame.new(anel.Position) * CFrame.Angles(0, 0, math.rad(90))
		anel.CanCollide = false
		local coresPista = {
			Color3.fromRGB(255, 150, 180), Color3.fromRGB(150, 220, 255),
			Color3.fromRGB(255, 225, 130), Color3.fromRGB(170, 240, 180),
		}
		for i = 0, 11 do
			local a = i / 12 * math.pi * 2
			local ladrilho = parte("LadrilhoBaile", Vector3.new(0.3, 4.6, 4.6),
				Vector3.new(2 + math.cos(a) * 12.6, 0.42, 10 + math.sin(a) * 12.6),
				coresPista[i % #coresPista + 1], Enum.PartType.Cylinder)
			ladrilho.CFrame = CFrame.new(ladrilho.Position) * CFrame.Angles(0, 0, math.rad(90))
			ladrilho.CanCollide = false
		end
		-- Tapetes da danca em roda: um acende de cada vez na etapa.
		-- Cores saturadas + legenda flutuante so no tapete aceso,
		-- para nao sumirem no reflexo da luz sobre a pista.
		local coresTapetes = {
			Color3.fromRGB(255, 45, 140), Color3.fromRGB(0, 185, 255),
			Color3.fromRGB(255, 200, 0), Color3.fromRGB(30, 215, 105),
		}
		for i = 0, 3 do
			local a = math.rad(45 + i * 90)
			local pos = Vector3.new(2 + math.cos(a) * 6.1, 0, 10 + math.sin(a) * 6.1) -- centralizados, longe dos ladrilhos da borda (v60)
			local anelTapete = parte("AnelTapeteRodaBaile" .. (i + 1), Vector3.new(0.45, 7.1, 7.1),
				pos + Vector3.new(0, 0.42, 0), Color3.fromRGB(52, 38, 92), Enum.PartType.Cylinder)
			anelTapete.CFrame = CFrame.new(anelTapete.Position) * CFrame.Angles(0, 0, math.rad(90))
			anelTapete.CanCollide = false
			anelTapete.Transparency = 0.35
			local tapete = parte("TapeteRodaBaile" .. (i + 1), Vector3.new(0.55, 5.6, 5.6),
				pos + Vector3.new(0, 0.5, 0), coresTapetes[i + 1], Enum.PartType.Cylinder)
			tapete.CFrame = CFrame.new(tapete.Position) * CFrame.Angles(0, 0, math.rad(90))
			tapete.CanCollide = false
			tapete.Transparency = 0.45
			local luz = Instance.new("PointLight")
			luz.Color = coresTapetes[i + 1]
			luz.Brightness = 2.3
			luz.Range = 15
			luz.Enabled = false
			luz.Parent = tapete
			local bb = Instance.new("BillboardGui")
			bb.Size = UDim2.new(0, 132, 0, 34)
			bb.StudsOffset = Vector3.new(0, 2.5, 0)
			bb.AlwaysOnTop = true
			bb.MaxDistance = 60
			bb.Enabled = false
			bb.Parent = tapete
			local rotulo = Instance.new("TextLabel")
			rotulo.Size = UDim2.fromScale(1, 1)
			rotulo.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
			rotulo.BackgroundTransparency = 0.15
			rotulo.Font = Enum.Font.FredokaOne
			rotulo.TextScaled = true
			rotulo.TextColor3 = Color3.fromRGB(255, 248, 220)
			rotulo.TextStrokeTransparency = 0
			registrarTexto(rotulo, "baileTapeteBtn")
			rotulo.Parent = bb
			table.insert(tapetesRoda, { disco = tapete, anel = anelTapete, luz = luz, bb = bb, pos = pos, cor = coresTapetes[i + 1] })
		end
	end

	-- Palco semicircular riscado com galho (aparece no Ato 2) -------
	local pecasPalco = {}
	do
		for i = 0, 17 do
			local a = math.pi + i / 17 * math.pi
			local risco = parte("RiscoPalcoBaile", Vector3.new(4.4, 0.34, 0.85),
				Vector3.new(math.cos(a) * 13, 0.36, 70 + math.sin(a) * 13),
				Color3.fromRGB(252, 248, 232), Enum.PartType.Ball)
			risco.CFrame = CFrame.new(risco.Position) * CFrame.Angles(0, -a, 0)
			risco.CanCollide = false
			risco.Transparency = 1
			table.insert(pecasPalco, risco)
		end
	end
	local function mostrarPalco(quantidade)
		for i, p in ipairs(pecasPalco) do
			p.Transparency = i <= quantidade and 0 or 1
		end
	end

	-- Feixe de luz da lanterna ate a pedra (Bia ajusta no Ato 2) -----
	local pecasFeixe = {}
	do
		for i, dados in ipairs({ { 0, 8.6, 62, 21, 0.86 }, { -5.5, 7.4, 62, 19, 0.9 }, { 5.5, 7.4, 62, 19, 0.9 } }) do
			local feixe = parte("FeixeLanternaBaile", Vector3.new(3.2, 2.6, dados[4]),
				Vector3.new(dados[1], dados[2], dados[3]), Color3.fromRGB(255, 226, 150))
			feixe.CFrame = CFrame.new(feixe.Position)
				* CFrame.Angles(math.rad(-4), math.rad((i - 2) * -13), 0)
			feixe.CanCollide = false
			feixe.Material = Enum.Material.Neon
			feixe.Transparency = 1
			feixe:SetAttribute("transpFeixe", dados[5])
			table.insert(pecasFeixe, feixe)
		end
	end
	local function mostrarFeixe(mostrar)
		for _, p in ipairs(pecasFeixe) do
			p.Transparency = mostrar and p:GetAttribute("transpFeixe") or 1
		end
	end

	-- Pegadinhas dos patinhos da lagoa ate a roda (aparecem no Ato 3)
	local pegadasPatinhos = {}
	do
		local caminho = {
			Vector3.new(-30, 0, -6), Vector3.new(-22, 0, -4), Vector3.new(-14, 0, -4),
			Vector3.new(-8, 0, -5), Vector3.new(-4, 0, -6),
		}
		for i = 1, #caminho - 1 do
			local a, b = caminho[i], caminho[i + 1]
			for j = 0, 3 do
				local p = a:Lerp(b, j / 4)
				for _, lado in ipairs({ -1, 1 }) do
					local pegada = parte("PegadaPatinhoBaile", Vector3.new(0.22, 1.1, 1.5),
						p + Vector3.new(lado * 0.8, 0.34, lado * 0.5), Color3.fromRGB(206, 182, 140),
						Enum.PartType.Cylinder)
					pegada.CFrame = CFrame.new(pegada.Position) * CFrame.Angles(0, 0, math.rad(90))
					pegada.CanCollide = false
					pegada.Transparency = 1
					table.insert(pegadasPatinhos, pegada)
				end
			end
		end
	end
	local function mostrarPegadasPatinhos(quantidade)
		for i, p in ipairs(pegadasPatinhos) do
			p.Transparency = i <= quantidade and 0 or 1
		end
	end

	-- Vagalumes da clareira e da lagoa (brilham mais no final) -------
	local vagalumes = {}
	for i = 1, 26 do
		local base = Vector3.new(-70 + (i * 41) % 140, 2.2 + (i * 7) % 5, -34 + (i * 29) % 96)
		local vagalume = parte("VagalumeBaile", Vector3.new(0.42, 0.42, 0.42), base,
			Color3.fromRGB(255, 240, 150), Enum.PartType.Ball)
		vagalume.CanCollide = false
		vagalume.Material = Enum.Material.Neon
		vagalume.Transparency = 0.45
		table.insert(vagalumes, { parte = vagalume, base = base + OFFSET_BAILE, fase = i * 1.37 })
	end

	-- Estrela da aventura sobre a pedra no final ----------------------
	-- Destaque maior de fim de brincadeira (v59): estrela dourada
	-- fisica grande acima da pedra lisa + brilho + billboard bem
	-- maior que o padrao das outras areas, para nao passar batido.
	local ESTRELA_BAILE_POS = Vector3.new(0, 27.5, 71)
	local estrelaBaile = parte("EstrelaBaile", Vector3.new(1, 1, 1), ESTRELA_BAILE_POS,
		Color3.fromRGB(255, 215, 60))
	estrelaBaile.CanCollide = false
	estrelaBaile.Transparency = 1
	local luzEstrelaBaile = Instance.new("PointLight")
	luzEstrelaBaile.Color = Color3.fromRGB(255, 215, 110)
	luzEstrelaBaile.Brightness = 2.2
	luzEstrelaBaile.Range = 42
	luzEstrelaBaile.Enabled = false
	luzEstrelaBaile.Parent = estrelaBaile
	-- Estrela fisica: centro em disco + 5 pontas alongadas no plano XY
	local pecasEstrelaBaile = {}
	local centroEstrela = parte("EstrelaBaileCentro", Vector3.new(1.2, 5.2, 5.2),
		ESTRELA_BAILE_POS, Color3.fromRGB(255, 205, 45), Enum.PartType.Cylinder)
	centroEstrela.CFrame = CFrame.new(centroEstrela.Position)
		* CFrame.Angles(0, 0, math.rad(90))
	centroEstrela.CanCollide = false
	centroEstrela.Material = Enum.Material.Neon
	centroEstrela.Transparency = 1
	table.insert(pecasEstrelaBaile, centroEstrela)
	for i = 0, 4 do
		local angulo = math.rad(90 + i * 72)
		local ponta = parte("EstrelaBailePonta", Vector3.new(2.6, 7.5, 1.1),
			ESTRELA_BAILE_POS + Vector3.new(math.cos(angulo) * 4.6, math.sin(angulo) * 4.6, 0),
			Color3.fromRGB(255, 205, 45))
		ponta.CFrame = CFrame.new(ponta.Position)
			* CFrame.Angles(0, 0, angulo - math.rad(90))
		ponta.CanCollide = false
		ponta.Material = Enum.Material.Neon
		ponta.Transparency = 1
		table.insert(pecasEstrelaBaile, ponta)
	end
	local function mostrarEstrelaBaile(mostrar)
		estrelaBaile.Transparency = mostrar and 0 or 1
		luzEstrelaBaile.Enabled = mostrar
		for _, peca in ipairs(pecasEstrelaBaile) do
			peca.Transparency = mostrar and 0 or 1
		end
	end
	local bbEstrelaBaile = Instance.new("BillboardGui")
	bbEstrelaBaile.Size = UDim2.new(0, 230, 0, 230)
	bbEstrelaBaile.AlwaysOnTop = true
	bbEstrelaBaile.MaxDistance = 150
	bbEstrelaBaile.Enabled = false
	bbEstrelaBaile.Parent = estrelaBaile
	local rotuloEstrelaBaile = Instance.new("TextLabel")
	rotuloEstrelaBaile.Size = UDim2.fromScale(1, 1)
	rotuloEstrelaBaile.BackgroundTransparency = 1
	rotuloEstrelaBaile.Font = Enum.Font.FredokaOne
	rotuloEstrelaBaile.TextScaled = true
	rotuloEstrelaBaile.Text = "⭐"
	rotuloEstrelaBaile.Parent = bbEstrelaBaile

	-- Grupos moveis (personagens, lanterna): pecas construidas nas
	-- posicoes iniciais; aplicar() reposiciona o grupo inteiro com
	-- posicao + giro (yaw/pitch/roll). Entradas podem ter pivo proprio
	-- (orelhas, pata levantada, asas, tambor inclinado).
	local function novoGrupoBaile(origem)
		local grupo = { origem = origem, entradas = {}, pos = origem, yaw = 0, pitch = 0, roll = 0 }
		function grupo.adicionar(nome, tamanho, posLocal, cor, forma, giro, transp)
			local p = parte(nome, tamanho, posLocal, cor)
			if forma then
				p.Shape = forma
			end
			if giro then
				p.CFrame = CFrame.new(p.Position)
					* CFrame.Angles(math.rad(giro.X), math.rad(giro.Y), math.rad(giro.Z))
			end
			p.CanCollide = false
			local entrada = {
				parte = p,
				rel = CFrame.new(origem + OFFSET_BAILE):Inverse() * p.CFrame,
				transp = transp or 0,
				visivel = true,
			}
			table.insert(grupo.entradas, entrada)
			return entrada
		end
		function grupo.aplicar()
			local base = CFrame.new(OFFSET_BAILE + grupo.pos)
				* CFrame.Angles(0, math.rad(grupo.yaw), 0)
				* CFrame.Angles(math.rad(grupo.pitch), 0, 0)
				* CFrame.Angles(0, 0, math.rad(grupo.roll))
			for _, entrada in ipairs(grupo.entradas) do
				local extra = CFrame.new()
				if entrada.pivo then
					extra = CFrame.new(entrada.pivo)
						* CFrame.Angles(entrada.giroX or 0, 0, entrada.giroZ or 0)
						* CFrame.new(-entrada.pivo)
				end
				entrada.parte.CFrame = base * extra * entrada.rel
				entrada.parte.Transparency = entrada.visivel and entrada.transp or 1
			end
		end
		function grupo.mostrar(mostrar)
			for _, entrada in ipairs(grupo.entradas) do
				entrada.visivel = mostrar
			end
			grupo.aplicar()
		end
		return grupo
	end
	local function criarEmissorBaile(alvo, cor, tamanho)
		local emissor = Instance.new("ParticleEmitter")
		emissor.Rate = 0
		emissor.Lifetime = NumberRange.new(0.7, 1.4)
		emissor.Speed = NumberRange.new(1.5, 3.5)
		emissor.Size = NumberSequence.new(tamanho or 0.45)
		emissor.Color = ColorSequence.new(cor)
		emissor.Parent = alvo
		return emissor
	end
	-- Legendas proporcionais e com MaxDistance curto (so de pertinho)
	local function rotuloNpcBaile(alvo, chave, altura, largura)
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.new(0, largura or 160, 0, 38)
		bb.StudsOffset = Vector3.new(0, altura, 0)
		bb.AlwaysOnTop = false
		bb.MaxDistance = 55
		bb.Parent = alvo
		local rotulo = Instance.new("TextLabel")
		rotulo.Size = UDim2.fromScale(1, 1)
		rotulo.BackgroundTransparency = 1
		rotulo.Font = Enum.Font.FredokaOne
		rotulo.TextScaled = true
		rotulo.TextColor3 = Color3.new(1, 1, 1)
		rotulo.TextStrokeTransparency = 0.35
		registrarTexto(rotulo, chave)
		rotulo.Parent = bb
		return bb
	end

	-- Personagens (grupos moveis; construidos olhando para -Z) --------
	local function criarNinaBaile(base)
		local grupo = novoGrupoBaile(base)
		local marrom = Color3.fromRGB(150, 105, 70)
		local claro = Color3.fromRGB(190, 145, 100)
		local corpo = grupo.adicionar("NinaBaileCorpo", Vector3.new(3.4, 2.6, 4.2), base + Vector3.new(0, 1.7, 0), marrom, Enum.PartType.Ball)
		grupo.adicionar("NinaBaileCabeca", Vector3.new(2.4, 2.1, 2.2), base + Vector3.new(0, 3.3, -1.4), marrom, Enum.PartType.Ball)
		grupo.adicionar("NinaBaileFocinho", Vector3.new(1.7, 1.2, 1.4), base + Vector3.new(0, 2.9, -2.7), claro, Enum.PartType.Ball)
		grupo.adicionar("NinaBaileNariz", Vector3.new(0.55, 0.4, 0.4), base + Vector3.new(0, 3.15, -3.4), Color3.fromRGB(90, 55, 40), Enum.PartType.Ball)
		grupo.adicionar("NinaBaileDente", Vector3.new(0.5, 0.55, 0.25), base + Vector3.new(0, 2.35, -3.25), Color3.new(1, 1, 1))
		local orelhas, patasFrente = {}, {}
		for _, lado in ipairs({ -1, 1 }) do
			local orelha = grupo.adicionar("NinaBaileOrelha", Vector3.new(0.7, 0.7, 0.35),
				base + Vector3.new(lado * 0.95, 4.35, -1.2), claro, Enum.PartType.Ball)
			orelha.pivo = Vector3.new(lado * 0.95, 4.05, -1.2)
			table.insert(orelhas, orelha)
			grupo.adicionar("NinaBaileOlho", Vector3.new(0.42, 0.42, 0.42), base + Vector3.new(lado * 0.75, 3.7, -2.35), Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
			local pata = grupo.adicionar("NinaBailePata", Vector3.new(0.85, 1.5, 0.85),
				base + Vector3.new(lado * 1.15, 0.75, -1.3), claro)
			pata.pivo = Vector3.new(lado * 1.15, 1.5, -1.3)
			table.insert(patasFrente, pata)
			grupo.adicionar("NinaBailePataTras", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, 1.4), claro)
		end
		-- Lacinho de festa no topo da cabeca
		for _, lado in ipairs({ -1, 1 }) do
			grupo.adicionar("NinaBaileLaco", Vector3.new(0.8, 0.5, 0.32),
				base + Vector3.new(lado * 0.48, 4.62, -1.55), Color3.fromRGB(255, 120, 160),
				Enum.PartType.Ball, Vector3.new(0, 0, lado * 28))
		end
		rotuloNpcBaile(corpo.parte, "ninaOi", 4.6)
		grupo.aplicar()
		return grupo, { orelhas = orelhas, patasFrente = patasFrente }
	end
	local function criarTeoBaile(base)
		local grupo = novoGrupoBaile(base)
		local verde = Color3.fromRGB(85, 190, 95)
		local claro = Color3.fromRGB(215, 245, 190)
		local corpo = grupo.adicionar("TeoBaileCorpo", Vector3.new(3, 2.7, 2.8), base + Vector3.new(0, 1.6, 0), verde, Enum.PartType.Ball)
		grupo.adicionar("TeoBaileBarriga", Vector3.new(2, 2, 1.2), base + Vector3.new(0, 1.35, -1.15), claro, Enum.PartType.Ball)
		local bracos = {}
		for _, lado in ipairs({ -1, 1 }) do
			grupo.adicionar("TeoBaileOlhoBase", Vector3.new(0.95, 0.95, 0.95), base + Vector3.new(lado * 0.8, 3.15, -0.7), verde, Enum.PartType.Ball)
			grupo.adicionar("TeoBaileOlho", Vector3.new(0.72, 0.72, 0.72), base + Vector3.new(lado * 0.8, 3.3, -1.05), Color3.new(1, 1, 1), Enum.PartType.Ball)
			grupo.adicionar("TeoBailePupila", Vector3.new(0.36, 0.36, 0.36), base + Vector3.new(lado * 0.8, 3.35, -1.42), Color3.fromRGB(30, 30, 40), Enum.PartType.Ball)
			grupo.adicionar("TeoBaileBochecha", Vector3.new(0.6, 0.45, 0.3), base + Vector3.new(lado * 1.25, 2.15, -1.25), Color3.fromRGB(255, 170, 180), Enum.PartType.Ball)
			grupo.adicionar("TeoBailePerna", Vector3.new(1.5, 0.8, 2.2), base + Vector3.new(lado * 1.7, 0.4, 0.5), verde, Enum.PartType.Ball)
			grupo.adicionar("TeoBailePe", Vector3.new(1.3, 0.45, 1.1), base + Vector3.new(lado * 1.8, 0.25, -1.2), claro, Enum.PartType.Ball)
			local braco = grupo.adicionar("TeoBaileBraco", Vector3.new(0.55, 1.5, 0.55),
				base + Vector3.new(lado * 1.65, 1.7, -0.7), verde, nil, Vector3.new(0, 0, lado * 22))
			braco.pivo = Vector3.new(lado * 1.5, 2.4, -0.7)
			table.insert(bracos, braco)
		end
		-- Tambor de lata pendurado no pescoco: lata redonda com duas
		-- faixas largas coloridas, pele clarinha e cordao
		local tambor = {}
		local centroTambor = Vector3.new(0, 1.55, -2.15)
		local function pecaTambor(nome, tamanho, desloc, cor, forma, giro)
			local entrada = grupo.adicionar(nome, tamanho, base + centroTambor + desloc, cor, forma, giro)
			entrada.pivo = Vector3.new(0, 2.75, -1.55)
			table.insert(tambor, entrada)
			return entrada
		end
		local lata = pecaTambor("TamborLata", Vector3.new(1.7, 3.5, 3.5), Vector3.zero,
			Color3.fromRGB(205, 215, 225), Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		lata.parte.Material = Enum.Material.Metal
		for i, dados in ipairs({ { -0.55, Color3.fromRGB(235, 90, 90) }, { 0.45, Color3.fromRGB(90, 160, 240) } }) do
			local faixa = pecaTambor("TamborFaixa" .. i, Vector3.new(0.62, 3.62, 3.62),
				Vector3.new(0, 0, dados[1]), dados[2], Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
			faixa.parte.Material = Enum.Material.Metal
		end
		pecaTambor("TamborPele", Vector3.new(0.3, 3.15, 3.15), Vector3.new(0, 0, -0.92),
			Color3.fromRGB(255, 246, 224), Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		pecaTambor("TamborAro", Vector3.new(0.34, 3.6, 3.6), Vector3.new(0, 0, -0.88),
			Color3.fromRGB(150, 105, 65), Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		for _, lado in ipairs({ -1, 1 }) do
			pecaTambor("TamborCordao", Vector3.new(0.22, 2.6, 0.22), Vector3.new(lado * 1.05, 1.55, 0.55),
				Color3.fromRGB(150, 105, 65), nil, Vector3.new(24, 0, lado * 24))
			-- Baquetinha na mao
			local baqueta = grupo.adicionar("TeoBaileBaqueta", Vector3.new(0.28, 1.9, 0.28),
				base + Vector3.new(lado * 2.15, 1.5, -1.7), Color3.fromRGB(190, 145, 95),
				nil, Vector3.new(38, 0, lado * 18))
			baqueta.pivo = Vector3.new(lado * 1.9, 1.15, -1.1)
			table.insert(bracos, baqueta)
		end
		rotuloNpcBaile(corpo.parte, "teoOi", 3.9)
		grupo.aplicar()
		return grupo, { bracos = bracos, tambor = tambor }
	end
	local function criarBiaBaile(base)
		local grupo = novoGrupoBaile(base)
		local marrom = Color3.fromRGB(146, 104, 74)
		local escuro = Color3.fromRGB(110, 76, 52)
		local creme = Color3.fromRGB(250, 236, 205)
		-- Corpo e cabeca: esferas de diametro uniforme (Ball achatada
		-- renderiza pela menor dimensao e some)
		local corpo = grupo.adicionar("BiaCorpo", Vector3.new(3.4, 3.4, 3.4), base + Vector3.new(0, 2.1, 0), marrom, Enum.PartType.Ball)
		grupo.adicionar("BiaCorpoBaixo", Vector3.new(2.9, 2.9, 2.9), base + Vector3.new(0, 1.25, 0.15), marrom, Enum.PartType.Ball)
		-- Barriga: disco plano de frente (cilindro com eixo em Z)
		grupo.adicionar("BiaBarriga", Vector3.new(0.55, 2.5, 2.5), base + Vector3.new(0, 1.8, -1.45), creme,
			Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		for i = 0, 2 do
			grupo.adicionar("BiaBarrigaPinta", Vector3.new(0.3, 0.55, 0.55),
				base + Vector3.new((i - 1) * 0.75, 1.45 + (i % 2) * 0.8, -1.78), escuro,
				Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		end
		grupo.adicionar("BiaCabeca", Vector3.new(3.2, 3.2, 3.2), base + Vector3.new(0, 4.65, -0.2), marrom, Enum.PartType.Ball)
		for _, lado in ipairs({ -1, 1 }) do
			grupo.adicionar("BiaTufoOrelha", Vector3.new(0.55, 1.5, 0.45),
				base + Vector3.new(lado * 1.2, 6.45, -0.15), escuro, nil,
				Vector3.new(0, 0, lado * -20))
			-- Disco facial: anel claro + olho grande, discos de frente
			grupo.adicionar("BiaAnelOlho", Vector3.new(0.4, 1.55, 1.55),
				base + Vector3.new(lado * 0.82, 4.9, -1.62), creme,
				Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
			grupo.adicionar("BiaOlho", Vector3.new(0.35, 0.85, 0.85),
				base + Vector3.new(lado * 0.82, 4.9, -1.88), Color3.fromRGB(40, 30, 24),
				Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
			grupo.adicionar("BiaOlhoBrilho", Vector3.new(0.28, 0.28, 0.28),
				base + Vector3.new(lado * 0.62, 5.18, -2.08), Color3.new(1, 1, 1), Enum.PartType.Ball)
			grupo.adicionar("BiaPe", Vector3.new(0.95, 0.38, 1.3),
				base + Vector3.new(lado * 0.85, 0.2, -0.6), Color3.fromRGB(245, 170, 70))
		end
		grupo.adicionar("BiaBico", Vector3.new(0.75, 0.65, 0.9), base + Vector3.new(0, 4.15, -1.85),
			Color3.fromRGB(245, 170, 70), nil, Vector3.new(32, 0, 0))
		grupo.adicionar("BiaRabo", Vector3.new(1.9, 2.3, 0.5), base + Vector3.new(0, 0.95, 1.55),
			escuro, nil, Vector3.new(-24, 0, 0))
		-- Asas: discos laterais (cilindro com eixo em X) + penas
		local asas = {}
		for _, lado in ipairs({ -1, 1 }) do
			local asa = {}
			local principal = grupo.adicionar("BiaAsa", Vector3.new(0.7, 3.9, 3.9),
				base + Vector3.new(lado * 1.85, 2.45, 0.25), escuro,
				Enum.PartType.Cylinder, Vector3.new(0, 0, lado * 8))
			principal.pivo = Vector3.new(lado * 1.45, 3.9, 0.1)
			table.insert(asa, principal)
			for i = 0, 2 do
				local pena = grupo.adicionar("BiaAsaPena", Vector3.new(0.55, 2.3 - i * 0.35, 2.3 - i * 0.35),
					base + Vector3.new(lado * (2.0 + i * 0.22), 1.15 + i * 0.35, 0.85 - i * 0.55),
					marrom, Enum.PartType.Cylinder, Vector3.new(0, 0, lado * (10 + i * 7)))
				pena.pivo = Vector3.new(lado * 1.45, 3.9, 0.1)
				table.insert(asa, pena)
			end
			asas[lado] = asa
		end
		rotuloNpcBaile(corpo.parte, "biaOi", 5.4)
		grupo.aplicar()
		return grupo, { asas = asas }
	end
	-- Lanterna grande da Bia: alca redonda, chapeu, base e tres
	-- paineis acesos para colorir (frente e lados)
	local function criarLanternaBaile(base)
		local grupo = novoGrupoBaile(base)
		local metal = Color3.fromRGB(90, 96, 120)
		local vidro = Color3.fromRGB(255, 214, 130)
		local corpo = grupo.adicionar("LanternaCorpo", Vector3.new(3.4, 4.4, 3.4), base, vidro, nil, nil, 0.22)
		corpo.parte.Material = Enum.Material.Neon
		for _, lado in ipairs({ -1, 1 }) do
			for _, frente in ipairs({ -1, 1 }) do
				grupo.adicionar("LanternaCanto", Vector3.new(0.5, 4.7, 0.5),
					base + Vector3.new(lado * 1.72, 0, frente * 1.72), metal)
			end
			-- Paineis laterais com moldura
			local painel = grupo.adicionar("LanternaPainelLado", Vector3.new(0.3, 3.5, 2.7),
				base + Vector3.new(lado * 1.78, 0, 0), Color3.fromRGB(255, 226, 160), nil, nil, 0.12)
			painel.parte.Material = Enum.Material.Neon
		end
		local painelFrente = grupo.adicionar("LanternaPainelFrente", Vector3.new(2.7, 3.5, 0.3),
			base + Vector3.new(0, 0, -1.78), Color3.fromRGB(255, 226, 160), nil, nil, 0.12)
		painelFrente.parte.Material = Enum.Material.Neon
		local painelTras = grupo.adicionar("LanternaPainelTras", Vector3.new(2.7, 3.5, 0.3),
			base + Vector3.new(0, 0, 1.78), Color3.fromRGB(255, 226, 160), nil, nil, 0.12)
		painelTras.parte.Material = Enum.Material.Neon
		-- Chaminha dentro da lanterna
		local chama = grupo.adicionar("LanternaChama", Vector3.new(1.15, 1.9, 1.15),
			base + Vector3.new(0, -0.35, 0), Color3.fromRGB(255, 170, 70), Enum.PartType.Ball)
		chama.parte.Material = Enum.Material.Neon
		grupo.adicionar("LanternaBase", Vector3.new(4.3, 0.65, 4.3), base + Vector3.new(0, -2.5, 0), metal)
		grupo.adicionar("LanternaPe", Vector3.new(3.4, 0.55, 3.4), base + Vector3.new(0, -3.05, 0), metal)
		grupo.adicionar("LanternaChapeu", Vector3.new(4.5, 0.6, 4.5), base + Vector3.new(0, 2.5, 0), metal)
		grupo.adicionar("LanternaChapeuTopo", Vector3.new(3.1, 0.9, 3.1), base + Vector3.new(0, 3.1, 0),
			metal, Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		-- Alca redonda feita de segmentinhos em arco
		for i = 0, 8 do
			local a = math.rad(i / 8 * 180)
			grupo.adicionar("LanternaAlca", Vector3.new(0.42, 1.05, 0.42),
				base + Vector3.new(math.cos(a) * 1.85, 3.35 + math.sin(a) * 1.85, 0),
				metal, Enum.PartType.Cylinder, Vector3.new(0, 0, math.deg(a) + 90))
		end
		local luz = Instance.new("PointLight")
		luz.Color = Color3.fromRGB(255, 205, 120)
		luz.Brightness = 1.35
		luz.Range = 24
		luz.Enabled = false
		luz.Parent = corpo.parte
		grupo.aplicar()
		return grupo, luz, chama
	end
	local function criarLilaBaile(base)
		local grupo = novoGrupoBaile(base)
		local verde = Color3.fromRGB(96, 178, 110)
		local verdeClaro = Color3.fromRGB(160, 222, 145)
		local cascoEscuro = Color3.fromRGB(62, 132, 74)
		local cascoMedio = Color3.fromRGB(88, 165, 92)
		local cascoClaro = Color3.fromRGB(122, 198, 112)
		local creme = Color3.fromRGB(246, 232, 186)
		local patasFrenteLila = {}
		-- Tartaruga fofa construida com esferas de diametro uniforme e
		-- discos (cilindros): Ball achatada renderiza pela menor
		-- dimensao e o casco/folha sumiam, sobrando pecas soltas.
		-- Barriga clara (plastrao): dois discos horizontais sobrepostos
		for _, dz in ipairs({ -1.0, 0.95 }) do
			grupo.adicionar("LilaBarriga", Vector3.new(0.75, 4.3, 4.3),
				base + Vector3.new(0, 0.72, dz), creme,
				Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		end
		-- Borda do casco: discos horizontais verde-escuros um pouco
		-- maiores que a barriga, formando o oval do casco
		for _, dz in ipairs({ -1.05, 1.0 }) do
			grupo.adicionar("LilaCascoBorda", Vector3.new(0.85, 4.95, 4.95),
				base + Vector3.new(0, 1.18, dz), cascoEscuro,
				Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		end
		-- Cupula do casco: fileiras de esferas sobrepostas (oval)
		local casco = grupo.adicionar("LilaCasco", Vector3.new(3.3, 3.3, 3.3),
			base + Vector3.new(0, 2.15, 0.1), cascoMedio, Enum.PartType.Ball)
		for _, dz in ipairs({ -1.35, 1.45 }) do
			grupo.adicionar("LilaCascoPonta", Vector3.new(2.7, 2.7, 2.7),
				base + Vector3.new(0, 1.95, dz), cascoMedio, Enum.PartType.Ball)
		end
		for _, lado in ipairs({ -1, 1 }) do
			for _, dz in ipairs({ -0.85, 0.95 }) do
				grupo.adicionar("LilaCascoLado", Vector3.new(2.45, 2.45, 2.45),
					base + Vector3.new(lado * 1.55, 1.8, dz), cascoEscuro, Enum.PartType.Ball)
			end
		end
		grupo.adicionar("LilaCascoTopo", Vector3.new(2.75, 2.75, 2.75),
			base + Vector3.new(0, 3.0, 0.1), cascoMedio, Enum.PartType.Ball)
		-- Padrao do casco: placas claras em disco sobre a cupula
		grupo.adicionar("LilaCascoPlacaCentro", Vector3.new(0.4, 1.85, 1.85),
			base + Vector3.new(0, 4.32, 0.1), cascoClaro,
			Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		for _, dados in ipairs({
			{ 0, 3.95, -1.55, 1.35 }, { 0, 3.9, 1.75, 1.3 },
			{ -1.85, 3.35, 0.1, 1.25 }, { 1.85, 3.35, 0.1, 1.25 },
			{ -1.45, 3.6, -1.45, 1.05 }, { 1.45, 3.6, -1.45, 1.05 },
			{ -1.45, 3.55, 1.65, 1.05 }, { 1.45, 3.55, 1.65, 1.05 },
		}) do
			grupo.adicionar("LilaCascoPlaca", Vector3.new(0.36, dados[4], dados[4]),
				base + Vector3.new(dados[1], dados[2], dados[3]), cascoClaro,
				Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		end
		-- Pescoco e cabeca bem na frente do casco
		grupo.adicionar("LilaPescoco", Vector3.new(1.5, 1.35, 1.35),
			base + Vector3.new(0, 1.75, -2.75), verde,
			Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		grupo.adicionar("LilaCabeca", Vector3.new(2.15, 2.15, 2.15),
			base + Vector3.new(0, 2.15, -3.85), verdeClaro, Enum.PartType.Ball)
		-- Focinho claro, olhos com brilho, bochechas e sorrisinho
		grupo.adicionar("LilaFocinho", Vector3.new(0.55, 1.35, 1.35),
			base + Vector3.new(0, 1.85, -4.78), creme,
			Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		for _, lado in ipairs({ -1, 1 }) do
			grupo.adicionar("LilaOlho", Vector3.new(0.46, 0.46, 0.46),
				base + Vector3.new(lado * 0.68, 2.55, -4.72), Color3.fromRGB(35, 40, 32), Enum.PartType.Ball)
			grupo.adicionar("LilaOlhoBrilho", Vector3.new(0.17, 0.17, 0.17),
				base + Vector3.new(lado * 0.56, 2.72, -4.92), Color3.new(1, 1, 1), Enum.PartType.Ball)
			grupo.adicionar("LilaBochecha", Vector3.new(0.3, 0.62, 0.62),
				base + Vector3.new(lado * 1.02, 2.0, -4.45), Color3.fromRGB(255, 175, 185),
				Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		end
		grupo.adicionar("LilaSorriso", Vector3.new(0.62, 0.16, 0.2),
			base + Vector3.new(0, 1.72, -5.08), Color3.fromRGB(90, 70, 55))
		-- Quatro patinhas com pezinhos e dedinhos
		for _, lado in ipairs({ -1, 1 }) do
			for _, frente in ipairs({ true, false }) do
				local dz = frente and -2.05 or 2.25
				local perna = grupo.adicionar(frente and "LilaPataFrente" or "LilaPataTras",
					Vector3.new(1.05, 1.15, 1.15), base + Vector3.new(lado * 1.95, 0.62, dz), verde,
					Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
				local pe = grupo.adicionar("LilaPe", Vector3.new(0.45, 1.45, 1.45),
					base + Vector3.new(lado * 2.0, 0.24, dz - 0.35), verdeClaro,
					Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
				local pecasPata = { perna, pe }
				for dedo = -1, 1 do
					local dedinho = grupo.adicionar("LilaDedinho", Vector3.new(0.34, 0.34, 0.34),
						base + Vector3.new(lado * 2.0 + dedo * 0.42, 0.3, dz - 1.05), creme, Enum.PartType.Ball)
					table.insert(pecasPata, dedinho)
				end
				if frente then
					for _, peca in ipairs(pecasPata) do
						peca.pivo = Vector3.new(lado * 1.95, 1.1, dz)
						table.insert(patasFrenteLila, peca)
					end
				end
			end
		end
		-- Rabinho apontando para tras e para baixo
		grupo.adicionar("LilaRabinho", Vector3.new(0.75, 0.75, 0.75),
			base + Vector3.new(0, 1.25, 3.35), verde, Enum.PartType.Ball)
		grupo.adicionar("LilaRabinhoPonta", Vector3.new(0.48, 0.48, 0.48),
			base + Vector3.new(0, 0.95, 3.85), verdeClaro, Enum.PartType.Ball)
		-- Folha larga com tres furos, carregada na frente: discos
		-- planos de frente sobrepostos formando a folha oval
		local folha = {}
		local centroFolha = Vector3.new(0, 3.35, -5.15)
		local function pecaFolha(nome, tamanho, desloc, cor, forma, giro)
			local entrada = grupo.adicionar(nome, tamanho, base + centroFolha + desloc, cor, forma, giro)
			entrada.pivo = Vector3.new(0, 1.1, -3.6)
			table.insert(folha, entrada)
			return entrada
		end
		local corFolha = Color3.fromRGB(86, 196, 104)
		for _, dados in ipairs({
			{ 0, 0, 4.6 }, { -1.9, 0.55, 3.4 }, { 1.9, 0.75, 3.3 },
			{ -1.2, -1.35, 3.2 }, { 1.35, -1.2, 3.1 }, { 3.15, 1.75, 2.2 },
		}) do
			pecaFolha("FolhaFuradaLila", Vector3.new(0.38, dados[3], dados[3]),
				Vector3.new(dados[1], dados[2], 0), corFolha,
				Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		end
		pecaFolha("FolhaFuradaCaule", Vector3.new(0.42, 3.0, 0.42), Vector3.new(-2.7, -2.5, 0.25),
			Color3.fromRGB(58, 148, 76), nil, Vector3.new(0, 0, 38))
		pecaFolha("FolhaFuradaVeio", Vector3.new(6.2, 0.3, 0.2), Vector3.new(0.3, 0.3, -0.28),
			Color3.fromRGB(58, 148, 76), nil, Vector3.new(0, 0, 24))
		for _, dados in ipairs({ { -1.55, 1.05 }, { 0.15, -0.85 }, { 1.8, 0.9 } }) do
			-- Furo: anel claro com o meio escuro, bem visivel
			pecaFolha("FolhaFuradaAnel", Vector3.new(0.3, 1.35, 1.35), Vector3.new(dados[1], dados[2], -0.3),
				Color3.fromRGB(196, 240, 180), Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
			pecaFolha("FolhaFuradaFuro", Vector3.new(0.34, 0.95, 0.95), Vector3.new(dados[1], dados[2], -0.36),
				Color3.fromRGB(44, 92, 58), Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		end
		rotuloNpcBaile(casco.parte, "lilaOi", 5.6)
		grupo.aplicar()
		return grupo, { folha = folha, patasFrente = patasFrenteLila }
	end
	local function criarPatinhoBaile(base, comRotulo)
		local grupo = novoGrupoBaile(base)
		local amarelo = Color3.fromRGB(255, 216, 84)
		local amareloClaro = Color3.fromRGB(255, 236, 150)
		local laranja = Color3.fromRGB(248, 150, 60)
		-- Esferas de diametro uniforme + discos (Ball achatada some)
		local corpo = grupo.adicionar("PatinhoCorpo", Vector3.new(2.6, 2.6, 2.6), base + Vector3.new(0, 1.3, 0.25), amarelo, Enum.PartType.Ball)
		grupo.adicionar("PatinhoCorpoTras", Vector3.new(2.15, 2.15, 2.15), base + Vector3.new(0, 1.45, 1.25), amarelo, Enum.PartType.Ball)
		grupo.adicionar("PatinhoBarriga", Vector3.new(0.5, 1.9, 1.9), base + Vector3.new(0, 1.1, -1.15), amareloClaro,
			Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
		grupo.adicionar("PatinhoCabeca", Vector3.new(1.95, 1.95, 1.95), base + Vector3.new(0, 2.95, -0.85), amarelo, Enum.PartType.Ball)
		-- Bico chato: dois discos horizontais sobrepostos
		grupo.adicionar("PatinhoBico", Vector3.new(0.45, 1.45, 1.45), base + Vector3.new(0, 2.68, -1.95),
			laranja, Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		grupo.adicionar("PatinhoBicoPonta", Vector3.new(0.4, 1.1, 1.1), base + Vector3.new(0, 2.62, -2.55),
			laranja, Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		grupo.adicionar("PatinhoTopete", Vector3.new(0.55, 0.55, 0.55), base + Vector3.new(0, 4.05, -0.8),
			amareloClaro, Enum.PartType.Ball)
		grupo.adicionar("PatinhoTopetePonta", Vector3.new(0.4, 0.4, 0.4), base + Vector3.new(0.18, 4.38, -0.72),
			amareloClaro, Enum.PartType.Ball)
		local asas = {}
		for _, lado in ipairs({ -1, 1 }) do
			grupo.adicionar("PatinhoOlho", Vector3.new(0.4, 0.4, 0.4),
				base + Vector3.new(lado * 0.7, 3.22, -1.62), Color3.fromRGB(40, 34, 28), Enum.PartType.Ball)
			grupo.adicionar("PatinhoOlhoBrilho", Vector3.new(0.15, 0.15, 0.15),
				base + Vector3.new(lado * 0.58, 3.36, -1.8), Color3.new(1, 1, 1), Enum.PartType.Ball)
			grupo.adicionar("PatinhoBochecha", Vector3.new(0.28, 0.58, 0.58),
				base + Vector3.new(lado * 0.95, 2.82, -1.5), Color3.fromRGB(255, 180, 160),
				Enum.PartType.Cylinder, Vector3.new(0, 90, 0))
			-- Asinha: disco lateral (cilindro com eixo em X)
			local asa = grupo.adicionar("PatinhoAsa", Vector3.new(0.5, 2.0, 2.0),
				base + Vector3.new(lado * 1.3, 1.5, 0.45), amareloClaro,
				Enum.PartType.Cylinder, Vector3.new(0, 0, lado * 12))
			asa.pivo = Vector3.new(lado * 1.05, 2.1, 0.3)
			table.insert(asas, asa)
			grupo.adicionar("PatinhoPe", Vector3.new(0.34, 1.15, 1.15),
				base + Vector3.new(lado * 0.62, 0.18, -0.85), laranja,
				Enum.PartType.Cylinder, Vector3.new(0, 0, 90))
		end
		local rabo = grupo.adicionar("PatinhoRabo", Vector3.new(1.15, 1.15, 1.15), base + Vector3.new(0, 2.05, 1.95),
			amareloClaro, Enum.PartType.Ball)
		rabo.pivo = Vector3.new(0, 1.45, 1.35)
		if comRotulo then
			rotuloNpcBaile(corpo.parte, "patinhosOi", 4.4, 150)
		end
		grupo.aplicar()
		return grupo, { asas = asas, rabo = rabo }
	end

	-- Posicoes iniciais da historia ------------------------------------
	local NINA_CASA_BAILE = Vector3.new(-30, 0, -30)
	local TEO_CASA_BAILE = Vector3.new(-19, 0, -25)
	local BIA_CASA_BAILE = Vector3.new(32.5, 9.7, 52)
	local LANTERNA_CASA_BAILE = Vector3.new(25, 5.2, 52)
	local LANTERNA_PENDURADA = Vector3.new(0, 5, 52)
	local LILA_CASA_BAILE = Vector3.new(62, 0, 4)
	local PATINHOS_CASA = { Vector3.new(-52, 0.35, -6), Vector3.new(-43, 0.35, -17) }
	local nina, ninaPecas = criarNinaBaile(NINA_CASA_BAILE)
	local teo, teoPecas = criarTeoBaile(TEO_CASA_BAILE)
	local bia, biaPecas = criarBiaBaile(BIA_CASA_BAILE)
	bia.yaw = -55
	bia.aplicar()
	local lanterna, luzLanterna, chamaLanterna = criarLanternaBaile(LANTERNA_CASA_BAILE)
	local lila, lilaPecas = criarLilaBaile(LILA_CASA_BAILE)
	lila.yaw = 70
	lila.aplicar()
	local patinhos, patinhosPecas = {}, {}
	for i, pos in ipairs(PATINHOS_CASA) do
		local patinho, pecas = criarPatinhoBaile(pos, i == 1)
		patinho.yaw = -35 + i * 28
		patinho.aplicar()
		table.insert(patinhos, patinho)
		table.insert(patinhosPecas, pecas)
	end
	local brilhoBaile = criarEmissorBaile(lanterna.entradas[1].parte, Color3.fromRGB(255, 220, 130), 0.45)

	-- Rolinho de bandeirinhas no chao, junto da Nina (item do Ato 1)
	local roloBandeirinhas = {}
	do
		local coresRolo = {
			Color3.fromRGB(255, 120, 150), Color3.fromRGB(255, 205, 80),
			Color3.fromRGB(110, 205, 255), Color3.fromRGB(140, 230, 150),
		}
		for i = 1, 4 do
			local bandeira = parte("RoloBandeirinhas", Vector3.new(3.4, 0.55, 2.6),
				Vector3.new(-25 + (i % 2) * 0.7, 0.35 + i * 0.5, -33.5), coresRolo[i],
				nil, nil)
			bandeira.CFrame = CFrame.new(bandeira.Position) * CFrame.Angles(0, math.rad(i * 16 - 30), 0)
			bandeira.CanCollide = false
			table.insert(roloBandeirinhas, bandeira)
		end
		local ancora = parte("RoloBandeirinhasAncora", Vector3.new(1, 1, 1), Vector3.new(-25, 3.6, -33.5),
			Color3.fromRGB(255, 220, 120))
		ancora.CanCollide = false
		ancora.Transparency = 1
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.new(0, 150, 0, 32)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 55
		bb.Enabled = false
		bb.Parent = ancora
		local rotulo = Instance.new("TextLabel")
		rotulo.Size = UDim2.fromScale(1, 1)
		rotulo.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		rotulo.BackgroundTransparency = 0.2
		rotulo.Font = Enum.Font.FredokaOne
		rotulo.TextScaled = true
		rotulo.TextColor3 = Color3.new(1, 1, 1)
		rotulo.TextStrokeTransparency = 0
		registrarTexto(rotulo, "nomeBandeirinhas")
		rotulo.Parent = bb
		roloBandeirinhas.rotulo = bb
	end
	local function mostrarRoloBandeirinhas(mostrar)
		for _, p in ipairs(roloBandeirinhas) do
			p.Transparency = mostrar and 0 or 1
		end
		roloBandeirinhas.rotulo.Enabled = mostrar
	end
	mostrarRoloBandeirinhas(false)

	-- Guias de acao menores, um por parada, rotulo troca por etapa ----
	local function criarGuiaBaile(nome, posicao, cor, chaveInicial)
		local anel = parte("Anel" .. nome, Vector3.new(0.5, 7.7, 7.7), posicao + Vector3.new(0, 0.25, 0),
			Color3.fromRGB(255, 215, 60), Enum.PartType.Cylinder)
		anel.CFrame = CFrame.new(anel.Position) * CFrame.Angles(0, 0, math.rad(90))
		anel.CanCollide = false
		local disco = parte("Guia" .. nome, Vector3.new(1, 6, 6), posicao + Vector3.new(0, 0.55, 0),
			cor, Enum.PartType.Cylinder)
		disco.CFrame = CFrame.new(disco.Position) * CFrame.Angles(0, 0, math.rad(90))
		disco.CanCollide = false
		local luz = Instance.new("PointLight")
		luz.Color = cor
		luz.Brightness = 1.4
		luz.Range = 15
		luz.Enabled = false
		luz.Parent = disco
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.new(0, 150, 0, 32)
		bb.StudsOffset = Vector3.new(0, 2.1, 0)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 55
		bb.Enabled = false
		bb.Parent = disco
		local texto = Instance.new("TextLabel")
		texto.Size = UDim2.fromScale(1, 1)
		texto.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		texto.BackgroundTransparency = 0.2
		texto.Font = Enum.Font.FredokaOne
		texto.TextScaled = true
		texto.TextColor3 = Color3.new(1, 1, 1)
		texto.TextStrokeTransparency = 0
		local entrada = { rotulo = texto, chave = chaveInicial }
		texto.Text = TEXTOS[idiomaMundo][chaveInicial]
		table.insert(textosDinamicos, entrada)
		texto.Parent = bb
		return { disco = disco, anel = anel, bb = bb, luz = luz, entrada = entrada }
	end
	local function definirGuiaBaile(guia, chave)
		guia.entrada.chave = chave
		guia.entrada.rotulo.Text = TEXTOS[idiomaMundo][chave]
	end
	-- Botao de comecar junto da Nina na margem da lagoa (nao no spawn)
	local guiaPreparoBaile = criarGuiaBaile("PreparoBaile", Vector3.new(-34, 0, -48), Color3.fromRGB(110, 215, 110), "baileComecarBtn")
	local guiaClareiraBaile = criarGuiaBaile("ClareiraBaile", Vector3.new(34, 0, 36), Color3.fromRGB(255, 205, 90), "baileLanternaBtn")
	local guiaLamaBaile = criarGuiaBaile("LamaBaile", Vector3.new(-16, 0, -36), Color3.fromRGB(255, 160, 100), "baileLamaBtn")
	local guiaPalcoBaile = criarGuiaBaile("PalcoBaile", Vector3.new(-24, 0, 52), Color3.fromRGB(150, 190, 255), "baileTamborDevagarBtn")
	-- Botao do tambor na margem leste da lagoa: e de la que os
	-- patinhos ouvem as batidas e vem assistir ao baile
	local guiaTamborBaile = criarGuiaBaile("TamborBaile", Vector3.new(-20, 0, -22), Color3.fromRGB(255, 130, 150), "baileBaterBtn")
	-- Fora do caminho de pedras (que passa a leste da pista) e da pista
	local guiaBandeirinhasBaile = criarGuiaBaile("BandeirinhasBaile", Vector3.new(-28, 0, 44), Color3.fromRGB(255, 170, 220), "baileBandeirinhasBtn")
	local guiaPatinhosBaile = criarGuiaBaile("PatinhosBaile", Vector3.new(-27, 0, -7), Color3.fromRGB(255, 225, 110), "bailePatinhosBtn")
	local guiaAsasBaile = criarGuiaBaile("AsasBaile", Vector3.new(26, 0, 64), Color3.fromRGB(170, 200, 255), "baileAsasBtn")
	local guiaPoseBaile = criarGuiaBaile("PoseBaile", Vector3.new(34, 0, 10), Color3.fromRGB(190, 150, 255), "bailePoseBtn")
	local guiasBaile = {
		guiaPreparoBaile, guiaBandeirinhasBaile, guiaClareiraBaile, guiaLamaBaile,
		guiaPalcoBaile, guiaTamborBaile, guiaPatinhosBaile, guiaAsasBaile, guiaPoseBaile,
	}

	deslocamentoAtual = Vector3.zero
	-- Portal de voltar junto a cerca esquerda, virado de frente para
	-- quem vem da area (arco girado 90 graus, como nas outras areas)
	criarPortal(OFFSET_BAILE + Vector3.new(-124, 0, -70), Color3.fromRGB(110, 130, 230), "voltar",
		Vector3.new(0, 3, -104), Vector3.new(0, 0, 1), "boasVindas", 90)

	-- Estado da aventura ------------------------------------------------
	-- fases: 0 espera, 1 bandeirinhas, 2 lanterna da Bia, 3 lama
	-- chof chof, 4 resgatar o Teo, 5 tambor devagar, 6 sombra da
	-- Nina, 7 orelhas, 8 Teo gigante, 9 baile de sombras + palco,
	-- 10 folha da Lila, 11 tres batidas no tambor, 12 patinhos,
	-- 13 danca em roda (tapetes), 14 asas da Bia, 15 pose final,
	-- 16 final
	local aventuraBaile = {
		fase = 0,
		geracao = 0,
		participantes = {},
		ocupado = false,
		batidas = 0,
		tapeteAtual = 1,
		ultimaBatida = 0,
	}
	local function guiaDaFaseBaile()
		if aventuraBaile.ocupado then
			return nil
		end
		local f = aventuraBaile.fase
		if f == 0 then
			return guiaPreparoBaile
		elseif f == 1 then
			return guiaBandeirinhasBaile
		elseif f == 2 then
			return guiaClareiraBaile
		elseif f == 3 or f == 4 then
			return guiaLamaBaile
		elseif f >= 5 and f <= 10 then
			return guiaPalcoBaile
		elseif f == 11 then
			return guiaTamborBaile
		elseif f == 12 then
			return guiaPatinhosBaile
		elseif f == 14 then
			return guiaAsasBaile
		elseif f == 15 then
			return guiaPoseBaile
		end
		return nil
	end
	local function atualizarGuiaBaile(t)
		local ativo = guiaDaFaseBaile()
		for _, guia in ipairs(guiasBaile) do
			local ligado = guia == ativo
			for _, peca in ipairs({ guia.disco, guia.anel }) do
				peca.Material = ligado and Enum.Material.Neon or Enum.Material.SmoothPlastic
				peca.Transparency = ligado and 0 or 0.62
			end
			guia.bb.Enabled = ligado
			guia.luz.Enabled = ligado
			if ligado then
				guia.luz.Brightness = 1.4 + math.sin(t * 3.4) * 0.55
				local pulso = 6 + math.sin(t * 3.2) * 0.35
				guia.disco.Size = Vector3.new(1, pulso, pulso)
			end
		end
		-- Tapete da roda da vez pulsa sozinho na danca (fase 13)
		for i, tapete in ipairs(tapetesRoda) do
			local ligado = aventuraBaile.fase == 13 and not aventuraBaile.ocupado
				and i == aventuraBaile.tapeteAtual
			tapete.disco.Material = ligado and Enum.Material.Neon or Enum.Material.SmoothPlastic
			tapete.disco.Transparency = ligado and 0 or 0.45
			tapete.anel.Transparency = ligado and 0 or 0.35
			tapete.bb.Enabled = ligado
			tapete.luz.Enabled = ligado
			if ligado then
				tapete.luz.Brightness = 2.3 + math.sin(t * 3.4) * 0.7
				local pulso = 5.6 + math.sin(t * 3.4) * 0.4
				tapete.disco.Size = Vector3.new(0.55, pulso, pulso)
			end
		end
	end
	local function hudBaile(jogador, texto)
		garantirProgresso(jogador).rotulo.Text = texto
	end
	local function hudTodosBaile(chave)
		for jogador in pairs(aventuraBaile.participantes) do
			hudBaile(jogador, T(jogador, chave))
		end
	end
	local function textoMissaoBaile(jogador)
		local f = aventuraBaile.fase
		if f == 11 then
			return string.format(T(jogador, "baileBaterMissao"), aventuraBaile.batidas)
		elseif f == 13 then
			local tapete = tapetesRoda[aventuraBaile.tapeteAtual]
			local cor = tapete and tapete.cor or Color3.fromRGB(255, 45, 140)
			local nota = string.format('<font color="rgb(%d,%d,%d)">🎵</font>',
				math.floor(cor.R * 255), math.floor(cor.G * 255), math.floor(cor.B * 255))
			return string.format(T(jogador, "baileRodaMissao"), nota, aventuraBaile.tapeteAtual - 1)
		end
		local chaves = {
			[0] = "baileMissao", [1] = "baileBandeirinhasMissao", [2] = "baileLanternaMissao",
			[3] = "baileLamaMissao", [4] = "baileResgateMissao", [5] = "baileTamborDevagarMissao",
			[6] = "baileSombraNinaMissao", [7] = "baileOrelhasMissao", [8] = "baileTeoGiganteMissao",
			[9] = "baileIdeiaMissao", [10] = "baileFolhaMissao", [12] = "bailePatinhosMissao",
			[14] = "baileAsasMissao", [15] = "bailePoseMissao", [16] = "baileVitoria",
		}
		return T(jogador, chaves[f] or "baileMissao")
	end
	local function hudMissaoBaile()
		for jogador in pairs(aventuraBaile.participantes) do
			hudBaile(jogador, textoMissaoBaile(jogador))
		end
	end
	local function respingosBaile(posicaoMundo, quantidade, cor)
		local Debris = game:GetService("Debris")
		for _ = 1, quantidade do
			local gota = parte("RespingoBaile", Vector3.new(0.5, 0.75, 0.5),
				posicaoMundo + Vector3.new(math.random(-4, 4), math.random(2, 6), math.random(-4, 4)),
				cor or Color3.fromRGB(140, 200, 250), Enum.PartType.Ball)
			gota.Anchored = false
			gota.CanCollide = false
			gota.AssemblyLinearVelocity = Vector3.new(0, -4, 0)
			Debris:AddItem(gota, 2.5)
		end
	end
	-- Notinhas musicais subindo do tambor a cada batida
	local function notasBaile(posicaoLocal, quantidade)
		local Debris = game:GetService("Debris")
		for i = 1, quantidade or 2 do
			local ancora = parte("NotaMusicalBaile", Vector3.new(0.6, 0.6, 0.6),
				OFFSET_BAILE + posicaoLocal + Vector3.new(math.random(-2, 2), 3.6, math.random(-1, 1)),
				Color3.fromRGB(255, 220, 120))
			ancora.CanCollide = false
			ancora.Transparency = 1
			local bb = Instance.new("BillboardGui")
			bb.Size = UDim2.new(0, 54, 0, 54)
			bb.AlwaysOnTop = true
			bb.MaxDistance = 70
			bb.Parent = ancora
			local rotulo = Instance.new("TextLabel")
			rotulo.Size = UDim2.fromScale(1, 1)
			rotulo.BackgroundTransparency = 1
			rotulo.Font = Enum.Font.FredokaOne
			rotulo.TextScaled = true
			rotulo.TextColor3 = Color3.fromRGB(255, 225, 140)
			rotulo.TextStrokeTransparency = 0.3
			rotulo.Text = i % 2 == 0 and "🎵" or "♪"
			rotulo.Parent = bb
			Debris:AddItem(ancora, 2.2)
			task.spawn(function()
				local t0 = os.clock()
				while ancora.Parent and os.clock() - t0 < 2.1 do
					ancora.Position += Vector3.new(math.sin(os.clock() * 4 + i) * 0.03, 0.055, 0)
					task.wait()
				end
			end)
		end
	end
	local function confetesBaile(posicaoLocal, quantidade)
		local Debris = game:GetService("Debris")
		for _ = 1, quantidade or 50 do
			local confete = parte("ConfeteBaile", Vector3.new(0.42, 0.42, 0.42),
				OFFSET_BAILE + posicaoLocal + Vector3.new(math.random(-9, 9), math.random(9, 17), math.random(-6, 6)),
				Color3.fromHSV(math.random(), 0.8, 1))
			confete.Anchored = false
			confete.CanCollide = false
			Debris:AddItem(confete, 4)
		end
	end

	-- Movimento suave de grupos (com pulinhos e arco de voo) ----------
	local function anguloCurtoBaile(diferenca)
		while diferenca > 180 do
			diferenca -= 360
		end
		while diferenca < -180 do
			diferenca += 360
		end
		return diferenca
	end
	-- Move varios grupos ao mesmo tempo: lista de { grupo, destino, yaw }
	local function moverVariosBaile(lista, duracao, geracao, opcoes)
		opcoes = opcoes or {}
		local inicios = {}
		for i, item in ipairs(lista) do
			inicios[i] = { pos = item[1].pos, yaw = item[1].yaw, pitch = item[1].pitch, roll = item[1].roll }
		end
		local t0 = os.clock()
		while true do
			if geracao ~= aventuraBaile.geracao then
				return false
			end
			local t = math.min(1, (os.clock() - t0) / duracao)
			local e = t * t * (3 - 2 * t)
			local pulo = 0
			if opcoes.pulo then
				pulo = math.abs(math.sin(t * math.pi * (opcoes.pulos or 3))) * opcoes.pulo
			end
			local arco = opcoes.arco and math.sin(t * math.pi) * opcoes.arco or 0
			for i, item in ipairs(lista) do
				local grupo, destino, yawDestino = item[1], item[2], item[3]
				grupo.pos = inicios[i].pos:Lerp(destino, e) + Vector3.new(0, pulo + arco, 0)
				if yawDestino then
					grupo.yaw = inicios[i].yaw + anguloCurtoBaile(yawDestino - inicios[i].yaw) * e
				end
				if opcoes.pitch then
					grupo.pitch = inicios[i].pitch + (opcoes.pitch - inicios[i].pitch) * e
				end
				if opcoes.roll then
					grupo.roll = inicios[i].roll + (opcoes.roll - inicios[i].roll) * e
				end
				grupo.aplicar()
			end
			if t >= 1 then
				break
			end
			task.wait()
		end
		return true
	end
	local function moverGrupoBaile(grupo, destino, yawDestino, duracao, geracao, opcoes)
		return moverVariosBaile({ { grupo, destino, yawDestino } }, duracao, geracao, opcoes)
	end
	local function esperarBaile(segundos, geracao)
		task.wait(segundos)
		return geracao == aventuraBaile.geracao
	end
	-- Gira pecas com pivo (orelhas, asas, pata, tambor, folha)
	local function girarPecasBaile(entradas, giroX, giroZ, grupo)
		for _, entrada in ipairs(entradas) do
			if giroX then
				entrada.giroX = giroX
			end
			if giroZ then
				entrada.giroZ = giroZ
			end
		end
		if grupo then
			grupo.aplicar()
		end
	end

	-- Reset para rejogar -------------------------------------------------
	local function resetarBaile()
		aventuraBaile.geracao += 1
		aventuraBaile.fase = 0
		aventuraBaile.ocupado = false
		aventuraBaile.batidas = 0
		aventuraBaile.tapeteAtual = 1
		nina.pos, nina.yaw, nina.pitch, nina.roll = NINA_CASA_BAILE, 0, 0, 0
		girarPecasBaile(ninaPecas.orelhas, 0, 0)
		girarPecasBaile(ninaPecas.patasFrente, 0, 0, nina)
		teo.pos, teo.yaw, teo.pitch, teo.roll = TEO_CASA_BAILE, 0, 0, 0
		girarPecasBaile(teoPecas.bracos, 0, 0)
		girarPecasBaile(teoPecas.tambor, 0, 0, teo)
		bia.pos, bia.yaw, bia.pitch, bia.roll = BIA_CASA_BAILE, -55, 0, 0
		girarPecasBaile(biaPecas.asas[-1], 0, 0)
		girarPecasBaile(biaPecas.asas[1], 0, 0, bia)
		lanterna.pos, lanterna.yaw, lanterna.pitch, lanterna.roll = LANTERNA_CASA_BAILE, 0, 0, 0
		lanterna.aplicar()
		luzLanterna.Enabled = false
		lila.pos, lila.yaw, lila.pitch, lila.roll = LILA_CASA_BAILE, 70, 0, 0
		girarPecasBaile(lilaPecas.folha, 0, nil, lila)
		girarPecasBaile(lilaPecas.patasFrente, nil, 0, lila)
		for i, patinho in ipairs(patinhos) do
			patinho.pos = PATINHOS_CASA[i]
			patinho.yaw = -35 + i * 28
			patinho.pitch, patinho.roll = 0, 0
			girarPecasBaile(patinhosPecas[i].asas, 0, 0, patinho)
		end
		mostrarBandeirinhas(false)
		mostrarRoloBandeirinhas(false)
		mostrarNoite(false)
		mostrarSombra(nil)
		mostrarPalco(0)
		mostrarFeixe(false)
		mostrarPegadasPatinhos(0)
		bbEstrelaBaile.Enabled = false
		mostrarEstrelaBaile(false)
		for _, vagalume in ipairs(vagalumes) do
			vagalume.parte.Transparency = 0.45
		end
		definirGuiaBaile(guiaPreparoBaile, "baileComecarBtn")
		definirGuiaBaile(guiaClareiraBaile, "baileLanternaBtn")
		definirGuiaBaile(guiaLamaBaile, "baileLamaBtn")
		definirGuiaBaile(guiaPalcoBaile, "baileTamborDevagarBtn")
		definirGuiaBaile(guiaTamborBaile, "baileBaterBtn")
		definirGuiaBaile(guiaBandeirinhasBaile, "baileBandeirinhasBtn")
		definirGuiaBaile(guiaPatinhosBaile, "bailePatinhosBtn")
		definirGuiaBaile(guiaAsasBaile, "baileAsasBtn")
		definirGuiaBaile(guiaPoseBaile, "bailePoseBtn")
	end

	-- Ato 1: preparar o baile -------------------------------------------
	local function iniciarBaile(jogador)
		aventuraBaile.participantes[jogador] = true
		if aventuraBaile.fase ~= 0 or aventuraBaile.ocupado then
			hudBaile(jogador, textoMissaoBaile(jogador))
			return
		end
		aventuraBaile.fase = 1
		aventuraBaile.ocupado = true
		aventuraBaile.geracao += 1
		local geracao = aventuraBaile.geracao
		print("[Baile] Ato 1 disparado para " .. jogador.Name)
		hudTodosBaile("baileIntro")
		task.spawn(function()
			-- Nina ensaia uma voltinha na margem, pata levantada
			girarPecasBaile({ ninaPecas.patasFrente[1] }, nil, -2.2, nina)
			moverGrupoBaile(nina, NINA_CASA_BAILE, 360, 1.8, geracao, { pulo = 0.55, pulos = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			nina.yaw = 0
			girarPecasBaile({ ninaPecas.patasFrente[1] }, nil, 0, nina)
			-- Teo chega pulando com o tambor de lata
			hudTodosBaile("baileTeoChegou")
			notasBaile(TEO_CASA_BAILE, 2)
			moverGrupoBaile(teo, TEO_CASA_BAILE + Vector3.new(0, 0, -3), 0, 1.2, geracao, { pulo = 1.1, pulos = 3 })
			if geracao ~= aventuraBaile.geracao then return end
			moverGrupoBaile(teo, TEO_CASA_BAILE, 0, 0.9, geracao, { pulo = 0.8, pulos = 2 })
			if not esperarBaile(1.2, geracao) then return end
			mostrarRoloBandeirinhas(true)
			definirGuiaBaile(guiaBandeirinhasBaile, "baileBandeirinhasBtn")
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function bandeirinhasBaile(jogador)
		if aventuraBaile.fase ~= 1 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		hudTodosBaile("baileBandeirinhasPendurando")
		task.spawn(function()
			mostrarRoloBandeirinhas(false)
			-- Nina estica o cordao do lado do salgueiro e o Teo
			-- amarra a outra ponta num galho baixo da figueira
			moverVariosBaile({
				{ nina, Vector3.new(-29, 0, 44), 180 },
				{ teo, Vector3.new(29, 0, 44), 180 },
			}, 3.2, geracao, { pulo = 0.45, pulos = 6 })
			if geracao ~= aventuraBaile.geracao then return end
			moverGrupoBaile(teo, Vector3.new(29, 2.6, 47), 180, 0.8, geracao, { pulo = 0.9, pulos = 1 })
			if geracao ~= aventuraBaile.geracao then return end
			for i, peca in ipairs(pecasBandeirinhas) do
				peca.Transparency = 0
				if i % 5 == 0 then
					task.wait(0.09)
					if geracao ~= aventuraBaile.geracao then return end
				end
			end
			brilhoBaile:Emit(30)
			hudTodosBaile("baileBandeirinhasProntas")
			if not esperarBaile(2.1, geracao) then return end
			moverVariosBaile({
				{ nina, Vector3.new(-13, 0, 36), 0 },
				{ teo, Vector3.new(13, 0, 36), 0 },
			}, 2.2, geracao, { pulo = 0.45, pulos = 4 })
			if geracao ~= aventuraBaile.geracao then return end
			aventuraBaile.fase = 2
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function lanternaBaile(jogador)
		if aventuraBaile.fase ~= 2 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		hudTodosBaile("baileBiaChegou")
		task.spawn(function()
			-- Bia voa com a lanterna grande e pendura bem baixinho
			-- no galho, de frente para a pedra lisa
			girarPecasBaile(biaPecas.asas[-1], nil, -1.5)
			girarPecasBaile(biaPecas.asas[1], nil, 1.5, bia)
			moverVariosBaile({
				{ bia, Vector3.new(6, 10.6, 47), -90 },
				{ lanterna, LANTERNA_PENDURADA + Vector3.new(2.5, 2.6, -5), 0 },
			}, 2.8, geracao, { arco = 3.2 })
			if geracao ~= aventuraBaile.geracao then return end
			moverGrupoBaile(lanterna, LANTERNA_PENDURADA, 0, 1.1, geracao)
			if geracao ~= aventuraBaile.geracao then return end
			luzLanterna.Enabled = true
			brilhoBaile:Emit(38)
			hudTodosBaile("baileEscureceu")
			-- Escureceu: lua crescente, estrelinhas e vagalumes
			mostrarNoite(true)
			for _, vagalume in ipairs(vagalumes) do
				vagalume.parte.Transparency = 0.12
			end
			moverGrupoBaile(bia, Vector3.new(28, 3, 42), -30, 2.2, geracao, { arco = 2.2 })
			if geracao ~= aventuraBaile.geracao then return end
			girarPecasBaile(biaPecas.asas[-1], nil, 0)
			girarPecasBaile(biaPecas.asas[1], nil, 0, bia)
			if not esperarBaile(1.8, geracao) then return end
			moverVariosBaile({
				{ nina, Vector3.new(-24, 0, -25), 0 },
				{ teo, Vector3.new(-15, 0, -24), 0 },
			}, 2.6, geracao, { pulo = 0.45, pulos = 5 })
			if geracao ~= aventuraBaile.geracao then return end
			aventuraBaile.fase = 3
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function lamaBaile(jogador)
		if aventuraBaile.fase ~= 3 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		task.spawn(function()
			-- Nina da uma voltinha, mas a lama faz "chof, chof!"
			moverGrupoBaile(nina, Vector3.new(-35, 0, -32), 0, 1.3, geracao, { pulo = 0.5, pulos = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			hudTodosBaile("baileChofChof")
			for volta = 1, 2 do
				moverGrupoBaile(nina, Vector3.new(-35, 0, -32), volta * 360, 1.15, geracao, { pulo = 0.4, pulos = 2 })
				if geracao ~= aventuraBaile.geracao then return end
				respingosBaile(OFFSET_BAILE + Vector3.new(-35, 1, -32), 16, Color3.fromRGB(146, 110, 74))
			end
			nina.yaw = 0
			nina.aplicar()
			moverGrupoBaile(nina, Vector3.new(-23, 0, -28), 0, 1.1, geracao, { pulo = 0.45, pulos = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			-- Teo tenta um salto e aterrissa com as patas atoladas
			hudTodosBaile("baileTeoAtolou")
			moverGrupoBaile(teo, Vector3.new(-30, 0, -32), 0, 1.5, geracao, { arco = 3.4 })
			if geracao ~= aventuraBaile.geracao then return end
			teo.pos = Vector3.new(-30, -0.85, -32)
			teo.roll = 9
			girarPecasBaile(teoPecas.tambor, nil, 0.62, teo)
			respingosBaile(OFFSET_BAILE + Vector3.new(-30, 1, -32), 24, Color3.fromRGB(122, 88, 58))
			if not esperarBaile(2.2, geracao) then return end
			aventuraBaile.fase = 4
			definirGuiaBaile(guiaLamaBaile, "bailePuxarTeoBtn")
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function resgateBaile(jogador)
		if aventuraBaile.fase ~= 4 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		hudTodosBaile("baileResgatando")
		task.spawn(function()
			-- Nina em terra firme segura as patas e puxa: ploft!
			moverGrupoBaile(nina, Vector3.new(-23.5, 0, -32), 90, 1.1, geracao, { pulo = 0.4, pulos = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			girarPecasBaile(ninaPecas.patasFrente, -1.15, nil, nina)
			if not esperarBaile(0.8, geracao) then return end
			moverVariosBaile({
				{ nina, Vector3.new(-17, 0, -32), 90 },
				{ teo, Vector3.new(-23, 0, -32), -90 },
			}, 1.15, geracao, { arco = 1.7 })
			if geracao ~= aventuraBaile.geracao then return end
			teo.roll = 0
			girarPecasBaile(teoPecas.tambor, nil, 0, teo)
			girarPecasBaile(ninaPecas.patasFrente, 0, nil, nina)
			respingosBaile(OFFSET_BAILE + Vector3.new(-23, 2, -32), 20, Color3.fromRGB(146, 110, 74))
			hudTodosBaile("baileTeoSaiu")
			if not esperarBaile(2, geracao) then return end
			moverVariosBaile({
				{ nina, Vector3.new(-16, 0, 52), 180 },
				{ teo, Vector3.new(-9, 1.55, 58), 180 },
			}, 3.4, geracao, { pulo = 0.45, pulos = 6 })
			if geracao ~= aventuraBaile.geracao then return end
			aventuraBaile.fase = 5
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end

	-- Ato 2: descobrir as sombras ----------------------------------------
	local function baterTamborBaile(geracao, devagar)
		-- Uma batida: tambor balanca, Teo pulinha e sobe a notinha
		girarPecasBaile(teoPecas.tambor, -0.38, nil, teo)
		notasBaile(teo.pos, 2)
		task.wait(devagar and 0.42 or 0.3)
		if geracao ~= aventuraBaile.geracao then return false end
		girarPecasBaile(teoPecas.tambor, 0.12, nil, teo)
		task.wait(devagar and 0.5 or 0.34)
		if geracao ~= aventuraBaile.geracao then return false end
		girarPecasBaile(teoPecas.tambor, 0, nil, teo)
		return true
	end
	local function tamborDevagarBaile(jogador)
		if aventuraBaile.fase ~= 5 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		print("[Baile] Ato 2 disparado para " .. jogador.Name)
		hudTodosBaile("baileTamborDevagar")
		task.spawn(function()
			-- Sentado na pedra seca, Teo bate no tambor bem devagar
			for _ = 1, 3 do
				if not baterTamborBaile(geracao, true) then return end
			end
			-- Ao som do tambor, folhas dancam na pedra lisa
			mostrarSombra("folhas")
			hudTodosBaile("baileFolhasDancando")
			if not esperarBaile(2.6, geracao) then return end
			aventuraBaile.fase = 6
			definirGuiaBaile(guiaPalcoBaile, "baileSombraNinaBtn")
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function sombraNinaBaile(jogador)
		if aventuraBaile.fase ~= 6 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		task.spawn(function()
			-- Nina passa diante da lanterna e a sombra cobre as folhas
			moverGrupoBaile(nina, Vector3.new(0, 0, 59), 180, 2.2, geracao, { pulo = 0.45, pulos = 4 })
			if geracao ~= aventuraBaile.geracao then return end
			girarPecasBaile({ ninaPecas.patasFrente[1] }, nil, -2.2, nina)
			mostrarSombra("nina")
			hudTodosBaile("baileSombraNina")
			if not esperarBaile(2.8, geracao) then return end
			aventuraBaile.fase = 7
			definirGuiaBaile(guiaPalcoBaile, "baileOrelhasBtn")
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function orelhasBaile(jogador)
		if aventuraBaile.fase ~= 7 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		hudTodosBaile("baileOrelhasMexendo")
		task.spawn(function()
			-- Nina mexe as orelhas e a sombra mexe as suas juntinho
			for i = 1, 4 do
				local inclinado = i % 2 == 1
				girarPecasBaile({ ninaPecas.orelhas[1] }, nil, inclinado and -0.85 or 0)
				girarPecasBaile({ ninaPecas.orelhas[2] }, nil, inclinado and 0.85 or 0, nina)
				for _, orelha in ipairs(sombraOrelhasRetas) do
					orelha.Transparency = inclinado and 1 or 0.1
				end
				for _, orelha in ipairs(sombraOrelhasInclinadas) do
					orelha.Transparency = inclinado and 0.1 or 1
				end
				if not esperarBaile(0.62, geracao) then return end
			end
			girarPecasBaile(ninaPecas.orelhas, nil, 0, nina)
			girarPecasBaile({ ninaPecas.patasFrente[1] }, nil, 0, nina)
			moverGrupoBaile(nina, Vector3.new(-13, 0, 60), 0, 1.6, geracao, { pulo = 0.45, pulos = 3 })
			if geracao ~= aventuraBaile.geracao then return end
			aventuraBaile.fase = 8
			definirGuiaBaile(guiaPalcoBaile, "baileTeoGiganteBtn")
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function teoGiganteBaile(jogador)
		if aventuraBaile.fase ~= 8 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		task.spawn(function()
			-- Teo pula diante da luz e vira um sapo gigante na pedra
			moverGrupoBaile(teo, Vector3.new(0, 0, 59), 180, 1.8, geracao, { pulo = 0.9, pulos = 3 })
			if geracao ~= aventuraBaile.geracao then return end
			girarPecasBaile({ teoPecas.bracos[1] }, nil, -2.3)
			girarPecasBaile({ teoPecas.bracos[2] }, nil, 2.3, teo)
			moverGrupoBaile(teo, Vector3.new(0, 0, 59), 180, 1.3, geracao, { arco = 3.6 })
			if geracao ~= aventuraBaile.geracao then return end
			mostrarSombra("teo")
			hudTodosBaile("baileTeoGigante")
			moverGrupoBaile(teo, Vector3.new(0, 0, 59), 180, 1.1, geracao, { pulo = 0.8, pulos = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			if not esperarBaile(1.8, geracao) then return end
			girarPecasBaile(teoPecas.bracos, nil, 0, teo)
			aventuraBaile.fase = 9
			definirGuiaBaile(guiaPalcoBaile, "baileIdeiaBtn")
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function ideiaBaile(jogador)
		if aventuraBaile.fase ~= 9 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		task.spawn(function()
			-- "Ja sei! Vamos fazer um baile de sombras!", disse a Nina
			moverGrupoBaile(nina, Vector3.new(-7, 0, 60), 0, 1.3, geracao, { pulo = 0.5, pulos = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			girarPecasBaile({ ninaPecas.patasFrente[2] }, -2.3, nil, nina)
			girarPecasBaile({ teoPecas.bracos[1] }, nil, -2.5)
			girarPecasBaile({ teoPecas.bracos[2] }, nil, 2.5, teo)
			hudTodosBaile("baileIdeia")
			if not esperarBaile(2.6, geracao) then return end
			girarPecasBaile({ ninaPecas.patasFrente[2] }, 0, nil, nina)
			girarPecasBaile(teoPecas.bracos, nil, 0, teo)
			-- Bia ajusta a lanterna para a parte lisa da pedra
			hudTodosBaile("baileBiaAjusta")
			moverGrupoBaile(bia, Vector3.new(4.5, 8.8, 47.5), -90, 2.2, geracao, { arco = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			lanterna.pitch = -7
			lanterna.aplicar()
			mostrarFeixe(true)
			brilhoBaile:Emit(30)
			if not esperarBaile(1.6, geracao) then return end
			moverGrupoBaile(bia, Vector3.new(28, 3, 42), -30, 2.2, geracao, { arco = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			-- Com um galho, Nina marca o palco num cantinho seco
			hudTodosBaile("baileMarcandoPalco")
			mostrarSombra(nil)
			local pontos = {}
			for i = 0, 6 do
				local a = math.pi + i / 6 * math.pi
				table.insert(pontos, Vector3.new(math.cos(a) * 12, 0, 70 + math.sin(a) * 12))
			end
			for i, ponto in ipairs(pontos) do
				moverGrupoBaile(nina, ponto, i < 4 and 90 or -90, 0.85, geracao, { pulo = 0.3, pulos = 2 })
				if geracao ~= aventuraBaile.geracao then return end
				mostrarPalco(math.floor(i / #pontos * #pecasPalco))
			end
			mostrarPalco(#pecasPalco)
			hudTodosBaile("bailePalcoPronto")
			if not esperarBaile(1.8, geracao) then return end
			-- Lila, a tartaruga, chega carregando a folha furada
			hudTodosBaile("baileLilaChegou")
			moverGrupoBaile(lila, Vector3.new(24, 0, 36), -65, 3.6, geracao, { pulo = 0.22, pulos = 7 })
			if geracao ~= aventuraBaile.geracao then return end
			moverGrupoBaile(lila, Vector3.new(0, 0, 44.5), 180, 3, geracao, { pulo = 0.22, pulos = 6 })
			if geracao ~= aventuraBaile.geracao then return end
			moverGrupoBaile(teo, Vector3.new(11, 0, 55), 180, 1.8, geracao, { pulo = 0.8, pulos = 3 })
			if geracao ~= aventuraBaile.geracao then return end
			aventuraBaile.fase = 10
			definirGuiaBaile(guiaPalcoBaile, "baileFolhaBtn")
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function folhaBaile(jogador)
		if aventuraBaile.fase ~= 10 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		task.spawn(function()
			-- Lila levanta a folha diante da lanterna e tres
			-- bolinhas de luz brilham na pedra, uma de cada vez
			girarPecasBaile(lilaPecas.folha, -0.72, nil, lila)
			mostrarSombra("folha")
			for _, bolinha in ipairs(bolinhasLuz) do
				bolinha.Transparency = 1
			end
			hudTodosBaile("baileFolhaLevantou")
			for _, bolinha in ipairs(bolinhasLuz) do
				if not esperarBaile(0.85, geracao) then return end
				bolinha.Transparency = 0
				brilhoBaile:Emit(14)
			end
			hudTodosBaile("baileBolinhas")
			if not esperarBaile(2.4, geracao) then return end
			-- Teo leva o tambor de lata para a margem da lagoa,
			-- ao lado do botao: as batidas chamam os patinhos
			moverGrupoBaile(teo, Vector3.new(-26, 0, -22), 0, 3, geracao, { pulo = 0.8, pulos = 6 })
			if geracao ~= aventuraBaile.geracao then return end
			aventuraBaile.fase = 11
			aventuraBaile.batidas = 0
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	-- Mini-game: pisar/pular no tapete do tambor 3 vezes, uma
	-- batida para cada bolinha de luz (debounce contra toque+pouso)
	local function baterNoTamborBaile(jogador)
		if aventuraBaile.fase ~= 11 or aventuraBaile.ocupado then return end
		local agora = os.clock()
		if agora - aventuraBaile.ultimaBatida < 0.85 then return end
		aventuraBaile.ultimaBatida = agora
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		aventuraBaile.batidas += 1
		local batida = aventuraBaile.batidas
		local geracao = aventuraBaile.geracao
		task.spawn(function()
			local bolinha = bolinhasLuz[batida]
			if bolinha then
				bolinha.Size = Vector3.new(5.2, 5.2, 0.4)
			end
			baterTamborBaile(geracao, false)
			if geracao ~= aventuraBaile.geracao then return end
			if bolinha then
				bolinha.Size = Vector3.new(3.6, 3.6, 0.36)
			end
			if batida < 3 then
				for participante in pairs(aventuraBaile.participantes) do
					hudBaile(participante, string.format(T(participante, "baileBatida"), batida))
				end
				aventuraBaile.ocupado = false
				task.delay(1.6, function()
					if geracao == aventuraBaile.geracao and aventuraBaile.fase == 11
						and not aventuraBaile.ocupado then
						hudMissaoBaile()
					end
				end)
			else
				hudTodosBaile("baileTresBatidas")
				if not esperarBaile(2.2, geracao) then return end
				aventuraBaile.fase = 12
				definirGuiaBaile(guiaPatinhosBaile, "bailePatinhosBtn")
				aventuraBaile.ocupado = false
				hudMissaoBaile()
			end
		end)
	end

	-- Ato 3: o baile ------------------------------------------------------
	local function patinhosBaile(jogador)
		if aventuraBaile.fase ~= 12 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		print("[Baile] Ato 3 disparado para " .. jogador.Name)
		task.spawn(function()
			-- Ao ouvir o tambor, dois patinhos vem assistir ao baile
			baterTamborBaile(geracao, false)
			if geracao ~= aventuraBaile.geracao then return end
			hudTodosBaile("bailePatinhosVindo")
			moverVariosBaile({
				{ patinhos[1], Vector3.new(-34, 0.35, -8), 80 },
				{ patinhos[2], Vector3.new(-36, 0.35, -16), 80 },
			}, 2.6, geracao, { pulo = 0.3, pulos = 4 })
			if geracao ~= aventuraBaile.geracao then return end
			-- Sobem pelo barranco seco, deixando pegadinhas atras
			moverVariosBaile({
				{ patinhos[1], Vector3.new(-16, 0, 0), 75 },
				{ patinhos[2], Vector3.new(-18, 0, -6), 75 },
			}, 2.8, geracao, { pulo = 0.42, pulos = 6 })
			if geracao ~= aventuraBaile.geracao then return end
			mostrarPegadasPatinhos(math.floor(#pegadasPatinhos / 2))
			moverVariosBaile({
				{ patinhos[1], Vector3.new(-5, 0, -5), 180 },
				{ patinhos[2], Vector3.new(9, 0, -5), 180 },
			}, 2.6, geracao, { pulo = 0.42, pulos = 6 })
			if geracao ~= aventuraBaile.geracao then return end
			mostrarPegadasPatinhos(#pegadasPatinhos)
			hudTodosBaile("bailePatinhosChegaram")
			if not esperarBaile(2, geracao) then return end
			-- Nina abre os bracos e o Teo salta por baixo deles:
			-- na pedra, os contornos se juntam num passo de danca
			moverVariosBaile({
				{ nina, Vector3.new(-5, 0, 60), 180 },
				{ teo, Vector3.new(6, 0, 60), -90 },
			}, 2.2, geracao, { pulo = 0.5, pulos = 4 })
			if geracao ~= aventuraBaile.geracao then return end
			girarPecasBaile({ ninaPecas.patasFrente[1] }, nil, -2.5)
			girarPecasBaile({ ninaPecas.patasFrente[2] }, nil, 2.5, nina)
			mostrarSombra("danca")
			hudTodosBaile("bailePassoDanca")
			moverGrupoBaile(teo, Vector3.new(-11, 0, 60), -90, 1.5, geracao, { arco = 2.6 })
			if geracao ~= aventuraBaile.geracao then return end
			girarPecasBaile(ninaPecas.patasFrente, nil, 0, nina)
			if not esperarBaile(1.8, geracao) then return end
			-- Todo mundo para a roda do baile na clareira
			mostrarSombra(nil)
			moverVariosBaile({
				{ nina, Vector3.new(-7, 0, 14), 55 },
				{ teo, Vector3.new(11, 0, 14), -55 },
				{ lila, Vector3.new(13, 0, 5), -75 },
				{ bia, Vector3.new(2, 4.2, 21), 0 },
			}, 3, geracao, { pulo = 0.45, pulos = 5 })
			if geracao ~= aventuraBaile.geracao then return end
			girarPecasBaile(lilaPecas.folha, 0, nil, lila)
			aventuraBaile.fase = 13
			aventuraBaile.tapeteAtual = 1
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	-- Danca em roda: tapetes guiados um de cada vez; a cada passo
	-- todo mundo danca e os patinhos balancam as caudas no ritmo
	local function passoRodaBaile(jogador, indice)
		if aventuraBaile.fase ~= 13 or aventuraBaile.ocupado
			or indice ~= aventuraBaile.tapeteAtual then
			return
		end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		task.spawn(function()
			notasBaile(Vector3.new(2, 0, 10), 3)
			for i, pecas in ipairs(patinhosPecas) do
				pecas.rabo.giroZ = i % 2 == 0 and 0.85 or -0.85
				patinhos[i].aplicar()
			end
			moverVariosBaile({
				{ nina, nina.pos, nina.yaw + 90 },
				{ teo, teo.pos, teo.yaw - 90 },
				{ patinhos[1], patinhos[1].pos, patinhos[1].yaw + 60 },
				{ patinhos[2], patinhos[2].pos, patinhos[2].yaw - 60 },
				{ lila, lila.pos, lila.yaw + 45 },
				{ bia, bia.pos, bia.yaw + 90 },
			}, 1.15, geracao, { pulo = 0.75, pulos = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			for i, pecas in ipairs(patinhosPecas) do
				pecas.rabo.giroZ = 0
				patinhos[i].aplicar()
			end
			if indice < 4 then
				aventuraBaile.tapeteAtual = indice + 1
				for participante in pairs(aventuraBaile.participantes) do
					hudBaile(participante, string.format(T(participante, "bailePassoRoda"), indice))
				end
				aventuraBaile.ocupado = false
				task.delay(1.5, function()
					if geracao == aventuraBaile.geracao and aventuraBaile.fase == 13
						and not aventuraBaile.ocupado then
						hudMissaoBaile()
					end
				end)
			else
				hudTodosBaile("baileRodaPronta")
				if not esperarBaile(2.2, geracao) then return end
				aventuraBaile.fase = 14
				definirGuiaBaile(guiaAsasBaile, "baileAsasBtn")
				aventuraBaile.ocupado = false
				hudMissaoBaile()
			end
		end)
	end
	local function asasBaile(jogador)
		if aventuraBaile.fase ~= 14 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		task.spawn(function()
			-- Bia passa diante da lanterna com as asas abertas e a
			-- sombra abraca a pedra de ponta a ponta
			girarPecasBaile(biaPecas.asas[-1], nil, -2.45)
			girarPecasBaile(biaPecas.asas[1], nil, 2.45, bia)
			moverGrupoBaile(bia, Vector3.new(0, 4.2, 59), 180, 2.6, geracao)
			if geracao ~= aventuraBaile.geracao then return end
			mostrarSombra("asas")
			hudTodosBaile("baileAsas")
			moverGrupoBaile(bia, Vector3.new(0, 5.2, 59), 180, 1.6, geracao, { pulo = 0.5, pulos = 2 })
			if geracao ~= aventuraBaile.geracao then return end
			if not esperarBaile(2.2, geracao) then return end
			aventuraBaile.fase = 15
			definirGuiaBaile(guiaPoseBaile, "bailePoseBtn")
			aventuraBaile.ocupado = false
			hudMissaoBaile()
		end)
	end
	local function poseFinalBaile(jogador)
		if aventuraBaile.fase ~= 15 or aventuraBaile.ocupado then return end
		aventuraBaile.participantes[jogador] = true
		aventuraBaile.ocupado = true
		local geracao = aventuraBaile.geracao
		task.spawn(function()
			-- Ultima batida: todos param, com uma pata no ar, como
			-- numa foto do grupo diante da pedra
			baterTamborBaile(geracao, false)
			if geracao ~= aventuraBaile.geracao then return end
			moverVariosBaile({
				{ nina, Vector3.new(-13, 0, 62), 0 },
				{ teo, Vector3.new(-6, 0, 62), 0 },
				{ bia, Vector3.new(0.5, 3.2, 63), 0 },
				{ lila, Vector3.new(8, 0, 62), 0 },
				{ patinhos[1], Vector3.new(13.5, 0, 62), 0 },
				{ patinhos[2], Vector3.new(17.5, 0, 62), 0 },
			}, 3, geracao, { pulo = 0.55, pulos = 5 })
			if geracao ~= aventuraBaile.geracao then return end
			girarPecasBaile({ ninaPecas.patasFrente[1] }, nil, -2.5, nina)
			girarPecasBaile({ teoPecas.bracos[2] }, nil, 2.6, teo)
			local pataAltaLila = {}
			for i = 6, 10 do table.insert(pataAltaLila, lilaPecas.patasFrente[i]) end
			girarPecasBaile(pataAltaLila, nil, 2.4, lila)
			girarPecasBaile(biaPecas.asas[-1], nil, -0.7)
			girarPecasBaile(biaPecas.asas[1], nil, 2.6, bia)
			for i, pecas in ipairs(patinhosPecas) do
				pecas.asas[2].giroZ = 2.5
				patinhos[i].aplicar()
			end
			mostrarSombra("pose")
			aventuraBaile.fase = 16
			hudTodosBaile("baileVitoria")
			bbEstrelaBaile.Enabled = true
			mostrarEstrelaBaile(true)
			confetesBaile(Vector3.new(0, 2, 60), 80)
			confetesBaile(ESTRELA_BAILE_POS, 70)
			for _, vagalume in ipairs(vagalumes) do
				vagalume.parte.Transparency = 0
			end
			for participante in pairs(aventuraBaile.participantes) do
				marcarAventuraConcluida(participante, "baile")
				local personagem = participante.Character
				if personagem then
					comemorar(personagem)
				end
			end
			if not esperarBaile(3.4, geracao) then return end
			hudTodosBaile("baileFinal")
			aventuraBaile.ocupado = false
			task.delay(11, function()
				if geracao == aventuraBaile.geracao and aventuraBaile.fase == 16 then
					resetarBaile()
					hudMissaoBaile()
				end
			end)
		end)
	end

	-- Ligacao dos botoes (toque + pulo em cima) e dos tapetes --------
	local function ligarGuiaBaile(guia, acao)
		local function aoTocar(toque)
			local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
			if jogador then
				acao(jogador)
			end
		end
		guia.disco.Touched:Connect(aoTocar)
		registrarBotaoPulo(guia.disco, 4, aoTocar)
	end
	ligarGuiaBaile(guiaPreparoBaile, function(jogador)
		local f = aventuraBaile.fase
		if f == 0 then
			iniciarBaile(jogador)
		else
			aventuraBaile.participantes[jogador] = true
			hudBaile(jogador, textoMissaoBaile(jogador))
		end
	end)
	ligarGuiaBaile(guiaBandeirinhasBaile, function(jogador)
		if aventuraBaile.fase == 1 then
			bandeirinhasBaile(jogador)
		else
			aventuraBaile.participantes[jogador] = true
			hudBaile(jogador, textoMissaoBaile(jogador))
		end
	end)
	ligarGuiaBaile(guiaClareiraBaile, function(jogador)
		if aventuraBaile.fase == 2 then
			lanternaBaile(jogador)
		else
			aventuraBaile.participantes[jogador] = true
			hudBaile(jogador, textoMissaoBaile(jogador))
		end
	end)
	ligarGuiaBaile(guiaLamaBaile, function(jogador)
		if aventuraBaile.fase == 3 then
			lamaBaile(jogador)
		elseif aventuraBaile.fase == 4 then
			resgateBaile(jogador)
		else
			aventuraBaile.participantes[jogador] = true
			hudBaile(jogador, textoMissaoBaile(jogador))
		end
	end)
	ligarGuiaBaile(guiaPalcoBaile, function(jogador)
		local f = aventuraBaile.fase
		if f == 5 then
			tamborDevagarBaile(jogador)
		elseif f == 6 then
			sombraNinaBaile(jogador)
		elseif f == 7 then
			orelhasBaile(jogador)
		elseif f == 8 then
			teoGiganteBaile(jogador)
		elseif f == 9 then
			ideiaBaile(jogador)
		elseif f == 10 then
			folhaBaile(jogador)
		else
			aventuraBaile.participantes[jogador] = true
			hudBaile(jogador, textoMissaoBaile(jogador))
		end
	end)
	ligarGuiaBaile(guiaTamborBaile, baterNoTamborBaile)
	ligarGuiaBaile(guiaPatinhosBaile, function(jogador)
		if aventuraBaile.fase == 12 then
			patinhosBaile(jogador)
		else
			aventuraBaile.participantes[jogador] = true
			hudBaile(jogador, textoMissaoBaile(jogador))
		end
	end)
	ligarGuiaBaile(guiaAsasBaile, function(jogador)
		if aventuraBaile.fase == 14 then
			asasBaile(jogador)
		else
			aventuraBaile.participantes[jogador] = true
			hudBaile(jogador, textoMissaoBaile(jogador))
		end
	end)
	ligarGuiaBaile(guiaPoseBaile, function(jogador)
		if aventuraBaile.fase == 15 then
			poseFinalBaile(jogador)
		else
			aventuraBaile.participantes[jogador] = true
			hudBaile(jogador, textoMissaoBaile(jogador))
		end
	end)
	for i, tapete in ipairs(tapetesRoda) do
		local function aoPisar(toque)
			local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
			if jogador then
				passoRodaBaile(jogador, i)
			end
		end
		tapete.disco.Touched:Connect(aoPisar)
		registrarBotaoPulo(tapete.disco, 3.6, aoPisar)
	end

	-- Animacao: guias pulsando, lanterna balancando de leve, chama
	-- tremulando, bolinha da vez pulsando, patinhos boiando na
	-- lagoa e vagalumes passeando pela clareira
	RunService.Heartbeat:Connect(function()
		local t = os.clock()
		atualizarGuiaBaile(t)
		animarSombrasBaile(t)
		if luzLanterna.Enabled then
			luzLanterna.Brightness = 1.3 + math.sin(t * 7.3) * 0.09 + math.sin(t * 13.1) * 0.04
			lanterna.roll = math.sin(t * 1.15) * 2.4
			lanterna.aplicar()
		end
		if aventuraBaile.fase == 11 and not aventuraBaile.ocupado then
			local bolinha = bolinhasLuz[aventuraBaile.batidas + 1]
			if bolinha then
				local pulso = 3.6 + math.sin(t * 4.2) * 0.55
				bolinha.Size = Vector3.new(0.36, pulso, pulso)
			end
		end
		if aventuraBaile.fase < 12 then
			for i, patinho in ipairs(patinhos) do
				patinho.pos = Vector3.new(PATINHOS_CASA[i].X,
					0.35 + math.sin(t * 1.7 + i * 2.1) * 0.16, PATINHOS_CASA[i].Z)
				patinho.roll = math.sin(t * 1.3 + i) * 3.2
				patinho.aplicar()
			end
		end
		for _, vagalume in ipairs(vagalumes) do
			vagalume.parte.Position = vagalume.base + Vector3.new(
				math.sin(t * 0.7 + vagalume.fase) * 2.6,
				math.sin(t * 1.15 + vagalume.fase * 1.7) * 0.85,
				math.cos(t * 0.55 + vagalume.fase) * 2.6)
		end
	end)
end

print("[Baile] area pronta: lagoa ao entardecer, salgueiro e figueira com bandeirinhas, Bia com lanterna, lama chof chof, pedra lisa com sombras, Lila e folha furada, tambor de lata e patinhos registrados")

-- Semente Viajante: area jogavel em 3 atos -------------------------------
-- Ato 1: botao COMECAR A VIAGEM; o vento vira a cestinha de folhas e a
-- semente rola para o riacho, boiando numa folha ate o galho da ponte.
-- Ato 2: esticar a pata da ponte (falta um pouquinho), pegar o graveto
-- comprido e puxar a folha ate a margem.
-- Ato 3: colina ensolarada: cavar (medidor de profundidade), plantar
-- e regar em 3 manhas (medidor azul); broto, planta alta, girassol
-- enorme e um jardim inteiro. Depois reseta.
do
	deslocamentoAtual = OFFSET_SEMENTE
	parte("ChaoSemente", Vector3.new(210, 1, 170), Vector3.new(0, -0.45, 10), Color3.fromRGB(140, 215, 130))
	placaComTexto(Vector3.new(0, 23, 78), Vector3.new(36, 7, 1), "semente",
		Color3.fromRGB(150, 105, 65), Color3.fromRGB(255, 248, 220))
	parte("PlacaSementePosteEsq", Vector3.new(1.2, 26, 1.2), Vector3.new(-15, 14, 78), corMadeiraEscura)
	parte("PlacaSementePosteDir", Vector3.new(1.2, 26, 1.2), Vector3.new(15, 14, 78), corMadeiraEscura)

	trechoCerca(-94, -62, 94, -62)
	trechoCerca(-94, -62, -94, 84)
	trechoCerca(94, -62, 94, 84)
	trechoCerca(-94, 84, 94, 84)
	arvore(-84, 72, 1.05)
	arvore(84, 73, 1)
	arvore(-86, -30, 0.95)
	arvore(86, -32, 1)
	arvore(-84, 18, 0.9)
	arvore(84, 20, 0.95)

	local chegada = parte("ChegadaSemente", Vector3.new(0.35, 9, 9), Vector3.new(0, 0.2, -50),
		Color3.fromRGB(240, 225, 180), Enum.PartType.Cylinder)
	chegada.CFrame = CFrame.new(chegada.Position) * CFrame.Angles(0, 0, math.rad(90))
	chegada.CanCollide = false

	-- Riacho curvo atravessando a area (margem de areia + agua azul)
	local function zRiacho(x)
		return 6 + math.sin(x / 20) * 4.5
	end
	for x = -90, 90, 5.5 do
		local margem = parte("RiachoMargem", Vector3.new(0.35, 17, 17), Vector3.new(x, 0.08, zRiacho(x)),
			Color3.fromRGB(238, 220, 175), Enum.PartType.Cylinder)
		margem.CFrame = CFrame.new(margem.Position) * CFrame.Angles(0, 0, math.rad(90))
		margem.CanCollide = false
	end
	for x = -90, 90, 5.5 do
		local agua = parte("RiachoAgua", Vector3.new(0.4, 13.5, 13.5), Vector3.new(x, 0.22, zRiacho(x)),
			Color3.fromRGB(95, 190, 245), Enum.PartType.Cylinder)
		agua.CFrame = CFrame.new(agua.Position) * CFrame.Angles(0, 0, math.rad(90))
		agua.CanCollide = false
		agua.Material = Enum.Material.Glass
		agua.Transparency = 0.18
	end
	-- Pedras lisas na margem (onde a Nina achou a semente) e tufos
	for _, pos in ipairs({ { -20, -3 }, { -12, -4.5 }, { 14, -2 }, { 58, 0 }, { -60, 2 }, { 74, -3 } }) do
		local pedra = parte("PedraRiacho", Vector3.new(3.4, 1.6, 2.8), Vector3.new(pos[1], 0.6, pos[2]),
			Color3.fromRGB(175, 175, 180), Enum.PartType.Ball)
		pedra.CanCollide = false
	end
	for i = 1, 18 do
		local x = -78 + (i * 53) % 156
		local z = (i % 2 == 0) and -10 or 20
		for j = 0, 2 do
			local folhaCapim = parte("TufoCapim", Vector3.new(0.35, 2.4, 0.9),
				Vector3.new(x + (j - 1) * 0.7, 1.1, z), Color3.fromRGB(70, 175, 85))
			folhaCapim.CFrame = CFrame.new(folhaCapim.Position)
				* CFrame.Angles(0, j * 1.1, math.rad((j - 1) * 16))
			folhaCapim.CanCollide = false
		end
	end

	-- Ponte baixa de madeira sobre o riacho (x=30)
	do
		for i = 0, 7 do
			local z = -4 + i * 2.6
			local arco = math.sin(i / 7 * math.pi) * 1.6
			parte("PonteTabua", Vector3.new(7.5, 0.55, 2.45), Vector3.new(30, 1 + arco, z), corMadeira)
		end
		for _, lado in ipairs({ -1, 1 }) do
			for i = 0, 3 do
				local z = -3 + i * 5.6
				local arco = math.sin((z + 4) / 18.2 * math.pi) * 1.6
				parte("PontePoste", Vector3.new(0.55, 3.4, 0.55),
					Vector3.new(30 + lado * 3.5, 2.4 + arco, z), corMadeiraEscura)
			end
			local corrimao = parte("PonteCorrimao", Vector3.new(0.5, 0.5, 19),
				Vector3.new(30 + lado * 3.5, 4.6, 5.1), corMadeiraEscura)
			corrimao.CanCollide = false
		end
	end
	-- Galho curvo saindo da agua perto da ponte (a folha fica presa nele)
	do
		local pontos = { { 40, 0.2, 11 }, { 39.4, 1.6, 10.4 }, { 38.4, 2.9, 9.6 }, { 37.2, 3.8, 8.8 } }
		for i = 1, #pontos - 1 do
			local a = Vector3.new(pontos[i][1], pontos[i][2], pontos[i][3])
			local b = Vector3.new(pontos[i + 1][1], pontos[i + 1][2], pontos[i + 1][3])
			local meio = (a + b) / 2
			local seg = parte("GalhoRiacho", Vector3.new(0.85, 0.85, (b - a).Magnitude + 0.5), meio,
				Color3.fromRGB(110, 78, 50))
			seg.CFrame = CFrame.lookAt(meio + deslocamentoAtual, b + deslocamentoAtual)
			seg.CanCollide = false
		end
		for _, pos in ipairs({ { 37, 4.3, 8.6 }, { 38.2, 3.6, 9.8 } }) do
			local folhaGalho = parte("FolhaGalho", Vector3.new(1.8, 0.5, 1.4),
				Vector3.new(pos[1], pos[2], pos[3]), Color3.fromRGB(85, 190, 95), Enum.PartType.Ball)
			folhaGalho.CanCollide = false
		end
	end

	-- Colina ensolarada ao fundo + sol grande entre duas nuvens
	do
		local colina = parte("Colina", Vector3.new(110, 19, 44), Vector3.new(0, -1.5, 66),
			Color3.fromRGB(105, 200, 105), Enum.PartType.Ball)
		colina.CanCollide = false
		local colina2 = parte("ColinaTopo", Vector3.new(74, 14, 34), Vector3.new(0, 0.5, 68),
			Color3.fromRGB(125, 215, 120), Enum.PartType.Ball)
		colina2.CanCollide = false
	end
	local solPecas = {}
	do
		local sol = parte("SolColina", Vector3.new(11, 11, 2.4), Vector3.new(-60, 37, 76),
			Color3.fromRGB(255, 215, 70), Enum.PartType.Ball)
		sol.CanCollide = false
		sol.Material = Enum.Material.Neon
		table.insert(solPecas, sol)
		for i = 0, 7 do
			local a = i / 8 * math.pi * 2
			local raio = parte("SolRaio", Vector3.new(1.1, 3.6, 1.1),
				Vector3.new(-60 + math.cos(a) * 7.6, 37 + math.sin(a) * 7.6, 76),
				Color3.fromRGB(255, 190, 60))
			raio.CFrame = CFrame.new(raio.Position) * CFrame.Angles(0, 0, a - math.pi / 2)
			raio.CanCollide = false
			raio.Material = Enum.Material.Neon
			table.insert(solPecas, raio)
		end
		for _, lado in ipairs({ -1, 1 }) do
			for _, desloc in ipairs({ { 0, 0, 0 }, { 3.4, -0.8, 0 }, { -3.4, -0.8, 0 } }) do
				local nuvem = parte("NuvemColina", Vector3.new(7.5, 4.2, 3.4),
					Vector3.new(-60 + lado * 17 + desloc[1], 38 + desloc[2], 76),
					Color3.new(1, 1, 1), Enum.PartType.Ball)
				nuvem.CanCollide = false
			end
		end
	end

	-- Nina e Teo da area, de frente para quem chega
	local function npcSemente(base, ehNina)
		if ehNina then
			local marrom = Color3.fromRGB(150, 105, 70)
			local claro = Color3.fromRGB(190, 145, 100)
			pecaNpc("NinaSementeCorpo", Vector3.new(3.4, 2.6, 4.2), base + Vector3.new(0, 1.7, 0), marrom, Enum.PartType.Ball)
			pecaNpc("NinaSementeCabeca", Vector3.new(2.4, 2.1, 2.2), base + Vector3.new(0, 3.3, -1.4), marrom, Enum.PartType.Ball)
			pecaNpc("NinaSementeFocinho", Vector3.new(1.7, 1.2, 1.4), base + Vector3.new(0, 2.9, -2.7), claro, Enum.PartType.Ball)
			for _, lado in ipairs({ -1, 1 }) do
				pecaNpc("NinaSementeOrelha", Vector3.new(0.7, 0.7, 0.35), base + Vector3.new(lado * 0.95, 4.35, -1.2), claro, Enum.PartType.Ball)
				pecaNpc("NinaSementeOlho", Vector3.new(0.42, 0.42, 0.42), base + Vector3.new(lado * 0.75, 3.7, -2.35), Color3.fromRGB(35, 25, 20), Enum.PartType.Ball)
				pecaNpc("NinaSementePata", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, -1.3), claro)
				pecaNpc("NinaSementePataTras", Vector3.new(0.85, 1.1, 0.85), base + Vector3.new(lado * 1.15, 0.55, 1.4), claro)
			end
		else
			local verde = Color3.fromRGB(85, 190, 95)
			local claro = Color3.fromRGB(215, 245, 190)
			pecaNpc("TeoSementeCorpo", Vector3.new(3, 2.7, 2.8), base + Vector3.new(0, 1.6, 0), verde, Enum.PartType.Ball)
			pecaNpc("TeoSementeBarriga", Vector3.new(2, 2, 1.2), base + Vector3.new(0, 1.35, -1.15), claro, Enum.PartType.Ball)
			for _, lado in ipairs({ -1, 1 }) do
				pecaNpc("TeoSementeOlhoBase", Vector3.new(0.95, 0.95, 0.95), base + Vector3.new(lado * 0.8, 3.15, -0.7), verde, Enum.PartType.Ball)
				pecaNpc("TeoSementeOlho", Vector3.new(0.72, 0.72, 0.72), base + Vector3.new(lado * 0.8, 3.3, -1.05), Color3.new(1, 1, 1), Enum.PartType.Ball)
				pecaNpc("TeoSementePupila", Vector3.new(0.36, 0.36, 0.36), base + Vector3.new(lado * 0.8, 3.35, -1.42), Color3.fromRGB(30, 30, 40), Enum.PartType.Ball)
				pecaNpc("TeoSementePerna", Vector3.new(1.5, 0.8, 2.2), base + Vector3.new(lado * 1.7, 0.4, 0.5), verde, Enum.PartType.Ball)
			end
		end
	end
	npcSemente(Vector3.new(-21, 0, -24), true)
	npcSemente(Vector3.new(21, 0, -24), false)

	-- Cestinha de folhas grandes ao lado da Nina (o vento vira ela)
	local cestaCentro = Vector3.new(-14, 1.1, -20)
	local cestaPecas = {} -- { parte, cfRelativo }
	do
		local verdeFolha = Color3.fromRGB(85, 185, 95)
		local verdeEscuro = Color3.fromRGB(60, 155, 75)
		local function pecaCesta(nome, tamanho, desloc, cor, inclinacao)
			local p = parte(nome, tamanho, cestaCentro + desloc, cor)
			p.CFrame = CFrame.new(p.Position) * CFrame.Angles(0, 0, math.rad(inclinacao or 0))
			p.CanCollide = false
			table.insert(cestaPecas, { parte = p, cf = p.CFrame })
			return p
		end
		pecaCesta("CestaFundo", Vector3.new(4.6, 0.5, 3.8), Vector3.new(0, -0.8, 0), verdeEscuro)
		pecaCesta("CestaFrente", Vector3.new(4.6, 2.2, 0.45), Vector3.new(0, 0.2, -1.85), verdeFolha)
		pecaCesta("CestaTras", Vector3.new(4.6, 2.2, 0.45), Vector3.new(0, 0.2, 1.85), verdeFolha)
		pecaCesta("CestaLadoEsq", Vector3.new(0.45, 2.2, 3.8), Vector3.new(-2.25, 0.2, 0), verdeEscuro, 10)
		pecaCesta("CestaLadoDir", Vector3.new(0.45, 2.2, 3.8), Vector3.new(2.25, 0.2, 0), verdeEscuro, -10)
		-- Folhas grandes decorando a borda
		for i = 0, 4 do
			local x = -2 + i
			local folha = pecaCesta("CestaFolha", Vector3.new(1.1, 2.4, 0.3),
				Vector3.new(x, 1.6, -1.95), verdeFolha, (i - 2) * 9)
			folha.Shape = Enum.PartType.Ball
		end
		-- Alca de cipó em arco
		for i = 0, 6 do
			local a = math.pi * (i / 6)
			pecaCesta("CestaAlca", Vector3.new(0.45, 0.45, 0.45),
				Vector3.new(math.cos(a) * 2.4, 1.2 + math.sin(a) * 2.2, 0), corMadeiraEscura)
		end
	end
	local function virarCesta(graus)
		local centroMundo = cestaCentro + OFFSET_SEMENTE
		for _, item in ipairs(cestaPecas) do
			item.parte.CFrame = CFrame.new(centroMundo)
				* CFrame.Angles(0, 0, math.rad(graus))
				* (CFrame.new(-centroMundo) * item.cf)
		end
	end

	-- Semente de girassol BEM GRANDE (grupo movel) + folha-barquinho:
	-- gota oval alongada e achatada, casca marrom-escura com listras
	-- longitudinais claras dos dois lados e pontinha clara no topo.
	local sementeGrupo = {}
	local function pecaSemente(nome, tamanho, desloc, cor, forma)
		local p = parte(nome, tamanho, Vector3.new(-14, 3.4, -20) + desloc, cor)
		if forma then
			p.Shape = forma
		end
		p.CanCollide = false
		table.insert(sementeGrupo, { parte = p, desloc = desloc })
		return p
	end
	local cascaSemente = Color3.fromRGB(62, 38, 24)
	local listraSemente = Color3.fromRGB(252, 234, 194)
	-- PECA UNICA em gota achatada (uma so esfera alongada, sem cintura
	-- de duas bolas empilhadas)
	local sementeCorpo = pecaSemente("SementeCorpo", Vector3.new(4.1, 6.3, 2.35),
		Vector3.new(0, 0, 0), cascaSemente, Enum.PartType.Ball)
	-- Listras longitudinais LARGAS e bem visiveis, frente e verso
	-- (5 por lado, salientes da superficie, do topo a base)
	for _, frente in ipairs({ -1, 1 }) do
		for _, faixa in ipairs({
			{ dx = -1.58, altura = 3.9, y = -0.55, z = 0.78 },
			{ dx = -0.8, altura = 5.3, y = -0.1, z = 1.05 },
			{ dx = 0, altura = 5.8, y = 0, z = 1.12 },
			{ dx = 0.8, altura = 5.3, y = -0.1, z = 1.05 },
			{ dx = 1.58, altura = 3.9, y = -0.55, z = 0.78 },
		}) do
			pecaSemente("SementeListra", Vector3.new(0.66, faixa.altura, 0.42),
				Vector3.new(faixa.dx, faixa.y, frente * faixa.z),
				listraSemente, Enum.PartType.Ball)
		end
	end
	-- Pontinha clara no topo (o "biquinho" da semente de girassol)
	pecaSemente("SementePontinha", Vector3.new(0.85, 1.35, 0.85), Vector3.new(0, 3.35, 0),
		listraSemente, Enum.PartType.Ball)
	local luzSemente = Instance.new("PointLight")
	luzSemente.Color = Color3.fromRGB(255, 220, 130)
	luzSemente.Brightness = 0.9
	luzSemente.Range = 11
	luzSemente.Parent = sementeCorpo

	local folhaGrupo = {}
	local function pecaFolha(nome, tamanho, desloc, cor, forma)
		local p = parte(nome, tamanho, Vector3.new(-14, 0.8, -20) + desloc, cor)
		if forma then
			p.Shape = forma
		end
		p.CanCollide = false
		p.Transparency = 1
		table.insert(folhaGrupo, { parte = p, desloc = desloc })
		return p
	end
	pecaFolha("FolhaBarco", Vector3.new(6.4, 0.7, 4.6), Vector3.zero,
		Color3.fromRGB(80, 195, 100), Enum.PartType.Ball)
	pecaFolha("FolhaBarcoVeio", Vector3.new(5.6, 0.35, 0.55), Vector3.new(0, 0.35, 0),
		Color3.fromRGB(55, 155, 75))
	pecaFolha("FolhaBarcoPonta", Vector3.new(2.2, 0.55, 1.8), Vector3.new(3.6, 0.45, 0),
		Color3.fromRGB(95, 210, 115), Enum.PartType.Ball)
	pecaFolha("FolhaBarcoCaule", Vector3.new(2.2, 0.4, 0.4), Vector3.new(-3.9, 0.3, 0),
		Color3.fromRGB(60, 150, 70))

	local function mostrarFolha(mostrar)
		for _, item in ipairs(folhaGrupo) do
			item.parte.Transparency = mostrar and 0 or 1
		end
	end

	-- Guia visual: botoes/tapetes redondos que so acendem na vez
	local function criarGuia(nome, posicao, cor, chaveTexto, tamanho)
		tamanho = tamanho or 7
		local anel = parte("Anel" .. nome, Vector3.new(0.5, tamanho + 1.8, tamanho + 1.8),
			posicao + Vector3.new(0, 0.25, 0), Color3.fromRGB(255, 215, 60), Enum.PartType.Cylinder)
		anel.CFrame = CFrame.new(anel.Position) * CFrame.Angles(0, 0, math.rad(90))
		anel.CanCollide = false
		local disco = parte("Guia" .. nome, Vector3.new(1, tamanho, tamanho),
			posicao + Vector3.new(0, 0.55, 0), cor, Enum.PartType.Cylinder)
		disco.CFrame = CFrame.new(disco.Position) * CFrame.Angles(0, 0, math.rad(90))
		disco.CanCollide = false
		local luz = Instance.new("PointLight")
		luz.Color = cor
		luz.Brightness = 1.4
		luz.Range = 16
		luz.Enabled = false
		luz.Parent = disco
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.new(0, 118, 0, 28)
		bb.StudsOffset = Vector3.new(0, 2.2, 0)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 70
		bb.Enabled = false
		bb.Parent = disco
		local texto = Instance.new("TextLabel")
		texto.Size = UDim2.fromScale(1, 1)
		texto.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		texto.BackgroundTransparency = 0.2
		texto.Font = Enum.Font.FredokaOne
		texto.TextScaled = true
		texto.TextColor3 = Color3.new(1, 1, 1)
		texto.TextStrokeTransparency = 0
		registrarTexto(texto, chaveTexto)
		texto.Parent = bb
		return { disco = disco, anel = anel, bb = bb, luz = luz, texto = texto, chave = chaveTexto, extras = {} }
	end
	-- Botao de comecar junto a cestinha/semente (longe da chegada,
	-- para nao iniciar sozinho ao entrar na area)
	local guiaComecar = criarGuia("ComecarViagem", Vector3.new(-14, 0, -30),
		Color3.fromRGB(110, 215, 110), "comecarViagem")
	local guiaPonte = criarGuia("EsticarPata", Vector3.new(21, 0, -13),
		Color3.fromRGB(255, 180, 90), "esticarPata", 6.5)
	local guiaMargem = criarGuia("PuxarFolha", Vector3.new(47, 0, -9),
		Color3.fromRGB(120, 210, 255), "puxarFolha", 6.5)
	-- CAVAR (marrom terra, com pa) e PLANTAR (verde, com brotinho):
	-- botoes separados e bem diferentes um do outro
	local guiaCavar = criarGuia("Cavar", Vector3.new(-19, 0, 30),
		Color3.fromRGB(150, 95, 55), "cavar", 7)
	local guiaPlantar = criarGuia("Plantar", Vector3.new(-19, 0, 50),
		Color3.fromRGB(80, 205, 95), "plantar", 7)
	local guiaRegar = criarGuia("Regar", Vector3.new(19, 0, 40),
		Color3.fromRGB(120, 210, 255), "regar", 7)
	-- Icone da pa flutuando sobre o botao CAVAR
	do
		local cabo = parte("IconePaCabo", Vector3.new(4.6, 0.45, 0.45),
			Vector3.new(-19, 3.2, 30), Color3.fromRGB(160, 110, 65), Enum.PartType.Cylinder)
		cabo.CFrame = CFrame.new(cabo.Position) * CFrame.Angles(0, 0, math.rad(55))
		cabo.CanCollide = false
		local lamina = parte("IconePaLamina", Vector3.new(2.0, 2.4, 0.35),
			Vector3.new(-20.4, 1.8, 30), Color3.fromRGB(185, 195, 205))
		lamina.CFrame = CFrame.new(lamina.Position) * CFrame.Angles(0, 0, math.rad(55))
		lamina.CanCollide = false
		guiaCavar.extras = { cabo, lamina }
	end
	-- Icone do brotinho flutuando sobre o botao PLANTAR
	do
		local caule = parte("IconeBrotoCaule", Vector3.new(2.6, 0.4, 0.4),
			Vector3.new(-19, 2.0, 50), Color3.fromRGB(55, 155, 70), Enum.PartType.Cylinder)
		caule.CFrame = CFrame.new(caule.Position) * CFrame.Angles(0, 0, math.rad(90))
		caule.CanCollide = false
		local folhaE = parte("IconeBrotoFolha", Vector3.new(2.2, 1.1, 0.4),
			Vector3.new(-19.8, 3.3, 50), Color3.fromRGB(90, 205, 105), Enum.PartType.Ball)
		folhaE.CFrame = CFrame.new(folhaE.Position) * CFrame.Angles(0, 0, math.rad(35))
		folhaE.CanCollide = false
		local folhaD = parte("IconeBrotoFolha", Vector3.new(2.2, 1.1, 0.4),
			Vector3.new(-18.2, 3.3, 50), Color3.fromRGB(110, 220, 120), Enum.PartType.Ball)
		folhaD.CFrame = CFrame.new(folhaD.Position) * CFrame.Angles(0, 0, math.rad(-35))
		folhaD.CanCollide = false
		guiaPlantar.extras = { caule, folhaE, folhaD }
	end

	-- Itens um de cada vez: graveto comprido e concha com agua
	local itensSemente = {}
	local function criarItemSemente(chaveNome, chaveRotulo, posicao, montar, alturaRotulo)
		local pecas = {}
		local transparencias = {}
		local function peca(nome, tamanho, desloc, cor, forma, transparencia)
			local p = parte(nome, tamanho, posicao + desloc, cor)
			if forma then
				p.Shape = forma
			end
			p.CanCollide = false
			p.Transparency = 1
			transparencias[p] = transparencia or 0
			table.insert(pecas, p)
			return p
		end
		montar(peca)
		local ancora = parte("ItemSementeAncora", Vector3.new(1, 1, 1), posicao + Vector3.new(0, alturaRotulo or 6.2, 0),
			Color3.fromRGB(255, 220, 120))
		ancora.CanCollide = false
		ancora.Transparency = 1
		local bbItem = Instance.new("BillboardGui")
		bbItem.Size = UDim2.new(0, 120, 0, 32)
		bbItem.AlwaysOnTop = true
		bbItem.MaxDistance = 70
		bbItem.Enabled = false
		bbItem.Parent = ancora
		local rotuloItem = Instance.new("TextLabel")
		rotuloItem.Size = UDim2.fromScale(1, 1)
		rotuloItem.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		rotuloItem.BackgroundTransparency = 0.2
		rotuloItem.Font = Enum.Font.FredokaOne
		rotuloItem.TextScaled = true
		rotuloItem.TextColor3 = Color3.new(1, 1, 1)
		rotuloItem.TextStrokeTransparency = 0
		registrarTexto(rotuloItem, chaveRotulo)
		rotuloItem.Parent = bbItem
		local luzItem = Instance.new("PointLight")
		luzItem.Color = Color3.fromRGB(255, 210, 110)
		luzItem.Brightness = 1.4
		luzItem.Range = 15
		luzItem.Enabled = false
		luzItem.Parent = ancora
		local faiscas = Instance.new("ParticleEmitter")
		faiscas.Rate = 16
		faiscas.Lifetime = NumberRange.new(0.7, 1.4)
		faiscas.Speed = NumberRange.new(1, 2.5)
		faiscas.Size = NumberSequence.new(0.4)
		faiscas.Color = ColorSequence.new(Color3.fromRGB(255, 220, 120))
		faiscas.Enabled = false
		faiscas.Parent = ancora
		local bases = {}
		for _, p in ipairs(pecas) do
			bases[p] = p.Position
		end
		local item = {
			chaveNome = chaveNome, pecas = pecas, bases = bases,
			transparencias = transparencias, coletado = false,
			rotulo = bbItem, luz = luzItem, particulas = faiscas,
		}
		table.insert(itensSemente, item)
		return item
	end
	local function mostrarItemSemente(item, mostrar)
		for _, p in ipairs(item.pecas) do
			p.Transparency = mostrar and item.transparencias[p] or 1
		end
		item.rotulo.Enabled = mostrar
		item.luz.Enabled = mostrar
		item.particulas.Enabled = mostrar
	end
	-- Graveto bem comprido: galho curvo em segmentos, apoiado em pedras
	local itemGraveto = criarItemSemente("itemGraveto", "nomeGraveto", Vector3.new(56, 0, -28), function(peca)
		local origem = Vector3.new(56, 0, -28) + OFFSET_SEMENTE
		local function segmento(nome, a, b, grossura, cor)
			local meio = (a + b) / 2
			local seg = peca(nome, Vector3.new((b - a).Magnitude + 0.35, grossura, grossura), meio, cor,
				Enum.PartType.Cylinder)
			seg.CFrame = CFrame.lookAt(origem + meio, origem + b)
				* CFrame.Angles(0, math.rad(90), 0)
			return seg
		end
		local marrom = Color3.fromRGB(122, 82, 48)
		local marromEscuro = Color3.fromRGB(98, 64, 38)
		local pontos = {
			Vector3.new(-7.5, 1.1, 2.2), Vector3.new(-3.8, 1.7, 0.9),
			Vector3.new(0, 2.1, 0), Vector3.new(3.8, 2.7, -0.9),
			Vector3.new(7.5, 3.9, -1.8),
		}
		for i = 1, #pontos - 1 do
			segmento("ItemGravetoGalho", pontos[i], pontos[i + 1],
				1.05 - i * 0.13, i % 2 == 0 and marromEscuro or marrom)
		end
		-- Galhinhos saindo do galho principal
		segmento("ItemGravetoGalhozinho", pontos[3], Vector3.new(1.6, 4.6, 0.9), 0.42, marromEscuro)
		segmento("ItemGravetoGalhozinho", pontos[4], Vector3.new(5.6, 5.1, -2.3), 0.36, marrom)
		segmento("ItemGravetoGalhozinho", pontos[2], Vector3.new(-5.4, 3.6, 1.9), 0.4, marrom)
		-- Folhinhas nas pontas dos galhinhos e do galho
		for _, desloc in ipairs({
			Vector3.new(1.9, 5, 1), Vector3.new(5.9, 5.5, -2.4),
			Vector3.new(-5.7, 4, 2), Vector3.new(7.9, 4.3, -1.9),
			Vector3.new(-7.8, 1.5, 2.4),
		}) do
			peca("ItemGravetoFolha", Vector3.new(2.2, 1, 1.6), desloc,
				Color3.fromRGB(85, 195, 100), Enum.PartType.Ball)
		end
		-- Pedras apoiando o galho (visivel, sem flutuar solto)
		for _, desloc in ipairs({ Vector3.new(-4.2, 0.55, 1), Vector3.new(3.6, 0.8, -0.9) }) do
			peca("ItemGravetoPedra", Vector3.new(2.6, 1.5, 2.2), desloc,
				Color3.fromRGB(175, 175, 180), Enum.PartType.Ball)
		end
	end)
	-- Concha do mar aberta em leque, tamanho de item: duas metades em disco
	-- achatado inclinadas, gomos radiais em relevo, borda ondulada,
	-- interior perolado e agua azul brilhante na metade de baixo.
	local itemConcha = criarItemSemente("itemConcha", "nomeConcha", Vector3.new(-52, 0, -18), function(peca)
		local coral = Color3.fromRGB(246, 150, 135)
		local coralEscuro = Color3.fromRGB(232, 118, 105)
		local perolado = Color3.fromRGB(255, 238, 226)
		local peroladoRosa = Color3.fromRGB(255, 214, 205)
		-- Dobradica horizontal (referencia de mundo para montar as metades)
		local dobradica = peca("ItemConchaDobradica", Vector3.new(2.6, 1.1, 1.1),
			Vector3.new(0, 1.0, 0.3), coralEscuro, Enum.PartType.Cylinder)
		local base = CFrame.new(dobradica.Position)
		-- Monta uma metade do leque inclinada em torno da dobradica:
		-- disco externo coral + disco interno perolado + gomos radiais
		local function metade(inclinacao, raio, centroY)
			local giro = CFrame.Angles(math.rad(inclinacao), 0, 0)
			local casca = peca("ItemConchaCasca", Vector3.new(0.5, raio * 2, raio * 2),
				Vector3.new(0, 0, 0), coral, Enum.PartType.Cylinder)
			casca.CFrame = base * giro * CFrame.new(0, centroY, 0.12)
				* CFrame.Angles(0, math.rad(90), 0)
			local interior = peca("ItemConchaInterior",
				Vector3.new(0.4, raio * 2 - 0.8, raio * 2 - 0.8),
				Vector3.new(0, 0, 0), perolado, Enum.PartType.Cylinder)
			interior.CFrame = base * giro * CFrame.new(0, centroY, -0.22)
				* CFrame.Angles(0, math.rad(90), 0)
			-- Gomos radiais em relevo: cilindros finos da dobradica a borda
			for i = -3, 3 do
				local a = math.rad(i * 20)
				local dir = Vector3.new(math.sin(a), math.cos(a), 0)
				local gomo = peca("ItemConchaGomo", Vector3.new(raio + 1.0, 0.42, 0.42),
					Vector3.new(0, 0, 0),
					i % 2 == 0 and peroladoRosa or coral,
					Enum.PartType.Cylinder)
				gomo.CFrame = base * giro
					* CFrame.new(dir * ((raio + 1.0) / 2 - 0.3) + Vector3.new(0, 0.3, -0.5))
					* CFrame.Angles(0, 0, math.pi / 2 - a)
			end
			-- Borda ondulada: disquinhos achatados ao longo do arco
			for i = -4, 4 do
				local a = math.rad(i * 17)
				local pos = Vector3.new(math.sin(a) * raio,
					centroY + math.cos(a) * raio, -0.05)
				local onda = peca("ItemConchaBorda", Vector3.new(0.45, 1.15, 1.15),
					Vector3.new(0, 0, 0), coralEscuro, Enum.PartType.Cylinder)
				onda.CFrame = base * giro * CFrame.new(pos)
					* CFrame.Angles(0, math.rad(90), 0)
			end
		end
		-- Metade de cima, aberta e inclinada para tras
		metade(16, 3.2, 2.1)
		-- Metade de baixo, deitada como tigela segurando a agua
		metade(-64, 2.8, 1.85)
		-- Agua azul brilhante dentro da metade de baixo
		local aguaConcha = peca("ItemConchaAgua", Vector3.new(0.45, 4.1, 4.1),
			Vector3.new(0, 1.25, -1.3), Color3.fromRGB(70, 180, 250),
			Enum.PartType.Cylinder, 0.15)
		aguaConcha.CFrame = CFrame.new(aguaConcha.Position)
			* CFrame.Angles(0, 0, math.rad(90))
		aguaConcha.Material = Enum.Material.Glass
		aguaConcha.Reflectance = 0.35
	end, 6.6)

	-- Montinho de terra + buraco no pe da colina (aparece ao cavar)
	local montinho = parte("MontinhoTerra", Vector3.new(8.5, 3.2, 8.5), Vector3.new(0, 0.7, 42),
		Color3.fromRGB(140, 95, 60), Enum.PartType.Ball)
	montinho.CanCollide = false
	local buraco = parte("BuracoSemente", Vector3.new(0.5, 3.6, 3.6), Vector3.new(0, 2.15, 42),
		Color3.fromRGB(75, 48, 30), Enum.PartType.Cylinder)
	buraco.CFrame = CFrame.new(buraco.Position) * CFrame.Angles(0, 0, math.rad(90))
	buraco.CanCollide = false
	buraco.Transparency = 1
	local terraSolta = {}
	for i = 1, 8 do
		local a = i / 8 * math.pi * 2
		local torrao = parte("TerraSolta", Vector3.new(1.5, 1.1, 1.5),
			Vector3.new(math.cos(a) * 4.6, 0.6, 42 + math.sin(a) * 4.6),
			Color3.fromRGB(120, 80, 50), Enum.PartType.Ball)
		torrao.CanCollide = false
		torrao.Transparency = 1
		table.insert(terraSolta, torrao)
	end
	-- Medidor reutilizavel (estilo barra do sopro): 3 segmentos atras,
	-- abaixo da placa do fundo (z=78), fora de cima do montinho.
	-- Tons de terra = PROFUNDIDADE ao cavar (desativa depois de plantar);
	-- tons azuis = MANHAS de germinacao ao regar.
	local segmentosMedidor = {}
	local pecasMedidor = {}
	local bbMedidor, entradaRotuloMedidor
	do
		for _, lado in ipairs({ -1, 1 }) do
			local poste = parte("MedidorPoste", Vector3.new(0.7, 13, 0.7),
				Vector3.new(lado * 8.5, 6.5, 68), corMadeiraEscura)
			poste.CanCollide = false
			table.insert(pecasMedidor, poste)
		end
		local fundo = parte("MedidorFundo", Vector3.new(16.5, 2.2, 0.6),
			Vector3.new(0, 13.2, 68), Color3.fromRGB(70, 50, 35))
		fundo.CanCollide = false
		table.insert(pecasMedidor, fundo)
		for i = 1, 3 do
			local seg = parte("MedidorSegmento" .. i, Vector3.new(4.7, 1.5, 0.5),
				Vector3.new((i - 2) * 5.2, 13.2, 67.6), Color3.fromRGB(230, 170, 90))
			seg.CanCollide = false
			seg.Transparency = 0.75
			table.insert(segmentosMedidor, seg)
			table.insert(pecasMedidor, seg)
		end
		local ancoraMedidor = parte("MedidorAncora", Vector3.new(1, 1, 1),
			Vector3.new(0, 15.2, 68), Color3.fromRGB(255, 220, 120))
		ancoraMedidor.CanCollide = false
		ancoraMedidor.Transparency = 1
		bbMedidor = Instance.new("BillboardGui")
		bbMedidor.Size = UDim2.new(0, 150, 0, 32)
		bbMedidor.AlwaysOnTop = true
		bbMedidor.MaxDistance = 80
		bbMedidor.Parent = ancoraMedidor
		local rotuloMedidor = Instance.new("TextLabel")
		rotuloMedidor.Size = UDim2.fromScale(1, 1)
		rotuloMedidor.BackgroundColor3 = Color3.fromRGB(45, 32, 20)
		rotuloMedidor.BackgroundTransparency = 0.2
		rotuloMedidor.Font = Enum.Font.FredokaOne
		rotuloMedidor.TextScaled = true
		rotuloMedidor.TextColor3 = Color3.new(1, 1, 1)
		rotuloMedidor.TextStrokeTransparency = 0
		-- Entrada propria nos textos dinamicos: a chave troca entre
		-- "profundidade" e "manhas" conforme o modo do medidor
		entradaRotuloMedidor = { rotulo = rotuloMedidor, chave = "profundidade" }
		rotuloMedidor.Text = TEXTOS[idiomaMundo].profundidade
		table.insert(textosDinamicos, entradaRotuloMedidor)
		rotuloMedidor.Parent = bbMedidor
	end
	-- modo: "profundidade" (terra), "manhas" (azul) ou nil (escondido)
	local function definirMedidor(modo, nivel)
		if not modo then
			for _, peca in ipairs(pecasMedidor) do
				peca.Transparency = 1
			end
			bbMedidor.Enabled = false
			return
		end
		local cores = modo == "manhas"
			and { Color3.fromRGB(150, 220, 255), Color3.fromRGB(90, 180, 250), Color3.fromRGB(45, 130, 235) }
			or { Color3.fromRGB(230, 170, 90), Color3.fromRGB(200, 125, 60), Color3.fromRGB(150, 90, 45) }
		for _, peca in ipairs(pecasMedidor) do
			peca.Transparency = 0
		end
		for i, seg in ipairs(segmentosMedidor) do
			local aceso = i <= (nivel or 0)
			seg.Color = cores[i]
			seg.Material = aceso and Enum.Material.Neon or Enum.Material.SmoothPlastic
			seg.Transparency = aceso and 0 or 0.75
		end
		entradaRotuloMedidor.chave = modo
		entradaRotuloMedidor.rotulo.Text = TEXTOS[idiomaMundo][modo]
		bbMedidor.Enabled = true
	end
	local function atualizarMedidor(nivel)
		definirMedidor("profundidade", nivel)
		-- Buraco aprofunda visualmente a cada estagio
		local tamanhos = { 1.9, 2.9, 4.0 }
		if nivel >= 1 then
			buraco.Transparency = 0
			local d = tamanhos[math.min(nivel, 3)]
			buraco.Size = Vector3.new(0.5, d, d)
		else
			buraco.Transparency = 1
		end
		for i, torrao in ipairs(terraSolta) do
			torrao.Transparency = (i <= nivel * 3) and 0 or 1
		end
	end

	-- Crescimento em etapas: broto -> planta alta com botao -> girassol
	local function girassol(posicao, escala, pecas)
		local function peca(nome, tamanho, desloc, cor, forma)
			local p = parte(nome, tamanho, posicao + desloc, cor)
			if forma then
				p.Shape = forma
			end
			p.CanCollide = false
			p.Transparency = 1
			table.insert(pecas, p)
			return p
		end
		local altura = 12 * escala
		-- Caule: cilindro tem eixo em X; tamanho (comprimento, diametro,
		-- diametro) girado 90 graus em Z para ficar em pe. (Antes o
		-- tamanho vinha trocado e o caule virava um disco invisivel,
		-- deixando as flores "flutuando" como moleculas.)
		local caule = peca("GirassolCaule", Vector3.new(altura, 1.15 * escala, 1.15 * escala),
			Vector3.new(0, altura / 2, 0), Color3.fromRGB(55, 155, 70), Enum.PartType.Cylinder)
		caule.CFrame = CFrame.new(caule.Position) * CFrame.Angles(0, 0, math.rad(90))
		for _, lado in ipairs({ -1, 1 }) do
			local folha = peca("GirassolFolha", Vector3.new(5.6 * escala, 1.9 * escala, 3.1 * escala),
				Vector3.new(lado * 2.9 * escala, altura * 0.42, 0),
				Color3.fromRGB(75, 185, 90), Enum.PartType.Ball)
			folha.CFrame = CFrame.new(folha.Position) * CFrame.Angles(0, 0, math.rad(lado * -24))
			local folha2 = peca("GirassolFolha", Vector3.new(4.4 * escala, 1.6 * escala, 2.6 * escala),
				Vector3.new(lado * -2.3 * escala, altura * 0.66, 0),
				Color3.fromRGB(90, 200, 105), Enum.PartType.Ball)
			folha2.CFrame = CFrame.new(folha2.Position) * CFrame.Angles(0, 0, math.rad(lado * 26))
		end
		-- Cabeca virada para quem chega (-Z): miolo marrom na frente,
		-- duas fileiras de petalas amarelas LONGAS e largas ao redor
		-- (placas radiais, comprimento maior que o raio do miolo) e
		-- sepalas verdes pequenas escondidas atras das petalas.
		-- (Antes o disco verde das sepalas era maior que o miolo e
		-- cobria as petalas, que so apareciam como pontinhos.)
		local centro = Vector3.new(0, altura + 2.6 * escala, 0)
		local sepala = peca("GirassolSepala", Vector3.new(1.0 * escala, 6.8 * escala, 6.8 * escala),
			centro + Vector3.new(0, 0, 1.1 * escala), Color3.fromRGB(70, 165, 80), Enum.PartType.Cylinder)
		sepala.CFrame = CFrame.new(sepala.Position) * CFrame.Angles(0, math.rad(90), 0)
		-- Fileira de tras: 16 petalas longas (centro a 5,9 do miolo,
		-- comprimento 8,6: vao de 1,6 ate 10,2 de raio, bem alem do
		-- miolo de raio 3,3 e das sepalas de raio 3,4)
		for i = 0, 15 do
			local a = i / 16 * math.pi * 2
			local petala = peca("GirassolPetala", Vector3.new(2.7 * escala, 8.6 * escala, 0.5 * escala),
				centro + Vector3.new(math.cos(a) * 5.9 * escala, math.sin(a) * 5.9 * escala, 0.25 * escala),
				i % 2 == 0 and Color3.fromRGB(255, 195, 30) or Color3.fromRGB(255, 210, 55))
			petala.CFrame = CFrame.new(petala.Position)
				* CFrame.Angles(0, 0, a - math.pi / 2)
		end
		-- Fileira da frente: 14 petalas intercaladas, quase tao longas,
		-- na frente da fileira de tras e do disco verde
		for i = 0, 13 do
			local a = (i + 0.5) / 14 * math.pi * 2
			local petala = peca("GirassolPetala", Vector3.new(2.5 * escala, 7.8 * escala, 0.5 * escala),
				centro + Vector3.new(math.cos(a) * 5.5 * escala, math.sin(a) * 5.5 * escala, -0.25 * escala),
				i % 2 == 0 and Color3.fromRGB(255, 220, 70) or Color3.fromRGB(255, 200, 40))
			petala.CFrame = CFrame.new(petala.Position)
				* CFrame.Angles(0, 0, a - math.pi / 2)
		end
		-- Miolo: disco marrom grande (cilindro com eixo em Z)
		local miolo = peca("GirassolMiolo", Vector3.new(1.9 * escala, 6.6 * escala, 6.6 * escala),
			centro + Vector3.new(0, 0, -0.35 * escala), Color3.fromRGB(122, 80, 44), Enum.PartType.Cylinder)
		miolo.CFrame = CFrame.new(miolo.Position) * CFrame.Angles(0, math.rad(90), 0)
		-- Sementinhas no miolo: aneis de pontinhos escuros e claros
		for _, anel in ipairs({ { 0, 1 }, { 1.15, 6 }, { 2.05, 10 } }) do
			for i = 1, anel[2] do
				local a = i / anel[2] * math.pi * 2 + anel[1]
				peca("GirassolSementinha", Vector3.new(0.62 * escala, 0.9 * escala, 0.5 * escala),
					centro + Vector3.new(math.cos(a) * anel[1] * escala,
						math.sin(a) * anel[1] * escala, -1.35 * escala),
					i % 2 == 0 and Color3.fromRGB(78, 50, 30) or Color3.fromRGB(160, 112, 62),
					Enum.PartType.Ball)
			end
		end
		return pecas
	end
	local brotoPecas = {}
	do
		local function peca(nome, tamanho, desloc, cor, forma)
			local p = parte(nome, tamanho, Vector3.new(0, 2.2, 42) + desloc, cor)
			if forma then
				p.Shape = forma
			end
			p.CanCollide = false
			p.Transparency = 1
			table.insert(brotoPecas, p)
			return p
		end
		local brotoCaule = peca("BrotoCaule", Vector3.new(2.6, 0.55, 0.55), Vector3.new(0, 1.3, 0),
			Color3.fromRGB(85, 200, 105), Enum.PartType.Cylinder)
		brotoCaule.CFrame = CFrame.new(brotoCaule.Position) * CFrame.Angles(0, 0, math.rad(90))
		for _, lado in ipairs({ -1, 1 }) do
			local folha = peca("BrotoFolha", Vector3.new(3.1, 1.15, 1.9),
				Vector3.new(lado * 1.75, 2.9, 0), Color3.fromRGB(105, 220, 120), Enum.PartType.Ball)
			folha.CFrame = CFrame.new(folha.Position) * CFrame.Angles(0, 0, math.rad(lado * -28))
		end
	end
	local plantaAltaPecas = {}
	do
		local function peca(nome, tamanho, desloc, cor, forma)
			local p = parte(nome, tamanho, Vector3.new(0, 2.2, 42) + desloc, cor)
			if forma then
				p.Shape = forma
			end
			p.CanCollide = false
			p.Transparency = 1
			table.insert(plantaAltaPecas, p)
			return p
		end
		local plantaCaule = peca("PlantaAltaCaule", Vector3.new(9.5, 0.85, 0.85), Vector3.new(0, 4.75, 0),
			Color3.fromRGB(65, 170, 80), Enum.PartType.Cylinder)
		plantaCaule.CFrame = CFrame.new(plantaCaule.Position) * CFrame.Angles(0, 0, math.rad(90))
		for _, lado in ipairs({ -1, 1 }) do
			local folha = peca("PlantaAltaFolha", Vector3.new(4.8, 1.7, 2.7),
				Vector3.new(lado * 2.7, 4.4, 0), Color3.fromRGB(80, 195, 100), Enum.PartType.Ball)
			folha.CFrame = CFrame.new(folha.Position) * CFrame.Angles(0, 0, math.rad(lado * -24))
		end
		-- Botao fechado no topo (petalas juntinhas)
		peca("PlantaAltaBotao", Vector3.new(3.6, 4.6, 3.6), Vector3.new(0, 11.4, 0),
			Color3.fromRGB(120, 190, 85), Enum.PartType.Ball)
		peca("PlantaAltaBotaoPonta", Vector3.new(2.2, 2.6, 2.2), Vector3.new(0, 13.6, 0),
			Color3.fromRGB(255, 205, 55), Enum.PartType.Ball)
	end
	local girassolPecas = girassol(Vector3.new(0, 2.2, 42), 1.35, {})
	-- Jardim inteiro de girassois na colina (final da historia)
	local jardimPecas = {}
	for _, pos in ipairs({
		{ -38, 50, 0.7 }, { -24, 56, 0.85 }, { -13, 47, 0.6 }, { 14, 47, 0.72 },
		{ 26, 56, 0.9 }, { 40, 51, 0.65 }, { -52, 58, 0.78 }, { 53, 59, 0.82 },
		{ -21, 39, 0.55 }, { 22, 39, 0.6 },
	}) do
		girassol(Vector3.new(pos[1], 1.2, pos[2]), pos[3], jardimPecas)
	end
	local function mostrarPecas(pecas, mostrar)
		for _, p in ipairs(pecas) do
			p.Transparency = mostrar and 0 or 1
		end
	end

	-- Estrela da aventura (final)
	local estrelaSemente = parte("EstrelaSemente", Vector3.new(1, 1, 1), Vector3.new(0, 36, 42),
		Color3.fromRGB(255, 215, 60))
	estrelaSemente.CanCollide = false
	estrelaSemente.Transparency = 1
	local bbEstrelaSemente = Instance.new("BillboardGui")
	bbEstrelaSemente.Size = UDim2.new(0, 130, 0, 130)
	bbEstrelaSemente.AlwaysOnTop = true
	bbEstrelaSemente.MaxDistance = 80
	bbEstrelaSemente.Enabled = false
	bbEstrelaSemente.Parent = estrelaSemente
	local rotuloEstrelaSemente = Instance.new("TextLabel")
	rotuloEstrelaSemente.Size = UDim2.fromScale(1, 1)
	rotuloEstrelaSemente.BackgroundTransparency = 1
	rotuloEstrelaSemente.Font = Enum.Font.FredokaOne
	rotuloEstrelaSemente.TextScaled = true
	rotuloEstrelaSemente.Text = "⭐"
	rotuloEstrelaSemente.Parent = bbEstrelaSemente

	deslocamentoAtual = Vector3.zero
	criarPortal(OFFSET_SEMENTE + Vector3.new(-72, 0, -54), Color3.fromRGB(150, 220, 150), "voltar",
		Vector3.new(0, 3, -104), Vector3.new(0, 0, 1), "boasVindas", 90)

	-- Estado da aventura
	-- fases: 0 espera, 1 vento/viagem, 2 ponte, 3 graveto, 4 puxar,
	-- 5 cavar, 6 plantar, 7 concha, 8 regar, 9 crescimento, 10 final
	local aventuraSemente = {
		fase = 0,
		geracao = 0,
		participantes = {},
		carregador = nil, -- jogador levando a semente apertadinha
		ocupado = false,
		profundidade = 0, -- estagios cavados (0..3)
		dentroCavar = {}, -- quem ja esta sobre o botao CAVAR
		manhas = 0, -- manhas regadas (0..3)
		dentroRegar = {}, -- quem ja esta sobre o botao REGAR
	}
	local function acenderGuia(guia, ativo)
		for _, peca in ipairs({ guia.disco, guia.anel }) do
			peca.Material = ativo and Enum.Material.Neon or Enum.Material.SmoothPlastic
			peca.Transparency = ativo and 0 or 0.6
		end
		guia.bb.Enabled = ativo
		guia.luz.Enabled = ativo
		for _, extra in ipairs(guia.extras or {}) do
			extra.Transparency = ativo and 0 or 0.65
		end
	end
	local function atualizarGuiaSemente(t)
		local f = aventuraSemente.fase
		acenderGuia(guiaComecar, f == 0)
		acenderGuia(guiaPonte, f == 2)
		acenderGuia(guiaMargem, f == 4)
		acenderGuia(guiaCavar, f == 5)
		acenderGuia(guiaPlantar, f == 6)
		acenderGuia(guiaRegar, f == 8)
		for _, guia in ipairs({ guiaComecar, guiaPonte, guiaMargem, guiaCavar, guiaPlantar, guiaRegar }) do
			if guia.luz.Enabled then
				guia.luz.Brightness = 1.4 + math.sin(t * 3.4) * 0.55
			end
		end
	end
	-- Posicoes (mundo) da semente e da folha-barquinho
	local sementeCentro = OFFSET_SEMENTE + Vector3.new(-14, 3.4, -20)
	local sementeAlvo = sementeCentro
	local folhaCentro = OFFSET_SEMENTE + Vector3.new(-14, 0.8, -20)
	local folhaAlvo = folhaCentro
	local naAgua = false

	local function hudSemente(jogador, texto)
		garantirProgresso(jogador).rotulo.Text = texto
	end
	local function hudTodosSemente(chave)
		for jogador in pairs(aventuraSemente.participantes) do
			hudSemente(jogador, T(jogador, chave))
		end
	end
	local function textoMissaoSemente(jogador)
		local chaves = {
			[0] = "sementeMissao", [1] = "sementeFolha", [2] = "sementePonte",
			[3] = "sementeGravetoMissao", [4] = "sementePuxar", [5] = "sementeCavar",
			[6] = "sementePlantar", [7] = "sementeConchaMissao", [8] = "sementeRegar",
			[9] = "sementeCrescendo", [10] = "sementeVitoria",
		}
		if aventuraSemente.fase == 5 and aventuraSemente.profundidade > 0 then
			return string.format(T(jogador, "sementeCavando"), aventuraSemente.profundidade)
		end
		if aventuraSemente.fase == 8 and aventuraSemente.manhas > 0 then
			local proxima = aventuraSemente.manhas + 1
			return string.format(T(jogador, "sementeRegarManha"), proxima, aventuraSemente.manhas)
		end
		return T(jogador, chaves[aventuraSemente.fase] or "sementeMissao")
	end
	local function gotinhas(posicao, quantidade, cor)
		local Debris = game:GetService("Debris")
		for _ = 1, quantidade do
			local gota = parte("GotinhaSemente", Vector3.new(0.45, 0.7, 0.45),
				posicao + Vector3.new(math.random(-5, 5), math.random(2, 6), math.random(-5, 5)),
				cor or Color3.fromRGB(140, 200, 250), Enum.PartType.Ball)
			gota.Anchored = false
			gota.CanCollide = false
			gota.AssemblyLinearVelocity = Vector3.new(0, -5, 0)
			Debris:AddItem(gota, 2.5)
		end
	end
	local function folhasVoando()
		local Debris = game:GetService("Debris")
		local cores = { Color3.fromRGB(120, 215, 120), Color3.fromRGB(250, 205, 90), Color3.fromRGB(160, 230, 140) }
		for i = 1, 26 do
			local folha = parte("FolhaVento", Vector3.new(1.3, 0.25, 0.9),
				OFFSET_SEMENTE + Vector3.new(math.random(-34, 8), math.random(3, 10), math.random(-28, -8)),
				cores[(i - 1) % #cores + 1], Enum.PartType.Ball)
			folha.Anchored = false
			folha.CanCollide = false
			folha.AssemblyLinearVelocity = Vector3.new(math.random(10, 20), math.random(1, 5), math.random(2, 8))
			Debris:AddItem(folha, 3.5)
		end
	end

	local function resetarSemente()
		aventuraSemente.geracao += 1
		aventuraSemente.fase = 0
		aventuraSemente.carregador = nil
		aventuraSemente.ocupado = false
		naAgua = false
		virarCesta(0)
		sementeCentro = OFFSET_SEMENTE + Vector3.new(-14, 3.4, -20)
		sementeAlvo = sementeCentro
		folhaCentro = OFFSET_SEMENTE + Vector3.new(-14, 0.8, -20)
		folhaAlvo = folhaCentro
		mostrarFolha(false)
		for _, item in ipairs(itensSemente) do
			item.coletado = false
			mostrarItemSemente(item, false)
		end
		aventuraSemente.profundidade = 0
		aventuraSemente.dentroCavar = {}
		aventuraSemente.manhas = 0
		aventuraSemente.dentroRegar = {}
		atualizarMedidor(0)
		mostrarPecas(brotoPecas, false)
		mostrarPecas(plantaAltaPecas, false)
		mostrarPecas(girassolPecas, false)
		mostrarPecas(jardimPecas, false)
		bbEstrelaSemente.Enabled = false
		estrelaSemente.Transparency = 1
	end

	-- Desfecho apos a 3a manha: girassol enorme, estrela e jardim
	local function finalizarSemente(geracao)
		aventuraSemente.fase = 10
		mostrarPecas(plantaAltaPecas, false)
		mostrarPecas(girassolPecas, true)
		hudTodosSemente("sementeVitoria")
		estrelaSemente.Transparency = 0
		bbEstrelaSemente.Enabled = true
		for jogador in pairs(aventuraSemente.participantes) do
			if jogador.Character then
				comemorar(jogador.Character)
			end
			marcarAventuraConcluida(jogador, "semente")
		end
		task.spawn(function()
			task.wait(2.4)
			if geracao ~= aventuraSemente.geracao then return end
			-- Quando o girassol deu sementes: um jardim inteiro!
			mostrarPecas(jardimPecas, true)
			hudTodosSemente("sementeFinal")
			task.delay(11, function()
				if geracao == aventuraSemente.geracao and aventuraSemente.fase == 10 then
					resetarSemente()
					hudTodosSemente("sementeMissao")
				end
			end)
		end)
	end

	local function iniciarViagem(jogador)
		aventuraSemente.participantes[jogador] = true
		if aventuraSemente.fase ~= 0 then
			hudSemente(jogador, textoMissaoSemente(jogador))
			return
		end
		aventuraSemente.fase = 1
		print("[Semente] Ato 1 disparado para " .. jogador.Name)
		aventuraSemente.geracao += 1
		local geracao = aventuraSemente.geracao
		hudTodosSemente("sementeVento")
		task.spawn(function()
			-- Vento forte: folhas voando, cestinha vira, semente rola
			folhasVoando()
			task.wait(0.7)
			if geracao ~= aventuraSemente.geracao then return end
			virarCesta(115)
			sementeAlvo = OFFSET_SEMENTE + Vector3.new(-25, 3.4, -12)
			task.wait(1.1)
			if geracao ~= aventuraSemente.geracao then return end
			-- Pulou dentro do riacho: respingo e pousa na folha-barquinho
			sementeAlvo = OFFSET_SEMENTE + Vector3.new(-33, 1.9, zRiacho(-33))
			folhaCentro = OFFSET_SEMENTE + Vector3.new(-33, 0.75, zRiacho(-33))
			folhaAlvo = folhaCentro
			task.wait(1)
			if geracao ~= aventuraSemente.geracao then return end
			mostrarFolha(true)
			naAgua = true
			gotinhas(sementeAlvo, 30)
			hudTodosSemente("sementeFolha")
			-- Correnteza leva a folha rio abaixo ate o galho da ponte
			for _, x in ipairs({ -14, 4, 22, 35.5 }) do
				folhaAlvo = OFFSET_SEMENTE + Vector3.new(x, 0.75, zRiacho(x) + 1.5)
				sementeAlvo = folhaAlvo + Vector3.new(0, 2.3, 0)
				task.wait(2.1)
				if geracao ~= aventuraSemente.geracao then return end
			end
			aventuraSemente.fase = 2
			hudTodosSemente("sementePonte")
		end)
	end
	local function aoComecarViagem(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if jogador then
			iniciarViagem(jogador)
		end
	end
	guiaComecar.disco.Touched:Connect(aoComecarViagem)
	registrarBotaoPulo(guiaComecar.disco, 4.5, aoComecarViagem)

	-- Ato 2a: esticar a pata da ponte... faltou um pouquinho
	local function aoEsticarPata(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if not jogador or aventuraSemente.fase ~= 2 or aventuraSemente.ocupado then
			return
		end
		aventuraSemente.participantes[jogador] = true
		aventuraSemente.ocupado = true
		local geracao = aventuraSemente.geracao
		hudTodosSemente("sementeFaltou")
		task.delay(2.6, function()
			if geracao ~= aventuraSemente.geracao then return end
			aventuraSemente.ocupado = false
			aventuraSemente.fase = 3
			mostrarItemSemente(itemGraveto, true)
			itemGraveto.particulas:Emit(28)
			hudTodosSemente("sementeGravetoMissao")
		end)
	end
	guiaPonte.disco.Touched:Connect(aoEsticarPata)
	registrarBotaoPulo(guiaPonte.disco, 4.5, aoEsticarPata)
	-- Ato 2b: pegar o graveto comprido
	for _, peca in ipairs(itemGraveto.pecas) do
		peca.Touched:Connect(function(toque)
			local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
			if not jogador or aventuraSemente.fase ~= 3 or itemGraveto.coletado then
				return
			end
			itemGraveto.coletado = true
			aventuraSemente.participantes[jogador] = true
			mostrarItemSemente(itemGraveto, false)
			aventuraSemente.fase = 4
			hudTodosSemente("sementePuxar")
		end)
	end
	-- Ato 2c: puxar a folha devagarinho ate a margem
	local function aoPuxarFolha(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if not jogador or aventuraSemente.fase ~= 4 or aventuraSemente.ocupado then
			return
		end
		aventuraSemente.participantes[jogador] = true
		aventuraSemente.ocupado = true
		local geracao = aventuraSemente.geracao
		folhaAlvo = OFFSET_SEMENTE + Vector3.new(41, 0.75, -2)
		sementeAlvo = folhaAlvo + Vector3.new(0, 2.3, 0)
		task.delay(2.4, function()
			if geracao ~= aventuraSemente.geracao then return end
			aventuraSemente.ocupado = false
			naAgua = false
			mostrarFolha(false)
			-- Semente apertadinha: passa a acompanhar quem resgatou
			aventuraSemente.carregador = jogador
			aventuraSemente.fase = 5
			hudTodosSemente("sementeResgatada")
			task.delay(2.8, function()
				if geracao == aventuraSemente.geracao and aventuraSemente.fase == 5 then
					hudTodosSemente("sementeCavar")
				end
			end)
		end)
	end
	guiaMargem.disco.Touched:Connect(aoPuxarFolha)
	registrarBotaoPulo(guiaMargem.disco, 4.5, aoPuxarFolha)

	-- Ato 3: colina (cavar/plantar de um lado, regar do outro)
	-- CAVAR: cada entrada (passar/pular) sobre o botao marrom enche
	-- 1 estagio do medidor; sair e voltar para contar de novo
	local ultimoCavar = {} -- [jogador] = os.clock() (pouso + entrada nao duplicam)
	local function cavarUmEstagio(jogador)
		if aventuraSemente.fase ~= 5 or aventuraSemente.ocupado then
			return
		end
		local agoraCavar = os.clock()
		if ultimoCavar[jogador] and agoraCavar - ultimoCavar[jogador] < 0.7 then
			return
		end
		ultimoCavar[jogador] = agoraCavar
		aventuraSemente.participantes[jogador] = true
		aventuraSemente.profundidade += 1
		local nivel = aventuraSemente.profundidade
		atualizarMedidor(nivel)
		-- Terra voando a cada pulada
		gotinhas(OFFSET_SEMENTE + Vector3.new(0, 4, 42), 16 + nivel * 6, Color3.fromRGB(140, 95, 60))
		if nivel >= 3 then
			aventuraSemente.fase = 6
			hudTodosSemente("sementePlantar")
		else
			for participante in pairs(aventuraSemente.participantes) do
				hudSemente(participante, string.format(T(participante, "sementeCavando"), nivel))
			end
		end
	end
	local function tocarColina(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if not jogador or aventuraSemente.ocupado or aventuraSemente.fase ~= 6 then
			return
		end
		aventuraSemente.participantes[jogador] = true
		aventuraSemente.ocupado = true
		local geracao = aventuraSemente.geracao
		-- Semente no buraco, coberta com terra (some no montinho);
		-- o medidor de profundidade desativa depois de plantar
		aventuraSemente.carregador = nil
		sementeAlvo = OFFSET_SEMENTE + Vector3.new(0, 2.6, 42)
		task.delay(1.8, function()
			if geracao ~= aventuraSemente.geracao then return end
			sementeAlvo = OFFSET_SEMENTE + Vector3.new(0, 0.9, 42)
			definirMedidor(nil)
			aventuraSemente.ocupado = false
			aventuraSemente.fase = 7
			mostrarItemSemente(itemConcha, true)
			itemConcha.particulas:Emit(28)
			hudTodosSemente("sementeConchaMissao")
		end)
	end
	guiaPlantar.disco.Touched:Connect(tocarColina)
	registrarBotaoPulo(guiaPlantar.disco, 4.5, tocarColina)
	-- REGAR: 3 manhas de germinacao; cada entrada no botao azul rega
	-- uma manha, o medidor azul enche 1 segmento e a planta cresce
	-- um estagio (brotinho -> planta alta com botao -> girassol)
	local function regarUmaManha(jogador)
		if aventuraSemente.fase ~= 8 or aventuraSemente.ocupado then
			return
		end
		aventuraSemente.participantes[jogador] = true
		aventuraSemente.ocupado = true
		local geracao = aventuraSemente.geracao
		aventuraSemente.manhas += 1
		local manha = aventuraSemente.manhas
		definirMedidor("manhas", manha)
		gotinhas(OFFSET_SEMENTE + Vector3.new(0, 7, 42), 42)
		task.delay(1.8, function()
			if geracao ~= aventuraSemente.geracao then return end
			aventuraSemente.ocupado = false
			if manha == 1 then
				mostrarPecas(brotoPecas, true)
				hudTodosSemente("sementeCrescendo")
			elseif manha == 2 then
				mostrarPecas(brotoPecas, false)
				mostrarPecas(plantaAltaPecas, true)
				hudTodosSemente("sementeCrescendo2")
			else
				finalizarSemente(geracao)
				return
			end
			-- Convida para a proxima manha depois de admirar o crescimento
			task.delay(2.6, function()
				if geracao == aventuraSemente.geracao and aventuraSemente.fase == 8 then
					for participante in pairs(aventuraSemente.participantes) do
						local proxima = aventuraSemente.manhas + 1
						hudSemente(participante, string.format(
							T(participante, "sementeRegarManha"), proxima, aventuraSemente.manhas))
					end
				end
			end)
		end)
	end
	-- Pular e pousar no CAVAR/REGAR conta um estagio (sem sair e voltar);
	-- marca "dentro" para a deteccao por raio nao contar a mesma pisada
	registrarBotaoPulo(guiaCavar.disco, 4.5, function(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if jogador and aventuraSemente.fase == 5 then
			aventuraSemente.dentroCavar[jogador] = true
			cavarUmEstagio(jogador)
		end
	end)
	registrarBotaoPulo(guiaRegar.disco, 4.5, function(toque)
		local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
		if jogador and aventuraSemente.fase == 8 then
			aventuraSemente.dentroRegar[jogador] = true
			regarUmaManha(jogador)
		end
	end)
	-- Pegar a concha com agua
	for _, peca in ipairs(itemConcha.pecas) do
		peca.Touched:Connect(function(toque)
			local jogador = toque.Parent and Players:GetPlayerFromCharacter(toque.Parent)
			if not jogador or aventuraSemente.fase ~= 7 or itemConcha.coletado then
				return
			end
			itemConcha.coletado = true
			aventuraSemente.participantes[jogador] = true
			mostrarItemSemente(itemConcha, false)
			aventuraSemente.fase = 8
			definirMedidor("manhas", 0)
			hudTodosSemente("sementeRegar")
		end)
	end

	-- Animacao: semente/folha seguindo o alvo (balancando na agua),
	-- semente acompanhando o carregador, guias pulsando, itens flutuando
	RunService.Heartbeat:Connect(function(dt)
		local t = os.clock()
		atualizarGuiaSemente(t)
		-- Botao CAVAR por entrada/saida: contou ao entrar, so conta
		-- de novo depois de sair do raio (passar ou pular 3 vezes)
		if aventuraSemente.fase == 5 then
			local centroCavar = guiaCavar.disco.Position
			for _, jogador in ipairs(Players:GetPlayers()) do
				local raiz = jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart")
				if raiz then
					local dx = raiz.Position.X - centroCavar.X
					local dz = raiz.Position.Z - centroCavar.Z
					local dentro = (dx * dx + dz * dz) < 20
					if dentro and not aventuraSemente.dentroCavar[jogador] then
						aventuraSemente.dentroCavar[jogador] = true
						cavarUmEstagio(jogador)
					elseif not dentro then
						aventuraSemente.dentroCavar[jogador] = nil
					end
				end
			end
		end
		if aventuraSemente.fase == 8 then
			local centroRegar = guiaRegar.disco.Position
			for _, jogador in ipairs(Players:GetPlayers()) do
				local raiz = jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart")
				if raiz then
					local dx = raiz.Position.X - centroRegar.X
					local dz = raiz.Position.Z - centroRegar.Z
					local dentro = (dx * dx + dz * dz) < 20
					if dentro and not aventuraSemente.dentroRegar[jogador] then
						aventuraSemente.dentroRegar[jogador] = true
						regarUmaManha(jogador)
					elseif not dentro then
						aventuraSemente.dentroRegar[jogador] = nil
					end
				end
			end
		end
		local pulso = 7 + math.sin(t * 3.2) * 0.45
		guiaComecar.disco.Size = Vector3.new(1, pulso, pulso)
		-- Semente apertadinha acompanha quem resgatou
		local carregador = aventuraSemente.carregador
		if carregador and carregador.Character then
			local raiz = carregador.Character:FindFirstChild("HumanoidRootPart")
			if raiz then
				sementeAlvo = raiz.Position + raiz.CFrame.LookVector * 2.6 + Vector3.new(0, 1.2, 0)
			end
		end
		sementeCentro = sementeCentro:Lerp(sementeAlvo, math.min(1, dt * 1.5))
		folhaCentro = folhaCentro:Lerp(folhaAlvo, math.min(1, dt * 1.5))
		local balanco = naAgua and math.sin(t * 2.4) * 0.22 or 0
		for _, item in ipairs(sementeGrupo) do
			item.parte.Position = sementeCentro + item.desloc + Vector3.new(0, balanco, 0)
		end
		for _, item in ipairs(folhaGrupo) do
			item.parte.Position = folhaCentro + item.desloc + Vector3.new(0, balanco * 0.8, 0)
		end
		-- Itens da vez flutuando
		for _, item in ipairs(itensSemente) do
			local daVez = (item == itemGraveto and aventuraSemente.fase == 3)
				or (item == itemConcha and aventuraSemente.fase == 7)
			if daVez and not item.coletado then
				local sobe = math.sin(t * 2.2) * 0.45 + 0.45
				for _, p in ipairs(item.pecas) do
					p.Position = item.bases[p] + Vector3.new(0, sobe, 0)
				end
			end
		end
	end)
end

print("[Semente] area pronta: riacho, ponte, colina e girassol registrados")
deslocamentoAtual = Vector3.zero

print("[Mundo da Nina e do Teo] v68 pronto: bilingue PT/EN, hub com 6 portais, placar + trofeu (6 aventuras), Museu + boss, Chaleira, Nuvem, Semente, Biblioteca e Baile jogaveis!")
