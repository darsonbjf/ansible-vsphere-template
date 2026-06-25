# Ansible vSphere Template

[![Ansible Version](https://img.shields.io/badge/Ansible-2.10%2B-blue.svg)](https://docs.ansible.com/ansible/latest/index.html)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Public%20Template-brightgreen.svg)](https://github.com/darsonbjf/ansible-vsphere-template)
[![Python Version](https://img.shields.io/badge/Python-3.8%2B-blue.svg)](https://www.python.org/)

Template base para novos projetos Ansible com foco em automação de
infraestrutura VMware vSphere, inventário multiambiente, execução via
`Makefile` ou `deploy.sh`, uso opcional de Ansible Vault e documentação pronta
para TechDocs.

## Objetivo

Este repositório não representa uma automação final para um serviço específico.
Ele entrega uma estrutura pública e reutilizável para iniciar novos projetos
Ansible com separação clara entre inventário, variáveis, playbooks, roles,
runbooks e documentação.

## O que já vem pronto

- Inventário de exemplo para `dev`, `homolog` e `prod` usando ranges reservados
  para documentação.
- `Makefile` com comandos para instalação de dependências, validação de
  inventário, sintaxe e deploy por ambiente.
- `deploy.sh` com validações, seleção de ambiente, modo check e suporte opcional
  a Vault por variável de ambiente.
- `roles/requirements.yml` preparado para declarar dependências externas.
- `catalog-info.yaml` e `mkdocs.yml` para publicação via Backstage TechDocs.
- Diretórios separados para documentação, runbooks, logs e chaves SSH.

## Segurança

Este template não deve armazenar segredos reais. Os arquivos versionados usam
valores de exemplo e endereços reservados. Ao derivar um projeto real:

- mantenha senhas, tokens e chaves privadas fora do Git;
- use Ansible Vault para variáveis sensíveis;
- prefira `ANSIBLE_VAULT_PASSWORD_FILE` apontando para um arquivo fora do
  repositório quando precisar executar playbooks com Vault;
- revise inventário e variáveis antes de publicar qualquer projeto derivado.

## Fluxo rápido

### Pré-requisitos

- Python 3.8+
- Ansible 2.10+
- Git
- Make

Instalação recomendada do Ansible:

```bash
python3 -m pip install --user pipx
python3 -m pipx ensurepath
pipx install ansible
```

### Comandos principais

```bash
# Instalar roles e collections quando forem declaradas
make install-roles

# Validar sintaxe do playbook
make syntax

# Validação sem conectar nos hosts de exemplo
make test

# Deploy por ambiente
make deploy-dev
make deploy-homolog
make deploy-prod
```

Ou com o script principal:

```bash
./deploy.sh --limit dev --check
./deploy.sh --limit homolog
./deploy.sh --limit prod --verbose 2
```

Se o projeto derivado usar Vault:

```bash
export ANSIBLE_VAULT_PASSWORD_FILE="$HOME/.ansible/vault-pass.txt"
make syntax VAULT_OPTS="--vault-password-file $ANSIBLE_VAULT_PASSWORD_FILE"
```

## Estrutura principal

```text
ansible-vsphere-template/
├── docs/
├── group_vars/
├── inventories/
├── logs/
├── playbooks/
├── roles/
├── runbooks/
├── scripts/
├── ssh/
├── ansible.cfg
├── catalog-info.yaml
├── deploy.sh
├── Makefile
└── mkdocs.yml
```

## Como usar este repositório como template

1. Crie um novo repositório derivado desta base.
2. Ajuste `README.md`, `catalog-info.yaml`, `mkdocs.yml` e a documentação para
   o novo contexto.
3. Substitua hosts, grupos, portas, usuários e variáveis de exemplo.
4. Defina as roles realmente necessárias em `roles/requirements.yml`.
5. Mova qualquer segredo para arquivos de Vault não versionados.
6. Valide `make syntax`, `make test` e o build do TechDocs antes de publicar.

## Documentação

- Documentação técnica para o portal: `docs/`
- Runbooks operacionais: `runbooks/`
- Guia de contribuição: `CONTRIBUTING.md`
- Política de segurança: `SECURITY.md`
- Histórico de mudanças: `CHANGELOG.md`

## Referências

- [TechDocs local](docs/index.md)
- [Guia de chaves SSH](docs/ssh-key-config.md)
- [Runbooks operacionais](runbooks/README.md)
- [Documentação do Ansible](https://docs.ansible.com/ansible/latest/index.html)
