# Como instalar e configurar o Rojo

O Rojo sincroniza os arquivos de código do seu computador com o Roblox
Studio. Você edita (ou recebe) os arquivos .luau na pasta do projeto e eles
aparecem automaticamente dentro do Studio.

São duas peças: o **programa Rojo** (roda no computador) e o **plugin do
Rojo** (roda dentro do Studio).

## 1. Instalar o programa Rojo

### Opção A — Rokit (recomendada, gerencia a versão do projeto)
1. Instale o Rokit: https://github.com/rojo-rbx/rokit/releases
   (baixe o instalador do seu sistema e execute).
2. Na pasta do projeto, rode:
   ```
   rokit add rojo-rbx/rojo
   rokit install
   ```

### Opção B — download direto
1. Baixe a versão mais recente em https://github.com/rojo-rbx/rojo/releases
2. Extraia o executável `rojo` para uma pasta no PATH
   (Windows: por exemplo `C:\rojo\` e adicione ao PATH do sistema).

### Conferir a instalação
```
rojo --version
```

## 2. Instalar o plugin no Roblox Studio
1. Abra o Roblox Studio.
2. Vá em **Plugins → Manage Plugins** (ou abra a página do plugin no
   Creator Marketplace e clique em Install):
   https://create.roblox.com/store/asset/13916111004/Rojo
3. Reinicie o Studio se ele pedir. O botão **Rojo** aparece na aba Plugins.

## 3. Clonar o projeto
```
git clone https://github.com/c4mbr4i4/nina-e-teo-roblox.git
cd nina-e-teo-roblox
```

## 4. Servir e conectar
1. Na pasta do projeto, rode:
   ```
   rojo serve
   ```
   Ele mostra um endereço local (geralmente `localhost:34872`). Deixe essa
   janela aberta enquanto trabalha.
2. No Roblox Studio, abra uma experiência (Baseplate serve).
3. Aba **Plugins → Rojo → Connect**. Aceite o endereço padrão.
4. Os scripts da pasta `src/` aparecem no Explorer do Studio
   (ex.: `MuseuDasPegadas` dentro de ServerScriptService).
5. Aperte **Play** para testar.

## 5. Fluxo de trabalho
- Alterou um arquivo .luau na pasta → o Studio atualiza sozinho.
- Quer salvar no GitHub: `git add . && git commit -m "..." && git push`.
- Para gerar um arquivo do jogo (.rbxl) sem abrir o Studio:
  ```
  rojo build -o nina-e-teo-roblox.rbxl
  ```

## Estrutura do projeto
```
nina-e-teo-roblox/
├── default.project.json      # mapa pastas -> Studio
├── README.md
├── INSTALACAO-ROJO.md        # este arquivo
└── src/
    └── ServerScriptService/
        └── MuseuDasPegadas.server.luau
```
Novos scripts: coloque em `src/<Serviço>/` e adicione o serviço no
`default.project.json` (ex.: StarterPlayerScripts, ReplicatedStorage).

## Problemas comuns
- **Plugin não conecta**: confira se o `rojo serve` está rodando e se o
  endereço/porta batem; firewall pode bloquear a porta 34872.
- **Script não aparece**: confira se o arquivo termina em `.server.luau`
  (Script), `.client.luau` (LocalScript) ou `.luau` (ModuleScript).
- **Versões diferentes**: plugin e programa devem ser da mesma versão
  principal; atualize os dois juntos.
