{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    vscodium
    obsidian
  ];

  programs = {
    neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
    };
  };

  services = {

  };
}
