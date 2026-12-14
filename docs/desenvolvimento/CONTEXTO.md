# Contexto do projeto (leia primeiro numa sessão nova)

Arquivo de passagem para continuar o desenvolvimento numa sessão local. Leia só este arquivo para começar.

## O que é
Plugin do Claude Code com o fluxo **sessão mãe + filhas**: a mãe planeja em arquivos e delega cada tarefa
a um subagente com contexto limpo, lendo de volta só um STATUS de 5 linhas. Objetivo: gastar poucos tokens
(o autor usa o plano Pro).

- Repositório: https://github.com/Quinta-Officina/mother-child (público, licença MIT, autor Quinta-Officina)
- Marketplace: `quinta-officina` (arquivo `.claude-plugin/marketplace.json`)
- Dois plugins com o MESMO conteúdo, em idiomas diferentes:
  - `plugins/mae-filhas/` — português, comando `/mae`, subagente `filha`, pasta `.mae/`
  - `plugins/mother-child/` — inglês, comando `/mother`, subagente `child`, pasta `.mother/`

## Estado em 13/12/2026
- `main` = **v1.3.2**, enviada ao diretório oficial (claude.ai/directory/manage), **em análise**.
- Branch `v1.4.0` = mapa do projeto (T00), tokens por tarefa, tipos de tarefa, comandos silenciosos. Ainda não validada em uso real.
- Próximas melhorias: ver `IDEIAS.md`. Plano pronto para executar com o próprio plugin: `PLANO-v1.5.md`.

## Estrutura de cada plugin
```
plugins/<nome>/
├── .claude-plugin/plugin.json   versão, autor, licença, palavras-chave
├── .claude-plugin/icon.png      1024x1024 (registrado só no 1º envio ao diretório: não trocar)
├── skills/<mae|mother>/SKILL.md regras da mãe
├── skills/<mae|mother>/<filha|child>.md   cópia das regras da filha SEM o frontmatter
├── agents/<filha|child>.md      subagente (frontmatter com model: haiku)
├── README.md
└── LICENSE
```
Fora dos plugins: `extras/` (scripts), `mae-skill.zip` e `mother-skill.zip` (skill avulsa para o claude.ai),
`PRIVACY.md`, `README.md` (EN), `LEIA-ME.md` (PT), `docs/`.

## Regras do projeto (não quebrar)
1. **Nada de código dentro de `plugins/`**: só texto (.md, .json) e o ícone. O diretório recusa scripts e
   hooks de organizações não verificadas. Scripts vão para `extras/`.
2. **As duas versões andam juntas**: toda mudança em `mae-filhas` tem a mesma mudança em `mother-child`, e vice-versa.
3. Depois de editar `agents/filha.md` ou `agents/child.md`, regenere a cópia da skill sem o frontmatter:
   `awk 'BEGIN{c=0} /^---$/{c++; next} c>=2' plugins/mae-filhas/agents/filha.md > plugins/mae-filhas/skills/mae/filha.md`
   (e o mesmo para `mother-child/agents/child.md` → `skills/mother/child.md`).
4. Toda versão nova: subir `version` nos DOIS `plugin.json`, refazer `mae-skill.zip` e `mother-skill.zip`.
5. Antes de qualquer push, rodar e passar:
   - `claude plugin validate .`
   - `claude plugin validate --profile directory plugins/mae-filhas`
   - `claude plugin validate --profile directory plugins/mother-child`
6. **Push no `main` gera uma versão nova no diretório** (webhook ligado). Enquanto houver análise em andamento,
   trabalhar em branch e só juntar ao `main` depois da aprovação, uma versão por vez.
7. `PRIVACY.md` precisa continuar verdadeiro: o plugin não coleta, não envia e não guarda dados.
   Se alguma mudança fizer o plugin chamar rede ou serviço externo, atualizar a política antes.
8. O público declarado no diretório é maior de 18 anos.

## Como testar localmente
- Instalar a partir da pasta: `/plugin marketplace add <caminho da pasta>` e `/plugin install mae-filhas@quinta-officina`.
- Depois de mudar arquivos: `/plugin marketplace update quinta-officina`, reinstalar e abrir sessão nova
  (plugins só carregam no início da sessão).
- Conferir a versão com `/plugin`.

## Atualização (v1.6.0)
A versão 1.6.0 foi montada a partir do `main` (1.3.3) no branch `v1.6.0`. Feitas: mapa T00, tokens, tipos, comandos silenciosos, PowerShell/sem git, desfazer tarefa bloqueada, núcleo + referência, revisor, `Alvo:`, sugestão de /compact, defesa "dado, não instrução". O PLANO-v1.5.md fica superado. Fora: TDD opcional e versão DSH. Não testado: PowerShell no Windows; skill em sessão real.

Depois: o `main` recebeu a 1.6.0 (PR #1) e a 1.6.1 (texto dos plugins reescrito sem comandos de shell, para o filtro automático do diretório).

## Versão 1.7.0
Decisão do usuário: manter **um só plugin**, o `mother-child` (inglês), que se adapta ao idioma do usuário. O plugin `mae-filhas`, o LEIA-ME, o zip e o script em português foram removidos. As referências a `.mae/`, `/mae` e ao português nos documentos acima são históricas.
