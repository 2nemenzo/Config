{ ... }:

{
  flake.modules.homeManager.hyprland =
    { config, pkgs, ... }:
    let
      colors = config.theme.colors;
      wallpaper = ./samurai.jpg;
    in
    {
      wayland.windowManager.hyprland = {
        enable = true;
        configType = "lua";

        extraConfig = ''
          hl.monitor({
            output = "",
            mode = "preferred",
            position = "auto",
            scale = 1.0,
          })

          local terminal = "kitty"
          local fileManager = "dolphin"
          local menu = "wofi --show drun"
          local reload_waybar = "pkill waybar; waybar &"
          local snip = "snip"
          local mainMod = "SUPER"

          hl.on("hyprland.start", function()
            hl.exec_cmd("waybar")
          end)

          hl.env("GTK_THEME", "Tokyo-Night-Dark")
          hl.env("GTK_ICON_THEME", "Adwaita")
          hl.env("XCURSOR_SIZE", "24")
          hl.env("HYPRCURSOR_SIZE", "24")
          hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
          hl.env("XDG_SESSION_TYPE", "wayland")
          hl.env("NIXOS_OZONE_WL", "1")

          hl.config({
            general = {
              gaps_in = 2,
              gaps_out = 2,
              border_size = 1,
              col = {
                active_border = {
                  colors = { "rgba(${colors.accent}ee)", "rgba(${colors.success}ee)" },
                  angle = 45,
                },
                inactive_border = "rgba(595959aa)",
              },
              resize_on_border = false,
              allow_tearing = false,
              layout = "dwindle",
            },

            decoration = {
              rounding = 0,
              rounding_power = 2,
              active_opacity = 1.0,
              inactive_opacity = 1.0,

              blur = {
                enabled = true,
                size = 3,
                passes = 1,
                vibrancy = 0.1696,
              },
            },

            animations = {
              enabled = true,
            },

            dwindle = {
              preserve_split = true,
            },

            master = {
              new_status = "master",
            },

            misc = {
              force_default_wallpaper = -1,
              disable_hyprland_logo = false,
            },

            input = {
              kb_layout = "us",
              kb_variant = "",
              kb_model = "",
              kb_options = "caps:ctrl_modifier,altwin:swap_lalt_lwin",
              kb_rules = "",
              follow_mouse = 1,
              sensitivity = 0,
              repeat_rate = 35,
              repeat_delay = 200,

              touchpad = {
                natural_scroll = true,
              },
            },

            cursor = {
              inactive_timeout = 30,
              no_hardware_cursors = true,
            },
          })

          hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

          hl.animation({ leaf = "windows", enabled = false, speed = 7, bezier = "myBezier" })
          hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
          hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
          hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
          hl.animation({ leaf = "workspaces", enabled = false, speed = 6, bezier = "default" })

          hl.device({
            name = "epic-mouse-v1",
            sensitivity = -0.5,
          })

          hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
          hl.bind(mainMod .. " + Q", hl.dsp.window.close())
          hl.bind(mainMod .. " + M", hl.dsp.exit())
          hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
          hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
          hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
          hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(reload_waybar))
          hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(snip))

          -- Move focus with mainMod + vim keys
          hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "left" }))
          hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "right" }))
          hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
          hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))

          -- Switch workspaces with mainMod + [0-9]
          -- Move active window to a workspace with mainMod + SHIFT + [0-9]
          for i = 1, 10 do
            local key = i % 10
            hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
            hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
          end

          -- Scroll through existing workspaces with mainMod + scroll
          hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
          hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

          -- Move/resize windows with mainMod + LMB/RMB and dragging
          hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
          hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

          -- Brightness and volume keys (repeatable + works when locked)
          hl.bind(
            "XF86AudioRaiseVolume",
            hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"),
            { locked = true, repeating = true }
          )
          hl.bind(
            "XF86AudioLowerVolume",
            hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
            { locked = true, repeating = true }
          )
          hl.bind(
            "XF86MonBrightnessUp",
            hl.dsp.exec_cmd("brightnessctl set 5%+"),
            { locked = true, repeating = true }
          )
          hl.bind(
            "XF86MonBrightnessDown",
            hl.dsp.exec_cmd("brightnessctl set 5%-"),
            { locked = true, repeating = true }
          )

          -- Mute key and power button (works when locked, no repeat needed)
          hl.bind(
            "XF86AudioMute",
            hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
            { locked = true }
          )
          hl.bind("XF86PowerOff", hl.dsp.exec_cmd("systemctl suspend"), { locked = true })

          hl.window_rule({
            name = "suppress-maximize-events",
            match = { class = ".*" },
            suppress_event = "maximize",
          })
        '';
      };

      # Hyprpaper config
      services.hyprpaper = {
        enable = true;
        settings = {
          wallpaper = [
            {
              monitor = "";
              path = "${wallpaper}";
            }
          ];
        };
      };
    };
}
