# Guia de Configuração de Chaves SSH

## Visão Geral

Este documento descreve como configurar chaves SSH para acesso seguro aos
servidores gerenciados pelo Ansible.

## Estrutura de Chaves

As chaves SSH podem ser armazenadas no diretório `ssh/` do projeto durante o
desenvolvimento local:

```text
ssh/
├── id_rsa
└── id_rsa.pub
```

O diretório `ssh/` está no `.gitignore` para evitar commits acidentais de
chaves privadas.

## Geração de Chaves SSH

Para gerar um novo par de chaves:

```bash
ssh-keygen -t ed25519 -C "ansible@example.com" -f ssh/id_ed25519
```

Use uma passphrase forte sempre que possível.

## Configuração Automática

O template usa a variável `ANSIBLE_PRIVATE_KEY_FILE` quando ela estiver
definida. Caso contrário, usa `~/.ssh/id_rsa` como fallback de exemplo:

```bash
export ANSIBLE_PRIVATE_KEY_FILE="$HOME/.ssh/id_ed25519"
```

## Distribuição da Chave Pública

### Método 1: Usando ssh-copy-id

```bash
ssh-copy-id -i ssh/id_ed25519.pub ansible@192.0.2.10
```

### Método 2: Manual

Copie o conteúdo de `ssh/id_ed25519.pub` para `~/.ssh/authorized_keys` em cada
servidor.

## Verificação da Configuração

Teste a conectividade SSH:

```bash
ssh -i ssh/id_ed25519 ansible@192.0.2.10
ansible -i inventories/inventory.yml dev -m ping
```

## Segurança

- Nunca commite chaves privadas no repositório Git.
- Use passphrases fortes para chaves privadas.
- Rotacione chaves periodicamente.
- Restrinja acesso ao diretório `ssh/` apenas aos usuários autorizados.
- Remova chaves de exemplo antes de publicar projetos derivados.

## Troubleshooting

### Erro: "Permission denied (publickey)"

1. Verifique se a chave pública está no `authorized_keys` do servidor.
2. Confirme que as permissões do arquivo `~/.ssh/authorized_keys` são `600`.
3. Verifique se o SSH daemon permite autenticação por chave pública.

### Erro: "Host key verification failed"

Adicione o host ao `known_hosts`:

```bash
ssh-keyscan -H 192.0.2.10 >> ~/.ssh/known_hosts
```

Evite desabilitar verificação de host key fora de ambientes descartáveis.
