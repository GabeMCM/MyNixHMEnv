#!/usr/bin/env bash

set -e

case "${1:-}" in
  --help|-h)
    cat <<'HELP'
dev-init                     Cria o ambiente e a equipe na pasta atual.
                             Com flake.nix existente, apenas prepara a equipe.
dev-init --agents            Prepara só a equipe, sem criar o ambiente.
dev-init --agents --help     Lista os comandos de gestão da equipe.
dev-init --agents --upgrade .  Acrescenta o protocolo v3 ao AGENTS.md existente.
HELP
    exit 0
    ;;
  --agents)
    shift
    if [ "$#" -eq 0 ]; then
      set -- --project .
    fi
    exec agents-team "$@"
    ;;
  "") ;;
  *) echo "Opção desconhecida. Consulte dev-init --help." >&2; exit 2 ;;
esac

if ! command -v agents-team >/dev/null; then
  echo "O comando agents-team não está disponível. Confira a configuração do Home Manager." >&2
  exit 1
fi

if [ -e flake.nix ] || [ -L flake.nix ]; then
  echo "Ambiente Nix existente. Apenas a equipe será preparada."
  exec agents-team --project .
fi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/lib/nix-packages.sh"
source "$SCRIPT_DIR/generators/node.sh"
source "$SCRIPT_DIR/generators/deno.sh"
source "$SCRIPT_DIR/generators/go.sh"

runtime=$(gum choose \
    "Node" \
    "Go" \
    "Deno"
)

project_type=""

if [ "$runtime" = "Node" ]; then
  project_type=$(gum choose \
    "JavaScript" \
    "TypeScript"
  )
fi

create_git=false

if gum confirm "Inicializar repositório Git?"; then
  create_git=true
else
  status=$?
  if [ "$status" -ne 1 ]; then exit "$status"; fi
fi

extras=$(gum choose \
    --no-limit \
    "Node" \
    "Deno" \
    "Python" \
    "Go" \
    "PostgreSQL" \
    "SQLite" \
)

echo "---------------------"
echo "Runtime -> $runtime"
echo "---------------------"
echo "Extras: ["
echo "  ${extras//$'\n'/$'\n  '}"
echo "]"
echo "---------------------"

packages="$(to_nix_pkg "$runtime")"

while IFS= read -r extra; do
  [ -z "$extra" ] && continue

  packages+=$'\n'
  packages+="$(to_nix_pkg "$extra")"
done <<< "$extras"

files=(flake.nix .envrc .gitignore)
case "$runtime" in
  Node)
    files+=(package.json)
    if [ "$project_type" = TypeScript ]; then
      files+=(tsconfig.json src/index.ts)
    else
      files+=(src/index.js)
    fi
    ;;
  Deno) files+=(deno.json src/main.ts) ;;
  Go) files+=(go.mod main.go) ;;
  *) exit 1 ;;
esac
for file in "${files[@]}"; do
  if [ -e "$file" ] || [ -L "$file" ]; then
    echo "Preservado $file. Para preparar só a equipe, use dev-init --agents." >&2
    exit 1
  fi
done

cat > flake.nix <<EOF
{
  description = "Ambiente de desenvolvimento";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.\${system};
    in
    {
      devShells.\${system}.default = pkgs.mkShell {
        packages = [
          ${packages//$'\n'/$'\n          '}
        ];
      };
    };
}
EOF

cat > .envrc <<'EOF'
use flake
EOF

case "$runtime" in
  "Node")
    create_node_project "$project_type"
    create_node_gitignore
    ;;

  "Deno")
    create_deno_project
    create_deno_gitignore
    ;;

  "Go")
    create_go_project
    create_go_gitignore
    ;;
esac

agents-team --project .

if [ "$create_git" = true ]; then
  git init
  git add .
fi

direnv allow

echo
gum style \
  --bold \
  "Ambiente e equipe de agentes preparados!"

echo
