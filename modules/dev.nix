# Programming tools and editors.
{ ... }:
{
  flake.modules.homeManager.dev =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        rustup
        claude-code
        llama-cpp-vulkan
        gcc
        nixd
        godot
        zed-editor
        nil
      ];
    };
}
