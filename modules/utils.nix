{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    cursor-clip
    wl-clipboard
    udiskie
    rclone
  ];

  programs = {
    git = {
      enable = true;
    };
    lazygit = {
      enable = true;
    };
  };

  services = {
    udisks2 = {
      enable = true;
    };
  };

}
