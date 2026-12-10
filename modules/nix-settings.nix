# Nix daemon settings and the unfree-package allowlist.
{ lib, ... }:
let
  # Only these nonfree packages are permitted; all other unfree is rejected.
  allowedUnfree = [
    "steam"
    "steam-unwrapped"
    "steam-run"
    "claude-code"
    "davinci-resolve"
  ];
  unfreePredicate = pkg: builtins.elem (lib.getName pkg) allowedUnfree;
in
{
  flake.modules.nixos.nix-settings = {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    nix.settings = {
      substituters = [ "https://wezterm.cachix.org" ];
      trusted-public-keys = [ "wezterm.cachix.org-1:kAbhjYUC9qvblTE+s7S+kl5XM1zVa4skO+E/1IDWdH0=" ];
    };
    nixpkgs.config.allowUnfreePredicate = unfreePredicate;
  };

  flake.modules.homeManager.nix-settings = {
    nixpkgs.config.allowUnfreePredicate = unfreePredicate;
  };
}
