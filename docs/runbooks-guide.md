# Guia de Runbooks

O diretório `runbooks/` existe para concentrar procedimentos operacionais
práticos. A ideia é separar instruções de execução do dia a dia da documentação
técnica mais estrutural que fica em `docs/`.

## Papel dos runbooks neste template

Use `runbooks/` para registrar:

- deploys recorrentes;
- rollback de alterações;
- troubleshooting operacional;
- checklists de validação pós-execução;
- rotinas de manutenção.
- evidências de mudança para auditoria e handoff entre times.

## Material já existente

O repositório já possui um runbook inicial em:

- [runbooks/README.md](https://github.com/darsonbjf/ansible-vsphere-template/blob/main/runbooks/README.md)

Esse arquivo deve ser visto como ponto de partida. Em projetos derivados, ele
deve evoluir para procedimentos curtos, acionáveis e alinhados ao ambiente
real.

## Relação entre `docs/` e `runbooks/`

- `docs/`: explica arquitetura, estrutura, convenções e decisões do projeto.
- `runbooks/`: explica como executar tarefas operacionais concretas.

## Recomendação para projetos derivados

- Sempre que uma operação for repetível, transforme-a em runbook.
- Evite duplicar no runbook explicações profundas já cobertas no TechDocs.
- Mantenha comandos, pré-requisitos, riscos e critérios de sucesso explícitos.
