local vars = require("config.variables")
local fn   = require("config.functions")

hl.on("hyprland.start", function()
    -- Start shell
	hl.exec_cmd("caelestia shell -d")

	-- Keyring and auth
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

    -- Clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Auto delete trash 30 days old
    hl.exec_cmd("trash-empty 30")

    -- Cursors
    hl.exec_cmd("hyprctl setcursor " .. vars.cursorTheme .. " " .. vars.cursorSize)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme " .. vars.cursorTheme)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size " .. vars.cursorSize)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme " .. vars.gtkTheme)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface icon-theme " .. vars.iconTheme)

    -- Location provider and night light
    hl.exec_cmd("/usr/lib/geoclue-2.0/demos/agent")
    hl.exec_cmd("sleep 1 && gammastep")

    -- Forward bluetooth media commands to MPRIS
    hl.exec_cmd("mpris-proxy")
	
	hl.exec_cmd("equibop")
	hl.exec_cmd("~/.local/bin/mount-veracrypt.sh")
end)
