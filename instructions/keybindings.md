# Atalhos em uso

Lista dos atalhos configurados nas máquinas de Mateus. Atualizar este arquivo sempre que um atalho for criado, alterado ou removido.

## Hyprland (sistema)

`SUPER` é a tecla Windows.

| Atalho | Ação |
|---|---|
| `SUPER+Q` | Abre o terminal (kitty) |
| `SUPER+E` | Abre o gerenciador de arquivos (Thunar) |
| `SUPER+F` | Abre o Firefox |
| `SUPER+SHIFT+F` | Abre uma nova janela anônima do Firefox |
| `SUPER` (tocar e soltar, sem outra tecla) | Abre/fecha o waydeck: painel que desliza de baixo da waybar com seções de apps, busca, arquivos recentes e informações do sistema |
| `SUPER+R` | Abre o menu de aplicativos (rofi, com pastas; Tab/Shift+Tab troca de pasta) |
| `SUPER+/` (também `/` do teclado numérico ou `SUPER+AltGr+Q`) | Abre a folha de atalhos (rofi, com filtro); repetir fecha |
| `SUPER+C` | Igual ao `ALT+F4`: fecha a janela em foco; sem janela no workspace visível, abre o menu de energia |
| `ALT+F4` | Fecha a janela em foco; sem janela no workspace visível, abre o menu de energia |
| `SUPER+M` | Encerra a sessão |
| `SUPER+L` | Bloqueia a tela (hyprlock) |
| `SUPER+V` | Alterna a janela entre solta e encaixada (plugin winsnap) |
| `SUPER+SHIFT+V` | Histórico da área de transferência; o item escolhido é colado na janela ativa |
| `SUPER+SHIFT+ALT+V` | Apaga um item do histórico da área de transferência |
| `SUPER+SHIFT+W` | Reinicia o papel de parede salvo (imagem ou cena ASCII, `vitral --restore desktop`) |
| `SUPER+W` | Abre/fecha o vitral: faixa inferior para escolher o wallpaper do desktop, lock, greeter e GRUB |
| `SUPER+P` | Abre/fecha o palette: faixa inferior com previews dos temas (archangel, alucard, eink, nord, goldengate, goldengate-dark); Enter aplica via `theme.py apply --reload` |
| `SUPER+Z` | Abre/fecha o WhatsApp (ZapAngel), igual ao ícone da waybar |
| `SUPER+J` | Alterna a divisão (layout dwindle) |
| `SUPER+setas` | Movem e encaixam a janela em foco, como no Windows (tabela abaixo); não trocam o foco. Com o winsnap desligado (menu da waybar), movem o foco entre janelas (padrão do Hyprland) |
| `SUPER+SHIFT+esquerda` / `SUPER+SHIFT+direita` | Move a janela para o workspace anterior / próximo (com ou sem winsnap) |
| `SUPER+1..0` | Vai para o workspace 1 a 10 |
| `SUPER+SHIFT+1..0` | Move a janela para o workspace 1 a 10 |
| `SUPER+-` (ou `-` do teclado numérico) | Vai para a minimalspace (workspace nomeada `minimal`, cor ciano, sem efeitos); repetir volta ao workspace anterior |
| `SUPER+=` (ou `+` do teclado numérico) | Vai para a chillspace (workspace nomeada `chill`, cor rosa, barra translúcida); repetir volta ao workspace anterior |
| `SUPER+S` | Abre o Spotify |
| `SUPER+N` | Nova nota autoadesiva (Feather), perto do cursor |
| `SUPER+SHIFT+N` | Mostra ou esconde todas as notas autoadesivas |
| `SUPER+SHIFT+S` | Screenshot de uma área (seleção com o mouse) |
| `Print` / `SUPER+Print` | Screenshot do monitor em foco |
| `ALT+Print` | Screenshot da janela ativa |
| `SUPER+SHIFT+R` | Grava a tela (arrastar = área, clicar = monitor inteiro); de novo para |
| `SUPER+SHIFT+C` | Seletor de cor: clique copia a cor sob o cursor em hex; Esc ou repetir cancela |
| `ALT+TAB` / `ALT+SHIFT+TAB` | Como no Windows, só janelas do workspace atual (e as minimizadas dele): toque rápido volta para a janela anterior; segurando ALT aparece a lista, TAB/setas andam, SHIFT+TAB volta, soltar o ALT escolhe, Esc cancela |
| `SUPER+Escape` | Só durante a lista do ALT+TAB: sai do submap "switcher" se ele travar |
| `SUPER+TAB` / `SUPER+SHIFT+TAB` | Próximo / anterior workspace com janelas |
| `SUPER+rolagem do mouse` | Troca de workspace |
| `SUPER+botão esquerdo` / `SUPER+botão direito` | Move / redimensiona a janela |
| Teclas de mídia, volume e brilho | Controlam o player, o volume e o brilho, com aviso na tela |

