# All system services.
{
  pkgs,
  config,
  ...
}:

{
  services = {
    kmscon = {
      enable = true;
      config = {
        font-name = "JetBrainsMono Nerd Font Mono";
        palette = "custom";
        palette-black = "69,71,90";
        palette-red = "243,139,168";
        palette-green = "166,227,161";
        palette-yellow = "249,226,175";
        palette-blue = "137,180,250";
        palette-magenta = "245,194,231";
        palette-cyan = "148,226,213";
        palette-light-grey = "186,194,222";
        palette-dark-grey = "88,91,112";
        palette-light-red = "243,139,168";
        palette-light-green = "166,227,161";
        palette-light-yellow = "249,226,175";
        palette-light-blue = "137,180,250";
        palette-light-magenta = "245,194,231";
        palette-light-cyan = "148,226,213";
        palette-white = "166,173,200";
        palette-foreground = "205,214,244";
        palette-background = "30,30,46";
      };
      useXkbConfig = true;
    };
    bootvine.enable = true;
    cast-helper.enable = true;
    udisks2.enable = true;
    power-profiles-daemon.enable = true;
    usbguard = {
      enable = true;
      dbus.enable = true;
      restoreControllerDeviceState = true;
      IPCAllowedUsers = [
        "root"
        "muntasir"
      ];
    };
    geoclue2.enable = true;
    udev.packages = with pkgs; [
      steam-devices-udev-rules
    ];
    flatpak.enable = true;

    thermald.enable = true;
    upower.enable = true;

    printing = {
      enable = true;
      listenAddresses = [ "0.0.0.0:631" ];
      allowFrom = [ "all" ];
      browsing = true;
      defaultShared = true;
      openFirewall = true;
    };

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
      settings.publish = {
        disable-publishing = false;
        disable-user-service-publishing = false;
        publish-addresses = true;
      };
    };

    kanata = {
      enable = true;
      keyboards.mykeyboard = {
        extraDefCfg = ''
          process-unmapped-keys yes
        '';
        config = ''
          (defsrc
            caps j k l ;
          )
          (defvar
            tap-time 150
            hold-time 200
          )

          (defalias
            escctrl (tap-hold 100 100 esc lctl)
            j (tap-hold $tap-time $hold-time j rctl)
            k (tap-hold $tap-time $hold-time k rsft)
            l (tap-hold $tap-time $hold-time l ralt)
            ; (tap-hold $tap-time $hold-time ; rmet)
          )

          (deflayer base
            @escctrl @j @k @l @;
          )
        '';
      };
    };

    snapper = {
      cleanupInterval = "1h";

      configs.home = {
        SUBVOLUME = "/home";

        TIMELINE_CREATE = true;
        TIMELINE_CLEANUP = true;

        TIMELINE_LIMIT_HOURLY = 1;
        TIMELINE_LIMIT_DAILY = 1;
        TIMELINE_LIMIT_WEEKLY = 8;
        TIMELINE_LIMIT_MONTHLY = 0;
        TIMELINE_LIMIT_QUARTERLY = 0;
        TIMELINE_LIMIT_YEARLY = 0;

        NUMBER_CLEANUP = true;
        NUMBER_LIMIT = 10;
      };
    };

    btrfs.autoScrub = {
      enable = true;
      interval = "weekly";
      fileSystems = [ "/" ];
    };

    fwupd.enable = true;
    gnome.gnome-online-accounts.enable = true;
    gvfs.enable = true;

    ananicy = {
      enable = true;
      package = pkgs.ananicy-cpp;
      rulesProvider = pkgs.ananicy-rules-cachyos_git;
      settings = {
        apply_latnice = true;
        check_freq = 15;
        loglevel = "info";
        log_applied_rule = false;
        cgroup_realtime_workaround = false;
      };
    };

    earlyoom = {
      enable = true;
      freeMemThreshold = 15;
      freeSwapThreshold = 80;
      freeMemKillThreshold = 10;
    };

    ntpd-rs.enable = true;
    fstrim.enable = true;

    dnscrypt-proxy = {
      enable = true;
      settings = {
        require_dnssec = true;
        require_nolog = true;
        require_nofilter = false;
        http3 = true;
        server_names = [
          "cloudflare-security"
        ];
        blocked_names.blocked_names_file = "/var/lib/dnscrypt-proxy/blocklist.txt";
        listen_addresses = [
          "127.0.0.1:53"
          "[::1]:53"
        ];
      };
    };

    openssh.enable = true;

    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        options = "caps:escape,numpad:mac";
      };
    };

    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
    };

    libinput.enable = true;

    displayManager.dux-greeter = {
      enable = true;
      compositor = {
        name = "hyprland";
        customConfig = ''
          hl.env("XCURSOR_THEME", "Windows")
          hl.env("XCURSOR_SIZE", 25)
          hl.env("DMS_RUN_GREETER", 1)

          hl.config({
            misc = {
              disable_hyprland_logo = true,
              disable_splash_rendering = true,
            },
          })
        '';
      };
      configHome = "/home/muntasir";
    };
  };

  system.activationScripts.dnscryptBlocklist = ''
    mkdir -p -m 0755 /var/lib/dnscrypt-proxy
    touch /var/lib/dnscrypt-proxy/blocklist.txt
    tmp=$(mktemp)
    fetched=
    for doh in https://1.1.1.2/dns-query https://1.0.0.2/dns-query; do
      if ${pkgs.curl}/bin/curl -fsSL --connect-timeout 5 --max-time 60 \
        --doh-url "$doh" https://big.oisd.nl/domainswild -o "$tmp"; then
        fetched=1
        break
      fi
    done
    if [ -z "$fetched" ] && ${pkgs.curl}/bin/curl -fsSL --connect-timeout 5 --max-time 60 \
      https://big.oisd.nl/domainswild -o "$tmp"; then
      fetched=1
    fi
    if [ -n "$fetched" ] && ! cmp -s "$tmp" /var/lib/dnscrypt-proxy/blocklist.txt; then
      install -m 0644 "$tmp" /var/lib/dnscrypt-proxy/blocklist.txt
      if [ -d /run/systemd/system ]; then
        ${config.systemd.package}/bin/systemctl try-restart --no-block dnscrypt-proxy.service || true
      fi
    fi
    rm -f "$tmp"
  '';
}
