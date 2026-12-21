---
name: implement-task
description: Procedimento estruturado para o Developer inspecionar o código existente, implementar funcionalidades e validar localmente a compilação.
---

# Procedimento de Implementação (Developer)

Ao receber a especificação arquitetural, execute este passo a passo:

## 1. Inspeção Prévia
- Leia os arquivos existentes relacionados à funcionalidade para absorver estilo de código, convenções de nomenclatura e imports.
- Confirme a especificação aprovada ou, em correção local, a referência ao comportamento já aprovado.

## 2. Implementação Focada
- Escreva o código mínimo necessário para atender à especificação.
- Mantenha funções pequenas e com responsabilidade única.
- Trate exceções e evite dados sensíveis (senhas, tokens) em logs ou código fixo.

## 3. Validação Local
- Execute verificações disponíveis no projeto (ex: compilador, linter, typecheck ou testes existentes).
- Garanta que a base continue executável e livre de erros de sintaxe ou imports quebrados.

## 4. Entrega e Retorno
- Documente detalhadamente no contrato de retorno:
  - Lista exata dos arquivos criados e modificados.
  - Comandos executados para validação local e seus resultados.
  - Qualquer limitação identificada.

## Verificações para sistemas integrados

Em gravações concorrentes defina a garantia no banco e teste o conflito. Para operações repetíveis controle duplicação, associe a chave ao conteúdo e preserve o resultado anterior. Registre correlação e ator sem dados sensíveis. Mantenha compatibilidade durante a transição e valide a falha entre persistência e envio.