### SUPER+setas (plugin winsnap)

| Estado da janela | `SUPER+esquerda` | `SUPER+direita` | `SUPER+cima` | `SUPER+baixo` |
|---|---|---|---|---|
| Solta | Metade esquerda | Metade direita | Tela cheia | Minimiza |
| Tela cheia | Metade esquerda | Metade direita | Sem efeito | Solta, 1/4 da tela, centralizada |
| Metade esquerda | Sem efeito | Volta à posição solta anterior | Quarto superior esquerdo | Quarto inferior esquerdo |
| Metade direita | Volta à posição solta anterior | Sem efeito | Quarto superior direito | Quarto inferior direito |
| Quarto superior | Quarto ao lado | Quarto ao lado | Tela cheia | Metade do mesmo lado |
| Quarto inferior | Quarto ao lado | Quarto ao lado | Metade do mesmo lado | Solta, 1/4 da tela, centralizada |

Logo após minimizar com `SUPER+baixo`, `SUPER+cima` restaura a janela, desde que o foco não tenha sido trocado para outra janela.

## Temas glass (`goldengate`, `goldengate-dark`)

Com o shell `vidro` no lugar da waybar. Os atalhos das outras seções continuam valendo; o que muda:

| Atalho | Ação |
|---|---|
| `SUPER` (tocar e soltar) ou `SUPER+SHIFT+espaço` | Grade de apps (no lugar do waydeck) |
| `SUPER+espaço` | Spotlight |
| `SUPER+R` | Spotlight na aba Apps, com os mesmos apps e pastas do menu rofi (`Tab`/`Shift+Tab` troca de pasta) |
| `SUPER+A` | Mission Control |
| `SUPER+,` | Ajustes (System Settings) |
| `SUPER+ALT+A/W/B/D/E` | Central de Controle no módulo: som, Wi-Fi, Bluetooth, tela, bateria |
| `SUPER+ALT+N` / `SUPER+ALT+C` | Central de Notificações (com calendário e clima) |
| `SUPER+ALT+S/P/F/G/U` | Menu na barra: sistema, processos, notas, GitHub, atualizações |
| `SUPER+ALT+O` | Ajustes, itens de login |

Os atalhos chamam `~/.local/bin/shellctl <alvo>`, que manda para o shell do tema aplicado: `deck`,
`spotlight`, `apps`, `mission`, `settings`, `notif`, `power`, `menu <nome>` e `osd <volume|brightness|mic>`.
No Mission Control: clique foca a janela, arrastar para um Space a move, "+" abre o próximo. Com um menu da
barra aberto, `Esquerda`/`Direita` trocam de menu. No Spotlight, `CTRL+1..4` trocam de aba.

