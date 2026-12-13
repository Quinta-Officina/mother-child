#!/usr/bin/env bash
# Alternativa "sessões de verdade": roda cada briefing em .mae/tarefas/ numa
# sessão nova e independente do Claude Code (modo headless, claude -p).
# Nenhum token passa pela sessão mãe: o script lê só a linha STATUS de cada relatório.
#
# Uso: ./scripts/rodar-filhas.sh            (roda todas as pendentes, em ordem)
#      ./scripts/rodar-filhas.sh T03        (roda só a T03)
set -euo pipefail

mkdir -p .mae/relatorios
filtro="${1:-}"

for briefing in .mae/tarefas/T*.md; do
  id="$(basename "$briefing" .md)"
  [[ -n "$filtro" && "$id" != "$filtro" ]] && continue
  relatorio=".mae/relatorios/$id.md"

  if [[ -f "$relatorio" ]] && grep -q '^STATUS: OK' "$relatorio"; then
    echo "[$id] já OK, pulando"; continue
  fi

  modelo="$(grep -m1 '^Modelo:' "$briefing" | grep -oE 'opus|sonnet|haiku' | head -1 || true)"
  modelo="${modelo:-haiku}"
  echo "[$id] executando com $modelo..."
  claude -p "Execute a tarefa descrita em $briefing. Siga o arquivo à risca, rode a verificação obrigatória e grave o relatório em $relatorio com a linha 'STATUS: OK|FALHOU|BLOQUEADO'." \
    --permission-mode acceptEdits \
    --max-turns 60 \
    --model "$modelo" > /dev/null

  status="$(grep -m1 '^STATUS:' "$relatorio" 2>/dev/null || echo 'STATUS: SEM RELATORIO')"
  echo "[$id] $status"
  echo "| $id | $status | $(date +%H:%M) |" >> .mae/STATUS-script.md

  # Para no primeiro erro: a mãe (ou você) decide o que fazer.
  [[ "$status" == "STATUS: OK" ]] || { echo "Parando em $id. Veja $relatorio"; exit 1; }
done
echo "Todas as tarefas OK."
