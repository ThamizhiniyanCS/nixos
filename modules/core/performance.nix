{ _, ... }: {
  zramSwap.enable = true; # Compressed swap in RAM

  services = {
    fstrim.enable = true; # Weekly SSD Trim
  };
}
