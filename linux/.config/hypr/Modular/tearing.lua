---------------
--- Tearing ---
---------------


hl.config({
  general = {
    allow_tearing = true
  }
})

-- List of apps to have tearing enabled
-- Example:
--  match = { class = "foo" }, immediate = true

hl.window_rule({ match = { class = [[osu!]] },                immediate = true})
hl.window_rule({ match = { class = [[steam]] },               immediate = true})
hl.window_rule({ match = { class = [[gamescope]] },           immediate = true})
hl.window_rule({ match = { class = [[^steam_app_\d+$]] },     immediate = true})
hl.window_rule({ match = { class = [[org.vinegarhq.Sober]] }, immediate = true})
