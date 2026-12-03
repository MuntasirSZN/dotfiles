# Hjem replacement for `stow */` run in this repo.
#
# Mirrors every symlink GNU Stow 2.4.1 creates into $HOME from each
# package directory, honouring `.stow-local-ignore`. Source = a file or
# directory in this repo; target = path relative to `directory`.
# Regenerate/extend when adding packages.
_:

let
  home = "/home/muntasir";
  dotfiles = home + "/.dotfiles";

  # target (relative to `directory`) -> source in this repo
  links = {
    ".bash_profile" = dotfiles + "/bash/.bash_profile";
    ".bashrc" = dotfiles + "/bash/.bashrc";
    ".config/QtProject.conf" = dotfiles + "/qt/.config/QtProject.conf";
    ".config/Vencord" = dotfiles + "/Vencord/.config/Vencord";
    ".config/atuin" = dotfiles + "/atuin/.config/atuin";
    ".config/autostart" = dotfiles + "/autostart/.config/autostart";
    ".config/baloofileinformationrc" = dotfiles + "/rc/.config/baloofileinformationrc";
    ".config/bat" = dotfiles + "/bat/.config/bat";
    ".config/btop" = dotfiles + "/btop/.config/btop";
    ".config/cava" = dotfiles + "/cava/.config/cava";
    ".config/dankcal" = dotfiles + "/dankcal/.config/dankcal";
    ".config/darklyrc" = dotfiles + "/rc/.config/darklyrc";
    ".config/dconf" = dotfiles + "/dconf/.config/dconf";
    ".config/delta" = dotfiles + "/delta/.config/delta";
    ".config/dfiles" = dotfiles + "/dfiles/.config/dfiles";
    ".config/dgop" = dotfiles + "/dgop/.config/dgop";
    ".config/dms" = dotfiles + "/dms/.config/dms";
    ".config/dsearch" = dotfiles + "/dsearch/.config/dsearch";
    ".config/environment.d" = dotfiles + "/environment/.config/environment.d";
    ".config/fastfetch" = dotfiles + "/fastfetch/.config/fastfetch";
    ".config/fcitx" = dotfiles + "/fcitx5/.config/fcitx";
    ".config/fcitx5" = dotfiles + "/fcitx5/.config/fcitx5";
    ".config/filetypesrc" = dotfiles + "/rc/.config/filetypesrc";
    ".config/fish" = dotfiles + "/fish/.config/fish";
    ".config/fontconfig" = dotfiles + "/fontconfig/.config/fontconfig";
    ".config/getquotes" = dotfiles + "/getquotes/.config/getquotes";
    ".config/gh" = dotfiles + "/gh/.config/gh";
    ".config/gh-dash" = dotfiles + "/gh-dash/.config/gh-dash";
    ".config/ghostty" = dotfiles + "/ghostty/.config/ghostty";
    ".config/git" = dotfiles + "/git/.config/git";
    ".config/glow" = dotfiles + "/glow/.config/glow";
    ".config/gtk-3.0" = dotfiles + "/gtk/.config/gtk-3.0";
    ".config/gtk-4.0" = dotfiles + "/gtk/.config/gtk-4.0";
    ".config/gtkrc" = dotfiles + "/rc/.config/gtkrc";
    ".config/gtkrc-2.0" = dotfiles + "/rc/.config/gtkrc-2.0";
    ".config/herdr" = dotfiles + "/herdr/.config/herdr";
    ".config/herdr-automatic-rename" =
      dotfiles + "/herdr-automatic-rename/.config/herdr-automatic-rename";
    ".config/htop" = dotfiles + "/htop/.config/htop";
    ".config/hypr" = dotfiles + "/hypr/.config/hypr";
    ".config/jesseduffield" = dotfiles + "/jesseduffield/.config/jesseduffield";
    ".config/kache" = dotfiles + "/kache/.config/kache";
    ".config/kactivitymanagerdrc" = dotfiles + "/rc/.config/kactivitymanagerdrc";
    ".config/kcminputrc" = dotfiles + "/rc/.config/kcminputrc";
    ".config/kconf_updaterc" = dotfiles + "/rc/.config/kconf_updaterc";
    ".config/kde.org" = dotfiles + "/rc/.config/kde.org";
    ".config/kdeconnect" = dotfiles + "/kdeconnect/.config/kdeconnect";
    ".config/kded5rc" = dotfiles + "/rc/.config/kded5rc";
    ".config/kdedefaults" = dotfiles + "/rc/.config/kdedefaults";
    ".config/kdeglobals" = dotfiles + "/rc/.config/kdeglobals";
    ".config/kglobalshortcutsrc" = dotfiles + "/rc/.config/kglobalshortcutsrc";
    ".config/krdpserverrc" = dotfiles + "/rc/.config/krdpserverrc";
    ".config/ksmserverrc" = dotfiles + "/rc/.config/ksmserverrc";
    ".config/ksplashrc" = dotfiles + "/rc/.config/ksplashrc";
    ".config/ktimezonedrc" = dotfiles + "/rc/.config/ktimezonedrc";
    ".config/kwalletrc" = dotfiles + "/rc/.config/kwalletrc";
    ".config/kwinoutputconfig.json" = dotfiles + "/rc/.config/kwinoutputconfig.json";
    ".config/kwinrc" = dotfiles + "/rc/.config/kwinrc";
    ".config/lazydocker" = dotfiles + "/lazydocker/.config/lazydocker";
    ".config/lazygit" = dotfiles + "/lazygit/.config/lazygit";
    ".config/matugen" = dotfiles + "/matugen/.config/matugen";
    ".config/nixos" = dotfiles + "/nixos/.config/nixos";
    ".config/nvim" = dotfiles + "/neovim/.config/nvim";
    ".config/plasma-localerc" = dotfiles + "/rc/.config/plasma-localerc";
    ".config/plasma-org.kde.plasma.desktop-appletsrc" =
      dotfiles + "/rc/.config/plasma-org.kde.plasma.desktop-appletsrc";
    ".config/plasma_calendar_alternatecalendar" =
      dotfiles + "/rc/.config/plasma_calendar_alternatecalendar";
    ".config/plasma_calendar_holiday_regions" =
      dotfiles + "/rc/.config/plasma_calendar_holiday_regions";
    ".config/plasmanotifyrc" = dotfiles + "/rc/.config/plasmanotifyrc";
    ".config/plasmarc" = dotfiles + "/rc/.config/plasmarc";
    ".config/plasmashellrc" = dotfiles + "/rc/.config/plasmashellrc";
    ".config/posting" = dotfiles + "/posting/.config/posting";
    ".config/qt5ct" = dotfiles + "/qt/.config/qt5ct";
    ".config/qt6ct" = dotfiles + "/qt/.config/qt6ct";
    ".config/silicon" = dotfiles + "/silicon/.config/silicon";
    ".config/spicetify" = dotfiles + "/spicetify/.config/spicetify";
    ".config/starship.toml" = dotfiles + "/starship/.config/starship.toml";
    ".config/superfile" = dotfiles + "/superfile/.config/superfile";
    ".config/topgrade.toml" = dotfiles + "/topgrade/.config/topgrade.toml";
    ".config/trashrc" = dotfiles + "/rc/.config/trashrc";
    ".config/vicinae" = dotfiles + "/vicinae/.config/vicinae";
    ".git-credential-wrapper" = dotfiles + "/git/.git-credential-wrapper";
    ".gitconfig" = dotfiles + "/git/.gitconfig";
    ".gitignore_global" = dotfiles + "/git/.gitignore_global";
    ".gitmessage" = dotfiles + "/git/.gitmessage";
    ".gtkrc-2.0" = dotfiles + "/rc/.gtkrc-2.0";
    ".tmux" = dotfiles + "/tmux/.tmux";
    ".tmux.conf" = dotfiles + "/tmux/.tmux.conf";
    ".zen" = dotfiles + "/zen/.zen";
  };
in
{
  hjem.users.muntasir = {
    directory = home;

    # `source` defaults to a symlink; clobber nothing unless set.
    files = builtins.mapAttrs (_: source: { inherit source; }) links;
  };
}
