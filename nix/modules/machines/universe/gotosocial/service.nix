let
  fqdn = "fedi.duckhub.io";
  domain = "duckhub.io";
in {
  flake.modules.nixos."machine-universe" = {config, ...}: {
    alloc.tcpPorts.blocks.gotosocial.length = 1;
    age.secrets."gotosocial.env.age".file = ./env.age;

    services.gotosocial = {
      enable = true;
      settings = {
        host = fqdn;
        bind-address = "::1";
        port = config.alloc.tcpPorts.blocks.gotosocial.start;
        account-domain = domain;

        oidc-enabled = true;
        oidc-idp-name = "Scrumplex Auth";
        oidc-issuer = "https://auth.scrumplex.net";
        oidc-allowed-groups = ["gotosocial"];
        oidc-admin-groups = ["gotosocial_admin"];
      };
      environmentFile = config.age.secrets."gotosocial.env.age".path;
      setupPostgresqlDB = true;
    };

    services.traefik.dynamic.files."gotosocial".settings.http = {
      middlewares.redirect-wellknown.redirectRegex = {
        regex = "^https://${domain}/(.*)$";
        replacement = "https://${fqdn}/\${1}";
        permanent = true;
      };
      routers.gotosocial = {
        entryPoints = ["websecure"];
        service = "gotosocial";
        rule = "Host(`${fqdn}`)";
      };
      routers.gotosocial-wellknown = {
        entryPoints = ["websecure"];
        middlewares = ["redirect-wellknown"];
        service = "noop@internal";
        rule = "Host(`${domain}`) && (Path(`/.well-known/webfinger`) || Path(`/.well-known/nodeinfo`) || Path(`/.well-known/host-meta`))";
      };
      services.gotosocial.loadBalancer.servers = [{url = "http://[::1]:${toString config.services.gotosocial.settings.port}";}];
    };
  };
}
