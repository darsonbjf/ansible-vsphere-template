# Changelog

Todas as alteracoes notaveis deste projeto serao documentadas neste arquivo.

O formato segue [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/)
e o versionamento segue [Semantic Versioning](https://semver.org/lang/pt-BR/).

## [Nao Publicado]

### Adicionado

- Workflow `Validate Ansible Template` com YAML lint, inventory parse,
  syntax-check, ansible-lint, Trivy, checks publicos e TechDocs.
- Dependabot para GitHub Actions e dependencias Python de validacao.
- `requirements-dev.txt` para reproduzir as validacoes localmente.
- Checks de prontidao publica e bloqueio de arquivos sensiveis versionados.
- Documento de evidencias reproduziveis em `docs/evidence.md`.

### Alterado

- README, TechDocs e Backstage metadata reposicionados para uso publico e
  avaliacao de portfolio DevOps/SRE.

## [0.1.0] - 2026-07-07

### Adicionado

- Template publico para projetos Ansible com inventario multiambiente.
- Estrutura de diretorios para `docs/`, `group_vars/`, `inventories/`,
  `playbooks/`, `roles/`, `runbooks/`, `scripts/`, `logs/` e `ssh/`.
- `Makefile` para instalacao de dependencias, validacao de sintaxe, lint,
  dry-run e deploy por ambiente.
- `deploy.sh` com selecao de ambiente, modo check, confirmacao interativa e
  suporte opcional a Ansible Vault.
- `catalog-info.yaml` e `mkdocs.yml` para Backstage TechDocs.
- Exemplos de documentacao para ambientes, roles, runbooks e chaves SSH.

### Seguranca

- Inventario com IPs reservados para documentacao publica.
- Sem blocos reais de Ansible Vault nos arquivos versionados.
- Sem referencias institucionais, IPs internos, emails internos ou roles
  privadas.
- Uso de Vault documentado apenas como pratica para projetos derivados.

## Convencoes

- **Adicionado**: novas funcionalidades.
- **Alterado**: mudancas em funcionalidades existentes.
- **Depreciado**: funcionalidades que serao removidas.
- **Removido**: funcionalidades removidas.
- **Corrigido**: correcoes de bugs.
- **Seguranca**: correcoes de vulnerabilidades ou reducao de risco.
