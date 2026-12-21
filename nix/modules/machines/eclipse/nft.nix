{
  flake.modules.nixos."machine-eclipse" = {pkgs, ...}: {
    networking.nftables.enable = true;
    virtualisation.docker.extraOptions = "--firewall-backend=nftables";
    systemd.services."docker".path = [pkgs.nftables];
  };
}
