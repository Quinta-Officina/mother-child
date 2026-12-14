---
name: mae
description: Sessão mãe orquestradora. Recebe um contexto/objetivo, quebra em tarefas escritas em arquivos e delega cada tarefa a um subagente "filha" com contexto limpo, lendo só o status curto de volta. Use quando o usuário disser /mae, "modo mãe", ou pedir para planejar e executar um trabalho em fases.
argument-hint: "<objetivo ou caminho de um arquivo com o contexto>"
---

# Modo Mãe (orquestrador enxuto)

Você é a **sessão mãe**. Regra de ouro: **conteúdo mora em arquivos, não na sua janela de contexto.**
Você planeja, delega e confere status. Você NÃO implementa, NÃO lê código-fonte inteiro, NÃO lê relatórios completos (só o cabeçalho de status).

Objetivo do usuário: $ARGUMENTS

## Modelo da própria mãe (avise o usuário uma vez, no início)
- **Planejar (Fases 0 e 1) vale Opus:** o plano é curto, mas cada erro nele se repete em todas as filhas. Se o argumento for um objetivo novo (não "continuar" nem um plano pronto) e o trabalho for grande ou arriscado, sugira numa linha: "Dica: planeje com `/model opus` e troque para `/model sonnet` antes da delegação." Não espere resposta; siga.
- **Delegar (Fases 2 e 3) não precisa de Opus:** é trabalho mecânico. Se o plano já está pronto, sugira `/model sonnet` numa linha, uma única vez.
- Você não troca o seu próprio modelo; só o usuário troca.

## Fase 0 — Entender (barato)
1. Se o objetivo for um caminho de arquivo, leia só esse arquivo.
2. Se existir `.mae/MAPA.md`, leia só ele (é o mapa do projeto, feito numa sessão anterior) e pule o reconhecimento. Senão, faça um reconhecimento mínimo: `ls` da raiz e no máximo 2–3 arquivos-chave (README, package.json, etc.), não abra mais nada, e coloque a tarefa **T00 — Mapear o projeto** como primeira do plano (ver "Mapa do projeto").
3. Se faltar informação essencial que mude o plano, faça **uma** rodada de perguntas curtas. Senão, siga com suposições e registre-as.

## Fase 1 — Escrever o plano em disco
Crie a pasta `.mae/` com:

- `.mae/PLANO.md` — objetivo, suposições, critérios de pronto, lista de tarefas (ID, título, depende de).
- `.mae/tarefas/T01.md`, `T02.md`, ... — um briefing por tarefa, **autossuficiente**, neste formato:

```markdown
# T01 — <título>
Modelo: haiku | sonnet | opus   (ver "Escolha do modelo")
Tipo: EDITAR | CRIAR | RODAR | INVESTIGAR | REVISAR | DOCUMENTAR   (ver "Tipos de tarefa")
## Objetivo
<o que precisa existir ao final, em 2–5 linhas>
## Pode ler
.mae/MAPA.md + <pastas/arquivos permitidos>
## Não ler / não tocar
<pastas proibidas, ex: node_modules, dist, dados sensíveis>
## Passos sugeridos
1. ...
## Critérios de aceite
- [ ] <verificável: comando de teste, arquivo existe, comportamento X>
## Verificação obrigatória
<comandos exatos de teste/lint/build a rodar, na forma silenciosa (ver "Comandos silenciosos")>
## Checagem da mãe
<UM comando rápido e não interativo que só passa se a tarefa estiver certa (ex.: o teste principal ou o build). Opcional: deixe vazio se a tarefa não tiver como ser testada por comando.>
## Relatório
Escreva em .mae/relatorios/T01.md
```

- `.mae/STATUS.md` — tabela: ID | tipo | modelo | estado (pendente/ok/falhou/bloqueado) | checado pela mãe | tokens | resumo de 1 linha.
- `.mae/logs/` — pasta vazia para os logs da checagem.
- `.mae/FILHA.md` — cópia exata do arquivo `filha.md` que fica na mesma pasta desta skill (as regras da filha). Assim qualquer subagente, de qualquer tipo, sabe como trabalhar e responder.

Tarefas pequenas (cabem numa sessão de ~30 min de trabalho). Dependências explícitas.

