# mae-filhas — sessão mãe + filhas para o Claude Code

A mãe planeja em arquivos e delega cada tarefa a uma filha (subagente) com contexto limpo, lendo de volta só um status curto. Versão em inglês: plugin `mother-child`.

## Para que serve e para quem é

**O problema.** Numa sessão longa do Claude Code, cada mensagem carrega a conversa inteira junto, então o consumo cresce conforme o contexto cresce. Em planos com limite de uso apertado (como o Claude Pro), uma tarefa grande pode gastar o limite do período.

**A ideia.** Manter a sessão principal pequena. A "mãe" guarda só caminhos de arquivos e status de 5 linhas. O trabalho acontece em subagentes "filhas", cada uma com um contexto pequeno e limpo, e os detalhes ficam em arquivos (`.mae/`) que qualquer sessão pode reler, até uma sessão nova.

**Feito para**
- Quem usa o plano básico ou limitado (Claude Pro ou parecido) e quer que projetos de várias etapas caibam no limite.
- Iniciantes que querem um fluxo pronto: dois comandos `/plugin`, sem instalar mais nada (sem Node, Python ou hooks).
- Quem prefere modelos baratos por padrão (Haiku) e só paga por um maior quando a tarefa pede.

**Provavelmente não é para**
- Tarefas pequenas e únicas: peça direto ao Claude; o fluxo tem um custo próprio.
- Quem quer TDD obrigatório, varredura de segurança, muitos agentes especializados ou suporte a outras ferramentas. Frameworks maiores (como ECC ou Superpowers) fazem isso, ao custo de mais contexto.
- Quem tem uso ilimitado ou orçamento de API e valoriza mais a velocidade que o custo.

**Seja realista.** As filhas também gastam o seu limite de uso. A economia vem de manter cada contexto pequeno (e de modelos baratos fazendo o trabalho simples), não de o trabalho sair de graça. Ainda não publicamos medições: meça a sua com `/context` e com a coluna `tokens` que a mãe mantém no `.mae/STATUS.md`.

## Instalação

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
Alternativa que abre uma sessão nova do Claude por tarefa (claude -p). Baixe em `extras/rodar-filhas.sh` no
repositório do GitHub (Quinta-Officina/mother-child) e rode a partir do seu projeto. Precisa de Git Bash no Windows.

## Versão em inglês
O plugin `mother-child` (comando `/mother`) é a mesma skill em inglês. Instale com:
   /plugin install mother-child@quinta-officina
Instale só um dos dois: eles fazem a mesma coisa (pastas `.mae/` e `.mother/`).

## Privacidade
O plugin não coleta dados. Veja a política de privacidade: https://github.com/Quinta-Officina/mother-child/blob/main/PRIVACY.md
