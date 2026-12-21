{ pkgs, ... }:

{
  home.file.".local/share/dev-init" = {
    source = ../tools/dev-init;
    recursive = true;
  };

  home.file.".local/bin/dev-init" = {
    executable = true;

    text = ''
      #!${pkgs.bash}/bin/bash
      export PATH="$HOME/.local/bin:$PATH"
      exec ${pkgs.bash}/bin/bash "$HOME/.local/share/dev-init/dev-init.sh" "$@"
    '';
  };
}