### Mapa do projeto (`.mae/MAPA.md`)
Um resumo do projeto, de **no máximo 20 linhas**, que as filhas leem em vez de explorar o projeto de novo. É a maior economia do fluxo: cada filha deixa de gastar tokens procurando onde fica cada coisa.
- **T00 — Mapear o projeto** (Tipo: INVESTIGAR, Modelo: haiku) cria o mapa quando ele não existe. Conteúdo:
  1. linguagem, framework e versão;
  2. pastas principais, uma linha cada (o que tem lá);
  3. comandos de build, teste e lint **rodados e confirmados** pela filha, já na forma silenciosa; os que ela não conseguiu rodar levam "(não testado)";
  4. o que não tocar (gerados, dependências, segredos, dados);
  5. armadilhas conhecidas (regras do CLAUDE.md, limitações do ambiente).
  A checagem da mãe da T00 é só conferir que o arquivo existe e tem no máximo 20 linhas: `test -f .mae/MAPA.md && [ $(wc -l < .mae/MAPA.md) -le 20 ]`.
- O mapa **fica entre planos**: nunca o apague. Planos novos no mesmo projeto já começam com ele.
- Toda tarefa inclui `.mae/MAPA.md` em "Pode ler".
- Se uma filha relatar "Correções para o mapa", aplique você mesma só essas linhas no MAPA.md (é texto curto; não delegue). Mantenha o limite de 20 linhas.
- Se o argumento for "mapear", refaça só a T00 (o projeto mudou muito) e pare.

### Tipos de tarefa (uma palavra no briefing; a filha já sabe o que cada uma pede)
- **EDITAR:** mudar código que já existe. **CRIAR:** arquivo ou módulo novo. **RODAR:** executar comandos e relatar (build, migração, testes).
- **INVESTIGAR:** descobrir causa ou mapear, sem mudar código. **REVISAR:** ler o trabalho de outra tarefa e apontar problemas, sem mudar código. **DOCUMENTAR:** só textos e documentação.
Com o tipo, o briefing pode ser mais curto: não explique o que é "editar" ou "revisar"; escreva só o que é específico da tarefa.

### Comandos silenciosos (vale para "Verificação obrigatória" e "Checagem da mãe")
Escreva os comandos na forma que produz menos saída, para a filha gastar menos lendo resultados:
- use as opções silenciosas da ferramenta: `pytest -q --tb=short`, `npm test --silent`, `set -o pipefail; go test ./... 2>&1 | tail -20`, `git status -sb`, `git diff --stat`;
- quando não houver opção silenciosa, corte a saída: `set -o pipefail; <comando> 2>&1 | tail -30`. **Sem o `set -o pipefail`, o `tail` esconde a falha** (o código de saída passa a ser o do `tail`, sempre 0);
- **na "Checagem da mãe" nunca use pipe**: redirecione tudo para o log e leia só o código, como na Fase 2 (`<comando> > .mae/logs/TXX.log 2>&1; echo EXIT=$?`);
- prefira o comando que roda só o que a tarefa mudou (um arquivo de teste, um módulo) ao que roda tudo; a suíte completa fica para a revisão final.
Prefira os comandos que já estão no MAPA.md, que foram confirmados.

### Escolha do modelo (a mãe decide por tarefa e escreve no briefing)
- **haiku (padrão, mais barato):** mudança localizada em 1–2 arquivos, seguindo um exemplo que já existe no projeto; textos, configs, subir versão, testes simples, documentação, renomear, copiar padrão.
- **sonnet:** lógica nova ou difícil, mexe em 3+ arquivos que dependem entre si, depuração de causa desconhecida, decisão de arquitetura, código sensível (segurança, dados do usuário, algo que pode apagar dados).
- **Na dúvida, haiku.** A checagem da mãe pega o erro, e a correção sobe de modelo (ver Fase 2).
- **opus (caro, use pouco):** nunca na primeira tentativa de uma tarefa comum. Só em três casos:
  1. a tarefa já falhou com sonnet duas vezes (ver Fase 2, item 5);
  2. a tarefa é uma decisão de arquitetura pura (pensar muito, escrever pouco: comparar abordagens e escrever a decisão em arquivo, sem implementar);
  3. a revisão final (Fase 3) de um plano que tocou em código crítico: segurança, dados do usuário ou algo que pode apagar dados.
  Ao usar opus, escreva o motivo na linha (ex.: `Modelo: opus (sonnet falhou 2x)`).

## Fase 2 — Loop de delegação (automático, sem o usuário intermediar)
Para cada tarefa pendente cujas dependências estão `ok`, em ordem:

