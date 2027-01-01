{
  config,
  lib,
  ...
}: let
  inherit (config.flake.meta.yggdrasil) peers;

  port = 1234;
in {
  flake.modules.nixos."ext-yggdrasil" = {config, ...}: let
    # Flat list of peers but without peers from the current hostName
    peers' = lib.flatten (lib.mapAttrsToList (name: v:
        if name == config.networking.hostName
        then []
        else [(builtins.head v)])
      peers);
  in {
    networking.firewall = {
      allowedTCPPorts = [port];
      allowedUDPPorts = [port];
    };

    services.yggdrasil = {
      enable = true;
      openMulticastPort = true;
      settings = {
        IfName = "ygg0";
        IfMTU = 65535;
        Listen = [
          "tls://[::]:${toString port}"
          "quic://[::]:${toString port}"
        ];
        NodeInfoPrivacy = false;
        NodeInfo = null;
        Peers =
          peers'
          ++ [
            "tls://obsserver.bidstonobservatory.org:993" # @matthewcroughan
            "quic://62.83.97.198:9443?key=c706b8ea6abbcaf935b32df2b1a8783564877389619f9d4322ad6edde86c6548"
            "quic://ygg2.mk16.de:1339?key=000000d80a2d7b3126ea65c8c08fc751088c491a5cdd47eff11c86fa1e4644ae"
          ];
      };
    };
  };
}
