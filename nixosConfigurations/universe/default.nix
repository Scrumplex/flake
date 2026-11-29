{lib', ...}: {
  flake.nixosConfigurations = lib'.mkHost {
    hostName = "universe";
    modules = [
      ../common/podman.nix
      ../common/server.nix
      ../common/upgrade.nix

      ./configuration.nix
    ];
  };
}
