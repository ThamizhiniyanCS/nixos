{ pkgs, ... }: {

  programs = {
    yazi.enable = true;
  };

  environment.systemPackages = with pkgs; [
    nautilus # GUI file manager, needed to browse phones over MTP
    file-roller # archives
    p7zip
    unzip
    rclone
  ];
}
