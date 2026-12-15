# Testes reais da versão 1.7.1 (resultado e decisão)

## Calculadora (teste pequeno)
Com a skill: US$ 0,23 a 0,32; sem a skill: US$ 0,11. Cada filha gasta cerca de 30 mil tokens só para começar.

## Conversor de Markdown (teste médio, Python)
Com a skill: US$ 0,65, 105 s, 52 testes. Direto: US$ 0,23, 54 s, 37 testes. A skill custou cerca de 2,8x mais; sem vantagem visível de segurança.

## Lume, nova tela inicial (projeto real, Q5)
| | Com a skill | Direto |
|---|---|---|
| Custo | US$ 2,59 | US$ 1,06 |
| Tempo (API) | 6 min | 3 min |
| Filhas | 6, de 88 a 118 mil tokens cada (585 mil no total) | - |
| No aparelho | o painel não apareceu na tela inicial (só no menu) | funciona |

A mãe marcou tudo como verificado, mas a única checagem foi "compila" e um grep, que não validam a interface. A revisão registrou o risco abaixo do limite de 80% e ele virou lembrete.

## Conclusão
Para trabalhos de pequeno e médio porte, a orquestração com subagentes gastou mais e não entregou melhor. O custo fixo de cada filha domina. Uma só rodada por teste, então não vale como regra geral; a economia em planos muito grandes e longos não foi demonstrada nem refutada.

## Direção a explorar
Voltar à origem da ideia: salvar o contexto da conversa em arquivos curtos por assunto, limpar a janela e retomar lendo só o arquivo necessário. Sem subagentes, sem custo fixo por tarefa. Plano: protótipo de duas skills pequenas (salvar e retomar), testado numa sessão longa real do Lume e medido contra continuar sem limpar.
