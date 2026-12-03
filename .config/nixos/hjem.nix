# Hjem-managed home files. This repo mirrors $HOME: top-level `.config`,
# home-level dotfiles, etc. Each target below is symlinked from `directory`.
# Replaces the old GNU Stow package layout.
_:

let
  home = "/home/muntasir";
  dotfiles = home + "/.dotfiles";

  # target (relative to `directory`) -> source in this repo (same relative path)
  links = {
    ".bash_profile" = dotfiles + "/.bash_profile";
    ".bashrc" = dotfiles + "/.bashrc";
    ".config/QtProject.conf" = dotfiles + "/.config/QtProject.conf";
    ".config/Vencord" = dotfiles + "/.config/Vencord";
    ".config/atuin" = dotfiles + "/.config/atuin";
    ".config/autostart" = dotfiles + "/.config/autostart";
    ".config/baloofileinformationrc" = dotfiles + "/.config/baloofileinformationrc";
    ".config/bat" = dotfiles + "/.config/bat";
    ".config/btop" = dotfiles + "/.config/btop";
    ".config/cava" = dotfiles + "/.config/cava";
    ".config/dankcal" = dotfiles + "/.config/dankcal";
    ".config/darklyrc" = dotfiles + "/.config/darklyrc";
    ".config/dconf" = dotfiles + "/.config/dconf";
    ".config/delta" = dotfiles + "/.config/delta";
    ".config/dfiles" = dotfiles + "/.config/dfiles";
    ".config/dgop" = dotfiles + "/.config/dgop";
    ".config/dms/monitors.json" = dotfiles + "/.config/dms/monitors.json";
    ".config/dms/plugin_settings.json" = dotfiles + "/.config/dms/plugin_settings.json";
    ".config/dms/plugins.lock.json" = dotfiles + "/.config/dms/plugins.lock.json";
    ".config/dms/settings.json" = dotfiles + "/.config/dms/settings.json";
    ".config/dsearch" = dotfiles + "/.config/dsearch";
    ".config/environment.d" = dotfiles + "/.config/environment.d";
    ".config/fastfetch" = dotfiles + "/.config/fastfetch";
    ".config/fcitx" = dotfiles + "/.config/fcitx";
    ".config/fcitx5" = dotfiles + "/.config/fcitx5";
    ".config/filetypesrc" = dotfiles + "/.config/filetypesrc";
    ".config/fish" = dotfiles + "/.config/fish";
    ".config/fontconfig" = dotfiles + "/.config/fontconfig";
    ".config/getquotes" = dotfiles + "/.config/getquotes";
    ".config/gh" = dotfiles + "/.config/gh";
    ".config/gh-dash" = dotfiles + "/.config/gh-dash";
    ".config/ghostty" = dotfiles + "/.config/ghostty";
    ".config/git" = dotfiles + "/.config/git";
    ".config/glow" = dotfiles + "/.config/glow";
    ".config/gtk-3.0" = dotfiles + "/.config/gtk-3.0";
    ".config/gtk-4.0" = dotfiles + "/.config/gtk-4.0";
    ".config/gtkrc" = dotfiles + "/.config/gtkrc";
    ".config/gtkrc-2.0" = dotfiles + "/.config/gtkrc-2.0";
    ".config/herdr/config.toml" = dotfiles + "/.config/herdr/config.toml";
    ".config/herdr-automatic-rename" = dotfiles + "/.config/herdr-automatic-rename";
    ".config/htop" = dotfiles + "/.config/htop";
    ".config/hypr" = dotfiles + "/.config/hypr";
    ".config/jesseduffield" = dotfiles + "/.config/jesseduffield";
    ".config/kache" = dotfiles + "/.config/kache";
    ".config/kactivitymanagerdrc" = dotfiles + "/.config/kactivitymanagerdrc";
    ".config/kcminputrc" = dotfiles + "/.config/kcminputrc";
    ".config/kconf_updaterc" = dotfiles + "/.config/kconf_updaterc";
    ".config/kde.org" = dotfiles + "/.config/kde.org";
    ".config/kdeconnect" = dotfiles + "/.config/kdeconnect";
    ".config/kded5rc" = dotfiles + "/.config/kded5rc";
    ".config/kdedefaults" = dotfiles + "/.config/kdedefaults";
    ".config/kdeglobals" = dotfiles + "/.config/kdeglobals";
    ".config/kglobalshortcutsrc" = dotfiles + "/.config/kglobalshortcutsrc";
    ".config/krdpserverrc" = dotfiles + "/.config/krdpserverrc";
    ".config/ksmserverrc" = dotfiles + "/.config/ksmserverrc";
    ".config/ksplashrc" = dotfiles + "/.config/ksplashrc";
    ".config/ktimezonedrc" = dotfiles + "/.config/ktimezonedrc";
    ".config/kwalletrc" = dotfiles + "/.config/kwalletrc";
    ".config/kwinoutputconfig.json" = dotfiles + "/.config/kwinoutputconfig.json";
    ".config/kwinrc" = dotfiles + "/.config/kwinrc";
    ".config/lazydocker" = dotfiles + "/.config/lazydocker";
    ".config/lazygit" = dotfiles + "/.config/lazygit";
    ".config/matugen" = dotfiles + "/.config/matugen";
    ".config/nixos" = dotfiles + "/.config/nixos";
    ".config/nvim" = dotfiles + "/.config/nvim";
    ".config/plasma-localerc" = dotfiles + "/.config/plasma-localerc";
    ".config/plasma-org.kde.plasma.desktop-appletsrc" =
      dotfiles + "/.config/plasma-org.kde.plasma.desktop-appletsrc";
    ".config/plasma_calendar_alternatecalendar" =
      dotfiles + "/.config/plasma_calendar_alternatecalendar";
    ".config/plasma_calendar_holiday_regions" = dotfiles + "/.config/plasma_calendar_holiday_regions";
    ".config/plasmanotifyrc" = dotfiles + "/.config/plasmanotifyrc";
    ".config/plasmarc" = dotfiles + "/.config/plasmarc";
    ".config/plasmashellrc" = dotfiles + "/.config/plasmashellrc";
    ".config/posting" = dotfiles + "/.config/posting";
    ".config/qt5ct" = dotfiles + "/.config/qt5ct";
    ".config/qt6ct" = dotfiles + "/.config/qt6ct";
    ".config/silicon" = dotfiles + "/.config/silicon";
    ".config/spicetify" = dotfiles + "/.config/spicetify";
    ".config/starship.toml" = dotfiles + "/.config/starship.toml";
    ".config/superfile" = dotfiles + "/.config/superfile";
    ".config/topgrade.toml" = dotfiles + "/.config/topgrade.toml";
    ".config/trashrc" = dotfiles + "/.config/trashrc";
    ".config/vicinae" = dotfiles + "/.config/vicinae";
    ".git-credential-wrapper" = dotfiles + "/.git-credential-wrapper";
    ".gitconfig" = dotfiles + "/.gitconfig";
    ".gitignore_global" = dotfiles + "/.gitignore_global";
    ".gitmessage" = dotfiles + "/.gitmessage";
    ".gtkrc-2.0" = dotfiles + "/.gtkrc-2.0";
    ".tmux" = dotfiles + "/.tmux";
    ".tmux.conf" = dotfiles + "/.tmux.conf";

  };
in
{
  hjem.users.muntasir = {
    directory = home;

    # `source` defaults to a symlink; clobber nothing unless set.
    files = builtins.mapAttrs (_: source: { inherit source; }) links;
  };
}
