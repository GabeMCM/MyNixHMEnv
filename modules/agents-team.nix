{ pkgs, lib, ... }:

let
  source = ../tools/agents-team;
  python = pkgs.python3.withPackages (p: [ p.pyyaml ]);
  profiles = pkgs.runCommand "agents-team-profiles" {
    nativeBuildInputs = [ python ];
  } ''
    python3 ${source}/test_team.py
    mkdir -p "$out"
    HOME="$out" bash ${source}/install.sh --global
  '';
  directories = [
    ".gemini/config/agents"
    ".gemini/config/skills"
    ".gemini/agents"
    ".codex/agents"
    ".agents/skills"
    ".claude/agents"
    ".claude/skills"
  ];
in {
  home.file = lib.genAttrs directories (dir: {
    source = "${profiles}/${dir}";
    recursive = true;
  }) // {
    ".local/share/agents-team" = {
      inherit source;
      recursive = true;
    };
    ".local/bin/agents-team" = {
      executable = true;
      text = ''
        #!${pkgs.bash}/bin/bash
        export PATH="${python}/bin:$PATH"
        exec ${pkgs.bash}/bin/bash "$HOME/.local/share/agents-team/install.sh" "$@"
      '';
    };
  };
}
