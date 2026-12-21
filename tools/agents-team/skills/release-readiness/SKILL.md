---
name: release-readiness
description: Avalia se uma revisão está pronta para implantação e reversão.
---

## Como analisar

Identifique revisão e artefatos, dependências, contratos, migrações, configuração e testes. Defina ordem de implantação, piloto, indicadores, limites para interromper e responsável pela reversão.

## Como verificar e entregar

Emita parecer com evidências da mesma revisão, riscos e pendências. Bloqueie se faltar validação crítica ou recuperação viável. Parecer não autoriza publicar.

Na preparação de uma publicação, preencha o bloco `release` da tarefa com a revisão exata do artefato, evidências de QA e revisão independente, responsáveis, condição de interrupção, recuperação e referência à autorização real. Use APPROVED somente com parecer favorável. Mantenha blocked verdadeiro enquanto houver impedimento. Invalide aprovações afetadas em nova versão.

Execute `agents-team --release-check CAMINHO_DA_TAREFA --revision VERSAO`. O comando confere o preenchimento e a versão. Confira manualmente autenticidade, independência e conteúdo das provas. A execução nunca publica a versão.
