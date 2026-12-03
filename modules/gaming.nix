# Games and game tooling.
{ ... }:
{
  flake.modules.homeManager.gaming =
    { config, pkgs, ... }:
    {
      home.packages = with pkgs; [
        steam
        winetricks
        jdk25 # needed for block game
        lutris
        (prismlauncher.override {
          additionalLibs = [
            libXi
            libXrender
            libXtst
            libX11
            libXext
            libXrender
            libXtst
            libXi
            libXrandr
            libXcursor
            libXxf86vm
            libXinerama
            libXfixes
            libXdamage
            libXcomposite
            glfw3-minecraft
          ];
        })
      ];
      home.file.".local/share/Steam".source = config.lib.file.mkOutOfStoreSymlink /games/Steam;
    };
}
