-------------------
--- Permissions ---
-------------------


-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

   hl.config({
     ecosystem = {
      enforce_permissions = true,
    },
  })

hl.permission("/usr/(bin|local/bin)/hyprlock", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")
hl.permission("/usr/(bin|local/bin)/obs-studio", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/hyprpicker", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/wayvr", "screencopy", "allow")
hl.permission("/usr/bin/sunshine", "screencopy", "allow")


-- Cheatsheet

-- allow - No prompt just provide
-- ask - Prompt to allow/deny until program/hyprland exit
-- deny - just denies any request

-- screencopy
-- plugin
-- keyboard