| Gesto ou clique | Efeito |
|---|---|
| Semáforo na barra do Firefox | Vermelho fecha, amarelo minimiza, verde alterna entre solta e encaixada; clique duplo na barra faz o mesmo que o verde |
| Três dedos para cima | Mission Control |
| Três dedos para baixo | Fecha o Mission Control, ou mostra as janelas do app |
| Pinça com quatro dedos | Grade de apps |
| Logo da barra | Menu do sistema (About, Ajustes, forçar encerramento, energia) |
| Nome do app / "Window" / "Help" | Menus do app, da janela em foco e de ajuda |
| Ícones à direita da barra | Menus extras, Spotlight e Central de Controle |
| Arrastar um ícone à direita da barra | Reordena (Spotlight, Central de Controle e relógio ficam fixos na ponta) |
| Relógio | Central de Notificações |
| Setas ou rolagem sobre o calendário da Central de Notificações | Navega pelos meses; o ponto volta ao mês atual |
| Setas, rolagem ou dígitos num campo de horário dos Ajustes | Ajustam a hora ou os minutos (setas e rolagem: minutos de 15 em 15) |
| Clique num ícone do Dock | Abre o app ou traz a janela mais recente dele (não alterna entre janelas); clique do meio abre outra |
| Clique direito num ícone do Dock | Menu do app (janelas, abrir, "Options" com fixar e mostrar nos arquivos, esconder, fechar) |
| Arrastar um ícone do Dock | Reordena; para fora remove; um app aberto arrastado entre os fixados é fixado (o Thunar fica sempre em primeiro) |
| Clique direito num widget | Menu do widget: tamanho (pequeno, médio, grande) e "Remove widget" (nos outros temas o clique direito remove direto) |
| Arrastar um widget | Posição livre; encaixa nos vizinhos e no meio da tela, com linhas e contorno do destino; soltar no círculo com X, embaixo no centro, remove |
| Arrastar um widget da lista (`SUPER+P`, aba Widgets, ou menu do desktop → Widgets) para a tela | Adiciona o widget onde for solto; `Esc`, soltar na lista ou no círculo com X cancela |
| Clique no X no canto de um widget (com o palette ou a lista do menu do desktop aberta) | Remove o widget |

## Widgets do desktop

| Ação | Efeito |
|---|---|
| Clique direito num espaço vazio do desktop | Menu do desktop: "Widgets" (passar o mouse abre a lista ao lado), wallpapers, temas, notas, screenshot, gravação, terminal, arquivos, bloquear, energia; `Esc` ou clique fora fecha |
| Arrastar num espaço vazio do desktop (botão esquerdo) | Seleciona os widgets sob o retângulo; arrastar um deles move todos, clique do meio ou direito remove todos, clicar no desktop limpa |
| Arrastar um widget (botão esquerdo, no desktop) | Move na grade; guias aparecem no meio da tela |
| Clique do meio ou direito num widget | Remove o widget, com animação (volta pelo `SUPER+P`, aba Widgets) |
| Passar o mouse num quadrado do widget do GitHub | Mostra as contribuições do dia |

## Barra de título das janelas (hyprbars e winsnap)

| Ação | Efeito |
|---|---|
| Botão vermelho | Fecha a janela |
| Botão amarelo | Minimiza a janela |
| Botão verde | Alterna entre solta e encaixada, mantendo a posição |
| Clique duplo na barra | Maximiza ou restaura |
| Clique do meio na barra | Fecha a janela |
| Arrastar a barra até a borda da tela | Encaixa em metade, quarto ou tela inteira |
| Botão ☰ (direita da barra) | Menu da janela: sempre no topo, fixar em todos os workspaces, mover para workspace, encaixar, transparência, screenshot/gravar a janela, informações (clique copia), forçar fechamento |

## Waybar

Padrão dos ícones com menu (waytile): clique esquerdo abre o menu **na hora**, abaixo do mouse; clique do meio e clique direito fazem a ação rápida (ligar/desligar, silenciar, alternar). Clicar de novo no ícone fecha o menu. O clique duplo não tem função. Menus com um gerenciador têm "Open manager".

A barra fica **encostada no topo da tela**: jogar o mouse até a borda de cima já acerta os ícones.

