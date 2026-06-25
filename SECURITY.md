# Política de Segurança

Este template é público e não deve conter segredos reais, dados internos,
endereços privados de ambientes ou chaves SSH.

## Versões suportadas

| Versão | Suporte |
| --- | --- |
| `main` | Sim |

## Recomendações

- Mantenha senhas, tokens e chaves privadas fora do controle de versão.
- Use Ansible Vault para variáveis sensíveis em projetos derivados.
- Armazene arquivos de senha do Vault fora do repositório.
- Revise inventários e variáveis antes de publicar forks ou templates derivados.
- Não use hosts, usuários ou portas de ambientes reais nos exemplos públicos.

## Reporte de vulnerabilidades

Se encontrar uma vulnerabilidade ou vazamento acidental neste template, abra uma
issue com detalhes suficientes para reprodução. Para dados sensíveis, prefira
um canal privado do mantenedor antes de publicar detalhes.
