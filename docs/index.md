# Ansible vSphere Template

Este repositório é um template público para criação de novos projetos Ansible
com foco em automação de infraestrutura VMware vSphere. Ele entrega uma base
reutilizável com inventário multiambiente, uso opcional de Ansible Vault,
documentação em `docs/` e suporte a publicação no Backstage via TechDocs.

## O que este template oferece

- Estrutura inicial de diretórios para inventário, playbooks, variáveis,
  scripts, runbooks e documentação.
- Fluxos de execução via `Makefile` e `deploy.sh`.
- Integração com `ansible-galaxy` para roles e collections externas.
- Inventário com hosts de exemplo usando ranges reservados para documentação.
- Diretórios preparados para logs e chaves SSH sem versionar segredos.
- Pipeline de validação com YAML lint, inventory parse, syntax-check,
  ansible-lint, Trivy, checks públicos e build TechDocs.
- Evidências reproduzíveis em [Evidencias de Validacao](evidence.md).

## Como usar este template

1. Clone ou derive um novo repositório a partir desta base.
2. Ajuste nome, descrição, owner e documentação para o novo projeto.
3. Substitua hosts, usuários, portas e variáveis pelos valores do ambiente real.
4. Revise `roles/requirements.yml` e `playbooks/deploy.yml`.
5. Mova segredos para arquivos de Vault não versionados.
6. Revalide o TechDocs e o `catalog-info.yaml` antes de publicar.

## Fluxo rápido

```bash
python3 -m pip install --user -r requirements-dev.txt
make validate
make security-check
make techdocs
```

Para operar o template:

```bash
make install-roles
make syntax
make test
```

Alternativamente, o script `deploy.sh` permite selecionar ambiente,
verbosidade e modo check:

```bash
./deploy.sh --limit dev --check
./deploy.sh --limit homolog
./deploy.sh --limit prod --verbose 2
```

## Navegação desta documentação

- [Visão do Template](template-overview.md): o que deve ser customizado ao criar
  um novo projeto.
- [Ambientes](environments-guide.md): modelo de dev, homolog e prod usado pelo
  template.
- [Roles e Dependências](roles-guide.md): como tratar dependências externas.
- [Chaves SSH](ssh-key-config.md): configuração de acesso seguro aos hosts.
- [Runbooks](runbooks-guide.md): papel do diretório `runbooks/` e como evoluí-lo.
- [Evidencias de Validacao](evidence.md): checks usados para manter o template
  seguro e publicável.
