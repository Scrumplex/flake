{config, ...}: {
  flake.modules.nixos."machine-eclipse" = {
    imports = with config.flake.modules.nixos; [
      ext-docker
      ext-frigate
      ext-monitoring
      ext-traefik
      physical-server
    ];
  };
}
