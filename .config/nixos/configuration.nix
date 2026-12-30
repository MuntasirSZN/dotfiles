# Main NixOS configuration entry point.
# Imports all thematic modules and external modules.
{ inputs, ... }:

{
  imports =
    let
      # Hardware configuration (disks, filesystems, etc.)
      base = [
        ./hardware-configuration.nix
        ./disks.nix
      ];
      # Thematic modules (boot, networking, services, etc.)
      thematic = [
        ./modules
        ./hjem.nix
      ];
      # External flake modules
      external = [
        inputs.cachyos-settings.nixosModules.default
        inputs.nur.modules.nixos.default
        inputs.disko.nixosModules.disko
        inputs.hjem.nixosModules.default
        inputs.chaotic.nixosModules.default
        inputs.lanzaboote.nixosModules.lanzaboote
        inputs.home-manager.nixosModules.home-manager
        inputs.biopass.nixosModules.biopass
        inputs.cast-helper.nixosModules.default
        inputs.systemd-nix.nixosModules.default
      ];
    in
    base ++ thematic ++ external;

  # This value should never change after initial install.
  system.stateVersion = "25.11";
}
