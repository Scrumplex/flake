{
  flake.modules.nixos."machine-eclipse" = {config, ...}: {
    age.secrets."private.pem".file = ./private.pem.age;

    services.yggdrasil.settings.PrivateKeyPath = config.age.secrets."private.pem".path;
  };
}