**Bandeja**: o chevron `‹` à esquerda do ícone de rede guarda GitHub, atualizações, processos, sistema, Bluetooth e brilho. Clique abre a bandeja (os ícones aparecem à esquerda do chevron); outro clique fecha. Fechada, a cor do chevron avisa: vermelho = CI falhando ou sistema crítico, laranja = sistema alto, ciano = atualizações ou algo no GitHub, cinza = tudo normal. Os menus de dentro também abrem pelos atalhos abaixo e por linhas dentro de outros menus ("Bluetooth" no Wi-Fi, "Display" no som, "Processes" no sistema).

| Atalho | Menu (abre no canto direito, abaixo dos ícones; de novo fecha) |
|---|---|
| `SUPER+ALT+A` | Som: saídas, entradas, mudo, volume |
| `SUPER+ALT+W` | Wi-Fi e VPN |
| `SUPER+ALT+B` | Bluetooth |
| `SUPER+ALT+D` | Tela: brilho, luz noturna e agenda |
| `SUPER+ALT+E` | Bateria e perfil de energia |
| `SUPER+ALT+N` | Notificações |
| `SUPER+ALT+S` | Sistema: CPU, RAM, disco, apps |
| `SUPER+ALT+P` | Processos: contêineres, emuladores, servidores |
| `SUPER+ALT+C` | Relógio, calendário e previsão do tempo |
| `SUPER+ALT+F` | Notas do Feather |
| `SUPER+ALT+G` | GitHub: CI falhando, revisões pedidas, seus PRs, notificações |
| `SUPER+ALT+U` | Atualizações do sistema (pacman e AUR) |
| `SUPER+ALT+O` | Inicialização: apps da sessão e serviços do boot |

