{
  pkgs,
  inputs,
  ...
}:
{
  users.users.s1l3ntkl1ll3r = {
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
  };
}
