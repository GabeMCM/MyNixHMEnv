---
name: concurrency-control
description: Protege invariantes em operações simultâneas ou repetidas.
---

## Como analisar

Escreva a regra que deve permanecer verdadeira. Desenhe duas operações intercaladas. Compare restrição única, atualização condicional, bloqueio ou versão e justifique a escolha.

## Como verificar e entregar

Sincronize duas sessões de teste antes da gravação. Confira respostas, estado persistido e número de efeitos externos. Teste conflito e repetição após timeout.
