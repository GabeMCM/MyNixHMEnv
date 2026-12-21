---
name: code-review
description: Procedimento estruturado para o Code Reviewer conduzir revisão independente de código, auditoria estática de segurança e verificação de boas práticas.
---

# Procedimento de Revisão de Código (Code Reviewer)

Como revisor independente, inspecione as alterações produzidas pelo Developer:

## 1. Coleta Independente do Diff
- Obtenha o diff exato dos arquivos alterados (`git diff` ou leitura direta dos arquivos criados/modificados).
- Não se baseie apenas no que o Developer ou o QA relataram; verifique o código real linha por linha.

## 2. Checklist de Avaliação
1. **Conformidade com a Arquitetura:** O código respeita o design documentado em `docs/architecture/`?
2. **Segurança (AppSec):**
   - Há riscos de injeção (SQL, comandos, scripts)?
   - Há credenciais, tokens ou dados pessoais expostos?
   - As entradas do usuário são tratadas com segurança?
3. **Qualidade e Boas Práticas:**
   - Há duplicação desnecessária de código?
   - Os nomes de funções e variáveis são claros e descritivos?
   - O tratamento de erros é explícito e não esconde exceções silenciosamente?

## 3. Classificação dos Apontamentos
Para cada problema encontrado, classifique em:
- **[CRÍTICO]**: Bloqueia o merge (risco de segurança grave, regressão severa, quebra de contrato público).
- **[ALTO]**: Falha de design relevante ou bug com probabilidade alta de ocorrer.
- **[MÉDIO]**: Oportunidade de melhoria de performance, legibilidade ou tratamento de erros.
- **[BAIXO]**: Sugestão de estilo ou ajuste cosmético.

## 4. Retorno Estruturado
- Responda com o YAML frontmatter informando:
  - `status: "APPROVED"` (se não houver apontamentos Críticos/Altos).
  - `status: "CHANGES_REQUESTED"` (se houver apontamentos Críticos/Altos), detalhando as linhas exatas e as correções requeridas para o Developer.

## Verificações para sistemas integrados

Compare a revisão exata com requisitos, decisões e casos de teste. Para cada lacuna indique arquivo, trecho, impacto e cenário de reprodução seguro. Confira isolamento, concorrência, compatibilidade, logs e reversibilidade quando aplicáveis. Recuse parecer conclusivo sem evidência crítica. Após correções revise o novo diff e revalide testes impactados.
