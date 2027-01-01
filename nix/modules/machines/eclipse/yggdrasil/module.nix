{config, ...}: {
  flake.modules.nixos."machine-eclipse" = {
    imports = [config.flake.modules.nixos."ext-yggdrasil"];
  };
}
