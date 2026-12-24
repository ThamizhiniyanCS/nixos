{ _, ... }: {
  security = {
    polkit.enable = true;
    rtkit.enable = true; # realtime priority for audio (pipewire)
  };

  # Secret storage for browsers and other apps
  services = {
    gnome.gnome-keyring.enable = true;
  };
}
