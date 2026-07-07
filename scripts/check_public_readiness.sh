#!/usr/bin/env bash

# Checks public portfolio hygiene without requiring access to real hosts.

set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
REPO_DIR=$(cd "${SCRIPT_DIR}/.." && pwd)

cd "$REPO_DIR"

if ! command -v git >/dev/null 2>&1; then
  printf "[ERRO] git nao esta instalado ou nao esta no PATH.\n" >&2
  exit 1
fi

blocked_pattern='(pcce|policia|polícia|\.gov\.br|10\.[0-9]+\.[0-9]+\.[0-9]+|172\.(1[6-9]|2[0-9]|3[01])\.[0-9]+\.[0-9]+|192\.168\.[0-9]+\.[0-9]+|ansible_sudo_pass|BEGIN (RSA|OPENSSH|PRIVATE) KEY)'

if git grep -nEI "$blocked_pattern" -- . \
  ':!.git/**' \
  ':!scripts/check_public_readiness.sh'; then
  printf "\n[ERRO] Conteudo possivelmente interno ou sensivel encontrado.\n" >&2
  printf "Use dados de exemplo RFC 5737 e placeholders antes de publicar.\n" >&2
  exit 1
fi

printf "[OK] Repositorio pronto para publicacao: sem marcadores internos conhecidos.\n"
