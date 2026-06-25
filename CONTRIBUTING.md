# Guia de Contribuição - Ansible vSphere Template

Obrigado por considerar contribuir com este projeto.

## Como contribuir

1. Abra uma issue ou descreva claramente o problema no Pull Request.
2. Crie uma branch curta e descritiva para sua alteração.
3. Mantenha a organização principal do template:
   - playbooks em `playbooks/`;
   - variáveis em `group_vars/`;
   - inventário em `inventories/`;
   - roles externas em `roles/requirements.yml`;
   - documentação em `docs/` ou `runbooks/`.
4. Não inclua segredos, chaves privadas, IPs internos ou dados de ambiente real.
5. Atualize a documentação quando alterar o fluxo de uso.
6. Rode as validações disponíveis antes de abrir o Pull Request.

## Validações recomendadas

```bash
make install-roles
make syntax
make test
mkdocs build --strict
```

Se o projeto derivado usar Vault, informe explicitamente como os revisores
devem fornecer `VAULT_OPTS` ou `ANSIBLE_VAULT_PASSWORD_FILE`.

## Dúvidas ou sugestões

Abra uma issue no repositório.
