{ ... }:
{
  imports = [
    ./editors/nvim.nix
    ./editors/cursor.nix
    ./editors/helix.nix
    ./editors/vscode.nix
    ./editors/idea-ultimate.nix
    ./editors/zed-editor.nix

    ./tools/bruno.nix
    ./tools/burpsuite.nix
    ./tools/codex.nix
    ./tools/devenv.nix
    ./tools/direnv.nix
    ./tools/gemini-cli.nix
    ./tools/gh.nix
    ./tools/gh-dash.nix
    ./tools/lazygit.nix
    ./tools/nsys-ui.nix
    ./tools/opencode.nix
    ./tools/pi.nix
    ./tools/postman.nix
    ./tools/wireshark.nix
    ./tools/zeal.nix

    ./vcs/git.nix
    ./vcs/jujutsu.nix
  ];
}
