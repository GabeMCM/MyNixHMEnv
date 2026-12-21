---
name: design-solution
description: Procedimento estruturado para o Solution Architect elaborar a arquitetura técnica, contratos de interfaces, modelo de dados e ADRs a partir de requisitos.
---

# Procedimento de Desenho de Solução (Solution Architect)

Ao receber requisitos aprovados, execute este processo:

## 1. Análise de Viabilidade e Padrões
- Inspecione a estrutura atual do projeto para respeitar a linguagem, frameworks e padrões já adotados.
- Avalie se a nova demanda exige novos componentes ou se estende módulos existentes.

## 2. Desenho Arquitetural
- **Componentes e Módulos:** Quais arquivos/classes/funções serão criados ou estendidos.
- **Contratos e Interfaces:** Assinatura de funções, endpoints HTTP, payloads JSON ou schemas de banco.
- **Tratamento de Erros e Resiliência:** Como falhas previsíveis devem ser tratadas e reportadas.

## 3. Registro de Decisão Arquitetural (ADR)
Se a decisão introduzir uma biblioteca nova, alterar estrutura de banco ou mudar contratos públicos, registre um ADR em `docs/decisions/<TASK_ID>-adr.md`:
- **Contexto**
- **Decisão Adotada**
- **Alternativas Consideradas e Motivo do Descarte**
- **Consequências e Mitigações**

## 4. Entrega e Retorno
- Salve a especificação técnica em `docs/architecture/<TASK_ID>-architecture.md`.
- Conclua respondendo com o YAML frontmatter de retorno contendo o resumo e os arquivos gerados.

## Verificações para sistemas integrados

Mapeie consumidores, versões suportadas e proprietário de cada dado. Para mudanças distribuídas documente limite transacional, consistência esperada, deduplicação e compensação de falhas. Compare duas alternativas quando houver decisão relevante e registre a justificativa em docs/decisions. Inclua ordem de migração e retorno seguro.
