SHELL := /usr/bin/env bash

.PHONY: help install-dev install-roles inventory syntax yaml lint test public-check security-check techdocs validate deploy-dev deploy-homolog deploy-prod deploy-all clean encrypt decrypt

ANSIBLE_PLAYBOOK ?= ansible-playbook
ANSIBLE_INVENTORY ?= ansible-inventory
ANSIBLE_GALAXY ?= ansible-galaxy
ANSIBLE_LINT ?= ansible-lint
YAMLLINT ?= yamllint
MKDOCS ?= mkdocs

INVENTORY ?= inventories/inventory.yml
PLAYBOOK ?= playbooks/deploy.yml
REQUIREMENTS ?= roles/requirements.yml
VAULT_OPTS ?=
ROLES_PATH ?= .ansible/roles
COLLECTIONS_PATH ?= .ansible/collections
TRIVY_IMAGE ?= ghcr.io/aquasecurity/trivy@sha256:be1190afcb28352bfddc4ddeb71470835d16462af68d310f9f4bca710961a41e

help:
	@echo "Comandos disponíveis:"
	@echo "  install-dev      Instalar ferramentas locais de validação"
	@echo "  install-roles    Instalar roles e collections do Ansible Galaxy"
	@echo "  yaml             Validar estilo YAML, se yamllint estiver instalado"
	@echo "  inventory        Validar o inventário sem conectar nos hosts"
	@echo "  syntax           Validar a sintaxe do playbook"
	@echo "  test             Executar inventory + syntax"
	@echo "  lint             Executar ansible-lint, se instalado"
	@echo "  public-check     Procurar segredos, chaves e marcadores internos"
	@echo "  security-check   Executar Trivy via Docker, se disponível"
	@echo "  techdocs         Gerar TechDocs localmente, se mkdocs estiver instalado"
	@echo "  validate         Executar o conjunto principal de validações"
	@echo "  deploy-dev       Executar o playbook no grupo dev"
	@echo "  deploy-homolog   Executar o playbook no grupo homolog"
	@echo "  deploy-prod      Executar o playbook no grupo prod"
	@echo "  deploy-all       Executar o playbook em todos os grupos"
	@echo "  clean            Limpar arquivos temporários e logs"
	@echo "  encrypt          Criptografar arquivos sensíveis informados em scripts/encrypt.sh"
	@echo "  decrypt          Descriptografar arquivos sensíveis informados em scripts/decrypt.sh"

install-dev:
	python3 -m pip install --user --disable-pip-version-check -r requirements-dev.txt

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

yaml:
	@if command -v $(YAMLLINT) >/dev/null 2>&1; then \
		$(YAMLLINT) .; \
	else \
		echo "yamllint não instalado; pulando validação local de YAML."; \
	fi

test: inventory syntax

lint:
	@if command -v $(ANSIBLE_LINT) >/dev/null 2>&1; then \
		$(ANSIBLE_LINT) $(PLAYBOOK); \
	else \
		echo "ansible-lint não instalado; pulando lint local."; \
	fi

public-check:
	bash scripts/check_sensitive_files.sh
	bash scripts/check_public_readiness.sh

security-check:
	@if ! command -v docker >/dev/null 2>&1; then \
		echo "Docker não encontrado; pulando Trivy local."; \
		exit 0; \
	fi
	@if ! docker info >/dev/null 2>&1; then \
		echo "Docker daemon indisponível; pulando Trivy local."; \
		exit 0; \
	fi
	docker run --rm -v "$$PWD:/workspace" -w /workspace $(TRIVY_IMAGE) \
		fs --scanners misconfig,secret --severity HIGH,CRITICAL --exit-code 1 --no-progress \
		--skip-dirs .git --skip-dirs .ansible --skip-dirs site .

techdocs:
	@if command -v $(MKDOCS) >/dev/null 2>&1; then \
		$(MKDOCS) build --strict; \
	else \
		echo "mkdocs não instalado; pulando TechDocs local."; \
	fi

validate: yaml test lint public-check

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
