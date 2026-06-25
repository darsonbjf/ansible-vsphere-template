#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

FILES=(
  "group_vars/all/vault.yml"
)

read -rs -p "Digite a senha do Ansible Vault: " VAULT_PASS
echo

VAULT_PASS_FILE="$(mktemp)"
trap 'rm -f "$VAULT_PASS_FILE"' EXIT
printf '%s\n' "$VAULT_PASS" > "$VAULT_PASS_FILE"
chmod 600 "$VAULT_PASS_FILE"

for file in "${FILES[@]}"; do
  if [[ ! -f "$file" ]]; then
    echo "Arquivo ausente, pulando: $file"
    continue
  fi

  if ! head -n 1 "$file" | grep -q '^\$ANSIBLE_VAULT;'; then
    echo "Arquivo nao esta criptografado: $file"
    continue
  fi

  ansible-vault decrypt "$file" --vault-password-file "$VAULT_PASS_FILE"
  echo "Arquivo descriptografado: $file"
done
