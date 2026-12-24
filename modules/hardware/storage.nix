{ pkgs, ... }: {
  services = {
    udisks2 = {
      enable = true;
    };
    # MTP in file managers
    gvfs.enable = true;
  };

  environment.systemPackages = with pkgs; [
    udiskie
  ];
}
