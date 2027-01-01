{ ... }:

{
  flake.modules.homeManager.dev-tools =
    { pkgs, config, ... }:
    {
      home.packages = with pkgs; [
        ripgrep
        fd
        unzip
        cargo
        rustc
        rustfmt
        clippy
        zola
        nodejs
        stylua
        nixfmt
        obsidian

        google-antigravity
        google-antigravity-cli
        claude-code
        codex
        mcp-nixos
      ];

      home.sessionPath = [
        "${config.home.homeDirectory}/.cargo/bin"
      ];
    };
}
