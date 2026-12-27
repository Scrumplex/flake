{
  flake.modules.nixos.desktop = {
    programs.ausweisapp = {
      enable = true;
      openFirewall = true;
    };
  };
}
