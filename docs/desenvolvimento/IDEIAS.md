# Ideias de melhoria (depois da v1.4.0)

Cada ideia vale para as DUAS versões (`mae-filhas` e `mother-child`). Regras do projeto: ver `CONTEXTO.md`.
Prioridade sugerida: 3 → 2 → 4 → 1, depois o resto.

---

## Alta prioridade

### 1. Testes de verdade (evals)
**Problema:** só validamos o formato. Nunca medimos se a mãe segue as regras, se a T00 cria um mapa útil, nem quanto economiza.
**Solução:** suíte de cenários com `claude plugin eval` (ver a documentação oficial do comando). Cenários mínimos:
- projeto pequeno do zero (`/mae <objetivo>`): cria `.mae/`, T00, briefings com Modelo e Tipo;
- plano pronto: não replaneja, vai direto à Fase 2;
- filha que falha: a mãe sobe de modelo e respeita o limite de 2 correções;
- `/mae continuar`: lê só o STATUS.md;
- OK falso da filha: a checagem da mãe pega e marca FALHOU.
Medição extra: a mesma tarefa com e sem o plugin, comparando os tokens.
**Pronto quando:** os cenários rodam por um comando e passam nas duas versões.
**Atenção:** os arquivos de eval ficam FORA de `plugins/` (ex.: `evals/`), para não virar código dentro do plugin.

### 2. Desfazer o estrago de uma tarefa bloqueada
**Problema:** quando uma tarefa fica BLOQUEADA depois das correções, o código meio editado fica no projeto e pode quebrar as próximas tarefas.
**Solução:** antes de delegar cada tarefa, a mãe guarda um ponto de retorno; se a tarefa terminar BLOQUEADA, volta a ele.
- Com git: anotar `git rev-parse HEAD` e ter a árvore limpa (ou `git stash push -u -m "mae-TXX"`) antes; ao bloquear, desfazer só os arquivos daquela tarefa (`git diff --name-only` → `git checkout -- <arquivos>` / remover arquivos novos da tarefa).
- Nunca desfazer mudanças que já existiam antes do plano ou de outras tarefas OK. Nunca usar `git reset --hard` nem `git clean` sem lista de arquivos.
- Registrar no STATUS.md: "bloqueada, mudanças desfeitas" e guardar o diff em `.mae/logs/TXX.diff` para o usuário ver.
- Sem git: só avisar o usuário quais arquivos a tarefa tocou (do relatório) e não desfazer nada.
**Pronto quando:** num cenário de teste, a tarefa bloqueada não deixa mudanças no projeto, e o diff fica guardado.

### 3. Funcionar no Windows (PowerShell) e sem git
**Problema:** a checagem da mãe usa `<comando> > log 2>&1; echo EXIT=$?`, que é bash. No PowerShell o código de saída é `$LASTEXITCODE`. A checagem de arquivos proibidos depende de `git diff`.
**Solução:**
- Na skill, dar as duas formas e mandar usar a da ferramenta de shell disponível:
  - bash: `<comando> > .mae/logs/TXX.log 2>&1; echo EXIT=$?`
  - PowerShell: `<comando> *> .mae/logs/TXX.log; "EXIT=$LASTEXITCODE"`
- Comandos silenciosos com equivalente no PowerShell (`| Select-Object -Last 30` no lugar de `| tail -30`).
- O comando de checagem da T00 também em PowerShell: `(Test-Path .mae/MAPA.md) -and ((Get-Content .mae/MAPA.md).Count -le 20)`.
- Sem git: a checagem de arquivos proibidos usa a lista "Arquivos alterados" do relatório da filha, e o STATUS anota "checagem parcial (sem git)".
- O MAPA.md registra qual shell o projeto usa (linha "Shell: bash | PowerShell").
**Pronto quando:** o fluxo roda num projeto Windows com PowerShell (ex.: o Lume) e a coluna "checado pela mãe" mostra resultados corretos.

### 4. Diminuir o tamanho da skill
**Problema:** o `SKILL.md` passou de 11 KB (~3 mil tokens), lido inteiro toda vez que se chama `/mae`, inclusive no `continuar`.
**Solução:** dividir em dois arquivos dentro da pasta da skill:
- `SKILL.md` (núcleo, alvo ≤ 4 KB): regra de ouro, fases em poucas linhas, loop da Fase 2, escada de modelos, checagem da mãe, retomada.
- `referencia.md` (lido só na Fase 1, ao planejar): formato completo do briefing, T00 e conteúdo do mapa, tipos de tarefa, comandos silenciosos, critérios de escolha do modelo.
- No `continuar`, a mãe NÃO lê `referencia.md`, a menos que precise criar tarefa de correção.
**Pronto quando:** `SKILL.md` ≤ 4 KB, nenhuma regra se perdeu (comparar com a v1.4.0) e os evals do item 1 passam.

---

## Média prioridade

### 5. Commit local por tarefa aprovada (opcional)
Argumento `commit=tarefa`: cada OK confirmado pela mãe vira um commit local (`mae: T03 <resumo>`), nunca enviado ao GitHub. Facilita ver e desfazer uma tarefa só, e ajuda o item 2.

### 6. Menos pedidos de permissão
Filhas param esperando aprovação e quebram a automação. O plugin não pode mudar permissões; o README deve ensinar: abrir a sessão em "Accept edits", ou liberar os comandos de teste em `~/.claude/settings.json` (`permissions.allow`, ex.: `"Bash(npm test *)"`, `"Bash(git diff *)"`).

### 7. Aprovar o plano antes de delegar (opcional)
Argumento `revisar`: depois da Fase 1, a mãe mostra a tabela de tarefas (ID, título, tipo, modelo) e espera um "ok" antes da Fase 2.

### 8. Revisão independente para código crítico
Quando a tarefa toca segurança, dados do usuário ou algo que pode apagar dados, a mãe dispara uma filha REVISAR separada (que não escreveu o código) antes de marcar OK.

### 9. Decidir o que fazer com `.mae/` no git
A mãe adiciona `.mae/logs/` ao `.gitignore` do projeto na Fase 1 (se houver git). O resto de `.mae/` fica a critério do usuário; perguntar uma vez.

---

## Baixa prioridade

### 10. Um plugin só, nos dois idiomas
Manter duas cópias é arriscado (uma melhoria pode ficar só numa). Alternativa: um plugin com instruções em inglês e a regra "responda no idioma do usuário". Desvantagem: perde o `/mae` em português. **Decisão do autor.**

### 11. CHANGELOG.md
Histórico de versões na raiz do repositório:
1.0.0 mãe/filha/plano em arquivos · 1.1.0 checagem da mãe · 1.2.0 Haiku padrão e modelo por tarefa ·
1.3.0 regra do Opus e escada · 1.3.1 autor, MIT, ícone, versão EN · 1.3.2 scripts fora do plugin, PRIVACY.md ·
1.4.0 mapa do projeto, tokens por tarefa, tipos de tarefa, comandos silenciosos.

---

## Ideia descartada (e por quê)
**Limite rígido de tokens (`budget=`)**: não economiza tokens, só interrompe; o `continuar` e o limite de 2 correções já resolvem os casos úteis.
**Hooks (Node/Python)**: bloqueiam o diretório oficial e exigem instalação extra.
