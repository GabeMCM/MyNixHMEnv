---
name: database-migration
description: Planeja migração de esquema ou dados com continuidade de serviço.
---

## Como analisar

Estime volume e bloqueios. Separe expansão compatível, preenchimento retomável em lotes, troca de leitores e retirada posterior. Defina versão mínima e ponto sem retorno.

## Como verificar e entregar

Ensaie com cópia sintética. Compare contagens, totais e restrições antes e depois, interrompa e retome um lote. Registre plano de restauração, duração e critério de parada. Não aplique em produção sem autorização.
