{lib', ...}: {
  flake.nixosConfigurations = lib'.mkHost {
    hostName = "eclipse";
    modules = [
      ../common/server.nix
      ../common/upgrade.nix

      ./configuration.nix
    ];
  };
}
