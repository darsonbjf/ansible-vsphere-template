# Evidencias de Validacao

Ultima atualizacao: 2026-07-07

Este documento registra checks reproduziveis sem acesso a hosts reais, vCenter
ou credenciais privadas.

## Escopo Validado

| Area | Evidencia | Resultado esperado |
| --- | --- | --- |
| YAML | `yamllint .` | Arquivos YAML validos e consistentes |
| Inventario | `make inventory` | Inventario Ansible renderiza sem erro |
| Playbook | `make syntax` | Playbook principal passa no syntax-check |
| Lint Ansible | `make lint` | Regras do `ansible-lint` sem falhas |
| Higiene publica | `./scripts/check_sensitive_files.sh && ./scripts/check_public_readiness.sh` | Sem secrets, chaves, logs ou marcadores internos |
| Scan IaC/secret | `make security-check` | Trivy sem misconfiguracoes HIGH/CRITICAL e sem secrets |
| TechDocs | `mkdocs build --strict` | Documentacao builda sem paginas soltas |
| CI | GitHub Actions `Validate Ansible Template` | Pipeline obrigatorio passando em `main` |

## Comando Consolidado

```bash
make validate
```

## Evidencias de Design

- O inventario usa IPs reservados para documentacao publica:
  `192.0.2.0/24`, `198.51.100.0/24` e `203.0.113.0/24`.
- Arquivos de Vault reais, chaves SSH, logs e `.env` ficam fora do Git.
- `ANSIBLE_PRIVATE_KEY_FILE` permite apontar para chave fora do repositorio.
- `ANSIBLE_VAULT_PASSWORD_FILE` permite usar Vault sem armazenar senha no repo.
- O playbook de exemplo usa `gather_facts: false` e `debug`, permitindo validar
  a estrutura sem conexao a hosts reais.

## Limitacoes

- Execucao real de deploy exige hosts acessiveis, chave SSH e permissao de sudo.
- Roles e collections externas devem ser declaradas e versionadas por projeto
  derivado em `roles/requirements.yml`.
