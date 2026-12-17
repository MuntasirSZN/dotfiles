{ pkgs, ... }:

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
      pkgs.hypr-dynamic-cursors
    ];
  };
}