| Ação | Efeito |
|---|---|
| Rolagem sobre o ícone de volume (ou de brilho, na bandeja) | Ajusta o valor e mostra o aviso na tela |
| Clique no ícone de volume | Menu de som: silenciar, volume, microfone, "Phone audio", escolher saída e entrada, "Fix audio" quando o som trava, "Open manager" (pavucontrol), linha "Display" |
| Clique do meio ou direito no ícone de volume | Silencia |
| Clique no ícone de rede | Menu do Wi-Fi: ligar/desligar, VPN (Proton, servidor mais rápido), redes com sinal, conectar (pede senha se preciso), desconectar, esquecer, "Open manager" (nmtui), linha "Bluetooth" |
| Clique do meio ou direito no ícone de rede | Liga ou desliga o Wi-Fi |
| Clique no chevron (bandeja) | Abre ou fecha a bandeja |
| Clique no ícone do sistema (coração, na bandeja) | Menu do sistema: RAM, disco, CPU, GPU NVIDIA, ventoinhas, apps mais pesados com Reset/Close/Force kill, "Open manager" (btop), linha "Processes" |
| Clique direito no ícone do sistema | Abre o btop (de novo fecha) |
| Clique no ícone de Bluetooth (na bandeja) | Menu do Bluetooth: liga/desliga, dispositivos pareados, conectar/desconectar, "Open manager" (blueman) |
| Clique do meio ou direito no ícone de Bluetooth | Liga ou desliga o Bluetooth |
| Clique no ícone de processos (na bandeja) | Menu de processos: iniciar os parados, parar e reiniciar os rodando (contêineres); seções Containers, Emulators e Servers com ações por linha |
| Clique do meio ou direito no ícone de processos | Para os contêineres rodando; inicia os parados quando nenhum roda |
| Clique num lançador do centro (Firefox, VSCodium, nvim, FilmCraft) | Foca a janela do app (cliques seguidos alternam entre as janelas dele); só abre se não houver nenhuma |
| Clique do meio num lançador | Abre uma nova janela do app |
| Clique no ícone do WhatsApp (verde = mensagens não lidas) | Abre o ZapAngel; de novo esconde a janela (continua recebendo mensagens) |
| Clique no ícone da pena (Feather) | Menu das notas: nova nota, switch "Show notes", "All notes" e uma linha por nota |
| Clique do meio ou direito no ícone da pena | Mostra ou esconde todas as notas (o ícone fica cinza enquanto escondidas) |
| Clique no ícone de brilho (na bandeja) | Menu de tela: luz noturna, temperatura e agenda (sliders), brilho (slider) |
| Clique do meio ou direito no ícone de brilho | Liga ou desliga a luz noturna na hora (a agenda 19:00–07:00 retoma no próximo horário) |
| Clique na câmera (direita) | Começa ou para a gravação de tela; clique direito alterna o áudio: nenhum → microfone → sistema |
| Clique no mascote do Claude Code (à esquerda da barra) | Abre o Claude Code num kitty (classe `claude-code`) |
| Arrastar um mascote do Claude Code | Fica pendurado no ponteiro, pela tela toda; solto num trecho vazio da barra cai ali, solto abaixo dela cai na barra de título da janela embaixo, ou até a borda de baixo da tela (vira a casa dele até a sessão fechar); solto sobre um ícone, continua preso até o ponteiro chegar num vazio. Clicar sem arrastar abre o Claude Code |
| Clique no ícone da bateria | Menu da bateria: nível e tempo restante, perfil de energia, consumo, saúde, limite de carga, "Always on" |
| Clique do meio ou direito no ícone da bateria | Alterna o perfil de energia: power-saver → balanced → performance |
| Clique no sino | Menu de notificações: não perturbe, "Clear all", cartões (o ✕ de cada um apaga só ela; tecla Delete também) |
| Clique do meio ou direito no sino | Liga ou desliga o modo não perturbe |
| Clique no relógio (hora · clima) | Menu do relógio: relógio grande em ASCII, calendário do mês, data por extenso e, rolando, a previsão do tempo (condição atual, próximas horas, próximos dias) |
| Clique no ícone do GitHub (vermelho = CI falhando, ciano = revisão pedida; some sem nada) | Menu do GitHub: abrir notificações, marcar todas como lidas, atualizar; seções Failing CI, Review requested, Your pull requests e Notifications (escolher abre no navegador) |
| Clique do meio ou direito no ícone do GitHub | Consulta o GitHub agora |
| Clique no ícone de atualizações (some sem pendências) | Menu de atualizações: "Update system" (yay -Syu no kitty), "Check now", pacotes por origem |
| Clique do meio ou direito no ícone de atualizações | Consulta as atualizações agora |
| Ícone de microfone ou tela (privacidade) | Aparece só enquanto algum app usa o microfone (laranja) ou compartilha a tela (vermelho) |
| Clique no botão vermelho (power) | Waytile Power: desligar, reiniciar, bloquear, suspender, hibernar, sair (as que encerram a sessão e a hibernação pedem uma segunda escolha) |
| Clique direito em qualquer espaço vazio da barra | Waytile de configurações abaixo do mouse: Reset waybar (reinicia), Open btop, switch "Window snapping" (desligado = autotiling padrão do Hyprland, `SUPER+setas` movem o foco e `SUPER+V` alterna flutuante; ligado = winsnap); de novo fecha |

## Waydeck (painel de apps, toque no SUPER)

| Ação | Efeito |
|---|---|
| Digitar | Busca em todos os apps instalados e nos arquivos recentes |
| `Cima` / `Baixo` / `Tab` | Andam pelos resultados da busca; sem busca, `Baixo` entra nos ícones |
| `Enter` / clique | Abre o resultado ou o app |
| Clique direito num arquivo recente | Abre a pasta do arquivo |
| `Esc` | Limpa a busca, depois sai do modo de edição, depois fecha |
| Lápis | Modo de edição: ícone e cor da seção, título, ordem, apagar (dois cliques), "Add app", "New section" |
| Pasta | Abre `~/.config/waydeck/sections` (um arquivo `.toml` por seção) |
| Clicar numa janela, `SUPER+R` ou um waytile | Fecha o waydeck |

## VSCodium

