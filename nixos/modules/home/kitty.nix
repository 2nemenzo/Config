{ ... }:

{
  flake.modules.homeManager.kitty = { config, pkgs, ... }:
  let
    colors = config.theme.colors;
  in
  {
    programs.kitty = {
      enable = true;

      font = {
        name = "JetBrainsMono NF";
        size = 12;
      };

      settings = {
        window_padding_width = 4;
        background_opacity = "0.9";
        confirm_os_window_close = 0;

        # URL detection & styling
        detect_urls = true;
        url_color = "#${colors.accent}";

        # Colors
        foreground = "#${colors.foreground}";
        background = "#${colors.background}";
        cursor = "#${colors.foreground}";
        selection_foreground = "#${colors.background}";
        selection_background = "#${colors.foreground}";

        # Normal colors
        color0 = "#${colors.backgroundAlt}";
        color1 = "#${colors.red}";
        color2 = "#${colors.green}";
        color3 = "#${colors.yellow}";
        color4 = "#${colors.blue}";
        color5 = "#${colors.magenta}";
        color6 = "#${colors.cyan}";
        color7 = "#${colors.foreground}";

        # Bright colors
        color8 = "#${colors.backgroundLight}";
        color9 = "#${colors.redBright}";
        color10 = "#${colors.greenBright}";
        color11 = "#${colors.yellowBright}";
        color12 = "#${colors.blueBright}";
        color13 = "#${colors.magentaBright}";
        color14 = "#${colors.cyanBright}";
        color15 = "#D0E7DA";
      };

      mouseBindings = {
        "ctrl+left release grabbed,ungrabbed" = "mouse_handle_click link";
      };
    };
  };
}
