{config, ...}: let
  fpConfig = config;
in {
  flake.modules.nixos."machine-dyson" = {config, ...}: {
    imports = [fpConfig.flake.modules.nixos.ext-beszel];

    age.secrets."beszel.env".file = ./env.age;

    services.beszel.agent.environmentFile = config.age.secrets."beszel.env".path;
  };
}
