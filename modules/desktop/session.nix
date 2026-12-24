{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    hypridle
    hyprpaper
    hyprpolkitagent
    wayle
    wl-clipboard
    cursor-clip
  ];
}
