---------------
-- AUTOSTART --
---------------

hl.on("hyprland.start", function()
  hl.exec_cmd("noctalia")
  hl.exec_cmd("vicinae server")
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("kdeconnect-indicator")
  hl.exec_cmd("hyprctl setcursor BreezeX-Light-hyprcursor 28")
  hl.exec_cmd("bongocat --watch-config -c ~/.config/bongocat/bongocat.conf")
end)
