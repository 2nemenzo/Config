{ ... }:

{
  flake.modules.homeManager.theming = { pkgs, ... }: {
    home.packages = with pkgs; [
      fontconfig
      nerd-fonts.jetbrains-mono
    ];

    home.pointerCursor = {
      enable = true;
      gtk.enable = true;
      x11.enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
    };

    gtk = {
      enable = true;
      font.name = "Jetbrains Mono";
      theme = {
        name = "adw-gtk3-dark";
        package = pkgs.adw-gtk3;
      };
      gtk4.theme = null;
      iconTheme = {
        name = "Vimix-Doder-Dark";
        package = pkgs.vimix-icon-theme;
      };
    };
  };
}
