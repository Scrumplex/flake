{
  flake.meta.yggdrasil.peers."universe" = [
    "quic://scrumplex.net:1234"
    "tls://scrumplex.net:1234"
  ];

  flake.modules.nixos."machine-universe" = {config, ...}: {
    age.secrets."private.pem".file = ./private.pem.age;

    services.yggdrasil.settings.PrivateKeyPath = config.age.secrets."private.pem".path;
  };
}
