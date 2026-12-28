# Programs configuration (Hyprland, dms-shell, ZSH, GPG, nix-ld, etc.).
{
  config,
  pkgs,
  ...
}:

{
  programs = {
    direnv.enable = true;
    biopass = {
      enable = true;
      services = [
        "sudo"
        "login"
        "dms-greeter"
        "polkit-1"
        "su"
      ];
    };
    # capSysNice isnt enabled, causes failed to inherit capabilities: Operation not permitted.
    # Ananicy-cpp with cachyos-rules is enough, it nices it automatically.
    gamescope = {
      enable = true;
      enableWsi = true;
    };
    steam = {
      enable = true;
      gamescopeSession.enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
    obs-studio = {
      enable = true;
      plugins = with pkgs; [
        obs-studio-plugins.obs-vaapi
        obs-studio-plugins.obs-vkcapture
        obs-studio-plugins.input-overlay
        obs-studio-plugins.obs-multi-rtmp
      ];
    };
    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
        extraPkgs =
          pkgs: with pkgs; [
            icu
            gst_all_1.gstreamer
            gst_all_1.gst-plugins-base
            gst_all_1.gst-plugins-good
            gst_all_1.gst-plugins-bad
            gst_all_1.gst-plugins-ugly
            gst_all_1.gst-plugins-rs
            gst_all_1.gst-libav
            libayatana-appindicator
            gcc
            gcc.cc
            glibc.dev # swift.org clang wants /usr/lib/gcc/<triple>/<ver> (crtbeginS.o, libgcc) and libc headers
            git
            zip
            unzip
            pkg-config
            curl
            openssl
            openssl.dev
            libimobiledevice
            libimobiledevice.dev
            libimobiledevice-glue
            libimobiledevice-glue.dev
            libplist
            libplist.dev
            libusbmuxd
            usbmuxd
            libusb1.dev
            xz.dev
            zlib.dev
            bzip2.dev
            libxml2.dev
            sqlite.dev
            curl.dev
            linuxHeaders
            (python3.withPackages (ps: [
              ps.pip
              ps.virtualenv
            ]))
            libxml2
            sqlite
            ncurses
            libedit
            zlib
            libuuid
            stdenv.cc.cc.lib
          ];
      };
    };
    ydotool.enable = true;
    neovim = {
      enable = true;
      defaultEditor = true;
      withNodeJs = true;
      withPython3 = true;
    };
    gamemode.enable = true;
    kdeconnect.enable = true;

    hyprland.enable = true;
    dux-shell = {
      enable = true;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
    };
    dux-search = {
      enable = true;
      systemd.enable = true;
    };
    dux-calendar = {
      enable = true;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
    };
    dux-files = {
      enable = true;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
      portal.enable = true;
    };

    mtr.enable = true;
    fish.enable = true;
    bash.enable = true;

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    nix-ld = {
      enable = true;
      libraries = config.custom.packages.system;
    };
  };
}
