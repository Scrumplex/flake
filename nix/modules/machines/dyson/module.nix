{config, ...}: {
  flake.modules.nixos."machine-dyson" = {
    imports = [config.flake.modules.nixos."laptop"];

    home-manager.sharedModules = [config.flake.modules.homeManager."machine-dyson"];
  };
}
