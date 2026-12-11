-- Your keybinds. dms setup never overwrites this file.
-- Loaded after binds.lua: binding a stock key here replaces it, hl.unbind("SUPER + X") frees it.
-- Saving in the DMS keybind editor rewrites this file and keeps only hl.bind/hl.unbind lines.

hl.unbind("ALT + Print")
hl.bind("ALT + Print", hl.dsp.exec_cmd("sh -c \"dms ipc call quickCapture screenshot window float\""))
hl.unbind("CTRL + Print")
hl.bind("CTRL + Print", hl.dsp.exec_cmd("sh -c \"dms ipc call quickCapture screenshot full float\""))
hl.unbind("Print")
hl.bind("Print", hl.dsp.exec_cmd("sh -c \"dms ipc call quickCapture screenshot region float\""))
hl.unbind("SUPER + C")
hl.bind("SUPER + C", hl.dsp.exec_cmd("dms ipc call wallhavenCarousel toggle"), { description = "Wallhaven Carousel" })
hl.unbind("SUPER + Return")
hl.bind("SUPER + Return", hl.dsp.exec_cmd("ghostty +new-window"))
hl.unbind("SUPER + T")
hl.bind("SUPER + T", hl.dsp.exec_cmd("ghostty +new-window"), { description = "ghostty" })
hl.unbind("SUPER + D")
hl.bind("SUPER + D", hl.dsp.exec_cmd("vicinae toggle"))
hl.unbind("SUPER + V")
hl.bind("SUPER + V", hl.dsp.exec_cmd("vicinae vicinae://launch/clipboard/history"))
hl.unbind("SUPER + SHIFT + BracketLeft")
hl.unbind("SUPER + SHIFT + BracketRight")
hl.unbind("SUPER + SHIFT + Tab")
