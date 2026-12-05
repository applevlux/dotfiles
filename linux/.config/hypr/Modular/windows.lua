---------------
--- Windows ---
---------------

-- General **Beauty** settings

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 5,

        border_size = 2,

        col = {
            active_border   = { colors = {"#ffffff", "#cccccc"}, angle = 45 },
            inactive_border = ("#595959"),
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 8,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Scrolling layouts for workspace 5 main monitor and workspace 1 of secondary monitor

hl.workspace_rule({ workspace = "5", layout = "scrolling", layout_opts = { direction = "right" } })
hl.workspace_rule({ workspace = "6", layout = "scrolling", layout_opts = { direction = "up"} })

-- Open apps in certain workspaces
-- Startup apps
hl.window_rule({ match = { class = [[^librewolf]] }, workspace = "1",})
hl.window_rule({ match = { class = [[^vesktop]] }, workspace = "6",})
hl.window_rule({ match = { class = [[^deadbeef]] }, workspace = "6",})
hl.window_rule({ match = { class = [[^com.obsproject.Studio]] }, workspace = "6",})
hl.window_rule({ match = { class = [[^teams-for-linux]] }, workspace = "7",})
hl.window_rule({ match = { class = [[^org.telegram.desktop]] }, workspace = "8",})
-- Work apps
hl.window_rule({ match = { class = [[^codium]] }, workspace = "2",})
hl.window_rule({ match = { class = [[^gimp]] }, workspace = "2",})
hl.window_rule({ match = { class = [[^alcom]] }, workspace = "2",})
hl.window_rule({ match = { class = [[^unity]] }, workspace = "3",})
--hl.window_rule({ match = { class = [[^codium]] }, workspace = "2",})
--hl.window_rule({ match = { class = [[^codium]] }, workspace = "2",})
-- VR specific stuff
hl.window_rule({ match = { class = [[^VRCX]] }, workspace = "4",})
hl.window_rule({ match = { class = [[^VRCFaceTracking]] }, workspace = "5",})
hl.window_rule({ match = { class = [[^Baballonia.Desktop]] }, workspace = "5",})
hl.window_rule({ match = { class = [[^slimevr]] }, workspace = "5",})
hl.window_rule({ match = { class = [[^io.github.wivrn.wivrn]] }, workspace = "5",})
--

-- Ignore maximize requests from all apps. You'll probably like this.

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- uppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
      },

    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Move games to workspace scratch

hl.window_rule({match = { class = [[osu!]] },                fullscreen = true, workspace = "special:magic"})
hl.window_rule({match = { class = [[gamescope]] },           fullscreen = true, workspace = "special:magic"})
hl.window_rule({match = { class = [[^steam_app_\d+$]] },     fullscreen = true, workspace = "special:magic"})
hl.window_rule({match = { class = [[org.vinegarhq.Sober]] }, fullscreen = true, workspace = "special:magic"})

-- Unity Drag and Drop fixes

hl.window_rule({
    name = "unity-dnd-fix",
    match = { class = [[^Unity$]], title = [[^UnityTooltipWindow$]]},
    no_focus = true
})

-- Bitwarden specific stuff
hl.window_rule({
    match = { class = [[^Bitwarden]] },
    no_screen_share = false,
    float = true,
    size = "960 768" 
})




-- Xwayland fixes

hl.config({
  xwayland = {
    force_zero_scaling = true
  }
})

-- Firefox specific extention floating override (code snippet: https://wiki.hypr.land/configuring/code-snippets/#float-browsers-extension-windows)

hl.on("window.open", function(w)
    if w.class ~= "librewolf" then return end
    if w.initial_title ~= "LibreWolf" then return end

    local ff_windows = hl.get_windows({ class = "librewolf" })
    if #ff_windows <= 1 then return end

    hl.dispatch(hl.dsp.window.float({ action = "set", window = w }))

    local sub
    sub = hl.on("window.title", function(tw)
        if tw.address ~= w.address then return end
        if tw.title == ""
            or tw.title == "LibreWolf"
            or tw.title == "about:blank"
            or tw.title:match("^about:.*LibreWolf$") then return end

        sub:remove()

        if tw.title:match("^Extension:") then
            hl.dispatch(hl.dsp.window.resize({ x = 800, y = 600, window = tw }))
            hl.dispatch(hl.dsp.window.center({ window = tw }))
            hl.dispatch(hl.dsp.focus({ window = tw }))
        else
            hl.dispatch(hl.dsp.window.float({ action = "unset", window = tw }))
        end
    end)
end)

-- Smart gaps (code snippet: https://wiki.hypr.land/configuring/code-snippets/#smart-gaps)
hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]s[false]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]s[false]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]s[false]" }, rounding = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]s[false]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]s[false]" }, rounding = 0 })
