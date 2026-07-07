# Visão do Template

Este projeto não representa uma automação final para um workload específico.
Ele existe para servir de ponto de partida para novos repositórios Ansible,
preservando um baseline operacional consistente e seguro para publicação.

## Quando usar este template

Use esta base quando o novo projeto precisar de:

- inventário por ambiente;
- playbook principal e fluxo de deploy repetível;
- dependências externas via `ansible-galaxy`;
- uso opcional de Ansible Vault para segredos reais;
- documentação pronta para TechDocs;
- espaço dedicado para runbooks operacionais.
- validação contínua com GitHub Actions antes de publicar mudanças.

## O que deve ser customizado em um novo projeto

- Nome, descrição e contexto do repositório.
- `catalog-info.yaml` para refletir o novo componente.
- `README.md` e páginas em `docs/` para o escopo real do novo projeto.
- `inventories/inventory.yml` com hosts, grupos e conexões corretas.
- `group_vars/` com variáveis do ambiente alvo.
- `roles/requirements.yml` com as roles realmente necessárias.
- `playbooks/deploy.yml` com a sequência de automação adequada ao cenário.
- `runbooks/` com procedimentos operacionais específicos do projeto derivado.

## O que deve ser preservado como baseline

- Estrutura de diretórios principal do template.
- Separação entre inventário, variáveis, playbooks e dependências.
- Diretórios ignorados para logs e chaves SSH.
- Documentação integrada ao Backstage com `mkdocs.yml` e `catalog-info.yaml`.
- Orientação para manter segredos fora do Git.
- Checks de prontidão pública e evidências de validação.

## Passos recomendados ao derivar um novo repositório

1. Ajuste identidade e documentação do projeto.
2. Revise inventário, variáveis, playbook e dependências.
3. Remova capacidades não necessárias e adicione somente o que o novo projeto
   realmente usar.
4. Crie arquivos de Vault não versionados para segredos reais.
5. Atualize os runbooks para refletir operações recorrentes do ambiente alvo.
6. Valide `make validate`, `make security-check` e o build do TechDocs antes de publicar.
