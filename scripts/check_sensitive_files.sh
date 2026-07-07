#!/usr/bin/env bash

# Blocks versioned files that commonly contain secrets, SSH material or runtime output.

set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
REPO_DIR=$(cd "${SCRIPT_DIR}/.." && pwd)

cd "$REPO_DIR"

if ! command -v git >/dev/null 2>&1; then
  printf "[ERRO] git nao esta instalado ou nao esta no PATH.\n" >&2
  exit 1
fi

blocked_files=()

is_sensitive_path() {
  local file="$1"

  case "$file" in
    .env | .env.* | */.env | */.env.*)
      return 0
      ;;
    .vault_pass | .vault_pass.txt | */.vault_pass | */.vault_pass.txt)
      return 0
      ;;
    group_vars/*/vault.yml | */group_vars/*/vault.yml)
      return 0
      ;;
    *.pem | *.key | id_rsa | id_rsa.pub | id_ed25519 | id_ed25519.pub | ssh/*)
      [ "$file" = "ssh/.gitkeep" ] && return 1
      return 0
      ;;
    logs/*)
      [ "$file" = "logs/.gitkeep" ] && return 1
      return 0
      ;;
    *.retry | *.log)
      return 0
      ;;
    *password* | *secret* | *token*)
      case "$file" in
        requirements-dev.txt | .github/dependabot.yml)
          return 1
          ;;
      esac
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

while IFS= read -r -d '' file; do
  if is_sensitive_path "$file"; then
    blocked_files+=("$file")
  fi
done < <(git ls-files -z)

if [ "${#blocked_files[@]}" -gt 0 ]; then
  printf "[ERRO] Arquivos sensiveis versionados foram encontrados:\n" >&2
  printf " - %s\n" "${blocked_files[@]}" >&2
  printf "\nRemova secrets, chaves, logs e artefatos locais do indice antes de publicar.\n" >&2
  exit 1
fi

if git ls-files -ci --exclude-standard | grep -q .; then
  printf "[ERRO] Existem arquivos versionados que deveriam estar ignorados:\n" >&2
  git ls-files -ci --exclude-standard | sed 's/^/ - /' >&2
  exit 1
fi

printf "[OK] Nenhum arquivo sensivel proibido esta versionado.\n"
