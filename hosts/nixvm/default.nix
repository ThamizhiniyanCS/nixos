{ username, hostname, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./qemu-vm.nix
    ../../users/${username}.nix
    ../../modules/apps
    ../../modules/core
    ../../modules/desktop
    ../../modules/dev
    ../../modules/hardware
  ];

  # Use the systemd-boot EFI boot loader.
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    enableContainers = true;
  };

  networking.hostName = hostname;

  services.openssh = {
    enable = true;
    settings.PermitRootLogin = "no";
    allowSFTP = true;
  };
}
