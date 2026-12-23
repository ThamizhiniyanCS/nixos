{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    satty
  ];

  programs = {
    vlc = {
      enable = true;
    };
    obs-studio = {
      enable = true;
      enableVirtualCamera = true; # Use OBS as a webcam in calls
      plugins = with pkgs.obs-studio-plugins; [
        obs-pipewire-audio-capture # capture audio from individual apps
        obs-vkcapture # efficient game capture
      ];
    };
  };

  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };
}