Esquema igual ao do VS Code no Windows.

| Atalho | Ação |
|---|---|
| `ALT+setas para cima/baixo` | Move a linha (padrão do editor) |
| `ALT+SHIFT+setas para cima/baixo` | Copia a linha para cima/baixo |
| `CTRL+ALT+setas para cima/baixo` | Adiciona cursor acima/abaixo |
| `CTRL+Q` | Seletor de painéis da barra lateral; com `CTRL` pressionado, `Q` avança (não fecha o programa) |
| `CTRL+B` | Mostra ou oculta a barra lateral; ao ocultar, o foco volta para o editor |
| `CTRL+'` | Mostra ou oculta o terminal integrado |
| `CTRL+SHIFT+'` | Novo terminal integrado |
| `CTRL+K CTRL+Z` | Modo zen |
| `CTRL+ALT+P` | Executa o arquivo Python no terminal |
| `SHIFT+ENTER` no terminal integrado | Envia nova linha (usado pelo Claude Code) |

## Neovim

Líder = `Espaço` (o which-key mostra as opções ao digitar o líder). Esquema híbrido: movimentos do vim mais os atalhos do VSCodium mais usados.

| Atalho | Ação |
|---|---|
| `ALT+setas para cima/baixo` | Move a linha ou a seleção (modos normal, inserção e visual) |
| `ALT+SHIFT+setas para cima/baixo` | Copia a linha ou a seleção |
| `CTRL+S` | Salva (todos os modos) |
| `CTRL+/` | Comenta/descomenta a linha ou a seleção |
| `CTRL+P` / `Espaço Espaço` | Procura arquivo (picker inteligente) |
| `CTRL+SHIFT+P` | Paleta de comandos |
| `CTRL+SHIFT+F` / `Espaço f g` | Busca no projeto |
| `CTRL+B` / `Espaço e` | Árvore de arquivos lateral |
| `-` / `Espaço o` | Diretório pai no oil (edita o diretório como texto) / oil flutuante |
| `CTRL+'` | Terminal flutuante (também sai dele) |
| `CTRL+,` / `Espaço a c` | Abre/fecha o Claude Code |
| `Shift+H` / `Shift+L` | Buffer anterior / próximo (abas) |
| `CTRL+H/J/K/L` | Move o foco entre janelas |
| `Espaço b d` / `Espaço b o` | Fecha o buffer / os outros buffers |
| `Espaço \|` / `Espaço -` | Divide a janela à direita / abaixo |
| `Esc` (duas vezes) no terminal | Sai do modo terminal |
| `Espaço q q` | Sai de tudo |

### Código (LSP)

| Atalho | Ação |
|---|---|
| `gd` / `gD` / `gi` / `gy` / `gr` | Definição / declaração / implementações / tipo / referências |
| `K` | Documentação sob o cursor |
| `CTRL+K` (inserção) | Ajuda de assinatura |
| `F2` / `Espaço c r` | Renomeia o símbolo |
| `CTRL+.` / `Espaço c a` | Ação de código |
| `Espaço c f` | Formata (também ao salvar; `Espaço u f` liga/desliga) |
| `Espaço c s` / `Espaço c S` | Símbolos do arquivo / do projeto |
| `Espaço c d` | Diagnóstico da linha |
| `Espaço x x` / `Espaço x X` | Diagnósticos do arquivo / do projeto |
| `Enter` no completar | Aceita; `CTRL+Espaço` abre; `Tab` pula campos de snippet |
| `]h` / `[h` | Próximo / anterior trecho alterado (git) |
| `gsa` / `gsd` / `gsr` | Adiciona / remove / troca delimitadores (surround) |

### Busca, git, debug

