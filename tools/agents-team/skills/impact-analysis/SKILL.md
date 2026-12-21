---
name: impact-analysis
description: Mapeia efeitos de uma mudança entre módulos antes de estimar risco ou
  distribuir trabalho.
---

## Como analisar

Parta do ponto alterado e siga chamadas, leitores, consumidores assíncronos e contratos externos. Inclua tarefas agendadas, dados legados e clientes antigos.

## Como verificar e entregar

Produza uma tabela de componente, evidência no código, efeito, responsável e teste necessário. Marque dependências incertas e o que pode impedir reversão.
