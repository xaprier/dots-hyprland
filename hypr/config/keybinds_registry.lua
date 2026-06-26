return function(fn, vars)
    local function bind(keys, description, action, options)
        return {
            keys = keys,
            description = description,
            action = action,
            options = options or {},
        }
    end

    local function submap_bind(keys, description, action, options)
        return {
            keys = keys,
            description = description,
            action = action,
            options = options or {},
        }
    end

    local sections = {
        {
            title = "Caelestia launchers",
            items = {
                bind(vars.kbSession, "Open session menu", function() return hl.dsp.global("caelestia:session") end),
                bind(vars.kbShowSidebar, "Toggle sidebar", function() return hl.dsp.global("caelestia:sidebar") end),
                bind(vars.kbClearNotifs, "Clear notifications", function() return hl.dsp.global("caelestia:clearNotifs") end, { locked = true }),
                bind(vars.kbShowPanels, "Toggle panels", function() return hl.dsp.global("caelestia:showall") end),
                bind(vars.kbLock, "Lock session", function() return hl.dsp.global("caelestia:lock") end),
                bind(vars.kbLauncher, "Open launcher", function() return hl.dsp.exec_cmd(vars.launcher) end, { release = true }),
                bind(vars.kbCaelestiaLauncher, "Open Caelestia launcher", function() return hl.dsp.exec_cmd(vars.caelestiaLauncher) end, { release = true }),
                bind(vars.kbCheatsheet, "Show key cheatsheet", function() return hl.dsp.exec_cmd("sh $HOME/.config/hypr/scripts/cheatsheet.sh") end),
            },
        },
        {
            title = "Kill and restart",
            items = {
                bind("CTRL + SUPER + SHIFT + R", "Restart Caelestia", function() return hl.dsp.exec_cmd("qs -c caelestia kill") end, { release = true }),
                bind("CTRL + SUPER + ALT + R", "Kill and relaunch Caelestia", function() return hl.dsp.exec_cmd("qs -c caelestia kill; sleep .1; caelestia shell -d") end, { release = true }),
            },
        },
        {
            title = "Screen and audio controllers",
            items = {
                bind("XF86MonBrightnessUp", "Increase brightness", function() return hl.dsp.global("caelestia:brightnessUp") end, { locked = true }),
                bind("XF86MonBrightnessDown", "Decrease brightness", function() return hl.dsp.global("caelestia:brightnessDown") end, { locked = true }),
                bind(vars.kbMediaToggle, "Toggle media playback", function() return hl.dsp.global("caelestia:mediaToggle") end, { locked = true }),
                bind("XF86AudioPlay", "Toggle media playback", function() return hl.dsp.global("caelestia:mediaToggle") end, { locked = true }),
                bind("XF86AudioPause", "Toggle media playback", function() return hl.dsp.global("caelestia:mediaToggle") end, { locked = true }),
                bind(vars.kbMediaNext, "Next media track", function() return hl.dsp.global("caelestia:mediaNext") end, { locked = true }),
                bind("XF86AudioNext", "Next media track", function() return hl.dsp.global("caelestia:mediaNext") end, { locked = true }),
                bind(vars.kbMediaPrev, "Previous media track", function() return hl.dsp.global("caelestia:mediaPrev") end, { locked = true }),
                bind("XF86AudioPrev", "Previous media track", function() return hl.dsp.global("caelestia:mediaPrev") end, { locked = true }),
                bind("XF86AudioStop", "Stop media playback", function() return hl.dsp.global("caelestia:mediaStop") end, { locked = true }),
            },
        },
        {
            title = "Workspaces management",
            items = {},
        },
        {
            title = "Apps",
            items = {
                bind(vars.kbBrowser, "Launch browser", function() return hl.dsp.exec_cmd(vars.browser) end),
                bind(vars.kbFileExplorer, "Launch file manager", function() return hl.dsp.exec_cmd(vars.fileExplorer) end),
                bind(vars.kbEditor, "Launch editor", function() return hl.dsp.exec_cmd(vars.editor) end),
                bind(vars.kbSettings, "Open settings", function() return hl.dsp.exec_cmd(vars.settings) end),
                bind(vars.kbSettingsCaelestia, "Open Caelestia settings", function() return hl.dsp.exec_cmd(vars.caelestiaSettings) end),
                bind(vars.kbTerminal, "Open terminal", function() return hl.dsp.exec_cmd(vars.terminal) end),
                bind(vars.kbColorPicker, "Pick color from screen", function() return hl.dsp.exec_cmd(vars.colorPicker) end),
                bind(vars.kbSound, "Open sound app", function() return hl.dsp.exec_cmd(vars.sound) end),
                bind(vars.kbSoundController, "Open sound controller", function() return hl.dsp.exec_cmd(vars.soundController) end),
            },
        },
        {
            title = "Window actions",
            items = {
                bind(vars.kbCloseWindow, "Close window", function() return hl.dsp.window.close() end),
                bind(vars.kbPinWindow, "Pin window(should be floating)", function() return hl.dsp.window.pin() end),
                bind(vars.kbToggleWindowFloating, "Toggle floating", function() return hl.dsp.window.float({ action = "toggle" }) end),
                bind(vars.kbWindowFullscreen, "Toggle fullscreen", function() return hl.dsp.window.fullscreen({ mode = "fullscreen" }) end),
                bind(vars.kbWindowBorderedFullscreen, "Toggle maximized fullscreen", function() return hl.dsp.window.fullscreen({ mode = "maximized" }) end),
            },
        },
        {
            title = "Special workspace toggles",
            items = {
                bind(vars.kbSpecialWs, "Toggle special workspace", function() return hl.dsp.workspace.toggle_special("magic") end),
                bind(vars.kbSystemMonitorWs, "Toggle system monitor", function() return hl.dsp.exec_cmd("caelestia toggle sysmon") end),
                bind(vars.kbMusicWs, "Toggle music workspace", function() return hl.dsp.exec_cmd("caelestia toggle music") end),
                bind(vars.kbTodoWs, "Toggle todo workspace", function() return hl.dsp.exec_cmd("caelestia toggle todo") end),
            },
        },
        {
            title = "Utilities",
            items = {
                bind(vars.kbPrintScreen, "Take screenshot", function() return hl.dsp.exec_cmd("caelestia screenshot") end, { locked = true }),
                bind(vars.kbScreenshotFreeze, "Freeze screenshot selection", function() return hl.dsp.global("caelestia:screenshotFreeze") end),
                bind(vars.kbRecordScreen, "Record fullscreen with sound", function() return hl.dsp.exec_cmd("caelestia record -s") end),
                bind(vars.kbRecordScreenNoSound, "Record fullscreen without sound", function() return hl.dsp.exec_cmd("caelestia record") end),
                bind(vars.kbRecordScreenRegion, "Record screen region without sound", function() return hl.dsp.exec_cmd("caelestia record -r") end),
            },
        },
        {
            title = "Clipboard and emoji picker",
            items = {
                bind(vars.kbClipboardManager, "Open clipboard manager", function() return hl.dsp.exec_cmd("pkill fuzzel || caelestia clipboard") end),
                bind(vars.kbClipboardManagerDelete, "Delete clipboard entry", function() return hl.dsp.exec_cmd("pkill fuzzel || caelestia clipboard -d") end),
                bind(vars.kbEmojiPicker, "Open emoji picker", function() return hl.dsp.exec_cmd("pkill fuzzel || caelestia emoji -p") end),
            },
        },
        {
            title = "Volume",
            items = {
                bind("XF86AudioMicMute", "Toggle microphone mute", function() return hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle") end, { locked = true }),
                bind("XF86AudioMute", "Toggle audio mute", function() return hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle") end, { locked = true }),
                bind("SUPER + SHIFT + M", "Toggle audio mute", function() return hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle") end, { locked = true }),
                bind(
                    "XF86AudioRaiseVolume",
                    "Raise volume",
                    function()
                        return hl.dsp.exec_cmd(
                            "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l " ..
                            (vars.volumeMax / 100) .. " @DEFAULT_AUDIO_SINK@ " .. vars.volumeStep .. "%+"
                        )
                    end,
                    { locked = true, repeating = true }
                ),
                bind(
                    "XF86AudioLowerVolume",
                    "Lower volume",
                    function()
                        return hl.dsp.exec_cmd(
                            "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ " .. vars.volumeStep .. "%-"
                        )
                    end,
                    { locked = true, repeating = true }
                ),
            },
        },
        {
            title = "Sleep",
            items = {
                bind(vars.kbSleep, "Sleep the session", function() return hl.dsp.exec_cmd(vars.sleepGestureCmd) end, { locked = true }),
            },
        },
        {
            title = "Window movement and resizing",
            items = {
                bind(vars.mainMod .. " + left", "Focus window left", function() return hl.dsp.focus({ direction = "left" }) end),
                bind(vars.mainMod .. " + right", "Focus window right", function() return hl.dsp.focus({ direction = "right" }) end),
                bind(vars.mainMod .. " + up", "Focus window up", function() return hl.dsp.focus({ direction = "up" }) end),
                bind(vars.mainMod .. " + down", "Focus window down", function() return hl.dsp.focus({ direction = "down" }) end),
                bind(vars.mainMod .. " + SHIFT + left", "Move window left", function() return hl.dsp.window.move({ direction = "left" }) end),
                bind(vars.mainMod .. " + SHIFT + right", "Move window right", function() return hl.dsp.window.move({ direction = "right" }) end),
                bind(vars.mainMod .. " + SHIFT + up", "Move window up", function() return hl.dsp.window.move({ direction = "up" }) end),
                bind(vars.mainMod .. " + SHIFT + down", "Move window down", function() return hl.dsp.window.move({ direction = "down" }) end),
                bind(vars.kbMoveWinToSpecialWs, "Move window to special workspace", function() return hl.dsp.window.move({ workspace = "special:magic" }) end),
                bind(vars.mainMod .. " + mouse_down", "Go to next workspace", function() return hl.dsp.focus({ workspace = "e+1" }) end),
                bind(vars.mainMod .. " + mouse_up", "Go to previous workspace", function() return hl.dsp.focus({ workspace = "e-1" }) end),
                bind(vars.mainMod .. " + mouse:272", "Drag window", function() return hl.dsp.window.drag() end, { mouse = true }),
                bind(vars.mainMod .. " + mouse:273", "Resize window", function() return hl.dsp.window.resize() end, { mouse = true }),
                bind(vars.mainMod .. " + R", "Enter resize mode", function() return hl.dsp.submap("resize") end),
                bind(vars.mainMod .. " + R", "Notify resize mode activated", function() return hl.dsp.exec_cmd("notify-send 'Resize mode activated' 'Press Escape to exit'") end, { release = true }),
            },
        },
        {
            title = "Resize mode",
            submap = "resize",
            items = {
                submap_bind("right", "Resize Mode: Increase window width", function() return hl.dsp.window.resize({ x = 10, y = 0, relative = true }) end, { repeating = true }),
                submap_bind("left", "Resize Mode: Decrease window width", function() return hl.dsp.window.resize({ x = -10, y = 0, relative = true }) end, { repeating = true }),
                submap_bind("up", "Resize Mode: Increase window height", function() return hl.dsp.window.resize({ x = 0, y = 10, relative = true }) end, { repeating = true }),
                submap_bind("down", "Resize Mode: Decrease window height", function() return hl.dsp.window.resize({ x = 0, y = -10, relative = true }) end, { repeating = true }),
                submap_bind("escape", "Resize Mode: Exit resize mode", function() return hl.dsp.submap("reset") end),
                submap_bind("escape", "Resize Mode: Notify resize mode exited", function() return hl.dsp.exec_cmd("notify-send 'Resize Mode' 'Exited'") end, { release = true }),
            },
        },
    }

    do
        local workspace_items = {}

        for i = 1, 10 do
            local key = i % 10
            workspace_items[#workspace_items + 1] = bind(vars.kbMoveWinToWs .. " + " .. key, "Move window to workspace " .. i, function() return fn.wsaction("move", "", i) end)
            workspace_items[#workspace_items + 1] = bind(vars.kbMoveWinToWsGroup .. " + " .. key, "Move window group to workspace " .. i, function() return fn.wsaction("move", "group", i) end)
            workspace_items[#workspace_items + 1] = bind(vars.kbGoToWs .. " + " .. key, "Switch to workspace " .. i, function() return fn.wsaction("focus", "", i) end)
            workspace_items[#workspace_items + 1] = bind(vars.kbGoToWsGroup .. " + " .. key, "Switch to workspace group " .. i, function() return fn.wsaction("focus", "group", i) end)
        end

        workspace_items[#workspace_items + 1] = bind(vars.kbNextWs, "Go to next workspace", function() return hl.dsp.focus({ workspace = "e+1" }) end)
        workspace_items[#workspace_items + 1] = bind(vars.kbPrevWs, "Go to previous workspace", function() return hl.dsp.focus({ workspace = "e-1" }) end)
        workspace_items[#workspace_items + 1] = bind(vars.kbMoveWinToSpecialWs, "Move window to special workspace", function() return hl.dsp.window.move({ workspace = "special:magic" }) end)

        sections[4] = {
            title = "Workspaces management",
            items = workspace_items,
        }
    end

    return {
        sections = sections,
    }
end
