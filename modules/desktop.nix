{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    hypridle
    hyprpaper
    hyprshutdown
    hyprlauncher
    hyprpwcenter
    hyprpolkitagent
    wayle
    qt5.qtwayland
    qt6.qtwayland
    nerd-fonts.caskaydia-mono
    noto-fonts
  ];

  programs = {
    hyprland = {
      enable = true;
      xwayland.enable = true;
      withUWSM = true;
    };

    hyprlock = {
      enable = true;
    };

    yazi = {
      enable = true;
    };
  };
}
