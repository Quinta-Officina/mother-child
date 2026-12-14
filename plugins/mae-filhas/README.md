# mae-filhas: orquestrador enxuto

Uma sessão "mãe" planeja o trabalho em arquivos e delega cada tarefa a um subagente "filha"
com contexto limpo. A mãe lê de volta só um status curto, então o contexto dela fica pequeno
e você gasta menos tokens. Há uma versão em inglês, o plugin `mother-child`.

## O que faz
- Escreve o plano, um briefing por tarefa e uma tabela de status na pasta `.mae/`.
- Escolhe o modelo por tarefa: haiku por padrão, sonnet para trabalho complexo, opus só quando o sonnet falhou duas vezes, para decisões de arquitetura ou na revisão final de código crítico.
- Confere cada "OK" por conta própria: roda um teste e lê só o resultado, e verifica se nenhum arquivo proibido foi alterado.
- Refaz tarefas que falharam subindo a escada de modelos (máx. 2 correções, máx. 1 tentativa com opus) e depois marca como bloqueada.
- Junta as dúvidas para você e pergunta todas no final.
- Retoma do arquivo de status salvo com `/mae continuar`.
- Mapeia o projeto uma vez, num resumo curto que toda filha lê em vez de explorar de novo.
- Informa os tokens gastos por tarefa e o total no final.
- Desfaz com segurança uma tarefa bloqueada quando o projeto usa git, e avisa quando não consegue.
- Funciona no Windows, Mac e Linux, com ou sem controle de versão.
- Regras opcionais de revisor que só reportam achados reais e aceitam zero achados.
- Sugere compactar ou abrir uma sessão nova nos momentos certos.

## Por que existe e para quem é
Feito para quem usa planos limitados, para iniciantes e para quem quer que modelos baratos façam a maior parte do trabalho. Cada tarefa roda num contexto limpo, então a conversa principal fica pequena.
Não é para tarefas pequenas de uma vez só, para fluxos com teste obrigatório antes do código ou varredura de segurança, nem para orçamento ilimitado.
Nota honesta: os subagentes ainda contam no seu limite de uso, e ainda não há medições comparativas.

## Como usar
Depois de adicionar o plugin, peça trabalho com `/mae` seguido do seu objetivo, ou retome com `/mae continuar`.
Use só uma das duas versões de idioma, porque as duas fazem a mesma coisa.

## Usar na sessão mãe que você já tem
Peça: /mae continuar com o plano e os briefings que já escrevemos nesta conversa

## claude.ai
A skill sozinha também está empacotada num arquivo zip no repositório do projeto, para uso no chat.
O chat não tem subagentes, então lá ela só planeja e escreve os briefings.

## Privacidade
O plugin não coleta dados. A política de privacidade está no arquivo PRIVACY do repositório do projeto.
