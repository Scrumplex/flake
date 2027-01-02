{
  flake.modules.nixos."machine-universe" = {config, ...}: {
    security.acme = {
      acceptTerms = true;
      defaults = {
        email = "acme@scrumplex.net";
        accountKeyType = "rsa4096";
        keyType = "rsa4096";
        dnsProvider = "hetzner";

        environmentFile = config.age.secrets."hetzner-api-token.env".path;
      };
    };
  };
}
