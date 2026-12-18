# General purpose desktop applications.
{ ... }:
{
  flake.modules.nixos.apps =
    { ... }:
    {
      services.flatpak.enable = true;
      programs.coolercontrol.enable = true;
    };

  flake.modules.homeManager.apps =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        librewolf
        sunshine
        ncdu
        syncthing
        ente-auth
        bitwarden-desktop
        en-croissant
        mullvad-browser # alternate browser for less private sites
        davinci-resolve
      ];
    };
}
