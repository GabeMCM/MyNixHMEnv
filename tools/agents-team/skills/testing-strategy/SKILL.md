---
name: testing-strategy
description: Procedimento estruturado para o QA Engineer mapear cenários de teste, criar suítes automatizadas e emitir relatórios com evidências de execução.
---

# Procedimento de Estratégia e Execução de Testes (QA Engineer)

Ao receber o código implementado pelo Developer, siga este fluxo:

## 1. Mapeamento de Cenários de Teste
- Recupere os critérios nos requisitos vinculados à tarefa ou na referência aprovada para a correção.
- Estruture casos de teste cobrindo:
  1. **Caminho Feliz (Happy Path):** Funcionamento normal com entradas válidas.
  2. **Caminhos de Erro:** Entradas inválidas, dados ausentes, timeouts e exceções tratadas.
  3. **Casos de Borda (Edge Cases):** Valores extremos, strings vazias, limites de paginação/tamanho.

## 2. Implementação e Execução dos Testes
- Crie ou complemente os arquivos de teste automatizados seguindo o framework do projeto (ex: pytest, jest, unittest, go test).
- Execute a suíte de testes no terminal do projeto.

## 3. Coleta de Evidências
- Capture o output real da execução dos testes (quantidade de testes executados, tempo de execução, pass/fail).

## 4. Retorno Estruturado
- Responda com o YAML frontmatter:
  - Se todos os testes passarem: `status: "SUCCESS"` com o resumo das evidências.
  - Se algum teste falhar: `status: "FAILED"`, listando os testes quebrados e o traceback para o Developer corrigir.

## Verificações para sistemas integrados

Vincule cada critério a caso, resultado esperado, comando, ambiente, revisão e resultado observado. Se houver múltiplas empresas, valide isolamento com duas organizações sintéticas. Para gravações concorrentes, use duas sessões e verifique o efeito persistido. Inclua jornadas ponta a ponta, recuperação de falhas e regressões nos consumidores afetados. Separe não executado de aprovado.
