{
  config,
  pkgs,
  inputs,
  ...
}:
{
  users.users.joker = {
    # $ mkpasswd <password>
    initialPassword = "test";
    isNormalUser = true;
    description = "thamizh";
    extraGroups = [
      "wheel"
      "networkmanager"
      "libvirtd"
      "flatpak"
      "audio"
      "video"
      "plugdev"
      "input"
      "kvm"
      "qemu-libvirtd"
    ];
    packages = [ inputs.home-manager.packages.${pkgs.system}.default ];
  };
}
