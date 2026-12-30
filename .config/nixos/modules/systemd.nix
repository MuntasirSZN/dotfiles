# Systemd tweaks, oomd, tmpfiles etc

_:

{
  systemd-nix = { pkgs, systemd, ... }: {
    dropIns = {
      "polkit-agent-helper@.service".device-access.Service = {
        PrivateDevices = false;
        DevicePolicy = "auto";
        DeviceAllow = [
          "char-video4linux rw"
          "char-media rw"
          "char-drm rw"
          "/dev/uinput rw"
        ];
      };
    };

    user.units = {
      "rclone-google.service" = {
        Unit = {
          Description = "Rclone Google Drive Mount";
          After = [ "network-online.target" ];
          Wants = [ "network-online.target" ];
        };
        Service = {
          Type = "notify";
          ExecStart = ''
            ${pkgs.rclone}/bin/rclone mount 'Google Muntasir:' %h/google \
              --cache-dir=%h/.cache/rclone-google \
              --vfs-cache-mode=full \
              --vfs-cache-max-size=10G \
              --vfs-cache-max-age=168h \
              --vfs-cache-poll-interval=1m \
              --vfs-write-back=1s \
              --buffer-size=16M \
              --dir-cache-time=1h \
              --attr-timeout=10s \
              --write-back-cache
          '';
          ExecStop = "${pkgs.fuse}/bin/fusermount -u %h/google";
          Restart = "on-failure";
          RestartSec = 10;
        };
        Install.WantedBy = "default.target";
      };

      "openbangla.service" = {
        Unit = {
          Description = "Run OpenBangla";
          After = [ "dms.service" ];
          PartOf = [ "dms.service" ];
        };
        Service = {
          Type = "simple";
          ExecStart = "${pkgs.openbangla-keyboard}/bin/openbangla-gui --tray";
          ExecStartPre = "${pkgs.coreutils-full}/bin/sleep 8";
          ExecCondition = "${pkgs.systemd}/lib/systemd/systemd-xdg-autostart-condition '' 'KDE:GNOME:COSMIC'";
          Restart = "on-failure";
          RestartSec = "10s";
        };
        Install.WantedBy = "dms.service";
      };

      "disable-hda-automute.service" = {
        Unit = {
          Description = "Disable HDA auto-mute so rear speakers work with front headphones";
          After = [
            "pipewire.service"
            "wireplumber.service"
          ];
        };
        Service = {
          Type = "oneshot";
          ExecStart = systemd.script {
            inherit pkgs;
            name = "disable-hda-automute";
            runtimeInputs = [ pkgs.alsa-utils ];
            text = ''
              for _ in {1..20}; do
                for card in {0..7}; do
                  controls=$(amixer -c "$card" scontrols 2>/dev/null || true)
                  if [[ "$controls" == *"Auto-Mute Mode"* ]]; then
                    state=$(amixer -c "$card" get 'Auto-Mute Mode' 2>/dev/null | grep Item0 || true)
                    if [[ "$state" == *Disabled* ]]; then
                      exit 0
                    fi
                    if amixer -c "$card" sset 'Auto-Mute Mode' Disabled >/dev/null 2>&1; then
                      echo "disable-hda-automute: FIXED card=$card was=$state now=Disabled"
                      exit 0
                    else
                      echo "disable-hda-automute: card=$card found but sset failed" >&2
                    fi
                  fi
                done
                sleep 0.5
              done
              echo "disable-hda-automute: FAILED no usable Auto-Mute Mode control after 10s" >&2
              exit 1
            '';
          };
        };
        Install.WantedBy = "default.target";
      };

      "disable-hda-automute.timer" = {
        Unit.Description = "Keep HDA auto-mute disabled";
        Timer = {
          OnBootSec = "10s";
          OnUnitActiveSec = "2s";
          AccuracySec = "1s";
        };
        Install.WantedBy = "timers.target";
      };
    };
  };

  systemd = {
    services = {
      # It's not a company PC or something. Also, I get this weird error
      # no more space left on device, so its useless anyway. (Tried clearing the tpm)
      "systemd-pcrlogin@".enable = false;
    };

    # x86sim needs /opt.
    tmpfiles.rules = [ "d /opt 0755 root root -" ];

    # I use earlyoom.
    oomd.enable = false;
  };
}
