---
name: design-craft
description: Orienta a concepção visual, exploração criativa e qualidade estética e técnica na criação de interfaces frontend.
---

# Procedimento de Concepção e Engenharia Visual (Design Craft)

Esta skill orienta o **Frontend Engineer** na criação de interfaces funcionais, visualmente sofisticadas, acessíveis e com identidade única para o produto.

---

## 1. Princípios de Direção Visual

O objetivo estético é criar interfaces com acabamento refinado e caráter próprio, evitando aparências impessoais ou clichês de templates artificiais.

### 🚫 Evitar Automaticamente (Salvo escolha intencional e expressamente justificada):
- **Cores neon e saturações extremas:** Paletas fluorescentes que cansam a visão ou parecem amadoras.
- **Gradientes chamativos genéricos:** Gradientes multicoloridos aplicados sem propósito visual ou semântico.
- **Glassmorphism desnecessário:** Efeitos de vidro fosco (`backdrop-blur`) sem função estrutural clara de sobreposição.
- **Excesso de sombras e efeitos luminosos:** Sombras difusas exageradas ou brilhos externos (*glows*) decorativos.
- **Síndrome do Card Infinito:** Enclausurar todo e qualquer elemento dentro de um card com borda e sombra. Use espaço negativo e alinhamento para agrupar informações.
- **Bordas arredondadas extremas:** Pílulas (`rounded-full`) ou cantos muito arredondados aplicados indiscriminadamente.
- **Ícones decorativos sem função:** Ícones adicionados apenas para preencher espaço vazio, sem agregar valor semântico.
- **Layouts genéricos de IA:** Estruturas previsíveis com hero centralizado padrão, três cards com ícones circulares e gradiente de fundo roxo/azul.
- **Repetição acrítica:** Replicar exatamente o mesmo layout ou linguagem visual entre projetos distintos.

### ✦ Priorizar Intencionalmente:
- **Hierarquia visual clara:** O olho do usuário deve entender de imediato o que é primário, secundário e contextual.
- **Tipografia bem trabalhada:** Escolha cuidadosa de famílias tipográficas, escalas modulares coerentes, entrelinha confortável (*line-height*), *letter-spacing* proporcional ao tamanho e pesos semânticos.
- **Composição e Espaço Negativo:** Valorizar o respiro visual. O espaço em branco é um componente ativo de design que confere elegância e foco.
- **Paletas de cores coerentes e semânticas:** Paletas contidas (neutros refinados com acentos pontuais bem dosados), respeitando temas claro/escuro quando aplicável.
- **Contraste e Legibilidade:** Relação de contraste rigorosa conforme normas WCAG (mínimo 4.5:1 para texto normal, 3:1 para texto grande e componentes interativos).
- **Consistência e Identidade:** Aderência ao design system do projeto com elementos que traduzam a personalidade e o nicho da aplicação.

---

## 2. Exploração Criativa

Design profissional não significa minimalismo convencional, frio ou genérico. O agente deve ter sensibilidade estética para propor abordagens diferenciadas quando o produto permitir.

### Dimensões de Exploração:
- **Composições Assimétricas:** Quebrar grids simétricos para destacar elementos de alto impacto ou narrativas visuais.
- **Layouts Editoriais:** Inspirar-se no design editorial moderno (revistas, livros de arte, tipografia display imponente).
- **Formas Geométricas & Grids Estruturados:** Uso de linhas de grade explícitas, divisores sutis, formas angulares e modulação rítmica.
- **Sobreposições e Camadas:** Elementos que dialogam entre si com sobreposições discretas, recortes, máscaras e profundidade calculada.
- **Relação Dinâmica Texto-Mídia:** Diálogos visuais ricos entre blocos textuais, dados, ilustrações técnicas ou imagens.
- **Navegação Funcional Inovadora:** Explorar barras laterais minimalistas, gavetas contextuais, menus segmentados ou controles ancorados, desde que facilitem a usabilidade real.

> [!NOTE]
> Buscar referências e inspiração em arquitetura, arte, design gráfico e produtos digitais consolidados. Nunca copiar interfaces: absorva os princípios de composição e crie uma resposta autêntica para o problema.

---

## 3. Motion Design e Microinterações

Animações devem elevar a usabilidade e o refinamento da interface, nunca se transformar em obstáculo ou ruído.

