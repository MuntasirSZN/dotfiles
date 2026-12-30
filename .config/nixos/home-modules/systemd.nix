{
  pkgs,
  ...
}:

{
  dbus.packages = with pkgs; [ playerctl ];
}
