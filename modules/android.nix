{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    scrpy # Display and control Android devices over USB or TCP/IP
    android-tools # adb, fastboot
  ];

  programs = {
    kdeconnect = {
      enable = true;
    };
    localsend = {
      enable = true;
    };
  };

  services = {
    # MTP in file managers
    gvfs = {
      enable = true;
    };
  };
}
