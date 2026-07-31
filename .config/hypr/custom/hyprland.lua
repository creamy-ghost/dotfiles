local CUSTOM = os.getenv("HOME") .. "/.config/hypr/custom"

-- Kitty: user config lives in kitty-custom/ (unmanaged by HyDE, update-agnostic)
hl.env("KITTY_CONFIG_DIRECTORY", os.getenv("HOME") .. "/.config/kitty-custom")

-- Monitor
hl.monitor({
  output = "eDP-1",
  mode = "1920x1080@144",
  position = "0x0",
  scale = 1
})

-- Config overrides
hl.config({
  decoration = {
    screen_shader = os.getenv("HOME") .. "/.config/hypr/shaders/vibrance.frag"
  },
  misc = {
    vrr = 1
  },
  input = {
    kb_layout = "us, ir",
    kb_options = "grp:win_space_toggle",
    touchpad = {
      natural_scroll = true
    },
    force_no_accel = false,
    accel_profile = "adaptive"
  },
  general = {
    gaps_in = 2,
    gaps_out = 4,
  },
})

-- Unbind HyDE defaults that conflict with custom binds
hl.unbind("SUPER + F")                     -- HyDE: pin window
hl.unbind("SUPER + B")                     -- HyDE: browser
hl.unbind("SUPER + CTRL + Left")           -- HyDE: group nav
hl.unbind("SUPER + CTRL + Right")
hl.unbind("SUPER + CONTROL + ALT + LEFT")  -- HyDE: workspace move
hl.unbind("SUPER + CONTROL + ALT + RIGHT")

-- Window rules
hl.window_rule({ match = { class = "telegram-desktop" }, float = true })
hl.window_rule({ match = { class = "firefox" }, opacity = 0.97 })
hl.window_rule({ match = { class = "clash-verge" }, workspace = "4" })

-- App binds
hl.bind("SUPER + D", hl.dsp.exec_cmd("telegram-desktop"))
hl.bind("SUPER + F", hl.dsp.exec_cmd("firefox"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("foliate"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("LD_PRELOAD=/usr/local/lib/spotify-adblock.so spotify"))
hl.bind("SUPER + N", hl.dsp.exec_cmd("clash-verge"))

-- Fullscreen toggle (exclusive — hides panels/margins)
local function toggle_fullscreen()
  local w = hl.get_active_window()
  local next = (tonumber(w.fullscreen) or 0) == 2 and 0 or 2
  hl.dispatch(hl.dsp.window.fullscreen_state({internal = next, client = next, window = w}))
end
hl.bind("ALT + RETURN", toggle_fullscreen)
hl.bind("F11", toggle_fullscreen)

-- Print screen → monitor screenshot
hl.bind("Print", hl.dsp.exec_cmd(hyde.sh.screenshot.monitor()))

-- Screen shader cycle (vibrance → wallbash → reading → off) with notification
local SHADERS_DIR = os.getenv("HOME") .. "/.config/hypr/shaders"
local shader_list = {
  "vibrance",
  "wallbash",
  "reading_mode",
  "disable",
}
local shader_colors = {
  vibrance     = "ff66aa",
  wallbash     = "a78bfa",
  reading_mode = "d97706",
  disable      = "9ca3af",
}
local shader_idx = 0
local function notify(msg, color)
  hl.exec_cmd(string.format("dunstify -r 9910 -a hyprland -h string:hlcolor:#%s '%s'", color, msg))
end
hl.bind("SUPER + SHIFT + O", function()
  shader_idx = (shader_idx % #shader_list) + 1
  local name = shader_list[shader_idx]
  os.execute(CUSTOM .. "/cycle-shader.sh " .. name)
  hl.config({ decoration = { screen_shader = SHADERS_DIR .. "/.compiled-" .. name .. ".glsl" } })
  notify("Shader: " .. name, shader_colors[name])
end)

-- Logout menu
hl.bind("SUPER + BACKSPACE", hl.dsp.exec_cmd(hyde.sh.session.logout.launcher()))

-- Matrix.sh monitor moves
local MATRIX = CUSTOM .. "/matrix.sh"
hl.bind("SUPER + CTRL + ALT + Left", hl.dsp.exec_cmd(MATRIX .. " left move"))
hl.bind("SUPER + CTRL + ALT + Right", hl.dsp.exec_cmd(MATRIX .. " right move"))
hl.bind("SUPER + CTRL + ALT + Up", hl.dsp.exec_cmd(MATRIX .. " up move"))
hl.bind("SUPER + CTRL + ALT + Down", hl.dsp.exec_cmd(MATRIX .. " down move"))

-- Cycle monitor scale through supported values with notification
local scales = { 1.0, 1.25, 1.5, 1.67, 2.0 }
local scale_idx = 1
hl.bind("SUPER + SHIFT + Z", function()
  scale_idx = (scale_idx % #scales) + 1
  hl.monitor({output = "eDP-1", scale = scales[scale_idx]})
  notify(string.format("Scale: %.2f", scales[scale_idx]), "66aaff")
end)
