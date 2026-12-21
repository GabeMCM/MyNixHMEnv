---
name: analyze-requirements
description: Procedimento estruturado para o Product Analyst transformar ideias em requisitos funcionais, não funcionais e critérios de aceitação verificáveis.
---

# Procedimento de Análise de Requisitos (Product Analyst)

Ao receber uma delegação de produto, siga este método:

## 1. Mapeamento de Contexto
- Identifique o problema de negócio central e quem são os usuários beneficiados.
- Liste as dores atuais e os objetivos da nova funcionalidade.

## 2. Levantamento de Requisitos
- **Requisitos Funcionais (RF):** O que o sistema deve fazer (ações, regras de validação, fluxos alternativos).
- **Requisitos Não Funcionais (RNF):** Performance esperada, segurança básica, usabilidade e compatibilidade.
- **Premissas e Restrições:** O que está explicitamente fora de escopo.

## 3. Critérios de Aceitação (Gherkin)
Escreva ao menos 2 a 3 cenários objetivos no formato:
```gherkin
Cenário: [Descrição do cenário]
Dado que [contexto inicial]
Quando [ação executada pelo usuário]
Então [resultado esperado mensurável]
```

## 4. Geração do Documento e Retorno
- Salve o artefato em `docs/product/<TASK_ID>-requirements.md`.
- Conclua respondendo com o YAML frontmatter de retorno:
  - Liste no campo `pending_decisions` qualquer dúvida que necessite do aval do Product Owner.

## Verificações para sistemas integrados

Para cada regra atribua um identificador e ligue ator, empresa, recurso, estado, ação, resultado e recusa. Inclua exceções e caminho de recuperação. Identifique conflitos de interesse, prazos e quem assume pendências. Encaminhe fluxos interdepartamentais a business-process-analyst e termos ambíguos a domain-modeler.
