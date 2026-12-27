{config, ...}: {
  hm.catppuccin = {
    inherit (config.catppuccin) flavor accent;
  };

  services.udisks2.enable = true;
}
