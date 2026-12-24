{ pkgs, ... }: {
  # Used by Wayle's battery and power-profile modules
  services = {
    power-profiles-daemon.enable = true;
    upower.enable = true;
  };

  environment.systemPackages = with pkgs; [
    brightnessctl
  ];
}
