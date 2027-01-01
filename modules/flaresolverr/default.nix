{ den, inputs, ... }:

{
  flake-file.inputs = {
    quadlet-nix.url = "github:SEIAROTg/quadlet-nix";
  };

  den.aspects.flaresolverr = {
    includes = with den.aspects; [
      podman
    ];

    nixos =
      { config, lib, ... }:
      let
        cfg = den.aspects.${config.networking.hostName}.meta.flaresolverr;
      in
      {
        imports = [
          inputs.quadlet-nix.nixosModules.quadlet
        ];

        virtualisation.quadlet.containers = lib.mapAttrs' (name: instance: {
          name = "flaresolverr-${name}";
          value = {
            containerConfig = {
              image = "ghcr.io/smeinecke/flaresolverr:latest";
              environments = {
                TZ = "Etc/UTC";
                HOST = instance.ip;
                PORT = toString instance.port;
                SESSION_MAX_COUNT = "2";
              };
              labels = {
                "com.centurylinklabs.watchtower.enable" = "true";
                "io.containers.autoupdate" = "registry";
              };
            };
          };
        }) cfg;
      };
  };
}
