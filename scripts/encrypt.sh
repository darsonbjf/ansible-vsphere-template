#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

FILES=(
  "group_vars/all/vault.yml"
)

read -rs -p "Digite a senha do Ansible Vault: " VAULT_PASS
echo
read -rs -p "Confirme a senha do Ansible Vault: " VAULT_PASS_CONFIRM
echo

if [[ "$VAULT_PASS" != "$VAULT_PASS_CONFIRM" ]]; then
  echo "As senhas nao coincidem." >&2
  exit 1
fi

VAULT_PASS_FILE="$(mktemp)"
trap 'rm -f "$VAULT_PASS_FILE"' EXIT
printf '%s\n' "$VAULT_PASS" > "$VAULT_PASS_FILE"
chmod 600 "$VAULT_PASS_FILE"

for file in "${FILES[@]}"; do
  if [[ ! -f "$file" ]]; then
    echo "Arquivo ausente, pulando: $file"
    continue
  fi

  if head -n 1 "$file" | grep -q '^\$ANSIBLE_VAULT;'; then
    echo "Arquivo ja criptografado: $file"
    continue
  fi

  ansible-vault encrypt "$file" --vault-password-file "$VAULT_PASS_FILE"
  echo "Arquivo criptografado: $file"
done
