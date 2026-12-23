# Ambiente de desenvolvimento com Nix

Configuração modular de ambiente Linux com Nix Flakes, Home Manager e ferramentas de desenvolvimento.

**Estado:** Ferramenta pessoal.

## Tecnologias

Nix, Shell, Python.

## O que o código demonstra

- Configuração declarativa com Nix Flakes e Home Manager.
- Separação entre módulos de shell, ferramentas e configuração geral.
- Ferramentas de inicialização de projetos e organização de agentes.

`flake.nix` define plataforma e usuário; `home.nix` reúne os módulos. Revise esses valores antes de aplicar a configuração. O repositório altera o ambiente do usuário quando utilizado; a leitura dos módulos é suficiente para explorar sua estrutura sem instalá-lo.

## Como o projeto está organizado

- [`flake.nix`](flake.nix)
- [`home.nix`](home.nix)
- [`modules/dev-init.nix`](modules/dev-init.nix)

## Exploração e execução

Dependências e comandos estão definidos em [`flake.nix`](flake.nix).

Esta apresentação foi preparada a partir de leitura estática do código. A execução, as integrações externas e os testes da aplicação não foram validados nesta revisão.

## Escopo e limitações

Configuração específica de usuário e sistema; adaptar antes de aplicar.
