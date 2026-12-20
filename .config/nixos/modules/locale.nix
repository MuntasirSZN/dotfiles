# Time zone, locale, console settings.
{ lib, config, ... }:

{
  time.timeZone = "Asia/Dhaka";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocales = [ "bn_BD/UTF-8" ];
  };

  console = {
    earlySetup = true;
    useXkbConfig = true;
  };

  environment.etc."vconsole.conf".text = lib.mkForce ''
    KEYMAP=${config.console.keyMap}
    XKBLAYOUT=${config.services.xserver.xkb.layout}
    XKBOPTIONS="${config.services.xserver.xkb.options}"
  '';
}
