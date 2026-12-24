{
  lib,
  pkgs,
  inputs,
  outputs,
  ...
}:
{
  nixpkgs = {
    # You can add overlays here
    overlays = [
      # Add overlays your own flake exports (from overlays and pkgs dir):
      outputs.overlays.additions
      outputs.overlays.modifications
      outputs.overlays.stable-packages

      # You can also add overlays exported from other flakes:
      # neovim-nightly-overlay.overlays.default

      # Or define it inline, for example:
      # (final: prev: {
      #   hi = final.hello.overrideAttrs (oldAttrs: {
      #     patches = [ ./change-hello-to-hi.patch ];
      #   });
      # })
    ];
    # Configure your nixpkgs instance
    config = {
      # Disable if you don't want unfree packages
      allowUnfree = true;
    };
  };

  nix =
    let
      flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
    in
    {
      settings = {
        experimental-features = [ "nix-command flakes" ];
        trusted-users = [
          "root"
          "joker"
          "thamizh"
        ]; # Set users that are allowed to use the flake command
      };
      optimise.automatic = true;
      registry = (lib.mapAttrs (_: flake: { inherit flake; })) (
        (lib.filterAttrs (_: lib.isType "flake")) inputs
      );
      nixPath = [
        "/etc/nix/path"
      ]
      ++ lib.mapAttrsToList (flakeName: _: "${flakeName}=flake:${flakeName}") flakeInputs;
    };

  # Set your time zone.
  time.timeZone = "Asia/Kolkata";

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  programs = {
    nh = {
      enable = true;
      clean = {
        enable = true;
        extraArgs = "--keep 10 --keep-since 7d";
      };
    };

    # run prebuilt non-Nix binaries
    nix-ld = {
      enable = true;
    };
  };

  system.stateVersion = "26.11";
}
