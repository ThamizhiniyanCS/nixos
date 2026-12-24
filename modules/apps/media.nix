{ pkgs, ... }:
let
  screenshot = pkgs.writeShellApplication {
    name = "screenshot";
    runtimeInputs = with pkgs; [
      grim
      slurp
      satty
      wl-clipboard
    ];
    text = ''
      dir="$HOME/Pictures/Screenshots"
      mkdir -p "$dir"

      if [ "''${1:-region}" = "full" ]; then
        area=()
      else
        region=$(slurp) || exit 0   # Esc cancels
        area=(-g "$region")
      fi

      grim "''${area[@]}" -t ppm - | satty --filename - \
        --output-filename "$dir/%Y-%m-%d_%H-%M-%S.png" \
        --copy-command wl-copy \
        --early-exit
    '';

  };
in
{
  environment.systemPackages = with pkgs; [
    screenshot # the script above
    grim # screenshot
    slurp # region select
    satty # annotate
    imv # image viewer
  ];

  programs = {
    vlc.enable = true;
    obs-studio = {
      enable = true;
      enableVirtualCamera = true; # Use OBS as a webcam in calls
      plugins = with pkgs.obs-studio-plugins; [
        obs-pipewire-audio-capture # capture audio from individual apps
        obs-vkcapture # efficient game capture
      ];
    };
  };
}
