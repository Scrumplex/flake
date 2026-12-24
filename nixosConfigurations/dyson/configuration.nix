{
  fpConfig,
  inputs,
  pkgs,
  ...
}: {
  imports = [
    ./boot.nix
    ./borg.nix
    ./desktop/niri.nix
    ./disks.nix
    ./keyd.nix
    ./swapfile.nix
    ./wireguard.nix

    fpConfig.flake.modules.nixos."machine-dyson"

    inputs.nixos-hardware.nixosModules.framework-12th-gen-intel
    inputs.srvos.nixosModules.desktop
  ];

  srvos.update-diff.enable = false;

  hardware.facter = {
    reportPath = ./facter.json;
    detected.dhcp.enable = false;
  };
  hardware.enableRedistributableFirmware = true;
  boot.kernelPackages = pkgs.linuxKernel.packages.linux_zen;

  security.pam.services.ly.fprintAuth = false;
  security.pam.services.sudo.fprintAuth = false;

  services.power-profiles-daemon.enable = true;
  services.fwupd.enable = true;

  networking.useNetworkd = true;

  boot.binfmt.emulatedSystems = ["aarch64-linux"];

  services.logind.settings.Login = {
    HandlePowerKey = "suspend-then-hibernate";
    HandleLidSwitch = "suspend-then-hibernate";
    HandleLidSwitchExternalPower = "suspend-then-hibernate";
    PowerKeyIgnoreInhibited = true;
    LidSwitchIgnoreInhibited = true;
  };

  systemd.sleep.settings.Sleep = {
    HibernateDelaySec = "10m";
    MemorySleepMode = "deep";
  };

  system.stateVersion = "23.11";
}
