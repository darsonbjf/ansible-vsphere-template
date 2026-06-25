#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

PLAYBOOK="playbooks/deploy.yml"
INVENTORY="inventories/inventory.yml"
REQUIREMENTS="roles/requirements.yml"
ROLES_PATH=".ansible/roles"
COLLECTIONS_PATH=".ansible/collections"

GROUP=""
VERBOSITY=1
CHECK_ARGS=()
VAULT_ARGS=()
BECOME_ARGS=()
INSTALL_DEPS=true
ASSUME_YES=false

usage() {
  cat <<USAGE
Uso: $0 --limit GROUP [opcoes]

Opcoes:
  -l, --limit GROUP           Grupo alvo: dev, homolog, prod ou all
  -c, --check                 Executa em modo check com diff
  -v, --verbose LEVEL         Verbosidade: 1, 2 ou 3
      --ask-vault-pass        Solicita senha do Ansible Vault
      --vault-password-file F  Usa arquivo de senha do Vault fora do repositorio
      --ask-become-pass       Solicita senha de become/sudo
      --skip-install          Nao instala dependencias antes do playbook
  -y, --yes                   Nao pede confirmacao interativa
  -h, --help                  Exibe esta ajuda
USAGE
}

fail() {
  echo "[erro] $*" >&2
  exit 1
}

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || fail "comando '$1' nao encontrado no PATH"
}

has_dependencies() {
  grep -Eq '^[[:space:]]*-[[:space:]]' "$REQUIREMENTS"
}

confirm_execution() {
  local group="$1"

  if [[ "$ASSUME_YES" == true ]]; then
    return 0
  fi

  echo "Ambiente selecionado: $group"
  read -r -p "Continuar? [y/N] " reply
  [[ "$reply" =~ ^[Yy]$ ]] || fail "execucao cancelada"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -l|--limit)
      GROUP="${2:-}"
      shift 2
      ;;
    -c|--check)
      CHECK_ARGS=(--check --diff)
      shift
      ;;
    -v|--verbose)
      VERBOSITY="${2:-1}"
      shift 2
      ;;
    --ask-vault-pass)
      VAULT_ARGS=(--ask-vault-pass)
      shift
      ;;
    --vault-password-file)
      [[ -n "${2:-}" ]] || fail "informe o caminho do arquivo de senha do Vault"
      VAULT_ARGS=(--vault-password-file "$2")
      shift 2
      ;;
    --ask-become-pass)
      BECOME_ARGS=(--ask-become-pass)
      shift
      ;;
    --skip-install)
      INSTALL_DEPS=false
      shift
      ;;
    -y|--yes)
      ASSUME_YES=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      fail "opcao desconhecida: $1"
      ;;
  esac
done

[[ -n "$GROUP" ]] || { usage; fail "defina o grupo com -l/--limit"; }
[[ "$GROUP" =~ ^(dev|homolog|prod|all)$ ]] || fail "grupo invalido: $GROUP"
[[ "$VERBOSITY" =~ ^[1-3]$ ]] || fail "verbosidade deve ser 1, 2 ou 3"

if [[ ${#VAULT_ARGS[@]} -eq 0 && -n "${ANSIBLE_VAULT_PASSWORD_FILE:-}" ]]; then
  VAULT_ARGS=(--vault-password-file "$ANSIBLE_VAULT_PASSWORD_FILE")
fi

export ANSIBLE_CONFIG="$SCRIPT_DIR/ansible.cfg"
export ANSIBLE_ROLES_PATH="$SCRIPT_DIR/$ROLES_PATH:$SCRIPT_DIR/roles"
export ANSIBLE_COLLECTIONS_PATH="$SCRIPT_DIR/$COLLECTIONS_PATH"
export ANSIBLE_COLLECTIONS_PATHS="$SCRIPT_DIR/$COLLECTIONS_PATH"

mkdir -p logs
LOG_FILE="logs/ansible-$(date +%Y%m%d-%H%M%S).log"
: > "$LOG_FILE"
chmod 640 "$LOG_FILE" || true
export ANSIBLE_LOG_PATH="$SCRIPT_DIR/$LOG_FILE"

require_cmd ansible-playbook
require_cmd ansible-inventory

if [[ "$INSTALL_DEPS" == true ]] && has_dependencies; then
  require_cmd ansible-galaxy
fi

ansible-inventory -i "$INVENTORY" --list >/dev/null
ansible-playbook -i "$INVENTORY" "${VAULT_ARGS[@]}" --syntax-check "$PLAYBOOK"

if [[ "$INSTALL_DEPS" == true ]] && has_dependencies; then
  mkdir -p "$ROLES_PATH" "$COLLECTIONS_PATH"
  ansible-galaxy role install -r "$REQUIREMENTS" --roles-path "$ROLES_PATH" --force
  ansible-galaxy collection install -r "$REQUIREMENTS" --collections-path "$COLLECTIONS_PATH" --force
elif [[ "$INSTALL_DEPS" == true ]]; then
  echo "Nenhuma dependencia externa declarada em $REQUIREMENTS."
fi

confirm_execution "$GROUP"

VFLAG="-v"
[[ "$VERBOSITY" == "2" ]] && VFLAG="-vv"
[[ "$VERBOSITY" == "3" ]] && VFLAG="-vvv"

CMD=(ansible-playbook "$VFLAG" -i "$INVENTORY" "$PLAYBOOK" --limit "$GROUP")
CMD+=("${CHECK_ARGS[@]}")
CMD+=("${VAULT_ARGS[@]}")
CMD+=("${BECOME_ARGS[@]}")

echo "Log: $LOG_FILE"
"${CMD[@]}"
