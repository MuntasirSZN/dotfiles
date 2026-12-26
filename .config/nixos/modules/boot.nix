# Bootloader, kernel, initrd, plymouth & related.
{
  lib,
  pkgs,
  ...
}:

{
  boot = {
    kernelPackages = pkgs.linuxPackages_cachyos-bore;

    kernel.sysctl."kernel.perf_event_paranoid" = 1;

    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      autoGenerateKeys.enable = true;
      autoEnrollKeys = {
        enable = true;
        autoReboot = true;
      };
      measuredBoot = {
        enable = true;
        pcrs = [
          0
          1
          2
          3
          4
          7
        ];
      };
      configurationLimit = 4;
      settings = {
        editor = false;
      };
      bootCounting = {
        initialTries = 3;
      };
    };

    loader = {
      systemd-boot = {
        enable = lib.mkForce false;
      };
      timeout = 2;
      efi.canTouchEfiVariables = true;
    };

    consoleLogLevel = 3;

    initrd = {
      systemd.tpm2.enable = true;
      kernelModules = [ "i915" ];
    };

    kernelParams = [
      "quiet"
      "udev.log_level=3"
      "systemd.show_status=auto"
    ];

    plymouth = {
      enable = true;
      theme = "cross_hud";
      font = "${pkgs.nerd-fonts.fira-code}/share/fonts/truetype/NerdFonts/FiraCode/FiraCodeNerdFontMono-Medium.ttf";
      themePackages = with pkgs; [
        (adi1090x-plymouth-themes.override {
          selected_themes = [ "cross_hud" ];
        })
      ];
    };
  };
}
