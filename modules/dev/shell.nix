{ pkgs, ... }: {
  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
    starship.enable = true;
    zoxide.enable = true;
    fzf = {
      keybindings = true;
      fuzzyCompletion = true;
    };
    bat.enable = true;
    fish.enable = true;
  };

  environment.systemPackages = with pkgs; [
    ripgrep
    fd
    eza
    btop
    jq
  ];

  # Setting fish as default shell globally for all users
  users.defaultUserShell = pkgs.fish;
}
