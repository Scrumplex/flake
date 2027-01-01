let
  fqdn = "beszel.scrumplex.net";
in {
  flake.modules.nixos."machine-universe" = {config, ...}: {
    alloc.tcpPorts.blocks.beszel-hub.length = 1;

    services.beszel.hub = {
      enable = true;
      host = "[::1]";
      port = config.alloc.tcpPorts.blocks.beszel-hub.start;
      environment = {
        APP_URL = "https://${fqdn}";
        DISABLE_PASSWORD_AUTH = "true";
        DISABLE_SSH = "true";
        USER_CREATION = "true";
      };
    };

    services.traefik.dynamic.files."beszel".settings.http = {
      routers.beszel = {
        entryPoints = ["websecure"];
        service = "beszel";
        rule = "Host(`${fqdn}`)";
      };
      services.beszel.loadBalancer.servers = [{url = "http://[::1]:${toString config.alloc.tcpPorts.blocks.beszel-hub.start}";}];
    };
  };
}
