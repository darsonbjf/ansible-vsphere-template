# Roles e Dependências

Este template foi preparado para trabalhar com roles externas e collections do
Ansible Galaxy. O objetivo é facilitar a composição de automações sem acoplar
toda a lógica diretamente no repositório.

## Onde ficam as dependências

- `roles/requirements.yml`: declara roles e collections instaladas via
  `ansible-galaxy`.
- `playbooks/deploy.yml`: orquestra a execução principal do template.

O arquivo de requisitos começa vazio para que o template público valide sem
depender de acesso externo ao Ansible Galaxy. Em um projeto derivado, adicione
as roles e collections realmente necessárias.

## Baseline esperado do template

Este template é intencionalmente pequeno. Ele valida a estrutura de inventário e
playbook sem depender de roles privadas. Projetos derivados podem adicionar
capacidades como:

- expansão de disco;
- instalação de Docker;
- instalação de agentes de monitoramento;
- mapeamento de volumes;
- configuração de observabilidade.

## Fluxo recomendado para alterar dependências

1. Revise `roles/requirements.yml`.
2. Remova dependências que não fazem sentido para o projeto.
3. Alinhe `playbooks/deploy.yml` com o conjunto de roles definido.
4. Reinstale as dependências:

```bash
make install-roles
```

ou

```bash
ansible-galaxy install -r roles/requirements.yml --force
```

## Recomendação para projetos derivados

- Use versões fixas sempre que possível.
- Prefira roles públicas conhecidas ou roles internas mantidas pelo seu time.
- Documente no TechDocs quais roles são obrigatórias e por quê.
- Mantenha o playbook principal pequeno e legível, delegando a maior parte da
  lógica para roles bem delimitadas.
