
-- ============================================================================
-- Hyprland Lua Configuration
-- Host: sky
-- Session: UWSM
-- Layout: Master
-- ============================================================================

-- ============================================================================
-- MONITORS
-- ============================================================================

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
    vrr = 1,
})

-- Alternative monitor configuration:
-- hl.monitor({
--     output = "",
--     mode = "2560x1600@90",
--     position = "auto",
--     scale = 1.25,
--     vrr = 0,
-- })


-- ============================================================================
-- AUTOSTART (UWSM)
-- ============================================================================
-- hyprland.start fires once when the compositor starts.
-- This prevents duplicate applications when reloading the config.

hl.on("hyprland.start", function()

    -- Desktop services (hypridle, nm-applet, dunst, and fcitx5 are managed by systemd/UWSM)
    hl.exec_cmd("uwsm app -s b -- waybar -c /home/cozy/system/configs/waybar/config")
    hl.exec_cmd("uwsm app -s b -- wl-paste --watch cliphist store")
--    hl.exec_cmd("uwsm app -s b -- upower-notify")
    hl.exec_cmd("uwsm app -s b -- swaybg -i /home/cozy/system/wallpapers/newyorkblackwhite.jpg")
    hl.exec_cmd("uwsm app -s b -- quickshell -d -p /home/cozy/system/configs/quickshell/shell.qml")

    -- Terminal workspace applications
    hl.exec_cmd("uwsm app -s a -- foot btop")
    hl.exec_cmd("uwsm app -s a -- foot bluetuith")
    hl.exec_cmd("uwsm app -s a -- foot pulsemixer")
    hl.exec_cmd("uwsm app -s a -- foot nvtop")

end)


-- ============================================================================
-- XWAYLAND
-- ============================================================================

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },


-- ============================================================================
-- INPUT
-- ============================================================================

    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        repeat_rate = 50,
        repeat_delay = 200,

        follow_mouse = 1,
        mouse_refocus = false,
        force_no_accel = true,

        touchpad = {
            natural_scroll = true,
            disable_while_typing = false,
        },
    },


-- ============================================================================
-- GENERAL
-- ============================================================================

    general = {
        gaps_in = 4,
        gaps_out = 8,

        border_size = 2,

        col = {
            active_border = "rgba(AAAAAAFF)",
            inactive_border = "rgba(444444FF)",
        },

        layout = "master",
    },


-- ============================================================================
-- DECORATION
-- ============================================================================

    decoration = {
        shadow = {
            enabled = false,
        },

        blur = {
            enabled = false,
        },
    },


-- ============================================================================
-- MASTER LAYOUT
-- ============================================================================

    master = {
        mfact = 0.50,
        orientation = "left",
    },


-- ============================================================================
-- MISC
-- ============================================================================

    misc = {
        disable_hyprland_logo = true,
        enable_anr_dialog = false,
        render_unfocused_fps = 1,
        vrr = 1,
    },


-- ============================================================================
-- RENDER
-- ============================================================================

    render = {
        direct_scanout = 1,
    },


-- ============================================================================
-- DEBUG
-- ============================================================================

    debug = {
        vfr = true,
    },

})


-- ============================================================================
-- ANIMATIONS
-- ============================================================================

-- Disable workspace animations
hl.animation({
    leaf = "workspaces",
    enabled = false,
})

-- Window animations
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 3,
    bezier = "default",
    style = "popin 95%"
})

-- Fade in/out
hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 2,
    bezier = "default"
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 2,
    bezier = "default"
})


-- ============================================================================
-- WINDOW RULES
-- ============================================================================

-- Pinned windows: blue gradient border
hl.window_rule({
    name = "pinned-blue",

    match = {
        pin = true,
    },

    border_color = "rgb(0000AA) rgb(000044)",
})


-- VLC prevents idle when focused
hl.window_rule({
    name = "vlc-idle-always",

    match = {
        class = "^(vlc)$",
    },

    idle_inhibit = "focus",
})


