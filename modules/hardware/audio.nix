{ pkgs, ... }: {
  services = {
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };
    # Media Keys command-line utility
    playerctld = {
      enable = true;
    };
  };

  environment.systemPackages = with pkgs; [
    pwvucontrol # Pipewire Volume Control
  ];
}
