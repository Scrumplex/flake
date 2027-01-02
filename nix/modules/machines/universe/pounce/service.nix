{inputs, ...}: let
  fqdn = "irc.scrumplex.net";
in {
  flake.modules.nixos."machine-universe" = {config, ...}: {
    imports = ["${inputs.nixpkgs-fork-pounce}/nixos/modules/services/networking/pounce/default.nix"];

    nixpkgs.overlays = [
      (final: _: {
        pounce = final.callPackage "${inputs.nixpkgs-fork-pounce}/pkgs/by-name/po/pounce/package.nix" {};
      })
    ];

    documentation.nixos.enable = false;

    age.secrets."pounce-certfp.pem".file = ./certfp.pem.age;

    security.acme.certs."${fqdn}".reloadServices = map (name: "pounce-${name}.service") (builtins.attrNames config.services.pounce.instances);

    services.pounce = {
      enable = true;

      instances.libera = {
        openFirewall = true;

        settings = {
          local-host = fqdn;
          host = "irc.libera.chat";
          join = [
            "#nixos"
          ];
          nick = "Scrumplex";
          real = "Sefa Eyeoglu";

          # TLS listen
          local-cert = "/var/lib/acme/${fqdn}/cert.pem";
          local-priv = "/var/lib/acme/${fqdn}/key.pem";

          # mTLS for clients
          local-ca = builtins.path {
            path = ./client-ca.pem;
          };

          # CertFP
          client-cert = config.age.secrets."pounce-certfp.pem".path;
          sasl-external = true;
        };
      };
    };
  };
}
