{inputs, ...}: {
  flake.modules.nixos."headless" = {
    imports = [
      inputs.srvos.nixosModules.server
    ];

    srvos.update-diff.enable = false;
  };
}
