# Equipe Multiagente de Engenharia (`agents-team`)

Arquitetura hierárquica e agnóstica de agentes especializados em engenharia de software para orquestração no Antigravity CLI (AGY), Gemini CLI, Claude Code e OpenAI Codex.

## Equipe principal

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

## Instalação pelo Home Manager

A fonte usada pelo módulo fica em `~/.config/home-manager/tools/agents-team`. Edite os perfis em `agents/*.md` e os procedimentos em `skills/*/SKILL.md`. Inclua arquivos novos no Git da flake antes de aplicar. A cópia em `~/projetos/agents-team` é independente.

```bash
home-manager switch --flake "$HOME/.config/home-manager#main"
agents-team --check
```

O Nix executa o gerador em um diretório isolado e gerencia os arquivos individualmente. Não execute a instalação manual antes do switch na mesma conta. Perfis criados manualmente podem conflitar com o Home Manager.

| Ambiente | Perfis do usuário | Skills |
|---|---|---|
| Antigravity | `~/.gemini/config/agents/*.md` originais | `~/.gemini/config/skills` |
| Gemini CLI | `~/.gemini/agents/*.md` | `~/.agents/skills` |
| Codex | `~/.codex/agents/*.toml` | `~/.agents/skills` |
| Claude Code | `~/.claude/agents/*.md` | `~/.claude/skills` |

Codex e Gemini recebem o procedimento do especialista no próprio perfil. Claude Code usa o campo `skills`. Os três herdam o modelo da sessão e restringem o revisor à leitura. As permissões dos demais perfis são definidas no gerador. Revise-as ao adicionar especialistas. O instalador não instala clientes nem configura credenciais.

## Projetos

Use `dev-init` na pasta de um projeto novo. O assistente configura Node, Deno ou Go, prepara os arquivos da equipe e inclui os arquivos no Git se você escolher inicializar o repositório. Com um `flake.nix` existente, prepara apenas a equipe, preservando ambiente, Git e instruções existentes.

Em uma pasta com código existente sem `flake.nix`, use `dev-init --agents` para evitar gerar arquivos de exemplo. Para acrescentar o protocolo v3 a instruções antigas, use `dev-init --agents --upgrade .`. Para conferir a instalação global, use `dev-init --agents --check`. O comando original continua disponível.

Execute `agents-team --project .` na raiz. O comando preserva arquivos existentes e cria os que faltam. O Dispatcher usa `AGENTS.md`. Claude Code importa esse protocolo via `CLAUDE.md` e Gemini CLI via `GEMINI.md`. Se esses arquivos já tiverem regras próprias, confira se incluem respectivamente `@AGENTS.md` e `@./AGENTS.md`. As tarefas ficam em `.tasks/{active,completed}` e os documentos em `docs/{product,architecture,decisions,ui}`. Abra uma nova sessão na raiz depois de aplicar.

Sem Nix, use Bash, Python 3.11+ e PyYAML. Execute `bash install.sh --global` uma vez ou `bash install.sh --all .` para incluir o projeto atual. A instalação manual grava cópias e interrompe se encontrar conteúdo diferente. Para atualizar, revise e mova as cópias antigas antes de reinstalar.

## Equipe ampliada

O Dispatcher coordena 19 perfis e 27 skills. O tradutor participa das conversas em qualquer fase. O Dispatcher pode aplicar diretamente as orientações de linguagem simples quando a ferramenta não disponibiliza delegação. O protocolo em AGENTS.md vale mesmo sem o catálogo global instalado.

