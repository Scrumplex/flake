{lib, ...}: {
  options.flake.meta = {
    yggdrasil.peers = lib.mkOption {
      type = with lib.types; attrsOf (listOf str);
      default = {};
    };
  };
}
