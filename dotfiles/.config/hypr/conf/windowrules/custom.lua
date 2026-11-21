local function games_window_rule(match)
hl.window_rule({
    match       = match,
    workspace   = "special:games",
    monitor     = "DP-2",
    content     = "game",
    fullscreen  = true,
    -- Native-Wayland Proton games request fullscreen on a specific output,
    -- which would pull them off special:games onto that monitor's workspace.
    suppress_event = "fullscreenoutput",
    immediate   = true,
    no_blur     = true,
    no_anim     = true,
    no_shadow   = true,
    opaque      = true,
    border_size = 0,
    rounding    = 0,
})
end

games_window_rule({ class = "gamescope" })
games_window_rule({ class = "steam_app_.*" })
