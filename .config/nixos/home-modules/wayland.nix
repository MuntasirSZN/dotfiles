{ inputs, pkgs, ... }:

let
  dynamic-cursors = pkgs.hyprlandPlugins.hypr-dynamic-cursors.overrideAttrs (_: {
    version = "0-unstable-2026-11-30";
    src = inputs.hypr-dynamic-cursors;
  });
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    package = pkgs.hyprland;

    systemd = {
      enable = true;
      enableXdgAutostart = true;
    };

    extraConfig = ''
      require("main")
    '';

    plugins = [
      dynamic-cursors
    ];
  };
}