| Atalho | Ação |
|---|---|
| `Espaço f f/b/r/p/h/k/d/u` | Arquivos / buffers / recentes / projetos / ajuda / atalhos / diagnósticos / histórico de undo |
| `Espaço f w` | Palavra sob o cursor no projeto |
| `Espaço /` | Busca no buffer |
| `Espaço g g` | Lazygit |
| `Espaço g d` / `Espaço g H` / `Espaço g q` | Diff do repositório / histórico do arquivo / fecha o diffview |
| `Espaço g h s/r/p/b` | Stage / reset / preview / blame do trecho |
| `F5` / `Shift+F5` | Inicia ou continua / para a depuração |
| `F9` / `F10` / `F11` / `Shift+F11` | Breakpoint / passo sobre / dentro / fora |
| `Espaço d u` / `Espaço d e` | Painel de debug / avalia a expressão |

### Claude Code (claudecode.nvim)

| Atalho | Ação |
|---|---|
| `Espaço a f` | Foca o Claude |
| `Espaço a r` / `Espaço a C` | Retoma uma sessão / continua a última |
| `Espaço a b` | Adiciona o arquivo atual ao contexto |
| `Espaço a s` (visual) | Envia a seleção; na árvore/oil, adiciona o arquivo |
| `Espaço a a` / `Espaço a d` | Aceita / recusa o diff proposto |

### Java e Arduino

| Atalho | Ação |
|---|---|
| `Espaço j o/v/c/m` | Organiza imports / extrai variável / constante / método |
| `Espaço j t` / `Espaço j n` | Roda os testes da classe / o teste mais próximo |
| `Espaço j r` | Reinicia o jdtls |
| `Espaço r c` / `Espaço r u` | Arduino: compila / compila e envia |
| `Espaço r m` | Arduino: monitor serial |
| `Espaço r b` / `Espaço r p` / `Espaço r l` | Arduino: escolhe placa / porta / instala biblioteca |

### UI

| Atalho | Ação |
|---|---|
| `Espaço u h` / `Espaço u n` / `Espaço u c` | Inlay hints / histórico de notificações / esquemas de cor |

## Pixelangel (editor de sprites, ~/code/pixelangel)

| Atalho | Ação |
|---|---|
| `M` / `V` | Seleção retangular / mover |
| `B` / `E` / `G` | Lápis / borracha / balde |
| `L` / `U` / `I` | Linha / retângulo / conta-gotas |
| `SHIFT` arrastando | Linha trava em 0°/45°/90°; retângulo e seleção viram quadrados |
| Arrastar dentro da seleção (ferramenta de seleção) | Move os pixels selecionados |
| `CTRL+A` / `CTRL+D` / `Delete` | Seleciona tudo / tira a seleção / apaga os pixels selecionados |
| `SHIFT+N` / `CTRL+J` / `CTRL+E` | Nova camada / duplica a camada / mescla com a de baixo |
| `CTRL+SHIFT+cima` / `CTRL+SHIFT+baixo` | Sobe / desce a camada ativa |
| `ALT+cima` / `ALT+baixo` | Ativa a camada de cima / de baixo |
| `F2`, clique duplo na camada | Propriedades da camada (nome, opacidade) |
| `Esquerda` / `Direita`, `Home` / `End` | Frame anterior / próximo, primeiro / último |
| `Enter` | Toca / para a animação (em loop na tag do frame atual, se houver) |
| `ALT+N` / `ALT+SHIFT+N` / `ALT+C` | Novo frame (cópia) / novo frame vazio / apaga o frame |
| `CTRL+SHIFT+esquerda` / `CTRL+SHIFT+direita` | Move o frame ativo para a esquerda / direita |
| `F3` | Onion skin (frame anterior em rosa, próximo em ciano) |
| Clique duplo no número do frame | Propriedades do frame (duração) |
| `SHIFT`+clique nos números dos frames | Seleciona um intervalo de frames (usado pela nova tag) |
| `ALT+T` | Nova tag sobre os frames selecionados |
| Clique / clique duplo numa tag | Seleciona seus frames / propriedades da tag |
| Clique esquerdo / direito | Pinta com a cor de frente / de fundo |
| `ALT+clique` | Pega a cor com qualquer ferramenta |
| `X` | Troca as cores de frente e de fundo |
| `[` / `]` | Diminui / aumenta o pincel |
| Rolagem, `+` / `-` | Zoom no ponteiro |
| `1` / `0` | Tamanho real / ajustar à tela |
| Botão do meio arrastando, `Espaço`+arrastar | Move a vista |
| `CTRL+'` | Liga/desliga a grade de pixels |
| `CTRL+Z` / `CTRL+SHIFT+Z`, `CTRL+Y` | Desfaz / refaz |
| `CTRL+N` / `CTRL+O` / `CTRL+S` / `CTRL+SHIFT+S` | Novo / abrir / salvar (.pxa) / salvar como |
| `CTRL+SHIFT+E` | Exporta o frame atual como PNG |
| `CTRL+SHIFT+G` | Exporta um GIF animado (todos os frames ou uma tag, com escala) |
| `CTRL+Q` | Fecha (pergunta se há alterações não salvas) |
| `Esc` | Cancela o arrasto em andamento (traço, seleção, mover) |

