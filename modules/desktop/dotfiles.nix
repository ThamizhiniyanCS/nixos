{
  config,
  pkgs,
  username,
  ...
}:
let
  user = username;
  repo = "https://github.com/ThamizhiniyanCS/dotfiles.git";
  home = config.users.users.${user}.home;

  dotfiles = pkgs.writeShellScriptBin "dotfiles" ''
    exec ${pkgs.git}/bin/git --git-dir="$HOME/.git.dotfiles" --work-tree="$HOME" "$@"
  '';
in
{
  environment.systemPackages = [ dotfiles ];

  # Installs the dotfiles once, during the first rebuild or boot with network
  systemd.services.dotfiles-setup = {
    description = "Install dotfiles for ${user}";
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
    before = [ "greetd.service" ]; # finish before the first login
    unitConfig.ConditionPathExists = "!${home}/.git.dotfiles/.setup-done";
    path = [
      pkgs.git
      dotfiles
    ];

    serviceConfig = {
      Type = "oneshot";
      User = user;
      WorkingDirectory = home;
    };

    script = ''
      if [ ! -d .git.dotfiles ]; then
        git clone --bare ${repo} .git.dotfiles
        echo ".git.dotfiles" >> .git.dotfiles/info/exclude
      fi

      # No index means nothing has been checked out yet
      if [ ! -f .git.dotfiles/index ]; then
        # Move files that would be overwritten into a backup folder
        backup="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
        dotfiles ls-tree -r -z --name-only HEAD |
          while IFS= read -r -d "" file; do
            if [ -e "$file" ] || [ -L "$file" ]; then
              mkdir -p "$backup/$(dirname "$file")"
              mv "$file" "$backup/$file"
            fi
          done

        dotfiles checkout
      fi

      dotfiles config --local status.showUntrackedFiles no
      touch .git.dotfiles/.setup-done
    '';
  };
}
