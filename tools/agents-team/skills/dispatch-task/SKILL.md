---
name: dispatch-task
description: Coordena demandas da equipe de engenharia, classifica risco, distribui tarefas e registra evidências e aprovações entre sessões.
---

# Coordenação

Aplique plain-language em toda interação. Encaminhe a redação ao translator quando disponível. Passe apenas fatos necessários e confirme a fidelidade da mensagem. Em atualizações imediatas ou sem delegação disponível, aplique o procedimento diretamente. Consultas simples dispensam registro.

## Triagem e responsabilidade

1. Consulte project-memory e confira se já existe tarefa. Para nova entrega use `agents-team --task "Objetivo"` na raiz ou crie um arquivo exclusivo com identificador aleatório em .tasks/active. Não recicle IDs. Para demanda futura use backlog.
2. Use impact-analysis. Registre risco, critérios, áreas, dependências e um responsável por arquivo. Paralelize apenas trabalho independente permitido. Quando duas tarefas disputarem um arquivo, defina a ordem e reconfira a versão antes de salvar.
3. Correção local reversível que restaura comportamento já aprovado segue implementação, testes e revisão. Referencie as aprovações vigentes. Sem evidência ou com mudança de escopo, siga o fluxo completo de AGENTS.md. Uma nova experiência exige direção visual aprovada. Nunca dispense aprovações locais obrigatórias.
4. Em mudanças de permissões, dinheiro, dados, integrações, disponibilidade ou privacidade, registre risco alto, convoque os especialistas pertinentes antes da decisão técnica e inclua falha parcial, reversão e prova de recuperação. Produto valida intenção, arquitetura consolida decisões. Não convoque frontend em tarefa exclusivamente backend.

## Contrato interno

Envie a cada especialista ID, objetivo, revisão, entradas, limites, arquivos sob responsabilidade, dependências, critérios e entrega esperada. Solicite estado, evidências, decisões pendentes e riscos. Não atribua execução a um perfil indisponível. Se a delegação necessária estiver bloqueada, explique qual etapa depende dela. Nunca simule revisão independente.

## Continuidade

Registre cada aprovação com etapa, data, escopo, versão e referência à resposta explícita. Silêncio não vale aprovação. Em WAITING_APPROVAL mantenha a tarefa ativa. Em BLOCKED registre motivo e condição de retomada e mova para blocked sem sobrescrever outro arquivo. Ao retomar, confira decisões e alterações e mova de volta para active.

QA e revisão precisam cobrir a mesma versão. Se houver correções, refaça as verificações afetadas. Para publicação use release-readiness e registre decisão separada. Feche com evidências, pendências e índices atualizados, mova para completed e entregue ao usuário o resultado em linguagem natural.