-- ============================================================================
-- MEDIA & HARDWARE CONTROLS
-- ============================================================================

-- Clipboard image picker
hl.bind("SUPER + C",
    hl.dsp.exec_cmd(
        "bash /home/cozy/system/scripts/chiphist-fuzzel-img.sh"
    )
)

-- Audio volume
hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("pamixer -i 5"),
    { repeating = true }
)

hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("pamixer -d 5"),
    { repeating = true }
)

hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("pamixer -t")
)

hl.bind("XF86AudioMicMute",
    hl.dsp.exec_cmd("pamixer --default-source -t")
)


-- Screen brightness
hl.bind("XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl s +1%"),
    { repeating = true }
)

hl.bind("XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl s 1%-"),
    { repeating = true }
)


-- Keyboard backlight
hl.bind("XF86KbdBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl -d asus::kbd_backlight s 1-")
)

hl.bind("XF86KbdBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl -d asus::kbd_backlight s 1+")
)


-- ============================================================================
-- SCREENSHOTS
-- ============================================================================

-- Area screenshot
hl.bind("SUPER + S",
    hl.dsp.exec_cmd(
        'grimblast --freeze copysave area /home/cozy/shots/$(date +smol-%F-%H-%M-%S-%N.png) && notify-send "Smol Screenshot Taken"'
    )
)

-- Full screen screenshot
hl.bind("SUPER + W",
    hl.dsp.exec_cmd(
        'grimblast copysave screen /home/cozy/shots/$(date +wide-%F-%H-%M-%S-%N.png) && notify-send "Wide Screenshot Taken"'
    )
)


-- ============================================================================
-- APPLICATION LAUNCHERS
-- ============================================================================

-- Fuzzel
hl.bind("SUPER + R",
    hl.dsp.exec_cmd("fuzzel")
)

-- Emoji picker
hl.bind("SUPER + E",
    hl.dsp.exec_cmd(
        'bemoji -n && notify-send "Emoji saved to Clipboard"'
    )
)

-- File manager
hl.bind("SUPER + D",
    hl.dsp.exec_cmd("uwsm app -s a -- pcmanfm")
)

-- Firefox
hl.bind("SUPER + SHIFT + B",
    hl.dsp.exec_cmd("uwsm app -s a -- firefox")
)

-- Chrome
hl.bind("SUPER + B",
    hl.dsp.exec_cmd("uwsm app -s a -- google-chrome-stable")
)

-- Terminal
hl.bind("SUPER + T",
    hl.dsp.exec_cmd("foot")
)


-- ============================================================================
-- WINDOW ACTIONS
-- ============================================================================

-- Toggle floating
hl.bind("SUPER + SPACE",
    hl.dsp.window.float({
        action = "toggle",
    })
)

-- Toggle fullscreen
hl.bind("SUPER + F",
    hl.dsp.window.fullscreen({
        action = "toggle",
    })
)

-- Force kill active window
hl.bind("SUPER + SHIFT + Q",
    hl.dsp.window.kill()
)

-- Pin active window
hl.bind("SUPER + SHIFT + P",
    hl.dsp.window.pin({
        action = "toggle",
    })
)


-- ============================================================================
-- SESSION MANAGEMENT
-- ============================================================================

-- Gracefully terminate UWSM session
hl.bind("SUPER + SHIFT + BackSpace",
    hl.dsp.exec_cmd("uwsm stop")
)


-- ============================================================================
-- MASTER LAYOUT CONTROLS
-- ============================================================================

-- Swap active window with master (left side)
hl.bind("SUPER + Return",
    hl.dsp.layout("swapwithmaster")
)

-- Focus previous window
hl.bind("SUPER + K",
    hl.dsp.layout("cycleprev")
)

-- Focus next window
hl.bind("SUPER + J",
    hl.dsp.layout("cyclenext")
)

-- Swap with previous tiled window, or move up when floating
hl.bind("SUPER + SHIFT + K", function()
    local w = hl.get_active_window()
    if w and w.floating then
        hl.dispatch(hl.dsp.window.move({ x = 0, y = -10, relative = true }))
    else
        hl.dispatch(hl.dsp.layout("swapprev"))
    end
end, { repeating = true })

