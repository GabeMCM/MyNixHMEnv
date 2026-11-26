{ ... }:

{
  # 1. Copia toda a suite agents-team para ~/.local/share/agents-team
  home.file.".local/share/agents-team" = {
    source = ../tools/agents-team;
    recursive = true;
  };

  # 2. Vincula os agentes em ~/.gemini/config/agents (disponível para o Antigravity CLI)
  home.file.".gemini/config/agents" = {
    source = ../tools/agents-team/agents;
    recursive = true;
  };

  # 3. Vincula as skills em ~/.gemini/config/skills (disponível para o Antigravity CLI)
  home.file.".gemini/config/skills" = {
    source = ../tools/agents-team/skills;
    recursive = true;
  };

  # 4. Cria o comando CLI 'agents-team' no PATH (~/.local/bin)
  # Permite rodar 'agents-team --project .' em qualquer diretório
  home.file.".local/bin/agents-team" = {
    executable = true;

    text = ''
      #!/usr/bin/env bash
      exec bash "$HOME/.local/share/agents-team/install.sh" "$@"
    '';
  };
}
