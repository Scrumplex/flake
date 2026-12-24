{
  flake.modules.nixos."desktop" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      loupe
    ];
  };

  flake.modules.homeManager."desktop" = {
    xdg.mimeApps.defaultApplications."image/*" = ["org.gnome.Loupe.desktop"];
  };
}