-- Swap with next tiled window, or move down when floating
hl.bind("SUPER + SHIFT + J", function()
    local w = hl.get_active_window()
    if w and w.floating then
        hl.dispatch(hl.dsp.window.move({ x = 0, y = 10, relative = true }))
    else
        hl.dispatch(hl.dsp.layout("swapnext"))
    end
end, { repeating = true })

-- Change master orientation
hl.bind("SUPER + SHIFT + Tab",
    hl.dsp.layout("orientationprev")
)


-- ============================================================================
-- WINDOW CYCLING
-- ============================================================================

-- Cycle window + bring it to the top
hl.bind("SUPER + Tab", function()

    hl.dispatch(
        hl.dsp.window.cycle_next()
    )

    hl.dispatch(
        hl.dsp.window.alter_zorder({
            mode = "top",
        })
    )

end)


-- ============================================================================
-- MASTER FACTOR
-- ============================================================================

-- Adjust master width
hl.bind("SUPER + H",
    hl.dsp.layout("mfact -0.05")
)

hl.bind("SUPER + L",
    hl.dsp.layout("mfact +0.05")
)


-- ============================================================================
-- MOVE ACTIVE WINDOW
-- ============================================================================

-- Move left (floating)
hl.bind("SUPER + SHIFT + H",
    hl.dsp.window.move({
        x = -10,
        y = 0,
        relative = true,
    }),
    { repeating = true }
)

-- Move right (floating; up/down handled by SUPER + SHIFT + K/J above)
hl.bind("SUPER + SHIFT + L",
    hl.dsp.window.move({
        x = 10,
        y = 0,
        relative = true,
    }),
    { repeating = true }
)


-- ============================================================================
-- RESIZE ACTIVE WINDOW
-- ============================================================================

-- Resize left
hl.bind("SUPER + ALT + H",
    hl.dsp.window.resize({
        x = -10,
        y = 0,
        relative = true,
    }),
    { repeating = true }
)

-- Resize down
hl.bind("SUPER + ALT + J",
    hl.dsp.window.resize({
        x = 0,
        y = 10,
        relative = true,
    }),
    { repeating = true }
)

-- Resize up
hl.bind("SUPER + ALT + K",
    hl.dsp.window.resize({
        x = 0,
        y = -10,
        relative = true,
    }),
    { repeating = true }
)

-- Resize right
hl.bind("SUPER + ALT + L",
    hl.dsp.window.resize({
        x = 10,
        y = 0,
        relative = true,
    }),
    { repeating = true }
)


-- ============================================================================
-- WORKSPACES
-- ============================================================================

-- SUPER + 1-9 = Switch workspace
-- SUPER + 0   = Switch workspace 10
--
-- SUPER + SHIFT + 1-9 = Move window to workspace
-- SUPER + SHIFT + 0   = Move window to workspace 10

for i = 1, 9 do

    local workspace = tostring(i)

    -- Switch workspace
    hl.bind(
        "SUPER + " .. workspace,
        hl.dsp.focus({
            workspace = workspace,
        })
    )

    -- Move active window to workspace
    hl.bind(
        "SUPER + SHIFT + " .. workspace,
        hl.dsp.window.move({
            workspace = workspace,
        })
    )

end


-- Workspace 10
hl.bind("SUPER + 0",
    hl.dsp.focus({
        workspace = "10",
    })
)

hl.bind("SUPER + SHIFT + 0",
    hl.dsp.window.move({
        workspace = "10",
    })
)


-- ============================================================================
-- MOUSE WINDOW CONTROLS
-- ============================================================================

-- SUPER + Left Mouse Button = Move window
hl.bind("SUPER + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true }
)

-- SUPER + Right Mouse Button = Resize window
hl.bind("SUPER + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true }
)

-- ============================================================================
-- END OF CONFIGURATION
-- ============================================================================
