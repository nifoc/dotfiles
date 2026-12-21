{
  flake-file.inputs = {
    deploy-rs.url = "github:serokell/deploy-rs";
  };

  perSystem =
    { pkgs, inputs', ... }:
    {
      packages = {
        deploy-rs = inputs'.deploy-rs.packages.default.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [
            ../../patches/flake-parts/packages/deploy-rs-copy-plain-drv.patch
          ];
        });
        lix = pkgs.lixPackageSets.latest.lix;
      };
    };
}