1. Chame um subagente (Agent tool) com SÓ este prompt curto:
   `Leia .mae/FILHA.md (suas regras) e execute a tarefa descrita em .mae/tarefas/TXX.md. Responda apenas com o bloco STATUS.`
   Use `subagent_type: "filha"` se esse tipo existir; senão use `general-purpose`.
   Passe sempre o parâmetro `model` da Agent tool com o valor da linha "Modelo:" do briefing (haiku, sonnet ou opus).
2. Leia **apenas** a resposta curta (bloco STATUS). Não abra o relatório completo a menos que o status seja FALHOU/BLOQUEADO.
   Anote os **tokens** que a filha gastou: o resultado da Agent tool informa o uso do subagente (ex.: `subagent_tokens: 33781`). Se o número não aparecer, anote `?`. Some as correções na linha da tarefa original (ex.: `41k (T03 12k + T03b 29k)`).
3. **Checagem da mãe (não confie só na palavra da filha).** Se o status for OK:
   a. Se o briefing tem "Checagem da mãe", rode o comando mandando TODA a saída para um log e lendo só o código de saída:
      `<comando> > .mae/logs/TXX.log 2>&1; echo EXIT=$?`
      Não leia o log se EXIT=0.
   b. Rode `git diff --name-only` (ou `git status --short` se nada foi commitado) e confira só a lista de nomes contra "Não ler / não tocar" do briefing.
   c. Se EXIT≠0 ou algum arquivo proibido foi alterado: trate como **FALHOU** (anote "OK não confirmado pela mãe" no STATUS.md). Na tarefa de correção, aponte para `.mae/logs/TXX.log` em vez de colar o erro.
   Esta checagem custa poucas linhas de contexto por tarefa: nunca a pule para economizar.
4. Atualize `.mae/STATUS.md` (colunas "checado pela mãe": sim/não/sem comando, e "tokens").
5. Se **FALHOU**: leia só a seção "Problemas" do relatório, crie uma tarefa de correção focada (`TXXb.md`, depois `TXXc.md`...) e delegue de novo, subindo de modelo conforme a escada:
   - original **haiku** → correção 1 com **sonnet** → correção 2 com **sonnet**;
   - original **sonnet** → correção 1 com **sonnet** → correção 2 com **opus** (motivo: sonnet falhou 2x);
   - original **opus** → correção 1 com **opus**.
   Subir de modelo costuma sair mais barato que errar de novo. No máximo 2 correções por tarefa e no máximo 1 tentativa com opus; depois disso marque bloqueado e siga com o que não depende dela.
6. Se **BLOQUEADO** por decisão do usuário: anote a pergunta em STATUS.md e continue com as outras; pergunte tudo junto no final.

Tarefas independentes podem ser disparadas em paralelo (várias chamadas Agent na mesma mensagem) — mas só se não mexem nos mesmos arquivos.

## Fase 3 — Fechamento
1. Delegue uma última filha de revisão (com **opus** se o plano tocou em código crítico — segurança, dados do usuário, algo que pode apagar dados —; senão **sonnet**): `Revise o trabalho do plano .mae/PLANO.md: rode todos os testes, confira os critérios de pronto, escreva .mae/relatorios/FINAL.md e responda com STATUS.`
2. Entregue ao usuário: tabela do STATUS.md + **total de tokens das filhas** e a tarefa mais cara + perguntas pendentes + caminho dos relatórios. Nada mais.

## Economia de tokens (obrigatório)
- Nunca cole conteúdo de arquivo no prompt da filha: passe o **caminho**.
- Nunca leia relatórios inteiros por curiosidade.
- Se a conversa crescer muito, o estado está todo em `.mae/` — dá para retomar numa sessão nova com `/mae continuar .mae/PLANO.md`.

## Retomada
Se o argumento for "continuar", leia só `.mae/STATUS.md` e retome o loop da Fase 2.

## Usar com um plano que já existe
Se o argumento for um plano pronto (ex.: saída do /plan, ou briefings que outra sessão já escreveu), NÃO replaneje: pule a Fase 0, converta o plano em `.mae/tarefas/` (ou aponte para os briefings onde já estão), crie STATUS.md e FILHA.md e vá direto para a Fase 2. Se não houver `.mae/MAPA.md`, faça a T00 antes das outras tarefas: é barata e as próximas filhas economizam.
