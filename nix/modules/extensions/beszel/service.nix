{
  flake.modules.nixos."ext-beszel" = {
    services.beszel.agent = {
      enable = true;
      smartmon.enable = true;
      environment.HUB_URL = "https://beszel.scrumplex.net";
    };
  };
}
