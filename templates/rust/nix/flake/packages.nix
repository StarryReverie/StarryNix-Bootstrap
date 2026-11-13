{ inputs, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    {
      packages = {
        default = config.packages.example-app;

        example-app = pkgs.callPackage ../package.nix {
          craneLib = inputs.crane.mkLib pkgs;
        };
      };

      legacyPackages = config.packages;
    };
}
