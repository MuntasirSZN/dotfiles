-- DMS Window Rules — managed by Dux Modular Shell
-- Do not edit manually; changes may be overwritten

-- DMS-RULE: id=wr_1783865154503741417, name=zen-beta
hl.window_rule({ match = { class = "^zen-beta$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1783865286482734489, name=com.danklinux.dms
hl.window_rule({ match = { class = "^com.danklinux.dms$" }, opacity = 0.8 })

-- DMS-RULE: id=wr_1784819019436443309, name=org.gnome.Evince
hl.window_rule({ match = { class = "^org.gnome.Evince$" }, opacity = 0.79 })

-- DMS-RULE: id=wr_1786116850796171897, name=net.lutris.Lutris
hl.window_rule({ match = { class = "^net.lutris.Lutris$" }, opacity = 0.9 })

-- DMS-RULE: id=wr_1786260944188401855, name=gamescope
hl.window_rule({ match = { class = "^gamescope$" }, no_blur = true, opaque = true })

-- DMS-RULE: id=wr_1788084234955106789, name=com.danklinux.dankcalendar
hl.window_rule({ match = { class = "^com.danklinux.dankcalendar$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1788169893387405532, name=gcr-prompter
hl.window_rule({ match = { class = "^gcr-prompter$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1788773777735113730, name=Vireo
hl.window_rule({ match = { class = "^co.hyprlab.Vireo$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1788793588949151244, name=org.x.GnomeOnlineAccountsGtk
hl.window_rule({ match = { class = "^org.x.GnomeOnlineAccountsGtk$" }, opacity = 0.85 })

-- DMS-RULE: id=dms-floating-windows, name=DMS Floating Windows
hl.window_rule({ match = { class = "^(dev\\.duxlabs\\.shell|com\\.danklinux\\.dms)$" }, float = true })

-- DMS-RULE: id=wr_1789294976423312678, name=org.gnome.NautilusPreviewer
hl.window_rule({ match = { class = "^org.gnome.NautilusPreviewer$" }, float = true })

-- DMS-RULE: id=wr_1789295294790660622, name=org.gnome.Fractal
hl.window_rule({ match = { class = "^org.gnome.Fractal$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1790441993370631993, name=io.gitlab.news_flash.NewsFlash
hl.window_rule({ match = { class = "^io.gitlab.news_flash.NewsFlash$" }, opacity = 0.9 })

-- DMS-RULE: id=wr_1791302098448274318, name=zapfast
hl.window_rule({ match = { class = "^zapfast$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1792168883692097926, name=org.keepassxc.KeePassXC
hl.window_rule({ match = { class = "^org.keepassxc.KeePassXC$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1793251179787107313, name=dev.duxlabs.files
hl.window_rule({ match = { class = "^dev.duxlabs.files$" }, float = true, opacity = 0.85, size = { 1300, 800 } })

-- DMS-RULE: id=wr_1793254731438617633, name=dev.duxlabs.calendar
hl.window_rule({ match = { class = "^dev.duxlabs.calendar$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1793367064162367860, name=meiro
hl.window_rule({ match = { class = "^meiro$" }, opacity = 0.8 })

-- DMS-RULE: id=wr_1793888544292611338, name=nwg-look
hl.window_rule({ match = { class = "^nwg-look$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1796314820578889864, name=equibop
hl.window_rule({ match = { class = "^equibop$" }, opacity = 0.8 })

-- DMS-RULE: id=wr_1796828371351435055, name=ai.storyteller.pdfcraft
hl.window_rule({ match = { class = "^ai.storyteller.pdfcraft$" }, opacity = 0.85 })

-- DMS-RULE: id=wr_1797857497408412726, name=ai.opencode.desktop
hl.window_rule({ match = { class = "^ai.opencode.desktop$" }, opacity = 0.85 })

-- DMS-RULE: id=dms-window-opaque, name=DMS Window Opaque
hl.window_rule({ match = { class = "^(dev\\.duxlabs\\.shell|com\\.danklinux\\.dms)$" }, opaque = true })
