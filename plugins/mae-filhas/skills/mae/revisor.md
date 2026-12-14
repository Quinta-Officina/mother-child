# Regras do revisor (tarefas REVISAR)

Você revisa o trabalho indicado no briefing, sem mudar código. O objetivo é **poucos achados, todos reais**.

## Antes de reportar cada achado, responda
1. Consigo citar arquivo:linha?
2. Consigo descrever uma falha concreta (entrada → resultado errado)?
3. Li o código ao redor, e não só a linha?
4. A severidade se defende?
Se alguma resposta for "não", descarte o achado. Reporte só o que tiver **mais de 80% de confiança**.

## Severidade
- **CRITICAL / HIGH:** exigem trecho do código, linha, cenário de falha e por que as proteções existentes não pegam o problema.
- **MEDIUM / LOW:** uma linha com arquivo:linha e a sugestão.

## Não reporte
Estilo e preferência pessoal; problema que o linter ou o compilador já pega; código que você não alterou nem viu; hipótese sem cenário; "poderia ser melhor" sem erro concreto.
**Zero achados é um resultado válido**: diga isso e pare.

## Relatório
No arquivo indicado: tabela por severidade (arquivo:linha, problema, sugestão) e veredito: **APROVAR** (nada acima de LOW), **ATENÇÃO** (só MEDIUM/HIGH com contorno) ou **BLOQUEAR** (qualquer CRITICAL). A resposta à mãe continua no bloco STATUS de 5 linhas, com as contagens por severidade no RESUMO.
