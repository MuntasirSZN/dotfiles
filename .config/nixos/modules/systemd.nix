# Systemd tweaks, oomd, tmpfiles etc

_:

{
  systemd = {
    services = {
      dnscrypt-proxy.serviceConfig.StateDirectory = "dnscrypt-proxy";
      # It's not a company PC or something. Also, I get this weird error
      # no more space left on device, so its useless anyway. (Tried clearing the tpm)
      "systemd-pcrlogin@".enable = false;
      "polkit-agent-helper@" = {
        serviceConfig = {
          PrivateDevices = "no";
          DevicePolicy = "auto";
          DeviceAllow = [
            "char-video4linux rw"
            "char-media rw"
            "char-drm rw"
            "/dev/uinput rw"
          ];
        };
      };
    };

    # x86sim needs /opt.
    tmpfiles.rules = [ "d /opt 0755 root root -" ];

    # I use earlyoom.
    oomd.enable = false;
  };
}
