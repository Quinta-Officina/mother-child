# Referência da mãe (leia na Fase 1; não leia ao "continuar")

## Briefing (`.mae/tarefas/TXX.md`)
```markdown
# T01 — <título>
Modelo: haiku | sonnet | opus   (ver "Escolha do modelo")
Tipo: EDITAR | CRIAR | RODAR | INVESTIGAR | REVISAR | DOCUMENTAR
Alvo: <opcional: ambiente final onde verificar, ex. o app instalado, o site no ar>
## Objetivo
<o que precisa existir ao final, em 2–5 linhas>
## Pode ler
.mae/MAPA.md + <pastas/arquivos permitidos>
## Não ler / não tocar
<ex.: dependências instaladas, saída de build, dados sensíveis>
## Passos sugeridos
1. ...
## Critérios de aceite
- [ ] <verificável>
## Verificação obrigatória
<comandos exatos, em forma silenciosa>
## Checagem da mãe
<UM comando rápido, não interativo, que só passa se a tarefa estiver certa. Pode ficar vazio.>
## Relatório
Escreva em .mae/relatorios/T01.md
```
Com o tipo, não explique o que é "editar" ou "revisar": escreva só o específico da tarefa.

## STATUS.md
Tabela: `ID | tipo | modelo | estado (pendente/ok/falhou/bloqueado) | checado pela mãe (sim/não/sem comando) | tokens | resumo de 1 linha`.

## Mapa do projeto (`.mae/MAPA.md`, máx. 20 linhas)
As filhas leem o mapa em vez de explorar de novo: é a maior economia do fluxo.
- **T00 — Mapear o projeto** (INVESTIGAR, haiku) cria o mapa: 1) linguagem, framework, versão; 2) pastas principais, uma linha cada; 3) comandos de build/teste/lint **rodados e confirmados**, já silenciosos (os não rodados levam "(não testado)"); 4) o que não tocar; 5) armadilhas conhecidas; 6) que tipo de linha de comando o projeto usa (escreva `Shell:` e o nome), e se usa git.
- Checagem da T00: o arquivo do mapa existe e tem no máximo 20 linhas.
- O mapa **fica entre planos**: nunca apague. Toda tarefa o inclui em "Pode ler".
- Se a filha relatar "Correções para o mapa", aplique você mesma só essas linhas (mantenha 20 linhas).

## Tipos de tarefa
EDITAR (mudar código existente) · CRIAR (arquivo/módulo novo) · RODAR (executar e relatar) · INVESTIGAR (descobrir, sem mudar código) · REVISAR (ler trabalho de outra tarefa e apontar problemas, sem mudar código; se existir `.mae/REVISOR.md`, a filha o segue) · DOCUMENTAR (só textos).

## Comandos silenciosos
- Prefira a opção silenciosa ou de saída curta de cada ferramenta (testes em modo silencioso, status resumido, diferenças só em resumo).
- Sem opção silenciosa, guarde só as últimas 30 linhas da saída, garantindo que a falha ainda seja detectada: o resultado tem de vir do próprio comando, não da ferramenta que corta a saída.
- **Na "Checagem da mãe", não filtre a saída de jeito nenhum.** Grave tudo em `.mae/logs/TXX.log` e leia só o resultado de saída (zero = passou). Use a forma que combina com a linha `Shell:` do mapa.
- Prefira o comando que roda só o que a tarefa mudou; a suíte inteira fica para a revisão final. Prefira os comandos já confirmados no MAPA.md.

## Escolha do modelo (a mãe decide por tarefa)
- **haiku (padrão):** mudança localizada em 1–2 arquivos seguindo exemplo existente; textos, configs, versão, testes simples, documentação, renomear.
- **sonnet:** lógica nova ou difícil, 3+ arquivos dependentes, depuração de causa desconhecida, código sensível (segurança, dados do usuário, algo que apaga dados).
- Na dúvida, haiku: a checagem da mãe pega o erro e a correção sobe de modelo.
- **opus (caro):** nunca na 1ª tentativa de tarefa comum. Só: (1) sonnet falhou 2x; (2) decisão de arquitetura pura (comparar e escrever a decisão, sem implementar); (3) revisão final de código crítico. Escreva o motivo na linha (`Modelo: opus (sonnet falhou 2x)`).

## Checagem de arquivos proibidos
Com git: liste só os nomes dos arquivos alterados (ou o status resumido) e compare com a lista proibida. Sem git: use "Arquivos alterados" do relatório da filha e anote `checagem parcial (sem git)` no STATUS.md.

## Desfazer tarefa bloqueada
Com git: antes da tarefa, grave o identificador do commit atual e a lista de arquivos já modificados em `.mae/logs/TXX.base`. Se a árvore já estava suja, avise o usuário uma vez. Ao marcar BLOQUEADO:
1. salve as mudanças da tarefa nesses arquivos como patch em `.mae/logs/TXX.diff`;
2. restaure só esses arquivos rastreados ao estado salvo;
3. **mova** os arquivos novos da tarefa para `.mae/logs/TXX-novos/` (não apague);
4. nunca descarte tudo de uma vez nem apague arquivos não rastreados; não reverta arquivos que já estavam modificados antes da tarefa (apenas avise).
Sem git: não desfaça nada; avise e liste os arquivos do relatório.

## Alvo (verificação no ambiente final)
Se o briefing tem `Alvo:`, a filha verifica lá (ou diz "não realizado" e o motivo) e a mãe só aceita OK com `ALVO: verificado`. Passar nos testes locais não prova que funciona no ambiente final.

## Revisão final
Briefing REVISAR com `.mae/REVISOR.md`: a filha reporta só achados com mais de 80% de confiança; zero achados é resultado válido.