| Perfil | Procedimentos associados |
| --- | --- |
| [business-process-analyst](agents/business-process-analyst.md) | [workflow-design](skills/workflow-design/SKILL.md) |
| [code-reviewer](agents/code-reviewer.md) | [code-review](skills/code-review/SKILL.md) |
| [data-engineer](agents/data-engineer.md) | [database-migration](skills/database-migration/SKILL.md), [concurrency-control](skills/concurrency-control/SKILL.md) |
| [developer](agents/developer.md) | [implement-task](skills/implement-task/SKILL.md) |
| [domain-modeler](agents/domain-modeler.md) | [domain-modeling](skills/domain-modeling/SKILL.md) |
| [frontend-engineer](agents/frontend-engineer.md) | [design-craft](skills/design-craft/SKILL.md) |
| [identity-access-engineer](agents/identity-access-engineer.md) | [permission-matrix](skills/permission-matrix/SKILL.md), [multi-tenancy](skills/multi-tenancy/SKILL.md), [audit-trail](skills/audit-trail/SKILL.md) |
| [integration-engineer](agents/integration-engineer.md) | [api-contract](skills/api-contract/SKILL.md), [event-driven-design](skills/event-driven-design/SKILL.md) |
| [maintenance-engineer](agents/maintenance-engineer.md) | [technical-debt](skills/technical-debt/SKILL.md), [regression-analysis](skills/regression-analysis/SKILL.md) |
| [performance-engineer](agents/performance-engineer.md) | [performance-testing](skills/performance-testing/SKILL.md) |
| [privacy-engineer](agents/privacy-engineer.md) | [privacy-review](skills/privacy-review/SKILL.md), [audit-trail](skills/audit-trail/SKILL.md) |
| [product-analyst](agents/product-analyst.md) | [analyze-requirements](skills/analyze-requirements/SKILL.md) |
| [qa-engineer](agents/qa-engineer.md) | [testing-strategy](skills/testing-strategy/SKILL.md) |
| [release-engineer](agents/release-engineer.md) | [release-readiness](skills/release-readiness/SKILL.md) |
| [reliability-engineer](agents/reliability-engineer.md) | [observability](skills/observability/SKILL.md) |
| [solution-architect](agents/solution-architect.md) | [design-solution](skills/design-solution/SKILL.md) |
| [technical-writer](agents/technical-writer.md) | [technical-writing](skills/technical-writing/SKILL.md) |
| [translator](agents/translator.md) | [plain-language](skills/plain-language/SKILL.md) |
| [ux-researcher](agents/ux-researcher.md) | [ux-research](skills/ux-research/SKILL.md) |
| Dispatcher | [dispatch-task](skills/dispatch-task/SKILL.md), [impact-analysis](skills/impact-analysis/SKILL.md), [project-memory](skills/project-memory/SKILL.md), [plain-language](skills/plain-language/SKILL.md) |

## Projetos anteriores e memória

`agents-team --upgrade .` acrescenta uma vez o complemento v3 ao AGENTS.md local, sem substituir o protocolo original. Use em projetos da equipe com regras anteriores. Arquivos CLAUDE.md e GEMINI.md existentes continuam intactos. O comando `--project` sozinho preserva integralmente o AGENTS.md existente.

Comece por [templates/AGENTS.md](templates/AGENTS.md). Em cada projeto abra `docs/SYSTEM_OVERVIEW.md` e `docs/CURRENT_STATE.md`. Os oito índices criados são um ponto de partida. O Dispatcher atualiza a memória de cada etapa conforme project-memory. O instalador preserva as edições posteriores e não sincroniza conversas automaticamente.

## Trabalho e publicação

```bash
agents-team --task "Revisar a confirmação de pagamento"
```

O comando imprime o caminho da tarefa criada em .tasks/active. O modelo está em [templates/TASK.md](templates/TASK.md). Mantenha a aprovação vinculada à versão. Correções locais podem referenciar decisões vigentes dentro do escopo aprovado. Alterações de escopo, novas decisões ou telas seguem os pontos de aprovação do projeto. A publicação pede autorização própria.

Para integrar a conferência documental em CI, informe a tarefa e a revisão real do artefato. O comando retorna erro se os registros exigidos estiverem ausentes, bloqueados ou em versão diferente.

```bash
agents-team --release-check "$ARQUIVO_DA_TAREFA" --revision "$REVISAO"
```

O comando não autentica assinaturas, não executa testes do produto e não publica. A independência da revisão e a veracidade dos registros precisam de conferência humana. Use um ambiente de CI confiável para as decisões de publicação.

## Testes

Execute `python3 test_team.py` com PyYAML. O Home Manager roda a suíte antes de gerar os perfis. Os testes usam um usuário temporário e verificam instalação repetida, permissões de leitura, preservação de documentos, concorrência e rejeição de registros inconsistentes.
