# Kanata needs access to uinput. This module also adds the user to the
# uinput group, so the group wiring lives with the feature that needs it.
{ ... }:
{
  flake.modules.nixos.kanata =
    { pkgs, ... }:
    {
      boot.kernelModules = [ "uinput" ];

      services.udev.extraRules = ''
        KERNEL=="uinput", MODE="0660", GROUP="uinput", OPTIONS+="static_node=uinput"
      '';

      users.groups.uinput = { };
      users.users.ragef.extraGroups = [ "uinput" ];

      environment.systemPackages = [ pkgs.kanata ];

      # Plain systemd user unit (not services.kanata): the config stays a live,
      # editable file in ~/dots rather than being copied into the nix store.
      # The binary is referenced by store path, so the unit always matches
      # the installed package. Device access comes from the user's input and
      # uinput group membership.
      systemd.user.services.kanata = {
        description = "Kanata keyboard remapper";
        wantedBy = [ "default.target" ];
        serviceConfig = {
          ExecStart = "${pkgs.kanata}/bin/kanata --cfg %h/dots/utils/kanata/kanata.kbd";
          Restart = "on-failure";
          RestartSec = 2;
        };
      };
    };
}
