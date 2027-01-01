{ den, inputs, ... }:

{
  flake-file.inputs = {
    quadlet-nix.url = "github:SEIAROTg/quadlet-nix";
  };

  den.aspects.trawl = {
    includes = with den.aspects; [
      podman
    ];

    nixos =
      { config, lib, ... }:
      let
        cfg = den.aspects.${config.networking.hostName}.meta.trawl;
      in
      {
        imports = [
          inputs.quadlet-nix.nixosModules.quadlet
        ];

        virtualisation.quadlet.containers = lib.mapAttrs' (name: instance: {
          name = "trawl-${name}";
          value = {
            containerConfig = {
              image = "ghcr.io/germondai/trawl:latest";
              environments = {
                PORT = toString instance.port;

                SESSION_CACHE_DRIVER = "memory";
                BROWSER_POOL_SIZE = "1";

                CAPTCHA_SOLVER = "none";

                MCP_ENABLED = "false";
                MITM_ENABLED = "false";
              };
              labels = {
                "com.centurylinklabs.watchtower.enable" = "true";
                "io.containers.autoupdate" = "registry";
              };

              shmSize = "1024mb";
            };
          };
        }) cfg;
      };
  };
}
