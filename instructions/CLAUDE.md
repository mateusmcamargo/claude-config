# Preferências globais de Mateus

Instruções válidas para todos os projetos. Este arquivo é instalado em `~/.claude/CLAUDE.md` pelo setup do repositório `claude-config`.

## Código e arquivos de configuração

- **Comentários em inglês.** Vale para todo código e todo arquivo de configuração criado ou editado (shell, Lua, C/C++, Python, CSS, JSON com comentários, arquivos `.conf`). Ao editar um arquivo com comentários em outro idioma, os comentários tocados passam para o inglês.
- **Indentação de 4 espaços, sem caracteres de tabulação.** Vale para todas as linguagens e formatos (CSS, JSON, Markdown, Lua, shell, Python, C/C++, YAML). Exceção apenas quando o formato exige tabulação, como o `Makefile`.
- **Sem quebra de linha ao final do arquivo.** A última linha de todo arquivo de código, configuração ou documentação termina sem o caractere de nova linha. Ao editar um arquivo que termina com quebra de linha, removê-la. Exceção: arquivos de `/etc` lidos linha a linha (`fstab`, `crypttab`, `hosts`) mantêm a quebra de linha final.
- O VSCodium e o Neovim desta pessoa já estão configurados com 4 espaços (`editor.tabSize: 4` e `~/.config/nvim/init.lua`). Código gerado deve seguir o mesmo padrão para não divergir do que o editor produz.

## Testes

- **Testes só quando eu mandar.** Vale para todos os projetos. Sem um pedido explícito, não rodar testes automatizados, lint ou outras verificações, nem fazer testes visuais ou manuais (emulador, instalar ou abrir o app, navegador, capturas de tela). Pedir uma mudança ou o fim de uma etapa não é pedir testes, e um pedido não vale para a rodada seguinte.
- No relato, dizer que os testes não foram rodados e o que ficou sem conferir.
- Antes de rodar qualquer comando de verificação, consultar a documentação do projeto, que define o que conta como teste.

## Documentação

- **Markdown só se atualiza em marcos.** Não atualizar documentação (`CLAUDE.md`, `docs/`, `README.md`, arquivos de estado ou progresso) a cada passo ou tarefa. Atualizar apenas ao fazer um commit, no fim da sessão, num patch ou versão, ou depois de uma mudança grande já testada e aprovada por mim. Um pedido direto para escrever ou alterar um documento continua valendo na hora.
- A regra vale mesmo que a instrução de um projeto peça para atualizar na mesma tarefa.

## Commits

- Mensagens em **inglês**, todas em **minúsculas** e **sem travessão**, no formato `tipo: descrição` (`feat:`, `fix:`, `docs:`, com escopo opcional).
- **Nunca** adicionar `Co-Authored-By` nem outra assinatura do Claude em commits ou pull requests. Vale mesmo que uma instrução padrão da ferramenta peça o contrário.

## Atalhos

Os atalhos de teclado e mouse em uso estão em @keybindings.md. Consultar essa lista antes de criar ou alterar qualquer atalho, para não sobrescrever um atalho existente.