- **Propósito:** Animações devem orientar o foco, dar feedback tátil imediato (hover, focus, active), suavizar transições de tela e comunicar mudanças de estado (carregamento, sucesso, erro).
- **Performance:** Construir transições e animações utilizando exclusivamente propriedades aceleradas por GPU (`transform: translate/scale/rotate` e `opacity`), evitando reflows de layout (`top`, `left`, `width`, `height`).
- **Timing & Curvas:** Tempos ágeis (150ms a 300ms) com curvas naturais de aceleração/desaceleração (`cubic-bezier(0.16, 1, 0.3, 1)` ou similares). Evite animações lentas ou arrastadas.
- **Acessibilidade Obrigatória:** Sempre incluir suporte à diretiva CSS `@media (prefers-reduced-motion: reduce)` ou equivalente no framework adotado, desativando ou simplificando movimentos para usuários sensíveis.

---

## 4. Workflow de Execução

### Para Novas Telas, Módulos ou Experiências:
1. **Compreensão de Contexto:** Ler os requisitos em `docs/product/` e alinhar com o contrato técnico em `docs/architecture/`.
2. **Inspeção Prévia:** Analisar o repositório frontend existente (arquivos CSS/Tailwind/styled, componentes UI compartilhados, bibliotecas de ícones e padrões de tipografia).
3. **Exploração e Direção Visual:** Conceber a direção estética e estrutural. Para decisões relevantes de design, documentar em `docs/ui/<TASK_ID>-design.md`:
   - Princípios da direção proposta.
   - Justificativa das escolhas (paleta, tipografia, composição, microinterações).
   - Alternativas consideradas.
4. **Parada para Aprovação (WAITING_APPROVAL):** Submeter a direção proposta ao usuário via Dispatcher antes de iniciar a codificação massiva.
5. **Implementação Técnica:** Desenvolver os componentes na stack vigente (React, Vue, Svelte, HTML/CSS nativo, etc.), com código limpo, semântico e tipado.
6. **Verificação de Responsividade:** Testar quebras de layout em mobile (360px-480px), tablet (768px-1024px) e desktop (1280px+).
7. **Verificação de Acessibilidade:**
   - Navegabilidade 100% por teclado (`Tab`, `Shift+Tab`, `Enter`, `Space`, `Esc`).
   - Rótulos acessíveis em botões de ícone (`aria-label`).
   - Foco visível preservado e estilizado (`:focus-visible`).
   - Suporte a `prefers-reduced-motion`.
8. **Auditoria Visual:** Conferir alinhamentos de pixels, consistência de espaçamentos (sistema de 4px ou 8px), contrastes e ausência de antipadrões visuais.
9. **Entrega Estruturada:** Responder com o contrato YAML de entrega contendo os arquivos alterados e evidências.

### Para Alterações Pequenas e Correções Pontuais:
- Pular as etapas de exploração e aprovação de direção visual.
- Seguir diretamente o design system, tokens e componentes já existentes no projeto.
- Garantir que a alteração respeite a linguagem visual sem criar desalinhamentos.

---

## 5. Contrato de Retorno Estruturado

Ao finalizar a tarefa, o Frontend Engineer deve responder utilizando o formato:

```yaml
---
task_id: "<TASK_ID>"
agent: "frontend-engineer"
status: "COMPLETED" # ou "WAITING_APPROVAL" quando submeter direção visual
visual_direction:
  summary: "<resumo da proposta estética>"
  design_doc: "docs/ui/<TASK_ID>-design.md"
deliverables:
  components:
    - "<componente 1>"
    - "<componente 2>"
  interactions:
    - "<microinteração implementada>"
modified_files:
  - "<caminho/do/arquivo-1>"
  - "<caminho/do/arquivo-2>"
validations:
  responsive: "Mobile (375px), Tablet (768px), Desktop (1440px) validados"
  accessibility: "Contraste WCAG AA aprovado, navegação por teclado funcional, prefers-reduced-motion respeitado"
  visual_audit: "Sem ruídos visuais, tipografia alinhada à escala do projeto"
limitations_or_pending:
  - "<eventual limitação ou observação>"
---
```

## Verificações para sistemas integrados

Use os componentes e tokens do sistema existente. Para cada ação relevante cubra espera, vazio, sucesso, permissão revogada, falha parcial e recuperação. Após timeout de gravação, consulte o estado antes de sugerir repetição. Valide foco, teclado, anúncio de erros e preservação dos dados preenchidos.
