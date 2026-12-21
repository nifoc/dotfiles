{ inputs, ... }:

{
  flake-file.inputs = {
    make-shell.url = "github:nicknovitski/make-shell";

    agenix.url = "github:ryantm/agenix";
  };

  imports = [
    inputs.make-shell.flakeModules.default
  ];

  perSystem =
    { pkgs, inputs', ... }:
    {
      make-shells.default = {
        name = "dotfiles";

        packages =
          let
            inherit (pkgs) age;
          in
          with pkgs;
          [
            age
            (inputs'.agenix.packages.agenix.override {
              inherit age;
              nix = pkgs.lixPackageSets.latest.lix;
            })
            just
          ];

        env = {
          AGENIX_RULES = "agenix/agenix-rules.nix";
          REMOTE_REPO_TYPE = "forgejo";
        };
      };
    };
}
