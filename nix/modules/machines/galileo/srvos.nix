{
  flake.modules.nixos."machine-galileo" = {
    # Disable serial console
    srvos.boot.consoles = ["tty0"];
  };
}
