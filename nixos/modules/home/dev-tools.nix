{ ... }:

{
  flake.modules.homeManager.dev-tools =
    {
      pkgs,
      config,
      lib,
      ...
    }:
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

      home.activation.antigravityCliSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        settings_dir="${config.home.homeDirectory}/.gemini/antigravity-cli"
        settings_file="$settings_dir/settings.json"
        if [ -z "''${DRY_RUN:-}" ]; then
          mkdir -p "$settings_dir"
          tmp_file="$(mktemp "$settings_dir/settings.json.XXXXXX")"
          if [ -s "$settings_file" ]; then
            ${pkgs.jq}/bin/jq '. + { useG1Credits: true }' "$settings_file" > "$tmp_file" || { rm -f "$tmp_file"; exit 1; }
          else
            ${pkgs.jq}/bin/jq -n '{ useG1Credits: true }' > "$tmp_file" || { rm -f "$tmp_file"; exit 1; }
          fi
          mv "$tmp_file" "$settings_file"
        fi
      '';
    };
}
