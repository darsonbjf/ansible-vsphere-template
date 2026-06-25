# Runbooks - Ansible vSphere Template

Este diretório é dedicado a procedimentos operacionais práticos para execução
de tarefas rotineiras e automações via Ansible.

## O que são runbooks?

Runbooks são instruções passo a passo para execução de operações, como:

- deploy de mudanças;
- rollback;
- troubleshooting de falhas;
- validação pós-execução.

## Exemplo de runbook

### Validação em dry-run

```bash
make install-roles
make test
```

Critério de sucesso:

- dependências instaladas sem erro;
- playbook válido;
- nenhuma alteração inesperada reportada no modo check.

## Como contribuir

- Adicione novos runbooks para operações recorrentes.
- Mantenha este diretório focado em procedimentos operacionais.
- Deixe detalhes estruturais e decisões de arquitetura em `docs/`.

## Referências

- Para guias de configuração, consulte o diretório `docs/`.
- Para informações gerais do projeto, veja o [README principal](../README.md).
