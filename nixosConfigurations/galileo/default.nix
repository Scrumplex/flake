{lib', ...}: {
  flake.nixosConfigurations = lib'.mkHost {
    hostName = "galileo";
    modules = [
      ./configuration.nix
    ];
  };
}
