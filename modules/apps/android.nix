{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    scrcpy # Display and control Android devices over USB or TCP/IP
    android-tools # adb, fastboot
  ];

  programs = {
    kdeconnect.enable = true;
    localsend.enable = true;
  };
}
