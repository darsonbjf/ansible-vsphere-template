# Changelog

Todas as mudanças importantes neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/),
e este projeto segue [Semantic Versioning](https://semver.org/lang/pt-BR/).

## [Não Lançado]

### Adicionado
- Template público para projetos Ansible com inventário multiambiente.
- Estrutura de diretórios para `docs/`, `group_vars/`, `inventories/`,
  `playbooks/`, `roles/`, `runbooks/`, `scripts/`, `logs/` e `ssh/`.
- `Makefile` para instalação de dependências, validação de sintaxe, dry-run e
  deploy por ambiente.
- `deploy.sh` com seleção de ambiente, modo check e suporte opcional a Vault.
- `catalog-info.yaml` e `mkdocs.yml` para TechDocs.
- Exemplos de documentação para ambientes, roles, runbooks e chaves SSH.

### Alterado
- Inventário ajustado para usar ranges reservados de documentação.
- Dependências privadas removidas; o template público começa sem dependências
  externas obrigatórias.
- Playbook principal simplificado para validar sem roles privadas.
- Licença alterada para MIT.

### Segurança
- Removidos blocos reais de Ansible Vault dos arquivos versionados.
- Removidas referências institucionais, IPs internos, emails internos e roles
  privadas.
- Documentado o uso de Vault apenas como prática para projetos derivados.

## [1.0.0] - 2026-06-25

### Adicionado
- Primeira versão pública sanitizada do template.

## Convenções

- **Adicionado**: novas funcionalidades.
- **Alterado**: mudanças em funcionalidades existentes.
- **Depreciado**: funcionalidades que serão removidas.
- **Removido**: funcionalidades removidas.
- **Corrigido**: correções de bugs.
- **Segurança**: correções de vulnerabilidades ou redução de risco.