## Vitral (navegador de wallpapers, ~/code/vitral)

| Atalho | Ação |
|---|---|
| `Tab` / `SHIFT+Tab`, `1`..`4` | Troca a aba: Desktop, Lock, Greeter, GRUB |
| `esquerda` / `direita` ou `h` / `l`, `Home` / `End` | Navegam pela faixa (no Desktop, já aplica como preview) |
| `Enter` / clique duplo | Confirma: grava a escolha no alvo da aba |
| `Esc` / clique fora da faixa | Fecha e volta ao wallpaper salvo do desktop |
| `/` | Filtra por nome |
| `p` (aba Lock) | Fecha e roda o hyprlock para testar |
| Clique / rolagem | Seleciona / rola a faixa |

## Outros programas

| Programa | Atalho ou ação | Efeito |
|---|---|---|
| Firefox | `CTRL+Q` | Desativado (não fecha o navegador) |
| Thunar | Menu de contexto | Open Terminal Here, Open in Neovim, Copy Path, Open as Root, Edit as Root |
| kitty | `CTRL+SHIFT+V` | Cola |
| Clawd (app dos mascotes) | `1` / `2` / `3`, `q` ou `Esc` | Abas claudes / personalities / behavior; fecha |

## Feather (notas autoadesivas)

Atalhos dentro de uma nota (o `SUPER+N` e o `SUPER+SHIFT+N` estão na seção Hyprland).

| Atalho | Ação |
|---|---|
| `CTRL+N` | Nova nota |
| Clique do meio no cabeçalho | Fecha a nota (continua salva) |
| `CTRL+W` | Fecha a nota (continua salva; reabre pela "All notes" ou pelo menu da waybar) |
| `CTRL+D` | Apaga a nota (vai para a lixeira, com desfazer) |
| `CTRL+B` / `CTRL+I` / `CTRL+SHIFT+X` | Negrito / itálico / riscado na seleção |
| `CTRL+L` | Alterna a caixa de seleção da linha (`- [ ]` / `- [x]`) |
| `CTRL+SHIFT+L` | Alterna o marcador de lista `- ` da linha |
| `CTRL+Z` / `CTRL+SHIFT+Z` | Desfaz / refaz |
| `CTRL+F` | Abre a "All notes" com o foco na busca |
| `Esc` | Tira o foco do texto (na "All notes": limpa a busca, depois fecha) |
| `Enter` numa lista | Continua a lista; numa linha de lista vazia remove o marcador |
| Clique em `[ ]` / `[x]` | Alterna a caixa sem mover o cursor |
| `CTRL`+clique num link | Abre o link |
| Clique duplo no cabeçalho | Recolhe ou expande a nota |
| Arrastar o cabeçalho / o canto inferior direito | Move / redimensiona (`SUPER`+botões do mouse também funcionam) |
| `@ 18:00` ou `@ 2026-11-12 09:00` numa linha | Lembrete: notificação laranja no horário; clicar abre a nota |