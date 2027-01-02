{inputs, ...}: {
  flake.modules.nixos."machine-universe" = {config, ...}: {
    imports = ["${inputs.nixpkgs-fork-pounce}/nixos/modules/services/networking/pounce/default.nix"];

    nixpkgs.overlays = [
      (final: _: {
        pounce = final.callPackage "${inputs.nixpkgs-fork-pounce}/pkgs/by-name/po/pounce/package.nix" {};
      })
    ];

    documentation.nixos.enable = false;

    age.secrets."pounce-cert.pem".file = ./cert.pem.age;
    age.secrets."pounce-certfp.pem".file = ./certfp.pem.age;

    services.pounce = {
      enable = true;

      instances.libera = {
        openFirewall = true;

        settings = {
          local-host = "scrumplex.net";
          host = "irc.libera.chat";
          join = [
            "#nixos"
          ];
          nick = "Scrumplex";
          real = "Sefa Eyeoglu";

          # TLS listen
          local-cert = config.age.secrets."pounce-cert.pem".path;
          local-priv = config.age.secrets."pounce-cert.pem".path;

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
