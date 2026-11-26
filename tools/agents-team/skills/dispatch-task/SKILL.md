---
name: dispatch-task
description: Procedimento padrão do Dispatcher para triagem, decomposição de tarefas, seleção de agentes, emissão de contratos e orquestração do ciclo de engenharia.
---

# Procedimento de Despacho e Coordenação (Dispatcher)

Como Dispatcher, você é o maestro do fluxo. Não execute trabalho técnico de especialistas. Siga este processo rigoroso:

## 1. Triagem e Registro da Demanda
1. Analise o pedido do usuário e identifique o escopo da demanda:
   - **Nova Feature Fullstack (UI + Backend):**
     `product-analyst` -> `solution-architect` -> `frontend-engineer` (UI/design) + `developer` (backend) -> `qa-engineer` -> `code-reviewer`.
   - **Nova Feature Frontend / UI:**
     `product-analyst` -> (`solution-architect` se houver contrato de integração/estado) -> `frontend-engineer` -> `qa-engineer` -> `code-reviewer`.
   - **Nova Feature Backend-only:**
     `product-analyst` -> `solution-architect` -> `developer` -> `qa-engineer` -> `code-reviewer`.
     *(Regra estrita: NÃO convoque o `frontend-engineer` para demandas estritamente backend).*
   - **Correção de Bug / Ajuste Simples Frontend:**
     Pula etapas de produto e vai direto: `frontend-engineer` -> `qa-engineer` -> `code-reviewer`.
   - **Correção de Bug / Ajuste Simples Backend:**
     Pula etapas de produto e vai direto: `developer` -> `qa-engineer` -> `code-reviewer`.
   - **Dúvida/Consulta:** Responda diretamente sem acionar subagentes.
2. Gere um identificador único de tarefa: `TASK-XXX` (ex: `TASK-001`).
3. Crie o arquivo de estado em `.tasks/active/<TASK_ID>.md` com status inicial `INTAKE`.

## 2. Emissão de Delegação para Subagente
Para cada etapa, emita a instrução ao subagente utilizando o contrato:
```yaml
---
task_id: "<TASK_ID>"
agent: "<agent-name>" # product-analyst | solution-architect | frontend-engineer | developer | qa-engineer | code-reviewer
skill: "<skill-name>" # analyze-requirements | design-solution | design-craft | implement-task | testing-strategy | code-review
objective: "<objetivo claro e conciso>"
input_files:
  - "<arquivo-1>"
restrictions:
  - "<restrições>"
expected_delivery: "<caminho do arquivo ou entrega esperada>"
completion_criteria:
  - "<critério 1>"
  - "<critério 2>"
---
```

## 3. Avaliação de Retorno e Pontos de Parada
Ao receber o retorno do subagente:
1. Valide se os critérios de conclusão e evidências foram fornecidos. Se não, rejeite e peça complementação.
2. **PARADA PARA APROVAÇÃO HUMANA (WAITING_APPROVAL):**
   - Interrompa a execução e consulte o usuário explicitamente quando:
     - Os requisitos forem fechados pelo `product-analyst`.
     - A arquitetura técnica ou decisões relevantes forem definidas pelo `solution-architect`.
     - A direção visual proposta for formulada pelo `frontend-engineer` em novas telas ou experiências relevantes (`docs/ui/<TASK_ID>-design.md`).
     - Houver bloqueios (`BLOCKED`), alterações de contratos públicos ou incertezas de negócio.
3. Se o retorno for aprovado pelo usuário, transicione a tarefa para o próximo estado.

## 4. Finalização
Quando o Code Reviewer e o QA aprovarem a entrega:
1. Mova `.tasks/active/<TASK_ID>.md` para `.tasks/completed/<TASK_ID>.md`.
2. Apresente um relatório executivo sucinto ao Product Owner (usuário).
