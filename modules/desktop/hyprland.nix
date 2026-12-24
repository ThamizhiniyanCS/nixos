{ pkgs, ... }: {
  programs = {
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    hyprlock.enable = true;
  };

  environment.systemPackages = with pkgs; [
    kitty
    hyprshutdown
    hyprlauncher
    hyprpwcenter
    qt5.qtwayland
    qt6.qtwayland
  ];

  # Run Electron/Chromium apps natively on Wayland
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # File pickers (the Hyprland portal does not provide one)
  xdg = {
    portal = {
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
      ];
    };
  };
}
