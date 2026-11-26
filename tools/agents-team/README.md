# Equipe Multiagente de Engenharia (`agents-team`)

Arquitetura hierárquica e agnóstica de agentes especializados em engenharia de software para orquestração no Antigravity CLI (AGY), Claude Code e OpenAI Codex.

## Papéis da Equipe

| Papel | Agente | Responsabilidade Principal | Não Faz |
| :--- | :--- | :--- | :--- |
| **Coordenador** | **Dispatcher** (Sessão Principal) | Recebe ideias, decompõe em tarefas, emite contratos, audita retornos e cobra aprovações humanas. | Não faz trabalho técnico direto. |
| **Produto** | `product-analyst` | Mapeia problemas, personas, requisitos (RF/RNF) e critérios de aceitação (Gherkin). | Não escreve código nem desenha arquitetura. |
| **Arquitetura** | `solution-architect` | Desenha módulos, contratos de API, fluxo de dados e ADRs técnicos. | Não implementa código nem altera requisitos de negócio. |
| **Frontend & UI** | `frontend-engineer` | Concebe, projeta e implementa interfaces sofisticadas, responsivas e acessíveis (skill `design-craft`). | Não modifica backend, regras de negócio ou contratos de API. |
| **Desenvolvimento** | `developer` | Implementa código backend, serviços, APIs, banco de dados e valida compilação local. | Não altera arquitetura/requisitos e não desenvolve interfaces UI. |
| **Qualidade** | `qa-engineer` | Cria suítes de teste (happy path, erros, bordas, responsividade) e coleta evidências de execução. | Não edita código de produção para passar teste. |
| **Revisão** | `code-reviewer` | Auditoria estática independente de segurança (AppSec), qualidade e boas práticas com severidades. | Não edita código nem aceita relatórios sem validação. |

---

## Instalação e Uso em Qualquer Máquina

### 1. Vincular Globalmente (Uma única vez por máquina)
Execute para disponibilizar todos os agentes no comando `/agents` e as skills no comando `/skills` de qualquer diretório:
```bash
./install.sh --global
```

### 2. Ativar a Equipe em um Projeto Qualquer
Entre no diretório do seu projeto de software existente (ex: Node, Python, Go, Java):
```bash
/caminho/para/agents-team/install.sh --project .
```
Isso criará:
- `AGENTS.md` (regras do Dispatcher)
- `.tasks/active/` e `.tasks/completed/` (gerenciador de tarefas agnóstico)
- `docs/product/`, `docs/architecture/`, `docs/decisions/` e `docs/ui/` (documentação estruturada)

---

## Ciclos de Vida de Tarefas

### Fluxo Fullstack ou Frontend (Nova Experiência / Tela):
```text
INTAKE -> ANALYSIS -> [Aprovação Requisitos] -> ARCHITECTURE -> [Aprovação Arquitetura] -> [Aprovação Direção Visual (docs/ui/)] -> IMPLEMENTATION (Frontend + Backend) -> TESTING -> REVIEW -> COMPLETED
```

### Fluxo Backend-only (Regra estrita: Frontend Engineer NÃO é convocado):
```text
INTAKE -> ANALYSIS -> [Aprovação Requisitos] -> ARCHITECTURE -> [Aprovação Arquitetura] -> IMPLEMENTATION (Developer) -> TESTING -> REVIEW -> COMPLETED
```

### Correção de Bug / Ajuste Pontual:
```text
INTAKE -> IMPLEMENTATION (Frontend ou Backend direto, sem nova exploração de design) -> TESTING -> REVIEW -> COMPLETED
```
