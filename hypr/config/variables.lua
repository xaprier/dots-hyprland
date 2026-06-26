local scheme = require("scheme.current")

local mod = "SUPER" -- SUPER , ALT

return {
    ------------------
    ---- HYPRLAND ----
    ------------------
    mainMod                    = mod,

    -- Apps
    terminal                   = "foot",
    browser                    = "zen-browser",
    editor                     = "code",
    fileExplorer               = "dolphin",
    audioSettings              = "pavucontrol",
    colorPicker                = "hyprpicker -a",
    sound                      = "hyprpwcenter",
    settings                   = "code ~/.config/hypr/",
    caelestiaSettings          = "caelestia shell nexus open",
    soundController            = "pavucontrol",
    launcher                   = "pkill fuzzel || fuzzel",
    caelestiaLauncher          = "caelestia shell drawers toggle launcher",


    -- Touchpad
    touchpadDisableTyping      = true,
    touchpadScrollFactor       = 0.3,
    gestureFingers             = 3,
    workspaceSwipeFingers      = 4,
    gestureFingersMore         = 4,

    -- Blur
    blurEnabled                = true,
    blurSpecialWs              = false,
    blurPopups                 = true,
    blurInputMethods           = true,
    blurSize                   = 8,
    blurPasses                 = 2,
    blurXray                   = false,

    -- Shadow
    shadowEnabled              = true,
    shadowRange                = 15,
    shadowRenderPower          = 4,
    shadowColour               = "rgba(" .. scheme.inversePrimary .. "10)",

    -- Gaps
    workspaceGaps              = 20,
    windowGapsIn               = 5,
    windowGapsOut              = 10,
    singleWindowGapsOut        = 20,

    -- Window styling
    windowOpacity              = 0.95,
    windowRounding             = 15,
    windowBorderSize           = 1,
    activeWindowBorderColour   = "rgba(" .. scheme.primary .. "e6)",
    inactiveWindowBorderColour = "rgba(" .. scheme.onSurfaceVariant .. "11)",

    -- Misc
    volumeStep                 = 10,
    volumeMax                  = 100,
    cursorTheme                = "sweet-cursors",
    cursorSize                 = 24,
    gtkTheme                   = "Juno-palenight-v40",
    iconTheme                  = "Kora",
    sleepGestureCmd            = "systemctl suspend-then-hibernate",

    ------------------
    ---- KEYBINDS ----
    ------------------

    -- Workspaces
    kbMoveWinToWs              = mod .. " + SHIFT",
    kbMoveWinToWsGroup         = mod .. " + ALT",
    kbGoToWs                   = mod .. "",
    kbGoToWsGroup              = mod .. " + CTRL",
    kbNextWs                   = mod .. " + CTRL + Right",
    kbPrevWs                   = mod .. " + CTRL + Left",
    kbMoveWinToSpecialWs       = mod .. " + SHIFT + S",

    -- Window Group
    kbWindowGroupCycleNext     = "ALT + TAB",
    kbWindowGroupCyclePrev     = "SHIFT + ALT + TAB",
    kbUngroup                  = mod .. " + U",
    kbToggleGroup              = mod .. " + Comma",

    -- Window Action
    kbMoveWindow               = mod .. " + Z",
    kbResizeWindow             = mod .. " + X",
    kbPinWindow                = mod .. " + P",
    kbWindowFullscreen         = mod .. " + F",
    kbWindowBorderedFullscreen = mod .. " + ALT + F",
    kbToggleWindowFloating     = mod .. " + space",
    kbCloseWindow              = mod .. " + Q",

    -- Special workspaces toggles
    kbSpecialWs                = mod .. " + S",
    kbSystemMonitorWs          = mod .. " + Escape",
    kbMusicWs                  = mod .. " + M",
    kbTodoWs                   = mod .. " + T",

    -- Apps
    kbTerminal                 = mod .. " + Return",
    kbBrowser                  = mod .. " + F1",
    kbFileExplorer             = mod .. " + F2",
    kbEditor                   = mod .. " + F3",
    kbSettings                 = mod .. " + F4",
    kbSettingsCaelestia        = mod .. " + F5",
    kbColorPicker              = mod .. " + C",
    kbSound                    = mod .. " + E",
    kbSoundController          = mod .. " + SHIFT + E",
    kbScreenshot               = "ALT + S",

    -- Media
    kbMediaPrev                = mod .. " + CTRL + Minus",
    kbMediaNext                = mod .. " + CTRL + Equal",
    kbMediaToggle              = mod .. " + CTRL + Space",
    
    -- Misc
    kbSession                  = "CTRL + ALT + Delete",
    kbShowSidebar              = mod .. " + N",
    kbClearNotifs              = "CTRL + ALT + C",
    kbShowPanels               = mod .. " + K",
    kbLock                     = mod .. " + L",
    kbRestoreLock              = mod .. " + ALT + L",
    kbSleep                    = mod .. " + SHIFT + L",
    kbLauncher                 = mod .. " + D",
    kbCaelestiaLauncher        = mod .. " + SHIFT + D",
    kbCheatsheet               = mod .. " + F12",

    -- Utilities
    kbPrintScreen              = "Print",
    kbScreenshotFreeze         = "ALT + S",
    kbScreenshotArea           = mod .. " + S",
    kbRecordScreen             = mod .. " + ALT + R",
    kbRecordScreenNoSound      = "CTRL + ALT + R",
    kbRecordScreenRegion       = mod .. " + SHIFT + ALT + R",
    
    kbClipboardManager         = mod .. " + V",
    kbClipboardManagerDelete   = mod .. " + ALT + V",
    kbEmojiPicker              = mod .. " + Period",
}
