{ config, ... }:
{
  flake.overlays = {
    default = config.flake.overlays."<PROJECT>";
    "<PROJECT>" = import ../overlay.nix;
  };
}
