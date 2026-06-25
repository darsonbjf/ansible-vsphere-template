# Guia de Ambientes

O template foi organizado para trabalhar com três ambientes lógicos:
desenvolvimento, homologação e produção. A ideia é oferecer uma base
consistente para separar hosts, variáveis e fluxos de deploy desde o início do
projeto.

## Estrutura prevista

- `inventories/inventory.yml`: inventário principal do projeto.
- `group_vars/dev/vars.yml`: variáveis do ambiente de desenvolvimento.
- `group_vars/homolog/vars.yml`: variáveis do ambiente de homologação.
- `group_vars/prod/vars.yml`: variáveis do ambiente de produção.
- `group_vars/all/common.yml`: variáveis compartilhadas entre ambientes.

O inventário versionado contém somente valores de exemplo. Em projetos reais,
substitua esses valores e mova credenciais para arquivos de Vault não
versionados.

## Como operar por ambiente

Via `Makefile`:

```bash
make deploy-dev
make deploy-homolog
make deploy-prod
make test
```

Via `deploy.sh`:

```bash
./deploy.sh --limit dev --check
./deploy.sh --limit homolog
./deploy.sh --limit prod --verbose 2
```

## O que revisar ao derivar um novo projeto

- Hosts e grupos do inventário.
- Usuários, portas e parâmetros de conexão SSH.
- Variáveis específicas por ambiente.
- Estratégia de promoção entre dev, homolog e prod.
- Políticas de validação, dry-run e uso de Vault no fluxo operacional.

## Boas práticas

- Não publique hosts ou segredos de ambientes reais.
- Mantenha diferença clara entre valores globais e valores específicos por
  ambiente.
- Use `--check` ou `make test` antes de alterações mais sensíveis.
- Atualize a documentação sempre que a estratégia de ambientes mudar.
