#!/usr/bin/env bash
# ==============================================================================
# agents-team: Script de instalação global e vinculação em projetos
# ==============================================================================
set -e

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GEMINI_CONFIG_DIR="$HOME/.gemini/config"

show_help() {
  cat << EOF
Uso:
  ./install.sh --global           Instala/vincula agentes e skills globalmente no Antigravity CLI (~/.gemini/config)
  ./install.sh --project <dir>    Inicializa a estrutura da equipe em um projeto específico (cria AGENTS.md, .tasks/, docs/)
  ./install.sh --all <dir>        Aplica a instalação global e inicializa no projeto informado
EOF
}

install_global() {
  echo "==> Configurando agentes e skills globais em $GEMINI_CONFIG_DIR..."
  mkdir -p "$GEMINI_CONFIG_DIR/agents"
  mkdir -p "$GEMINI_CONFIG_DIR/skills"

  # Linkar agentes
  for agent_file in "$SOURCE_DIR"/agents/*.md; do
    if [ -f "$agent_file" ]; then
      agent_name="$(basename "$agent_file")"
      ln -sf "$agent_file" "$GEMINI_CONFIG_DIR/agents/$agent_name"
      echo "  [Agente] $agent_name vinculado."
    fi
  done

  # Linkar skills
  for skill_dir in "$SOURCE_DIR"/skills/*; do
    if [ -d "$skill_dir" ]; then
      skill_name="$(basename "$skill_dir")"
      ln -sfn "$skill_dir" "$GEMINI_CONFIG_DIR/skills/$skill_name"
      echo "  [Skill]  $skill_name vinculada."
    fi
  done

  echo "==> Instalação global concluída com sucesso! Agentes disponíveis via /agents e skills via /skills."
}

init_project() {
  TARGET_PROJECT="$1"
  if [ -z "$TARGET_PROJECT" ]; then
    echo "Erro: Caminho do projeto não informado."
    exit 1
  fi

  TARGET_DIR="$(cd "$TARGET_PROJECT" && pwd)"
  echo "==> Inicializando estrutura da equipe no projeto: $TARGET_DIR..."

  # Copiar scaffolding de tarefas e documentação
  mkdir -p "$TARGET_DIR/.tasks/active"
  mkdir -p "$TARGET_DIR/.tasks/completed"
  mkdir -p "$TARGET_DIR/docs/product"
  mkdir -p "$TARGET_DIR/docs/architecture"
  mkdir -p "$TARGET_DIR/docs/decisions"
  mkdir -p "$TARGET_DIR/docs/ui"

  # Criar AGENTS.md se não existir
  if [ ! -f "$TARGET_DIR/AGENTS.md" ]; then
    cp "$SOURCE_DIR/templates/AGENTS.md" "$TARGET_DIR/AGENTS.md"
    echo "  [Arquivo] AGENTS.md criado."
  else
    echo "  [Arquivo] AGENTS.md já existe, preservado."
  fi

  echo "==> Projeto $TARGET_DIR pronto para uso com a equipe de agentes!"
}

case "$1" in
  --global)
    install_global
    ;;
  --project)
    init_project "$2"
    ;;
  --all)
    install_global
    init_project "$2"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
