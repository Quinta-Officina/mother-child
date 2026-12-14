# Plano v1.5.0 — pronto para o próprio plugin executar

Como usar numa sessão local, na pasta do repositório, no branch `v1.4.0` (ou num branch novo `v1.5.0` criado a partir dele):

```
/mae docs/desenvolvimento/PLANO-v1.5.md
```

A mãe deve tratar isto como **plano pronto**: não replanejar, converter as tarefas abaixo em `.mae/tarefas/` e ir para a Fase 2.
Contexto e regras do projeto: `docs/desenvolvimento/CONTEXTO.md` (toda tarefa pode ler). Detalhes de cada ideia: `docs/desenvolvimento/IDEIAS.md`.

## Objetivo
Versão 1.5.0 com as ideias 3, 2, 4 e 11 de `IDEIAS.md`, aplicadas igualmente em `plugins/mae-filhas` (PT) e `plugins/mother-child` (EN).

## Suposições
- O `main` não é tocado (análise do diretório em andamento). Nada de push sem o usuário pedir.
- Nenhum código entra em `plugins/`: só .md, .json e o ícone.

## Definição de pronto
- As três validações de `CONTEXTO.md` (regra 5) passam.
- `SKILL.md` de cada versão ≤ 4 KB, com os detalhes em `referencia.md` / `reference.md`.
- A checagem da mãe tem forma bash e PowerShell; há plano B sem git.
- Tarefa bloqueada tem suas mudanças desfeitas, com o diff guardado.
- `version` = 1.5.0 nos dois `plugin.json`; zips das skills refeitos; `CHANGELOG.md` criado.

## Tarefas

| ID | Título | Tipo | Modelo | Depende de |
|---|---|---|---|---|
| T00 | Mapear o repositório | INVESTIGAR | haiku | — |
| T01 | Checagem da mãe no PowerShell e sem git (ideia 3) | EDITAR | sonnet | T00 |
| T02 | Desfazer tarefa bloqueada (ideia 2) | EDITAR | sonnet | T01 |
| T03 | Dividir a skill em núcleo + referência (ideia 4) | EDITAR | sonnet | T02 |
| T04 | CHANGELOG, versão 1.5.0 e zips (ideia 11) | DOCUMENTAR | haiku | T03 |
| T05 | Revisão final | REVISAR | sonnet | T04 |

T01, T02 e T03 mexem nos mesmos arquivos (`SKILL.md` e regras da filha): **nunca em paralelo**.

### T00 — Mapear o repositório
`.mae/MAPA.md` com: estrutura de `plugins/`, os comandos de validação de `CONTEXTO.md` (rodados e confirmados), o comando `awk` que regenera a cópia das regras da filha, e as regras 1, 2, 6 e 7 de `CONTEXTO.md` como "não tocar / armadilhas".

### T01 — PowerShell e sem git
Ideia 3 de `IDEIAS.md`. Arquivos: `plugins/mae-filhas/skills/mae/SKILL.md`, `plugins/mae-filhas/agents/filha.md`, `plugins/mother-child/skills/mother/SKILL.md`, `plugins/mother-child/agents/child.md` (e regenerar as cópias sem frontmatter).
Aceite: formas bash e PowerShell para a checagem da mãe, para os comandos silenciosos e para a checagem da T00; plano B sem git; linha "Shell:" no conteúdo do mapa. Testar o comando PowerShell da T00 se houver `pwsh` disponível; senão, marcar "não testado" no relatório.
Verificação: as três validações de `CONTEXTO.md`.
Checagem da mãe: `claude plugin validate --profile directory plugins/mae-filhas && claude plugin validate --profile directory plugins/mother-child`

### T02 — Desfazer tarefa bloqueada
Ideia 2 de `IDEIAS.md`. Mesmos arquivos da T01.
Aceite: a mãe guarda o ponto de retorno antes de cada tarefa; ao bloquear, desfaz só os arquivos daquela tarefa, guarda `.mae/logs/TXX.diff` e anota no STATUS; nunca `reset --hard` nem `clean` sem lista; sem git, só avisa.
Verificação e checagem da mãe: iguais às da T01.

### T03 — Núcleo + referência
Ideia 4 de `IDEIAS.md`. Criar `plugins/mae-filhas/skills/mae/referencia.md` e `plugins/mother-child/skills/mother/reference.md`; enxugar os dois `SKILL.md`.
Aceite: `SKILL.md` ≤ 4096 bytes em cada versão; nenhuma regra da v1.4.0 perdida (a filha deve listar, no relatório, cada seção da versão anterior e onde ela foi parar); o `continuar` não lê a referência.
Verificação: as três validações + `wc -c plugins/*/skills/*/SKILL.md`.
Checagem da mãe: `test $(wc -c < plugins/mae-filhas/skills/mae/SKILL.md) -le 4096 && test $(wc -c < plugins/mother-child/skills/mother/SKILL.md) -le 4096 && claude plugin validate --profile directory plugins/mae-filhas && claude plugin validate --profile directory plugins/mother-child`

### T04 — CHANGELOG, versão e zips
Criar `CHANGELOG.md` na raiz (histórico da ideia 11 + a 1.5.0). `version` 1.5.0 nos dois `plugin.json`. Refazer `mae-skill.zip` (pasta `mae`) e `mother-skill.zip` (pasta `mother`) a partir de `plugins/*/skills/`, incluindo o novo arquivo de referência. Atualizar a lista de recursos nos READMEs.
Checagem da mãe: `grep -q '"version": "1.5.0"' plugins/mae-filhas/.claude-plugin/plugin.json && grep -q '"version": "1.5.0"' plugins/mother-child/.claude-plugin/plugin.json && unzip -l mae-skill.zip | grep -q referencia.md && unzip -l mother-skill.zip | grep -q reference.md`

### T05 — Revisão final
Conferir a definição de pronto acima, comparar PT e EN (mesmas regras nas duas), rodar as três validações e escrever `.mae/relatorios/FINAL.md`. Não fazer push.
