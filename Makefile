.PHONY: help install-roles inventory syntax deploy-dev deploy-homolog deploy-prod deploy-all lint test clean encrypt decrypt

ANSIBLE_PLAYBOOK ?= ansible-playbook
ANSIBLE_INVENTORY ?= ansible-inventory
ANSIBLE_GALAXY ?= ansible-galaxy
ANSIBLE_LINT ?= ansible-lint

INVENTORY ?= inventories/inventory.yml
PLAYBOOK ?= playbooks/deploy.yml
REQUIREMENTS ?= roles/requirements.yml
VAULT_OPTS ?=
ROLES_PATH ?= .ansible/roles
COLLECTIONS_PATH ?= .ansible/collections

help:
	@echo "Comandos disponíveis:"
	@echo "  install-roles    Instalar roles e collections do Ansible Galaxy"
	@echo "  inventory        Validar o inventário sem conectar nos hosts"
	@echo "  syntax           Validar a sintaxe do playbook"
	@echo "  test             Executar inventory + syntax"
	@echo "  lint             Executar ansible-lint, se instalado"
	@echo "  deploy-dev       Executar o playbook no grupo dev"
	@echo "  deploy-homolog   Executar o playbook no grupo homolog"
	@echo "  deploy-prod      Executar o playbook no grupo prod"
	@echo "  deploy-all       Executar o playbook em todos os grupos"
	@echo "  clean            Limpar arquivos temporários e logs"
	@echo "  encrypt          Criptografar arquivos sensíveis informados em scripts/encrypt.sh"
	@echo "  decrypt          Descriptografar arquivos sensíveis informados em scripts/decrypt.sh"

install-roles:
	@if grep -Eq '^[[:space:]]*-[[:space:]]' $(REQUIREMENTS); then \
		mkdir -p $(ROLES_PATH) $(COLLECTIONS_PATH); \
		$(ANSIBLE_GALAXY) role install -r $(REQUIREMENTS) --roles-path $(ROLES_PATH) --force; \
		$(ANSIBLE_GALAXY) collection install -r $(REQUIREMENTS) --collections-path $(COLLECTIONS_PATH) --force; \
	else \
		echo "Nenhuma dependência externa declarada em $(REQUIREMENTS)."; \
	fi

inventory:
	$(ANSIBLE_INVENTORY) -i $(INVENTORY) --list >/dev/null

syntax:
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) $(VAULT_OPTS) --syntax-check $(PLAYBOOK)

test: inventory syntax

lint:
	$(ANSIBLE_LINT) $(PLAYBOOK)

deploy-dev: install-roles
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) $(VAULT_OPTS) --limit dev $(PLAYBOOK)

deploy-homolog: install-roles
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) $(VAULT_OPTS) --limit homolog $(PLAYBOOK)

deploy-prod: install-roles
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) $(VAULT_OPTS) --limit prod $(PLAYBOOK)

deploy-all: install-roles
	$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) $(VAULT_OPTS) $(PLAYBOOK)

clean:
	find . -name "*.retry" -delete
	find logs -type f ! -name ".gitkeep" -delete

encrypt:
	bash scripts/encrypt.sh

decrypt:
	bash scripts/decrypt.sh
