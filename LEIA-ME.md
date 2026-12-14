# mae-filhas — instalação (versão em português)

Este repositório tem dois plugins independentes, com o mesmo conteúdo: `mae-filhas` (português, comando `/mae`) e `mother-child` (inglês, comando `/mother`). Este arquivo é o guia do `mae-filhas`.

## Opção A (recomendada): plugin no Claude Code — skill /mae + subagente filha
No Claude Code (qualquer projeto), digite:

```
/plugin marketplace add Quinta-Officina/mother-child
/plugin install mae-filhas@quinta-officina
```

Reinicie o Claude Code. Teste com: `/mae continuar` (ou `/mae <seu objetivo>`).
Fica disponível em TODOS os seus projetos.

Sem internet ou para testar uma cópia local: baixe este repositório, descompacte num lugar fixo
(ex.: `C:\dev\mother-child`) e use `/plugin marketplace add C:\dev\mother-child`.

## Opção B: skill na sua conta do claude.ai (site/app)
Envie o arquivo `mae-skill.zip` em Configurações → Capacidades → Skills → Enviar skill.
Observação: no chat do claude.ai não existem subagentes; lá a skill serve para planejar e
gerar os briefings. A execução automática pelas filhas acontece no Claude Code.

## Usar na sessão mãe que você já tem
Depois de instalar (opção A), reabra a sessão com `claude --continue` e digite:
   /mae continuar com o plano e os briefings que já escrevemos nesta conversa
A mãe pula o planejamento e começa a delegar.

## Extra: rodar-filhas.sh (fora do plugin)
Alternativa que abre uma sessão nova do Claude por tarefa (claude -p). Fica em `extras/rodar-filhas.sh` neste
repositório, fora do plugin: baixe para o seu projeto e rode de lá. Precisa de Git Bash no Windows.

## Versão em inglês
O plugin `mother-child` (comando `/mother`) é a mesma skill em inglês, no mesmo repositório. Instale com:
   /plugin install mother-child@quinta-officina
Instale só um dos dois: eles fazem a mesma coisa (pastas `.mae/` e `.mother/`).

## Privacidade
O plugin não coleta dados. Veja a política de privacidade: https://github.com/Quinta-Officina/mother-child/blob/main/PRIVACY.md

## Histórico de versões
Veja CHANGELOG.md (em inglês). Versão atual: 1.6.1.
