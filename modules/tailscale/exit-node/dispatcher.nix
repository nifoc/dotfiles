{ den, ... }:

{
  den.aspects.tailscale.provides.exit-node = {
    nixos =
      {
        pkgs,
        config,
        lib,
        ...
      }:
      let
        networkConfig = den.aspects.${config.networking.hostName}.meta.networking;
        ethtool = lib.getExe pkgs.ethtool;
      in
      {
        services.networkd-dispatcher.rules."50-tailscale-optimizations" = {
          onState = [ "routable" ];
          script = ''
            ${ethtool} -K ${networkConfig.default.name} rx-udp-gro-forwarding on rx-gro-list off
          '';
        };
      };
  };
}
